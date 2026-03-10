# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Tags do
  let(:client) { Gorgias::Client.new }
  let(:tag)    { { "id" => 3, "name" => "billing" } }

  describe "#list" do
    before { stub_get("/api/tags", [tag]) }

    it "returns a list of tags" do
      expect(client.tags.list.first.name).to eq("billing")
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/tags/3/", tag) }

    it "returns a tag" do
      expect(client.tags.retrieve(3).id).to eq(3)
    end
  end

  describe "#create" do
    before { stub_post("/api/tags", tag) }

    it "creates a tag" do
      result = client.tags.create(name: "billing")
      expect(result.name).to eq("billing")
    end
  end

  describe "#update" do
    before { stub_put("/api/tags/3/", tag.merge("name" => "billing-updated")) }

    it "updates a tag" do
      client.tags.update(3, name: "billing-updated")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/tags/3/")
    end
  end

  describe "#delete" do
    before { stub_delete("/api/tags/3/") }

    it "deletes a tag" do
      expect(client.tags.delete(3)).to be(true)
    end
  end

  describe "#merge" do
    before { stub_put("/api/tags/3/merge", tag) }

    it "PUT /api/tags/:id/merge" do
      client.tags.merge(3, target_id: 4)
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/tags/3/merge")
        .with(body: hash_including("target_id" => 4))
    end
  end
end
