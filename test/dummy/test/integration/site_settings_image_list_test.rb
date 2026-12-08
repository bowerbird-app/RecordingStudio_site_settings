# frozen_string_literal: true

require "test_helper"

class SiteSettingsImageListTest < ActionDispatch::IntegrationTest
  setup do
    @actor = create_user("image-list-#{SecureRandom.hex(4)}@example.com")
    @root = admin_root_recording("Image List #{SecureRandom.hex(4)}")
    bootstrap_owner_access!(@actor, @root)
    attach_marks!
  end

  test "square, wide, and favicon share one image list and skip file attachments" do
    queries = capture_sql do
      RecordingStudioSiteSettings.square_logo_for(@root)
      RecordingStudioSiteSettings.wide_logo_for(@root)
      RecordingStudioSiteSettings.favicon_for(@root)
    end

    assert_equal 1, image_list_queries(queries).size
    assert_empty storage_queries(queries)

    recording = RecordingStudioSiteSettings.square_logo_recording_for(@root)
    assert_equal "square-logo.png", recording.recordable.original_filename
    refute recording.recordable.association(:file_attachment).loaded?
    refute recording.recordable.association(:file_blob).loaded?
  end

  test "a reloaded root loads the list again" do
    RecordingStudioSiteSettings.square_logo_for(@root)
    fresh = RecordingStudio::Recording.find(@root.id)

    queries = capture_sql { RecordingStudioSiteSettings.square_logo_for(fresh) }

    assert_equal 1, image_list_queries(queries).size
  end

  test "saving clears the remembered list" do
    assert_equal "square-logo.png", RecordingStudioSiteSettings.square_logo_for(@root).filename

    File.open(TEST_WIDE_LOGO_PATH, "rb") do |io|
      RecordingStudioSiteSettings.update!(
        @root,
        name: "Harbor",
        actor: @actor,
        square_logo_io: io,
        square_logo_filename: "replaced.png",
        square_logo_content_type: "image/png"
      )
    end

    assert_equal "replaced.png", RecordingStudioSiteSettings.square_logo_for(@root).filename
  end

  test "the settings request loads the image list once" do
    grant_site_settings_admin!(@actor)
    sign_in @actor

    queries = nil
    with_site_root(@root) do
      queries = capture_sql { get recording_studio_site_settings.settings_path }
    end

    assert_response :success
    assert_equal 1, image_list_queries(queries).size
    assert_empty storage_queries(queries)
    assert_includes response.body, "Harbor"
  end

  private

  def attach_marks!
    RecordingStudioSiteSettings.update!(@root, name: "Harbor", actor: @actor)
    File.open(TEST_SQUARE_LOGO_PATH, "rb") do |io|
      RecordingStudioSiteSettings.update!(
        @root,
        name: "Harbor",
        actor: @actor,
        square_logo_io: io,
        square_logo_filename: "square-logo.png",
        square_logo_content_type: "image/png"
      )
    end
    File.open(TEST_WIDE_LOGO_PATH, "rb") do |io|
      RecordingStudioSiteSettings.update!(
        @root,
        name: "Harbor",
        actor: @actor,
        wide_logo_io: io,
        wide_logo_filename: "wide-logo.png",
        wide_logo_content_type: "image/png"
      )
    end
    File.open(TEST_LOGO_PATH, "rb") do |io|
      RecordingStudioSiteSettings.update!(
        @root,
        name: "Harbor",
        actor: @actor,
        favicon_io: io,
        favicon_filename: "favicon.png",
        favicon_content_type: "image/png"
      )
    end
  end

  def capture_sql
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") do |*, payload|
      sql = payload[:sql].to_s
      next if payload[:name] == "SCHEMA" || payload[:cached]
      next if sql.match?(/\A(?:BEGIN|COMMIT|ROLLBACK|SAVEPOINT|RELEASE)/i)

      queries << sql.squish
    end
    ActiveRecord::Base.connection.uncached { yield }
    queries
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber) if subscriber
  end

  def image_list_queries(queries)
    queries.select { |sql| sql.include?("COUNT(*)") && sql.include?("attachment_kind") }
  end

  def storage_queries(queries)
    queries.select { |sql| sql.match?(/active_storage_(attachments|blobs)/) }
  end
end
