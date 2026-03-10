# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Views do
  let(:client) { Gorgias::Client.new }
  let(:view)   { { "id" => 10, "name" => "Open VIP tickets", "type" => "ticket" } }

  describe "#list" do
    before { stub_get("/api/views", [view]) }

    it "GET /api/views" do
      client.views.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/views")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.views.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/views/10/", view) }

    it "GET /api/views/:id/" do
      client.views.retrieve(10)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/views/10/")
    end

    it "returns a Gorgias::Object with correct id" do
      expect(client.views.retrieve(10).id).to eq(10)
    end
  end

  describe "#create" do
    before { stub_post("/api/views", view) }

    it "POST /api/views" do
      client.views.create(name: "Open VIP tickets", type: "ticket")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/views")
        .with(body: hash_including("name" => "Open VIP tickets"))
    end

    it "returns the created view" do
      expect(client.views.create(name: "Open VIP tickets").name).to eq("Open VIP tickets")
    end
  end

  describe "#update" do
    before { stub_put("/api/views/10/", view.merge("name" => "Updated view")) }

    it "PUT /api/views/:id/" do
      client.views.update(10, name: "Updated view")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/views/10/")
        .with(body: hash_including("name" => "Updated view"))
    end
  end

  describe "#delete" do
    before { stub_delete("/api/views/10/") }

    it "DELETE /api/views/:id/" do
      client.views.delete(10)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/views/10/")
    end

    it "returns true" do
      expect(client.views.delete(10)).to be(true)
    end
  end

  describe "#export" do
    before { stub_get("/api/views/10/export", [{ "id" => 101, "subject" => "Test" }]) }

    it "GET /api/views/:id/export" do
      client.views.export(10)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/views/10/export")
    end

    it "returns results" do
      expect(client.views.export(10)).to all(be_a(Gorgias::Object))
    end
  end
end
