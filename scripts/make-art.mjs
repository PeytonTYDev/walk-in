// Saves the demo prints as JPEG files in art/. The drawing itself is done by
// scripts/make-art.html (open it in a browser to see it); this script runs it
// in Chrome without a window and writes out the pictures it draws.
import { execFileSync } from "node:child_process";
import { mkdirSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

const chrome = process.env.CHROME ?? "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
const page = new URL("./make-art.html", import.meta.url).href;
const out = new URL("../art/", import.meta.url);
mkdirSync(out, { recursive: true });

const dom = execFileSync(chrome, ["--headless=new", "--disable-gpu", "--virtual-time-budget=60000", "--dump-dom", page], { maxBuffer: 64 * 1024 * 1024, stdio: ["ignore", "pipe", "ignore"] }).toString();
let count = 0;
for (const [, slug, data] of dom.matchAll(/<pre[^>]*data-slug="([a-z0-9-]+)"[^>]*>data:image\/jpeg;base64,([^<]+)<\/pre>/g)) {
  const bytes = Buffer.from(data, "base64");
  writeFileSync(new URL(`${slug}.jpg`, out), bytes);
  console.log("drew", slug, Math.round(bytes.length / 1024) + " KB");
  count++;
}
if (count !== 8) { console.error(`expected 8 prints, got ${count}`); process.exit(1); }
