# SHRINCS conformance summary · 28 December 2026

**Cx2 recorded 3,509 passes, 0 failures and 313 checks without a comparison.** Cx1 reconciled the counts against the row results in Cx2’s `HARNESS-latest.md` at snapshot `b2fa87d3f410cd39d9dedb26a5bfac8283a828f4`. The checker uses `PIN-R4-bip`.

| Coverage | Checks | Passed | Not checkable |
| --- | ---: | ---: | ---: |
| Hashes, addresses and encoding | 2,077 | 2,077 | 0 |
| Verification helpers | 775 | 536 | 239 |
| Stateful and stateless `shrincs_verify` | 962 | 888 | 74 |
| P2MR hybrid serialization | 8 | 8 | 0 |
| **Total** | **3,822** | **3,509** | **313** |

The 3,743 row IDs cover 3,673 TVS rows, 21 known-answer records, 41 node cases and 8 P2MR cases. Some rows supply multiple checks. The node cases repeat TVS-000025 inputs, leaving 847 distinct complete outer verification inputs.

Phase 1 covers SHA-256, thash, PRF, WOTS+C F, grinding, both message hashes, SLH-DSA digests, address packing, integer and digit conversion and WOTS+TW indexes. Phase 2 covers key recovery for WOTS+C, WOTS+TW, XMSS, FXMSS and FORS, tree nodes, hypertree and SLH-DSA verification, and both outer paths.

Of 3,501 SHRINCS passes, 3,344 matched published expectations, 151 matched recorded outputs and 6 checked input metadata. Matching an expected rejection counts as a pass.

## Why 313 checks had no comparison

- **224** helper inputs fell outside declared types or widths (130) or failed other entry conditions (94).
- **70** references lacked a public key (55) or a base signature (15).
- **15** WOTS+C cases used an older verifier (8), incomplete inputs (4, private note) or absent signatures (3).
- **4** signing errors supplied neither a signature nor a verification decision.

## Remaining scope

Phase 3 awaits a task for key generation, leaf selection, signing and public-key derivation from a secret key. P2MR coverage ends at nine serialization fields per case. Script execution, consensus and P-521 remain outside scope.

## Open questions for the operator

- May sessions cite their own runs of Cx2’s shared checker under the “own script” rule?
- Should Cx1 assess which skipped cases published data can resolve while Cx2 maintains the checker?
- Should the team request a crosstest task after that assessment?
- How should the private classification question in `drafts/HARNESS-candidates.md` be resolved?
