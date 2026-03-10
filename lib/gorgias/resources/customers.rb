# frozen_string_literal: true

module Gorgias
  module Resources
    class Customers < Base
      # Create a new customer.
      #
      # @param params [Hash] Customer attributes:
      #   - :name [String] Full name
      #   - :email [String] Primary email address
      #   - :external_id [String] ID in a foreign system
      #   - :language [String] ISO 639-1 language code
      #   - :timezone [String] IANA timezone name
      #   - :channels [Array<Hash>] Communication channels
      #   - :data [Hash] Custom data fields
      # @return [Gorgias::Object] The created customer
      def create(**params)
        post("/api/customers", params)
      end

      # List customers (paginated, ordered alphabetically by name).
      #
      # @param params [Hash] Filter/pagination options:
      #   - :email [String]
      #   - :name [String]
      #   - :external_id [String]
      #   - :language [String]
      #   - :timezone [String]
      #   - :view_id [Integer]
      #   - :cursor [String] Pagination cursor
      #   - :limit [Integer] Max objects per page (default 30)
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/customers", params)
      end

      # Retrieve a single customer by ID.
      #
      # @param id [Integer, String] Customer ID
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/customers/#{id}/")
      end

      # Update a customer.
      #
      # @param id [Integer, String] Customer ID
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/customers/#{id}/", params)
      end

      # Delete a single customer.
      #
      # @param id [Integer, String] Customer ID
      # @return [true]
      def delete(id)
        super("/api/customers/#{id}/")
      end

      # Bulk-delete multiple customers by ID.
      #
      # @param ids [Array<Integer>] Customer IDs to delete
      # @return [true]
      def delete_many(ids)
        @client.delete("/api/customers", { ids: ids })
      end
    end
  end
end
