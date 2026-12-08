# frozen_string_literal: true

module RecordingStudioSiteSettings
  module ApplicationHelper
    def recording_studio_site_square_logo(root_recording, size: :xl, variant: :square_med, **system_args)
      logo = RecordingStudioSiteSettings.square_logo_for(root_recording, variant: variant)
      return if logo.blank? || logo.preview_url.blank?

      name = RecordingStudioSiteSettings.name_for(root_recording)
      render FlatPack::Avatar::Component.new(
        src: logo.preview_url,
        size: size,
        shape: :square,
        alt: name.presence || Copy.t("helpers.square_logo_alt"),
        **system_args
      )
    end

    def recording_studio_site_logo(root_recording, size: :xl, variant: :square_med, **system_args)
      recording_studio_site_square_logo(root_recording, size: size, variant: variant, **system_args)
    end

    def recording_studio_site_wide_logo(root_recording, variant: :small, **html_options)
      logo = RecordingStudioSiteSettings.wide_logo_for(root_recording, variant: variant)
      return if logo.blank? || logo.preview_url.blank?

      name = RecordingStudioSiteSettings.name_for(root_recording)
      tag.img(
        src: logo.preview_url,
        alt: name.presence || Copy.t("helpers.wide_logo_alt"),
        **html_options
      )
    end

    def recording_studio_site_favicon(root_recording, variant: :square_small)
      favicon = RecordingStudioSiteSettings.favicon_for(root_recording, variant: variant)
      return if favicon.blank? || favicon.preview_url.blank?

      tag.link(rel: "icon", href: favicon.preview_url)
    end

    def render_site_settings_file_button(parent_recording, slot:, return_to:)
      render partial: "recording_studio_site_settings/admin/settings/mark_file_button",
             locals: mark_file_button_locals(parent_recording, slot:, return_to:)
    end

    private

    # AttachmentFileButton.locals loads the first child and its file. This button already
    # has the slot recording, so build the same locals without that query.
    def mark_file_button_locals(parent_recording, slot:, return_to:)
      button = RecordingStudioAttachable::AttachmentFileButton
      button.configuration_locals(parent_recording).merge(
        recording: parent_recording,
        attachment_recording: site_settings_slot_recording(parent_recording, slot),
        **mark_file_button_upload(button, slot, return_to)
      )
    end

    def mark_file_button_upload(button, slot, return_to)
      {
        return_to: return_to,
        redirect_params: button.redirect_params(return_to: return_to),
        turbo_frame_target: "site-#{slot.to_s.tr('_', '-')}",
        add_label: button::DEFAULT_ADD_LABEL,
        change_label: button::DEFAULT_CHANGE_LABEL,
        presentation: button.presentation_for(nil),
        mark_name: slot.to_s
      }
    end

    def site_settings_slot_recording(parent_recording, slot)
      root = site_settings_root_for_images(parent_recording)
      case slot.to_s
      when RecordingStudioSiteSettings::Store::SQUARE_LOGO_SLOT,
           RecordingStudioSiteSettings::Store::LOGO_SLOT
        RecordingStudioSiteSettings.square_logo_recording_for(root)
      when RecordingStudioSiteSettings::Store::WIDE_LOGO_SLOT
        RecordingStudioSiteSettings.wide_logo_recording_for(root)
      when RecordingStudioSiteSettings::Store::FAVICON_SLOT
        RecordingStudioSiteSettings.favicon_recording_for(root)
      end
    end

    def site_settings_root_for_images(parent_recording)
      return if parent_recording.blank?

      remembered = site_settings_remembered_root
      return remembered if site_settings_same_root?(parent_recording, remembered)

      parent_recording.root_recording || parent_recording
    end

    def site_settings_remembered_root
      return @site_root if @site_root.present?

      holder = controller if respond_to?(:controller)
      return unless holder&.instance_variable_defined?(RecordingStudioSiteSettings::Store::SITE_ROOT_MEMORY)

      holder.instance_variable_get(RecordingStudioSiteSettings::Store::SITE_ROOT_MEMORY)
    end

    def site_settings_same_root?(parent_recording, root)
      return false if root.blank?

      parent_recording.equal?(root) ||
        parent_recording.id == root.id ||
        parent_recording.root_recording_id == root.id
    end
  end
end
