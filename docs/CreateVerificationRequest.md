# AddressProofs::CreateVerificationRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref** | **String** | Your reference for the customer: 1-64 characters from A-Z a-z 0-9 . _ : @ / -. Shown to the customer and signed in the statement; don&#39;t put personal data in it. |  |
| **chain** | **String** | Skip the chain picker and only accept proofs for this chain: a chain id (bitcoin, solana, cosmos-hub, lightning), a ticker (btc, sol), evm, an EVM network (base, arbitrum) or evm:&lt;chainId&gt;. A proof for another chain is refused; any EVM network satisfies an EVM chain. | [optional] |
| **expected_address** | **String** | If set, a proof for any other address fails. | [optional] |
| **redirect_url** | **String** | Where the signing page sends the customer afterwards. https only (http only for localhost). | [optional] |
| **metadata** | **Hash&lt;String, Object&gt;** | Your own data, returned as is. At most 4 KB of JSON. | [optional] |
| **statement_note** | **String** | A short note added to the signed statement: up to 140 printable ASCII characters, without { }. | [optional] |
| **expires_in_minutes** | **Integer** | How long the link stays open (default: the organization&#39;s setting). | [optional] |
| **language** | **String** | The signing page&#39;s language (default: the customer&#39;s browser). | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::CreateVerificationRequest.new(
  customer_ref: cust_8213,
  chain: ethereum,
  expected_address: null,
  redirect_url: null,
  metadata: null,
  statement_note: null,
  expires_in_minutes: null,
  language: null
)
```

