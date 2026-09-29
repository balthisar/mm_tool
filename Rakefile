require "bundler/gem_tasks"
require "rspec/core/rake_task"

RSpec::Core::RakeTask.new(:spec)

task :default => :spec

# Add cucumber task
begin
  require 'cucumber/rake/task'
  
  Cucumber::Rake::Task.new(:features) do |t|
    t.cucumber_opts = "--format pretty"
  end
  
  task :features => :clean
  
rescue LoadError
  # cucumber not available
end

# Add test task for cucumber
task :test => [:spec, :features] rescue nil
