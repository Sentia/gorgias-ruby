# frozen_string_literal: true

require_relative "gorgias/version"
require_relative "gorgias/error"
require_relative "gorgias/configuration"
require_relative "gorgias/object"

require_relative "gorgias/resources/base"
require_relative "gorgias/resources/account"
require_relative "gorgias/resources/customers"
require_relative "gorgias/resources/events"
require_relative "gorgias/resources/files"
require_relative "gorgias/resources/integrations"
require_relative "gorgias/resources/jobs"
require_relative "gorgias/resources/macros"
require_relative "gorgias/resources/rules"
require_relative "gorgias/resources/satisfaction_surveys"
require_relative "gorgias/resources/search"
require_relative "gorgias/resources/statistics"
require_relative "gorgias/resources/tags"
require_relative "gorgias/resources/tickets"
require_relative "gorgias/resources/ticket_messages"
require_relative "gorgias/resources/users"
require_relative "gorgias/resources/views"
require_relative "gorgias/resources/widgets"

require_relative "gorgias/client"

# Gorgias REST API Ruby client.
#
# @example Global configuration
#   Gorgias.configure do |c|
#     c.domain   = "mycompany"
#     c.username = "me@example.com"
#     c.api_key  = "abc123"
#   end
#   client = Gorgias.new
#
# @example Per-client configuration
#   client = Gorgias::Client.new(
#     domain:   "mycompany",
#     username: "me@example.com",
#     api_key:  "abc123"
#   )
#
module Gorgias
  class << self
    # Yields the global {Configuration} for mutation.
    #
    # @yieldparam config [Gorgias::Configuration]
    def configure
      yield(configuration)
    end

    # Returns the global {Configuration} instance (created lazily).
    #
    # @return [Gorgias::Configuration]
    def configuration
      @configuration ||= Configuration.new
    end

    # Resets the global configuration back to defaults.
    def reset_configuration!
      @configuration = Configuration.new
    end

    # Convenience constructor — equivalent to {Client.new}.
    #
    # @param options [Hash] See {Client#initialize}
    # @return [Client]
    def new(**options)
      Client.new(**options)
    end
  end
end
