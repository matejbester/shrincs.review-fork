# Phase 2 · SHRINCS verification vectors

**Start with TVS 72 for WOTS+TW and TVS 69 for the stateless path.** The first has two explicit recovered keys. The second gives 55 layer roots across 11 complete signatures. For the stateful path, TVS 50 supplies WOTS+C recovery results and TVS 71 supplies 36 parsed headers with digests. A final Boolean alone cannot identify the output of an internal call.

This map covers **375 rows named for the eight lower-level functions**, one additional SLH-DSA verification row and **921 outer verification or combined signing and verification rows**. Of the 921, **847 distinct inputs** can be assembled from published data. These comprise 792 inline tuples including six empty signatures, 41 node cases and 14 cases resolved through known-answer files. Another 70 references remain incomplete and four rows record signing errors. The 256 length-only rows are separate. No verifier ran.

## Snapshot and reading conventions

- The specification is `baseline/R4/PIN-R4-bip.md`, commit `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de`, file `bip-XXXX.md`, blob `1269d9fabe800d835f1cec0a09066c6c3a4cb763`. All clause numbers below refer to that file.
- The review data comes from cached `upstream/main` at `2bfad7df723fd8604b9008d2ba13cabb27751e00`, vector tree `d17b96f159c5e6651e35d202234d0911fad90f21`. Two refresh attempts timed out. The scan read 7,027 rows in 96 `vectors*.jsonl` files across 68 TVS sets. Count the auxiliary files separately. TVS 21 and 22 each have six rows in `published-results.jsonl`, and TVS 26 has 26 in `entry-assertions.jsonl`. External TVS 75 is outside scope.
- TVS 3 means `crosstest/vectors/TVS-000003/vectors.jsonl`. A suffix such as `-bridge` selects `vectors-bridge.jsonl`. Lines start at 1. TVS 1–44 here are R1 records mapped by function to R4 clauses. Their observations describe the earlier baseline. TVS 49 and later here are R4 records. TVS 49, 55 and 62 use `function` in place of `op`.
- **I** denotes `input`, **E** denotes `expected`, and **O** denotes `observed.r1_reference` except for TVS 41, where it denotes `observed.r1_spec_model`. A prose E may state a length, precondition or outcome. O is a published observation. Keep the two separate, including where O contains an exact byte string. References to assertion lines in R1 prose are implementation coordinates.
- The three node operations construct a node from fixture seeds. They test related tree calculations separately. Verification reconstructs a path from supplied siblings. Node-generation counts therefore do not measure verifier calls.

## Clause index

Each entry gives the entire section, then the lines for the individual checks. This table counts rows by the exact operation name. The later tables identify additional rows under other labels.

| Function | BIP lines and comparison points | TVS × rows | Total |
| --- | --- | --- | ---: |
| `slh_dsa_verify` | 2879–2925. Context and size 2908–2911, split 2913–2915, digest and FORS 2917–2921, hypertree 2922 | 20 × 1 | 1 |
| `wots_tw_pubkey_from_sig` | 1558–1599. Indexes 1587, chain endpoints 1588–1593, compression 1595 | 3 × 2, 28 × 2, 72 × 2 | 6 |
| `xmss_pubkey_from_sig` | 2017–2065. Index 2046, split and leaf 2048–2051, sibling ordering and root 2053–2061 | 10 × 16, 34 × 23 | 39 |
| `xmss_node` | 1923–1970. Bounds 1952–1953, leaf 1955–1956, children and parent 1958–1966 | 6 × 14, 31 × 26 | 40 |
| `hypertree_verify` | 2127–2169. Bounds 2156–2157, layer and index updates 2159–2163, final comparison 2165 | 12 × 22, 20 × 3, 33 × 21 | 46 |
| `wots_c_pubkey_from_sig` | 1802–1845. Counter and digest mapping 1827–1832, chain endpoints 1834–1839, compression 1841 | 50 × 14, 54 × 5, 60 × 20, 62 × 11 | 50 |
| `fxmss_pubkey_from_sig` | 2453–2511. Length and split 2484–2489, optional WOTS+C result 2491–2495, sibling ordering and root 2497–2507 | 15 × 26, 20 × 3, 38 × 21 | 50 |
| `fors_node` | 2591–2652. Bounds 2628–2629, leaf 2631–2636, children and parent 2638–2648 | 16 × 25, 41 × 32 | 57 |
| `fxmss_node` | 2326–2385. Shape, depth and index 2354–2362, leaf 2364–2368, children and parent 2370–2381 | 13 × 39, 17 × 3, 40 × 41, 44 × 4 | 87 |
| `shrincs_verify` | 3244–3342. Input rules 3261–3272, context and public key 3280–3288, empty signature and indicator 3290–3298, stateful framing 3300–3320, binding and digest 3322–3328, root 3329–3333, final indicator case 3335–3338 | 20 × 34, 26 × 12, 49 × 45, 55 × 32, 59 × 33, 69 × 11, 76 × 92, 79 × 7, 80 × 51, 83 × 20 | 337 |

## Standalone rows

### WOTS+TW, tree nodes and root recovery

Input names below are literal children of I. All R1 rows in this table have prose E except TVS 31 and 44. The counts of bytes or Booleans under O include only the primary observation. Auxiliary observations such as `without_entry_assertions` are excluded.

| Function | I fields | Available comparisons |
| --- | --- | --- |
| SLH-DSA verification | `message signature ctx pk_seed sl_root` | TVS 20 line 38 gives a precondition result in E and O.result, O.at. No standalone successful Boolean here. |
| WOTS+TW recovery | `signature message pk_seed layer tree_address keypair_index` | TVS 72 lines 546–547 have 16-byte hex E values, with I.mutation on 547. TVS 3 lines 14–15 and 28 lines 25–26 have O.hex, O.len and O.result. TVS 28 line 25 also embeds a key in E prose. No chain endpoint array in these six rows. TVS 72 lines 1–545 separately give the 35 indexes per I.message in E for L1397–1477. |
| XMSS recovery | `keypair_index signature message pk_seed layer tree_address` | TVS 10 has 10 O.hex roots and 6 assertion outcomes. TVS 34 has 12 O.output_hex roots with O.output_len and 11 assertion outcomes. No array of successive parent hashes. For five successive XMSS roots per signature see TVS 69. |
| XMSS node | `sk_seed node_index node_height pk_seed layer tree_address` | TVS 6 has 4 O.hex nodes, 9 assertion outcomes and 1 recursion outcome. TVS 31 has 20 E.status rejects and 6 E.status successes with E.output_hex on lines 21–26. O.output_hex is a separate field on lines 17–26. |
| Hypertree | `message signature pk_seed tree_index leaf_index sl_root` | TVS 12, 20 lines 39–41 and 33 give respectively 12, 1 and 12 Booleans under O.result, plus 10, 2 and 9 assertion outcomes. I.sl_root is the comparison target. The regular O.result field gives no layer roots. |
| FXMSS recovery | `leaf_index leaf_height signature signature_len message_digest pk_seed` | TVS 15, 20 lines 35–37 and 38 have respectively 11, 1 and 6 O.hex roots, 1, 0 and 5 O.result strings equal to `None`, and 14, 2 and 10 assertion outcomes. I.signature_len is metadata. No per-level node array. |
| FORS node | `sk_seed node_index node_height pk_seed layer tree_address keypair_index` | TVS 16 and 41 have respectively 10 and 13 O.hex nodes, 14 and 18 assertion outcomes and one recursion outcome each. No per-child values in E. FORS public-key recovery is a different operation at L2699–2757. |
| FXMSS node | `sk_seed node_index node_height pk_seed tree_shape tree_depth` | TVS 13, 17 lines 19–21 and 40 have respectively 18, 1 and 13 O.hex nodes plus 21, 2 and 28 assertion outcomes. TVS 44 lines 32–33 give E.status, E.exception and E.line. Lines 34–35 give E.status, E.node and E.node_len. |

**Finding the WOTS+TW indexes.** Match I.message to the 545 distinct messages on TVS 72 lines 1–545. Five of the six recovery inputs have a match. Read the 35 integers in E on the matching line as a separate checkpoint for L1587. Keep the recovered key on the recovery row.

| Recovery rows | TVS 72 index row | Recovered key |
| --- | --- | --- |
| TVS 72 lines 546–547 | 1 for both | E on each line. The two rows share all function inputs except the signature. |
| TVS 3 lines 14–15 | 1 and 481 respectively | O.hex on each line. The two rows share all function inputs except the message. |
| TVS 28 lines 25–26 | No match for 25, line 1 for 26 | O.hex on each line |

All six rows have a 560-byte signature, a 16-byte message, a 16-byte public seed and JSON integers for all three coordinates. Each of the six keys is a distinct 16-byte value. A shared index row identifies only the message-derived indexes.

### WOTS+C recovery

At L1820–1826 the inputs are a 514-byte signature, 32-byte digest, 16-byte seed, 8-bit height and 64-bit index. Read I.node_index as a JSON integer for TVS 50 and 62, a hex string with a `0x` prefix for TVS 54 and a decimal string for TVS 60. Preserve the full integer precision.

**46 of the 50 named rows supply complete signature bytes.** I decoded all 53 signature fields. There are 49 full signatures because TVS 62 lines 8–10 each contain two. The other four fields on TVS 62 lines 11–14 contain 34 bytes each. Their published index arrays sum to 239, 241, 239 and 241 in line order, matching E.digit_sum. The flags describe rejection. Under L488 and L1821 these four inputs cannot establish a recovery result. The field inventory below includes them.

All four named sets supply I.pk_seed, I.node_height and I.node_index. I.message_digest is called I.digest in TVS 54. The 16-byte recovered value, an absent result and equality to a comparison key are distinct checks. A row can supply more than one signature.

| TVS and lines | Rows | Other inputs | E fields and intermediates |
| --- | ---: | --- | --- |
| 50 · 4–8, 10–18 | 14 | `signature counter`, also seed and shape metadata on 3 | `h_grind_8byte digit_sum_8byte recover_8byte_ok recovered_pk_8byte true_wots_pk matches_true_pk_8byte`. Six recovered keys and eight nulls. The separate `legacy_4byte_*` values describe the legacy variant. |
| 54 · 80–84 | 5 | `signature expected_pk` | `accepted recovered_pk` with two keys and three nulls. Optional `pk_matches_expected` and `accepted_on_legacy_pad4`. |
| 60 · even lines 18–56 | 20 | `signature` | `result` is `reject` throughout. No recovered bytes. |
| 62 · 4 | 1 | `signature counter mine_nonce` | `counter counter_be_hex indexes minimal_counter_for_digest ok wots_pk` |
| 62 · 8–10 | 3 | `genuine_c2_sig mutated_counter_sig minimal_counter_c1 nonminimal_counter_c2` | `expected_pk genuine_c2_matches_pk mutated_c2_matches_pk mutated_c2_recovered_pk ok verifier_enforces_minimality`. Two input signatures per row. |
| 62 · 11–14 | 4 | `signature counter mine_nonce` | `digit_sum indexes ok rejected` |
| 62 · 15–17 | 3 | `signature mutated_chain_index` | `expected_pk matches_pk ok recovered_pk`. Three recovered keys. |

**Choosing the comparison for each signature.** The 53 input fields divide into 14 with explicit recovered bytes, 11 with explicit JSON nulls, four with a comparison key and 24 with a rejection label or flags. This partition describes what E stores. It does not count executions. L1826 permits a key or no result. Equality with a supplied key is a separate question.

| TVS | Explicit recovered bytes | Explicit null | Comparison key only | Rejection label or flags only |
| --- | --- | --- | --- | --- |
| 50 | 5, 10–12, 17–18 | 4, 6–8, 13–16 | — | — |
| 54 | 83–84 | 80–82 | — | — |
| 60 | — | — | — | Even lines 18–56 |
| 62 | 8–10 for `mutated_counter_sig`, 15–17 | — | 4 for `signature`, 8–10 for `genuine_c2_sig` | 11–14 |

On TVS 50 lines 5, 11 and 12 the recovered bytes equal E.true_wots_pk. On lines 10, 17 and 18 E.recover_8byte_ok is true and E.matches_true_pk_8byte is false. TVS 54 lines 83–84 likewise have E.accepted true and E.pk_matches_expected false. On TVS 62 lines 8–10 both signature prefixes encode I.nonminimal_counter_c2. Compare the genuine result with E.expected_pk and read E.mutated_c2_recovered_pk for the other signature. The two flags describe separate comparisons. Lines 15–17 supply recovered bytes even with E.ok false.

**Related rows.** The following pairs share the public seed, digest, node height and node index. In TVS 50 and 54 the comparison key also agrees with the round-trip key. Use the recovery row's own signature in every case.

| TVS | Recovery lines → related lines | Shared comparison |
| --- | --- | --- |
| 50 | 4 → 3 and 10, 11, 17, 18 → 9 | E.true_wots_pk → E.wots_pk |
| 54 | 80–84 → 74, 75, 73, 74, 76 in order | I.expected_pk → E.pk |
| 60 | Each even line 18–56 → the preceding odd line | Only the signing row supplies E.public_key. The recovery row supplies E.result. |

**Additional WOTS+C comparisons.** These rows are outside the 50 named rows. The digest, seed and node coordinate names follow the table above. For signatures inside E, the stored public key gives a round-trip comparison. Only a separate recovered-key field documents that intermediate explicitly.

| TVS and operation | Rows | Where to read the signature and comparison |
| --- | ---: | --- |
| 50 and 54 · `wots_c_roundtrip` | 16 + 7 | 50 gives E.signature_8byte, E.counter_8byte, E.h_grind_8byte, E.digit_sum_8byte, E.recover_8byte_ok, E.recovered_pk_8byte and E.wots_pk. 54 gives E.signature_pad8, E.counter_pad8, E.signature_pad8_sha256 and E.pk. |
| 60 · `wots_c_keygen_sign` | 40 | E.signature and E.public_key |
| 62 · `wots_c_sign_verify`, `wots_c_keygen_sign_verify` | 6 + 12 | Lines 1–3 have E.signature, E.indexes, E.counter, E.wots_pk and E.recovered_pk_matches. Lines 5–7 give E.counter_4b, E.counter_8b, E.sig4_accepted_under_8b and E.wots_pk without signature bytes. Lines 18–29 have E.signature_8b, E.wots_pk, E.adrs_grind_prefix10_hex and E.adrs_prf_hex. |
| 71 · `sign`, plus `-adrs` keygen and sign | 72 + 10 + 20 | E.hgrind8.signature, E.hgrind8.counter and E.pubkey. Only the main 72 add E.hgrind8.recovered_pubkey. Legacy data is under E.hgrind4. |
| 71 `-tamper` · `verify` | 48 | I.signature, I.expected_pubkey, I.pad_bytes. E.recovered_pubkey, E.verify_status, E.matches_expected_pubkey. Of 42 rows with pad 8, 15 carry a key and 27 a null. Six more use pad 4. These are WOTS+C rows. |
| 74 · `wots_c_cross_shape`, plus `-adrs` shape pair, index and height | 72 + 12 + 11 + 8 | E.sig_8b, E.counter_8b and E.pk, with E.sig_4b and comparison flags for the other padding. Shape pairs also give I.partner_id and E.partner_pk. |
| 74 `-tamper` · `wots_c_tamper`, `wots_c_hgrind_cross_pad` | 44 + 4 | I.signature, I.expected_pk and I.field. E.digest_sum, E.recovered_pk, E.reject_reason and E.valid. The first 44 contain 18 keys and 26 nulls. The last four give I.src_pad_bytes and I.verifier_pad_bytes, two per verifier padding, all with null recovered keys. |

The two `-tamper` files contain 96 signatures of 514 bytes each. For a lookup by line, TVS 71 has E.verify_status equal to `pk_mismatch` on lines 1–10, 16, 31 and 33–38. Those 18 rows give recovered bytes. The other 30 have `verify_failed` and null. Lines 3, 4, 10, 44, 46 and 48 use I.pad_bytes equal to 4. In TVS 74 the 18 recovered keys are on lines 1–10, 19 and 36–42. The other 30 results are null. On lines 45–48 the verifier padding is 8, 4, 8 and 4 respectively.

## Historical checks for individual functions

**For a standalone FORS recovery result, use `shrincs.kat` block 32.** The TVS files supply that value only inside larger cases. For an XMSS example with a separate WOTS+TW result, use blocks 28 and 33 together.

The files below are under `test/spec/vectors/` at the `PIN-R4-libshrincs-full` commit `8d3798fe60f03e12ad71669e55e1e993d7737029`. The inventory lists the blob IDs. These historical outputs have their own provenance and add no TVS rows. Count blocks from 1 by `function`. The line ranges run from `function` to `output`. Compare bytes after hex decoding and parse numeric coordinates as integers.

| `shrincs.kat` block and lines | Inputs and BIP comparison | Published checkpoint |
| --- | --- | --- |
| 32 · L282–289 | `fors_pubkey_from_sig` L2721–2753. Read `signature` (2,240 bytes), `message_digest` (17 bytes), `pk_seed layer tree_address keypair_index`. | One 16-byte compressed key. The ten individual roots are absent. |
| 28 · L240–247 | `wots_tw_pubkey_from_sig` L1587–1595. Read `signature message pk_seed layer tree_address keypair_index`. Block 22 L180–182 gives 35 indexes for this message, which has no match among TVS 72's 545 index rows. | The signature equals block 27's output. The recovered 16-byte key equals block 26's output. |
| 33 · L292–299 | `xmss_pubkey_from_sig` L2046–2061. Same fields as 28. The first 560 of 704 signature bytes and all other arguments match block 28. | Block 28 supplies the leaf for L2051. Block 33 supplies the 16-byte final root. No parent sequence is stored. |
| 30–31 · L260–268, L271–279 | `fors_node` L2628–2648. Read `sk_seed node_index node_height pk_seed layer tree_address keypair_index`. Both have index 100, at heights 0 and 2 respectively. | Two 16-byte node values. The shared index alone does not link the nodes to block 32's path. |

These five blocks all use layer 3, tree address 4328719365 and keypair index 511. None duplicates a TVS row on operation and all input fields.

**WOTS+C recovery.** Read `signature message_digest pk_seed node_height node_index` at L1820–1841. Compare the first two signature bytes as a big-endian integer with the corresponding map block's `counter`. The first counter column uses the file at the full commit above, also present at `PIN-R4-libshrincs`. The second version is `PIN-R4-libshrincs-hgrind` at `db679c5747bb63d21c9f4e6859b92b4729a0b672`.

| Recovery block in each `wots_c.kat` | Full commit counter | Hgrind commit counter | Related blocks in the same file |
| --- | ---: | ---: | --- |
| 20 · L165–171 | 280 | 31 | 16 gives 32 indexes, 19 the signature and 18 the recovered key. |
| 21 · L173–179 | 0 | 0 | 17 and 21 give `none`. Bytes after the counter match 20. |
| 36 · L303–309 | 30 | 112 | 32 gives 32 indexes, 35 the signature and 34 the recovered key. |
| 37 · L311–317 | 0 | 0 | 33 and 37 give `none`. Bytes after the counter match 36. |

The two blobs give eight distinct five-field inputs. None equals any of the 53 TVS inputs for this operation. Keep each version's map and recovery outputs together.

## Outer verification on both paths

The 921 rows comprise 337 `shrincs_verify`, 374 outer `verify` (422 less the 48 WOTS+C rows in TVS 71), 6 `shrincs_verify_stateful`, 64 `shrincs_stateful_verify`, 122 `shrincs_sign_verify` and 18 `sign+verify`. The table below includes only the 792 with inline signatures. **SF** means a first byte below 255 and **SL** means 255, following L3250–3252. An empty field has its own column. These labels describe the supplied bytes even for malformed inputs. They do not establish which calls ran.

**Input layouts** use I.pubkey as the BIP's `shrincs_pubkey`. Long uses I.message, I.signature and I.ctx. Short uses I.msg, I.sig and I.ctx. Context uses the long names with I.context. Stored uses I.message and I.ctx with E.signature. For combined rows only the public verification tuple is needed. The last column gives the source of the decision and the count of true values. For R1 prose rows the count comes from O.result.

| TVS and file suffix | Operation | Layout | Rows | SF | SL | Empty | Decision · true |
| --- | --- | --- | ---: | ---: | ---: | ---: | --- |
| 1 | `verify` | Long | 30 | 27 | 2 | 1 | E · 11 |
| 7 | `verify` | Long | 61 | 60 | 1 | 0 | E · 30 |
| 8 | `verify` | Long | 4 | 3 | 1 | 0 | E · 4 |
| 20 | `shrincs_verify` | Long | 34 | 27 | 6 | 1 | O.result · 9 |
| 22 | `verify` | Long | 19 | 18 | 1 | 0 | E · 19 |
| 26 | `shrincs_verify` | Long | 12 | 6 | 6 | 0 | O.result · 11 |
| 49 | `shrincs_verify` | Long | 45 | 44 | 0 | 1 | E.valid · 30 |
| 50 | `shrincs_verify_stateful` | Long | 6 | 6 | 0 | 0 | E.valid · 3 |
| 55 | `shrincs_sign_verify` | Stored | 19 | 12 | 7 | 0 | E.valid · 19 |
| 55 | `shrincs_verify` | Long | 32 | 29 | 2 | 1 | E.valid · 10 |
| 59 | `shrincs_sign_verify` | Short | 22 | 18 | 4 | 0 | E.valid · 22 |
| 59 | `shrincs_verify` | Short | 33 | 31 | 2 | 0 | E.valid · 14 |
| 67 | `verify` | Context | 39 | 35 | 3 | 1 | E.verify · 18 |
| 69 | `shrincs_verify` | Long | 11 | 0 | 11 | 0 | E.valid · 5 |
| 71 `-bridge` | `verify` | Long | 60 | 58 | 2 | 0 | E.valid · 36 |
| 73 | `verify` | Long | 12 | 0 | 12 | 0 | E.valid · 12 |
| 73 `-boundary-2` | `verify` | Long | 10 | 0 | 10 | 0 | E.valid · 10 |
| 73 `-mut-a` | `verify` | Long | 16 | 1 | 15 | 0 | E.valid · 0 |
| 73 `-mut-b` | `verify` | Long | 16 | 0 | 16 | 0 | E.valid · 0 |
| 74 `-bridge` | `shrincs_stateful_verify` | Long | 64 | 63 | 1 | 0 | E.valid · 36 |
| 76 | `shrincs_sign_verify` | Short | 13 | 0 | 13 | 0 | E.valid · 13 |
| 76 `-neg-boundary-1` | `shrincs_verify` | Short | 20 | 0 | 20 | 0 | E.valid · 0 |
| 76 `-neg-boundary-2` | `shrincs_verify` | Short | 20 | 0 | 20 | 0 | E.valid · 0 |
| 76 `-neg-boundary-3` | `shrincs_verify` | Short | 20 | 0 | 20 | 0 | E.valid · 0 |
| 76 `-neg-fixed-1` | `shrincs_verify` | Short | 15 | 0 | 15 | 0 | E.valid · 0 |
| 76 `-neg-fixed-2` | `shrincs_verify` | Short | 15 | 0 | 15 | 0 | E.valid · 0 |
| 76 `-neg-swap` | `shrincs_verify` | Short | 2 | 0 | 2 | 0 | E.valid · 0 |
| 76 `-pos-2` | `shrincs_sign_verify` | Short | 13 | 0 | 13 | 0 | E.valid · 13 |
| 79 | `shrincs_sign_verify` | Stored | 33 | 28 | 5 | 0 | E.valid · 33 |
| 79 | `shrincs_verify` | Long | 7 | 6 | 1 | 0 | E.valid · 0 |
| 80 | `shrincs_verify` | Long | 11 | 1 | 10 | 0 | E.valid · 4 |
| 80 `-stateful` | `shrincs_verify` | Long | 40 | 35 | 4 | 1 | E.valid · 25 |
| 83 | `shrincs_sign_verify` | Short | 18 | 0 | 18 | 0 | E.valid · 18 |
| 83 | `shrincs_verify` | Short | 1 | 0 | 1 | 0 | E.valid · 0 |
| 83 `-2` | `shrincs_verify` | Short | 19 | 0 | 19 | 0 | E.valid · 0 |
| **Inline total** | | | **792** | **508** | **278** | **6** | **405** |

### Outer input types

All 792 inline tuples can be represented at L3277–3279. The longest message is 228 bytes. Signature, context and public key are variable-length byte strings at this boundary. Keep the following cases in the outer verification count, even when a narrower helper could never take the same input.

| First applicable condition in L3280–3298 | SF | SL | Empty | Total |
| --- | ---: | ---: | ---: | ---: |
| Context exceeds 255 bytes | 10 | 2 | 0 | 12 |
| Public key length differs from 48 bytes after the context check | 15 | 0 | 0 | 15 |
| Signature is empty after both checks | 0 | 0 | 6 | 6 |
| Indicator available after all three checks | 483 | 276 | 0 | 759 |

One of the 12 long contexts also has a short public key. The table counts it once in the first row. The last row describes the bytes available for dispatch. It makes no claim about later framing checks or verification.

### References, combined rows and framing

- **TVS 23** has 18 `sign+verify` rows with I.key, I.message, I.ctx, I.state_ctr and I.opt_rand. E is prose. O.signature carries 12 SF and 6 SL signatures, alongside O.verify. The 48 `verify` rows have Boolean E and I.signature_of linking to these rows by id (36 SF, 12 SL). I.pubkey describes an edit to a CSV key, and I.message and I.ctx carry the other inputs. These are reference cases.
- **TVS 24** has 18 `verify` rows with I.row and Boolean E. Six include I.sf_structure, I.message, I.ctx, I.state_ctr, I.opt_rand, I.signature_len and I.sha256. Twelve describe I.change, six with I.mutated_signature_sha256. These require the CSV or equivalent fixture. TVS 22's separate `published-results.jsonl` contains six CSV reports outside the vector count.
- **TVS 25** has 41 `verify` rows referencing the node fixture. The node lookup below also covers the separate TVS 8 report.
- **TVS 79** adds four `shrincs_sign_verify` rows with E.ok and E.error but no E.signature or E.valid. For the other 33 and TVS 55's 19 combined rows, use E.signature with E.indicator, E.signature_len, E.ok and E.valid. TVS 79 also supplies E.signature_sha256. In TVS 59, 76 and 83 the combined rows give I.sig directly and separate E.valid, E.sig_match and E.pk_match.
- **TVS 42** is separate from all 921. Its 256 `verify_length` rows have I.indicator and four I.total_bytes entries per row, with E.depth, E.index_bytes, E.required_bytes and four E.length_matches. These 1,024 length comparisons concern L3263–3266, L3302–3310 and L3318–3320, plus the stateless size at L2910–2911 after removing the indicator. No signatures or validity decisions are supplied.

### Resolving CSV references with published bytes

**TVS 23 lines 8–18 and TVS 24 lines 14, 16 and 17 supply 14 additional cases** when paired with `test/spec/vectors/` at `PIN-R4-libshrincs-full` commit `8d3798fe60f03e12ad71669e55e1e993d7737029`. The two KAT files are in the commit, outside the manifest's individual path list. Their historical signatures CSV has a different fingerprint. Match fields by the full SHA-256 of decoded bytes. The prefixes below are for navigation only.

| TVS lines | Public key and signature | Message, context and decision |
| --- | --- | --- |
| 23 · 8, 12, 16 | `fxmss.kat` L27 matches O.pubkey_sha256 on line 2 (`9b80cb92`). Each signing row supplies its own O.signature. The indicators give two SF and one SL case at BIP L3293–3301. | Use I.message and I.ctx. All three O.verify values are true. E is prose. |
| 23 · 9–11, 13–15, 17–18 | I.signature_of selects lines 8, 12 and 16 respectively. Apply each row's I.pubkey edit independently to the same L27 key. | All eight message and context pairs equal their referenced pair. E is false throughout. |
| 24 · 14 | `shrincs.kat` L19 and L21 match I.sha256.signature (`662c2051`) and I.sha256.pubkey (`271f85e8`). The 5,777-byte SL signature includes the indicator. | I.message and I.ctx agree with L18 and L20, decoding `empty` as zero bytes. E is true. |
| 24 · 16, 17 | Start each case from line 14. Line 16 retains the signature. Line 17's I.change gives a signature whose digest matches I.mutated_signature_sha256. | Line 16 describes the changed message. Line 17 keeps the original. Both keep the context and key. Both E values are false. |

The signature at `shrincs.kat` L84 also matches line 14, but L83 supplies a different message. Only L18–21 match the entire base tuple. The historical file's comment at L16 labels it row 5. TVS 24 calls it row 4.

**Checking the references.** Line 1 of TVS 23 and 24 gives O.sha256 for `keygen.csv` and `signatures_valid.csv` respectively. These equal the fingerprints at `baseline/R1/PIN-R1-bip-vectors.md` L18–19 and the two `.fp` files at commit `4a01ad55578d83931ffa4b29f6a8931691725a12`. In each corresponding `published-results.jsonl` file, match `csv_sha256` and the one-based row in `source`.

- **TVS 21 → 23.** For CSV row n, TVS 23 line n + 1 gives the same public key digest as TVS 21's `public_key_sha256`. The first signing line is b = 8 + 11(n − 1). The three signing lines b, b + 4 and b + 8 have 3, 3 and 2 linked verification rows respectively. All 48 full IDs, messages and contexts resolve. For all six b + 4 rows, the counter, depth and index agree with TVS 21's `check` fields, but the signature digests differ. Keep the signature from the referenced TVS 23 row.
- **TVS 22 → 24.** For CSV row n, let b = 2 + 4(n − 1). The base verification, signing, message variation and signature variation appear in that order. The signing row repeats all base input metadata. The other two verification rows refer to n. All six base signature digests, lengths and Boolean expectations agree with the reports. TVS 22's `depth_index` pairs are (1, 1), (3, 1), (5, 22), null, (65, 1) and (255, 1). The five SF depths give the recorded lengths and index endpoints at BIP L3306–3320. The null entry corresponds to SL.

The lookup compared public fields in the 96 vector files, the node fixture and the two KAT files above. For TVS 23 the other five keys remain unresolved, covering 55 cases. For TVS 24 rows 1–3 and 5–6 the base signatures remain unresolved, covering 15 cases. A key digest alone cannot fill the public key argument at L3277–3279.

### Node fixture lookup

Use `src/test/data/shrincs_vectors.json` at commit `d8b78453361927175ce9c3c4465bd9294659f26a`. Both R1 and R4 net-node manifests identify the same commit and blob at L13 and L47. TVS 25 line 1 is a file fingerprint. Its O.sha256 matches the raw JSON file and O.cases is 41. For **one-based node position n**, read array index n − 1, TVS 25 line n + 1 and TVS 8 `published-results.json` case with `row` equal to n.

| Published source | Inputs and references | Decision fields |
| --- | --- | --- |
| Node JSON | Decode hex `msg sig ctx pubkey` in argument order at L3277–3279. The 48-byte key supplies the three fields at L3286–3288. No intermediate digest or recovered root is recorded. | Boolean `valid` |
| TVS 25 lines 2–42 | I.case and I.sig use the zero-based index. Read the signature from the node file. I.pubkey, I.msg, I.ctx and I.comment match the node strings. I.indicator is the first signature byte. I.lengths and I.sha256 cover each decoded field separately. | Boolean E and Boolean observations under `r1_reference`, `node`, `wallet_debug` and `wallet_release` |
| TVS 8 report | For `inputs_sha256`, hash compact UTF-8 JSON with the original hex strings under keys `ctx`, `msg`, `pubkey`, `sig` in that order. Omit whitespace and the final newline. | `expected` and observations under `node`, `r1_reference` and `wallet` use the strings `accepted` and `rejected` |

All 41 combined fingerprints, 164 individual digests, 164 byte lengths and 41 indicators matched. Both reports agree with all 41 node labels in every column. TVS 8's four JSONL examples are separate and already counted inline.

| First byte at L3293–3301 | Node positions with true | Node positions with false | Total |
| --- | --- | --- | ---: |
| SF | 1–6, 10–14, 16–21, 25–28, 37 | 29–32, 36, 38–39, 41 | 30 |
| SL | 7–9, 15, 22–24 | 33–35, 40 | 11 |

Position 36 has first byte 0 even though its comment describes the original stateless case. Group by supplied bytes. Count distinct inputs by all four decoded fields. Signature bytes alone give only 35 groups because positions 7 and 33–35 share one signature and positions 19 and 29–31 share another.

### Distinct inputs with published decisions

Counting decoded message, signature, context and public key together gives 847 unique tuples. Of these, 798 have a Boolean expectation and 49 use an R1 observation. Each entry gives **true / false**. The remaining 74 of the 921 rows comprise 55 TVS 23 cases, 15 TVS 24 cases and four TVS 79 signing errors.

| Source of decision | SF | SL | Empty | Total inputs |
| --- | ---: | ---: | ---: | ---: |
| R4 inline E.valid or E.verify | 231 / 136 | 90 / 171 | 0 / 4 | 632 |
| R1 inline Boolean E | 61 / 47 | 3 / 2 | 0 / 1 | 114 |
| R1 inline O.result in TVS 20 and 26 | 13 / 20 | 7 / 5 | 0 / 1 | 46 |
| Node valid via TVS 25 | 22 / 8 | 7 / 4 | 0 / 0 | 41 |
| TVS 23 O.verify | 2 / 0 | 1 / 0 | 0 / 0 | 3 |
| TVS 23 and 24 Boolean E | 0 / 6 | 1 / 4 | 0 / 0 | 11 |
| **Total** | **329 / 217** | **109 / 186** | **0 / 6** | **847** |

### Historical verification inputs and TVS overlap

**Only one of the 20 historical full or stateful blocks repeats a complete TVS input.** Compare decoded `message signature ctx pubkey` in that order, treating `empty` as zero bytes. Keep the operation and revision alongside the tuple when reading `output` (1 true, 0 false). The headers of both files identify revision `4fe68e3`.

| File and operation | Blocks and lines | Published decisions | Exact input overlap |
| --- | --- | --- | --- |
| `shrincs.kat` · `shrincs_verify` | 1–14 · L9–122 | 1 and 2 true. The other 12 false. | Block 2 equals TVS 24 line 14. Block 10 shares its signature but supplies a different message. |
| `fxmss.kat` · `shrincs_sf_verify` | 1–6 · L7–52 | 1–3 true, 4–6 false. | None of the 847 TVS inputs. Blocks 1 and 6 equal `shrincs.kat` blocks 1 and 4 respectively. |

The 20 blocks thus add 13 full and four further stateful inputs, giving **864 distinct four-field inputs** across these sources. The TVS total stays at 847 complete inputs in 921 rows. Both operations publish only a final decision. For the full operation, L3290–3301 places blocks 1, 3–7, 9 and 13 on the SF side, 2, 8 and 10–12 on the SL side, and 14 in the empty-signature case.

**Raw SLH-DSA inputs.** At L3286–3298, prepend the last 16 public-key bytes to the message, remove the signature indicator, retain the context and take the first and second 16-byte key fields as `pk_seed` and `sl_root`. Compare all five arguments with the raw block. These are stored byte comparisons, independent of the raw size check at L2910–2911.

| Source | Full → raw block | Raw `signature` bytes | Where the raw inputs also appear |
| --- | --- | --- | --- |
| `shrincs.kat` | 2 → 15, 10 → 16, 11 → 17, 12 → 18 | 5,776, 5,776, 5,775, 5,777 | All four `slh_dsa_case` links match on all five fields. Only 15 also matches a TVS outer input after dispatch, TVS 24 line 14. |
| `shrincs.kat` | 19 has no full counterpart | 0 | L161–167 supplies the raw empty signature. Full block 14 has no indicator to remove. |
| TVS 80 `r4_replay-part1.kat` L54–106 | 11 → 10, 13 → 12, 15 → 14 | 5,776 each | Main JSONL lines 11–13 respectively. None repeats a raw block in `shrincs.kat`. |

Of the 295 SL-labelled TVS inputs, 293 have an admissible context and a 48-byte key. They yield 293 distinct raw tuples. The two remaining cases exceed the context limit at L3280. TVS 20 line 38, the standalone raw row, differs from all five historical raw blocks. Across both TVS 80 replay files, all 49 full verification blocks match their JSONL inputs on all four fields. Their `output` values correspond to `rocq_result.valid`. Use the JSONL expectation separately.

### Raw stateless inputs by size and source

**275 of the 293 raw inputs have the 5,776 bytes needed for all three signature fields.** The other 18 stop at the size check. Before this count, exclude TVS 1 line 14 and TVS 80 `-stateful` line 28 because their 256-byte contexts exceed L3280. TVS 20 line 38 is a separate raw example with a 256-byte context, outside the input type at L2904. Historical blocks and replay files add no rows to this index.

For each of the 275, measure offsets from the first byte **after** the indicator. At L449–455 and L2910–2915 the randomizer occupies [0,16), FORS [16,2256) and the hypertree [2256,5776). There are 257 distinct raw signatures, 115 distinct randomizers, 230 distinct FORS slices and 132 distinct hypertree slices. Compare all five arguments for input identity. These counts describe the available bytes, independent of the recorded decision.

| TVS | Lines with 5,776 raw bytes | True | False | Distinct inputs at L2917 |
| --- | --- | ---: | ---: | ---: |
| 1, 8, 22 | 1 line 13, 8 line 4, 22 line 19 | 3 | 0 | 3 |
| 20 | 3, 34 | 1 | 1 | 2 |
| 23 | 16–18 | 1 | 2 | 3 |
| 24 | 14, 16–17 | 1 | 2 | 3 |
| 25 | 8–10, 16, 23–25, 34–36, 41 | 7 | 4 | 11 |
| 26 | 12–14, 22, 24, 26 | 6 | 0 | 6 |
| 55 | 4, 22–27, 58–59 | 7 | 2 | 9 |
| 59 | 50–55 | 4 | 2 | 5 |
| 69 | 18–28 | 5 | 6 | 7 |
| 73 | 2–13, `-boundary-2` 1–10, `-mut-a` 2–16, `-mut-b` 1–16 | 22 | 31 | 24 |
| 76 | All rows in all eight files | 26 | 92 | 26 |
| 79 | 40–44, 57 | 5 | 1 | 5 |
| 80 | 11–20 | 3 | 7 | 8 |
| 83 | 1–19, `-2` 1–12 and 17–19 | 18 | 16 | 21 |
| **Total** | **275** | **109** | **166** | **133** |

The 275 decisions come from 247 E.valid fields, 19 Boolean E fields and nine R1 observations (TVS 20, 23 line 16 and TVS 26). Contexts are empty on 240 rows, 1–254 bytes on 19 and exactly 255 bytes on 16. The table uses TVS 25 file lines, one greater than the node positions.

| Other raw lengths in bytes | TVS and lines | Rows |
| ---: | --- | ---: |
| 0 | 20 line 18, 67 line 23 | 2 |
| 547 | 20 line 26, 71 and 74 `-bridge` line 41 each, 80 `-stateful` line 38 | 4 |
| 659 | 71 `-bridge` line 42 | 1 |
| 1,063 | 7 line 92 | 1 |
| 5,072 | 83 `-2` lines 13–14 | 2 |
| 5,775 | 20 line 23, 67 line 24, 80 `-stateful` line 29 | 3 |
| 5,777 | 20 line 24, 67 line 25, 80 `-stateful` line 30 | 3 |
| 6,480 | 83 `-2` lines 15–16 | 2 |

All 18 published decisions are false. Four are TVS 20 O.result observations. TVS 74 labels its row `shrincs_stateful_verify`. Its inclusion here describes the first byte under full dispatch only.

### Which stateless rows have a digest to compare?

At L2908 and L2917 compare the four decoded arguments in order. Take the randomizer, public seed, stateless root and contextualized message. The last argument concatenates a zero byte, one context-length byte, the context, the stateful root and the original message (L3286–3298). Equal randomizers alone do not identify equal arguments. The 275 rows contain **133 distinct argument tuples**. No tuple occurs in two different TVS sets.

| Available comparison | Rows | Where to read it |
| --- | ---: | --- |
| Full digest in E on the same row | 33 | TVS 69 lines 18–28 and the 22 TVS 73 rows with E.h_msg_sl. These cover 29 distinct tuples. TVS 69 lines 19 and 25–28 share all four arguments and E.h_msg_sl_digest. |
| Full digest in E on a referenced row | 29 | TVS 73 `-mut-a` 4–16 and `-mut-b` 1–16 match main line 2 on all four arguments. The shared input applies to the message digest alone. Retain the current signature for later operations. |
| Full digest in metadata | 34 | TVS 83 ht.digest covers 21 distinct tuples. Main line 19 and `-2` 1–12 match main line 3 on all four arguments and ht.digest. |
| FORS digest in metadata | 26 | TVS 76 main and `-pos-2` carry fors.fors_digest and the starting coordinates for 26 distinct tuples. |
| FORS digest in referenced metadata | 92 | TVS 76 negative files. Every fors.base_id resolves to a row with identical arguments. The 92 rows refer to 21 distinct tuples among the 26 above. |
| Decision without a matching digest in these sources | 61 | The 59 rows outside TVS 69, 73, 76 and 83, plus TVS 73 `-mut-a` lines 2–3. These two lines differ from main line 2 in the randomizer. Together the 61 rows cover 57 distinct tuples. |

The four supporting TVS 69 rows on lines 14–17 have four additional, distinct argument tuples. None matches the 275. Thus the 37 full digest expectations in TVS 69 and 73 cover **33 distinct inputs**, of which 29 occur in complete verification rows. These comparisons use stored bytes only. No digest or verification result was computed.

### Stateful inputs by size and source

**424 of the 546 SF inputs have the fields required at L3324–3328.** These comprise 390 inline cases, 26 node lookups in TVS 25 and eight resolved TVS 23 cases. The decisions are published labels. They include 95 false values even after the size and index checks. No signature was verified.

Use the first applicable condition in specification order to place each of the other 122 inputs. All have a false label. Parentheses give one-based TVS file lines. In TVS 25 subtract one for the node position.

| First condition | Rows | TVS (lines) |
| --- | ---: | --- |
| Context over 255 bytes, L3280 | 10 | 1 (10) · 20 (10–11) · 49 (39) · 55 (57) · 59 (48) · 67 (21) · 74 `-bridge` (60) · 79 (52) · 80 `-stateful` (27) |
| Key length other than 48, L3283 | 15 | 1 (36–37) · 20 (12–15) · 49 (43–44) · 55 (51–52) · 59 (49) · 67 (19–20) · 80 `-stateful` (40–41) |
| Outside 548–4,619 bytes, L3303 | 13 | 1 (38) · 7 (93–94) · 20 (17, 19, 22, 28) · 25 (37) · 67 (26) · 73 `-mut-a` (1) · 80 `-stateful` (31–32, 37) |
| Index outside the depth bound, L3313 | 49 | 1 (17–18, 20, 26, 29, 32) · 7 (69–82) · 20 (29–30) · 25 (39) · 49 (28–33) · 55 (38–43) · 59 (25, 31, 42–44) · 67 (29–32) · 74 `-bridge` (42) · 80 `-stateful` (33–36) |
| FXMSS length differs, L3319 | 35 | 1 (39) · 7 (84–91) · 20 (20–21, 25, 27) · 25 (33, 40) · 49 (40–41, 45) · 50 (36) · 55 (44–47, 49–50) · 59 (45–47) · 67 (27–28) · 71 `-bridge` (43–44) · 74 `-bridge` (43–44) · 79 (56) |

The context and key checks leave 521 inputs at L3301. The size range at L436–437 leaves 508, the index check leaves 459 and the exact length check leaves 424. For an independent size lookup, take TVS 42 line `indicator + 1`. For all 255 SF indicators, E.depth equals `d = 255 − indicator`, E.index_bytes equals `w = ceil(min(d, 64) / 8)` and E.required_bytes equals `531 + w + 16d`. Applying the table and comparing the index bit length to E.depth gives the same partition. The 256 length rows stay outside the input count.

| TVS | Lines with all fields at L3324 | True | False | Distinct inputs at L3326 |
| --- | --- | ---: | ---: | ---: |
| 1 | 9, 15–16, 19, 21–25, 27–28, 30–31, 33–35 | 10 | 6 | 16 |
| 7 | 43–68, 83, 95–103 | 30 | 6 | 32 |
| 8 | 1–3 | 3 | 0 | 3 |
| 20 | 1–2, 4–9, 31–33 | 8 | 3 | 9 |
| 22 | 1–18 | 18 | 0 | 18 |
| 23 | 8–15 | 2 | 6 | 8 |
| 25 | 2–7, 11–15, 17–22, 26–32, 38, 42 | 22 | 4 | 26 |
| 26 | 15–20 | 5 | 1 | 6 |
| 49 | 1–27, 34–38 | 30 | 2 | 32 |
| 50 | 31–35 | 3 | 2 | 5 |
| 55 | 2–3, 6, 8–9, 11–12, 14–15, 17, 19, 21, 28–37, 53–56 | 22 | 4 | 24 |
| 59 | 1–24, 26–30, 32–41 | 32 | 7 | 34 |
| 67 | 1–18, 33–39 | 18 | 7 | 24 |
| 71 `-bridge` | 1–40, 45–60 | 36 | 20 | 48 |
| 74 `-bridge` | 1–40, 45–59, 61–64 | 36 | 23 | 51 |
| 79 | 13–39, 45, 53–55, 58 | 28 | 4 | 31 |
| 80 | 45 | 1 | 0 | 1 |
| 80 `-stateful` | 1–25 | 25 | 0 | 25 |
| **Total** | **424** | **329** | **95** | **393** |

The 424 labels come from 275 E.valid, 25 E.verify, 105 Boolean E and 19 R1 observations. TVS 67 illustrates why the two Boolean fields matter. All 25 listed rows have E.validate_outer_header true and 18 have E.verify true. Lines 19–21 also have a true header label but stop at the key or context check. Contexts across the 424 rows are empty on 243, 1–254 bytes on 164 and exactly 255 bytes on 17.

### Stateful digest comparisons

Compare all six arguments at L3326–3328. Take the randomizer, public seed, stateful root, height, decoded index and bound message. At L3286–3288 and L3324 the bound message consists of a zero byte, one context-length byte, the context, the **stateless** root and the original message. Among 393 distinct tuples, 374 occur once, nine twice, nine three times and one five times. None occurs in multiple TVS sets.

| Comparison available at L3326 | Rows | Where to read it |
| --- | ---: | --- |
| Same-row expectation | 36 | TVS 71 `-bridge` lines 1–36 supply E.digest_hex. Each has a distinct tuple and a true E.valid. |
| Matching expectation on another row | 8 | TVS 71 `-bridge` lines 49–56 match lines 3, 9, 27, 33, 9, 27, 3 and 33 respectively on all six arguments. All eight have E.valid false. Only the digest comparison carries over. |
| Same-row metadata | 5 | TVS 50 lines 31–35 supply I.h_msg_sf_digest. Three have E.valid true. Line 36 also supplies metadata, but its 612 bytes differ from the 548 required by its indicator. Keep it in the length group above. |
| No matching digest in those fields | 375 | These rows contain the other 352 distinct tuples. Their final decision cannot establish an intermediate digest. |

The 36 expectations and five metadata fields hold 41 distinct 32-byte values. The last column below counts those fields once each. The 424 rows cover 35 depths. The width counts here include all complete inputs, while the separate coordinate table below counts explicit annotations even on incomplete inputs.

| Index bytes | Depths present | True | False | Distinct tuples | Same-row digest fields |
| ---: | --- | ---: | ---: | ---: | ---: |
| 1 | 1–8 | 149 | 57 | 189 | 28 |
| 2 | 9–12, 16 | 53 | 14 | 60 | 6 |
| 3 | 17, 24 | 8 | 1 | 9 | 0 |
| 4 | 25, 31–32 | 10 | 0 | 10 | 0 |
| 5 | 33, 40 | 18 | 2 | 19 | 0 |
| 6 | 41, 48 | 6 | 0 | 6 | 0 |
| 7 | 49, 56 | 6 | 0 | 6 | 0 |
| 8 | 57, 60, 63–66, 70, 100, 128–129, 255 | 79 | 21 | 94 | 7 |
| **Total** | **35 depths** | **329** | **95** | **393** | **41** |

**Historical KATs.** Keep these outside the TVS totals. Under the same R4 layout, `shrincs.kat` blocks 1, 3–5 and 9 have all fields. Blocks 6 and 13 are outside the size range, and block 7 has 549 bytes where 548 are required. All six `fxmss.kat` blocks have all fields. The 11 complete blocks give seven distinct digest inputs. Full block 1 shares its six arguments with stateful blocks 1, 4 and 5. Full block 4 shares them with stateful block 6. None of the seven occurs among the 393 TVS tuples. The files give final decisions only.

### Intermediate values along the stateful path

| Stage | What each row exposes |
| --- | --- |
| Header, L3302–3320 | TVS 67 separates E.validate_outer_header and E.verify in 39 rows. Both are true on 18, only the header is true on 10 and both are false on 11. The top-level `meta` object on 25 rows has `counter leaf_depth leaf_height leaf_index leaf_index_size nibble_sum sig_len`. TVS 55 gives I.leaf_depth, I.leaf_height and I.leaf_index on 16 of 32 verification rows. |
| Binding and digest, L3322–3328 | TVS 50 lines 31–36 give I.counter, I.h_msg_sf_digest, I.leaf_depth, I.leaf_height and I.leaf_index as input metadata. TVS 71 `-bridge` has 36 rows with E.r_hex, E.leaf_height, E.leaf_depth, E.leaf_index_size, E.leaf_index, E.digest_hex and E.wots_counter. The other 24 have only E.valid. |
| Recovery and root, L3329–3333 | TVS 74 `-bridge` gives I.leaf_height and I.leaf_index on 36 rows and I.tamper_kind on 28. All 64 give only E.valid. The comparison target is the final 16 bytes of a 48-byte public key (L3288). These bridge rows supply no separately recovered FXMSS root. Use the standalone FXMSS rows for that value. |

**Locating the stateful fields.** TVS 67 lines 1, 4, 6, 8, 9, 10, 11 and 12 give one example of each encoded index width from one to eight bytes, in that order. All eight have E.verify true. For a stored digest alongside the header, use TVS 71 `-bridge` lines 1–36.

Let d be 255 minus the first byte and w be the ceiling of min(d, 64) divided by eight (L405, L407, L3306–3310). Starting at zero, bytes [1,17) hold the randomizer and the next w bytes hold the big-endian index. The FXMSS portion starts at byte 17 + w. Its first two bytes encode the big-endian counter, followed by 512 chain bytes and d siblings of 16 bytes each (L432, L1827, L2484–2489, L3316–3320).

| TVS and lines with leaf coordinates | Source | Rows | Counts for w = 1, 2, 3, 4, 5, 6, 7, 8 | E true |
| --- | --- | ---: | --- | ---: |
| 50 · 31–36 | I | 6 | 2, 0, 0, 0, 0, 0, 0, 4 | 3 |
| 55 · 28–43 | I | 16 | 0, 2, 0, 0, 5, 0, 0, 9 | 10 |
| 67 · 1–18, 21, 29–34 | meta | 25 | 9, 2, 2, 2, 1, 1, 1, 7 | 18 |
| 71 `-bridge` · 1–36 | E | 36 | 27, 6, 0, 0, 0, 0, 0, 3 | 36 |
| 74 `-bridge` · 1–36 | I | 36 | 26, 6, 0, 0, 0, 0, 0, 4 | 36 |
| **Total** | | **119** | 64, 16, 2, 2, 6, 1, 1, 27 | **103** |

The decoded height and index matched the published fields in all 119 rows. The counter matched in all 67 rows that supply it, and all 36 E.r_hex values matched the randomizer bytes. E true counts E.verify in TVS 67 and E.valid elsewhere. The table includes negative fixtures. Decoding the supplied fields does not establish that the index and length checks passed.

### From the 424 stateful headers to the two recovery calls

**49 rows have all five arguments in published bytes for both calls.** The 36 original bridge rows and eight rows sharing a digest use an expected value. Five TVS 50 rows use input metadata. The other 375 rows need a digest computed at L3326 before recovery. No row in the 424 gives a separate recovered WOTS+C key or recovered FXMSS root in its input, expectation or observation. The final public key field is the target at L3333.

| Argument | FXMSS at L3329 and L2477–2489 | WOTS+C at L2491–2493 and L1820–1828 |
| --- | --- | --- |
| Position | `leaf_index` and `leaf_height` decoded above | Same integers as `node_index` and `node_height` |
| Signature | `signature` is the full suffix starting at 17 + w | First 514 bytes of that suffix, including the two counter bytes |
| Digest | `message_digest` from the six-argument lookup above | Same 32 bytes, unchanged |
| Seed | `pk_seed` is the first 16 bytes of the public key | Same 16 bytes |

| Digest source | Rows | True | False | Distinct FXMSS suffixes | Distinct WOTS+C prefixes | Sibling slots |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| TVS 71 `-bridge` 1–36 | 36 | 36 | 0 | 36 | 36 | 620 |
| TVS 71 `-bridge` 49–56 | 8 | 0 | 8 | 8 | 8 | 42 |
| TVS 50 lines 31–35 | 5 | 3 | 2 | 5 | 5 | 448 |
| No digest in either lookup | 375 | 290 | 85 | 325 | 311 | 13,439 |
| **All rows, deduplicating each byte field across groups** | **424** | **329** | **95** | **370** | **352** | **14,549** |

The 49 rows give 49 distinct FXMSS argument tuples and 45 distinct WOTS+C tuples. TVS 71 `-bridge` lines 49–52 share the entire WOTS+C call with lines 3, 9, 27 and 33, respectively. Their authentication paths differ. Lines 53–56 share a digest with an earlier row but use different WOTS+C bytes. Keep all eight outer labels. Without a stored digest, identical signature bytes alone cannot identify a call.

**Counting from the bytes.** For each line in the L3324 table, split the suffix at offset 514. The 390 inline rows supply 13,945 sibling slots, the 26 node cases supply 564 and the eight TVS 23 references supply 40. The 450,720 suffix bytes equal 424 × 514 + 14,549 × 16. The paths have 337 distinct byte strings. Each slot is a supplied sibling at L2500. A missing WOTS+C result ends recovery at L2494–2495, so slot counts do not measure executed hashes. The 11 historical KAT blocks above are separate.

**Checking for published intermediate results.** I compared whole decoded hex fields, including fields inside arrays, in the 96 vector files. None of the 654 fields of length 514 equals one of the 352 prefixes. The only whole fields equal to a full suffix are TVS 20 lines 35 and 37, both matching line 1. Line 35 also matches the seed, index and height, and O.hex equals the target root. Line 37 differs in height. Line 1 carries no independent digest, so I did not transfer either standalone result. This comparison excludes substrings, prose and external fixtures.

TVS 67 supplies an additional check below the digest. For complete rows 1–18, 33 and 34, `meta.nibble_sum` gives 240, 239 and 241 respectively, with 240 on every row of the first range. This is a scalar check for L1659–1661. Lines 35–39 lack that field. A false outer decision alone does not distinguish an absent key at L2494 from a different root at L3333.

### Intermediate values along the stateless path

The indicator is removed at L3296–3298. SLH-DSA separates the randomizer, FORS signature and hypertree signature at L2913–2915. The digest yields the FORS digest, tree index and leaf index at L2783–2821. FORS recovery uses indexes at L2729, per-tree roots at L2731–2751 and compression at L2753. The hypertree then compares the last XMSS root to the public key's middle 16 bytes (L2165, L3287).

| TVS | Published fields and comparison depth |
| --- | --- |
| 69 | Lines 18–28 give E.h_msg_sl_digest, E.fors_digest, E.fors_pubkey, E.raw_tree_index_40b, E.raw_leaf_index_16b, E.discarded_tree_nibble, E.discarded_leaf_high7, E.tree_index, E.leaf_index, E.reject_stage and E.valid. E.layers has five entries per row with `layer tree_address keypair_index wots_tw_pk_adrs xmss_root_adrs recovered_root`. Each recovered root is 16 bytes. The 55 roots occur on five true and six false rows. |
| 69 · supporting digest rows | Lines 2–13 take I.digest. Lines 14–17 take I.R, I.ctx, I.message, I.pk_seed, I.sf_root and I.sl_root and also give E.h_msg_sl_digest. Both groups give digest partitions, E.unused_tail_8b, index fields and layer coordinates and addresses without recovered roots. These 16 are outside the outer row count. |
| 73 | Main lines 2–13 and ten `-boundary-2` rows supply E.r, E.h_msg_sl, E.fors_digest, E.fors_indices (10), E.fors_pubkey, E.tree_index, E.leaf_index, E.search_counter and E.valid. Twenty have E.target_index and E.target_tree, two have E.byte16_discarded_low6bits. The 32 `-mut-a` and `-mut-b` rows give E.valid plus top-level `base_vector_id` and `mutation`. |
| 76 | The 26 combined rows have top-level `fors` with `counter R fors_digest indexes ht_tree ht_leaf hits fills straddles`. The 92 verification rows have `fors.base_id`, `fors.indexes` and `fors.mutation`. Each index array contains ten entries. The metadata is separate from E.valid. |
| 83 | All 38 rows have top-level `ht` with `R digest fors_digest tree_field tree_discarded tree_index leaf_field leaf_discarded leaf_index layers`. Each of the 190 layer entries gives `layer tree leaf adrs_prefix sig_offset`. The 18 combined rows add `counter hits fills`, the 20 verification rows add `base_id mutation`. These entries identify positions and addresses without recovered roots. |

There is no standalone `fors_pubkey_from_sig` operation in the scanned vector files. TVS 69 and 73 together give 33 compressed FORS keys. The ten indexes in TVS 73 and 76 identify positions. Neither array supplies individual tree roots. TVS 26's separate `entry-assertions.jsonl` contains 26 instrumentation records keyed by id outside the vector count.

### Reading the stateless fixtures by line

The four sets above contain **221 outer rows** (71 true and 150 false), 16 supporting digest rows and two shared key records. The table splits the outer rows by the intermediate values a reader can compare directly. File lines are one-based. Layer numbers, tree numbers and byte offsets start at zero.

| TVS and lines | Outer rows | What can be compared |
| --- | ---: | --- |
| 69 · 18–22, 23–28 | 5 + 6 | All five XMSS roots on each row. The last stored root equals bytes [16,32) of I.pubkey on 18–22 and differs on 23–28. E.valid and E.reject_stage record the corresponding result. |
| 73 · 2–13, `-boundary-2` 1–8 | 12 + 8 | E.target_tree selects a slot in E.fors_indices. Each tree has one E.target_index of 0 and one of 8191. The main file covers trees 0–5 and the second covers 6–9. |
| 73 · `-boundary-2` 9–10 | 2 | E.byte16_discarded_low6bits records the low six bits of byte 16 of E.fors_digest. Both rows also carry the ten indexes and the compressed key. |
| 73 · `-mut-a` and `-mut-b` 1–16 each | 32 | All base_vector_id values resolve to main line 2. Only E.valid belongs to the current row's expected output. |
| 76 · main and `-pos-2` 1–13 each | 26 | The row gives both fors.fors_digest and fors.indexes. The two starting coordinates are fors.ht_tree and fors.ht_leaf. |
| 76 · `-neg-boundary-1` through `-3` 1–20 each, `-neg-fixed-1` and `-2` 1–15 each, `-neg-swap` 1–2 | 92 | All fors.indexes arrays equal the arrays on the rows named by fors.base_id. Those base rows supply the digest. Count these 92 as references when measuring independent index data. |
| 83 · 1–18 | 18 | Each ht.layers entry gives the position of an XMSS block and the first nine address bytes. |
| 83 · 19 and `-2` 1–12 | 13 | ht.base_id resolves to main line 3. All five coordinate entries match that row. |
| 83 · `-2` 13–16 | 4 | Lines 13–14 have 5,073 bytes and 15–16 have 6,481. All four retain five entries from main line 3. Use the size check at L2910–2911 before interpreting the entries as signature slices. |
| 83 · `-2` 17–19 | 3 | Signature bytes equal main line 3. Each row has its own digest and different layer coordinates. Read ht.layers from the current row. |

Across TVS 76 and 83, each of the 156 rows supplies `observed.bip_py.valid`, `observed.wallet_rust.valid` and `observed.node_cpp.valid`. All 468 published Booleans agree with their row's E.valid. On the 44 combined rows the wallet observation also includes E's two match flags. This compares stored labels only.

### Layer offsets and values

The following byte ranges include the outer indicator in the origin and exclude the right endpoint. L417–420 and L449–455 give the sizes. After the indicator at byte 0, the randomizer occupies [1,17), FORS [17,2257) and the hypertree [2257,5777) under L3298 and L2913–2915. Each 704-byte block splits into 560 bytes of WOTS+TW and nine 16-byte siblings (L2048–2055). For a view starting at the hypertree itself, subtract 2,257 from the offsets below.

| Layer j | TVS 83 ht.layers[j].sig_offset | WOTS+TW bytes | XMSS siblings | TVS 69 message for XMSS recovery on lines 18–28 |
| ---: | ---: | --- | --- | --- |
| 0 | 2257 | [2257,2817) | [2817,2961) | E.fors_pubkey |
| 1 | 2961 | [2961,3521) | [3521,3665) | E.layers[0].recovered_root |
| 2 | 3665 | [3665,4225) | [4225,4369) | E.layers[1].recovered_root |
| 3 | 4369 | [4369,4929) | [4929,5073) | E.layers[2].recovered_root |
| 4 | 5073 | [5073,5633) | [5633,5777) | E.layers[3].recovered_root |

The last column follows L2919–2922 and L2159–2165 within each TVS 69 row. Compare the output at layer j with that same row's E.layers[j].recovered_root. The offsets describe the shared format. There is no pairing between signatures in TVS 69 and 83.

**Checks on the published fields.** I decoded the hex fields and checked the following relationships without computing a message hash, recovering a key or running a verifier.

- **Digest fields.** On 27 TVS 69, 22 TVS 73 and 38 TVS 83 rows, bytes [0,17) matched the FORS digest. The low 36 bits of big-endian bytes [17,22) and the low nine bits of [22,24) matched the starting tree and leaf (L456–458, L2807–2817). On the 22 TVS 73 and 26 TVS 76 rows with both digest and indexes, splitting the first 130 bits from the most significant end into ten 13-bit groups reproduced all 480 entries (L607–626, L2729).
- **Coordinates.** Starting at the row's tree and leaf, each subsequent layer takes the quotient and remainder of the preceding tree divided by 512 as its new tree and leaf (L2162–2163). This matched 135 TVS 69 entries and 190 TVS 83 entries. Of the 135, 80 belong to the supporting digest rows. Only the remaining 55 include roots.
- **Addresses.** One layer byte followed by eight big-endian tree bytes matched every TVS 83 prefix. In TVS 69 the same layout begins each of 270 full addresses. After the prefix, the WOTS+TW key address has type 1 and three four-byte words (leaf, 0, 0). The XMSS root address has type 2 and words (0, 9, 0). Both layouts matched all 135 pairs (L690–691, L711–712, L735–750, L769–779).

## Which R1 observations can be compared?

**100 of the 324 standalone R1 rows meet the R4 input types and entry conditions.** They supply 90 observed 16-byte values, eight Booleans (four true) and two `None` strings. Of the 224 other rows, 46 still have a primary value in the lookup below. Keep those 46 with the precondition cases. A published R1 result by itself establishes neither R4 eligibility nor R4 agreement.

The table partitions every R1 row from the clause index except outer verification. Read each cell as one-based lines in that TVS file. **Eligible** means the inputs satisfy both checks. **Entry** means the widths fit but a separate entry precondition fails. **Width** takes priority when any argument falls outside its declared type. Counts are 100 eligible, 94 entry and 130 width.

| Function | TVS | Rows | Eligible | Entry | Width |
| --- | ---: | ---: | --- | --- | --- |
| SLH-DSA | 20 | 1 | — | — | 38 |
| WOTS+TW recovery | 3 | 2 | 14–15 | — | — |
| WOTS+TW recovery | 28 | 2 | 25–26 | — | — |
| XMSS recovery | 10 | 16 | 1–3, 10 | 4–5 | 6–9, 11–16 |
| XMSS recovery | 34 | 23 | 17–23 | 1–4 | 5–16 |
| XMSS node | 6 | 14 | 11–14 | 1–5 | 6–10 |
| XMSS node | 31 | 26 | 21–26 | 1–2, 4–9 | 3, 10–20 |
| Hypertree | 12 | 22 | 1–2, 13–14 | 3–5, 7–8, 10 | 6, 9, 11–12, 15–22 |
| Hypertree | 20 | 3 | 41 | 39–40 | — |
| Hypertree | 33 | 21 | 19–21 | 1–2, 5–6, 9 | 3–4, 7–8, 10–18 |
| FXMSS recovery | 15 | 26 | 1–6, 8–11 | 14–15, 18–19, 21 | 7, 12–13, 16–17, 20, 22–26 |
| FXMSS recovery | 20 | 3 | 35 | 36–37 | — |
| FXMSS recovery | 38 | 21 | 15–20 | 2, 5 | 1, 3–4, 6–14, 21 |
| FORS node | 16 | 25 | 10–18 | 1–2, 4–8 | 3, 9, 19–25 |
| FORS node | 41 | 32 | 24–32 | 1–3, 5–10 | 4, 11–23 |
| FXMSS node | 13 | 39 | 6–7, 9–10, 14, 16, 18–19, 23, 26–27, 29, 31–34 | 1–2, 4–5, 11–13, 15, 20–22, 24–25 | 3, 8, 17, 28, 30, 35–39 |
| FXMSS node | 17 | 3 | 21 | 19–20 | — |
| FXMSS node | 40 | 41 | 29–41 | 1–2, 4–21 | 3, 22–28 |
| FXMSS node | 44 | 4 | 34–35 | 32–33 | — |

### How to reproduce the partition

Use the value rules at L482–495 and L508–518. Decode hex before counting bytes. Check each integer against the unsigned range of the stated width. Apply only the function's own entry preconditions after checking types. The parameter tables are at L403–420, L432–435 and L448–456. Seeds and roots here each occupy 16 bytes.

- **SLH-DSA** (L2901–2907) takes any signature length. The single row supplies a 256-byte context where the limit is 255. Its 44-byte message fits the stated bound.
- **WOTS+TW and XMSS recovery** (L1579–1586, L2038–2046) use 560 and 704 signature bytes respectively, a 16-byte message, an 8-bit layer, a 64-bit tree address and a 32-bit keypair index. XMSS also requires the index below 512.
- **XMSS and FORS nodes** (L1944–1953, L2619–2629) use the same layer and tree widths and 32-bit node coordinates. FORS adds a 32-bit keypair index. For height `h`, XMSS requires `h ≤ 9` and index below `2^(9−h)`. FORS requires `h ≤ 13` and index below `10 × 2^(13−h)`.
- **Hypertree** (L2148–2157) uses a 16-byte message and a 3,520-byte signature. The tree and leaf indexes have widths 64 and 32 bits, with entry limits below `2^36` and `2^9` respectively.
- **FXMSS recovery** (L2460–2472, L2477–2485) uses a 64-bit leaf index, an 8-bit height, a 32-byte digest and 530–4,594 signature bytes inclusive. The exact length must then equal `514 + 16 × (255 − leaf_height)`. The metadata length agreed with the decoded length on all 50 rows. The outer verifier's leaf-index check belongs to that caller.
- **FXMSS nodes** (L2206–2207, L2346–2360) use a 64-bit index and 8-bit height, shape and depth. Node depth is 255 minus height. It may not exceed tree depth, and the index must fit that many bits. Shape 0 allows only index 0 or 1. Shape 1 limits tree depth to 64. These are the two allowed shapes.

### R1 observation lookup

These are one-based lines in the main JSONL file of each set. Every byte field in this lookup decoded to 16 bytes. The lines identify published values for comparison. An observation can also appear on a row testing an input outside the specified type.

| Function | Field | TVS and lines |
| --- | --- | --- |
| WOTS+TW recovery | O.hex | 3 (14–15), 28 (25–26) |
| XMSS recovery | O.hex, O.output_hex respectively | 10 (1–3, 10–16), 34 (12–23) |
| XMSS node | O.hex, O.output_hex respectively | 6 (11–14), 31 (17–26). E.output_hex covers only 31 (21–26). |
| Hypertree | O.result Boolean | 12 (1–2, 13–22), 20 (41), 33 (10–21) |
| FXMSS recovery | O.hex | 15 (1–9, 11–12), 20 (35), 38 (16–21) |
| FXMSS recovery | O.result string `None` | 15 (10), 38 (11–15) |
| FORS node | O.hex | 16 (10–18, 25), 41 (20–32) |
| FXMSS node | O.hex | 13 (6–7, 9–10, 14, 16, 18–19, 23, 26–27, 29, 31–34, 37, 39), 17 (21), 40 (29–41) |
| FXMSS node | O.node and E.node | 44 (34–35) |

### Primary and auxiliary observations

The 324 standalone R1 rows have one primary observation each. **146 supply a comparison value** (115 byte strings, 25 Booleans and six strings equal to `None`). The other 178 record 174 assertion outcomes and four recursion outcomes. For TVS 31 read O.error alongside O.status. Line 10 is the one recursion outcome among its 16 errors. For TVS 44 use O.status with O.exception where present. The other sets use O.result. The eight explicit E byte values in TVS 31 and 44 repeat the corresponding O bytes.

**17 rows also have O.without_entry_assertions.** Each has a primary O.result of `AssertionError`. Keep the nested fields separate. None adds a row or a successful primary observation.

| TVS | Lines | Fields under O.without_entry_assertions | R4 input class |
| --- | --- | --- | --- |
| 10 | 4–5 | `result len hex` with a 16-byte value | Entry |
| 12 | 3–5, 7–8, 10 | `result` is false | Entry |
| 33 | 1–2, 5–6, 9 | `result` is true and `recovered_root` equals I.sl_root in each row. Each gives one 16-byte value. | Entry |
| 38 | 1–2, 4, 6 | `result len hex` with a 16-byte value | Entry on line 2, Width on 1, 4 and 6 |

### Following R1 case references

For the ten operation names in the clause index, 370 R1 rows comprise 324 standalone rows and 46 outer rows. Of these, 340 have prose E. **22 rows cite 23 case names in E**, referring to 22 distinct cases. The supporting XMSS and FXMSS signing sets (TVS 9 and 14) add 11 citations in nine rows. Across both groups all 34 citations resolve to 30 distinct cases.

Each cited name is the part of an ID after the slash. Match the entire name against the final component of each of the 6,971 case IDs in this snapshot. Each match here was unique. For example, `438-h9-i0` resolves to `TVS-000006/438-h9-i0` on line 13. The longer `438-h9-i0-lmax` resolves to line 14. Use the full ID for storage.

The table lists every citation in E. An arrow leads from the source line to the cited TVS and line. Multiple destinations on one line represent separate citations. A citation can describe a comparison, a component or a related case. It establishes no equality on its own.

| Source TVS | Source line → cited TVS (line) |
| --- | --- |
| 10 | 2 → 11 (10), 10 → 6 (14) |
| 12 | 4 → 12 (2) |
| 13 | 10 → 13 (9) |
| 15 | 1 → 13 (31), 4 → 13 (32), 5 → 13 (33), 6 → 13 (34), 7 → 13 (9) and 5 (3), 10 → 14 (1), 12 → 14 (33), 18 → 15 (2) |
| 20 | 20 → 20 (36), 36 → 20 (20), 37 → 20 (25) |
| 26 | 12–18 → 26 (5–11), in order |
| 9 | 8 → 11 (10), 9 → 10 (1) and 6 (13), 10 → 10 (10) and 6 (14), 11 → 9 (9), 12 → 9 (9) |
| 14 | 1 → 5 (2), 7 → 5 (1), 9 → 14 (8), 15 → 14 (14) |

### Reusing published intermediate values

The following joins compare decoded fixture bytes. They do not add independent observations to the totals. Each signing row supplies O.hex and each recovery or verification row supplies I.signature. Use the eligibility table above before comparing results with R4.

| Path | Signing lines → recovery or verification lines | Other matching fields and available checkpoints |
| --- | --- | --- |
| XMSS | TVS 9 → 10, lines 8 → 2, 9 → 1, 10 → 10, 11 → 14, 12 → 15 | Message, seed, keypair index, layer and tree address agree in each pair. TVS 10 lines 1 and 10 give the same O.hex roots as TVS 6 lines 13 and 14 respectively. TVS 9 line 8 supplies exactly the first 704 bytes of TVS 11 line 10. |
| Hypertree | TVS 11 → 12, lines 10 → 1 and 11 → 2 | Message, seed and both indexes agree. TVS 12 lines 21 and 22 reuse line 1's signature with 15-byte and 17-byte comparison roots. |
| FXMSS | TVS 14 → 15, lines 1–3 → 1–3, 5–7 → 4–6, 33 → 12 | Digest, seed, leaf height and index agree. The O.hex root on TVS 15 lines 1–3 equals TVS 13 line 31. Lines 4–6 match TVS 13 lines 32–34 in order. TVS 15 line 18 reuses line 2's signature at a different height. |
| Outer | TVS 26 lines 5–11 → 12–18, 21 → 22, 23 → 24, 25 → 26 | I.of points to the signing case by its short name. Key label, message and context agree. Line 27 also has the signature bytes used on line 15, whose I.of selects line 8. Use the reference to choose between equal values. |

Three smaller comparisons help locate the available bytes.

- In TVS 14 lines 1 and 7 and TVS 15 line 7, the first two signature bytes as a big-endian integer equal O.counter in TVS 5 lines 2, 1 and 3 respectively. The digest, seed and node coordinates also match. TVS 15 line 7 is in the Width column.
- In TVS 20 the signature bytes after the first 18 bytes on lines 20 and 25 equal the helper inputs on lines 36 and 37 respectively. These are separate rows. The presence of a corresponding helper row says nothing about whether an outer call reached that helper.
- TVS 26 links to `entry-assertions.jsonl` by full ID. The six SL verification rows (12–14, 22, 24, 26) correspond to lines 8–10, 18, 20 and 22 there. The six SF rows (15–20) correspond to lines 11–16. Each trace has 27 SL or 31 SF sites. The site count and sum of `evaluated` agree with O.entry_assertions_summary on all 12 rows. The trace supplies counts and margins. Use O.result for the verification Boolean.
