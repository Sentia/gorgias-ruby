# frozen_string_literal: true

module Gorgias
  module Resources
    class Users < Base
      # Create a new agent/user.
      #
      # @param params [Hash] User attributes (name, email, role, etc.)
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/users", params)
      end

      # List users (agents).
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/users", params)
      end

      # Retrieve a single user by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/users/#{id}/")
      end

      # Update a user.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/users/#{id}/", params)
      end

      # Delete a user.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/users/#{id}/")
      end
    end
  end
end
