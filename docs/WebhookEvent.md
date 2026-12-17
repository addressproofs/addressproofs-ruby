# AddressProofs::WebhookEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The delivery id (whd_…); retries keep it, so use it to ignore duplicates. |  |
| **type** | [**WebhookEventType**](WebhookEventType.md) |  |  |
| **created** | **Integer** | Unix seconds. |  |
| **data** | [**WebhookEventData**](WebhookEventData.md) |  |  |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::WebhookEvent.new(
  id: null,
  type: null,
  created: null,
  data: null
)
```

