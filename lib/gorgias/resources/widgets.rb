# frozen_string_literal: true

module Gorgias
  module Resources
    class Widgets < Base
      # Create a new widget.
      #
      # @param params [Hash] Widget attributes
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/widgets", params)
      end

      # List widgets.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/widgets", params)
      end

      # Retrieve a single widget by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/widgets/#{id}/")
      end

      # Update a widget.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/widgets/#{id}/", params)
      end

      # Delete a widget.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/widgets/#{id}/")
      end
    end
  end
end
