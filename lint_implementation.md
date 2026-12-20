# Adopting the new architecture_lints rules

All 14 rules that were missing are now turned on in `analysis_options.yaml`:
`repository_takes_no_functions`, `data_store_holds_state`, `factory_without_io`,
`repository_methods_return_future`, `avoid_dart_io`, `max_two_plain_checks`,
`avoid_negated_if`, `avoid_nested_ternary`, `plain_collection_elements`,
`avoid_map_entry_pattern`, `blank_line_around_collection_for`,
`doc_comment_shape`, `avoid_if_wrapping_if`, `assets_in_assets_package`.

When the rules were first turned on, `dart analyze` reported 27 findings (4 already
there before this change, 23 new). Now 4 remain. `flutter test` passes (11 tests).
Nothing is committed.

## What changed

| Rule | Where | Fix |
| --- | --- | --- |
| `avoid_negated_if` | `device_runtime_datasource.dart` | `if (isOpened) return;`, then `throw` |
| `avoid_negated_if` | `landing_showcase_component.dart` | local `isIllustrationLast` |
| `plain_collection_elements` | `releases_model.dart` | filter into `installsOfKnownBrowsers` first; its doc comment became unneeded |
| `blank_line_around_collection_for` | `landing_success_component.dart` | blank lines around the showcases `for` |
| `avoid_nested_ternary` | `app_design_system` `inverse_brightness_builder.dart` | local `oppositeTheme` (CHANGELOG added, as CLAUDE.md asks) |
| `doc_comment_shape` | 14 docs | asked first whether the code could say it: |
| | `RepositoryFilesDatasource` | doc deleted, parameter renamed `pathFromRoot` |
| | `LandingStore.requestedLanguageCode` | doc deleted, renamed `lastRequestedLanguageCode` |
| | `LandingPreviewButtonWidget` | doc deleted (the name and the missing callback say it) |
| | `AppDependencies._registerAll` | the doc was about `Settings`. It moved onto a new `_registerSettings` |
| | the rest | rewritten in the expected shape, with a `[reference]` |
| `avoid_one_letter_names` (older) | `app_dependencies.dart` | `i` became `locator`; CLAUDE.md examples updated to match |
| `name_what_it_is` (older) | `theme_data_extensions.dart` | `usesCustomFont` became `shouldUseCustomFont` |

The rules `repository_*`, `data_store_holds_state`, `factory_without_io`,
`avoid_dart_io`, `max_two_plain_checks`, `avoid_if_wrapping_if` and
`avoid_map_entry_pattern` already found nothing.

## The 4 that remain (left as they were)

1. **`name_what_it_is` on `set state(LandingStoreState value)`:
   this is a lint bug.** The README says `value` is fine as a setter's parameter,
   but in `name_what_it_is.dart` `checkParameter` takes `isOfSetter` and never
   reads it. It goes straight to `checkVariable`. The fix is in
   `feature_support_lib`, roughly `if (isOfSetter && emptyNouns.contains(name.lexeme)) return;`.
2. **`assets_in_assets_package` on the root `pubspec.yaml`: this case needs an
   exception.** `github_files/` sits in the app's assets on purpose. Those files
   are also read from GitHub at their repository path, and CLAUDE.md allows this
   one case ("except the files also read from GitHub"). Moving them into
   `app_assets` would break the GitHub path the live page reads. Ideas: let a
   package opt paths out, or skip paths outside `assets/`. Also, the finding is
   shown on `lib/main.dart:1:1`, so an `// ignore:` would have to go in an
   unrelated file.
3. **`doc_comment_shape` on `packages/app_assets/lib/app_assets.dart`: generated
   code.** `scripts/generate_sources.dart` writes `/// GENERATED CODE - DO NOT
   MODIFY BY HAND` above `library;`. Changing it to `//` gives an
   `avoid_comments` finding plus the SDK's `unnecessary_library_directive`
   instead, so I put it back. The lints should skip files whose header says
   `GENERATED CODE`. That's the usual convention, and CLAUDE.md already says
   "Generated code is exempt".
4. **`avoid_widget_methods` on `ThemeRegistryWidget.of`:** this was there
   before. `of(context)` is the usual `InheritedWidget` lookup and returns the
   inherited widget itself, not a built subtree. The rule could skip static
   `of`/`maybeOf` on an `InheritedWidget`.

## Notes on the rules

- `doc_comment_shape`: the summary check treats any first word that ends in
  `s` as a verb. So a well-meaning doc gets through simply because of how it
  starts, and a real summary like "Shows ..." only passes by the same luck.
  It works, but rewriting docs to "add a `[reference]`" can slide into
  satisfying the regex instead of documenting. I deleted docs wherever a name
  could carry the meaning, and only rewrote the ones that know something the
  code can't.
- `comment_references` (an SDK lint, turned on here) and `doc_comment_shape`
  pull against each other. The `[reference]` has to be in scope, so a widget
  can't point to the parent that uses it without an extra import. That's why
  `LandingPreviewChannelRowWidget.title` uses `[channel]` plus a `QUIRK:`
  paragraph.
- Unrelated thing I noticed: CLAUDE.md says the seed is `#2F6B4F`, but
  `CalmFeedColors` defaults to `0xFF006D38`. I didn't touch it.
