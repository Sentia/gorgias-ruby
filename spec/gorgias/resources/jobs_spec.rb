# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Jobs do
  let(:client) { Gorgias::Client.new }
  let(:job)    { { "id" => 8, "status" => "pending", "type" => "export" } }

  describe "#list" do
    before { stub_get("/api/jobs", [job]) }

    it "GET /api/jobs" do
      client.jobs.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/jobs")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.jobs.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/jobs/8/", job) }

    it "GET /api/jobs/:id/" do
      client.jobs.retrieve(8)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/jobs/8/")
    end

    it "returns the job status" do
      expect(client.jobs.retrieve(8).status).to eq("pending")
    end
  end

  describe "#create" do
    before { stub_post("/api/jobs", job) }

    it "POST /api/jobs" do
      client.jobs.create(type: "export")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/jobs")
        .with(body: hash_including("type" => "export"))
    end
  end

  describe "#update" do
    before { stub_put("/api/jobs/8/", job.merge("status" => "running")) }

    it "PUT /api/jobs/:id/" do
      client.jobs.update(8, status: "running")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/jobs/8/")
    end
  end

  describe "#cancel" do
    before { stub_delete("/api/jobs/8/") }

    it "DELETE /api/jobs/:id/" do
      client.jobs.cancel(8)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/jobs/8/")
    end

    it "returns true" do
      expect(client.jobs.cancel(8)).to be(true)
    end
  end
end
