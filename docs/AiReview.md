# AddressProofs::AiReview

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model** | **String** |  | [optional] |
| **at** | **Time** |  | [optional] |
| **findings** | [**AiReviewFindings**](AiReviewFindings.md) |  | [optional] |
| **address_match** | **Boolean** |  | [optional] |
| **app** | [**AiReviewApp**](AiReviewApp.md) |  | [optional] |
| **error** | **String** |  | [optional] |
| **inference_geo** | **String** | Where the Claude API ran the check, as it reported it (requested: us). | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::AiReview.new(
  model: null,
  at: null,
  findings: null,
  address_match: null,
  app: null,
  error: null,
  inference_geo: null
)
```

