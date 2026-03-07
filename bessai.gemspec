# frozen_string_literal: true

require_relative "lib/bessai/version"

Gem::Specification.new do |spec|
  spec.name          = "bessai"
  spec.version       = BessAI::VERSION
  spec.authors       = ["BESS Analytics"]
  spec.email         = ["support@bessai.com"]

  spec.summary       = "Ruby SDK for the BessAI Voice AI Platform"
  spec.description   = "Official Ruby client library for the BessAI API. " \
                        "Build, deploy, and manage AI-powered voice agents " \
                        "with support for phone calls, batch campaigns, " \
                        "workflows, analytics, and more."
  spec.homepage      = "https://github.com/BESS-Analytics/bessai-ruby"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata = {
    "homepage_uri"      => spec.homepage,
    "source_code_uri"   => spec.homepage,
    "changelog_uri"     => "#{spec.homepage}/blob/main/CHANGELOG.md",
    "documentation_uri" => "https://docs.bessai.com",
    "bug_tracker_uri"   => "#{spec.homepage}/issues"
  }

  spec.files = Dir["lib/**/*.rb", "LICENSE", "README.md", "CHANGELOG.md"]
  spec.require_paths = ["lib"]

  spec.add_dependency "websocket-driver", "~> 0.7"

  spec.add_development_dependency "bundler", "~> 2.0"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.12"
  spec.add_development_dependency "webmock", "~> 3.18"
  spec.add_development_dependency "rubocop", "~> 1.50"
end
