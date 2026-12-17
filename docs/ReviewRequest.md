# AddressProofs::ReviewRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **decision** | **String** |  |  |
| **note** | **String** | Required to reject; shown on the verification. Longer notes are cut at 500 characters. | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::ReviewRequest.new(
  decision: null,
  note: null
)
```

