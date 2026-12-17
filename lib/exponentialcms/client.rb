# frozen_string_literal: true

require 'json'
require 'uri'
require 'exponentialcms-client'

# The Exponential content REST API. The models ({ExponentialCMS::Content}, {ExponentialCMS::ContentPage} ...) and the
# APIs ({ExponentialCMS::ContentApi} ...) are generated from the kernel's contract; {ExponentialCMS::Client} is the
# entry point written by hand.
module ExponentialCMS
  # An answer that is not a success, with the RFC 9457 problem the server sent (application/problem+json).
  #
  # {#problem} is the typed {ExponentialCMS::Problem} when the body is one this client knows; {#problem_code},
  # {#title}, {#detail} and {#request_id} are read from the body even when its code is newer than this client.
  class ProblemError < ApiError
    # @return [ExponentialCMS::Problem, nil] the typed problem
    attr_reader :problem
    # @return [String, nil] the problem's code (not_found, forbidden, rate_limited ...)
    attr_reader :problem_code
    # @return [String, nil] the problem's title
    attr_reader :title
    # @return [String, nil] the problem's detail
    attr_reader :detail
    # @return [String, nil] the problem's requestId, to find the request in the server's log
    attr_reader :request_id

    # @param error [ExponentialCMS::ApiError] the error of the generated client
    # @return [ProblemError]
    def self.from(error)
      body = parse(error.response_body)
      new(error.code, error.response_headers, error.response_body, body)
    end

    # @param body [String, nil]
    # @return [Hash, nil] the JSON object of the body
    def self.parse(body)
      json = JSON.parse(body.to_s)
      json.is_a?(Hash) ? json : nil
    rescue JSON::ParserError
      nil
    end

    # @param status [Integer] the HTTP status code
    # @param headers [Hash] the response headers
    # @param body [String, nil] the body as the server sent it
    # @param json [Hash, nil] the body as a JSON object
    def initialize(status, headers, body, json)
      @problem = typed(json)
      @problem_code = json&.fetch('code', nil)
      @title = json&.fetch('title', nil)
      @detail = json&.fetch('detail', nil)
      @request_id = json&.fetch('requestId', nil)
      @summary = [status, @title, @problem_code && "(#{@problem_code})"].compact.join(' ')
      super(code: status, response_headers: headers, response_body: body, message: @summary)
    end

    # @return [String] the status, the title and the code, e.g. "404 Not found (not_found)"
    def message
      @summary
    end

    # @return [Integer] the HTTP status code
    def status
      code
    end

    # @return [Integer, nil] seconds to wait before the next request, from Retry-After (429 Too Many Requests)
    def retry_after
      value = response_headers && response_headers['Retry-After']
      Integer(value.to_s.strip, exception: false)
    end

    private

    def typed(json)
      json && ExponentialCMS::Problem.build_from_hash(json)
    rescue ArgumentError
      nil
    end
  end

  # An answer with its status and headers. {#value} is nil only when the answer is {#not_modified?} (304, after a
  # conditional request with if_none_match).
  Response = Struct.new(:value, :status, :headers) do
    # @return [Boolean] true for 304 Not Modified: what was read before with {#etag} is still current
    def not_modified?
      status == 304
    end

    # @return [String, nil] the ETag, to send as if_none_match next time
    def etag
      header('ETag')
    end

    # @return [String, nil] the schema hash of the server's contract (X-Exponential-Schema)
    def schema_hash
      header('X-Exponential-Schema')
    end

    # @return [Array<String>] the cache tags of the answer (X-Exponential-Cache-Tags)
    def cache_tags
      header('X-Exponential-Cache-Tags').to_s.split(/[,\s]+/).reject(&:empty?)
    end

    # @param name [String] the header name, in any case
    # @return [String, nil] the header's value
    def header(name)
      return nil unless headers

      match = headers.find { |key, _| key.to_s.casecmp?(name) }
      match && Array(match[1]).first
    end
  end

  # The Exponential content REST API (/api/content/v1).
  #
  # @example
  #   client = ExponentialCMS::Client.new('https://www.example.com/api/content/v1')
  #   client.children(2, limit: 10).items.each { |item| puts item.name }
  #   client.each_child(2) { |item| puts item.name } # every child, page by page
  #
  # Every method raises {ExponentialCMS::ProblemError} for an answer that is not a success, and
  # {ExponentialCMS::ApiError} when the server cannot be reached.
  class Client
    # @return [ExponentialCMS::ApiClient] the generated API client (its {ExponentialCMS::Configuration} is #config)
    attr_reader :api_client
    # @return [ExponentialCMS::ContractApi] the generated contract operations
    attr_reader :contract_api
    # @return [ExponentialCMS::ContentApi] the generated content operations
    attr_reader :content_api
    # @return [ExponentialCMS::ClassesApi] the generated class operations
    attr_reader :classes_api

    # The schema hash of the contract this client was generated from (schemaHash of schema/SOURCE.json). When the
    # server's X-Exponential-Schema differs, the installation serves a newer contract.
    #
    # @return [String]
    def self.schema_hash
      @schema_hash ||= JSON.parse(File.read(File.expand_path('../../schema/SOURCE.json', __dir__))).fetch('schemaHash')
    end

    # @param base_url [String] the API root of the installation, e.g. https://www.example.com/api/content/v1
    # @param timeout [Numeric, nil] seconds a request may take
    # @yieldparam connection [Faraday::Connection] to add middleware or choose another adapter
    def initialize(base_url, timeout: nil, &faraday)
      @api_client = ApiClient.new(self.class.configuration(base_url, timeout, &faraday))
      @contract_api = ContractApi.new(@api_client)
      @content_api = ContentApi.new(@api_client)
      @classes_api = ClassesApi.new(@api_client)
    end

    # The configuration of the generated client for an API root.
    # @param base_url [String] the API root, e.g. https://www.example.com/api/content/v1
    # @param timeout [Numeric, nil] seconds a request may take
    # @return [ExponentialCMS::Configuration]
    def self.configuration(base_url, timeout = nil, &faraday)
      uri = URI.parse(base_url)
      raise ArgumentError, "not an http(s) URL: #{base_url}" unless %w[http https].include?(uri.scheme)

      Configuration.new.tap do |config|
        config.scheme = uri.scheme
        config.host = uri.port == uri.default_port ? uri.host : "#{uri.host}:#{uri.port}"
        config.base_path = uri.path
        config.timeout = timeout if timeout
        config.configure_faraday_connection(&faraday) if faraday
      end
    end

    # The API version, the kernel version and the schema hashes (GET /version).
    # @return [ExponentialCMS::Version]
    def version
      version_response.value
    end

    # {#version} with the answer's status and headers.
    # @return [ExponentialCMS::Response]
    def version_response
      send_request { @contract_api.get_version_with_http_info }
    end

    # A content by its id (GET /content/{contentId}).
    # @param content_id [Integer]
    # @param lang [String, nil] the translation to read (eng-GB); default: the siteaccess languages in order
    # @param image_aliases [String, nil] comma separated image aliases each image field lists
    # @return [ExponentialCMS::Content]
    def content(content_id, lang: nil, image_aliases: nil)
      content_response(content_id, lang: lang, image_aliases: image_aliases).value
    end

    # {#content}, conditional: with if_none_match (an ETag read before) the answer is not_modified? when nothing
    # changed.
    # @return [ExponentialCMS::Response]
    def content_response(content_id, lang: nil, image_aliases: nil, if_none_match: nil)
      send_request do
        @content_api.get_content_with_http_info(content_id, read_options(lang, image_aliases, if_none_match))
      end
    end

    # A content by its remote id (GET /content/remote/{remoteId}).
    # @param remote_id [String]
    # @return [ExponentialCMS::Content]
    def content_by_remote_id(remote_id, lang: nil, image_aliases: nil)
      content_by_remote_id_response(remote_id, lang: lang, image_aliases: image_aliases).value
    end

    # {#content_by_remote_id}, conditional (see {#content_response}).
    # @return [ExponentialCMS::Response]
    def content_by_remote_id_response(remote_id, lang: nil, image_aliases: nil, if_none_match: nil)
      send_request do
        @content_api.get_content_by_remote_id_with_http_info(remote_id,
                                                             read_options(lang, image_aliases, if_none_match))
      end
    end

    # The content of a location (GET /locations/{locationId}).
    # @param location_id [Integer]
    # @return [ExponentialCMS::Content]
    def location(location_id, lang: nil, image_aliases: nil)
      location_response(location_id, lang: lang, image_aliases: image_aliases).value
    end

    # {#location}, conditional (see {#content_response}).
    # @return [ExponentialCMS::Response]
    def location_response(location_id, lang: nil, image_aliases: nil, if_none_match: nil)
      send_request do
        @content_api.get_location_with_http_info(location_id, read_options(lang, image_aliases, if_none_match))
      end
    end

    # The children of a location, a page at a time (GET /locations/{locationId}/children).
    # @param location_id [Integer]
    # @param limit [Integer, nil] items per page
    # @param offset [Integer, nil] items to skip
    # @param cursor [String, nil] the next_cursor of the page before (instead of offset)
    # @param sort [String, nil] PATH, PUBLISHED, MODIFIED, SECTION, DEPTH, CLASS_IDENTIFIER, CLASS_NAME, PRIORITY,
    #   NAME or NODE_ID; default: the sorting of the parent location
    # @param order [String, nil] ASC or DESC
    # @param classes [String, nil] comma separated class identifiers: only these
    # @param depth [Integer, nil] how deep below the location (1 to 10, default 1)
    # @return [ExponentialCMS::ContentPage]
    def children(location_id, lang: nil, image_aliases: nil, limit: nil, offset: nil, cursor: nil, sort: nil,
                 order: nil, classes: nil, depth: nil)
      options = compact(lang: lang, image_aliases: image_aliases, limit: limit, offset: offset, cursor: cursor,
                        sort: sort, order: order, _class: classes, depth: depth)
      send_request { @content_api.list_children_with_http_info(location_id, options) }.value
    end

    # Every child of a location, following the cursors page by page.
    # @param location_id [Integer]
    # @param options [Hash] the keyword arguments of {#children}, except cursor and offset
    # @yieldparam item [ExponentialCMS::Content]
    # @return [Enumerator<ExponentialCMS::Content>] without a block
    def each_child(location_id, **options, &block)
      return enum_for(:each_child, location_id, **options) unless block

      cursor = nil
      loop do
        page = children(location_id, **options, cursor: cursor)
        page.items.each(&block)
        cursor = page.next_cursor
        break if cursor.nil? || page.items.empty?
      end
    end

    # The content at a URL alias of the site, e.g. /About-us (GET /resolve). The alias is sent as urlAlias and as
    # path: a kernel before the 6.0.15 contract knows only path, a current one takes urlAlias when both are sent.
    # @param path [String]
    # @return [ExponentialCMS::Content]
    def resolve(path, lang: nil, image_aliases: nil)
      resolve_response(path, lang: lang, image_aliases: image_aliases).value
    end

    # {#resolve}, conditional (see {#content_response}).
    # @return [ExponentialCMS::Response]
    def resolve_response(path, lang: nil, image_aliases: nil, if_none_match: nil)
      options = read_options(lang, image_aliases, if_none_match).merge(url_alias: path, path: path)
      send_request { @content_api.resolve_path_with_http_info(options) }
    end

    # A full text search (GET /search).
    # @param query [String] the words to search for
    # @param classes [String, nil] comma separated class identifiers: only these
    # @param parent_location_id [Integer, nil] only items below this location
    # @return [ExponentialCMS::ContentPage]
    def search(query, classes: nil, parent_location_id: nil, lang: nil, image_aliases: nil, limit: nil, offset: nil,
               cursor: nil)
      options = compact(_class: classes, parent_location_id: parent_location_id, lang: lang,
                        image_aliases: image_aliases, limit: limit, offset: offset, cursor: cursor)
      send_request { @content_api.search_with_http_info(query, options) }.value
    end

    # Every content class the API exposes (GET /classes).
    # @return [ExponentialCMS::ContentClassList]
    def content_classes
      send_request { @classes_api.list_classes_with_http_info }.value
    end

    # A content class by its identifier (GET /classes/{identifier}).
    # @param identifier [String]
    # @return [ExponentialCMS::ContentClass]
    def content_class(identifier)
      send_request { @classes_api.get_class_with_http_info(identifier) }.value
    end

    private

    # The generated client parses JSON with symbol keys; the fields of a content (whose shape depends on its class)
    # are given with string keys at every depth, as JSON names them.
    def with_string_keys(data)
      contents = data.respond_to?(:items) ? Array(data.items) : [data]
      contents.each do |content|
        content.fields = deep_string_keys(content.fields) if content.respond_to?(:fields=) && content.fields
      end
      data
    end

    def deep_string_keys(value)
      case value
      when Hash then value.to_h { |key, item| [key.to_s, deep_string_keys(item)] }
      when Array then value.map { |item| deep_string_keys(item) }
      else value
      end
    end

    def read_options(lang, image_aliases, if_none_match)
      compact(lang: lang, image_aliases: image_aliases, if_none_match: if_none_match)
    end

    def compact(**options)
      options.compact
    end

    def send_request
      data, status, headers = yield
      Response.new(with_string_keys(data), status, headers)
    rescue ProblemError
      raise
    rescue ApiError => e
      raise unless e.code.is_a?(Integer) && e.code.positive?
      return Response.new(nil, e.code, e.response_headers) if e.code == 304

      raise ProblemError.from(e)
    end
  end
end
