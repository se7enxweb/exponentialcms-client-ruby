# Changelog

## 0.0.1

- Added: The Ruby client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0 (Faraday 2): typed model classes for Ruby 3.1+.
- Added: `ExponentialCMS::Client`: keyword arguments for every parameter, `each_child` through the cursors,
  conditional requests (`ExponentialCMS::Response`) and RFC 9457 problems as `ExponentialCMS::ProblemError`.
- Added: CI validates the contract, checks that the generated client is current, runs RSpec with WebMock, RuboCop and
  YARD on Ruby 3.1 to 3.4 and builds the gem; the Contract workflow regenerates the client from the kernel's current
  contract and opens a pull request; the release workflow attaches the gem to the GitHub release and publishes it to
  RubyGems with trusted publishing.
