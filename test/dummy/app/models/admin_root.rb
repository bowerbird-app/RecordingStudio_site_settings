class AdminRoot < ApplicationRecord
  include RecordingStudioAdmin::AllowsAdminSections
  include RecordingStudio::Capabilities::Orderable.to(allows: ["AdminHomeWidget"])

  recording_studio_recordable label: "Admin", root: true
  RecordingStudio.enable_capability(:accessible, on: self)
  RecordingStudio.enable_capability(:api_access_point, on: self)

  recording_studio_admin_sections do
    section :root
    section :site_settings
  end
end
