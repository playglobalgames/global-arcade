# GLOBAL ARCADE setup guide

## Current setup status
- Supabase project: `global-arcade` (created and active).
- The `public.leaderboard` table has been created.
- Row Level Security (RLS) is enabled.
- Public read access is limited to leaderboard rows; signed-in users can insert/update only their own row.
- The website's public Supabase URL and publishable key are now configured in `index.html` and `play.html`.

## Features
- Responsive game portal with 10 mini-games.
- Local player card with XP, coins and level.
- Favorites saved in this browser.
- Supabase email/password account integration.
- Shared leaderboard backed by Supabase.

## First test
1. Open https://playglobalgames.github.io/global-arcade/ after GitHub Pages finishes publishing the latest commit.
2. Use a nickname rather than your real name.
3. Open **Sign in / Register** and create an account with an email address you are allowed to use. Do not share passwords in chat.
4. If email confirmation is enabled, check the inbox for the confirmation message before signing in.
5. Play a game and check whether your XP/coins appear in the leaderboard.

## Supabase settings
- Project URL and publishable key are already configured in the site.
- The publishable key is intended for browser use. Never put a `service_role` or secret key in website code.
- Authentication URL settings should include the site URL `https://playglobalgames.github.io/global-arcade/` and the allowed redirect URL `https://playglobalgames.github.io/global-arcade/**` if your Auth settings require it.

## Important limitations
- Until signed in and synced, XP, coins, favorites and the player card are saved only in the current browser/device.
- Client-side scores can be manipulated. This starter leaderboard is for learning and testing, not a cheat-proof competitive ranking. A production leaderboard needs server-side score validation, rate limits and moderation.
- Do not collect real names, addresses, school information or other unnecessary personal details. Use a nickname. Review Supabase and GitHub terms and ask a parent/guardian for help with account setup if needed.
