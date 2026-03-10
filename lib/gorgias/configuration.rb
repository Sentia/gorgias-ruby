# frozen_string_literal: true

module Gorgias
  class Configuration
    # Gorgias account domain (e.g., "mycompany" for mycompany.gorgias.com)
    attr_accessor :domain

    # Agent email address used for Basic auth
    attr_accessor :username

    # API token / password used for Basic auth
    attr_accessor :api_key

    # HTTP read timeout in seconds
    attr_accessor :timeout

    # HTTP connection open timeout in seconds
    attr_accessor :open_timeout

    # Optional logger — must respond to #debug, #info, #warn, #error
    attr_accessor :logger

    def initialize
      @timeout      = 30
      @open_timeout = 10
    end

    # Returns the base URL for the configured domain.
    # @raise [ConfigurationError] if domain is blank
    def base_url
      raise ConfigurationError, "Gorgias domain is required" if domain.nil? || domain.strip.empty?

      "https://#{domain.strip}.gorgias.com"
    end

    # Raises if any required field is missing.
    def validate!
      raise ConfigurationError, "domain is required"   if domain.nil?   || domain.strip.empty?
      raise ConfigurationError, "username is required" if username.nil? || username.strip.empty?
      raise ConfigurationError, "api_key is required"  if api_key.nil?  || api_key.strip.empty?
    end
  end
end
