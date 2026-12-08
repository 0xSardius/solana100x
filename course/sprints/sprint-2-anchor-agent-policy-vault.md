# Sprint 2 — Anchor 1.2 & LiteSVM: Policy-Guarded Agent Vault

**Product**: `products/02-agent-policy-vault/`  
**Mode**: `[COACH]` for Anchor program & LiteSVM tests → **`[AUDIT]`** mandatory before completion  
**Why This Product**: Giving an autonomous AI agent a raw hot wallet is an instant drain risk. You will architect and harden an on-chain **Agent Policy Vault** in **Anchor 1.2.x** where a human owner funds a PDA vault and delegates restricted execution rights to an AI Agent keypair — enforced cryptographically by the Solana runtime, not an off-chain prompt.

---

## Curriculum Grounding
- **Deep Build (`reference/curriculum/courses/anchor-and-programs/modules/`)**:
  - [Week 2: State Definition](../../reference/curriculum/courses/anchor-and-programs/modules/week-2-state-definition.md)
  - [Week 3: Instruction Contexts & Constraints](../../reference/curriculum/courses/anchor-and-programs/modules/week-3-instruction-contexts.md)
  - [Week 4: PDA Fundamentals](../../reference/curriculum/courses/anchor-and-programs/modules/week-4-pda-fundamentals.md) *(Skim)*
  - [Week 5: Advanced PDA Patterns](../../reference/curriculum/courses/anchor-and-programs/modules/week-5-advanced-pda-patterns.md)
  - [Week 6: Cross-Program Invocations](../../reference/curriculum/courses/anchor-and-programs/modules/week-6-cross-program-invocations.md)
  - [Week 7: Testing with LiteSVM](../../reference/curriculum/courses/anchor-and-programs/modules/week-7-testing-litesvm.md)
  - [Week 8: Security & Vulnerability Analysis](../../reference/curriculum/courses/anchor-and-programs/modules/week-8-security-vulnerability-analysis.md)
  - [Week 9: Compute Optimization](../../reference/curriculum/courses/anchor-and-programs/modules/week-9-compute-optimization.md)
- **Systems Deep Read (`reference/curriculum/courses/blockchain-basics/modules/`)**:
  - [Week 12: Solana Architecture Deep Dive](../../reference/curriculum/courses/blockchain-basics/modules/week-12-solana-architecture-deep-dive.md)
  - [Week 13: Performance Analysis & Optimization](../../reference/curriculum/courses/blockchain-basics/modules/week-13-performance-analysis-optimization.md)

---

## On-Chain Architecture

### Account Hierarchy (PDAs)
1. **`VaultConfig`** — seeds: `[b"vault", owner.key().as_ref(), &vault_id.to_le_bytes()]`
   - `owner: Pubkey`, `vault_id: u64`, `is_paused: bool`, `agent_count: u16`, `bump: u8`
2. **`AgentPolicy`** — seeds: `[b"agent_policy", vault.key().as_ref(), agent_signer.key().as_ref()]`
   - `vault: Pubkey`, `agent_signer: Pubkey`, `max_per_tx: u64`, `epoch_budget: u64`, `spent_in_window: u64`, `window_start_ts: i64`, `window_duration_secs: i64`, `allowed_mint: Pubkey`, `is_active: bool`, `bump: u8`
3. **`VaultTokenAccount`** — ATA owned by `VaultConfig` PDA (via `TokenInterface`, ready for both SPL Token & Token-2022!).

### Instructions
1. `initialize_vault(vault_id: u64)` — initializes `VaultConfig` + PDA authority.
2. `register_agent(max_per_tx, epoch_budget, window_duration_secs, allowed_mint)` — owner-only registration of an AI agent delegate with strict policy bounds.
3. `execute_agent_transfer(amount: u64)` — signed by `agent_signer`:
   - Verifies vault not paused & policy active.
   - Rolls over spending window cleanly using `Clock::get()?.unix_timestamp`.
   - Enforces `amount <= max_per_tx` and `spent_in_window.checked_add(amount) <= epoch_budget`.
   - Executes PDA-signed CPI (`transfer_checked`) via `anchor_spl::token_interface`.
   - Emits an Anchor event `AgentSpendExecuted` for off-chain telemetry (Sprint 1 & Sprint 5!).
4. `pause_or_revoke_agent` & `close_agent_policy` — owner kill-switch & safe rent reclamation.

---

## Milestones

### Milestone 2.1 — State, Constraints & PDA Design
- Use `#[derive(InitSpace)]`, canonical bumps stored on-chain, and tight Anchor constraints (`has_one`, `seeds`, `bump`, `token::mint`, `token::authority`).

### Milestone 2.2 — Signed PDA CPI & Checked Math
- Implement `execute_agent_transfer` with `token_interface::transfer_checked` and zero unchecked arithmetic.

### Milestone 2.3 — LiteSVM Test-Driven Development
- Write a blazing-fast Rust **LiteSVM** test suite covering:
  - Happy path: fund vault → register agent → execute transfer → verify balance & event.
  - Window rollover: warp `Clock` in LiteSVM past `window_duration_secs` → verify budget resets cleanly.
  - Policy breaches: exceed `max_per_tx`, exceed `epoch_budget`, wrong `allowed_mint`, paused vault, unauthorized signer.

### Milestone 2.4 — Mandatory `[AUDIT]` Red-Team & CU Profiling
- Trigger the `solana-redteam-audit` skill!
- Attempt attacks in LiteSVM: fake vault substitution, spoofed ATA owner, non-canonical bump, arithmetic overflow at `u64::MAX`, re-init/revival on closed policy.
- Measure exact Compute Units per instruction and optimize hot paths (note Transaction v1 CU/fee semantics from Week 9).

---

## Definition of Done
- [ ] `anchor build` succeeds cleanly on Anchor 1.2.x.
- [ ] Full LiteSVM unit + clock-warp + exploit defense suite passes in < 5 seconds.
- [ ] Red-team `[AUDIT]` report has 0 unresolved Critical/High findings + documented CU table.
- [ ] `PROGRESS.md` updated.
