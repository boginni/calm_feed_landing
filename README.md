# Calm Feed Landing

The landing page of Calm Feed (`~/src/chrome_extensions/safe_browsing`), a browser extension
that quiets news, politics, economy and doom content on YouTube, X and Instagram. A Flutter web
app in English and Portuguese, hosted on Firebase (`calm-feed-6ddf9`).

`feature_support_lib` and `feature_lib` must be cloned next to this folder.

## Running it

```bash
flutter pub get
cd packages/app_l10n && flutter gen-l10n && cd ../..
cd packages/app_assets && dart run scripts/generate_sources.dart && cd ../..

flutter run -d chrome --dart-define-from-file=debug.env             # this folder's texts
flutter build web --release --dart-define-from-file=release.env     # build/web, to publish
firebase deploy --only hosting                                      # https://calm-feed-6ddf9.web.app
```

| Key | What it does |
| --- | --- |
| `USES_LOCAL_FILES` | `true` shows only the files the page was built with. Keep it `true` until this repository is public on GitHub |
| `BASE_URL` | Where the latest files are read from: the root of this repository's `main` branch |
| `IS_PRODUCTION` | `true` in the published page |

## Changing the texts

- `github_files/landing/<language>.json`: the texts of the page.
- `github_files/releases.json`: the version, the author's link and the store links.

They are bundled into the build, so a change is published with a new build and deploy. Once this
repository is public and `release.env` has `USES_LOCAL_FILES=false`, the page also reads them from
GitHub each time it opens (first the built copies, then GitHub's), so pushing to `main` changes it
without a deploy. Their paths and the branch name are then part of the published page: don't
rename them.

### Publishing in a store

Put the store page in `github_files/releases.json`. A `url` of `null` shows "Coming soon".

```json
{ "browser": "chrome", "url": "https://chromewebstore.google.com/detail/..." }
```

`browser` is `chrome` or `firefox`.

### Texts

`icon` in `showcases` and `features`: `layers`, `levels`, `focus`, `phone`, `privacy`, `youtube`,
`x`, `instagram`, `shorts`, `rage_bait`, `corrections`, `memory` or `keywords`. Any other shows a leaf.

Buttons, messages and the feed drawing in the hero are in `packages/app_l10n` instead.

### Adding a language

Add `github_files/landing/<language>.json` and
`packages/app_l10n/lib/src/l10n/intl_<language>.arb`, then run `flutter gen-l10n`.

## Icon

The extension's leaf, redrawn at `icons/calm_feed_1024.png`; the web icons in `web/` and
`icons/web/` come from the same drawing.

## Checks

```bash
dart analyze    # with architecture_lints
flutter test
```
