# Banca Desk Online (Free)

**₹0 stack**

| Piece | Service | Cost |
|-------|---------|------|
| Website host | **GitHub Pages** | Free |
| Domain | `yourname.github.io/banca-desk` (or free subdomain later) | Free |
| Real-time Signals backend | **Supabase** (Postgres + Realtime WebSocket) | Free tier |
| MIS / Excel data | Browser localStorage (or optional OneDrive for file share only) | Free |

Signals update **instantly** on every open desk (WebSocket). There is **no 60-second polling**.

---

## 1. Create free Supabase project (2 minutes)

1. Go to [https://supabase.com](https://supabase.com) → **Start your project** → sign in with GitHub/Google.
2. **New project**
   - Name: `banca-desk`
   - Database password: save it somewhere (you rarely need it)
   - Region: closest to India (e.g. Mumbai / Singapore)
   - Plan: **Free**
3. Wait until the project is ready (green).
4. Open **SQL Editor** → **New query**.
5. Paste the full contents of `sql/schema.sql` → **Run**.
6. Open **Project Settings → API**:
   - Copy **Project URL** (`https://xxxxx.supabase.co`)
   - Copy **anon public** key (long `eyJ…` string)

Realtime is enabled by the SQL script. Free tier allows **200 concurrent connections** — more than enough for a dealer desk.

> Free projects pause after **1 week of inactivity**. Open the site once a week or upgrade later if needed.

---

## 2. Create GitHub repo + publish site

1. Go to [https://github.com/new](https://github.com/new)
2. Repository name: `banca-desk` (public)
3. **Create repository**
4. Upload these files to the **root** of the repo (drag & drop on github.com is fine):
   - `index.html`
   - `README.md`
   - optional: `sql/schema.sql` (for your records)
5. Open **Settings → Pages**
   - Source: **Deploy from a branch**
   - Branch: `main` (or `master`) → folder `/ (root)`
   - Save
6. After 1–2 minutes your site is live at:

```text
https://YOUR_GITHUB_USERNAME.github.io/banca-desk/
```

That URL is your free domain.

### Optional nicer free subdomain

Services like [podu.dev](https://www.podu.dev) can map a free name (e.g. `bancadesk.podu.dev`) to GitHub Pages. Or later buy a cheap `.in` domain and point DNS to GitHub (still free hosting).

---

## 3. Connect the site to Supabase

1. Open your live URL.
2. Login with any name (role: Dealer or Admin).
3. Go to **Settings**.
4. Paste:
   - Project URL
   - anon public key
5. Click **Save & connect**.
6. Top bar should show **Live · real-time** (green).

Open the same URL on a second browser / phone → post a Signal from one → it appears on the other **immediately**.

---

## 4. What goes where

| Data | Where stored | Shared live? |
|------|----------------|--------------|
| Signals (alerts, stars, notes, call updates) | **Supabase** | Yes — real-time |
| Call log | **Supabase** | Yes — real-time |
| Daily MIS / Holdings / NCA Excel | **This browser only** (localStorage) | No (privacy + size) |
| OneDrive | Optional manual file share for team CSVs | Not used for Signals |

Upload large MIS files on each desk as needed (or share a OneDrive folder offline). Signals never depend on OneDrive.

---

## 5. Daily use

1. Login → Upload Daily MIS (Excel/CSV).
2. Home → **Quick signal** or Call log → Save.
3. All logged-in desks see the signal without refresh.
4. Dashboard shows KPIs from the MIS loaded in that browser.

---

## 6. Security notes (free tier)

- The **anon key** is public by design (it is in the browser). Policies in `schema.sql` allow read/write for the desk tables so the app works without Auth.
- For production hardening later: enable Supabase Auth, restrict RLS by user/role, and rotate keys.
- Optional local PIN in Settings locks the browser session only.

---

## 7. File list

```text
banca-desk-online/
├── index.html          ← the full website (deploy this)
├── README.md           ← this guide
└── sql/
    └── schema.sql      ← run once in Supabase SQL Editor
```

---

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| Offline / Channel error | Re-check URL + anon key; confirm `schema.sql` ran without errors |
| Signals not appearing on 2nd device | Both must use the **same** Supabase project keys |
| Upload fails | Use `.xlsx` / `.csv`; first sheet is read |
| Site 404 on GitHub | Pages source = `main` root; wait 2 minutes after push |
| Project paused | Open Supabase dashboard once → project wakes up |

---

**You are done when:** green **Live · real-time** pill is on, and a signal posted on phone appears on desktop without waiting 60 seconds.
