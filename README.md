# Banca Desk Online (GitHub Pages + Supabase)

Works multi-PC. No OneDrive. No Signals. No offline mode.

## 1. Supabase (once)
1. SQL Editor → run full `sql/schema.sql`
2. Copy Project URL + **publishable** key

## 2. GitHub Pages
1. Upload `index.html` to public repo root
2. Settings → Pages → main branch / root
3. Open `https://USER.github.io/REPO/`

## 3. First login (setup)
1. Open site → first-time setup form
2. Admin ID + password + recovery code (save recovery offline)
3. Paste Supabase URL + publishable key
4. Create admin & enter

## 4. Multi-PC
1. Admin PC: Cloud files → upload **DailyMIS.xlsx** (category DailyMIS workbook)
2. Other PC: same site → login → Cloud files → **Load into desk**
3. Optional: upload margin JSON (sample_margin.json) category margin

## 5. Password reset
Login → Forgot password → Admin ID + recovery code + new password

## 6. Tabs
Home · Dashboard · Daily MIS · Holdings · MTF · NCA · Growth · Incentives · Analysis · Margin/Pledge · Cloud files · Call log · Reports · Settings

## 7. Real file columns supported
Daily MIS: dtform, Branch, ClientID, Product, TotalVol, TotalBrkg, Mapping
Holding: ClientID, Script Name, ISIN, Qty, Total Value
MTF: ClientID, Avg TF columns, FY Rev
NCA / NCA Calling sheets
