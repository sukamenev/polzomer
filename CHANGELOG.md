# Changelog

All notable changes to Polzomer are documented here. The project follows [Semantic Versioning 2.0.0](https://semver.org/).

## [0.1.3] - 2026-12-24

### Changed
- Clarified the command split: a bare `polzomer [file]` invocation is explicitly Score mode.
- `score` is now strictly a brief Q/10 report with takeaway and up to five main weak spots; `review` is the detailed section/line walkthrough with strengths, warnings, and Habr settings.

## [0.1.2] - 2026-12-24

### Changed
- Unified scoring dimension wording with the article: N — Novelty & Contribution (`новизна и вклад`), P — Shift in Practice or Understanding (`сдвиг в практике или понимании`), E — Semantic & Visual Ergonomics (`смысловая и визуальная эргономика`).
- Synced the Russian standalone prompt with the article: date is now "на текущий момент", W mentions copy-pasted default configs, and response wording matches.

## [0.1.1] - 2026-12-24

### Added
- Recommendations for Habr publication settings: format, translation flag, difficulty level, tags, target audience, and hubs.
- Exact Habr target audience list grouped as in the publication form.
- Semantic versioning metadata, README version line, and this changelog.

### Fixed
- Habr `<anchor>` TOC template now requires a blank line after each anchor line.

## [0.1.0] - 2026-12-22

### Added
- Initial release of the Polzomer article utility and Habr pre-flight skill.
