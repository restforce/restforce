# frozen_string_literal: true

require 'spec_helper'

describe Restforce::Middleware::JsonResponse do
  let(:body) { '{"Id":"001D000000INjVeIAL"}' }

  def connection(**options)
    Faraday.new do |builder|
      builder.response :restforce_json, **options
      builder.adapter :test do |stub|
        stub.get('/') { [200, { 'Content-Type' => 'application/json' }, body] }
      end
    end
  end

  it 'parses JSON responses when built by Faraday' do
    expect(connection(content_type: /\bjson$/).get('/').body).
      to eq('Id' => '001D000000INjVeIAL')
  end

  it 'applies options passed through the Faraday builder' do
    response = connection(parser_options: { symbolize_names: true },
                          preserve_raw: true).get('/')

    expect(response.body).to eq(Id: '001D000000INjVeIAL')
    expect(response.env[:raw_body]).to eq(body)
  end
end
