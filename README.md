# Stuhfguzere

A private place for quick ideas: type a thought or add an image, tag it, then filter and search. Ideas are saved on each device first, so the app works offline. Turn on **Sync** to keep your laptop and iPhone in step through a free Supabase project.

Live at **https://cameronchristopher.github.io/stuhfguzere/** (once GitHub Pages is on).

## Put it on GitHub Pages

1. In the repo, go to **Settings → Pages**.
2. Under **Build and deployment**, choose **Deploy from a branch**, pick `main` and `/ (root)`, and save.
3. After a minute or two, the site is live at the address above.

## Install it on your iPhone

1. Open the site in **Safari**.
2. Tap **Share → Add to Home Screen → Add**.
3. From then on, open it from the **Ideas** icon. It runs full-screen and works offline.

On iPhone, the home-screen app keeps its own storage, separate from Safari. Use the home-screen app.

## Turn on sync (free, about 10 minutes, once)

Sync uses Supabase's free plan. No card is needed. Your ideas and images are stored in your own project, and only your account can read them.

### 1. Create the project

1. Sign up at [supabase.com](https://supabase.com) and click **New project**. Any name, any region near you. Save the database password somewhere; the app doesn't need it.
2. When the project is ready, open **SQL Editor**, click **New query**, paste the whole of [`setup.sql`](setup.sql) and click **Run**. This creates the `ideas` table and a private `idea-images` bucket, each locked to the signed-in owner.

### 2. Point sign-up emails at the app

Go to **Authentication → URL Configuration** and set **Site URL** to `https://cameronchristopher.github.io/stuhfguzere/`. The confirmation link in your sign-up email then opens the app instead of an error page.

### 3. Copy two values

- **Project URL**, for example `https://abcdefgh.supabase.co`. It's under **Project Settings → Data API**, or behind the **Connect** button at the top of the dashboard.
- **Publishable key** from **Project Settings → API Keys**. On older projects it's the **anon / public** key. This key is safe to use in a web page; your data stays protected by your sign-in.

### 4. Connect your first device

1. In Stuhfguzere, tap **Sync** and paste the project URL and key.
2. Enter your email and a password, then tap **Create account**.
3. Open the confirmation email, tap the link, then come back to Stuhfguzere and tap **Sign in**.

Everything already on that device uploads in the background.

### 5. Connect your other device

Tap **Sync**, paste the same URL and key, and **Sign in** with the same email and password. Your ideas download, images included.

### 6. Lock the door (recommended)

Back in Supabase, go to **Authentication → Sign In / Providers** and turn off **Allow new users to sign up**. Nobody else can then create an account on your project.

## How sync behaves

- Changes sync by themselves: a couple of seconds after you save, whenever you open the app, and every minute while it's open. **Sync → Sync now** forces one.
- The dot on the Sync button shows the state: green is synced, yellow is syncing, red is a problem, grey is off.
- If you edit the same idea on both devices, the most recent edit wins. Deletions sync too.
- With no connection, ideas still save on the device and upload once you're back online.

### If sync says Supabase can't be reached

Supabase pauses free projects after about a week with no activity. Opening the app on either device counts as activity, so regular use keeps it awake. If it does pause, open your project in the Supabase dashboard and choose **Restore project**. Nothing is lost: each device keeps its own copy and catches up when the project is back.

## Backups

**Back up** saves everything, images included, to a single `.json` file (on iPhone, choose **Save to Files**). **Restore** loads one and merges it in. This is a good safety net even with sync on.

## Updating

After you change any file, edit `sw.js` and bump `VERSION`. Without that, installed copies keep the old offline version. The new version shows up the second time you open the app after the change.

## Files

| File | What it does |
| --- | --- |
| `index.html` | The whole app: page, styles and script |
| `setup.sql` | One-time Supabase setup: table, image bucket and access rules |
| `sw.js` | Offline caching |
| `manifest.webmanifest` | App name, colors and icons for home-screen installs |
| `icon-192.png`, `icon-512.png`, `apple-touch-icon.png` | App icons |
