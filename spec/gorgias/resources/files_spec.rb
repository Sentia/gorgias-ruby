# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Files do
  let(:client) { Gorgias::Client.new }
  let(:file_response) do
    [{ "id" => 99, "name" => "receipt.png", "url" => "https://gorgias.io/attachments/receipt.png" }]
  end

  describe "#upload" do
    before do
      stub_request(:post, "https://testcompany.gorgias.com/api/upload")
        .to_return(status: 201, body: file_response.to_json,
                   headers: { "Content-Type" => "application/json" })
    end

    it "POST /api/upload" do
      io = StringIO.new("fake-image-data")
      client.files.upload("receipt.png" => io)
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/upload")
    end

    it "returns an array of Gorgias::Object" do
      io = StringIO.new("fake-image-data")
      result = client.files.upload("receipt.png" => io)
      expect(result).to all(be_a(Gorgias::Object))
    end

    it "returns the file url" do
      io = StringIO.new("fake-image-data")
      result = client.files.upload("receipt.png" => io)
      expect(result.first.url).to eq("https://gorgias.io/attachments/receipt.png")
    end
  end
end
