# frozen_string_literal: true

require_relative "lib/sloop/dev/version"

Gem::Specification.new do |spec|
  spec.name = "sloop-dev"
  spec.version = Sloop::Dev::VERSION
  spec.authors = ["Stableloop"]
  spec.summary = "Shared development and test dependencies for Stableloop applications"
  spec.description = "Provides shared development and test tooling for Stableloop applications."
  spec.homepage = "https://github.com/stable-loop/sloop-dev"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir.chdir(__dir__) do
    Dir["exe/*", "lib/**/*", "templates/**/*", "README.md", "LICENSE"].select { |path| File.file?(path) }
  end
  spec.require_paths = ["lib"]
  spec.bindir = "exe"
  spec.executables = ["sloop-dev"]

  spec.add_dependency "debug"
  spec.add_dependency "brakeman"
  spec.add_dependency "bundler-audit"
  spec.add_dependency "rubocop-rails-omakase"
  spec.add_dependency "factory_bot_rails"
  spec.add_dependency "pry-byebug"
  spec.add_dependency "guard"
  spec.add_dependency "guard-bundler"
  spec.add_dependency "guard-livereload"
  spec.add_dependency "guard-rails"
  spec.add_dependency "guard-rspec"
  spec.add_dependency "guard-rubocop"
  spec.add_dependency "guard-yarn"
  spec.add_dependency "listen", "~> 3.3"
  spec.add_dependency "pry-rails"
  spec.add_dependency "rubocop"
  spec.add_dependency "rubocop-capybara"
  spec.add_dependency "rubocop-factory_bot"
  spec.add_dependency "rubocop-performance"
  spec.add_dependency "rubocop-rails"
  spec.add_dependency "rubocop-rspec"
  spec.add_dependency "rubocop-rspec_rails"
  spec.add_dependency "spring"
  spec.add_dependency "standard"
  spec.add_dependency "web-console"
  spec.add_dependency "faker"
  spec.add_dependency "capybara"
  spec.add_dependency "database_cleaner"
  spec.add_dependency "fuubar"
  spec.add_dependency "launchy"
  spec.add_dependency "pundit-matchers"
  spec.add_dependency "rack_session_access"
  spec.add_dependency "rails-controller-testing"
  spec.add_dependency "rspec_junit_formatter"
  spec.add_dependency "rspec-rails"
  spec.add_dependency "shoulda-matchers"
  spec.add_dependency "simplecov"
  spec.add_dependency "simplecov-lcov"
  spec.add_dependency "webmock"
end
