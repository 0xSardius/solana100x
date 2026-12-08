# Sprint 4 — Production Governance: Human-in-the-Loop Agent Multisig & Recovery

**Product**: `products/04-agent-multisig-guard/`  
**Mode**: `[COACH]` for state machine, multisig & recovery core → **`[AUDIT]`** mandatory  
**Why This Product**: Real production AI agents operate across two tiers of trust:
- **Autonomous Tier** (Sprint 2): Small, bounded transfers execute immediately within the agent's policy cap.
- **Escalation Tier** (Sprint 4): High-value trades, protocol upgrades, or policy changes trigger an on-chain **Proposal → Timelock → Human Multi-Sig Approval** state machine — backed by **Emergency Freeze** and **Compromised Key Rotation / Recovery**.

This sprint maps straight onto the capstone engineering weeks of `anchor-and-programs` (Weeks 10–15).

---

## Curriculum Grounding
- **Deep Build (`reference/curriculum/courses/anchor-and-programs/modules/`)**:
  - [Week 10: Upgrade Authority & Versioning](../../reference/curriculum/courses/anchor-and-programs/modules/week-10-upgrade-authority-versioning.md)
  - [Week 11: Complex State Machines](../../reference/curriculum/courses/anchor-and-programs/modules/week-11-complex-state-machines.md)
  - [Week 12: Integration Patterns](../../reference/curriculum/courses/anchor-and-programs/modules/week-12-integration-patterns.md)
  - [Week 13: Multisig Core Architecture](../../reference/curriculum/courses/anchor-and-programs/modules/week-13-multisig-core-architecture.md)
  - [Week 14: Timelock Approval Workflows](../../reference/curriculum/courses/anchor-and-programs/modules/week-14-timelock-approval-workflows.md)
  - [Week 15: Emergency Procedures & Recovery](../../reference/curriculum/courses/anchor-and-programs/modules/week-15-emergency-procedures-recovery.md)
- **Systems Deep Read (`reference/curriculum/courses/blockchain-basics/modules/`)**:
  - [Week 14: Security Attacks & Formal Verification](../../reference/curriculum/courses/blockchain-basics/modules/week-14-security-attacks-formal-verification.md)

---

## On-Chain Architecture

### Role-Based Multisig & Escalation State Machine
- **Roles**:
  - `Owner` (M-of-N human signers): approve high-value proposals, rotate keys, upgrade config.
  - `Guardian` (1-of-K fast responder): can trigger **Emergency Freeze** immediately (cannot move funds!).
  - `Agent` (autonomous delegate): can submit `EscalationProposal` when a desired action exceeds its Sprint 2 policy cap.
- **Proposal State Machine**:
  ```text
  Draft/Pending ──(M-of-N approvals)──► Approved ──(timelock elapsed)──► Executed
        │                                  │
        └──(rejected / expired)──► Cancelled / Expired
        └──(Guardian freeze)─────► Frozen (blocks execution until unfreeze quorum)
  ```

### Instructions
1. `create_multisig_guard(owners, guardians, threshold, min_timelock_secs)` — validates unique owners, `1 <= threshold <= owners.len()`, stores `version: u8` for future state migrations.
2. `propose_escalated_action(action_payload, eta_delay)` — callable by an `Agent` or `Owner`; creates a numbered PDA proposal (`[b"proposal", multisig.key(), &nonce.to_le_bytes()]`).
3. `approve_proposal` & `reject_proposal` — bitmask or deduplicated signer list preventing double-voting; transitions `Pending → Approved` and stamps `approved_at`.
4. `execute_proposal` — enforces `status == Approved`, `!is_frozen`, `now >= approved_at + min_timelock_secs`, `now <= expires_at`, marks `Executed` **before** CPI (checks-effects-interactions!), and dispatches the action.
5. `emergency_freeze` & `rotate_agent_key` & `initiate_recovery` — rapid compromise containment + timelocked owner recovery.

---

## Milestones

### Milestone 4.1 — Multisig Core & Versioned State
- Design bitmask approval tracking (`u32` / `u64` owner index bitmask) for minimal account size and ultra-low CU.
- Include explicit `schema_version` field + design doc for safe BPF upgrade authority transfer to the multisig PDA itself (Week 10).

### Milestone 4.2 — Timelocked Proposal State Machine
- Enforce strict state transition matrix using Rust enums + exhaustive `match` guards (zero invalid transitions possible).
- Write LiteSVM clock-warp tests proving execution fails 1 second before timelock expiry and succeeds 1 second after.

### Milestone 4.3 — Emergency Freeze & Compromised Agent Recovery
- Prove a `Guardian` can freeze a vault in 1 tx when an agent goes rogue, blocking pending proposals, and `Owners` can atomically revoke + rotate the agent delegate keypair.

### Milestone 4.4 — Mandatory `[AUDIT]` Red-Team Pass
- Write LiteSVM exploit tests targeting:
  - Double-approval by the same owner
  - Duplicate pubkeys passed at multisig initialization
  - Timelock bypass or replay of an already-`Executed` proposal
  - Privilege escalation (`Guardian` or `Agent` attempting to execute or unfreeze)

---

## Definition of Done
- [ ] All state transitions, timelock boundaries, and emergency recovery paths pass in LiteSVM.
- [ ] Red-team `[AUDIT]` finds 0 unresolved Critical/High issues.
- [ ] Upgrade authority & incident runbook documented inside `products/04-agent-multisig-guard/README.md`.
- [ ] `PROGRESS.md` updated.
