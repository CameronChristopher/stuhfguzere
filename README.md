# Idea Box

A private place for quick ideas: type a thought or add an image, tag it, then filter and search. It runs entirely in your browser. There's no server and no account, and nothing leaves your device.

## Put it on GitHub Pages

1. Create a new repository on GitHub, for example `idea-box`.
2. Upload every file in this folder to the root of the repo (**Add file → Upload files**), then commit.
3. Go to **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**, then pick `main` and `/ (root)` and save.
4. After a minute, the site is live at `https://<your-username>.github.io/idea-box/`.

## Install it on your iPhone

1. Open the site in **Safari**.
2. Tap **Share → Add to Home Screen → Add**.
3. Open it from the new **Ideas** icon. It runs full-screen and works offline.

## Where your ideas are saved

Ideas and images are saved in the browser's own storage (IndexedDB) on each device. Keep in mind:

- **Nothing syncs.** Your laptop and phone each have their own box.
- **On iPhone, the home-screen app and Safari keep separate storage.** Add your ideas in the home-screen app and use that one.
- **Back up now and then.** Tap **Back up** to save a `.json` file. On iPhone, choose **Save to Files** from the share sheet. **Restore** loads a backup and merges it in, and you can also use it to move ideas between devices. The app reminds you if you haven't backed up in 30 days.
- Clearing the site's data in your browser settings, or deleting the home-screen app, erases its ideas. Restore from a backup to get them back.

## Updating

After you change any file, edit `sw.js` and bump `VERSION` (for example to `idea-box-v2`). Without that, phones keep serving the old offline copy. The new version shows up the second time you open the app after the change.

## Files

| File | What it does |
| --- | --- |
| `index.html` | The whole app: page, styles and script |
| `sw.js` | Offline caching |
| `manifest.webmanifest` | App name, colors and icons for home-screen installs |
| `icon-192.png`, `icon-512.png`, `apple-touch-icon.png` | App icons |
