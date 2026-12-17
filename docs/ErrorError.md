# AddressProofs::ErrorError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **message** | **String** | What went wrong, for people. |  |
| **param** | **String** | The request field the error is about, when there is one. | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::ErrorError.new(
  type: null,
  message: null,
  param: null
)
```

