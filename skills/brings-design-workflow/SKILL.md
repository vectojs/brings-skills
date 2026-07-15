---
name: brings-design-workflow
description: Use when creating, inspecting, or preparing local Brings design documents with the Brings CLI or MCP server, especially before an automated design-document change.
---

# Brings Design Workflow

Brings is local-first. Treat a design document as user-owned data: inspect it
before automation, preserve its stable identifiers, and never imply a mutation
occurred when the installed tool only supports inspection.

## When to use

Use this skill when an Agent needs to create a local starter document, inspect
an existing document, or choose whether a request belongs in the CLI, MCP, or
the interactive editor. Do not use it for canvas rendering or editor layout;
use the VectoJS skills for those tasks.

## Safe workflow

1. Read the requested path and confirm whether the task is create or inspect.
2. Inspect before proposing a change. Keep `id`, page ids, and node ids stable.
3. Use the narrowest available surface:

| Need                                     | Surface        | Current command/tool      |
| ---------------------------------------- | -------------- | ------------------------- |
| Create an empty local document           | CLI            | `brings create <file>`    |
| Read document identity and counts        | CLI            | `brings inspect <file>`   |
| Let an MCP client read document metadata | MCP            | `brings_inspect_document` |
| Draw, select, or transform objects       | Brings website | Interactive editor        |

4. Report the exact file path and whether it was created or only inspected.

## Current capability boundary

The initial CLI and MCP release is deliberately read-oriented. Do not invent
write commands, edit JSON by hand, or claim an MCP mutation was completed.
When a requested mutation is not implemented, state the boundary and use the
interactive editor or propose a versioned CLI/MCP extension.

## Example

```bash
brings create ./landing-page.brings.json
brings inspect ./landing-page.brings.json
```

Expected outcome: the first command creates a document with one page; the
second prints its document id, name, page count, and node count.

## Common mistakes

- **Overwriting an existing document:** create only at an explicitly approved
  path; inspect first when the path may already exist.
- **Treating inspection as editing:** the current MCP tool returns metadata
  only and has no write side effect.
- **Reconstructing identity:** preserve ids from inspected documents; ids are
  document state, not display labels.
