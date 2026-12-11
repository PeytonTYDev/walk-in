# Walk In

Visit an artist's studio from your own AI chat.

- **Live page:** https://walk-in-studio.vercel.app
- **Connection address (MCP):** `https://yxqvmdntfduaikhtravt.supabase.co/functions/v1/walk-in`

Built at Supabase Builder Day Seoul, 10 December 2026. The studio (Halden Print Studio), the artist and the prints are invented demo data. The connection and the database are real.

## In a real Claude chat

These are screenshots from Claude with the studio's connection added, taken on the day.

Asking what the studio can do. Claude calls the welcome guide and shows the featured prints:

![Claude showing the studio's featured prints with prices and stock, then explaining what you can ask](screens/claude-welcome.jpg)

Asking for the story behind one print:

![Claude showing the First Bus print with its price, stock and concept, then telling its story](screens/claude-first-bus.jpg)

## The idea

Give a creative artist the same technology a tech company has.

Big companies have connectors inside AI chat tools. A one-person studio usually has a website, and customers have to find it, remember it and search it for details that may be unclear or out of date. Building a web app or a mobile app is out of reach for most artists.

Walk In gives the studio one address instead. The artist shares it on their website and social profiles. A customer adds it to their AI chat once, and it stays connected. From then on they can "walk in" to the studio from their own chat whenever they like and ask about any piece.

MCP (Model Context Protocol) is the standard way an AI chat tool connects to an outside service. Walk In is a small MCP server in front of a Supabase database.

## One database, two doors

```
 Artist's AI chat                                   Customer's AI chat
        │                                                   │
        │ private, signed in                 public, no sign-in
        │ can read and change                     read-only │
        ▼                                                   ▼
┌─────────────────┐       ┌──────────────────┐      ┌─────────────────┐
│ Internal MCP    │──────►│    Supabase      │◄─────│ External MCP    │
│ (not in the     │       │    database      │      │ (Edge Function, │
│  demo yet)      │       │ pieces, stories, │      │  live)          │
└─────────────────┘       │ prices, stock    │      └─────────────────┘
                          └────────┬─────────┘
                                   │ Realtime
                                   ▼
                            The studio page
```

## How the customer uses it

1. In Claude, open **Customize**, then **Connectors**, then **Add custom connector**.
2. Paste the connection address above. There is no sign-in.
3. Start a new chat and say hello, for example "Hi, show me Halden Print Studio". The AI answers with a short welcome, the prints the studio features and a few questions to try.
4. Ask in your own words, any time:
   - "What prints do you have under 100 dollars?"
   - "Tell me the story behind Low Tide No. 2 and show me the image."
   - "How big is Harbour Wall, and what paper is it on?"
   - "How many of First Bus are left, and where can I buy it?"
   - "Who is the artist?"

The AI reads each answer from the studio's database at that moment, so prices and stock are always the latest. The connection is read-only: nobody can buy or change anything through it. It works in any tool that accepts a custom MCP connector, such as Claude, Claude Code, Cursor and VS Code.

The connection has five tools:

| Tool | What it answers |
|---|---|
| `start_here` | The welcome guide: who the artist is, the prints the studio features, and questions to try |
| `find_pieces` | Browse by words, budget or availability |
| `get_piece` | Everything about one piece: artist, concept, story, format, dimensions, price, stock, image, where to buy, auction date |
| `check_availability` | Current price, how many are left, where to buy |
| `about_studio` | The artist, shipping, returns, contact, common questions |

**Welcome guide.** When someone opens a chat about the studio without a specific question, the AI is told to call `start_here` and greet them with the featured prints and a few questions to try. The owner chooses the featured prints by setting `featured` to true on a piece. The connection also offers three ready-made starting prompts (welcome, prints under 100 dollars, the story behind a print) for chat tools that list them.

**Pictures in the chat.** `start_here`, `find_pieces` and `get_piece` come with a small picture panel (an MCP App, `supabase/functions/walk-in/view.ts`). Chat tools that support MCP Apps show it next to the answer, with each print's image, title, price and stock. Tools that do not support it still get the text and the image links.

## The studio page

The page at the top of this README is what the artist would link to. It has:

- a header drawn as ink marbling, with the studio's prints in a row beneath it;
- the connection address with a copy button and the three steps to add it;
- the gallery, read live from the database. Clicking a print opens its full listing: description, concept, story, details, questions and answers, and where to buy. The listing is read from Supabase each time it opens;
- at the bottom, a walkthrough of the project in five steps: why, how it works (one database, two doors), a chat walkthrough that calls the real connection, real Claude screenshots, and what was built with Supabase.

## How the owner uses it

Every piece lives in one Supabase database. When the owner changes a price, a stock count or a story there, the studio page and every customer's AI chat have it straight away. There is nothing else to update.

The owner can also work from their own AI chat. Supabase offers its own signed-in MCP server, so the owner can ask their AI to update a listing ("Low Tide No. 2 just sold, take one off the stock") instead of opening a dashboard. **That private side is not built into this demo yet.** In the demo the owner edits the database directly, in the Supabase table editor.

Each piece is one row, a listing with: product name, title, description, concept, story, artist name, format (physical or digital), dimensions, price, stock, where to buy, the date it was made, an optional auction date, the file name of its image, and whether the studio features it in the welcome guide. Questions and answers about a piece sit in a second table, and the studio's own details (about, shipping, returns, contact) in a third.

## Tech stack

| Layer | What we used | Why |
|---|---|---|
| **MCP (Model Context Protocol)** | A remote MCP server, written by hand with no MCP library. It answers plain web requests (JSON-RPC over HTTP) and keeps no session. It offers five **tools**, three ready-made starting **prompts**, one **resource** (the picture panel), and **instructions** that tell the AI how to behave, including calling the welcome guide first | MCP is the standard way an AI chat tool connects to an outside service. Because of it, the studio works in any chat tool that accepts a custom connector (Claude, Claude Code, Cursor, VS Code) without a separate integration for each |
| **Pictures in chat** | MCP Apps, an extension of MCP. The connection serves a small web page, and the chat tool shows it next to the answer with the piece data and images | Customers want to see the art, not read links. Tools that do not support it still get text and image links |
| **MCP hosting** | Supabase Edge Function `walk-in` (Deno, TypeScript), deployed without sign-in | One file to deploy, nothing to keep running, and it sits next to the database it reads |
| **Database** | Supabase Postgres: tables for the studio, the pieces and the questions people ask | One source of truth for the page and every customer's chat |
| **Row Level Security** | Read-only rules for the public. No rule allows a change | Read-only by rule, not by convention |
| **Storage** | The product images are files in a public bucket, `art`. Each piece's `image_path` is its file name there | One place for images; the page, the listing pop-up and the chat picture panel all show them from it |
| **Realtime** | The studio page and an open listing update by themselves when the owner changes a piece | No refresh needed |
| **Migrations and CLI** | The database structure is kept in `supabase/migrations` and applied with the Supabase CLI | Every database change is a file in the repo |
| **The page** | One HTML file, plain CSS and JavaScript, WebGL for the header, hosted on Vercel | No build step; deploys in seconds |
| **The art** | Ink marbling drawn on a canvas by code, exported with headless Chrome | No copied artwork; the same drawing as the page header |
| **Built with** | Claude Code | |

## What is in this project

| Path | What it is |
|---|---|
| `index.html`, `config.js` | The studio page: connect box, a chat walkthrough that calls the real connection, the gallery read live from the database, and the listing pop-up |
| `supabase/functions/walk-in/index.ts` | The public, read-only MCP server. Hand-written, no dependencies |
| `supabase/functions/walk-in/view.ts` | The picture panel shown inside the chat (an MCP App) |
| `supabase/schema.sql`, `supabase/migrations/` | Tables, read-only access rules, the image bucket and demo data |
| `scripts/make-art.html`, `scripts/make-art.mjs`, `art/` | The demo prints, drawn by code as ink marbling. The copies people see are served from the `v3` folder of the public Supabase Storage bucket `art` |
| `docs/product-brief.md` | The product brief and requirements |

`config.js` holds only the publishable key, which is meant to be public and can only read. There are no secret keys in this project.

## Known limits

- One demo studio only. There is no screen for an artist to add their own pieces yet.
- Pictures appear in the chat only in tools that support MCP Apps. Elsewhere the customer gets image links. The picture panel is confirmed working in Claude (see the screenshots above); other tools have not been tried.
- Search matches plain English letters. Titles in Korean or with accents are only found when typed exactly.
- Customers add the connector by hand today.
- A connection cannot speak first. The welcome guide appears on the customer's first message.
- The buy and auction links are placeholders.
