# Walk In

Visit an artist's studio from your own AI chat. Built at Supabase Builder Day Seoul, 10 December 2026, in a 90-minute window.

The studio (Halden Print Studio), the artist and the prints are invented demo data. The connection and the database are real.

**Contents:** [At a glance](#at-a-glance) · [In a real Claude chat](#in-a-real-claude-chat) · [1. The idea](#1-the-idea) · [2. How it works](#2-how-it-works) · [3. What it is built with](#3-what-it-is-built-with) · [4. How a customer uses it](#4-how-a-customer-uses-it) · [5. How it looks](#5-how-it-looks) · [6. How the 90 minutes went](#6-how-the-90-minutes-went) · [7. How Peyton directed the build](#7-how-peyton-directed-the-build) · [8. What is not done](#8-what-is-not-done-said-plainly) · [9. The next build](#9-the-next-build-the-owners-door) · [10. What is in this project](#10-what-is-in-this-project) · [11. Setup](#11-setup) · [12. Connection instructions](#12-the-instructions-the-connection-gives-the-ai)

## At a glance

**What it does.** An artist shares one address. A customer adds it to their AI chat once, then asks about any piece whenever they like: the story, the price, the size, how many are left, where to buy, with pictures. Every answer is read from the artist's own database at that moment.

**For whom.** Solo artists who sell small editions, and the regulars who follow them and already use an AI chat tool.

**What it replaced.** Nothing yet; it is a demo with an invented studio. It is aimed at the repeat questions an artist answers by message (how big, any left, how do I buy) and at the web or phone app a one-person studio cannot build.

**Result.** Submitted on time. The connection works in Claude on desktop and web, with pictures, confirmed by screenshots on the day. Read-only confirmed by test. No artist or customer has used it; nothing about demand is measured.

**Runs on.** Supabase (database, Edge Function, Storage, Realtime) and Vercel for the page, running cost not measured. The customer brings their own AI chat (Claude). Built with Claude Code.

**Status.** Working demo. 10 December 2026. The owner's side (changing prices and stock from a chat) is not built; it is the next build.

| | |
|---|---|
| **Event** | Supabase Builder Day Seoul, 10 December 2026 |
| **Build window** | 19:31 to 21:01 Seoul time (90 minutes) |
| **Builder** | [Peyton Ong](https://github.com/PeytonTYDev), working with Claude Code |
| **Live page** | https://walk-in-studio.vercel.app |
| **Code (public)** | https://github.com/PeytonTYDev/walk-in |
| **Entry and voting page** | https://supabase.com/builderday/city/seoul/p/walk-in-visit-an-artist-s-studio-from-y |
| **A real Claude chat** | https://claude.ai/share/bf2227fb-eb65-4816-b6c8-f777955c1ea9 (a full chat with the connector, shared from Claude) |
| **Connection address** | `https://yxqvmdntfduaikhtravt.supabase.co/functions/v1/walk-in` |
| **Status** | Working demo. The studio, the artist and the prints are invented. The database and the connection are real. |

---

## In a real Claude chat

Screenshots from Claude with the studio's connection added, taken on the day.

Read a whole conversation: [a real Claude chat with the connector](https://claude.ai/share/bf2227fb-eb65-4816-b6c8-f777955c1ea9).

### On the day

Asking what the studio can do. Claude calls the welcome guide and shows the featured prints:

![Claude showing the studio's featured prints with prices and stock, then explaining what you can ask](screens/claude-welcome.jpg)

Asking for the story behind one print:

![Claude showing the First Bus print with its price, stock and concept, then telling its story](screens/claude-first-bus.jpg)

### A full conversation, question by question

Nine questions in one Claude chat with the connector added, captured on 11 December 2026, the day after the event. Each picture is one question and its whole answer.

**1. “Show me Halden Print Studio.”** The welcome guide (`start_here`): featured prints with live price and stock, then questions to try.

![“Show me Halden Print Studio.” Claude's answer](screens/chat/01-welcome-show-me-the-studio.jpg)

**2. “What prints do you have under 100 dollars?”** Browsing by budget (`find_pieces`): five prints in the picture panel, and advice on which sells fastest.

![“What prints do you have under 100 dollars?” Claude's answer](screens/chat/02-prints-under-100-dollars.jpg)

**3. “Tell me the story of Low Tide 2.”** One piece in full (`get_piece`): picture, concept, story and the buy link.

![“Tell me the story of Low Tide 2.” Claude's answer](screens/chat/03-story-of-low-tide-no-2.jpg)

**4. “How big is Harbour Wall, and will it fit a standard frame?”** Details a buyer needs: size, framing advice, price, stock and the artist's proof auction.

![“How big is Harbour Wall, and will it fit a standard frame?” Claude's answer](screens/chat/04-harbour-wall-size-and-frame.jpg)

**5. “How many Low Tide 2 are left, and where can I buy it?”** The live stock number (`check_availability`): 3 of 40, with the link.

![“How many Low Tide 2 are left, and where can I buy it?” Claude's answer](screens/chat/05-how-many-left-and-where-to-buy.jpg)

**6. “Can I still get Night Laundry?”** A sold-out edition: never reprinted, the waiting list, and a shipping tip.

![“Can I still get Night Laundry?” Claude's answer](screens/chat/06-sold-out-night-laundry.jpg)

**7. “What is the difference between Low Tide 1 and 2?”** Comparing two pieces: time of day, colour, idea and stock.

![“What is the difference between Low Tide 1 and 2?” Claude's answer](screens/chat/07-low-tide-1-vs-2.jpg)

**8. “I want two prints as a gift for under $150. What would you pair, and what is the shipping?”** The AI reasoning over live data: a matched pair for $90, free shipping on two, and links to buy.

![“I want two prints as a gift for under $150. What would you pair, and what is the shipping?” Claude's answer](screens/chat/08-gift-pair-under-150.jpg)

**9. “Who is the artist, and can I visit the studio?”** The studio itself (`about_studio`): the artist, how she works, and visits by appointment.

![“Who is the artist, and can I visit the studio?” Claude's answer](screens/chat/09-the-artist-and-studio-visit.jpg)

---

## 1. The idea

Give a creative artist the same technology a tech company has.

Large companies now have connectors inside AI chat tools. A one-person studio has a website. Customers have to remember it, go back to it and hunt for the one fact they want: how big is it, are any left, what is it about, where do I buy it. Building a web app or a phone app to do better is out of reach for most artists.

Walk In gives the studio one address instead. The artist shares it on their website and social profiles. A customer adds it to their AI chat once and it stays connected. From then on they can "walk in" to the studio from their own chat whenever they like and ask about any piece. The answer is read from the artist's database at that moment, so the price and the number left are always current.

Peyton's brief, in their own words on the day:

> "I am looking to allow creative artists the same technology access as any tech company. Giving them and their customers walk-in access to their art pieces without needing them to build a web app, a mobile app, or have users go to the website to read information that might be unclear."

**The core loop**

1. The artist shares one connection address.
2. A customer adds it to their AI chat once.
3. The artist changes a piece in one place.
4. The artist's page and every connected customer's chat give the same, latest answer.

**Who it is for first.** A solo artist with a gallery site and a following, making small editions (prints, tens of pieces). Their regulars who already use an AI chat tool. Editions come first because the number left changes, so the customer has a reason to ask again.

Nothing here has been tested with a real artist or customer yet. The product brief (`docs/product-brief.md`) lists the assumptions and ten open questions.

---

## 2. How it works

MCP (Model Context Protocol) is the standard way an AI chat tool connects to an outside service. Walk In is a small MCP server in front of a Supabase database.

### One database, two doors

```
 Artist's AI chat                                   Customer's AI chat
        │                                                   │
        │ private, signed in                 public, no sign-in
        │ can read and change                     read-only │
        ▼                                                   ▼
┌─────────────────┐       ┌──────────────────┐      ┌─────────────────┐
│ Owner's door    │──────►│    Supabase      │◄─────│ Customer's door │
│ NOT BUILT YET   │       │    database      │      │ Edge Function,  │
│ (the next build)│       │ pieces, stories, │      │ live            │
└─────────────────┘       │ prices, stock    │      └─────────────────┘
                          └───┬──────────┬───┘
                     Realtime │          │ Storage
                              ▼          ▼
                      The studio page   Print images
```

Only the customer's door exists today. In the demo the owner changes prices and stock in the Supabase table editor.

### What happens when a customer asks a question

```
Customer        Claude            Walk In              Supabase
   │               │            (Edge Function)        database + storage
   │ "What's under │                  │                      │
   │  $100?"       │                  │                      │
   ├──────────────►│ find_pieces      │                      │
   │               │ max_price: 100   │                      │
   │               ├─────────────────►│ read pieces          │
   │               │                  ├─────────────────────►│
   │               │                  │ rows + image files   │
   │               │                  │◄─────────────────────┤
   │               │ text answer      │                      │
   │               │ + piece data     │                      │
   │               │ + pictures       │                      │
   │               │◄─────────────────┤                      │
   │ answer with   │                  │                      │
   │ picture panel │                  │                      │
   │◄──────────────┤                  │                      │
```

### The parts

| Part | What it is |
|---|---|
| **Database** | Three tables: `pieces` (one row per art piece, a full listing), `faqs` (questions and answers), `studio` (about, shipping, returns, contact). |
| **Access rules** | Row Level Security lets the public read and nothing else. Tested on the day: update, insert, delete and a file upload with the public key were all refused. |
| **Customer's door** | One Supabase Edge Function, `walk-in`. Hand-written, no libraries, about 440 lines. It speaks MCP over plain web requests and keeps no session. |
| **Five tools** | `start_here` (welcome guide and featured prints), `find_pieces` (browse by words, budget, availability), `get_piece` (everything about one piece), `check_availability` (price, stock, where to buy), `about_studio` (artist, shipping, returns, questions). |
| **Picture panel** | A small web page the connection hands to the chat tool (an MCP App). Claude shows it next to the answer with each print's picture, title, price and stock. Tools that do not support it still get text and image links. |
| **Welcome guide** | The connection tells the AI to call `start_here` when someone opens with "hi" or "what is this?". The owner picks which prints are featured with one true/false field. |
| **Images** | Files in a public Supabase Storage bucket, `art`. Each piece stores its file name. |
| **Studio page** | One static HTML file on Vercel. It reads the gallery live from Supabase and updates by itself (Realtime) when the owner changes a piece. |

---

## 3. What it is built with

| Layer | Choice | Why |
|---|---|---|
| **MCP (Model Context Protocol)** | A remote MCP server, written by hand with no MCP library. It answers plain web requests (JSON-RPC over HTTP) and keeps no session. It offers five **tools**, three ready-made starting **prompts**, one **resource** (the picture panel), and **instructions** that tell the AI how to behave, including calling the welcome guide first | MCP is the standard way an AI chat tool connects to an outside service. Because of it, the studio works in any chat tool that accepts a custom connector (Claude, Claude Code, Cursor, VS Code) without a separate integration for each |
| Pictures in chat | MCP Apps, an extension of MCP. The connection serves a small web page, and the chat tool shows it next to the answer with the piece data and images | The customer asked to see the art, not read links. Tools that do not support it still get text and image links |
| Database | Supabase Postgres with Row Level Security | One source of truth; read-only for the public by rule, not by convention |
| MCP hosting | Supabase Edge Function (Deno, TypeScript), deployed without sign-in | One file to deploy, nothing to keep running, and it sits next to the database it reads |
| Images | Supabase Storage, public bucket | Same place as the data; one address pattern for page, pop-up and chat |
| Live updates | Supabase Realtime | The page changes when the owner edits a row, with no refresh |
| Structure | Supabase migrations and CLI | Every database change is a file in the repo |
| Page | One HTML file, plain CSS and JavaScript, WebGL for the header | No build step; deploys in seconds |
| Hosting | Vercel | Static deploy from the command line |
| Art | Generated by code: ink marbling drawn on a canvas, exported with headless Chrome | No copied artwork; the same algorithm as the page header |
| AI | Claude Code (Claude Fable 5.2) to build; Claude as the customer's chat tool | |

No secret keys are in the repo. The page holds only the publishable key, which can only read.

---

## 4. How a customer uses it

```
┌──────────────────┐   ┌──────────────────┐   ┌──────────────────┐   ┌──────────────────┐
│ 1. Sees the      │   │ 2. Adds it once  │   │ 3. Says hello    │   │ 4. Comes back    │
│    address on    │──►│    in Claude:    │──►│    "Show me      │──►│    any time and  │
│    the artist's  │   │    Customize →   │   │    Halden Print  │   │    asks in their │
│    page or       │   │    Connectors →  │   │    Studio"       │   │    own words     │
│    profile       │   │    Add custom    │   │                  │   │                  │
└──────────────────┘   └──────────────────┘   └──────────────────┘   └──────────────────┘
                         no sign-in             welcome, featured      price, stock, story,
                                                prints, questions      size, where to buy
                                                to try
```

Questions that work today:

- "What prints do you have under 100 dollars?"
- "Tell me the story behind Low Tide No. 2 and show me the image."
- "How big is Harbour Wall, and what paper is it on?"
- "How many of First Bus are left, and where can I buy it?"
- "Who is the artist?"

Nobody can buy or change anything through the connection. When a customer wants to buy, the AI gives them the piece's purchase link. In the demo those links are placeholders.

**How the owner uses it today.** They edit a row in Supabase. The page and every customer's chat have the change straight away. Doing this from the owner's own AI chat is the next build (section 9).

---

## 5. How it looks

**Direction Peyton set:** dark mode, an art studio and not a software product, "something abstract and fluid" for the header, with two Cosmos boards as reference for layout and one for abstract art. The references were used for style only; no images were copied.

**What the page became**

1. **Header.** Slow ink marbling drawn live by code, with the studio name over it and all eight prints in a row beneath.
2. **Connect section.** "Connect my studio to your AI chat", the address, a copy button and three steps.
3. **Gallery.** The prints, read live from the database. Clicking one opens its full listing: description, concept, story, details, questions, where to buy.
4. **Project walkthrough**, five steps for Builder Day voters: why; one database, two doors; what the customer sees (a staged chat that calls the real connection); real Claude screenshots; what was built with Supabase.

Style: black base, large light uppercase headings, hairline grid, small monospace labels.

**The prints.** Eight pieces, each drawn by the same ink-marbling code with its own palette. They went through three versions in 15 minutes (section 6).

**The screenshots** (in `screens/`):

- `claude-welcome.jpg`: Claude showing the studio's featured prints in the picture panel.
- `claude-first-bus.jpg`: Claude showing one print and telling its story.

Both are cropped to the chat column. The originals showed private sidebar items.

---

## 6. How the 90 minutes went

Times are Seoul time, taken from the commit history of the public repo. The clock started at 19:31. The repo was created at 19:45 because the rules required a new public repo made inside the window.

| Time | What happened |
|---|---|
| 19:31 | Clock starts. |
| 19:45 | Public repo created, then the Supabase project. First commit: empty project with ignore rules. |
| 19:47 | Database tables, read-only rules, demo data, first generated art. |
| 19:48 | The connection goes live as an Edge Function with four read-only tools. |
| 19:49 | Studio page: gallery read live from Supabase, connect box, example questions. |
| 19:54 | Project named Walk In. |
| 19:59 | Function renamed so the address carries the project name. |
| 20:01 | Peyton asks the product agent for a product brief and requirements. |
| 20:07 | Page restyled: black base, large headings, hairline grid. |
| 20:09 | Each piece becomes a full listing: product name, concept, artist, format, dimensions, date, auction. |
| 20:11 | New layout: address at the top, chat walkthrough beneath. |
| 20:17 | Header becomes ink marbling drawn by code. |
| 20:18 | "One database, two doors" section added. |
| 20:21 | Listing copy from the writing agent loaded into the database. |
| 20:23 | Click a print to open its listing, read from Supabase each time. |
| 20:25 | Images moved into Supabase Storage. Peyton adds the connector to Claude for the first time. |
| 20:28 | Prints redrawn in an abstract style (version 2). |
| 20:29 | Peyton's test in Claude shows text only, no pictures. |
| 20:32 | Picture panel and welcome guide shipped. Three minutes from report to fix. |
| 20:37 | Prints redrawn again as pure ink marbling to match the header (version 3). |
| 20:38 | Peyton's screenshots confirm pictures now show in Claude. |
| 20:39 | Those real screenshots go on the page and in the README. |
| 20:44 | Final page order: header, connect, gallery, walkthrough. |
| 20:45 | Abstract page icon. Read-only checked by trying to write with the public key. |
| 20:47 | Phone layout bug found at 390 px and fixed. |
| 20:52 | Entry live on the Builder Day page, nine minutes before the deadline. |

29 commits in the 62 minutes between the first commit and the last. Every change was committed, pushed and deployed as it was made.

**What went wrong and how it was fixed**

| Problem | Fix |
|---|---|
| Claude answered with text only; the customer could not see the art. | Added the picture panel (MCP App) and sent the images inside the tool result. |
| First abstract restyle still looked like the old scenes. | Threw the drawings away and used the header's marbling algorithm for the prints too. |
| One story said two ink layers; its listing said one. | A follow-up database change to make them agree. |
| The connect box ran off the side on a phone. | Found by testing at phone width before recording; fixed in two CSS rules. |
| The first name ("Ask the Studio") did not carry the idea. | Renamed to Walk In at 19:54; the old address was removed after the event. |

---

## 7. How Peyton directed the build

Peyton wrote no code. The AI wrote all of it. But the AI built to Peyton's instructions, and those instructions carried knowledge of product, technical architecture, product listings, UX and visual design that the AI did not bring on its own. That knowledge is why Walk In has a sharp idea, a sound architecture and a finished feel, not a generic demo.

The evidence below comes from Peyton's own messages on the day. Times are Seoul time.

### What Peyton brought

**Product thinking: a sharper idea.**
The idea was shaped over the afternoon before the build, from 12:00 onwards, by Peyton questioning it.
- They tested it against real workflows: "if a creative maker launches a product, what is the process usually?" and "what if they use Shopify or their website?"
- They set the thesis: "enabling more small businesses to allow users to use their services or products with the AI chat, like connecting to Google, instead of opening another app."
- They kept the scope global ("not need to focus on what Korea has, it is a global comp").
- They cut purchase out of the first version. Customers only explore, and "where can I buy?" returns a link.
- At the start of the build, they gave the product agent the full vision in one message, then a worked example four minutes later.

**Technical architecture: the right shape.**
- Peyton pointed the build at Supabase's MCP server and Edge Functions as the thing to show (12:23).
- They designed the two doors before any code existed (15:24): "the owner would connect to their Supabase project MCP to update the database via their AI tools ... and the customer would connect to that MCP, hosted for them, to ask questions." That became "one database, two doors", the core diagram of the project.
- They set the build order (16:12): database and data first, then the page, then the MCP.
- They asked how the database is exposed as an MCP, and "what else is missing and not thought about?", before the clock started.

**Product listing knowledge: what a customer needs to know.**
Peyton specified the data model in commerce terms (15:19): "product images ... product listing, the story, the description, the specs, the artist, price ... FAQ on each piece, and the stock count." They also flagged early that the stock count is the owner's to update.

During the build, they asked for a pop-up "like a product listing": description, story and concept, read from the database. That is why every piece is a full listing (product name, concept, story, dimensions, format, made-on date, auction date) and not a title and a price.

**UX: knowing the real user.**
- Peyton corrected an assumption about who the customer is (15:49): "most customers use the chat AI tools interface on Claude, ChatGPT or Gemini, not Claude Code. So they can go click on 'add custom connector'?" The connect section and the three steps came from this.
- They asked to keep the questions simple and few (15:52). They asked for an onboarding guide, "here's what you can ask me" (15:56), and pushed for it again during the build. The result is the welcome guide with featured prints.
- They asked for the pictures because a customer buying art needs to see it: "I want the customer to be able to see the art pieces."
- They asked whether it works on a phone, both the page and the connector.

**Design and UI: a finished feel.**
- Peyton set the direction with references, not pixels: two Cosmos boards for layout, one for abstract art, and "have it in dark mode".
- They rejected the first page with a clear reason: "it doesn't look like an art studio website. The header should be something abstract and fluid."
- They wrote the key line of copy: "Connect my studio to your AI chat."
- They rejected the second version of the prints ("still old images") until the prints matched the header.
- They set the final page as a story a visitor reads top to bottom: a header that feels like an art studio, a quick connect section, the prints, then a visual walkthrough of the project "so that it is easy to understand the idea and what we build".

**Event craft: built to be judged.**
- Peyton read the event rule that a stranger must understand the project in seconds (15:38). They chose the page shape to meet it: the artist's gallery, a connect section and a demo of how it works.
- They had the real Claude screenshots put on the page and in the README as proof.
- They submitted with nine minutes left, with the page and repo in a checked state, because the entry's preview could not be edited afterwards.

**Quality and safety: trust, but check.**
- Peyton tested every change as the real customer, in their own Claude, and sent back screenshots.
- They asked how to check that the customer connection is read-only and where the function lives in Supabase. The answer was a live test with four refused writes.
- They set the standing rules once: no secret keys in any file, reference folders read-only, commit and push after every change.

**Agent orchestration: the right worker for each job.**
Before the event Peyton set up three build agents (frontend, backend, reviewer) and kept them out of this repo, which holds only the project. On the day, a product agent wrote the brief, a writing agent wrote the listing copy, and the main session built. The build opened with a structured handover prompt: what exists, the rules, and the exact deploy commands.

### Where the AI's first version fell short

Each of these first versions worked. Each lacked something Peyton's judgement caught:

| The AI's first version | Peyton's correction | What it became |
|---|---|---|
| A clean but generic dark page | "It doesn't look like an art studio website" | Ink-marbling header drawn by code, studio name, prints in a row |
| Answers in the chat as text only | "I want the customer to be able to see the art pieces" | The picture panel inside Claude |
| A connection that waits for a question | "There should be an onboarding guide" | Welcome guide, featured prints, starter questions |
| Abstract prints that still showed the old scenes | "Still old images ... like the header" | Pure ink marbling, matching the page |
| Project description added as a block | A layout that reads as a story | Header, connect, gallery, then a five-step walkthrough |
| A page tested on a laptop | "Is it mobile responsive for me to record it?" | Phone bug found and fixed before recording |

### How the work divided

| Peyton decided | The AI did |
|---|---|
| The idea, who it is for, and what is in and out | Wrote the product brief from it (product agent) |
| The architecture: one database, two doors | Wrote the tables, rules, Edge Function and MCP server |
| What a listing must contain | Wrote the listing copy (writing agent) and the database changes |
| The look, the references, the key copy line | Drew the header and prints in code, built the page |
| The user: a chat app customer, adding a connector | Built the connect steps, welcome guide and picture panel |
| What "done" means, checked in their own Claude | Fixed what the screenshots showed, deployed, committed |

**The pattern in one line:** Peyton brought the taste and the domain knowledge, and the AI brought the speed. Peyton set the outcome and the standard, tested it as the customer and sent back what they saw, every two to four minutes, for 90 minutes.

---

## 8. What is not done, said plainly

- The owner's door is not built. The owner edits the database directly.
- One demo studio. No screen for an artist to add their own pieces.
- The picture panel is confirmed in Claude on desktop and web only. The Claude phone app and other chat tools have not been tried.
- Buy and auction links are placeholders.
- The listing copy has not had a brand or direction check.
- No artist or customer has seen it. Every claim about demand is an assumption.
- Customers add the connector by hand.

---

## 9. The next build: the owner's door

**The story for the next content piece:** the artist sells a print at a market, opens their own AI chat and says "Low Tide No. 2 just sold, take one off". A customer who asks a minute later gets the new number. No dashboard.

**What the owner should be able to say**

- "First Bus is now 95 dollars."
- "Harbour Wall sold out."
- "Add a new print: Night Ferry, edition of 30, 120 dollars, A3 risograph." (then upload its picture)
- "Feature Rain Chart on the welcome guide and take Harbour Wall off it."
- "Rewrite the story for Wind Study; here is what happened that day."

**Recommended shape:** a second Edge Function, `walk-in-owner`, on the same database, with a small set of write tools:

| Tool | What it does |
|---|---|
| `set_price` | Change one piece's price |
| `set_stock` | Set or reduce the number left |
| `update_listing` | Change description, concept or story |
| `add_piece` | Create a new listing |
| `set_featured` | Choose what the welcome guide shows |
| `list_changes` | Show the last changes, so the owner can check what the AI did |

**Rules for it**

- Signed in. Only the owner can use it. The customer's door stays public and read-only, unchanged.
- The write key lives only as a secret inside the function, never in the repo or the page.
- Every change is written to a small log table with the old and new value.
- The AI repeats the change back before making it ("First Bus from 85 to 95 dollars, yes?") for price and for anything that removes stock.

**To decide before starting** (each needs checking against current documentation on the day):

1. **How the owner signs in.** Claude's custom connector screen supports sign-in through OAuth. Supabase Auth can act as the sign-in provider for an MCP server; whether that fits a 60 to 90 minute build needs a quick test first. The fallback for a demo is a private token sent in a header, which works in Claude Code and Claude Desktop config but may not be accepted by the Claude web connector screen.
2. **Supabase's own MCP server as a shortcut.** It already lets a signed-in owner change the database from a chat. It is quick to show, but it exposes the whole database in technical terms and is not something an artist would use. Better as a "before" in the content than as the product.
3. **Image upload from a chat.** Whether the chat tool can pass a file to the connection is unknown; the demo may need the owner to give an image link.

**The demo to record:** two windows side by side. Left, the owner's chat changing a price. Right, the studio page changing by itself, then a customer's chat giving the new price.

---

## 10. What is in this project

| Path | What it is |
|---|---|
| `index.html`, `config.js` | The studio page: connect box, a chat walkthrough that calls the real connection, the gallery read live from the database, and the listing pop-up |
| `supabase/functions/walk-in/index.ts` | The public, read-only MCP server. Hand-written, no dependencies |
| `supabase/functions/walk-in/view.ts` | The picture panel shown inside the chat (an MCP App) |
| `supabase/schema.sql`, `supabase/migrations/` | Tables, read-only access rules, the image bucket and demo data |
| `scripts/make-art.html`, `scripts/make-art.mjs`, `art/` | The demo prints, drawn by code as ink marbling. The copies people see are served from the `v3` folder of the public Storage bucket `art` |
| `screens/` | The two Claude screenshots |
| `docs/product-brief.md` | The product brief and requirements |

`config.js` holds only the publishable key, which is meant to be public and can only read. There are no secret keys in this project.

---

## 11. Setup

| Part | What |
|---|---|
| AI | The customer's own chat tool. Tested in Claude on desktop and web. Built with Claude Code (Claude Fable 5.2). |
| Channel | A custom connector (MCP) the customer adds once in their AI chat, and a web page at walk-in-studio.vercel.app |
| Tools / data | Supabase Postgres (tables `pieces`, `faqs`, `studio`), Supabase Storage (public bucket `art`), five read-only tools: `start_here`, `find_pieces`, `get_piece`, `check_availability`, `about_studio` |
| Triggers | A customer's message in their chat calls a tool. A change to a row updates the page through Supabase Realtime. |
| Configured by hand | Creating the public GitHub repo and the Supabase project inside the build window; adding the connector in Claude (Customize → Connectors → Add custom connector, paste the address, no sign-in); submitting the entry |
| Known limits | Owner's side not built (owner edits the database directly). One demo studio. Pictures in chat confirmed in Claude desktop and web only. Buy links are placeholders. No real artist or customer has used it. |

### Commands used

| Job | Command |
|---|---|
| Apply database changes | `supabase db push` against the project |
| Deploy the connection | `supabase functions deploy walk-in --no-verify-jwt` |
| Upload images | `supabase storage cp` into the `art` bucket |
| Deploy the page | `vercel deploy --prod` from a copy of the folder without git history |
| Redraw the prints | `node scripts/make-art.mjs` (headless Chrome renders `scripts/make-art.html`) |

No secret keys are stored in either repo. The page uses only the publishable key, which can only read.

---

## 12. The instructions the connection gives the AI

Walk In has no AI of its own. The customer brings their own chat tool. What follows is the instruction text the connection hands to that tool when it connects, exactly as written in `supabase/functions/walk-in/index.ts` in the public repo.

```
This is the public connection to Halden Print Studio, a small studio where the artist Ines Halden makes limited-edition risograph and screen prints. It is a demo with invented data.

Everything you get from these tools is read live from the studio's own database, so prices and the number of prints left are exact right now. Always call a tool rather than answering from memory, and call it again if the person asks later, because the owner may have changed something.

What people can ask:
1. Finding: "What prints do you have under 100 dollars?", "Show me something with the sea in it."
2. Learning: "Tell me the story behind Low Tide No. 2", "What paper is Harbour Wall printed on?"
3. Checking: "How many of First Bus are left?", "Where can I buy it?", "How does shipping work?"

You cannot buy, reserve or change anything through this connection. When someone wants to buy, give them the purchase link for the piece. If someone asks what they can ask, call about_studio.

Welcome guide: when a person starts a conversation about the studio without a specific question (for example "hi", "what is this?", "show me the studio", "what can I do here?"), or it is their first message about the studio, call start_here first. Then greet them in two or three sentences, show the featured prints it returns, and offer the example questions it gives.
```

### Standing rules Peyton gave the build session

- No secret keys in any file.
- Attached reference folders are read-only and nothing from them is copied in.
- Commit and push after every change with a clear message.
