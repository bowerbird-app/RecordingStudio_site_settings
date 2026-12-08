# frozen_string_literal: true

module RecordingStudioSiteSettings
  module Store
    # One site-root object per controller, so every logo read in the request shares
    # the image list remembered on that object.
    module SiteRoot
      module_function

      SITE_ROOT_MEMORY = :@recording_studio_site_settings_site_root

      def site_root?(recording)
        return false if recording.blank?

        type_name = RecordingStudio.recordable_type_name(recording.recordable)
        Array(RecordingStudioSiteSettings.configuration.site_root_types).include?(type_name)
      end

      def site_root_for(context)
        holder = holder_for(context)
        return remembered_root(holder) if remembered_root?(holder)

        root = RecordingStudioSiteSettings.configuration.site_root_resolver.call(context)
        remember_root(holder, root)
        root
      end

      def holder_for(context)
        return if context.blank?

        controller = context.controller if context.respond_to?(:controller)
        return controller if request_holder?(controller)

        context if request_holder?(context)
      end

      def request_holder?(holder)
        return false unless holder

        holder.respond_to?(:request)
      end

      def remember_root(holder, root)
        return unless holder

        holder.instance_variable_set(SITE_ROOT_MEMORY, root)
      end

      def remembered_root?(holder)
        return false unless holder

        holder.instance_variable_defined?(SITE_ROOT_MEMORY)
      end

      def remembered_root(holder)
        holder.instance_variable_get(SITE_ROOT_MEMORY)
      end
    end
  end
end
