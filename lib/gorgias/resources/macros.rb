# frozen_string_literal: true

module Gorgias
  module Resources
    class Macros < Base
      # Create a new macro.
      #
      # @param params [Hash] Macro attributes (name, actions, etc.)
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/macros", params)
      end

      # List macros.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/macros", params)
      end

      # Retrieve a single macro by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/macros/#{id}/")
      end

      # Update a macro.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/macros/#{id}/", params)
      end

      # Delete a macro.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/macros/#{id}/")
      end
    end
  end
end
