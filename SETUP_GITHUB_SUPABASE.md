# Banca Desk secure GitHub Pages edition

This is an **admin-only deployment starter**, not a completed multi-user dashboard. Original Dashboard.html is retained. Dealer data access is intentionally blocked pending row-level authorization.

1. In Supabase SQL Editor, run `supabase_secure.sql`. Do not run the old open-permissions `schema.sql`.
2. In Supabase Authentication > Users, create your admin account with a strong password and confirmed email. Copy its UUID.
3. In SQL Editor, run the final `insert into public.desk_members` example, replacing the UUID and ADID.
4. Copy `config.example.js` to `config.js`, fill in your Supabase Project URL and **publishable** key. Never use a service_role or secret key.
5. Upload `index.html`, `Dashboard.html`, and `config.js` to the root of the GitHub repository `vajrainvest/banca-desk`. Do not upload SQL, MIS, private JSON, PDF, or client records to GitHub.
6. Open https://vajrainvest.github.io/banca-desk/ and sign in with the Supabase Auth email/password.
7. In Admin Upload Center upload `DailyMIS.xlsx`, your admin sync JSON, and PDFs. Download any uploaded file from the same page. These files remain in a **private** Supabase Storage bucket.

**Limitations**: The legacy dashboard has its own local login and folder-based synchronization. This starter does not silently bypass it, nor does it claim full cross-PC synchronization of all features. Private files are listed and downloadable in the admin panel but are not automatically ingested into the original dashboard. This prevents accidental exposure of full client MIS to dealers. To finish the original request, integrate Supabase-authenticated file loading with the dashboard's parser and replace local data stores and signals with protected tables and per-dealer RLS policies. Validate mobile layout and multi-PC operation before real data.

**Hosting**: GitHub Pages serves the static files; Supabase handles authentication and private file storage. No OneDrive required. The GitHub repository can remain public only if it contains no confidential data.
