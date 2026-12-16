# frozen_string_literal: true

require 'webmock/rspec'
require 'exponentialcms/client'

WebMock.disable_net_connect!

module Fixtures
  def fixture(name)
    File.read(File.join(__dir__, 'fixtures', name))
  end
end

RSpec.configure do |config|
  config.include Fixtures
  config.disable_monkey_patching!
  config.expect_with(:rspec) { |c| c.syntax = :expect }
  config.order = :random
end
