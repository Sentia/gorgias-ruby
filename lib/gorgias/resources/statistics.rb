# frozen_string_literal: true

module Gorgias
  module Resources
    class Statistics < Base
      # Get customer statistics.
      #
      # @param params [Hash] Query parameters (start_datetime, end_datetime, etc.)
      # @return [Gorgias::Object]
      def customers(**params)
        post("/api/statistics/customers", params)
      end

      # Get ticket statistics.
      #
      # @param params [Hash] Query parameters (start_datetime, end_datetime, etc.)
      # @return [Gorgias::Object]
      def tickets(**params)
        post("/api/statistics/tickets", params)
      end

      # Get customer satisfaction statistics.
      #
      # @param params [Hash] Query parameters (start_datetime, end_datetime, etc.)
      # @return [Gorgias::Object]
      def customer_satisfaction(**params)
        post("/api/statistics/customer-satisfaction", params)
      end
    end
  end
end
