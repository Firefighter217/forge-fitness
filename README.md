# Forge Fitness — installable PWA

A standalone, mobile-first, editable fitness tracker. No paid service is required to use it locally.

## Included
- Editable 30-day hybrid calisthenics, strength, conditioning and mobility starter program
- Unlimited new workouts after Day 30; rename, duplicate, delete
- Editable exercise names, targets, sets, reps, loads and completion
- Quick/detailed logging, workout notes, dates, cardio logs
- Reusable templates, workout history, basic strength/consistency charts, bodyweight log
- In-workout rest timer (60, 90 or 120 seconds)
- JSON backups/import, CSV export of individual sets
- Installable PWA and offline caching after initial load
- Optional email/password cloud backup via Supabase

## Run locally
Run `python3 -m http.server 8080` in this folder, then visit `http://localhost:8080`. A file:// URL is not suitable for service workers.

## Publish for free with GitHub Pages
1. Create a new GitHub repository, e.g. `forge-fitness`.
2. Upload the files in this folder to the repository root.
3. Under Settings → Pages, set Deploy from branch → `main` → `/ (root)`.
4. Open the HTTPS Pages URL. It will be similar to `https://YOURNAME.github.io/forge-fitness/`.
5. On iPhone Safari, tap Share → Add to Home Screen → Add. The app opens independently from Safari.

Alternative: upload the folder to Netlify or Cloudflare Pages for free static hosting. Use HTTPS.

## Optional cross-device cloud backup / sync
1. Create a free Supabase project.
2. Open SQL Editor and run `supabase.sql` to create a row-level-security-protected table.
3. In Supabase Authentication, enable email/password sign-in. Confirm email if required.
4. In Supabase Project Settings / API, copy your Project URL and **publishable/anon** key. NEVER use a service_role or secret key in the app.
5. In Forge Fitness → Settings, enter these two values. Sign up, confirm email if required, and sign in.
6. On the first device, select **Sync now**. On other devices, sign in and choose **Download cloud data** before making edits.

**Important sync limitations:** This starter version uses last-write-wins cloud backups, not collaborative real-time merging. Changes on two devices at once may overwrite each other. Local writes are saved immediately; when signed in, edits are also pushed after a short delay. Session tokens are kept in sessionStorage (you may need to sign in again after closing the app). The cloud profile does not contain your Supabase connection settings. Export JSON regularly as an independent backup.

## Privacy and cost
- Without Supabase, data stays in browser localStorage on that device. Clearing website data or uninstalling may delete it. Export backups.
- With Supabase, data is stored in your own project under row-level security.
- GitHub Pages and Supabase both offer free tiers with limits and terms that may change. A custom domain is optional and usually costs money.
- This is a starter app, not a security-audited medical or production fitness service. Do not put sensitive health information in workout notes unless you are comfortable with the chosen storage provider.

## Future improvements
- Set-by-set auto-save across devices with conflict resolution
- Dedicated exercise media and movement library
- Background timer notifications and workout stopwatch
- Advanced charts for estimated 1RM, volume, PRs and cardio performance
- Authentication UX improvements and automated tests


## Strong CSV import and lifetime calendar (v2)
Open Settings → Import Strong CSV and select your Strong export. This imports completed workouts, dates, exercises, sets, reps, weights and available cardio fields. Import is additive and skips already-imported Strong sessions with the same timestamp and workout name. Open History for the month-by-month calendar; starred days have completed workouts. Never publish your personal CSV or JSON backup in a public GitHub repository. Keep it on your own device and import through the app. Cloud sync is optional and must be configured separately.
