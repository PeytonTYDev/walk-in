// Public settings for the page. The publishable key is meant to be public:
// it can only read, because the tables only allow reading.
// Fill these in once the Supabase project exists.
export const SUPABASE_URL = "";
export const SUPABASE_PUBLISHABLE_KEY = "";
export const MCP_URL = SUPABASE_URL ? `${SUPABASE_URL}/functions/v1/mcp` : "";
