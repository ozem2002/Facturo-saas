const express = require("express");
const path = require("path");
const app = express();
const PORT = process.env.PORT || 3000;

app.get("/config.js", (_req, res) => {
  res.type("application/javascript");
  res.set("Cache-Control", "no-store");
  res.send("window.FACTURO_CONFIG = " + JSON.stringify({
    supabaseUrl: process.env.SUPABASE_URL || "",
    supabaseKey: process.env.SUPABASE_ANON_KEY || ""
  }) + ";");
});
app.use(express.static(path.join(__dirname, "public")));
app.get("/health", (_req, res) => res.json({ status: "ok" }));
app.get("*path", (_req, res) =>
  res.sendFile(path.join(__dirname, "public", "index.html"))
);
app.listen(PORT, () => console.log(`Facturo V3 listening on ${PORT}`));
