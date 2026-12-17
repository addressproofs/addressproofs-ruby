# AddressProofs::EvidenceBundle

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **object** | **String** |  | [optional] |
| **version** | **Integer** |  | [optional] |
| **organization** | **String** |  | [optional] |
| **verification** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **issued_at** | **Time** |  | [optional] |
| **expires_at** | **Time** |  | [optional] |
| **submitted_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **subject** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **statement** | **String** |  | [optional] |
| **proof_as_received** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **verification_result** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **failure_reason** | **String** |  | [optional] |
| **server_time** | **Time** |  | [optional] |
| **digest** | [**EvidenceBundleDigest**](EvidenceBundleDigest.md) |  | [optional] |
| **signature** | [**EvidenceBundleSignature**](EvidenceBundleSignature.md) |  | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::EvidenceBundle.new(
  object: null,
  version: null,
  organization: null,
  verification: null,
  issued_at: null,
  expires_at: null,
  submitted_at: null,
  completed_at: null,
  subject: null,
  statement: null,
  proof_as_received: null,
  verification_result: null,
  failure_reason: null,
  server_time: null,
  digest: null,
  signature: null
)
```

