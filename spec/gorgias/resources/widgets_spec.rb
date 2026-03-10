# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Widgets do
  let(:client) { Gorgias::Client.new }
  let(:widget) { { "id" => 15, "name" => "Order tracker", "type" => "http" } }

  describe "#list" do
    before { stub_get("/api/widgets", [widget]) }

    it "GET /api/widgets" do
      client.widgets.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/widgets")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.widgets.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/widgets/15/", widget) }

    it "GET /api/widgets/:id/" do
      client.widgets.retrieve(15)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/widgets/15/")
    end

    it "returns the widget name" do
      expect(client.widgets.retrieve(15).name).to eq("Order tracker")
    end
  end

  describe "#create" do
    before { stub_post("/api/widgets", widget) }

    it "POST /api/widgets" do
      client.widgets.create(name: "Order tracker", type: "http")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/widgets")
        .with(body: hash_including("name" => "Order tracker"))
    end

    it "returns the created widget" do
      expect(client.widgets.create(name: "Order tracker").id).to eq(15)
    end
  end

  describe "#update" do
    before { stub_put("/api/widgets/15/", widget.merge("name" => "Order tracker v2")) }

    it "PUT /api/widgets/:id/" do
      client.widgets.update(15, name: "Order tracker v2")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/widgets/15/")
        .with(body: hash_including("name" => "Order tracker v2"))
    end
  end

  describe "#delete" do
    before { stub_delete("/api/widgets/15/") }

    it "DELETE /api/widgets/:id/" do
      client.widgets.delete(15)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/widgets/15/")
    end

    it "returns true" do
      expect(client.widgets.delete(15)).to be(true)
    end
  end
end
