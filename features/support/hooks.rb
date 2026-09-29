# encoding: utf-8
# frozen_string_literal: true

# This file contains hooks that run before and after scenarios
Before do
  # Setup code that runs before each scenario
end

After do |scenario|
  # Cleanup code that runs after each scenario
  if scenario.failed?
    puts "Scenario failed: #{scenario.name}"
  end
end
