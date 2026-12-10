// The picture panel a customer sees inside their AI chat (an "MCP App").
// The chat app loads this small page next to the answer and hands it the
// same result the AI got; the page shows each print's image with its title,
// price and stock. It talks to the chat app only, never to the internet.
export const VIEW_URI = "ui://walk-in/prints.html";
export const VIEW_MIME = "text/html;profile=mcp-app";

export const VIEW_HTML = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Halden Print Studio</title>
<style>
  :root { --bg: #000; --panel: #0a0a0a; --line: #2a2a2a; --ink: #f4f4f2; --soft: #9a9a96; --warn: #f2b84b; }
  :root.light { --bg: #fff; --panel: #f6f5f1; --line: #dddcd6; --ink: #111; --soft: #6b6b67; --warn: #a86a00; }
  * { box-sizing: border-box; }
  html, body { margin: 0; background: transparent; }
  body { font: 14px/1.45 "Helvetica Neue", Helvetica, Arial, sans-serif; color: var(--ink); }
  #root { background: var(--bg); border: 1px solid var(--line); border-radius: 12px; overflow: hidden; }
  .head { display: flex; justify-content: space-between; gap: 12px; padding: 10px 14px; border-bottom: 1px solid var(--line); color: var(--soft); font: 10.5px/1.4 ui-monospace, Menlo, monospace; text-transform: uppercase; letter-spacing: .08em; }
  .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 1px; background: var(--line); }
  .card { background: var(--bg); display: flex; flex-direction: column; }
  .frame { background: var(--panel); padding: 16px; display: flex; align-items: center; justify-content: center; height: 220px; }
  .frame img { max-width: 100%; max-height: 100%; display: block; }
  .info { padding: 10px 12px 12px; display: flex; flex-direction: column; gap: 4px; flex: 1; border-top: 1px solid var(--line); }
  .info b { font-weight: 400; font-size: 15px; text-transform: uppercase; letter-spacing: -0.02em; line-height: 1.1; }
  .meta { color: var(--soft); font-size: 12px; }
  .row { display: flex; justify-content: space-between; align-items: center; gap: 8px; margin-top: auto; padding-top: 8px; font: 12px/1 ui-monospace, Menlo, monospace; }
  .badge { border: 1px solid var(--line); border-radius: 999px; padding: 4px 8px; font-size: 10px; text-transform: uppercase; letter-spacing: .06em; white-space: nowrap; }
  .badge.low { border-color: var(--warn); color: var(--warn); }
  .badge.out { color: var(--soft); text-decoration: line-through; }
  .one { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); }
  .one .frame { height: auto; min-height: 320px; padding: 22px; border-right: 1px solid var(--line); }
  .one .frame img { max-height: 420px; }
  .one .info { border-top: 0; padding: 18px; gap: 8px; }
  .one .row { margin-top: 0; }
  .one .info b { font-size: 26px; font-weight: 300; letter-spacing: -0.04em; }
  .one p { margin: 6px 0 0; font-size: 13.5px; }
  .one p.c { font-family: Georgia, serif; font-style: italic; font-size: 15px; }
  a.buy { display: inline-block; margin-top: 10px; align-self: flex-start; color: var(--bg); background: var(--ink); text-decoration: none; border-radius: 999px; padding: 9px 14px; font: 10.5px/1 ui-monospace, Menlo, monospace; text-transform: uppercase; letter-spacing: .08em; cursor: pointer; }
  .wait { padding: 18px 14px; color: var(--soft); }
  @media (max-width: 520px) { .one { grid-template-columns: 1fr; } .one .frame { border-right: 0; border-bottom: 1px solid var(--line); min-height: 0; } }
</style>
</head>
<body>
<div id="root"><div class="wait">Loading the prints…</div></div>
<script>
(function () {
  var root = document.getElementById("root");
  var nextId = 1, waiting = {};
  function post(msg) { window.parent.postMessage(msg, "*"); }
  function request(method, params) {
    var id = nextId++;
    post({ jsonrpc: "2.0", id: id, method: method, params: params });
    return new Promise(function (ok, fail) { waiting[id] = [ok, fail]; });
  }
  function notify(method, params) { post({ jsonrpc: "2.0", method: method, params: params || {} }); }
  function esc(s) { return String(s == null ? "" : s).replace(/[&<>"']/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]; }); }
  function theme(ctx) { if (ctx && ctx.theme) document.documentElement.classList.toggle("light", ctx.theme === "light"); }
  function badge(p) {
    if (p.remaining === 0) return '<span class="badge out">Sold out</span>';
    return '<span class="badge' + (p.remaining <= 5 ? " low" : "") + '">' + p.remaining + " left of " + p.edition_size + "</span>";
  }
  function settle() {
    size();
    var im = root.querySelectorAll("img");
    for (var i = 0; i < im.length; i++) im[i].addEventListener("load", size);
    setTimeout(size, 300);
  }
  function render(result) { draw(result); settle(); }
  function draw(result) {
    var data = (result && result.structuredContent) || {};
    var list = data.pieces || [];
    var pics = (result && result._meta && result._meta.images) || {};
    if (!list.length) { root.innerHTML = '<div class="wait">No pictures to show for this answer.</div>'; return; }
    function pic(p) { return '<div class="frame"><img src="' + esc(pics[p.slug] || p.image) + '" alt="' + esc(p.title + ": " + p.description) + '"></div>'; }
    var head = '<div class="head"><span>' + esc(data.studio || "Studio") + '</span><span>Read live just now</span></div>';
    if (list.length === 1 && data.detail) {
      var p = list[0];
      root.innerHTML = head + '<div class="one">' + pic(p) + '<div class="info"><span class="meta">' + esc(p.series) + ", " + esc(p.year) + " · " + esc(p.artist || "") + "</span><b>" + esc(p.title) + '</b><span class="meta">' + esc(p.technique) + " · " + esc(p.size) + '</span><div class="row"><span>$' + esc(p.price_usd) + "</span>" + badge(p) + "</div><p>" + esc(p.description) + "</p>" + (p.concept ? '<p class="c">' + esc(p.concept) + "</p>" : "") + (p.buy ? '<a class="buy" data-url="' + esc(p.buy) + '">Where to buy</a>' : "") + "</div></div>";
    } else {
      root.innerHTML = head + '<div class="grid">' + list.map(function (p) {
        return '<div class="card">' + pic(p) + '<div class="info"><b>' + esc(p.title) + '</b><span class="meta">' + esc(p.technique) + " · " + esc(p.size) + '</span><div class="row"><span>$' + esc(p.price_usd) + "</span>" + badge(p) + "</div></div></div>";
      }).join("") + "</div>";
    }
  }
  root.addEventListener("click", function (e) {
    var a = e.target.closest ? e.target.closest("[data-url]") : null;
    if (a) request("ui/open-link", { url: a.getAttribute("data-url") }).catch(function () {});
  });
  window.addEventListener("message", function (e) {
    var m = e.data;
    if (!m || m.jsonrpc !== "2.0") return;
    if (m.id != null && !m.method && waiting[m.id]) {
      var w = waiting[m.id]; delete waiting[m.id];
      if (m.error) w[1](m.error); else w[0](m.result);
      return;
    }
    if (m.method === "ui/notifications/tool-result") render(m.params);
    else if (m.method === "ui/notifications/host-context-changed") theme(m.params);
    else if (m.method === "ping" && m.id != null) post({ jsonrpc: "2.0", id: m.id, result: {} });
    else if (m.method === "ui/resource-teardown" && m.id != null) post({ jsonrpc: "2.0", id: m.id, result: {} });
  });
  var last = 0, started = false;
  function size() {
    if (!started) return;
    var h = Math.ceil(Math.max(root.getBoundingClientRect().height, document.body.scrollHeight));
    if (h && h !== last) { last = h; notify("ui/notifications/size-changed", { width: Math.ceil(document.documentElement.scrollWidth), height: h }); }
  }
  request("ui/initialize", {
    appInfo: { name: "walk-in-prints", version: "1.0.0" },
    appCapabilities: { availableDisplayModes: ["inline"] },
    protocolVersion: "2026-01-26"
  }).then(function (res) {
    theme(res && res.hostContext);
    notify("ui/notifications/initialized");
    started = true;
    if (window.ResizeObserver) new ResizeObserver(size).observe(root);
    size();
  }).catch(function () {});
})();
</script>
</body>
</html>
`;
