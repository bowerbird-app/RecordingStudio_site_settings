# frozen_string_literal: true

module RecordingStudioSiteSettings
  module Store
    # The list lives on the root object. A later read keeps it when those attachment
    # rows still point at the same recordables, and loads again when a file was replaced
    # or removed without going through Store.update!.
    module ImageList
      ATTACHMENT_TYPE = "RecordingStudioAttachable::Attachment"

      module_function

      def fetch(root_recording)
        return [] if root_recording.blank?

        cached = read(root_recording)
        return cached if fresh?(root_recording, cached)

        loaded = Images.images_for(Store.recording_for(root_recording))
        write(root_recording, loaded)
        loaded
      end

      def read(root_recording)
        return unless root_recording.instance_variable_defined?(Images::IMAGE_LIST)

        root_recording.instance_variable_get(Images::IMAGE_LIST)
      end

      def write(root_recording, loaded)
        root_recording.instance_variable_set(Images::IMAGE_LIST, loaded)
      end

      def fresh?(root_recording, cached)
        return false if cached.nil?
        return true unless defined?(RecordingStudio::Recording) && root_recording.is_a?(RecordingStudio::Recording)

        current_versions(root_recording) == cached_versions(cached)
      end

      def cached_versions(cached)
        cached.map { |recording| [recording.id, recording.recordable_id] }.sort
      end

      def current_versions(root_recording)
        RecordingStudio::Recording.where(
          parent_recording_id: settings_ids(root_recording),
          recordable_type: ATTACHMENT_TYPE,
          trashed_at: nil
        ).pluck(:id, :recordable_id).sort
      end

      def settings_ids(root_recording)
        RecordingStudio::Recording.where(
          root_recording_id: root_recording.id,
          parent_recording_id: root_recording.id,
          recordable_type: RecordingStudioSiteSettings::RECORDABLE_TYPE,
          trashed_at: nil
        ).select(:id)
      end
    end
  end
end
