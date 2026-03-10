# frozen_string_literal: true

RSpec.describe Gorgias::Client do
  let(:client) { described_class.new }

  describe "initialization" do
    it "raises ConfigurationError when domain is missing" do
      Gorgias.reset_configuration!
      expect { described_class.new }.to raise_error(Gorgias::ConfigurationError, /domain/)
    end

    it "accepts per-instance overrides" do
      client = described_class.new(domain: "override", username: "u@example.com", api_key: "k")
      expect(client).to be_a(described_class)
    end

    it "does not mutate the global configuration" do
      described_class.new(domain: "override", username: "u@example.com", api_key: "k")
      expect(Gorgias.configuration.domain).to eq("testcompany")
    end
  end

  describe "resource accessors" do
    %i[account customers events files integrations jobs macros rules
       satisfaction_surveys search statistics tags tickets ticket_messages
       users views widgets].each do |resource|
      it "exposes ##{resource}" do
        expect(client.public_send(resource)).to be_a(Gorgias::Resources.const_get(
          resource.to_s.split("_").map(&:capitalize).join
        ))
      end
    end

    it "memoizes resource instances" do
      expect(client.tickets).to be(client.tickets)
    end
  end

  describe "error handling" do
    it "raises AuthenticationError on 401" do
      stub_request(:get, "https://testcompany.gorgias.com/api/account")
        .to_return(status: 401, body: '{"error":"Unauthorized"}',
                   headers: { "Content-Type" => "application/json" })

      expect { client.account.retrieve }.to raise_error(Gorgias::AuthenticationError) do |e|
        expect(e.http_status).to eq(401)
      end
    end

    it "raises AuthorizationError on 403" do
      stub_request(:get, "https://testcompany.gorgias.com/api/account")
        .to_return(status: 403, body: '{"error":"Forbidden"}',
                   headers: { "Content-Type" => "application/json" })

      expect { client.account.retrieve }.to raise_error(Gorgias::AuthorizationError)
    end

    it "raises NotFoundError on 404" do
      stub_request(:get, "https://testcompany.gorgias.com/api/tickets/999/")
        .to_return(status: 404, body: '{"error":"Not found"}',
                   headers: { "Content-Type" => "application/json" })

      expect { client.tickets.retrieve(999) }.to raise_error(Gorgias::NotFoundError)
    end

    it "raises UnprocessableEntityError on 422" do
      stub_request(:post, "https://testcompany.gorgias.com/api/tickets")
        .to_return(status: 422, body: '{"errors":[{"field":"subject","message":"is blank"}]}',
                   headers: { "Content-Type" => "application/json" })

      expect { client.tickets.create(subject: "") }.to raise_error(Gorgias::UnprocessableEntityError)
    end

    it "raises RateLimitError on 429" do
      stub_request(:get, "https://testcompany.gorgias.com/api/tickets")
        .to_return(status: 429, body: "", headers: { "Retry-After" => "60" })

      expect { client.tickets.list }.to raise_error(Gorgias::RateLimitError)
    end

    it "raises ServerError on 500" do
      stub_request(:get, "https://testcompany.gorgias.com/api/tickets")
        .to_return(status: 500, body: '{"error":"Internal Server Error"}',
                   headers: { "Content-Type" => "application/json" })

      expect { client.tickets.list }.to raise_error(Gorgias::ServerError)
    end

    it "sets http_status on errors" do
      stub_request(:get, "https://testcompany.gorgias.com/api/tickets/1/")
        .to_return(status: 404, body: "{}", headers: { "Content-Type" => "application/json" })

      begin
        client.tickets.retrieve(1)
      rescue Gorgias::NotFoundError => e
        expect(e.http_status).to eq(404)
      end
    end
  end

  describe "User-Agent header" do
    it "sends the correct User-Agent" do
      stub_get("/api/account", { domain: "testcompany" })

      client.account.retrieve

      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/account")
        .with(headers: { "User-Agent" => /gorgias-ruby\/#{Gorgias::VERSION}/ })
    end
  end
end
