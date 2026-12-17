# AddressProofs::Coverage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **object** | **String** |  |  |
| **verification** | **String** |  |  |
| **address** | **String** |  |  |
| **covered** | **Boolean** |  |  |
| **path** | **String** | The derivation path below the proven key (e.g. 0/12), when covered. | [optional] |
| **reason** | **String** | Why not, when not covered. | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::Coverage.new(
  object: null,
  verification: null,
  address: null,
  covered: null,
  path: null,
  reason: null
)
```

