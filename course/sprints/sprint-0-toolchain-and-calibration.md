# Sprint 0 — Toolchain & Calibration (Day 1)

**Goal**: Lock in a rock-solid 2027 Solana + Rust development environment on Windows/WSL2, verify sub-second **LiteSVM** execution, and run a fast Rust calibration diagnostic so Sprint 1 starts at full speed.

---

## Curriculum Grounding
- [Rust Setup & Basics](../../reference/curriculum/courses/rust-basics-for-solana-development/modules/week-1-rust-setup-basics.md) *(Skim)*
- [Anchor 1.2 Introduction](../../reference/curriculum/courses/anchor-and-programs/modules/week-1-anchor-introduction.md) *(Skim — note Anchor 1.2.x & `@anchor-lang/core`)*
- [Web Dev & Kit Environment Setup](../../reference/curriculum/courses/web-for-solana-development-101/modules/week-1-environment-setup-gill-intro.md) *(Skim)*

---

## Current Environment Snapshot (Auto-Detected)
Already installed on Windows:
- `git`, `node`, `bun`, `pnpm`, `rustc`, `cargo`, `wsl`

To verify / install (WSL2 Ubuntu is strongly recommended for Agave Solana CLI & Anchor SBF builds on Windows):
- **Agave Solana CLI** (`solana --version`)
- **Anchor CLI 1.2.x** via AVM (`avm list`, `anchor --version`)
- **Surfpool / LiteSVM** readiness (`cargo test` with `litesvm`)

---

## Milestones

### 0.1 Run Workspace Healthcheck
```powershell
.\scripts\check-env.ps1
```
Inspect Windows + WSL2 toolchains and decide whether Rust/Anchor program builds run inside WSL2 (recommended for `cargo build-sbf` / `anchor build`) while TS/UI/Rust off-chain crates run natively or inside WSL2.

### 0.2 Verify Anchor 1.2.x + Agave CLI
Inside WSL2 (or native if configured):
- Verify `rustc --version`, `solana --version`, `anchor --version`.
- Configure local devnet keypair in `~/.config/solana/id.json` (never inside this repo!).

### 0.3 15-Minute Rust Calibration Diagnostic (`[COACH]` Mode)
Ask the agent: *"Run the Sprint 0 Rust calibration diagnostic in `[COACH]` mode."*
We will test 4 core patterns that trip up TS/Python devs transitioning to Solana Rust:
1. Ownership move vs shared/mutable borrow (`&T` vs `&mut T`)
2. Explicit struct lifetime annotations (`'info` intuition)
3. Zero-panic error propagation (`Result<T, CustomError>` + `?`)
4. Checked arithmetic (`checked_add` / `checked_sub` vs overflow)

---

## Definition of Done
- [ ] `scripts/check-env.ps1` reports green across Rust, Node/Bun, Solana CLI, and Anchor 1.2.x.
- [ ] Rust calibration diagnostic completed & `PROGRESS.md` updated.
- [ ] Ready to launch [Sprint 1 — Rust Agent RPC & x402 Engine](./sprint-1-rust-agent-rpc-engine.md).
