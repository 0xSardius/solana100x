---
name: solana-redteam-audit
description: >-
  Performs a red-team security audit, vulnerability hunt, and compute-unit optimization
  pass on Solana Anchor/Token-2022 programs in products/. Writes failing LiteSVM exploit
  PoC tests for the builder to patch. Use when the user asks to audit, red-team, harden,
  or profile compute units on any product crate.
---

# Solana Red-Team Audit & CU Profiling

Use this skill when running `[AUDIT]` mode on any program in `products/`.

## Reference Grounding
Before auditing, consult the relevant local curriculum modules:
- `reference/curriculum/courses/anchor-and-programs/modules/week-7-testing-litesvm.md`
- `reference/curriculum/courses/anchor-and-programs/modules/week-8-security-vulnerability-analysis.md`
- `reference/curriculum/courses/anchor-and-programs/modules/week-9-compute-optimization.md`
- (If Token-2022) `reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-5-transfer-hooks-advanced.md` and `week-12-cpi-integration.md`

## Audit Checklist

1. **Account & Authority Validation**:
   - Missing `Signer` or `has_one` / `constraint` checks?
   - Arbitrary account substitution or missing `owner` check?
   - Type cosplaying / missing discriminator validation?
2. **PDA & Seed Integrity**:
   - Non-canonical bump accepted instead of canonical `bump`?
   - Missing namespace/prefix or user pubkey in seeds enabling seed collision?
   - Account revival / closing without zeroing data or draining lamports safely?
3. **Arithmetic & State Machines**:
   - Unchecked `+`, `-`, `*`, `/` instead of `checked_*`?
   - Precision loss or rounding in attacker's favor?
   - Invalid state transitions, re-execution / replay, or timelock bypass?
4. **CPI & Token-2022 Boundaries**:
   - Arbitrary CPI target program (not pinned via `Program<'info, T>` or `Interface<'info, TokenInterface>`)?
   - Transfer Hook `ExtraAccountMetaList` spoofing or missing mint/transferring flag checks?
   - Transfer Fee mismatch (assuming received amount == sent amount instead of net post-fee amount)?
5. **Compute Units & Transaction Size**:
   - Profile CU per instruction in LiteSVM.
   - Flag excessive heap allocations, unnecessary `AccountInfo` deserialization, or large `Box<Account<...>>` / zero-copy opportunities.

## Deliverable Format
1. Report findings ranked by severity (`Critical`, `High`, `Medium`, `CU/Optimization`) with exact file + line links.
2. For every `Critical` or `High` bug (or as a red-team drill even if clean), write a concrete **LiteSVM test** that demonstrates the exploit or proves the defense holds.
3. Update `PROGRESS.md` once all findings are resolved and tests pass.
