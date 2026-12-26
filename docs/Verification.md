# AddressProofs::Verification

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **object** | **String** |  |  |
| **status** | [**VerificationStatus**](VerificationStatus.md) |  |  |
| **customer_ref** | **String** |  |  |
| **chain** | **String** |  | [optional] |
| **expected_address** | **String** |  | [optional] |
| **url** | **String** | The signing link to send to the customer, while pending. Single-use. Always null for read-only keys and in webhooks, since the link authorizes submitting a proof. It points to the shared signing page (verify.addressproofs.com) or to the organization&#39;s own signing domain. | [optional] |
| **redirect_url** | **String** |  | [optional] |
| **metadata** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **created_at** | **Time** |  |  |
| **expires_at** | **Time** |  |  |
| **submitted_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **address** | **String** | The proven address, once submitted. | [optional] |
| **wire_chain** | **String** | The chain the proof is for, e.g. BTC-mainnet, ETH-mainnet. | [optional] |
| **signature_format** | **String** | How it was proven, e.g. eip191, bip137, bip322-simple, ton-proof, test-payment, screenshot, declaration. | [optional] |
| **method** | **String** | How the customer proved it, e.g. wallet, walletconnect, hardware, air-gapped, multisig, xpub, test-payment, screenshot, declaration. | [optional] |
| **wallet** | **String** | The wallet or device name, as reported. | [optional] |
| **proves** | **String** | What the proof shows: control means the customer can move funds, view_only means they can see payments to the address but not spend from it, and null means nothing is proven yet (or the verification failed, expired or was canceled). | [optional] |
| **statement** | **String** | The exact statement the customer signed. | [optional] |
| **checks** | **Array&lt;String&gt;** | What the server verified. | [optional] |
| **on_chain_checks** | **Array&lt;String&gt;** | Checks that depend on the chain&#39;s state, for you to confirm where relevant. | [optional] |
| **xpub** | [**VerificationXpub**](VerificationXpub.md) |  | [optional] |
| **failure_reason** | **String** |  | [optional] |
| **statement_note** | **String** |  | [optional] |
| **language** | **String** |  | [optional] |
| **ai_review** | [**AiReview**](AiReview.md) |  | [optional] |
| **test_payment** | [**TestPayment**](TestPayment.md) |  | [optional] |
| **review** | [**Review**](Review.md) |  | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::Verification.new(
  id: ver_3kQ9mT2xLp8VwR4nYc6b,
  object: null,
  status: null,
  customer_ref: null,
  chain: null,
  expected_address: null,
  url: https://verify.addressproofs.com/#v&#x3D;ver_3kQ9dX2mPq7a&amp;k&#x3D;9f8c1e0b6d4a2c7e5f3b1a9d8c6e4f2a,
  redirect_url: null,
  metadata: null,
  created_at: null,
  expires_at: null,
  submitted_at: null,
  completed_at: null,
  address: null,
  wire_chain: null,
  signature_format: null,
  method: null,
  wallet: null,
  proves: null,
  statement: null,
  checks: null,
  on_chain_checks: null,
  xpub: null,
  failure_reason: null,
  statement_note: null,
  language: null,
  ai_review: null,
  test_payment: null,
  review: null
)
```

