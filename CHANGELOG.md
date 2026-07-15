# Changelog

All notable changes to this repository are documented here.

## Unreleased

### Added

- Named CLI and MCP capability tables for every released design intention.
- Inspect-intend-verify guidance for revision-safe local mutations, dry-run ID
  replay, lock recovery, and post-commit warnings.
- Static validation for documented command and tool names.

### Changed

- Expanded `brings-design-workflow` from its read-only boundary to safe local
  document mutation.
- Limited the explicit authorization gate to `brings create --force`; ordinary
  named intentions follow the user's existing request.
