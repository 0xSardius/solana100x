# Sprint 1 — Rust Systems Mastery: Agent RPC & `x402` Engine

**Product**: `products/01-agent-rpc-engine/`  
**Mode**: `[COACH]` for Rust core & async architecture → `[SHIP]` for Docker/benchmarks  
**Why This Product**: You already shipped **SolEnrich** (TS/Python + `x402` pay-per-call enrichment for Solana AI agents). Rebuilding a high-throughput **Rust + Tokio + Axum** agent telemetry & enrichment microservice forces true systems-level Rust mastery — ownership, lifetimes, traits, `Result` design, concurrent RPC fan-out, and zero-copy mindset — directly preparing you to write clean, fast Solana programs in Sprints 2–4.

---

## Curriculum Grounding (`reference/curriculum/courses/rust-basics-for-solana-development/modules/`)
- **Fast Drills**:
  - [Week 2: Control Flow & Memory](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-2-control-flow-memory.md)
  - [Week 5: Enums & Pattern Matching](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-5-enums-pattern-matching.md)
  - [Week 7: Collections & Iterators](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-7-collections-iterators.md)
- **Deep Build**:
  - [Week 3: Ownership & Borrowing](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-3-ownership-borrowing.md)
  - [Week 4: Lifetimes & Structs](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-4-lifetimes-structs.md)
  - [Week 6: Error Handling & Result](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-6-error-handling-result.md)
  - [Week 8: Closures, Generics & Traits](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-8-closures-generics-traits.md)
  - [Week 9: Async Programming with Tokio](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-9-async-programming-tokio.md)
  - [Week 10: Web Development with Axum](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-10-web-development-axum.md)
  - [Week 11: JSON APIs & Networking](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-11-json-apis-networking.md)
  - [Week 12: Testing](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-12-testing-project-starter.md)
  - [Week 13: Blockchain Integration](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-13-blockchain-integration-optional.md)
  - [Week 14: Performance Optimization](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-14-performance-optimization.md)

---

## Architecture & Build Milestones

### Milestone 1.1 — Domain Core & Idiomatic Rust (`src/domain.rs`, `src/error.rs`)
- Model `AgentWalletSnapshot`, `TokenRiskProfile`, `PaymentReceipt`, and `EngineError` (via `thiserror`).
- **Rust Constraint**: Zero `.unwrap()` / `.expect()` in production paths; design borrowed views (`&str`, lifetimes) where parsing raw payloads so you stop defaulting to `.clone()`.

### Milestone 1.2 — Trait-Based Solana RPC & Enrichment Providers (`src/providers.rs`)
- Define an async `SolanaDataProvider` trait so live RPC/Jupiter endpoints and deterministic mock providers share one clean interface.
- Implement concurrent fan-out with `tokio::try_join!` to fetch SOL balance, Token-2022 accounts, and recent signature telemetry in parallel.

### Milestone 1.3 — Axum HTTP Server & `x402` Payment Gate (`src/api.rs`, `src/middleware/x402.rs`)
- Build typed Axum routes:
  - `GET /health`
  - `GET /v1/agents/:pubkey/telemetry` (balance, SPL/Token-2022 holdings, recent activity)
  - `GET /v1/tokens/:mint/risk` (mint authority, freeze authority, Token-2022 extensions summary)
- Build an Axum middleware layer implementing HTTP `402 Payment Required` challenge headers + payment signature verification (pluggable verifier trait so Sprint 3's Token-2022 credits & USDC rails drop right in!).

### Milestone 1.4 — Testing & Performance Profiling (`tests/`, `benches/`)
- Write unit tests for risk scoring & error paths plus Axum integration tests (`tower::ServiceExt::oneshot`) with mocked providers.
- Benchmark serialization and concurrent fan-out latency; eliminate unnecessary allocations (`cargo clippy -- -D warnings` clean).

---

## Definition of Done
- [ ] `cargo clippy --all-targets -- -D warnings` passes with zero warnings.
- [ ] `cargo test` passes unit + async Axum integration tests (including `402` challenge & valid receipt pass-through).
- [ ] Live Devnet/Mainnet-beta smoke query returns enriched JSON telemetry for a real Solana address.
- [ ] `PROGRESS.md` updated.
