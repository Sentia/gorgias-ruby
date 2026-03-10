# frozen_string_literal: true

require "base64"
require "faraday"
require "faraday/multipart"
require "json"

module Gorgias
  class Client
    # @param options [Hash] Per-client overrides for any Configuration attribute.
    #   If not provided, falls back to values from Gorgias.configuration.
    def initialize(**options)
      @config = build_config(options)
      @config.validate!
    end

    # ── Resource accessors ────────────────────────────────────────────────── #

    def account
      @account ||= Resources::Account.new(self)
    end

    def customers
      @customers ||= Resources::Customers.new(self)
    end

    def events
      @events ||= Resources::Events.new(self)
    end

    def files
      @files ||= Resources::Files.new(self)
    end

    def integrations
      @integrations ||= Resources::Integrations.new(self)
    end

    def jobs
      @jobs ||= Resources::Jobs.new(self)
    end

    def macros
      @macros ||= Resources::Macros.new(self)
    end

    def rules
      @rules ||= Resources::Rules.new(self)
    end

    def satisfaction_surveys
      @satisfaction_surveys ||= Resources::SatisfactionSurveys.new(self)
    end

    def search
      @search ||= Resources::Search.new(self)
    end

    def statistics
      @statistics ||= Resources::Statistics.new(self)
    end

    def tags
      @tags ||= Resources::Tags.new(self)
    end

    def tickets
      @tickets ||= Resources::Tickets.new(self)
    end

    def ticket_messages
      @ticket_messages ||= Resources::TicketMessages.new(self)
    end

    def users
      @users ||= Resources::Users.new(self)
    end

    def views
      @views ||= Resources::Views.new(self)
    end

    def widgets
      @widgets ||= Resources::Widgets.new(self)
    end

    # ── Low-level HTTP methods (used by Resource classes) ─────────────────── #

    def get(path, params = {})
      response = connection.get(path, compact(params))
      handle_response(response)
    end

    def post(path, body = {}, headers: {})
      response = connection.post(path) do |req|
        if headers["Content-Type"] == "multipart/form-data"
          # body is a Hash of label => IO — let Faraday::Multipart handle it
          req.headers.merge!(headers)
          req.body = body
        else
          req.headers["Content-Type"] = "application/json"
          req.body = JSON.generate(body)
        end
      end
      handle_response(response)
    end

    def put(path, body = {})
      response = connection.put(path) do |req|
        req.headers["Content-Type"] = "application/json"
        req.body = JSON.generate(body)
      end
      handle_response(response)
    end

    def delete(path, body = nil)
      response = connection.delete(path) do |req|
        if body
          req.headers["Content-Type"] = "application/json"
          req.body = JSON.generate(body)
        end
      end
      handle_response(response)
    end

    private

    def connection
      @connection ||= Faraday.new(url: @config.base_url) do |conn|
        conn.request  :multipart
        conn.adapter  Faraday.default_adapter

        conn.options.timeout      = @config.timeout
        conn.options.open_timeout = @config.open_timeout

        conn.headers["Authorization"] = basic_auth_header
        conn.headers["User-Agent"]    = "gorgias-ruby/#{Gorgias::VERSION} Ruby/#{RUBY_VERSION}"
        conn.headers["Accept"]        = "application/json"

        if @config.logger
          conn.response :logger, @config.logger, bodies: true
        end
      end
    end

    def handle_response(response)
      body = parse_body(response)

      case response.status
      when 200, 201
        coerce(body)
      when 204
        true
      when 400
        raise BadRequestError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 401
        raise AuthenticationError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 403
        raise AuthorizationError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 404
        raise NotFoundError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 409
        raise ConflictError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 422
        raise UnprocessableEntityError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 429
        raise RateLimitError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      when 500..599
        raise ServerError.new(
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      else
        raise APIError.new(
          "Unexpected HTTP status #{response.status}",
          http_status: response.status, http_body: body, http_headers: response.headers
        )
      end
    end

    def parse_body(response)
      return nil if response.body.nil? || response.body.empty?

      JSON.parse(response.body)
    rescue JSON::ParserError
      response.body
    end

    def coerce(data)
      case data
      when Array then data.map { |item| item.is_a?(Hash) ? Gorgias::Object.new(item) : item }
      when Hash  then Gorgias::Object.new(data)
      else data
      end
    end

    # Remove nil/blank values from query params so Faraday doesn't include them.
    def compact(params)
      params.reject { |_, v| v.nil? }
    end

    def basic_auth_header
      encoded = Base64.strict_encode64("#{@config.username}:#{@config.api_key}")
      "Basic #{encoded}"
    end

    def build_config(options)
      config = Gorgias.configuration.dup
      options.each { |key, value| config.public_send(:"#{key}=", value) }
      config
    end
  end
end
