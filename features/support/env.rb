# encoding: utf-8
# frozen_string_literal: true

require 'cucumber'
require 'rspec'
require 'stringio'

# Load the application
require_relative '../../lib/mm_tool'

# Set up the test environment
Before do
  # Reset any state before each scenario
end

After do |scenario|
  # Cleanup after each scenario
  if scenario.failed?
    puts "Scenario failed: #{scenario.name}"
  end
end
