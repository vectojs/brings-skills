# Brings Skills

Agent Skills for safe, local-first Brings design-document automation.

## Skills

| Skill                    | Use it for                                                       |
| ------------------------ | ---------------------------------------------------------------- |
| `brings-design-workflow` | Creating, inspecting, and changing local Brings documents safely |

The workflow exposes only the released named CLI commands and MCP tools. It
uses optimistic revisions, sidecar locking, atomic file replacement, dry-run
ID replay, and post-mutation inspection rather than direct JSON editing.

## Install

```bash
skills add vectojs/brings-skills --all
```

## Local development

Each skill lives in `skills/<name>/SKILL.md`. Validate discovery with:

```bash
skills add . --list
./scripts/validate-surface-names.sh
```

## License

MIT
