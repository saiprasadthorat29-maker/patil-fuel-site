# PATIL ONSITE FUEL — GitHub + Supabase setup

A static, mobile-friendly diesel-pump accounting app. The frontend is `index.html`; Supabase provides email/password authentication and per-user database storage.

## Project files

- `index.html` — complete app
- `config.js` — Supabase browser configuration (fill this in before deployment)
- `config.example.js` — template for the configuration file
- `supabase.sql` — database table and Row Level Security policies
- `.nojekyll` — helps GitHub Pages serve the site as a plain static app

## 1. Create the Supabase backend

1. Open [Supabase](https://supabase.com/) and create a project. Choose a region close to India, such as Mumbai if available.
2. Open **SQL Editor → New query**.
3. Open `supabase.sql` from this project, copy all its contents into the SQL Editor, and click **Run**.
4. In **Project Settings → API** (or **Data API / API Keys**, depending on the dashboard layout), copy:
   - **Project URL**
   - **anon / publishable public key** (the browser-safe key)
5. Open `config.js` and replace the two example values:
   - `url` with the Project URL
   - `anonKey` with the anon/public key

**Security:** Never use the `service_role` key, secret key, or database password in frontend code. The anon/public key is designed to be visible in a browser; the Row Level Security policies in `supabase.sql` restrict each signed-in user to their own rows.

## 2. Configure authentication

1. In Supabase, open **Authentication → URL Configuration**.
2. Set the Site URL to your deployed website URL after you deploy it.
3. Add the deployed URL to **Redirect URLs** if Supabase asks for it.
4. Email/password authentication is used by this app. Create your own account through the app's **Create account** button.
5. For a private business app, create the owner account first, then turn off public sign-ups in **Authentication → Settings / Providers → Email** (dashboard wording may vary). Add any additional users yourself from the Supabase dashboard.

If email confirmation is enabled, confirm the account using the email Supabase sends before logging in.

## 3. Upload to GitHub

1. Sign in to [GitHub](https://github.com/) and create a repository named `patil-fuel-site`.
2. Keep it **Private** if the app is for internal business use. (GitHub Pages availability for private repositories depends on your GitHub plan and repository settings.)
3. Extract this ZIP on your computer.
4. Open the repository → **Add file → Upload files**.
5. Upload the contents of this folder (not the outer ZIP and not an extra nested folder).
6. Commit the files to the `main` branch.

`config.js` contains only the Supabase URL and browser-safe anon/public key. It is okay for these values to be visible, provided the database RLS policies are enabled and you never use a secret/service-role key.

## 4. Publish with GitHub Pages

1. In the repository, open **Settings → Pages**.
2. Under **Build and deployment**, choose **Deploy from a branch**.
3. Select branch `main` and folder `/(root)`, then Save.
4. Wait for GitHub Pages to publish. Your URL will look like:
   `https://YOUR-GITHUB-USERNAME.github.io/patil-fuel-site/`
5. Copy that exact URL into Supabase **Authentication → URL Configuration → Site URL**, and add it to Redirect URLs.

## 5. Test before entering real business data

- Create an owner account and log in.
- Add one test meter reading and a cash/online entry.
- Refresh the page and verify the data remains.
- Log out and back in.
- If you create a second test account, verify it cannot see the first account's data.
- Test Excel export and JSON backup/restore.
- Remove any demo records before using the app for actual accounts.

## Important operational notes

- Keep a separate backup using **Settings → Download backup (JSON)**.
- The browser app currently stores daily accounting records in Supabase; it does not store customer profiles.
- GitHub hosts the static frontend; Supabase is the backend (authentication + database).
- Do not publish actual business data, passwords, database passwords, or Supabase secret/service-role keys in GitHub.


## Troubleshooting: page stays on “Connecting to database…”

The updated frontend now shows a specific error instead of remaining blank. Check:
1. `config.js` exists in the same repository folder as `index.html` (repository root).
2. The URL is the Supabase Project URL, beginning `https://` and ending `.supabase.co`.
3. The key is the browser-safe publishable/anon key, not a secret/service-role key.
4. The Supabase project is active and the browser has internet access to load the Supabase JavaScript CDN.
5. The `days` table and its policies were created by running `supabase.sql`.

Open browser Developer Tools (F12) → Console for any remaining error. Never share a secret key or database password in screenshots.


## Supabase project configuration

This package has `config.js` prefilled with the Supabase Project URL and publishable key supplied for this deployment. The publishable key is browser-safe, but database access still depends on the SQL schema and Row Level Security policies being installed. Do not add any Supabase secret/service-role key or database password to this repository.


## Final tally calculation

The dashboard, daily report, monthly report, charts, and Excel accounting exports use:

**Final Tally = Cash + Online + Expenses + Credit / Udhaari Sales**

Credit received is shown separately and is not added again. The diesel reconciliation difference remains **Diesel Sales - Cash - Online - Credit Sales**; expenses do not change that reconciliation.


## Website logo update

The PATIL ONSITE FUEL square logo is stored at `assets/patil-onsite-fuel-logo.png`. The website header displays it beside the PATIL ONSITE FUEL title, and the same image is configured as the browser favicon. Keep the `assets` folder beside `index.html` when uploading to GitHub Pages.
