# frozen_string_literal: true

module Gorgias
  module Resources
    class Files < Base
      # Upload one or more files.
      #
      # Each key in +files+ becomes the label (filename) of the uploaded file,
      # and the value should be a readable IO object or a file path string.
      #
      # @example
      #   client.files.upload("receipt.png" => File.open("/path/to/receipt.png"))
      #
      # @param files [Hash{String => IO, String}] label => file content
      # @return [Array<Gorgias::Object>] Uploaded file objects
      def upload(files)
        payload = files.transform_values do |file|
          next file if file.respond_to?(:read)

          ::File.open(file, "rb")
        end

        post("/api/upload", payload, headers: { "Content-Type" => "multipart/form-data" })
      end
    end
  end
end
