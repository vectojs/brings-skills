#!/usr/bin/env bash

set -euo pipefail

skill_file="skills/brings-design-workflow/SKILL.md"

cli_commands=(
  "brings create"
  "brings inspect"
  "brings frame create"
  "brings rectangle create"
  "brings text create"
  "brings node set"
  "brings node transform"
  "brings node delete"
  "brings node group"
  "brings node ungroup"
  "brings layer move"
)

mcp_tools=(
  "brings_inspect_document"
  "brings_create_frame"
  "brings_create_rectangle"
  "brings_create_text"
  "brings_set_node_properties"
  "brings_transform_nodes"
  "brings_delete_nodes"
  "brings_group_nodes"
  "brings_ungroup_node"
  "brings_move_nodes"
)

for surface in "${cli_commands[@]}" "${mcp_tools[@]}"; do
  if ! grep -Fq "$surface" "$skill_file"; then
    printf 'Missing documented Brings surface: %s\n' "$surface" >&2
    exit 1
  fi
done

required_safety_terms=(
  "--expected-revision"
  "expectedRevision"
  "document.revision-conflict"
  "document.locked"
  "document.lock-release-failed"
  "generatedNodeIds"
  "brings create --force"
)

for term in "${required_safety_terms[@]}"; do
  if ! grep -Fq -- "$term" "$skill_file"; then
    printf 'Missing documented Brings safety term: %s\n' "$term" >&2
    exit 1
  fi
done

printf 'Validated %d CLI commands, %d MCP tools, and safety guidance.\n' \
  "${#cli_commands[@]}" "${#mcp_tools[@]}"
