# TableauPageFeedbackExtension Changelog

## 1.0.2 / 2026-12-10

- Ensure Tableau 0.31 compatibility.

- Fixed an issue where the leading `<!DOCTYPE>` was discarded on rendered
  pages.

- Properly set a feedback type to `nil` disables it as documented, where
  previously it would end up raising a `BadMapError`.

- Pages without `$feedback:` references will not be processed.

- Added usage rules.

## 1.0.1 / 2026-04-05

- Fixed an issue where markers were replaced in incorrect locations. Don't
  listen to the clanker when it says that `String.replace/3` is sufficient.

## 1.0.0 / 2026-04-05

- Initial release.
