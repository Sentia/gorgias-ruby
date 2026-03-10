# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Integrations do
  let(:client)      { Gorgias::Client.new }
  let(:integration) { { "id" => 30, "name" => "Shopify", "type" => "shopify" } }

  describe "#list" do
    before { stub_get("/api/integrations", [integration]) }

    it "GET /api/integrations" do
      client.integrations.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/integrations")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.integrations.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/integrations/30/", integration) }

    it "GET /api/integrations/:id/" do
      client.integrations.retrieve(30)
      expect(WebMock).to have_requested(:get,
        "https://testcompany.gorgias.com/api/integrations/30/")
    end

    it "returns a Gorgias::Object with correct id" do
      expect(client.integrations.retrieve(30).id).to eq(30)
    end
  end

  describe "#create" do
    before { stub_post("/api/integrations", integration) }

    it "POST /api/integrations" do
      client.integrations.create(name: "Shopify", type: "shopify")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/integrations")
        .with(body: hash_including("name" => "Shopify"))
    end
  end

  describe "#update" do
    before { stub_put("/api/integrations/30/", integration.merge("name" => "Shopify v2")) }

    it "PUT /api/integrations/:id/" do
      client.integrations.update(30, name: "Shopify v2")
      expect(WebMock).to have_requested(:put,
        "https://testcompany.gorgias.com/api/integrations/30/")
        .with(body: hash_including("name" => "Shopify v2"))
    end
  end

  describe "#delete" do
    before { stub_delete("/api/integrations/30/") }

    it "DELETE /api/integrations/:id/" do
      client.integrations.delete(30)
      expect(WebMock).to have_requested(:delete,
        "https://testcompany.gorgias.com/api/integrations/30/")
    end

    it "returns true" do
      expect(client.integrations.delete(30)).to be(true)
    end
  end
end
