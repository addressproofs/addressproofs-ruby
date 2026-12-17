# AddressProofs::CustomerClosure

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref** | **String** |  |  |
| **closed_at** | **Time** |  |  |
| **delete_after** | **Time** | When the records become due for deletion under your retention rule; null if the rule doesn&#39;t count from closure. | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::CustomerClosure.new(
  customer_ref: null,
  closed_at: null,
  delete_after: null
)
```

