const fs = require("fs");
const path = require("path");

module.exports = (req, res) => {
  const file = path.basename(String(req.query.file || ""));
  const fromRoblox = /roblox/i.test(req.headers["user-agent"] || "");
  const full = path.join(process.cwd(), "games", file);
  res.setHeader("Cache-Control", "no-store");
  res.setHeader("Content-Type", "text/plain; charset=utf-8");
  if (!fromRoblox || !/^[\w-]+\.lua$/.test(file) || !fs.existsSync(full)) {
    return res.status(404).send("404: Not Found");
  }
  res.status(200).send(fs.readFileSync(full, "utf8"));
};
