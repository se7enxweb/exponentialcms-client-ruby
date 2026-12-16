# frozen_string_literal: true

require 'spec_helper'

RSpec.describe ExponentialCMS::Client do
  subject(:client) { described_class.new(base) }

  let(:base) { 'https://www.example.com/api/content/v1' }
  let(:json) { { 'Content-Type' => 'application/json' } }

  it 'reads the version and the schema hash header' do
    stub_request(:get, "#{base}/version")
      .with(headers: { 'Accept' => 'application/json' })
      .to_return(body: fixture('version.json'), headers: json.merge('X-Exponential-Schema' => '89e87004e090',
                                                                     'ETag' => '"v1"'))

    response = client.version_response

    expect(response.value).to be_a(ExponentialCMS::Version)
    expect(response.value.kernel).to eq('6.0.15stable')
    expect(response.value.api_versions).to eq([1])
    expect(response.value.graphql.enabled).to be(true)
    expect(response.schema_hash).to eq('89e87004e090')
    expect(response.etag).to eq('"v1"')
  end

  it 'reads a content with its translation and image aliases, typed, with free-form fields' do
    stub_request(:get, "#{base}/content/57")
      .with(query: { 'lang' => 'ger-DE', 'imageAliases' => 'small,large' })
      .to_return(body: fixture('content.json'), headers: json)

    content = client.content(57, lang: 'ger-DE', image_aliases: 'small,large')

    expect(content).to be_a(ExponentialCMS::Content)
    expect(content.name).to eq('About us')
    expect(content.published).to be_a(Time)
    expect(content.location).to be_a(ExponentialCMS::Location)
    expect(content.location.url_alias).to eq('About-us')
    expect(content.fields['intro']['text']).to eq('Who we are.')
    expect(content.fields['tags']).to eq(%w[company team])
  end

  it 'lists children with sort, order, classes, depth and the cursor' do
    stub_request(:get, "#{base}/locations/2/children")
      .with(query: { 'limit' => '1', 'cursor' => 'abc', 'sort' => 'PUBLISHED', 'order' => 'DESC',
                     'class' => 'article,folder', 'depth' => '2' })
      .to_return(body: fixture('children.json'), headers: json)

    page = client.children(2, limit: 1, cursor: 'abc', sort: 'PUBLISHED', order: 'DESC', classes: 'article,folder',
                              depth: 2)

    expect(page.total).to eq(3)
    expect(page.next_cursor).to eq('bG9jOjU5')
    expect(page.items.first.location).to be_nil
    expect(page.links.prev).to be_nil
  end

  it 'follows the cursors through every page' do
    last = JSON.parse(fixture('children.json')).merge('nextCursor' => nil).to_json
    stub_request(:get, "#{base}/locations/2/children").with(query: { 'limit' => '1' })
                                                     .to_return(body: fixture('children.json'), headers: json)
    stub_request(:get, "#{base}/locations/2/children").with(query: { 'limit' => '1', 'cursor' => 'bG9jOjU5' })
                                                     .to_return(body: last, headers: json)

    expect(client.each_child(2, limit: 1).map(&:id)).to eq([57, 57])
  end

  it 'resolves a path and searches' do
    stub_request(:get, "#{base}/resolve").with(query: { 'path' => '/About-us' })
                                         .to_return(body: fixture('content.json'), headers: json)
    stub_request(:get, "#{base}/search").with(query: { 'q' => 'team', 'class' => 'article', 'parentLocationId' => '2' })
                                        .to_return(body: fixture('children.json'), headers: json)

    expect(client.resolve('/About-us').id).to eq(57)
    expect(client.search('team', classes: 'article', parent_location_id: 2).items.size).to eq(1)
  end

  it 'answers not modified to a conditional request' do
    stub_request(:get, "#{base}/content/57").with(headers: { 'If-None-Match' => '"c57"' })
                                            .to_return(status: 304, headers: { 'ETag' => '"c57"' })

    response = client.content_response(57, if_none_match: '"c57"')

    expect(response).to be_not_modified
    expect(response.value).to be_nil
    expect(response.etag).to eq('"c57"')
  end

  it 'raises a ProblemError with the typed problem' do
    stub_request(:get, "#{base}/content/999")
      .to_return(status: 404, body: fixture('not-found.json'), headers: { 'Content-Type' => 'application/problem+json' })

    expect { client.content(999) }.to raise_error(ExponentialCMS::ProblemError) { |error|
      expect(error.status).to eq(404)
      expect(error.problem).to be_a(ExponentialCMS::Problem)
      expect(error.problem.code).to eq('not_found')
      expect(error.request_id).to eq('req-4711')
      expect(error.detail).to eq('No content with the id 999.')
      expect(error.message).to eq('404 Not found (not_found)')
    }
  end

  it 'reads a problem whose code is newer than the client' do
    stub_request(:get, "#{base}/classes")
      .to_return(status: 429, headers: { 'Retry-After' => '30' },
                 body: '{"type":"about:blank","title":"Slow down","status":429,"code":"quota_exceeded"}')

    expect { client.content_classes }.to raise_error(ExponentialCMS::ProblemError) { |error|
      expect(error.problem).to be_nil
      expect(error.problem_code).to eq('quota_exceeded')
      expect(error.retry_after).to eq(30)
    }
  end

  it 'keeps a server that cannot be reached an ApiError' do
    stub_request(:get, "#{base}/version").to_timeout

    expect { client.version }.to raise_error(ExponentialCMS::ApiError) { |error|
      expect(error).not_to be_a(ExponentialCMS::ProblemError)
    }
  end

  it 'keeps the port and the path of the base URL' do
    stub_request(:get, 'http://localhost:8080/site/api/content/v1/version')
      .to_return(body: fixture('version.json'), headers: json)

    expect(described_class.new('http://localhost:8080/site/api/content/v1/').version.siteaccess).to eq('site')
  end

  it 'offers the generated APIs' do
    stub_request(:get, "#{base}/version").to_return(body: fixture('version.json'), headers: json)

    expect(client.contract_api.get_version.classes).to eq(95)
  end

  it 'knows the schema hash it was generated from' do
    source = JSON.parse(File.read(File.expand_path('../schema/SOURCE.json', __dir__)))

    expect(described_class.schema_hash).to eq(source['schemaHash'])
  end

  it 'carries the version of VERSION' do
    expect(ExponentialCMS::VERSION).to eq(File.read(File.expand_path('../VERSION', __dir__)).strip)
  end
end
