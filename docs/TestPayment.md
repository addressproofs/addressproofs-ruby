# AddressProofs::TestPayment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **chain** | **String** |  | [optional] |
| **chain_id** | **Integer** |  | [optional] |
| **to** | **String** | Your deposit address. | [optional] |
| **memo** | **String** |  | [optional] |
| **amount** | **String** | The exact amount asked for. | [optional] |
| **amount_base_units** | **String** |  | [optional] |
| **from** | **String** | The customer&#39;s address. | [optional] |
| **txid** | **String** |  | [optional] |
| **deadline** | **Time** |  | [optional] |
| **found** | [**TestPaymentFound**](TestPaymentFound.md) |  | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::TestPayment.new(
  chain: null,
  chain_id: null,
  to: null,
  memo: null,
  amount: null,
  amount_base_units: null,
  from: null,
  txid: null,
  deadline: null,
  found: null
)
```

