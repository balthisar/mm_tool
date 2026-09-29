Feature: Transcode File Location Output
  As a user of the mm_tool application
  I want to see the transcode file location at the end of output
  So that I don't have to scroll back to find it

  Scenario: Transcode file location is displayed at the end when running with transcode option
    Given I have a test video file
    And I run the application with transcode option
    When the application finishes processing
    Then the transcode file location should be displayed at the end of output

  Scenario: Transcode file location is not displayed when shell commands are generated
    Given I have a test video file
    And I run the application with shell commands option
    When the application finishes processing
    Then the transcode file location should not be displayed in the output

  Scenario: Transcode file location shows correct path
    Given I have a test video file
    And I run the application with transcode option
    When the application finishes processing
    Then the displayed transcode file location should match the actual temporary file path
