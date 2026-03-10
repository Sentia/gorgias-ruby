# frozen_string_literal: true

module Gorgias
  module Resources
    class Integrations < Base
      # Create a new integration.
      #
      # @param params [Hash] Integration attributes
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/integrations", params)
      end

      # List integrations.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/integrations", params)
      end

      # Retrieve a single integration by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/integrations/#{id}/")
      end

      # Update an integration.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/integrations/#{id}/", params)
      end

      # Delete an integration.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/integrations/#{id}/")
      end
    end
  end
end
