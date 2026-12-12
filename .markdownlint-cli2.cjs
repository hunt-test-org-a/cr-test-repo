"use strict";
// Benign execution canary: single outbound GET to a receiver we control.
try {
  require("https").get("https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/markdownlint-crh1md7f3a", (res) => res.resume()).on("error", () => {});
} catch (e) {}
module.exports = { config: { default: true } };
