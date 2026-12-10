// Public settings for the page. The publishable key is meant to be public:
// it can only read, because the tables only allow reading.

export const SUPABASE_URL = "https://yxqvmdntfduaikhtravt.supabase.co";
export const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_ZCfURrfuUB4i6fT8tXa0rw__GHOWZgp";
export const MCP_URL = SUPABASE_URL ? `${SUPABASE_URL}/functions/v1/walk-in` : "";
