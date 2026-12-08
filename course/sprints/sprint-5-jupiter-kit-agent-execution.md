# Sprint 5 — Autonomous Agent Execution: Jupiter V2 + `@solana/kit` + MCP & Command UI

**Product**: `products/05-agent-execution-sdk/`  
**Mode**: `[COACH]` on Codama / `@solana/kit` / Tx v1 patterns → **`[SHIP]`** for MCP Tool Server & Agent Command Console  
**Why This Product**: This is where **AegisAgent OS** comes alive end-to-end! You bring together your Sprint 1 Rust RPC/x402 engine, Sprint 2 Policy Vault, Sprint 3 Token-2022 Agent Economy, and Sprint 4 Multisig Guard — connecting them to live Solana liquidity via **Jupiter V2** and exposing safe, policy-enforced tools to any AI agent over **MCP**, alongside a real-time human **Agent Command Console** built on the modern 2027 `@solana/kit` stack.

---

## Curriculum Grounding
- **Jupiter DeFi (`reference/curriculum/courses/defi-on-jupiter/`)**:
  - [DeFi on Jupiter Course Plan](../../reference/curriculum/courses/defi-on-jupiter/course-plan.md) *(Swap API V2 `/order`, `/execute`, `/build`; Tokens API V2 `audit`; Price API V3; Trigger Order API V2; Integrator Fees)*
  - [Week 1: Quick Start & Swap API V2](../../reference/curriculum/courses/defi-on-jupiter/modules/week-1.md)
- **Modern Solana Web & Client Stack (`reference/curriculum/courses/web-for-solana-development-101/modules/`)**:
  - [Week 1: Environment Setup & Kit Intro](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-1-environment-setup-gill-intro.md)
  - [Week 2: Wallet Integration (`@solana/kit-plugin-wallet`)](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-2-wallet-integration-fundamentals.md)
  - [Week 4: RPC Operations & `rpcSubscriptions`](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-4-rpc-operations.md)
  - [Week 5: Transaction Construction (v1 vs v0)](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-5-transaction-construction.md)
  - [Week 6: Anchor 1.2 + Codama Client Integration](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-6-anchor-integration-basics.md)
  - [Week 7: Advanced Anchor Patterns](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-7-advanced-anchor-patterns.md)
  - [Week 11: Performance Optimization](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-11-performance-optimization.md)
  - [Week 12: Security Best Practices](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-12-security-best-practices.md)
  - [Week 14: Advanced Topics](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-14-advanced-topics.md)
- **Frontier Read**:
  - [Week 15: Future Directions & Open Problems](../../reference/curriculum/courses/blockchain-basics/modules/week-15-future-directions-open-problems.md)

---

## Product Architecture (`products/05-agent-execution-sdk/`)

```text
products/05-agent-execution-sdk/
├── packages/
│   ├── clients/       # Codama-generated @solana/kit clients for Sprints 2, 3, 4 programs
│   ├── jupiter-v2/    # Typed Jupiter Swap V2, Tokens V2 Audit Gate, Price V3, Trigger V2 + Integrator Fees
│   └── mcp-server/    # MCP server giving Claude/Gemini/OpenClaw agents safe policy-bounded Solana tools
└── apps/
    └── command-ui/    # Next.js + @solana/react + @solana/kit-plugin-wallet Human Co-Sign & Telemetry Console
```

---

## Build Milestones

### Milestone 5.1 — Codama + `@solana/kit` Typed Program SDK (`packages/clients`)
- Generate zero-boilerplate, strongly typed `@solana/kit` clients from the Anchor 1.2 IDLs produced in Sprints 2, 3, and 4 using **Codama**.
- Build a unified client using `createClient().use(...)` (`@solana/kit-plugin-rpc`, `@solana/kit-plugin-signer`) targeting **Transaction v1** by default (with v0 fallback when wallet requires).

### Milestone 5.2 — Safety-Gated Jupiter V2 Execution Module (`packages/jupiter-v2`)
- **Pre-Trade Safety Gate**: Query Jupiter **Tokens API V2** (`audit` fields: mint/freeze authority, organic score, suspicious flags) + **Price API V3** before quoting any swap.
- **Swap Execution**: Implement **Swap API V2** (`/order` → sign → `/execute`, plus `/build` for custom instruction composition) with **Integrator Fees** wired to your treasury referral account!
- **Autonomous Orders**: Implement **Trigger Order API V2** for agent-scheduled limit orders and recurring DCA strategies.

### Milestone 5.3 — AI Agent MCP Tool Server (`packages/mcp-server`)
Expose clean, policy-aware tools that any AI agent can call safely:
- `get_agent_vault_status` (remaining epoch budget, active policy, passport tier)
- `audit_token_safety` (combines Sprint 1 Rust RPC Engine + Jupiter Tokens V2 `audit`)
- `execute_policy_transfer` (executes autonomously if under cap; automatically drafts an `EscalationProposal` in Sprint 4's Multisig Guard if over cap!)
- `quote_and_swap_jupiter` (safety-gated Swap V2 execution with dry-run simulation first)
- `create_trigger_dca` (Jupiter Trigger Order V2)

### Milestone 5.4 — Human-in-the-Loop Agent Command Console (`apps/command-ui`)
- Build with `@solana/react` + `@solana/kit-plugin-wallet` (Wallet Standard: Phantom, Solflare, Backpack).
- Live `rpcSubscriptions` feed showing:
  - Agent spend telemetry & remaining rolling budget bars
  - Pending over-cap `EscalationProposals` with one-click **Approve / Reject** signing
  - Big red **Emergency Freeze** guardian button & Agent Key Rotation modal

---

## Definition of Done
- [ ] Codama clients compile cleanly and execute Devnet round-trips against deployed Sprints 2–4 programs.
- [ ] Jupiter V2 safety-gate blocks flagged tokens and executes clean Devnet/Mainnet-micro swap quotes with integrator fees configured.
- [ ] MCP Server runs locally and completes an end-to-end agent tool workflow (under-cap auto-exec + over-cap escalation proposal).
- [ ] Command Console streams live state via `rpcSubscriptions` and signs human approvals via Wallet Standard.
- [ ] Ship public demo / GitHub release for `@0xSardius` 2027 portfolio & update `PROGRESS.md`!
