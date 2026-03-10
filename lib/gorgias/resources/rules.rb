# frozen_string_literal: true

module Gorgias
  module Resources
    class Rules < Base
      # Create a new rule.
      #
      # @param params [Hash] Rule attributes
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/rules", params)
      end

      # List rules.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/rules", params)
      end

      # Retrieve a single rule by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/rules/#{id}/")
      end

      # Update a rule.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/rules/#{id}/", params)
      end

      # Delete a rule.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/rules/#{id}/")
      end
    end
  end
end
