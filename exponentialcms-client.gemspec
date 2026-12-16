# frozen_string_literal: true

require_relative 'lib/exponentialcms-client/version'

Gem::Specification.new do |s|
  s.name = 'exponentialcms-client'
  s.version = ExponentialCMS::VERSION
  s.authors = ['7x']
  s.email = ['info@se7enx.com']
  s.summary = 'Ruby client of the Exponential CMS content REST API'
  s.description = 'The content REST API (/api/content/v1) of Exponential, generated from the kernel\'s headless ' \
                  'contract (OpenAPI 3.1): typed models, Faraday, RFC 9457 problems as exceptions.'
  s.homepage = 'https://github.com/se7enxweb/exponentialcms-client-ruby'
  # MIT OR LGPL-2.1-or-later OR GPL-2.0-or-later, at your choice (LICENSING.md)
  s.licenses = ['MIT', 'LGPL-2.1-or-later', 'GPL-2.0-or-later']
  s.required_ruby_version = '>= 3.1'
  s.metadata = {
    'homepage_uri' => s.homepage,
    'source_code_uri' => s.homepage,
    'changelog_uri' => "#{s.homepage}/blob/main/CHANGELOG.md",
    'documentation_uri' => 'https://rubydoc.info/gems/exponentialcms-client',
    'bug_tracker_uri' => "#{s.homepage}/issues",
    'rubygems_mfa_required' => 'true'
  }

  s.files = Dir['lib/**/*.rb', 'docs/*.md', 'schema/SOURCE.json', 'LICENSES/*', 'LICENSE-*',
                'README.md', 'CHANGELOG.md', 'LICENSING.md', '.yardopts']
  s.require_paths = ['lib']

  s.add_dependency 'faraday', '>= 2.0', '< 3'
  s.add_dependency 'faraday-multipart', '~> 1.0'
  s.add_dependency 'logger', '~> 1.5'
  s.add_dependency 'marcel', '~> 1.0'
end
