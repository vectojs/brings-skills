---
name: brings-design-workflow
description: Use when creating, inspecting, or safely changing local Brings design documents with the Brings CLI or MCP server.
---

# Brings Design Workflow

Brings documents are user-owned local data. Use one named intention at a time,
guard every existing-document mutation with its inspected revision, and verify
the durable result. Never edit document JSON by hand or invent a generic
command escape hatch.

## Inspect, intend, verify

1. Confirm the file path and requested outcome.
2. Inspect the document and capture its `revision`.
3. Select exactly one named CLI command or MCP tool from the table below.
4. Pass the captured `expectedRevision`. Use dry-run when a preview is useful.
5. If dry-run generated IDs, copy those IDs into the durable replay.
6. Execute exactly one intention.
7. Inspect again. Report the path, revision transition, affected node IDs, and
   any warnings.
8. Stop on a mismatch or command error. Re-inspect before forming a new
   intention; never work around an error by changing JSON directly.

`brings create <file>` creates a new document without replacing an existing
path. Only `brings create <file> --force` requires explicit user authorization;
a request to create a document does not authorize replacement.

## Capability table

| Intent              | CLI command               | MCP tool                     |
| ------------------- | ------------------------- | ---------------------------- |
| Create document     | `brings create`           | Not available                |
| Inspect document    | `brings inspect`          | `brings_inspect_document`    |
| Create frame        | `brings frame create`     | `brings_create_frame`        |
| Create rectangle    | `brings rectangle create` | `brings_create_rectangle`    |
| Create text         | `brings text create`      | `brings_create_text`         |
| Set node properties | `brings node set`         | `brings_set_node_properties` |
| Transform nodes     | `brings node transform`   | `brings_transform_nodes`     |
| Delete nodes        | `brings node delete`      | `brings_delete_nodes`        |
| Group nodes         | `brings node group`       | `brings_group_nodes`         |
| Ungroup node        | `brings node ungroup`     | `brings_ungroup_node`        |
| Move layers         | `brings layer move`       | `brings_move_nodes`          |

CLI mutations require `--expected-revision <non-negative-safe-integer>` and
accept `--dry-run` and `--json`. MCP mutation tools use `expectedRevision` and
optional `dryRun`. Colors accept only `#RRGGBB`, `#RRGGBBAA`, or `none` on the
CLI; MCP uses the same hexadecimal strings or explicit `null`. Coordinates for
creation are parent-local. Transform deltas and scale origins are page-space.

## Safe mutation example

```bash
# Capture revision 12 from this result.
brings inspect ./design.brings.json --json

# Preview and retain generatedNodeIds[0] from the result.
brings rectangle create ./design.brings.json --x 40 --y 64 \
  --expected-revision 12 --dry-run --json

# Replay the preview with the exact generated ID. Do not generate another ID.
brings rectangle create ./design.brings.json --x 40 --y 64 \
  --expected-revision 12 \
  --id 11111111-1111-4111-8111-111111111111 --json

brings inspect ./design.brings.json --json
```

The `--id` value in the durable command must be the actual
`generatedNodeIds[0]` returned by the dry run. MCP clients follow the same
sequence with `brings_inspect_document`, `brings_create_rectangle` using
`dryRun: true`, then a durable call using the returned ID.

## Conflicts, locks, and warnings

- `document.revision-conflict` means another change won. Do not retry with the
  old intention automatically. Inspect again, compare the new state, and form
  a new intention with the new revision.
- `document.locked` means a cooperating CLI or MCP writer owns the sidecar
  `<file>.brings.lock`. Wait for that operation to finish. If it appears stale,
  show its metadata to the user and remove it only after a human confirms the
  recorded process is gone.
- `document.lock-release-failed` before commit means no mutation was reported
  as successful. After commit it appears in `warnings`; the document did
  change, so verify it and ask the user to recover the owned lock manually.
- A dry run never changes the document. It also does not reserve generated IDs
  or the revision; durable replay can still conflict and must stop safely.
- External programs that ignore the Brings sidecar lock are outside the
  cooperative concurrency guarantee.

Brings has no accounts, cloud synchronization, multiplayer presence, or
collaboration. Do not imply that a local mutation was synchronized elsewhere.

## Common mistakes

- Reusing a revision after any successful mutation instead of inspecting again.
- Re-running a dry run without replaying its returned generated IDs.
- Treating `document.locked` as permission to delete a lock automatically.
- Reporting failure after a committed result that contains only a lock-release
  warning.
- Requesting extra authorization for ordinary named mutations; only destructive
  document replacement via `brings create --force` has that explicit gate.
