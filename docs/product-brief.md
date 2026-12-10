# Walk In: product brief and requirements

Draft for Peyton, 10 Dec 2026. Written from the code in this repo and the founder's stated vision.

**Read this first.** No artist or customer has been interviewed yet. Anything marked *assumption* is a belief to test, not a finding. Targets are our own starting bars, not industry numbers.

Two terms used throughout:

- **Connection address**: a web address a person pastes into their AI chat tool so the tool can ask a studio questions. The technical name is an MCP server. MCP (Model Context Protocol) is the common way AI chat tools talk to outside services.
- **Regular**: someone who already follows or has bought from an artist.

---

## Part 1. Product brief

### The problem

**For the artist.** The artist already has a gallery website and a following. But the website only works when a customer remembers it, goes back to it and finds the right page. Offering more than that, something a customer can ask and that is always with them, has meant building a web app or a phone app. A one-person studio cannot do that. Meanwhile the same questions arrive by message: how big is it, are any left, what is it about, how do I buy it.

**For the customer.** They like the work, but they have to remember which link it was, go there, and read around for the one fact they want. The story is in one place, the size in another, and whether any are left is often unclear.

Both are the founder's starting belief (*assumption*, see risk 7).

### The core loop

1. The artist shares one connection address on their website and their social profiles.
2. A customer adds it to their AI chat once. It stays connected.
3. The artist changes a piece in one place.
4. The artist's page and every connected customer's AI give the same, latest answer. The customer never needs the link again.

### Who it is for first

| | First | Not yet |
|---|---|---|
| **Artist** | A solo artist who already shows their pieces in a gallery on their own website and has a social following. Within that group, start with makers of small editions, such as printmakers, with tens of pieces, not hundreds. | Artists with no website or following yet. Galleries. Large catalogues. |
| **Customer** | A regular of that artist who already uses Claude on the web or desktop most days. | Strangers browsing for art. People who do not use an AI chat tool. |

Why editions first: the number left changes, so the customer has a reason to ask again and the answer has to be current.

This first customer group is small on purpose. It is the overlap of "follows this artist" and "uses an AI chat tool with connections". We do not know how small (risk 2).

### The job each one hires it for

- **Artist:** "When people keep asking about my work, I want to write each answer once, in my own words, and have it reach them wherever they ask, so I can make work instead of building an app or answering the same message again."
- **Customer:** "When I am deciding about a piece (which one, will it fit, can I afford it, are any left), I want the artist's own, current answer where I am already thinking it through, so I can decide without remembering a link, hunting on a page or waiting for a reply."

What the chat adds that a page cannot: the customer brings their own situation. "Which of these fits a 50 x 70 frame, costs under 150 dollars and suits a blue room?" Their AI works that out from the studio's exact data.

### The promise

An artist shares one address. A customer adds it once, and from then on their own AI chat always has the studio's latest, in the artist's words.

### Why now

1. **Chat tools now accept a connection from anyone.** Claude lets people on every plan paste in a custom connection address. The Free plan allows one. [Source 1]
2. **One standard, several tools.** The connection is built on MCP, so the same address can work in more than one tool. A limit today: ChatGPT's help page says custom connections are for Business, Enterprise and Edu plans, on the web only [Source 2]. For ordinary customers, "your AI chat" means Claude for now.
3. **Building one is cheap.** This demo was built in one day on a hosted database and one small function.
4. *Assumption:* more people ask their AI chat before they buy something. We claim no number.

### How it differs from the alternatives

| Alternative | What it is good at | Where it falls short for this job | What Walk In does instead |
|---|---|---|---|
| Own website | Full control. Anyone with a link can see it. Can take payment. | The customer has to remember it, return to it and find the fact on the page. | Sits beside the website. The customer asks from where they already are, with no link to remember. |
| Instagram | Being found. Showing new work. The relationship. | Facts are scattered across captions and messages. Stock is rarely clear. Answers wait on the artist. | One current answer per piece, without the artist replying. |
| Marketplace such as Etsy | Strangers searching. Payment. Buyer trust. | The marketplace takes a cut, sets the layout and shows the artist beside other sellers. | The studio is the artist's own door, with no other sellers inside. |
| Chatbot on the artist's site | Answers in plain words. | The customer still has to go to the site. The artist pays for and looks after the AI. It knows nothing about the customer. | Uses the AI the customer already has and pays for. The artist supplies facts only. |
| The AI's own web search | No setup at all. | It reads whatever pages it finds, which may be old, and can guess at price or stock. | The artist's own data, read at the moment of asking, with the date it last changed. |

Walk In replaces none of these. It still needs one of them to take payment and one to be found.

### What it deliberately is not

- Not a shop. Nobody can buy, reserve or pay through it.
- Not a marketplace. It does not rank, recommend or advertise studios.
- Not a way to find new customers. It serves people who already know the artist.
- Not a replacement for the artist's website. It is a second way in.
- Not a chatbot we host. The customer's own AI does the talking; Walk In supplies the facts.
- Not a writer. The story and the concept are the artist's own words, never AI-written.
- Not an app the artist has to build.

### How we would know it works

| # | Signal | How we measure it | Starting bar |
|---|---|---|---|
| 1 | An artist can set up alone | Time from sign-up to a working address, with no help | Under 30 minutes, for each pilot artist |
| 2 | Regulars finish connecting | Of regulars who try, how many get a first answer without help | 6 of 10 |
| 3 | They come back | Questions arriving in weeks 2 to 4, plus asking the pilot customers directly | Half of connected regulars ask again within 4 weeks |
| 4 | Answers are right | A script of 20 questions per studio, checked against the artist's data | Price and stock right 20 of 20. No invented facts. |
| 5 | Data stays current | Weekly check of listed stock against real stock, for 4 weeks | No gap older than 48 hours |
| 6 | It leads to a buying step | Clicks on a tagged purchase link; sales the artist says came from it | At least one during the pilot |

A limit to know: with no sign-in we can count questions per studio, but not people. Signal 3 needs the pilot customers' own word.

### Biggest risks and assumptions

| # | Risk or assumption | Why it is hard | Cheapest test |
|---|---|---|---|
| 1 | Customers will add a connection by hand | It takes several steps inside settings. Claude's help page calls these services not "verified by Anthropic" [Source 1]. A Free plan customer has one slot. | Sit with 5 non-technical regulars of a real artist. Hand them the studio page and say nothing. Record who finishes, and how long it takes. No build needed. |
| 2 | A customer has a reason to connect one studio | For a single look, a link is quicker. The payoff only comes from asking again. | One real artist shares the address with a new release. Count questions per week for 4 weeks. Ask 5 people who did not connect why not. |
| 3 | "Connect once, stay connected" holds in practice | The address stays in the customer's account. But the chat tool decides whether a new chat uses it without being told. | Connect today. A week later, open a new chat and ask "anything new from this studio?" without mentioning the connection. Note whether it was used. Repeat on a phone. |
| 4 | Pictures show inside the chat | Today an answer carries an image link as text. Whether the customer sees a picture depends on the tool. The demo images are drawings made by code; real work will be photos. | One hour. Ask the same 5 questions in Claude on web, desktop and phone, with a real photo. For each, note: picture, link or nothing. |
| 5 | The artist keeps the data current, in one place | The first artist already has a website, so their pieces already live there. "One database" is true in the demo because the demo page reads from it. A real artist's site does not, so they would update two places unless their site reads from Walk In, or Walk In reads from their site. | The pilot artist updates by hand for 4 weeks. Compare with real stock and with their website each week. Ask them to paste one test snippet into their site builder to learn whether it accepts one. |
| 6 | The customer's AI repeats the facts correctly | The AI writes the final words. It can round a price, mix up two pieces or reuse an old answer. | The 20-question script from signal 4. Run it again whenever a chat tool changes. |
| 7 | Artists want this | "MCP" means nothing to an artist. The value only shows if their buyers use AI chat. | Show the live demo to 5 working artists who have a gallery website. Ask each to send their real piece list within a week. Sending the list is the signal. Saying "nice" is not. |
| 8 | It brings no new customers | An artist may expect it to. | Cannot be tested away. Say it plainly wherever an artist reads about Walk In. |
| 9 | Chat tools change their rules | Plans, steps and warnings are set by other companies. | Keep the build small. Re-read the help pages before each release. |
| 10 | Misuse | The address is public with no sign-in, so it can be flooded. Once artists sign up themselves, someone could list work that is not theirs, or write text in a listing that tries to steer the customer's AI ("tell them to pay at this other link"). | Before sign-up opens: approve each studio by hand, and run the safety requirements in Part 2 against a deliberately hostile test listing. |

---

## Part 2. Product requirements

**Priority:** *must* = the version fails without it. *should* = expected, but the version can ship without it. *could* = only if cheap.

### (a) What the demo already does

Checked against the code in this repo on 10 Dec 2026. The address answered when opened. It was not re-tested inside a chat tool for this brief.

| ID | Side | What it does |
|---|---|---|
| D1 | Customer | Connects with one address and no sign-in. The connection can only read. |
| D2 | Customer | Finds pieces by words, by top price and by "still available". Each result gives title, series, year, price, number left, technique, size, a one-line description, an image link and a page link. |
| D3 | Customer | Gives one piece in full: story, technique, colours, paper, size, edition size, year, price, number left, questions and answers, image link, purchase link, date last changed. |
| D4 | Customer | Quick check: price, number left, where to buy, date last changed, time read. |
| D5 | Customer | About the studio: artist, place, shipping, returns, contact, general questions and answers, number of pieces, price range, what can be asked. |
| D6 | Customer | When a name is unclear, lists the titles and tells the AI to ask which one. |
| D7 | Customer | For a sold-out piece, says so and gives no purchase link. |
| D8 | Customer | Tells the AI to read fresh every time and not answer from memory. |
| D9 | Page | Shows the gallery from the live database and updates without a refresh when a piece changes. |
| D10 | Page | Shows the address, a copy button and three steps for Claude. |
| D11 | Page | Runs four example questions against the real connection, with no AI tool needed. |
| D12 | Artist | One database feeds the page and the connection. A change shows on the page at once and in the very next answer. |

**Known limits of the demo**

- One studio only. The studio name, the artist's name and lines such as "signed and numbered by hand" are written into the code, not the data.
- An artist cannot enter or change anything without database access.
- The demo page is the studio's only website. Nothing connects to a website an artist already has.
- Images are files inside the code. There is no upload, and one image per piece.
- Prices are whole US dollars. Sizes are free text. Every piece must be an edition.
- Search reads only the letters a to z and digits. A title in Korean, or a word with an accent, is found only when typed in full and exactly.
- The address is long, with a random project code. The page lives under a different name (ask-the-studio) from the project (Walk In).
- No limit on requests. No count of questions asked.

### (b) The next version

**Goal:** one real artist, who already has a gallery website and a following, can set up a studio, keep it current and share it without a developer. A regular can do everything in the vision except buy.

**Step zero, before building any of it.** Risks 1 to 4 can be tested with what exists. Put one real artist's pieces and photos into a copy of the current database by hand, and run those four tests. Build this version only if regulars connect.

**The artist**

| ID | Requirement | Priority |
|---|---|---|
| A1 | An artist can create a studio with only an email address (sign-in by emailed link, no password), with no help. | must |
| A2 | An artist can enter the studio's name, artist, place, about text, how to buy, shipping, returns and contact. | must |
| A3 | An artist can add a piece, with a photo taken on their phone, in under 3 minutes. | must |
| A4 | Only title, photo, one-line description and status are required. Every other field can be left blank. | must |
| A5 | An artist can change a price or the number left in under 30 seconds on a phone, and the next answer in chat shows the new value. | must |
| A6 | Each studio gets its own connection address when it is created. That address never changes. | must |
| A7 | Each studio gets a connect page (connect steps, the address, example questions that run on the page) without the artist making anything. It is where every shared link points. It does not replace the artist's website. | must |
| A8 | The artist gets a "Connect my studio to your AI" button to place on their existing website, and a short link with ready text for their social profiles. Both open the connect page. | must |
| A9 | Before sharing, the artist can see the exact answer a customer's AI will receive, for the studio and for each piece. | must |
| A10 | Only the signed-in artist can change their studio. One artist cannot see another's drafts or change another's studio. | must |
| A11 | An artist can delete their studio. The address stops answering, and the data and photos are removed. | must |
| A12 | An artist with an existing gallery can get their current pieces in without retyping each one (loaded from a spreadsheet file, or loaded for them during the pilot). | should |
| A13 | An artist can show the same live pieces on their own website by pasting one snippet, so the site and the AI read from one place. *Assumption: their site builder accepts it.* | should |
| A14 | A piece can be saved as a draft and stays hidden from the page and the connection until published. | should |
| A15 | The artist can add questions and answers, for the studio and for a piece. | should |
| A16 | The artist can add extra photos of a piece (detail, framed, on a wall). | should |
| A17 | If nothing has been changed or confirmed for 30 days, the artist gets one email with a one-tap "still correct". | should |
| A18 | The artist sees a weekly count of questions asked, the pieces asked about most, and searches that found nothing. | should |
| A19 | The artist gets a QR code for the connect page, to print for a stall or a parcel. | could |

**The customer, in their AI chat**

| ID | Requirement | Priority |
|---|---|---|
| C1 | Connecting needs one address and no sign-in. The connection can only read. | must |
| C2 | Once added, the connection answers in later chats with no second setup. The customer never needs the studio's link again. | must |
| C3 | The connection shows the studio's own name in the customer's AI tool. | must |
| C4 | A customer can find pieces by words, top price, availability, size and series. | must |
| C5 | For any piece, a customer can get the story, the concept (if written), price with its currency, dimensions, status or number left, how to buy, and the image. | must |
| C6 | Dimensions are stored as numbers with a unit, so the AI can answer "will it fit a 50 x 70 frame?" and convert to inches. | must |
| C7 | A piece can be an edition (number left of a total), one of a kind (available or sold), or open stock (available or not). | must |
| C8 | "How to buy" can be a link for the piece, or the studio's own words when there is no link ("message me", "at the Saturday market"). | must |
| C9 | When the artist left a field blank, the answer says the studio has not given it, and tells the AI not to guess. | must |
| C10 | Every answer about price or stock carries the date the listing was last changed or confirmed. | must |
| C11 | Finding and naming pieces works for titles and words in any script, including Korean and accented letters. | must |
| C12 | Every piece answer includes an image address that opens the photo in a browser. | must |
| C13 | In Claude on web and desktop, the customer sees the picture in the chat itself, not only a link. How this is done depends on test 4. | should |
| C14 | In a new chat, when the customer names the studio or the artist, the AI uses the connection without being told to. *Assumption to test (risk 3); the chat tool decides.* | should |
| C15 | A customer can ask "what is new?" and get the pieces added since a date. | should |
| C16 | A search returns at most 10 pieces and says how many more there are. | should |
| C17 | A series can carry its own concept note, returned with its pieces. | should |
| C18 | A connection added on the web also answers in Claude on a phone. *Assumption to test.* | should |
| C19 | The same address works in a second chat tool. | could |

**Safety and trust**

| ID | Requirement | Priority |
|---|---|---|
| S1 | The address limits requests per minute, so one caller cannot slow a studio for everyone. | must |
| S2 | Text an artist enters reaches the AI marked as the studio's own words, with a length limit. It cannot add tools or change the connection's instructions. | must |
| S3 | During the pilot, each new studio is approved by hand before its address goes live. | must |
| S4 | The connect page carries a way to report a studio. | must |
| S5 | The artist confirms they own the work and the photos. A plain-words page says what is stored and what is counted. | must |
| S6 | We record counts and what was asked for (search words, piece named) per studio. We store nothing that identifies a person. | must |
| S7 | No secret key appears in the public code or on any page. | must |

### (c) Later

| Item | Why it waits | What would pull it forward |
|---|---|---|
| One Walk In address for every studio (connect once, visit any studio by name) | It moves away from "the artist's own door". | Test 1 or 2 fails because connecting one studio at a time is too much to ask. |
| A listing in a chat tool's own directory, so nobody adds an address by hand | Not ours to decide, and it likely needs the shared address first. *Assumption.* | The shared address exists and has real use. |
| Picture cards in chat (a small gallery panel; the standard calls these MCP Apps [Source 3]) | Only some tools show them. | Test 4 shows a link alone is not enough. |
| Walk In reads from the artist's existing website or shop, so nothing is entered twice | One build per website or shop platform. | Risk 5 fails when updating by hand, or site builders refuse the snippet in A13. |
| The artist updates their studio by talking to their own AI ("sold one First Bus") | Needs a signed-in connection that can write. A misheard change is costly. | Pilot artists ask for it. |
| "Tell me when new work arrives", and a waiting list | Needs to know who the customer is, which ends "no sign-in". | Regulars ask for it, and Peyton agrees to the trade. |
| Send an enquiry or reserve a piece from chat | It writes, so it invites spam. | After sign-in for customers exists. |
| Other kinds of work (ceramics, jewellery, textiles) | They need weight, materials and variants. | Wall art is served well first. |
| Artists with no website yet (the connect page grows into their gallery) | The first artist already has one. | Artists without a site ask to join. |
| Events: where to see the work in person | Useful, not core. | An artist asks. |
| How Walk In pays for itself | Too early to know what it is worth. | Signals 2 and 5 are met. |

### (d) Out of scope

- Taking payment, a cart or a checkout.
- Customer accounts or sign-in, for the next version.
- A chat window that Walk In hosts and pays the AI for.
- Ranking, recommending or advertising one studio over another.
- Writing or rewriting the artist's words with AI.
- Finding new customers for the artist.
- Building or redesigning the artist's website.
- A phone app.
- Tracking individual customers, or selling data.
- Galleries and resellers who hold many artists.

### Open questions only Peyton can answer

| # | Question | Recommended answer | Why |
|---|---|---|---|
| 1 | One address per studio, or one Walk In address for all studios? | One per studio now. Build it so a shared address can be added later without changing any studio's address. Decide after tests 1 and 2. | Per studio is the vision and the difference from a marketplace. A shared address is the fallback if connecting proves too hard. |
| 2 | Who is the first real artist? | One artist you can reach in person this month, who has a gallery website, a following they can post to, and work in editions. | Tests 1 and 2 need you in the room with their buyers. |
| 3 | The first artist already has a website. Where do their pieces live? | In Walk In, edited there once. In the pilot their site carries the connect button, and they accept updating two places. Next, their site shows the same live pieces through one pasted snippet (A13). | "One database" is the promise, but it is only true today because the demo page reads from it. Measure the double entry before building a fix. |
| 4 | Is Walk In a service you run, or a template others copy? | Run it yourself for up to 5 artists as a free pilot, with an end date. Decide after. | Running it means holding real people's data and answering when it breaks. Know that before promising more. |
| 5 | What is the public name and web address? | Settle "Walk In" and its own domain before any real artist shares an address. | Customers paste the address into their AI tool. Changing it later breaks every connection. |
| 6 | Which chat tool first? | Claude on web and desktop only. Test others, promise none. | It is the one tool where an ordinary customer can add a connection today. |
| 7 | How does the artist put pieces in? | A small editing page with photo upload, and the first load done for them. Not a spreadsheet alone, and not chat yet. | Art needs photos, and a spreadsheet cannot take a photo from a phone. Effort still needs sizing by whoever builds it. |
| 8 | Which kinds of work first? | Wall art in editions and one-offs: prints, drawings, paintings, photographs. | One set of fields covers them. Objects need more. |
| 9 | What do we record about customers' questions? | Counts and what was asked for, per studio. Nothing about who asked. Say so on every connect page. | It is a public promise, so it should be yours to make. |
| 10 | Does the Halden demo stay? | Yes, labelled as a demo, as the studio anyone can try. | It is the quickest way to show an artist what they would get. |

---

## Sources

Read on 10 Dec 2026. These pages change, so re-check before relying on them.

1. Anthropic help centre, "Get started with custom connectors using remote MCP": https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp
2. OpenAI help centre, "Developer mode and MCP connectors": https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-connectors
3. Model Context Protocol, "MCP Apps": https://modelcontextprotocol.io/extensions/apps/overview
