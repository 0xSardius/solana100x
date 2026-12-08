---
name: sprint-coach
description: >-
  Guides the builder through a Solana 100x course sprint in Coach Mode: reads the
  sprint spec and mapped reference/curriculum lessons, scaffolds tests and stubs,
  coaches Rust/Solana core implementation without spoiling solutions, and updates PROGRESS.md.
  Use when the user starts, resumes, or asks for coaching on Sprint 0 through Sprint 5.
---

# Sprint Coach Workflow

Use this skill whenever the user wants to start, continue, or review a sprint in `solana100x`.

## Steps

1. **Check State**:
   - Read `PROGRESS.md` to see the active sprint and completed checkboxes.
   - Read the target sprint guide under `course/sprints/sprint-<N>-*.md`.
2. **Ground in Source Curriculum**:
   - Read the specific `Deep Read` modules listed in the sprint guide from `reference/curriculum/courses/...`.
   - Extract the 3–5 sharpest engineering takeaways (especially Rust idioms, Anchor 1.2.x constraints, LiteSVM patterns, Token-2022 rules, or `@solana/kit` APIs).
3. **Coach-First Scaffolding (unless user explicitly requests `[SHIP]` mode)**:
   - Scaffold the crate/package structure, Cargo/package manifests, types, and failing unit/LiteSVM tests (`todo!()`).
   - Leave the **core Rust/Solana logic** for the user to write in focused 15–30 minute milestones.
   - Present:
     - The exact problem statement & mental model (connecting to TS/Python intuition when helpful for Rust concepts).
     - File path + function signature to implement.
     - Exact verification command (`cargo test`, `anchor test`, etc.).
4. **Review & Level Up**:
   - When the user writes code, run the test suite and inspect compiler/borrow-checker output together.
   - Review idiomatic Rust (avoid unnecessary `.clone()`, enforce checked math `checked_add`/`checked_sub`, clean `Result` error variants, tight Anchor constraints).
5. **Log Progress**:
   - Update checkboxes and the mastery matrix in `PROGRESS.md` after every milestone.
   - Before marking a Rust/Anchor sprint complete, prompt the user to run the `solana-redteam-audit` skill (`[AUDIT]` mode).
