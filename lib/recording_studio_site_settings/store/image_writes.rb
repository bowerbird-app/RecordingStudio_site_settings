# frozen_string_literal: true

module RecordingStudioSiteSettings
  module Store
    module ImageWrites
      module_function

      def attach_named_image!(parent_recording, actor:, slot:, **file)
        existing = Images.named_image(parent_recording, slot)
        return replace_image!(existing, actor:, **file) if existing.present?

        import_image!(parent_recording, actor:, slot:, **file)
      end

      def replace_image!(existing, actor:, **file)
        result = replace_attachment(existing, actor, prepared_replacement(existing, actor, file))
        raise result.error if result.failure?

        result.value
      end

      # Attachable accepts only a direct-upload ticket bound to this parent and actor.
      def prepared_replacement(existing, actor, file)
        RecordingStudioAttachable::DirectUpload.prepare_from_io!(
          recording: existing.parent_recording,
          actor: actor,
          io: file.fetch(:io),
          filename: file.fetch(:filename),
          declared_type: file.fetch(:content_type)
        )
      end

      def replace_attachment(existing, actor, blob)
        RecordingStudioAttachable::Services::ReplaceAttachmentFile.call(
          attachment_recording: existing,
          signed_blob_id: RecordingStudioAttachable::DirectUpload.sign(blob),
          actor: actor
        )
      end

      def import_image!(parent_recording, actor:, slot:, **file)
        result = RecordingStudioAttachable::Services::ImportAttachment.call(
          parent_recording: parent_recording,
          io: file.fetch(:io),
          filename: file.fetch(:filename),
          content_type: file.fetch(:content_type),
          actor: actor,
          name: slot
        )
        raise result.error if result.failure?

        result.value
      end
    end
  end
end
