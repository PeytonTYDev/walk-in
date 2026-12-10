# Walk In

Visit an artist's studio from your own AI chat.

Big companies have connectors in AI chat. This gives a one-person print studio one too: connect the studio to Claude (or any tool that accepts a custom MCP connector), then ask about the prints, their stories, prices and how many are left. Every answer is read live from the studio's Supabase database.

Built at Supabase Builder Day Seoul, 10 Dec 2026. The studio, artist and prints are invented demo data; the art is drawn by code in `scripts/make-art.mjs`.

## How it works

- **Database**: `supabase/schema.sql` creates the studio, pieces and FAQ tables, read-only to the public. Each piece is a listing: product name, title, description, concept, story, artist, format (physical or digital), dimensions, price, stock, where to buy, the date it was made and an optional auction date.
- **Edge Function**: `supabase/functions/walk-in` is a public, read-only MCP server with four tools: find prints, learn about one, check price and stock, and about the studio.
- **Realtime**: the gallery page updates when the owner changes a piece.
- **Page**: `index.html` shows the gallery, the address to connect, and example questions that call the real connection.
