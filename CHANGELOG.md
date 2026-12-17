# Changelog

## 0.0.2

- Updated: The client is generated from the kernel's extended contract `share/api/exponential-extended.openapi.json`
  (schema `50720e4973cc`, published by se7enxweb/exponential since `d867300022`), every kernel feature set, instead of the core document (schema
  `da5fb4df49c5`). The scripts take `CONTRACT=core|extended`; this client defaults to extended.
- Added: The operations of the editorial, media and access feature sets (drafts, versions, diff, locks, locations,
  translations, approval, scheduling, preview tokens, uploads, image aliases and focal points, access checks) and every
  other kernel feature set of the extended contract.
- Updated: `GET /resolve` takes `urlAlias`; `path` is deprecated and still accepted.
- Updated: `Content` is one object schema instead of an `allOf`, every cacheable GET takes `If-None-Match`, and eztags
  fields carry `<field>_tags`.
- Updated: `ExponentialCMS::Client#resolve` sends the address as both `urlAlias` and `path`, so it reads the same
  content on installations before the 6.0.15 contract (which know only `path`) and on current ones (which take
  `urlAlias` when both are sent). The generated `resolve_path` now takes both as options.

## 0.0.1

- Added: The Ruby client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0 (Faraday 2): typed model classes for Ruby 3.1+.
- Added: `ExponentialCMS::Client`: keyword arguments for every parameter, `each_child` through the cursors,
  conditional requests (`ExponentialCMS::Response`) and RFC 9457 problems as `ExponentialCMS::ProblemError`.
- Added: CI validates the contract, checks that the generated client is current, runs RSpec with WebMock, RuboCop and
  YARD on Ruby 3.1 to 3.4 and builds the gem; the Contract workflow regenerates the client from the kernel's current
  contract and opens a pull request; the release workflow attaches the gem to the GitHub release and publishes it to
  RubyGems with trusted publishing.
