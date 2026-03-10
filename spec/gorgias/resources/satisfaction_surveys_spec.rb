# frozen_string_literal: true

RSpec.describe Gorgias::Resources::SatisfactionSurveys do
  let(:client) { Gorgias::Client.new }
  let(:survey) { { "id" => 20, "score" => nil, "ticket_id" => 101 } }

  describe "#create" do
    before { stub_post("/api/satisfaction-surveys", survey) }

    it "POST /api/satisfaction-surveys" do
      client.satisfaction_surveys.create(ticket_id: 101)
      expect(WebMock).to have_requested(:post,
        "https://testcompany.gorgias.com/api/satisfaction-surveys")
        .with(body: hash_including("ticket_id" => 101))
    end

    it "returns the created survey" do
      expect(client.satisfaction_surveys.create(ticket_id: 101).id).to eq(20)
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/satisfaction-surveys/20/", survey) }

    it "GET /api/satisfaction-surveys/:id/" do
      client.satisfaction_surveys.retrieve(20)
      expect(WebMock).to have_requested(:get,
        "https://testcompany.gorgias.com/api/satisfaction-surveys/20/")
    end

    it "returns a Gorgias::Object" do
      expect(client.satisfaction_surveys.retrieve(20)).to be_a(Gorgias::Object)
    end
  end

  describe "#update" do
    before { stub_put("/api/satisfaction-surveys/20/", survey.merge("score" => 5)) }

    it "PUT /api/satisfaction-surveys/:id/" do
      client.satisfaction_surveys.update(20, score: 5)
      expect(WebMock).to have_requested(:put,
        "https://testcompany.gorgias.com/api/satisfaction-surveys/20/")
        .with(body: hash_including("score" => 5))
    end
  end

  describe "#accept" do
    let(:accepted) { survey.merge("score" => 5, "body_text" => "Great service!") }

    before { stub_post("/api/satisfaction-surveys/20/accept", accepted) }

    it "POST /api/satisfaction-surveys/:id/accept" do
      client.satisfaction_surveys.accept(20, score: 5, body_text: "Great service!")
      expect(WebMock).to have_requested(:post,
        "https://testcompany.gorgias.com/api/satisfaction-surveys/20/accept")
        .with(body: hash_including("score" => 5))
    end

    it "returns the updated survey" do
      result = client.satisfaction_surveys.accept(20, score: 5, body_text: "Great service!")
      expect(result.score).to eq(5)
    end
  end
end
