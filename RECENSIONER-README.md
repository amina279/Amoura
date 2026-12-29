# AMOURA – recensionssystem (testgren)
Branch: `amoura-reviews-supabase`. Original `main` is unchanged.

## Files
- `recension.html`: customer form, product selector, 1–5 star rating, and public review list.
- `supabase/reviews-schema.sql`: database table and Row Level Security policies.

## Setup still required
1. Create a Supabase project.
2. Run `supabase/reviews-schema.sql` in its SQL Editor.
3. Put the Supabase Project URL and anon public key into `recension.html`.
4. Add a private admin area using Supabase Auth and server-side authorization.
5. Configure push notifications through a server-side function and a push provider.

The page intentionally does not send anything until the Supabase keys are configured. Never put a Supabase service-role key in browser code.
