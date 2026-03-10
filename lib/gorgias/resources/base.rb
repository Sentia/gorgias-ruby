# frozen_string_literal: true

module Gorgias
  module Resources
    class Base
      def initialize(client)
        @client = client
      end

      private

      def get(path, params = {})
        @client.get(path, params)
      end

      def post(path, body = {}, headers: {})
        @client.post(path, body, headers: headers)
      end

      def put(path, body = {})
        @client.put(path, body)
      end

      def delete(path, body = nil)
        @client.delete(path, body)
      end
    end
  end
end
