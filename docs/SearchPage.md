# ExponentialCMS::SearchPage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **requested** | **Boolean** | A search was asked for (false: the empty page). |  |
| **engine** | **String** | kernel (the built-in engine) or ezfind. |  |
| **text** | **String** |  |  |
| **text_shortened** | **Boolean** |  |  |
| **failed** | **Boolean** | The engine could not run the search. |  |
| **total** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** | Hits per page. |  |
| **sort** | **String** | The sort order in effect (name_asc, modified_desc, ...). |  |
| **sorts** | **Array&lt;String&gt;** | The sort orders the engine offers, in the order of the filter bar. |  |
| **has_filters** | **Boolean** |  |  |
| **query** | **String** | This search as view parameters without the page: the suffix of the pager&#39;s addresses. |  |
| **chips** | [**Array&lt;SearchPageLink&gt;**](SearchPageLink.md) | The active filters, each linking to the search without it. |  |
| **spellcheck** | [**SearchPageLink**](SearchPageLink.md) |  |  |
| **subtrees** | **Array&lt;Integer&gt;** | The node ids the search is limited to by the request. |  |
| **class_groups** | [**Array&lt;SearchPageClassGroup&gt;**](SearchPageClassGroup.md) | The content type filter as the site&#39;s search page offers it ([SiteSearchSuggestSettings] ExcludeClasses, IncludeClasses; classes without hits left out where the engine counts them). |  |
| **hits** | [**Array&lt;SearchPageHit&gt;**](SearchPageHit.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchPage.new(
  requested: null,
  engine: null,
  text: null,
  text_shortened: null,
  failed: null,
  total: null,
  offset: null,
  limit: null,
  sort: null,
  sorts: null,
  has_filters: null,
  query: null,
  chips: null,
  spellcheck: null,
  subtrees: null,
  class_groups: null,
  hits: null
)
```

