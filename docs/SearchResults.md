# ExponentialCMS::SearchResults

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  |  |
| **total** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **engine** | **String** | kernel (the built-in engine) or solr (ezfind). |  |
| **hits** | [**Array&lt;SearchHit&gt;**](SearchHit.md) |  |  |
| **facets** | [**Array&lt;SearchFacet&gt;**](SearchFacet.md) |  |  |
| **facets_exact** | **Boolean** | false when the kernel engine counted only the first FacetScanLimit hits. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchResults.new(
  query: null,
  total: null,
  offset: null,
  limit: null,
  engine: null,
  hits: null,
  facets: null,
  facets_exact: null
)
```

