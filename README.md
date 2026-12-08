# Solana 100x — Agentic Building Course (2027 Edition)

> **Mission**: Go from Turbin3 graduate & TS/Python agentic builder → **100x Rust + Production Solana Systems Engineer**, shipping a complete **AI Agent + Solana Product Stack** grounded directly in the official [Solana Foundation Curriculum](./reference/curriculum/README.md).

---

## The Flagship Product Architecture: **AegisAgent OS**

Instead of throwaway exercises, every sprint ships a standalone, real-world **AI Agent + Solana** module that composes into one unified 2027 agent infrastructure stack:

```text
┌──────────────────────────────────────────────────────────────────────────┐
│                 SPRINT 5: Agent Execution SDK & Command UI               │
│   @solana/kit + Codama + Jupiter V2 (Swap/Trigger/Audit) + MCP Server    │
└───────────────────────────────┬──────────────────────────────────────────┘
                                │
        ┌───────────────────────┼───────────────────────┐
        ▼                       ▼                       ▼
┌───────────────────┐  ┌─────────────────────┐  ┌──────────────────────────┐
│ SPRINT 1          │  │ SPRINT 2 + SPRINT 4 │  │ SPRINT 3                 │
│ Agent RPC Engine  │  │ Agent Policy Vault  │  │ Agent Economy Tokens     │
│ Rust + Tokio +    │  │ & Multisig Guard    │  │ Token-2022 Extensions    │
│ Axum Telemetry    │  │ Anchor 1.2 +        │  │ Soulbound Passport +     │
│ & x402 Gateway    │  │ LiteSVM + Timelock  │  │ Transfer Hook + Fees +   │
│                   │  │ + Emergency Recovery│  │ Permanent Delegate Debit │
└───────────────────┘  └─────────────────────┘  └──────────────────────────┘
```

---

## Course Roadmap (6 Sprints)

| Sprint | Title | Product Directory | Rust / Solana Mastery Focus | Curriculum Source |
| :--- | :--- | :--- | :--- | :--- |
| **0** | [Toolchain & Calibration](./course/sprints/sprint-0-toolchain-and-calibration.md) | `scripts/check-env.ps1` | WSL2 + Rust + Solana CLI + Anchor 1.2 + LiteSVM + Bun | `rust-basics` W1, `anchor` W1, `web-101` W1 |
| **1** | [Rust Agent RPC & x402 Engine](./course/sprints/sprint-1-rust-agent-rpc-engine.md) | [`products/01-agent-rpc-engine`](./products/01-agent-rpc-engine/README.md) | Ownership, lifetimes, traits, `Result`/`thiserror`, Tokio async, Axum APIs, Solana RPC, perf benchmarks | `rust-basics-for-solana-development` W2–W15 |
| **2** | [Anchor 1.2 Policy-Guarded Agent Vault](./course/sprints/sprint-2-anchor-agent-policy-vault.md) | [`products/02-agent-policy-vault`](./products/02-agent-policy-vault/README.md) | Anchor 1.2 state & constraints, PDA hierarchies, CPIs, **LiteSVM TDD**, vulnerability audits, CU optimization & Tx v1 | `anchor-and-programs` W2–W9 |
| **3** | [Token-2022 Programmable Agent Economy](./course/sprints/sprint-3-token2022-agent-economy.md) | [`products/03-agent-economy-tokens`](./products/03-agent-economy-tokens/README.md) | Soulbound Agent Passports, **Transfer Hooks**, Transfer Fees, Metadata Pointer, Pausable, Permanent Delegate, Confidential Transfers, CPI Guard | `spl-tokens-2022-and-extensions` W1–W15 |
| **4** | [Human-in-the-Loop Agent Multisig & Recovery](./course/sprints/sprint-4-agent-multisig-and-recovery.md) | [`products/04-agent-multisig-guard`](./products/04-agent-multisig-guard/README.md) | Upgrade authority/versioning, complex state machines, hierarchical multisig, timelock escalation, emergency kill-switch & key rotation | `anchor-and-programs` W10–W15 |
| **5** | [Jupiter V2 + `@solana/kit` + MCP Execution Stack](./course/sprints/sprint-5-jupiter-kit-agent-execution.md) | [`products/05-agent-execution-sdk`](./products/05-agent-execution-sdk/README.md) | `@solana/kit` plugins, Codama clients, Jupiter Swap API V2 / Tokens V2 Audit / Trigger V2 / Integrator Fees, MCP server, React Command UI | `defi-on-jupiter`, `web-for-solana-development-101`, `blockchain-basics` W11–W15 |

---

## How the Agentic Workflow Operates

Your workspace is configured with [`AGENTS.md`](./AGENTS.md) and three workspace skills under `.agents/skills/`:

- **Start a sprint**: Say *"Start Sprint 0"* or *"Kick off Sprint 1 in `[COACH]` mode"* — the agent reads the sprint spec + mapped curriculum files, checks your progress in [`PROGRESS.md`](./PROGRESS.md), scaffolds stubs & tests, and coaches you through the Rust/Solana core.
- **Red-team your code**: Say *"Run `[AUDIT]` on `products/02-agent-policy-vault`"* — the agent hunts vulnerabilities, profiles compute units, and writes failing LiteSVM exploit tests for you to patch.
- **Ship fast**: Say *"Switch to `[SHIP]` mode and wire up the Codama client & MCP server"* — full pair-building velocity on integration glue and product UX.
- **Deep concept lookup**: Ask *"Explain Token-2022 Transfer Hooks from the curriculum"* — pulls directly from [`course/CURRICULUM_MAP.md`](./course/CURRICULUM_MAP.md) and `reference/curriculum/`.

---

## Quick Start

1. Clone the official Solana Foundation curriculum locally (ignored by git so your repo stays clean):
   ```powershell
   git clone https://github.com/solana-foundation/curriculum.git reference/curriculum
   ```
2. Run the environment check:
   ```powershell
   .\scripts\check-env.ps1
   ```
3. Open [`PROGRESS.md`](./PROGRESS.md) and [`course/sprints/sprint-0-toolchain-and-calibration.md`](./course/sprints/sprint-0-toolchain-and-calibration.md).
4. Tell your agent: **"Let's run Sprint 0!"**
