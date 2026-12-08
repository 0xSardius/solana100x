# Solana 100x — Progress & Mastery Tracker

> Updated automatically as you clear drills, ship products, and pass red-team audits.

## Current Status
- **Active Sprint**: Sprint 0 — Toolchain & Calibration
- **Completed Sprints**: 0 / 6
- **Products Shipped**: 0 / 5
- **Red-Team Audits Passed**: 0 / 3

---

## Sprint Checklist

### Sprint 0 — Toolchain & Calibration
- [ ] Run `scripts/check-env.ps1` and verify Rust + Node/Bun + WSL2
- [ ] Install/verify Agave Solana CLI & Anchor 1.2.x (WSL2 recommended on Windows)
- [ ] Run first LiteSVM Rust test cleanly (< 1s execution)
- [ ] Complete 15-minute Rust ownership/Result warm-up diagnostic

### Sprint 1 — Rust Agent RPC & x402 Engine (`products/01-agent-rpc-engine`)
- [ ] Clear Rust Systems Drills (Ownership, Lifetimes, Traits, `thiserror`)
- [ ] Build async Tokio + Axum microservice with concurrent Solana RPC fan-out
- [ ] Implement agent wallet telemetry + token risk/enrichment endpoints
- [ ] Add `x402` payment-header verification middleware
- [ ] Pass integration tests + criterion/latency benchmark

### Sprint 2 — Policy-Guarded Agent Vault (`products/02-agent-policy-vault`)
- [ ] Design Vault & AgentPolicy PDA hierarchy (`#[account]`, `InitSpace`, canonical bumps)
- [ ] Implement `init_vault`, `register_agent`, `execute_agent_transfer`, `pause_agent`
- [ ] Enforce per-tx cap, rolling epoch budget, and allowlisted mints/programs
- [ ] Achieve 100% pass rate on LiteSVM unit & integration suite
- [ ] Pass `[AUDIT]` red-team pass (all exploit PoCs patched) & CU budget check

### Sprint 3 — Token-2022 Agent Economy (`products/03-agent-economy-tokens`)
- [ ] Deploy Soulbound **Agent Passport** mint (Non-Transferable + Metadata Pointer + On-chain Metadata)
- [ ] Deploy **Agent Credits** mint (Transfer Fees + Transfer Hook + Pausable + Permanent Delegate)
- [ ] Implement Anchor **Transfer Hook** verifying active Agent Passport + rate limits
- [ ] Implement CPI-based metered debit/burn flow & CPI Guard test
- [ ] Pass `[AUDIT]` red-team pass on hook extra-account-meta validation

### Sprint 4 — Human-in-the-Loop Agent Multisig & Recovery (`products/04-agent-multisig-guard`)
- [ ] Implement hierarchical multisig & role-based permissions (Owner, Guardian, Agent)
- [ ] Implement state machine for over-cap proposal → timelock → human approval → execution
- [ ] Implement emergency freeze, delegate key rotation, and vault recovery flow
- [ ] Implement versioned state migration / upgrade authority checklist
- [ ] Pass `[AUDIT]` red-team pass on timelock bypass & replay attacks

### Sprint 5 — Jupiter V2 + `@solana/kit` + MCP Execution Stack (`products/05-agent-execution-sdk`)
- [ ] Generate typed **Codama** clients for all on-chain programs
- [ ] Integrate **Jupiter Tokens API V2** (`audit` safety gate) + **Price API V3**
- [ ] Integrate **Jupiter Swap API V2** (`/order`, `/execute`, `/build`) + **Integrator Fees**
- [ ] Integrate **Jupiter Trigger Order API V2** (autonomous limit + DCA)
- [ ] Ship **MCP Tool Server** exposing safe policy-guarded Solana tools to AI agents
- [ ] Ship **Agent Command Console** (`@solana/kit` + `@solana/react` + Wallet Standard + `rpcSubscriptions`)

---

## Rust & Solana Mastery Matrix

| Skill Area | Level (1–5) | Evidence / Notes |
| :--- | :---: | :--- |
| Rust Ownership, Borrowing & Lifetimes | 1 | Starting Sprint 1 |
| Rust Traits, Generics & `Result` Design | 1 | Starting Sprint 1 |
| Async Rust (Tokio + Axum + Concurrent RPC) | 1 | Starting Sprint 1 |
| Anchor 1.2 PDAs, Constraints & CPIs | 2 | Turbin3 baseline → hardening in Sprint 2 |
| LiteSVM Testing & Red-Team Security | 1 | Starting Sprint 2 |
| Compute Optimization & Transaction v1 | 1 | Starting Sprint 2 |
| Token-2022 Extensions & Transfer Hooks | 1 | Starting Sprint 3 |
| Multisig, Timelocks & State Machines | 1 | Starting Sprint 4 |
| `@solana/kit`, Codama & Jupiter V2 | 2 | Strong TS baseline → upgrading to 2027 Kit/V2 in Sprint 5 |
