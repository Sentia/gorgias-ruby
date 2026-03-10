# frozen_string_literal: true

module Gorgias
  module Resources
    class Events < Base
      # List events (paginated).
      #
      # @param params [Hash] Filter/pagination options:
      #   - :cursor [String]
      #   - :limit [Integer]
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/events", params)
      end

      # Retrieve a single event by ID.
      #
      # @param id [Integer, String] Event ID
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/events/#{id}/")
      end
    end
  end
end
