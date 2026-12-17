# GLOBAL ARCADE setup guide

## Features included in the site
- Responsive game portal with 10 mini-games.
- Local player card with XP, coins and level.
- Favorites saved in this browser.
- Account and global leaderboard integration prepared for Supabase.

## Enable real accounts and worldwide rankings
GitHub Pages hosts static files. It cannot securely store accounts or shared scores by itself. Use Supabase for the database and authentication.

1. Create a project at https://supabase.com/ (use an email/account you are allowed to use; do not share passwords in chat).
2. In the Supabase dashboard, open SQL Editor and run all SQL from `supabase.sql`.
3. Open Project Settings > API. Copy the Project URL and the publishable/anon key. Never use a service_role or secret key in a website.
4. In `index.html` and `play.html`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` with those two public client values.
5. In Authentication settings, configure the site URL as `https://playglobalgames.github.io` and add `https://playglobalgames.github.io/global-arcade/**` to allowed redirect URLs if required.
6. Commit the changed files. Then create an account on the live site and test sign-in.

## Important limitations
- Until Supabase is configured, XP, coins, favorites and the player card are saved only in the current browser/device. They are not shared between devices.
- Global leaderboard data becomes available after Supabase is configured and the table exists.
- Client-side scores can be manipulated. This starter leaderboard is suitable for learning and a small project, not a cheat-proof competitive ranking. A production leaderboard needs server-side score validation, rate limits and moderation.
- Do not collect real names, addresses, school information or other unnecessary personal details. Use a nickname. Review Supabase and GitHub terms and ask a parent/guardian for help with account setup if needed.
