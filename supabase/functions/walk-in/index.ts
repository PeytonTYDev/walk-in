// Ask the Studio: a public, read-only MCP server for one artist's studio.
// Anyone can add this function's address to their AI chat tool as a custom
// connector and ask about the prints. Every answer is read from the live
// Supabase database at the moment of asking. There are no tools that write.
//
// This is a small hand-written MCP server (JSON-RPC over HTTP, stateless),
// so the file has no dependencies and can be deployed as it is.

const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const READ_KEY =
  Deno.env.get("SUPABASE_ANON_KEY") ??
  Deno.env.get("SUPABASE_PUBLISHABLE_KEY") ??
  Deno.env.get("PUBLISHABLE_KEY") ??
  "";
const SITE_URL = (Deno.env.get("SITE_URL") ?? "https://walk-in-studio.vercel.app").replace(/\/$/, "");

import { VIEW_HTML, VIEW_MIME, VIEW_URI } from "./view.ts";

const SERVER_INFO = { name: "walk-in", title: "Halden Print Studio", version: "1.0.0" };
const SUPPORTED_VERSIONS = ["2025-11-25", "2025-06-18", "2025-03-26", "2024-11-05"];

const INSTRUCTIONS = `This is the public connection to Halden Print Studio, a small studio where the artist Ines Halden makes limited-edition risograph and screen prints. It is a demo with invented data.

Everything you get from these tools is read live from the studio's own database, so prices and the number of prints left are exact right now. Always call a tool rather than answering from memory, and call it again if the person asks later, because the owner may have changed something.

What people can ask:
1. Finding: "What prints do you have under 100 dollars?", "Show me something with the sea in it."
2. Learning: "Tell me the story behind Low Tide No. 2", "What paper is Harbour Wall printed on?"
3. Checking: "How many of First Bus are left?", "Where can I buy it?", "How does shipping work?"

You cannot buy, reserve or change anything through this connection. When someone wants to buy, give them the purchase link for the piece. If someone asks what they can ask, call about_studio.

Welcome guide: when a person starts a conversation about the studio without a specific question (for example "hi", "what is this?", "show me the studio", "what can I do here?"), or it is their first message about the studio, call start_here first. Then greet them in two or three sentences, show the featured prints it returns, and offer the example questions it gives.`;

const TOOLS = [
  {
    name: "start_here",
    title: "Welcome to the studio",
    description:
      "The welcome guide for someone new to the studio. Call this first when a person opens a conversation about the studio, says hello, or asks what this is or what they can do. Returns a short introduction, the prints the studio recommends first (with price and prints left), and example questions to offer. In chat apps that support it, the person is also shown the pictures of the featured prints.",
    inputSchema: { type: "object", properties: {} },
    annotations: { readOnlyHint: true, openWorldHint: false },
    _meta: { ui: { resourceUri: VIEW_URI } },
  },
  {
    name: "find_pieces",
    title: "Find prints",
    description:
      "Find prints in the studio. Use for browsing and discovery: by words (subject, colour, mood, series, technique), by budget, or only those still available. With no inputs it lists every print. Returns title, series, price, prints left, a short description and an image link for each match. In chat apps that support it, the person is also shown the pictures of the matching prints in a panel next to your answer.",
    inputSchema: {
      type: "object",
      properties: {
        search: { type: "string", description: "Words to look for, such as 'sea', 'yellow', 'night' or 'screen print'. Optional." },
        max_price_usd: { type: "number", description: "Only prints at or under this price in US dollars. Optional." },
        available_only: { type: "boolean", description: "If true, leave out editions that are sold out. Optional." },
      },
    },
    annotations: { readOnlyHint: true, openWorldHint: false },
    _meta: { ui: { resourceUri: VIEW_URI } },
  },
  {
    name: "get_piece",
    title: "Learn about one print",
    description:
      "Everything about one print: the artist, the concept and the story behind it, whether it is physical or digital, exact dimensions, the date it was made, any auction date, technique, colours, paper, size, edition size, year, price, prints left, its questions and answers, the image link and the purchase link. Use when someone wants to learn about or see a specific print. In chat apps that support it, the person is also shown the picture of the print in a panel next to your answer.",
    inputSchema: {
      type: "object",
      properties: { piece: { type: "string", description: "The print's title or part of it, such as 'Low Tide No. 2' or 'harbour'." } },
      required: ["piece"],
    },
    annotations: { readOnlyHint: true, openWorldHint: false },
    _meta: { ui: { resourceUri: VIEW_URI } },
  },
  {
    name: "check_availability",
    title: "Check price and stock",
    description:
      "The current price, how many prints are left in the edition, when the listing last changed, where to buy, and the auction date if there is one. Use for quick checks such as 'is it still available?', 'how many are left?' or 'where can I buy it?'. Always call this again rather than reusing an earlier answer.",
    inputSchema: {
      type: "object",
      properties: { piece: { type: "string", description: "The print's title or part of it." } },
      required: ["piece"],
    },
    annotations: { readOnlyHint: true, openWorldHint: false },
  },
  {
    name: "about_studio",
    title: "About the studio",
    description:
      "About the studio and the artist, shipping, returns, contact, general questions and answers, and a short guide to what can be asked through this connection. Use for 'who is the artist?', 'do you ship abroad?', 'are prints signed?' or 'what can I ask you?'.",
    inputSchema: { type: "object", properties: {} },
    annotations: { readOnlyHint: true, openWorldHint: false },
  },
];

// ---------- database reads (read-only key, row level security applies) ----------

async function db(path: string): Promise<any[]> {
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${path}`, {
    headers: { apikey: READ_KEY, Authorization: `Bearer ${READ_KEY}` },
  });
  if (!res.ok) throw new Error(`The studio database did not answer (${res.status}).`);
  return await res.json();
}

// Product images are files in the public Storage bucket "art"; image_path is the file name.
const imageUrl = (p: any) => `${SUPABASE_URL}/storage/v1/object/public/art/${p.image_path}`;
const pageUrl = (p: any) => `${SITE_URL}/#${p.slug}`;
const dims = (p: any) =>
  p.format === "digital"
    ? `Digital piece${p.digital_file ? ` (${p.digital_file})` : ""}`
    : [p.width_cm, p.height_cm, p.depth_cm].filter((n: any) => n != null).join(" x ") + " cm";
const auction = (p: any) =>
  p.auction_at ? `Auction: opens ${p.auction_at}${p.auction_url ? ` at ${p.auction_url}` : ""}` : "";
const stock = (p: any) =>
  p.remaining === 0 ? `Sold out (edition of ${p.edition_size})` : `${p.remaining} left of ${p.edition_size}`;

async function allPieces(): Promise<any[]> {
  return await db("pieces?select=*&order=series.asc,title.asc");
}

async function matchPiece(name: string): Promise<{ piece?: any; others: any[] }> {
  const pieces = await allPieces();
  const q = name.trim().toLowerCase();
  const exact = pieces.find((p) => p.title.toLowerCase() === q || p.slug === q);
  if (exact) return { piece: exact, others: [] };
  const words = q.split(/[^a-z0-9]+/).filter(Boolean);
  const scored = pieces
    .map((p) => {
      const hay = `${p.title} ${p.slug}`.toLowerCase();
      return { p, score: words.filter((w) => hay.includes(w)).length };
    })
    .filter((x) => x.score > 0)
    .sort((a, b) => b.score - a.score);
  if (scored.length === 0) return { others: pieces };
  if (scored.length > 1 && scored[0].score === scored[1].score) return { others: scored.map((x) => x.p) };
  return { piece: scored[0].p, others: [] };
}

const notSure = (name: string, others: any[]) =>
  `No single print matches "${name}". The studio's prints are: ${others.map((p) => p.title).join(", ")}. Ask the person which one they mean.`;

// What a tool hands back: words for the AI, and the prints whose pictures the person should see.
type Out = { text: string; pieces?: any[]; detail?: boolean };

// The picture panel gets each print's facts, plus the image itself so it can
// be shown without the panel having to reach the internet.
async function forPanel(out: Out) {
  const list = out.pieces ?? [];
  const images: Record<string, string> = {};
  await Promise.all(list.map(async (p) => {
    try {
      const res = await fetch(imageUrl(p));
      if (!res.ok) return;
      const bytes = new Uint8Array(await res.arrayBuffer());
      if (bytes.length > 400_000) return;
      let bin = "";
      for (let i = 0; i < bytes.length; i += 8192) bin += String.fromCharCode(...bytes.subarray(i, i + 8192));
      images[p.slug] = `data:${res.headers.get("content-type") ?? "image/svg+xml"};base64,${btoa(bin)}`;
    } catch (_) { /* the panel falls back to the image link */ }
  }));
  return {
    structuredContent: {
      studio: SERVER_INFO.title,
      detail: !!out.detail,
      pieces: list.map((p) => ({
        slug: p.slug, title: p.title, series: p.series, year: p.year, artist: p.artist_name,
        technique: p.technique, size: dims(p), price_usd: p.price_usd, remaining: p.remaining,
        edition_size: p.edition_size, description: p.short_description, concept: out.detail ? p.concept : undefined,
        image: imageUrl(p), page: pageUrl(p), buy: p.remaining === 0 ? null : p.purchase_url,
      })),
    },
    _meta: { images },
  };
}

async function findPieces(args: any): Promise<Out> {
  let pieces = await allPieces();
  const total = pieces.length;
  if (args.available_only) pieces = pieces.filter((p) => p.remaining > 0);
  if (typeof args.max_price_usd === "number") pieces = pieces.filter((p) => p.price_usd <= args.max_price_usd);
  if (args.search && String(args.search).trim()) {
    const words = String(args.search).toLowerCase().split(/[^a-z0-9]+/).filter((w: string) => w.length > 1);
    const scored = pieces
      .map((p) => {
        const hay = `${p.title} ${p.series} ${p.technique} ${p.colours} ${p.short_description} ${p.concept ?? ""} ${p.story} ${p.format} ${p.artist_name ?? ""}`.toLowerCase();
        return { p, score: words.filter((w: string) => hay.includes(w)).length };
      })
      .filter((x) => x.score > 0)
      .sort((a, b) => b.score - a.score);
    pieces = scored.map((x) => x.p);
  }
  if (pieces.length === 0) {
    return { text: `No prints match that. The studio has ${total} prints in total; try find_pieces with no inputs to list them all.` };
  }
  const lines = pieces.map(
    (p) =>
      `- ${p.title} (${p.series}, ${p.year}). ${p.price_usd} USD. ${stock(p)}. ${p.technique}, ${dims(p)}. ${p.short_description}\n  Image: ${imageUrl(p)}\n  On the studio page: ${pageUrl(p)}`,
  );
  return { text: `${pieces.length} of the studio's ${total} prints match. Read live from the studio database just now.\n\n${lines.join("\n")}`, pieces };
}

async function getPiece(args: any): Promise<Out> {
  const name = String(args.piece ?? "");
  const { piece: p, others } = await matchPiece(name);
  if (!p) return { text: notSure(name, others) };
  const faqs = await db(`faqs?select=question,answer&piece_slug=eq.${encodeURIComponent(p.slug)}`);
  const faqText = faqs.length ? `\n\nQuestions about this print:\n${faqs.map((f) => `Q: ${f.question}\nA: ${f.answer}`).join("\n")}` : "";
  const text = `${p.product_name ?? p.title}
Title: ${p.title}
Artist: ${p.artist_name ?? "the studio's artist"}
Series: ${p.series} (${p.year})
Format: ${p.format === "digital" ? "Digital" : "Physical"}
Made on: ${p.created_on ?? p.year}
Price: ${p.price_usd} USD
Availability: ${stock(p)}
Technique: ${p.technique}
Colours: ${p.colours}
${p.paper ? `Paper: ${p.paper}\n` : ""}Dimensions: ${dims(p)}
Signed and numbered by hand.

About it: ${p.short_description}

The concept: ${p.concept ?? "Not written down yet."}

The story: ${p.story}${faqText}

Image: ${imageUrl(p)}
On the studio page: ${pageUrl(p)}
To buy: ${p.remaining === 0 ? "This edition is sold out. Email the studio to join the waiting list." : p.purchase_url}
${auction(p) ? auction(p) + "\n" : ""}Listing last changed: ${p.updated_at}. Read live from the studio database just now.`;
  return { text, pieces: [p], detail: true };
}

async function checkAvailability(args: any): Promise<string> {
  const name = String(args.piece ?? "");
  const { piece: p, others } = await matchPiece(name);
  if (!p) return notSure(name, others);
  return `${p.title}: ${p.price_usd} USD. ${stock(p)}.
${p.remaining === 0 ? "This edition is sold out and will not be reprinted. Email the studio to join the waiting list." : `To buy: ${p.purchase_url}`}
${auction(p) ? auction(p) + "\n" : ""}Listing last changed: ${p.updated_at}. Read live from the studio database at ${new Date().toISOString()}.`;
}

async function aboutStudio(): Promise<string> {
  const [studio] = await db("studio?select=*&id=eq.1");
  const faqs = await db("faqs?select=question,answer&piece_slug=is.null");
  const pieces = await allPieces();
  if (!studio) return "The studio has not filled in its details yet.";
  return `${studio.name}, the studio of ${studio.artist}. ${studio.location}.

${studio.about}

Prints right now: ${pieces.length} (${pieces.filter((p) => p.remaining > 0).length} still available), from ${Math.min(...pieces.map((p) => p.price_usd))} to ${Math.max(...pieces.map((p) => p.price_usd))} USD.

Shipping: ${studio.shipping}
Returns: ${studio.returns}
Contact: ${studio.contact}

General questions:
${faqs.map((f) => `Q: ${f.question}\nA: ${f.answer}`).join("\n")}

What you can ask through this connection:
1. Finding: "What prints do you have under 100 dollars?" or "Show me something with the sea in it."
2. Learning: "Tell me the story behind Low Tide No. 2" or "What paper is Harbour Wall printed on?"
3. Checking: "How many of First Bus are left?" or "Where can I buy it?"
You cannot buy or change anything here; the studio gives a purchase link instead.

Studio page: ${SITE_URL}
Note: this studio is a demo with invented data.`;
}

async function startHere(): Promise<Out> {
  const [studio] = await db("studio?select=*&id=eq.1");
  const pieces = await allPieces();
  let featured = pieces.filter((p) => p.featured && p.remaining > 0);
  if (featured.length === 0) featured = pieces.filter((p) => p.remaining > 0).slice(0, 3);
  const left = pieces.filter((p) => p.remaining > 0);
  const lines = featured.map(
    (p) => `- ${p.title} (${p.series}). ${p.price_usd} USD. ${stock(p)}. ${p.technique}, ${dims(p)}. ${p.short_description}\n  Image: ${imageUrl(p)}`,
  );
  const text = `Welcome guide for ${studio?.name ?? SERVER_INFO.title}. Read live from the studio database just now.

Who this is: ${studio?.about ?? ""}

Right now: ${pieces.length} prints, ${left.length} still available, from ${Math.min(...pieces.map((p) => p.price_usd))} to ${Math.max(...pieces.map((p) => p.price_usd))} USD.

Featured prints, chosen by the studio:
${lines.join("\n")}

Questions to offer the person (use their own words if they have a preference):
1. "Show me everything under 100 dollars."
2. "Tell me the story behind ${featured[0]?.title ?? "a print"}."
3. "Which prints are about the sea?"
4. "How many of ${featured[featured.length - 1]?.title ?? "a print"} are left, and where can I buy it?"
5. "How does shipping work?"

How to use this: greet the person in two or three sentences, name the featured prints with price and prints left, then offer three of the questions above. They cannot buy here; give the purchase link when they want to buy.
Note: this studio is a demo with invented data.`;
  return { text, pieces: featured };
}

async function callTool(name: string, args: any): Promise<Out> {
  switch (name) {
    case "start_here":
      return await startHere();
    case "find_pieces":
      return await findPieces(args ?? {});
    case "get_piece":
      return await getPiece(args ?? {});
    case "check_availability":
      return { text: await checkAvailability(args ?? {}) };
    case "about_studio":
      return { text: await aboutStudio() };
    default:
      throw new RangeError(`Unknown tool: ${name}`);
  }
}

// ---------- MCP over HTTP ----------

const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "POST, GET, OPTIONS, DELETE",
  "Access-Control-Allow-Headers":
    "content-type, accept, authorization, apikey, x-client-info, mcp-session-id, mcp-protocol-version, last-event-id",
  "Access-Control-Expose-Headers": "mcp-session-id",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...CORS, "Content-Type": "application/json" } });

const rpcError = (id: unknown, code: number, message: string) => ({ jsonrpc: "2.0", id: id ?? null, error: { code, message } });

// Ready-made starting points a person can pick in their chat app.
const PROMPTS = [
  { name: "welcome", title: "Welcome to the studio", description: "A short tour: who the artist is, featured prints and what you can ask.", text: "Welcome me to Halden Print Studio. Show me the featured prints and tell me what I can ask." },
  { name: "under_100", title: "Prints under 100 dollars", description: "See what is available on a small budget.", text: "Show me the Halden Print Studio prints under 100 dollars that are still available." },
  { name: "story", title: "The story behind a print", description: "Pick a featured print and hear its story and concept.", text: "Pick one featured print from Halden Print Studio, show it to me and tell me its story and concept." },
];

const VIEW_RESOURCE = {
  uri: VIEW_URI,
  name: "prints_panel",
  title: "Print pictures",
  description: "Shows the pictures of the prints in an answer, with title, price and prints left.",
  mimeType: VIEW_MIME,
  _meta: { ui: { csp: { resourceDomains: [SUPABASE_URL] }, prefersBorder: false } },
};

async function handleMessage(msg: any): Promise<any | null> {
  if (!msg || msg.jsonrpc !== "2.0" || typeof msg.method !== "string") {
    return rpcError(msg?.id, -32600, "Invalid request");
  }
  const isNotification = msg.id === undefined || msg.id === null;
  if (isNotification) return null;

  switch (msg.method) {
    case "initialize": {
      const asked = msg.params?.protocolVersion;
      return {
        jsonrpc: "2.0",
        id: msg.id,
        result: {
          protocolVersion: SUPPORTED_VERSIONS.includes(asked) ? asked : SUPPORTED_VERSIONS[1],
          capabilities: { tools: { listChanged: false }, resources: { listChanged: false }, prompts: { listChanged: false } },
          serverInfo: SERVER_INFO,
          instructions: INSTRUCTIONS,
        },
      };
    }
    case "ping":
      return { jsonrpc: "2.0", id: msg.id, result: {} };
    case "tools/list":
      return { jsonrpc: "2.0", id: msg.id, result: { tools: TOOLS } };
    case "tools/call": {
      const name = msg.params?.name;
      try {
        const out = await callTool(name, msg.params?.arguments);
        const extra = out.pieces?.length ? await forPanel(out) : {};
        return { jsonrpc: "2.0", id: msg.id, result: { content: [{ type: "text", text: out.text }], ...extra, isError: false } };
      } catch (err) {
        if (err instanceof RangeError) return rpcError(msg.id, -32602, err.message);
        const text = err instanceof Error ? err.message : "Something went wrong reading the studio database.";
        return { jsonrpc: "2.0", id: msg.id, result: { content: [{ type: "text", text }], isError: true } };
      }
    }
    case "resources/list":
      return { jsonrpc: "2.0", id: msg.id, result: { resources: [VIEW_RESOURCE] } };
    case "resources/templates/list":
      return { jsonrpc: "2.0", id: msg.id, result: { resourceTemplates: [] } };
    case "resources/read": {
      if (msg.params?.uri !== VIEW_URI) return rpcError(msg.id, -32002, `Resource not found: ${msg.params?.uri}`);
      return { jsonrpc: "2.0", id: msg.id, result: { contents: [{ uri: VIEW_URI, mimeType: VIEW_MIME, text: VIEW_HTML, _meta: VIEW_RESOURCE._meta }] } };
    }
    case "prompts/list":
      return { jsonrpc: "2.0", id: msg.id, result: { prompts: PROMPTS.map(({ text: _t, ...p }) => p) } };
    case "prompts/get": {
      const p = PROMPTS.find((x) => x.name === msg.params?.name);
      if (!p) return rpcError(msg.id, -32602, `Unknown prompt: ${msg.params?.name}`);
      return { jsonrpc: "2.0", id: msg.id, result: { description: p.description, messages: [{ role: "user", content: { type: "text", text: p.text } }] } };
    }
    default:
      return rpcError(msg.id, -32601, `Method not found: ${msg.method}`);
  }
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });

  if (req.method === "GET") {
    // A person opening the address in a browser gets a plain explanation.
    if ((req.headers.get("accept") ?? "").includes("text/event-stream")) {
      return new Response(null, { status: 405, headers: { ...CORS, Allow: "POST, OPTIONS" } });
    }
    return json({
      name: SERVER_INFO.title,
      what: "A public, read-only MCP connection to a demo artist's print studio. Add this address to your AI chat tool as a custom connector, then ask about the prints.",
      tools: TOOLS.map((t) => t.name),
      page: SITE_URL,
    });
  }

  if (req.method !== "POST") {
    return new Response(null, { status: 405, headers: { ...CORS, Allow: "POST, GET, OPTIONS" } });
  }

  let body: any;
  try {
    body = await req.json();
  } catch {
    return json(rpcError(null, -32700, "Parse error"), 400);
  }

  if (Array.isArray(body)) {
    const replies = (await Promise.all(body.map(handleMessage))).filter((r) => r !== null);
    return replies.length ? json(replies) : new Response(null, { status: 202, headers: CORS });
  }
  const reply = await handleMessage(body);
  return reply === null ? new Response(null, { status: 202, headers: CORS }) : json(reply);
});
