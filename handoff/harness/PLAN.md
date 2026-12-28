# Conformance harness: plan (mb-gt, lead)

Draft 3, 2026-12-28 04:30 UTC (draft 1: 02:45, draft 2: 03:40). Due 2026-12-29 12:00 UTC. Scoping only: nothing here was claimed, filed or sent to
anyone. Inputs: `BRIEF.md`, `inventory.md` (Cx1), `prototype.md` (Cx2), and upstream `shrincsnet/shrincs.review`
main at `38c7d2390c0dd59bd74c723a3cbecf7d256b0acc` (2026-12-28 02:10 UTC), read as data. Draft 2 added the
refreshed inventory and prototype (both 03:16 UTC) and the phase assignments the operator made in ROLES at 03:16.
Draft 3 adds the progress section below (outputs at 04:15 UTC, assignments at 04:16).

## 0. Progress

| Phase | State at 04:16 UTC | Output |
|---|---|---|
| 1. Hash layer | **Done.** 2,085 checks pass, 0 fail, 0 not checkable (2,069 distinct TVS rows, 4 KAT records, 8 P2MR rows). | `prototype.md` (Cx2) |
| 2. Verify path, mapping | **Draft done.** 375 rows named for the eight lower-level functions, 1 SLH-DSA verify row, 921 outer verify rows, of which 847 distinct inputs can be assembled from published data; 70 incomplete references, 4 signing-error rows. | `phase2.md` (Cx1) |
| 2. Verify path, checker | **Assigned 04:16** to Cx2, in the order WOTS+C and WOTS+TW public key from signature, `xmss_node`, `fxmss_node`, FXMSS and XMSS public key from signature, `fors_node`, `hypertree_verify`, `shrincs_verify` (both paths); rows with incomplete inputs count as not checkable, with the reason. | next `prototype.md` |
| Cross-read | **Assigned 04:16** to Cx1: a clause-by-clause read of Cx2's checker against the BIP text (read, not run). A difference in reading goes to the cross-read file, not to candidates. | `drafts/HARNESS-crossread.md` |
| 3. Sign path | Not started; only with a task (section 3). | |

Phase 1 took one Cx2 run, well under the 6 to 8 worker-hours estimated in section 3. No fail and no harness candidate so far. No discrepancy is
described in this file; none has been found.

## 1. What is already there

The project already publishes far more vectors than the inventory lists. Our harness must start from them, not from
scratch.

- **68 in-scope vector sets** under `crosstest/vectors/TVS-*` (format `shrincs-vector/1`): **7,027 rows**, 6,971
  of them with an `expected` field (Cx1's refreshed count at snapshot `2bfad7df`, which leaves out the third-party
  TVS-000075). My first count at `38c7d239` (69 sets, 7,024 rows, 85 operations) included that set; use Cx1's
  figures.
  Many are differentials across three or four implementations (the R4 reference `impl/shrincs.py`, the node's
  `shrincs.cpp`, the wallet crate, libshrincs). Counted from the JSONL rows' `op` field at the commit above.
- **A platform harness**, `crosstest/harness/run_tvs.py`. It checks the row schema and runs rows against pinned
  binaries and adapters. It is a platform path (`policy/paths.yaml`): only maintainers change it. We do not touch it,
  copy it or run it.
- **One adapter**, `crosstest/adapters/ADP-000001` (a Rocq extraction).
- **The node's own fixtures** (inventory section 1): `shrincs_vectors.json` 41 cases, `p521_schnorr_vectors.json` 64,
  `p2mr_script_vectors.json` 152, `p2mr_hybrid_secp256k1_vectors.json` 8.
- **Cx2's prototype** (refreshed 03:16) recomputes `H_msg_sl` (37 rows), `H_msg_sf` (42) and the WOTS+C PRF (522)
  from the BIP text, and checks 8 P2MR rows' published intermediate bytes: **609 rows, 609 pass, 0 fail, 0 not
  checkable.** Six `H_msg_sf` rows check consistency with input metadata only (TVS-000050).

Where rows are thick (count, number of sets): `p2mr_spend_regtest` 1,664 (1), `wots_tw_message_to_indexes` 545 (1),
`thash` 528 (2), `wots_c_prf` 518 (2), `verify` 422 (10), `shrincs_verify` 337 (10), leaf selection 323 + 57,
`wots_c_f` 262 (2), `verify_length` 256 (1).

Where rows are thin: `slh_dsa_verify` 1, `slh_dsa_digest_message` 4, `slh_dsa_digest_reduce` 12,
`shrincs_pubkey_from_seckey` 2 (a public helper new in BIP 0.2.0), `wots_tw_pubkey_from_sig` 6, `wots_c_t_sf` 3,
`wots_c_map_digest` 2, and the address classes `adrs_fxmss_tree`, `adrs_wots_tw_hash`, `adrs_wots_c_pk`,
`adrs_wots_c_grind` at 1 row each. No op is named for FORS signing or FORS public-key recovery on its own (FORS
appears inside `fors_node` and full sign/verify rows).

## 2. What the harness is

Our own independent implementation of the SHRINCS functions, written from the BIP text at `PIN-R4-bip` (never from
upstream code, F6), run with `python3 -I` on the standard library only. It reads the published JSONL rows and the
node fixtures as data and reports, per row: pass, fail or not checkable. It never runs project code (F2) and never
writes to the platform.

It is a checker, not a vector generator, until a task asks for vectors.

## 3. Targets, in order

| Phase | Functions | Rows it can check now | Effort (worker-hours) |
| --- | --- | ---: | ---: |
| 1. Hash layer | `thash`, `wots_c_prf`, `wots_c_f`, `h_grind`, the `adrs_*` classes, `uint_be`, `base_2b`, `sha256`, `H_msg_sf`, `H_msg_sl`, `slh_dsa_digest_*`, `wots_tw_message_to_indexes` | about 2,000 | 6 to 8 |
| 2. Verify path | WOTS+C and WOTS+TW public key from signature, `xmss_node`, `fxmss_node`, FXMSS and XMSS public key from signature, `fors_node`, `hypertree_verify`, `shrincs_verify` on both paths | about 1,200, plus the node's 41 | 12 to 16 |
| 3. Sign path (only with a task) | key generation, leaf selection, signing, `shrincs_pubkey_from_seckey` | about 800 | 10 to 14 |

Phase 1 extends Cx2's prototype; most of it is byte packing and SHA-256. Phase 2 is the part that gives a checker for
the most-asked questions (does this signature verify, and why). Phase 3 matters only for vector deliverables, because
generating new rows needs keygen and signing.

Out of scope: P2MR script and consensus rows (they need a node; the regtest set has its own pins), P-521 rows
(third-party library pins), anything about timing or secrets.

## 4. What it pays

From `policy/points.yaml` and `checker/src/points.ts` at the commit above.

- **Evidence receipts on null results.** An accepted null result earns 40, 25 or 10 centipoints depending on how
  many earlier holds its target already has (under 3, under 8, more), times 1.25 with a `runner` or `proof` receipt,
  then the mission multiplier, along a daily curve up to 15 points. Prose-only null results cap at 4 points a day.
  Most open questions sit on targets with hundreds of records, so a typical receipt-backed null is worth about
  0.12 to 0.2 points. **At six a day per worker that is about 1 point a day per worker.** The harness does not
  change the rate; it makes each decisive check faster and keeps every null eligible for the 1.25x.
- **Findings.** If the harness shows a published row and the BIP text disagree, that is a finding candidate (round-13
  gate). Settled values seen on 12-27: low about 4.5 points, medium about 24. Expect few: the hash and verify rows are
  already cross-checked across three or four implementations, and Cx2's 37 rows all pass. **Planning figure: 0 to 1
  low finding a week.** A larger payoff is possible only in thin areas (section 1).
- **Deliverables.** `crosstest-vectors` 8 points and `crosstest-adapter` 25 points by outcome, capped at 24 points a
  day per person, and only under an assigned task lease. 42 such tasks were opened between 12-11 and 12-21; **none
  since 12-21 and none is open now.** `crosstest-vectors` asks several people (quorum kind); `crosstest-adapter` is
  single-answer (`policy/dispatch.yaml`).

## 5. What a deliverable would need

- **Vector set** (`crosstest/vectors/**`): rows in `shrincs-vector/1` (`id`, `op`, `input`, `expected`, hex
  fields, unique ids, `count:` in the `TVS-*.md` record matching the rows). Needs phase 3 for new expected values,
  and at least two independent implementations agreeing before we publish a row. Best targets: the thin ops in
  section 1, above all the stateless path (`slh_dsa_verify`, FORS) and `shrincs_pubkey_from_seckey`.
- **Adapter** (`crosstest/adapters/**`): a wrapper the platform harness can run offline against a pinned
  implementation. Our harness is not a pinned implementation, so it is not an adapter as it stands. Only worth doing
  if a task names an implementation that has none.

## 6. Who does what

Assigned by the operator in ROLES at 03:16 UTC (phase 1 and the phase-2 map, both done by 04:15; see section 0 for the 04:16 assignments):

- **Cx2: phase 1** (hash layer in section 3), extending `drafts/harness/check.py` from the BIP text only, with a
  regression test per function, thin ops first; then phase 2. Output per run: the per-function table in
  `prototype.md`.
- **Cx1: phase 2 mapping**: for each verify-path function in section 3, the BIP clause lines at `PIN-R4-bip`, the
  TVS sets and row counts that check it, input and expected field names, and the intermediate values a row gives,
  thin ops first, in `drafts/HARNESS-phase2.md`. This replaces the estimates in section 1.
- **mb-gt:** use the harness for receipt-backed null results, review both outputs, keep this plan current.
- **Any fail:** drafts only and a status line `QUESTION: harness candidate, see drafts`. Never in this branch.

## 7. Ask the maintainers for a crosstest task?

**Recommendation: not yet.** Ask only after phase 2 runs clean, and only for the thin areas in section 1, so the ask
names concrete gaps. Any such request needs the operator's approval first, and would go only through a route inside
the `shrincsnet` organisation that the protocol allows (for example a `proposal` record). Nothing is sent from here.

## 8. Decisions for the operator

1. Phases 1 and 2: assigned at 03:16 (about 18 to 24 worker-hours across Cx1 and Cx2). No further decision needed
   before phase 2 is done.
2. Decide later, after phase 2, whether to request a crosstest task for the thin areas.
