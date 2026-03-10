# frozen_string_literal: true

module Gorgias
  module Resources
    class Tags < Base
      # Create a new tag.
      #
      # @param params [Hash] Tag attributes (name, etc.)
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/tags", params)
      end

      # List tags.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/tags", params)
      end

      # Retrieve a single tag by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/tags/#{id}/")
      end

      # Update a tag.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/tags/#{id}/", params)
      end

      # Delete a tag.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/tags/#{id}/")
      end

      # Merge one tag into another.
      #
      # @param id [Integer, String] Source tag ID
      # @param params [Hash] Merge attributes (target_id, etc.)
      # @return [Gorgias::Object]
      def merge(id, **params)
        put("/api/tags/#{id}/merge", params)
      end
    end
  end
end
