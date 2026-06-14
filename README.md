# devepictech-oss.github.io

GitHub Pages **root site** for the `devepictech-oss` organization.

## Why this repo exists

AdMob and other ad networks crawl `app-ads.txt` at the **domain root**:

- Required: `https://devepictech-oss.github.io/app-ads.txt`
- Not valid for AdMob: `https://devepictech-oss.github.io/epicdev/app-ads.txt`

The main developer site lives in the [epicdev](https://github.com/devepictech-oss/epicdev) repo (`/epicdev/` path). This repo only hosts root-level files.

## Setup (one time)

1. Create a **public** repo named exactly `devepictech-oss.github.io` under the `devepictech-oss` GitHub org.
2. Push the contents of this folder to the `main` branch.
3. In GitHub → **Settings → Pages**, set source to **Deploy from branch** → `main` → `/ (root)`.
4. Wait a few minutes, then verify: [https://devepictech-oss.github.io/app-ads.txt](https://devepictech-oss.github.io/app-ads.txt)
5. In AdMob → **App settings → App-ads.txt**, click **Check for updates**.

## App store developer website

Keep your Play Store / App Store developer URL as:

`https://devepictech-oss.github.io`

(or your custom domain if you add one later — then move `app-ads.txt` to that domain root).
