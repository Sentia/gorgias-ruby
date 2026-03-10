# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Macros do
  let(:client) { Gorgias::Client.new }
  let(:macro)  { { "id" => 20, "name" => "Refund approved", "actions" => [] } }

  describe "#list" do
    before { stub_get("/api/macros", [macro]) }

    it "GET /api/macros" do
      client.macros.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/macros")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.macros.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/macros/20/", macro) }

    it "GET /api/macros/:id/" do
      client.macros.retrieve(20)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/macros/20/")
    end

    it "returns the macro name" do
      expect(client.macros.retrieve(20).name).to eq("Refund approved")
    end
  end

  describe "#create" do
    before { stub_post("/api/macros", macro) }

    it "POST /api/macros" do
      client.macros.create(name: "Refund approved", actions: [])
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/macros")
        .with(body: hash_including("name" => "Refund approved"))
    end

    it "returns the created macro" do
      expect(client.macros.create(name: "Refund approved").id).to eq(20)
    end
  end

  describe "#update" do
    before { stub_put("/api/macros/20/", macro.merge("name" => "Refund approved v2")) }

    it "PUT /api/macros/:id/" do
      client.macros.update(20, name: "Refund approved v2")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/macros/20/")
        .with(body: hash_including("name" => "Refund approved v2"))
    end
  end

  describe "#delete" do
    before { stub_delete("/api/macros/20/") }

    it "DELETE /api/macros/:id/" do
      client.macros.delete(20)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/macros/20/")
    end

    it "returns true" do
      expect(client.macros.delete(20)).to be(true)
    end
  end
end
