# frozen_string_literal: true

require "gorgias"
require "webmock/rspec"

WebMock.disable_net_connect!

RSpec.configure do |config|
  config.example_status_persistence_file_path = ".rspec_status"
  config.disable_monkey_patching!
  config.expect_with(:rspec) { |c| c.syntax = :expect }

  config.before(:each) do
    Gorgias.reset_configuration!
    Gorgias.configure do |c|
      c.domain   = "testcompany"
      c.username = "test@example.com"
      c.api_key  = "test-api-key"
    end
  end
end

# Helpers
module GorgiasTestHelpers
  BASE_URL = "https://testcompany.gorgias.com"

  def stub_get(path, response_body, status: 200, query: nil)
    opts = { status: status, body: response_body.to_json, headers: { "Content-Type" => "application/json" } }
    stub_request(:get, "#{BASE_URL}#{path}").tap do |s|
      s.with(query: query) if query
    end.to_return(opts)
  end

  def stub_post(path, response_body, status: 201)
    stub_request(:post, "#{BASE_URL}#{path}")
      .to_return(status: status, body: response_body.to_json,
                 headers: { "Content-Type" => "application/json" })
  end

  def stub_put(path, response_body, status: 200)
    stub_request(:put, "#{BASE_URL}#{path}")
      .to_return(status: status, body: response_body.to_json,
                 headers: { "Content-Type" => "application/json" })
  end

  def stub_delete(path, status: 204)
    stub_request(:delete, "#{BASE_URL}#{path}")
      .to_return(status: status, body: "", headers: {})
  end
end

RSpec.configure do |config|
  config.include GorgiasTestHelpers
end
