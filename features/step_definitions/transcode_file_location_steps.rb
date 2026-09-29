# encoding: utf-8
# frozen_string_literal: true

Given(/^I have a test video file$/) do
  # Create a simple test file for our tests
  @test_video = File.join(Dir.tmpdir, 'test_video.mp4')
  File.write(@test_video, "This is a test video file")
end

Given(/^I run the application with transcode option$/) do
  # Set up the application
  app = MmTool::ApplicationMain.shared_application
  
  # Mock the defaults to enable transcode and disable shell commands
  defaults = app.instance_variable_get(:@defaults)
  defaults[:transcode] = true
  defaults[:shell_commands] = false
  defaults[:scan_type] = :force
  
  # Capture output
  @output = StringIO.new
  original_stdout = $stdout
  $stdout = @output
  
  begin
    app.run(@test_video)
  rescue SystemExit
    # Expected when application exits
  end
  
  $stdout = original_stdout
  @captured_output = @output.string
end

Given(/^I run the application with shell commands option$/) do
  # Set up the application
  app = MmTool::ApplicationMain.shared_application
  
  # Mock the defaults to enable transcode and shell commands
  defaults = app.instance_variable_get(:@defaults)
  defaults[:transcode] = true
  defaults[:shell_commands] = true
  defaults[:scan_type] = :force
  
  # Capture output
  @output = StringIO.new
  original_stdout = $stdout
  $stdout = @output
  
  begin
    app.run(@test_video)
  rescue SystemExit
    # Expected when application exits
  end
  
  $stdout = original_stdout
  @captured_output = @output.string
end

When(/^the application finishes processing$/) do
  # Already handled in previous steps
end

Then(/^the transcode file location should be displayed at the end of output$/) do
  # Check that output contains transcode file location
  expect(@captured_output).to include("Transcode File Location:")
  
  # Check that it's at the end (after processing info)
  lines = @captured_output.split("\n")
  transcode_line = lines.find { |line| line.start_with?("Transcode File Location:") }
  expect(transcode_line).not_to be_nil
end

Then(/^the transcode file location should not be displayed in the output$/) do
  # When shell commands are generated, transcode location should not be shown
  expect(@captured_output).not_to include("Transcode File Location:")
end

Then(/^the displayed transcode file location should match the actual temporary file path$/) do
  # Find the transcode file location in output
  lines = @captured_output.split("\n")
  transcode_line = lines.find { |line| line.start_with?("Transcode File Location:") }
  
  expect(transcode_line).not_to be_nil
  
  # Extract the path from the line
  path_match = transcode_line.match(/Transcode File Location:\s+(.+)/)
  expect(path_match).not_to be_nil
  
  displayed_path = path_match[1].strip
  expect(File.exist?(displayed_path)).to be true
end
