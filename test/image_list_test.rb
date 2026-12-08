# frozen_string_literal: true

require "test_helper"

class ImageListTest < Minitest::Test
  def test_logo_reads_call_images_once_without_files
    root = Object.new
    parent = Object.new
    calls = []
    parent.define_singleton_method(:images) do |**options|
      calls << options
      []
    end

    RecordingStudioSiteSettings::Store.stub(:recording_for, parent) do
      RecordingStudioSiteSettings.square_logo_for(root)
      RecordingStudioSiteSettings.wide_logo_for(root)
      RecordingStudioSiteSettings.favicon_for(root)
      RecordingStudioSiteSettings.logo_for(root)
    end

    assert_equal [{ per_page: 24, include_files: false }], calls
  end

  def test_a_different_root_object_loads_its_own_list
    first = Object.new
    second = Object.new
    parent = Object.new
    calls = []
    parent.define_singleton_method(:images) do |**options|
      calls << options
      []
    end

    RecordingStudioSiteSettings::Store.stub(:recording_for, parent) do
      RecordingStudioSiteSettings.square_logo_for(first)
      RecordingStudioSiteSettings.square_logo_for(second)
    end

    assert_equal 2, calls.size
    assert(calls.all? { |options| options[:include_files] == false })
  end
end
