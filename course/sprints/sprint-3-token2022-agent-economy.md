# Sprint 3 — Token-2022 Extensions: Programmable Agent Economy

**Product**: `products/03-agent-economy-tokens/`  
**Mode**: `[COACH]` for Token-2022 extensions & Transfer Hook program → **`[AUDIT]`** mandatory  
**Why This Product**: Token-2022 turns Solana's token layer into programmable business logic without brittle wrapper contracts. In this sprint, you build the **economic rails for autonomous AI agents**:
1. **Soulbound Agent Passport** (`NonTransferable` + `MetadataPointer` + on-chain `TokenMetadata`) — proves an agent's verified identity, operator, and capability tier on-chain.
2. **Metered Agent Credits** (`TransferHook` + `TransferFeeConfig` + `Pausable` + `PermanentDelegate` + optional `PermissionedBurn`) — a programmable compute/API credit token that enforces passport verification on every transfer, automatically splits protocol fees at the token layer, and enables instant pay-per-call metered debits for services like SolEnrich / `x402`!

---

## Curriculum Grounding (`reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/`)
- **Deep Build**:
  - [Week 1: Token Intro](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-1-token-intro.md) *(Skim)*
  - [Week 2: Token-2022 Setup](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-2-token2022-setup.md)
  - [Week 3: Token Accounts](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-3-token-accounts.md) *(Skim)*
  - [Week 4: Transfer Hooks Intro](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-4-transfer-hooks-intro.md)
  - [Week 5: Transfer Hooks Advanced](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-5-transfer-hooks-advanced.md)
  - [Week 6: Transfer Fees](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-6-transfer-fees.md)
  - [Week 7: Metadata](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-7-metadata.md)
  - [Week 8: Non-Transferable Tokens](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-8-non-transferable.md)
  - [Week 9: Pausable & Permanent Delegate](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-9-pausable-permanent.md)
  - [Week 12: CPI Integration](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-12-cpi-integration.md)
  - [Week 13: Extension Combos](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-13-extension-combos.md)
- **Reference**:
  - [Week 10: Scaled UI & Interest](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-10-scaled-interest.md)
  - [Week 11: Confidential Transfers](../../reference/curriculum/courses/spl-tokens-2022-and-extensions/modules/week-11-confidential.md) *(Conceptually map how private agent treasuries work with ZK proofs)*

---

## Build Milestones

### Milestone 3.1 — Soulbound Agent Passport Mint
- Create a Token-2022 mint combining `NonTransferable` + `MetadataPointer` + on-chain `TokenMetadata` (storing `agent_tier`, `operator_pubkey`, `max_risk_score` as additional metadata fields).
- Prove via test that a holder **cannot** transfer their passport to another wallet, while the issuer can update metadata dynamically.

### Milestone 3.2 — Transfer Hook Program (`agent_credit_hook`)
- Build an Anchor 1.2 program implementing the SPL Transfer Hook Interface:
  - `initialize_extra_account_meta_list` — registers the extra accounts required during every transfer (e.g., sender's Passport ATA + `RegistryConfig` PDA).
  - `transfer_hook` (fallback/execute) — asserts:
    1. Execution is genuinely inside an active Token-2022 transfer (`check_is_transferring`).
    2. Either the sender or recipient holds a valid **Agent Passport** (balance == 1 on the official Passport mint).
    3. Transfer does not violate global/per-tier circuit-breaker limits.

### Milestone 3.3 — Multi-Extension Metered Agent Credits
- Configure the **Agent Credits** mint with a safe, compatible combination (referencing Week 13):
  - `TransferHook` → points to `agent_credit_hook`
  - `TransferFeeConfig` → e.g. 50 bps (0.5%) automatic protocol fee, plus a `harvest_and_withdraw_fees` flow
  - `Pausable` → emergency halt on exploit detection
  - `PermanentDelegate` → enables an authorized metered-billing program (your `x402` settlement engine!) to debit/burn credits per API call without per-call user signatures
- Test **CPI Guard** interaction so users/agents understand how Token-2022 protects against malicious CPI drains.

### Milestone 3.4 — Mandatory `[AUDIT]` Red-Team Pass
- Verify defenses against:
  - Calling `transfer_hook` directly outside a real Token-2022 transfer
  - Passing a spoofed Passport mint or fake `ExtraAccountMetaList`
  - Accounting bugs from **Transfer Fees** (net received vs gross sent!)
  - Unauthorized `PermanentDelegate` abuse

---

## Definition of Done
- [ ] Soulbound Passport mint + dynamic on-chain metadata tests pass.
- [ ] `agent_credit_hook` blocks unverified wallets and allows Passport holders seamlessly via `transfer_checked`.
- [ ] Transfer fee collection/withdrawal, emergency pause, and Permanent Delegate metered debit tests all pass in LiteSVM.
- [ ] Red-team `[AUDIT]` pass complete & `PROGRESS.md` updated.
