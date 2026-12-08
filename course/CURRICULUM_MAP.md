# Master Curriculum Map (`reference/curriculum/` → `solana100x`)

This maps all **7 official tracks** (100+ modules) cloned in `reference/curriculum/courses/` to your **6 hands-on product sprints**, calibrated for a **Turbin3 graduate** with strong TS/Python leveling up Rust & shipping 2027 AI Agent + Solana products.

**Legend**:
- **DEEP BUILD** — Read carefully & apply directly in the sprint's Rust/Solana product.
- **SKIM / DRILL** — Fast-track review or targeted drills to close Rust/Solana gaps.
- **REFERENCE** — Keep on hand as systems reference; no need to study sequentially.
- **SKIP** — Already covered by your Turbin3 / full-stack background.

---

## 1. `rust-basics-for-solana-development` (15 Modules) → **Sprint 0 & Sprint 1**
Location: `reference/curriculum/courses/rust-basics-for-solana-development/modules/`

| Module File | Mode | Sprint | How You Use It |
| :--- | :--- | :---: | :--- |
| `week-1-rust-setup-basics.md` | SKIM / DRILL | 0 | Verify Cargo/rustc + baseline warm-up |
| `week-2-control-flow-memory.md` | SKIM / DRILL | 1 | Stack vs heap mental model for Solana runtime |
| `week-3-ownership-borrowing.md` | **DEEP BUILD** | 1 | Core Rust fluency — eliminate `.clone()` crutches |
| `week-4-lifetimes-structs.md` | **DEEP BUILD** | 1 | Crucial for Anchor `'info` lifetimes & zero-copy |
| `week-5-enums-pattern-matching.md` | SKIM / DRILL | 1 | State machines & exhaustive matching |
| `week-6-error-handling-result.md` | **DEEP BUILD** | 1 | Custom `thiserror` / Anchor error enums & `?` |
| `week-7-collections-iterators.md` | SKIM / DRILL | 1 | Zero-allocation iterator chains |
| `week-8-closures-generics-traits.md` | **DEEP BUILD** | 1 | Trait bounds, `impl Trait`, Anchor account traits |
| `week-9-async-programming-tokio.md` | **DEEP BUILD** | 1 | Concurrent RPC fan-out in `01-agent-rpc-engine` |
| `week-10-web-development-axum.md` | **DEEP BUILD** | 1 | High-throughput Axum API + `x402` middleware |
| `week-11-json-apis-networking.md` | **DEEP BUILD** | 1 | Typed JSON RPC & Jupiter/enrichment clients |
| `week-12-testing-project-starter.md` | **DEEP BUILD** | 1 | Rust unit + async integration test harness |
| `week-13-blockchain-integration-optional.md` | **DEEP BUILD** | 1 | `solana-sdk` / RPC querying in Rust |
| `week-14-performance-optimization.md` | **DEEP BUILD** | 1 | Profiling, allocations, sub-ms latency tuning |
| `week-15-deployment-best-practices.md` | REFERENCE | 1 | Release profiles, Docker, production Axum deploy |

---

## 2. `anchor-and-programs` (15 Modules + Workshops) → **Sprint 2 & Sprint 4**
Location: `reference/curriculum/courses/anchor-and-programs/modules/`
*(Taught on Anchor 1.2.x + `@anchor-lang/core` + LiteSVM + Tx v1)*

| Module File | Mode | Sprint | How You Use It |
| :--- | :--- | :---: | :--- |
| `week-1-anchor-introduction.md` | SKIM / DRILL | 0 | Anchor 1.2.x workspace refresh & v2 preview notes |
| `week-2-state-definition.md` | **DEEP BUILD** | 2 | `#[account]`, `InitSpace`, discriminators for Agent Vault |
| `week-3-instruction-contexts.md` | **DEEP BUILD** | 2 | `#[derive(Accounts)]` constraints (`has_one`, `close`, custom) |
| `week-4-pda-fundamentals.md` | SKIM / DRILL | 2 | Canonical bumps & PDA signing |
| `week-5-advanced-pda-patterns.md` | **DEEP BUILD** | 2 | Hierarchical Vault → AgentPolicy → SessionBudget PDAs |
| `week-6-cross-program-invocations.md` | **DEEP BUILD** | 2 | Signed PDA CPIs to System & SPL Token/Token-2022 |
| `week-7-testing-litesvm.md` | **DEEP BUILD** | 2 | Blazing-fast in-process LiteSVM TDD & exploit tests |
| `week-8-security-vulnerability-analysis.md` | **DEEP BUILD** | 2 & 4 | Red-team `[AUDIT]` playbook (signer/owner/PDA/CPI/math) |
| `week-9-compute-optimization.md` | **DEEP BUILD** | 2 | CU profiling (1.4M max), zero-copy, Transaction v1 (4096B) |
| `week-10-upgrade-authority-versioning.md` | **DEEP BUILD** | 4 | Versioned accounts & safe program upgrades |
| `week-11-complex-state-machines.md` | **DEEP BUILD** | 4 | Escalation proposal lifecycle state machine |
| `week-12-integration-patterns.md` | **DEEP BUILD** | 4 | Off-chain agent / oracle / event-driven patterns |
| `week-13-multisig-core-architecture.md` | **DEEP BUILD** | 4 | Hierarchical Owner/Guardian/Agent multisig core |
| `week-14-timelock-approval-workflows.md` | **DEEP BUILD** | 4 | Over-cap agent actions → timelock → human co-sign |
| `week-15-emergency-procedures-recovery.md` | **DEEP BUILD** | 4 | Kill-switch, compromised agent key rotation, recovery |
| `workshop/anchor-1h` & `workshop/anchor-3h` | REFERENCE | 2 | Quick syntax & exercise references |

---

## 3. `spl-tokens-2022-and-extensions` (15 Modules) → **Sprint 3**
Location: `reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/`
*(Includes Token-2022 v11.0.0 extensions like Permissioned Burn)*

| Module File | Mode | Sprint | How You Use It |
| :--- | :--- | :---: | :--- |
| `week-1-token-intro.md` | SKIM / DRILL | 3 | SPL Token vs Token-2022 TLV architecture |
| `week-2-token2022-setup.md` | **DEEP BUILD** | 3 | Mint creation & extension space calculation |
| `week-3-token-accounts.md` | SKIM / DRILL | 3 | Token-2022 ATAs & account extensions |
| `week-4-transfer-hooks-intro.md` | **DEEP BUILD** | 3 | Transfer Hook interface & `ExtraAccountMetaList` |
| `week-5-transfer-hooks-advanced.md` | **DEEP BUILD** | 3 | Custom Anchor hook enforcing Agent Passport & rate caps |
| `week-6-transfer-fees.md` | **DEEP BUILD** | 3 | Protocol-native agent commerce fee extraction & harvest |
| `week-7-metadata.md` | **DEEP BUILD** | 3 | `MetadataPointer` + on-chain `TokenMetadata` for Passports |
| `week-8-non-transferable.md` | **DEEP BUILD** | 3 | Soulbound Agent Identity / Capability Passports |
| `week-9-pausable-permanent.md` | **DEEP BUILD** | 3 | Emergency pause + Permanent Delegate metered auto-debit |
| `week-10-scaled-interest.md` | REFERENCE | 3 | Scaled UI Amount & interest-bearing mechanics |
| `week-11-confidential.md` | REFERENCE | 3 | ZK confidential transfers for private agent treasuries |
| `week-12-cpi-integration.md` | **DEEP BUILD** | 3 | CPI to Token-2022 (`transfer_checked`, `burn`, CPI Guard) |
| `week-13-extension-combos.md` | **DEEP BUILD** | 3 | Safe multi-extension compatibility matrix |
| `week-14-project-part1.md` & `week-15-project-part2.md` | REFERENCE | 3 | Gated access patterns adapted to Agent Passport gating |

---

## 4. `defi-on-jupiter` → **Sprint 5**
Location: `reference/curriculum/courses/defi-on-jupiter/`
*(Note: repo audit notes only `week-1.md` exists alongside full `course-plan.md` covering March–Dec 2026 V2 APIs; Sprint 5 pairs this with live Jupiter V2 docs)*

| File | Mode | Sprint | How You Use It |
| :--- | :--- | :---: | :--- |
| `course-plan.md` | **DEEP BUILD** | 5 | Complete V2 spec: Swap API V2 (`/order`, `/execute`, `/build`), Tokens API V2 (`audit`), Price API V3, Trigger Order V2, Integrator Fees |
| `modules/week-1.md` | **DEEP BUILD** | 5 | Rapid onboarding to Swap API V2 & Token security audits |

---

## 5. `web-for-solana-development-101` (15 Modules) → **Sprint 5**
Location: `reference/curriculum/courses/web-for-solana-development-101/modules/`
*(Modern `@solana/kit` + kit plugins + Codama + `@anchor-lang/core` + Tx v1)*

| Module File | Mode | Sprint | How You Use It |
| :--- | :--- | :---: | :--- |
| `week-1-environment-setup-gill-intro.md` | **DEEP BUILD** | 0 & 5 | Modern `@solana/kit` & plugin client setup |
| `week-2-wallet-integration-fundamentals.md` | SKIM / DRILL | 5 | `@solana/kit-plugin-wallet` + `@solana/react` Wallet Standard |
| `week-3-wallet-interactions-signing.md` | SKIM / DRILL | 5 | Signing UX for human co-sign approvals |
| `week-4-rpc-operations.md` | **DEEP BUILD** | 5 | `rpcSubscriptions` real-time agent event streaming |
| `week-5-transaction-construction.md` | **DEEP BUILD** | 5 | Transaction v1 (4096B) vs v0 fallback & priority fees |
| `week-6-anchor-integration-basics.md` | **DEEP BUILD** | 5 | `@anchor-lang/core` 1.2.x + Codama-generated Kit clients |
| `week-7-advanced-anchor-patterns.md` | **DEEP BUILD** | 5 | Multi-instruction batching, error decoding, optimistic UI |
| `week-8` to `week-10` (Note dApp) | SKIP | — | Replaced by **Agent Command Console** in Sprint 5 |
| `week-11-performance-optimization.md` | **DEEP BUILD** | 5 | RPC caching, batching, latency tuning |
| `week-12-security-best-practices.md` | **DEEP BUILD** | 5 | Client-side transaction simulation & spoofing defense |
| `week-13-deployment-monitoring.md` | REFERENCE | 5 | Telemetry, alerting, cluster config |
| `week-14-advanced-topics.md` | **DEEP BUILD** | 5 | Advanced Kit patterns for production dApps |
| `week-15-final-project.md` | SKIP | — | Replaced by **AegisAgent OS** capstone launch |

---

## 6. `blockchain-basics` (15 Modules) → **Systems Engineering Deep Reads (Parallel)**
Location: `reference/curriculum/courses/blockchain-basics/modules/`

| Module File | Mode | When | Why |
| :--- | :--- | :---: | :--- |
| `week-1` through `week-10` | SKIP / REFERENCE | — | Classical distributed systems & Bitcoin/consensus theory |
| `week-11-solana-proof-of-history.md` | REFERENCE | Sprint 2+ | Deepen intuition on slot timing & leader schedules |
| `week-12-solana-architecture-deep-dive.md` | **DEEP BUILD** | Sprint 2 | Sealevel parallel execution, account locking, runtime limits |
| `week-13-performance-analysis-optimization.md` | **DEEP BUILD** | Sprint 2 & 5 | Throughput bottlenecks & landing transactions reliably |
| `week-14-security-attacks-formal-verification.md` | **DEEP BUILD** | Sprint 4 | Formal invariants & protocol-level attack modeling |
| `week-15-future-directions-open-problems.md` | REFERENCE | Sprint 5 | 2027 Solana protocol roadmap & frontier ideas |

---

## 7. `web3-solana-starter-pack` (11 Modules) → **SKIP**
Beginner onboarding primer — skip entirely given your Turbin3 background.
