source "https://rubygems.org"

git_source(:github) {|repo_name| "https://github.com/#{repo_name}" }

# Specify your gem's dependencies in mm_tool.gemspec
gemspec

# Add cucumber and related testing gems
group :test do
  gem 'cucumber'
  gem 'rspec'
  gem 'aruba'
  gem 'bundler'
  gem 'rake'
end

# Add development dependencies
group :development do
  gem 'byebug'
  gem 'rubocop'
  gem 'yard'
end
