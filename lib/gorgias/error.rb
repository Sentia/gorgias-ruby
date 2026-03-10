# frozen_string_literal: true

module Gorgias
  # Base error class for all Gorgias errors
  class Error < StandardError; end

  # Raised when the client is misconfigured (missing domain, credentials, etc.)
  class ConfigurationError < Error; end

  # Base class for all API-level errors
  class APIError < Error
    attr_reader :http_status, :http_body, :http_headers, :error_message

    def initialize(message = nil, http_status: nil, http_body: nil, http_headers: nil)
      @http_status   = http_status
      @http_body     = http_body
      @http_headers  = http_headers
      @error_message = extract_message(http_body)
      super(message || @error_message || "API error (HTTP #{http_status})")
    end

    private

    def extract_message(body)
      return unless body.is_a?(Hash)

      body["error"] || body["message"] || body.dig("errors", 0, "message")
    end
  end

  # 400 Bad Request
  class BadRequestError < APIError; end

  # 401 Unauthorized — invalid credentials
  class AuthenticationError < APIError; end

  # 403 Forbidden — valid credentials but insufficient permissions
  class AuthorizationError < APIError; end

  # 404 Not Found
  class NotFoundError < APIError; end

  # 409 Conflict
  class ConflictError < APIError; end

  # 422 Unprocessable Entity — validation errors
  class UnprocessableEntityError < APIError
    attr_reader :errors

    def initialize(message = nil, http_status: nil, http_body: nil, http_headers: nil)
      super
      @errors = http_body.is_a?(Hash) ? (http_body["errors"] || []) : []
    end
  end

  # 429 Too Many Requests
  class RateLimitError < APIError
    attr_reader :retry_after

    def initialize(message = nil, http_status: nil, http_body: nil, http_headers: nil)
      super
      @retry_after = http_headers&.[]("retry-after")&.to_i
    end
  end

  # 5xx Server Errors
  class ServerError < APIError; end
end
