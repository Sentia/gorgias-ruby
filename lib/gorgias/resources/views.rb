# frozen_string_literal: true

module Gorgias
  module Resources
    class Views < Base
      # Create a new view.
      #
      # @param params [Hash] View attributes (name, filters, etc.)
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/views", params)
      end

      # List views.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/views", params)
      end

      # Retrieve a single view by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/views/#{id}/")
      end

      # Update a view.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/views/#{id}/", params)
      end

      # Delete a view.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/views/#{id}/")
      end

      # Export the tickets in a view.
      #
      # @param id [Integer, String]
      # @param params [Hash] Export options
      # @return [Gorgias::Object]
      def export(id, **params)
        get("/api/views/#{id}/export", params)
      end
    end
  end
end
