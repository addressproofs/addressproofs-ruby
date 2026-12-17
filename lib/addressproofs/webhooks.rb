# Hand-written (kept on regeneration via .openapi-generator-ignore).
require 'openssl'

module AddressProofs
  # Checks the AddressProofs-Signature header of a webhook request:
  # t=<unix seconds>,v1=<hex HMAC-SHA256 of "<t>.<raw body>" keyed with your webhook secret>.
  module Webhooks
    # True when header is a valid, recent signature of raw_body (pass the body exactly as received).
    def self.verify(raw_body, header, secret, tolerance_seconds: 300, now: nil)
      parts = {}
      header.to_s.split(',').each do |part|
        key, value = part.split('=', 2)
        parts[key.strip] = value.strip if key && value
      end
      return false unless parts['t'] =~ /\A\d+\z/ && parts['v1'].to_s.length == 64
      t = parts['t'].to_i
      return false if ((now || Time.now.to_i) - t).abs > tolerance_seconds
      expected = OpenSSL::HMAC.hexdigest('SHA256', secret, "#{t}.#{raw_body}")
      return false unless expected.bytesize == parts['v1'].bytesize
      diff = 0
      expected.bytes.zip(parts['v1'].bytes) { |a, b| diff |= a ^ b }
      diff.zero?
    end
  end
end
