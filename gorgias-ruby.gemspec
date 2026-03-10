# frozen_string_literal: true

require_relative "lib/gorgias/version"

Gem::Specification.new do |spec|
  spec.name    = "gorgias-ruby"
  spec.version = Gorgias::VERSION
  spec.authors = ["Chayut Orapinpatipat"]
  spec.email   = ["chayut_o@hotmail.com"]

  spec.summary     = "Ruby client for the Gorgias REST API"
  spec.description = "A professional-grade Ruby gem that wraps the Gorgias Public API, " \
                     "providing resource-oriented access to tickets, customers, users, " \
                     "integrations, and more."
  spec.homepage    = "https://github.com/Sentia/gorgias-ruby"
  spec.license     = "MIT"

  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata = {
    "homepage_uri"          => spec.homepage,
    "source_code_uri"       => spec.homepage,
    "changelog_uri"         => "#{spec.homepage}/blob/main/CHANGELOG.md",
    "bug_tracker_uri"       => "#{spec.homepage}/issues",
    "rubygems_mfa_required" => "true"
  }

  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git appveyor Gemfile])
    end
  end

  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "base64",             "~> 0.1"
  spec.add_dependency "faraday",            "~> 2.0"
  spec.add_dependency "faraday-multipart",  "~> 1.0"
end
