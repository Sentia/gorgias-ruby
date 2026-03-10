# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Rules do
  let(:client) { Gorgias::Client.new }
  let(:rule)   { { "id" => 5, "name" => "Auto-tag VIP", "active" => true } }

  describe "#list" do
    before { stub_get("/api/rules", [rule]) }

    it "GET /api/rules" do
      client.rules.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/rules")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.rules.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/rules/5/", rule) }

    it "GET /api/rules/:id/" do
      client.rules.retrieve(5)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/rules/5/")
    end

    it "returns a Gorgias::Object with correct id" do
      expect(client.rules.retrieve(5).id).to eq(5)
    end
  end

  describe "#create" do
    before { stub_post("/api/rules", rule) }

    it "POST /api/rules" do
      client.rules.create(name: "Auto-tag VIP", conditions: [], actions: [])
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/rules")
        .with(body: hash_including("name" => "Auto-tag VIP"))
    end

    it "returns the created rule" do
      result = client.rules.create(name: "Auto-tag VIP")
      expect(result.name).to eq("Auto-tag VIP")
    end
  end

  describe "#update" do
    before { stub_put("/api/rules/5/", rule.merge("name" => "Auto-tag VIP (updated)")) }

    it "PUT /api/rules/:id/" do
      client.rules.update(5, name: "Auto-tag VIP (updated)")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/rules/5/")
        .with(body: hash_including("name" => "Auto-tag VIP (updated)"))
    end
  end

  describe "#delete" do
    before { stub_delete("/api/rules/5/") }

    it "DELETE /api/rules/:id/" do
      client.rules.delete(5)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/rules/5/")
    end

    it "returns true" do
      expect(client.rules.delete(5)).to be(true)
    end
  end
end
