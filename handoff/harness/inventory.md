# SHRINCS conformance vector inventory

**68 project test sets contain 7,027 JSONL rows.** Of these, 6,971 have an `expected` field. The other 56 supply shared keys. Three of the expectations describe source files. A row can represent several checks or just a length, precondition or error. These are counts of published records. No conformance verdicts were generated.

Review snapshot `2bfad7df723fd8604b9008d2ba13cabb27751e00` (cached `upstream/main`, baseline R4). Both refresh attempts timed out. The index separates R1 from R4. It covers the project's vector files, test-set metadata and worked examples at this snapshot. Only data and documentation were read. Repository programs, generators, adapters and test suites were never run.

## Where to start

| Independent check | Published comparison | Specification |
| --- | --- | --- |
| WOTS-TW message to indexes | TVS-000072 has 545 arrays of 35 integers. The other two rows expect recovered public keys. | BIP L1397–1477, L1558–1599 |
| P2MR leaf and branch serialization | All eight hybrid rows expose script, leaf hash, 33-byte control block, Merkle root and output script. Each has one branch hash. Use the first four for complete valid transactions. | Node guide L30–75, L258–269 |
| Message digests and indexes | TVS-000069 has 15 full digests and 12 reduction-only rows. TVS-000073 adds 22 digest and FORS index expectations. TVS-000071 has 36 stateful digest values. | BIP L1151–1223, L2783–2821, L3244–3342 |
| Address serialization and hash outputs | Five sets contain 337 complete address fields, including 270 in the layers of TVS-000069. TVS-000054 has 22 SHA-256 digests. TVS-000060 has 512 PRF and 256 F rows. | BIP L656–851, L852–877, L950–971, L1050–1076 |

The final two tables give the file and operation counts for every in-scope TVS. Positions in JSON arrays, JSONL files and KAT files start at 1. TVS numbers in prose may omit leading zeros. A TVS row number without a filename refers to `vectors.jsonl`.

## Source key

A pin suffix in the index expands to `PIN-<baseline>-<suffix>` in `baseline/<baseline>/`. The review snapshot pins the TVS data itself. The pin column identifies the sources cited by the accompanying TVS record. A source citation alone does not establish that an implementation was run.

| Baseline and suffix | Commit | Relevant text or data |
| --- | --- | --- |
| R4 bip | `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de` | `bip-XXXX.md` (BIP), `bip-XXXX/docs/state.md` |
| R4 bip-src, bip-impl, bip-vectors | `aba7b302fbd97059a52f06c3feb2acde9d3f56e0` | `SHRINCS.md`, `docs/state.md`, `vectors/*.csv.fp` |
| R1 bip, bip-impl, bip-vectors | `4a01ad55578d83931ffa4b29f6a8931691725a12` | `SHRINCS.md`, `docs/state.md`, `vectors/*.csv.fp` |
| R1 and R4 net-node | `d8b78453361927175ce9c3c4465bd9294659f26a` | `doc/p2mr-pqc.md` (node guide), `src/test/data/` |
| R1 and R4 net-wallet | `88a2202a87c4cce92db474c5c0c4997ada2d4cab` | `crates/p521/README.md`, `crates/shrincs/README.md`, two JSON copies |
| R4 net-miniscript | `5365f5e14b8cd98ed564e226441faf93ed03565c` | Descriptor examples in the root `README.md` at this commit |
| R4 libshrincs | `e33b4a62a686330f68b043e1c75ff70deeb8db71` | WOTS+C KAT, original version |
| R4 libshrincs-hgrind | `db679c5747bb63d21c9f4e6859b92b4729a0b672` | WOTS+C KAT, updated padding |
| R4 libshrincs-full | `8d3798fe60f03e12ad71669e55e1e993d7737029` | Three KAT files at the commit, outside its manifest's individual path list |

### Reading the evidence

* **Direct** means the file gives an expected function value, field, classification or error. A Boolean for a complete verifier gives only indirect evidence for its internal calls. A fixture's inputs and observed implementation outputs are separate from its expected fields.
* **No direct vector** means no standalone expected result was identified for that clause in these files. It says nothing about unexamined tests or unpublished data. A helper may be used inside many final signatures.
* The R4 BIP, R4 source and R1 source have the same 47 function declaration names at the same lines in L393–3342, including the alternative index routine. Line references below apply to these declarations across all three texts. The texts are distinct revisions. BIP L3367–3376 describes the reference and the state of the vector suite.
* The files `vectors/keygen.csv.fp` and `vectors/signatures_valid.csv.fp` at both drafting commits give matching SHA-256 fingerprints across versions. The CSVs are generated and absent from those trees. Their sizes cannot be read from fingerprints. TVS 21–24 contain separate examples and reports. The wallet SHRINCS README L43–55 describes regeneration and properties.
* The project-only scope excludes third-party and EXT pins, including the external analysis in `PIN-R4-anthropic-000011`, the Hashstone BIP pin and TVS-000075. The latter is the only excluded TVS manifest. No conclusions about their vector coverage are implied.

## Node and wallet fixtures

The four node JSON files below contain **265 cases** in total. The wallet paths `crates/p521/tests/vectors.json` and `tests/data/p2mr_hybrid_secp256k1_vectors.json` have the same Git blobs as the corresponding node files. Counting both paths would duplicate 72 cases.

| File under node `src/test/data/` | Cases | Published expectations | Git blob |
| --- | ---: | --- | --- |
| `shrincs_vectors.json` | 41 | 29 true, 12 false | `29175c1f53f024838b0aced093c51f31e63813f2` |
| `p521_schnorr_vectors.json` | 64 | 34 true, 30 false | `b7e2538f9e42af02f2ecfc4106abf69eb37e7239` |
| `p2mr_script_vectors.json` | 152 | 46 null consensus errors, 35 null standard errors | `4e357b50574dc2e5c053ace195c1c0aa7d616b5c` |
| `p2mr_hybrid_secp256k1_vectors.json` | 8 | 4 null errors, 4 named errors | `8edc966210718e40727c6b632dbd650adea97970` |

### How to count overlapping sources

* **SHRINCS.** TVS 25 rows 2–42 point to node array indexes 0–40. All 41 match on public key, message, context, comment and decision. The `sig` field here is a reference. Load the signature from the node file. For all 41 cases the four SHA-256 fields match the decoded node inputs individually. TVS 8's `published-results.json` has the same 41 decisions in one-based order. Its four main JSONL examples are separate.
* **P-521.** The 64 node, 80 TVS 47 and 96 TVS 68 entries give 233 distinct triples of decoded public key, message and signature. TVS 68 shares one with the node and six with TVS 47. The node and TVS 47 share none. Preserve each source's expected fields when reusing an input.
* **CSV reports.** In TVS 21 and 22 each `published-results.jsonl` cites rows 1–6 of its respective CSV. All twelve `csv_sha256` values match the corresponding fingerprint text in both source revisions. This checks the references only. The reported signature lengths in TVS 22 are 548, 580, 612, 5777, 1579 and 4619 bytes in order.

### SHRINCS verification

Every row supplies hex `pubkey`, `msg`, `ctx`, `sig` and a Boolean `valid` for `shrincs_verify` (BIP L3244–3342). Comments identify the following groups. This file gives no separate outputs for intermediate hashes, key generation, leaf selection or signing.

| Rows | Clauses exercised |
| --- | --- |
| 1–6, 10–14, 16–21, 25–28, 37 | Stateful dispatch across tree shapes, FXMSS reconstruction L2196–2308, L2453–2511 |
| 7–9, 15, 22–24 | Stateless dispatch and SLH-DSA verification L2879–2925 |
| 29–31, 33–35 | Message and context binding on both paths L2965–2973, L3244–3342 |
| 32, 36, 38–41 | Indicator, leaf index and all-zero signatures L3244–3342 |

### P-521 Schnorr verification

Each row supplies hex `pubkey`, `msg`, `sig` and Boolean `valid`. The node guide L167–182 and wallet P-521 README L8–14, L26–27 specify the format and verification interface. TVS 47 and 68 also target this interface. The JSON file gives no independent expected tagged hash, intermediate point or signer output.

| Rows | Node guide |
| --- | --- |
| 1–34 | Successful verification, including empty, 32-byte and 200-byte messages L167–178 |
| 35–44 | Message and signature binding L173–178 |
| 45–47, 64 | Key and point checks, parity and infinity L170–178 |
| 48–53 | Encoded scalar and coordinate values L169–178 |
| 54–58 | Signature and public key lengths L169–174 |
| 59–63 | Public key representation and curve membership L170–175 |

### P2MR script validation

Each element contains `tx`, `prevout`, `ecc`, a comment and two expected error fields. Compare `error` and `standard_error` separately. Both are null in 35 rows. Only the first is null in rows 71–73, 79, 91, 128–129, 133–134 and 141–142. Both have errors in 106 rows. The primary clauses below follow the comments. The policy comparison also refers to L212–220 throughout.

| Rows | Node guide |
| --- | --- |
| 1–6 | Stateful, stateless, hash types and annex L46–51, L101–111 |
| 7–23 | Single-scheme key, message binding, signature framing and empty signatures L90–111, L132–136 |
| 24–36 | Two-scheme key, component order and hash type L101–117, L124–136 |
| 37–67 | Three-scheme key, signature format, key sizes and component checks L83–107, L118–140 |
| 68–70, 74–78 | Threshold scripts and mixed keys L71–75, L79–99, L124–136 |
| 71–73, 79–85 | Unknown, empty and incorrectly sized keys L79–99 |
| 86–91 | Element and push sizes, script opcodes L71–75, L138–140 |
| 92–104 | ECC single key, thresholds, signature lengths and hash types L142–160, L167–178 |
| 105–127 | ECC hybrid key, message order, signature sizes and thresholds L71–75, L142–160 |
| 128–140 | ECC key dispatch, empty signatures, stack and policy sizes L142–160, L212–217 |
| 141–142 | Undefined leaf versions L60–69 |
| 143–152 | Control bit, branch lengths and script commitment L41–56 |

### P2MR hybrid serialization

The JSON object has a `vectors` array. The leaf, root and transaction fields in the opening table apply to all eight cases. `prevouts`, `input_index`, `unsigned_tx`, `hash_type`, `key_version`, `sighash`, component messages and signatures, assembled signature, witness, transaction and `error` allow separate comparisons. Use the negative rows' fields to describe the supplied spend. Their final expected errors determine acceptance.

| Rows | Node guide |
| --- | --- |
| 1–2 | PQC 0xc2, type 0x07, two explicit hash types L101–107, L118–140 |
| 3–4 | ECC 0xc4, 98-byte key, default and explicit hash types L142–160 |
| 5–6 | PQC component message binding and error order L118–130 |
| 7–8 | ECC component message and key version L149–159 |

The following byte counts come from the supplied hex fields. In all eight cases the control block is 33 bytes and the secp256k1 message is 32 bytes. A dash means the field is absent. The key version column reads the fixture's `key_version` field. Row 8's comment separately describes the value used to sign.

| Row | Public key / leaf script | Hash type / key version | P-521 message | SHRINCS message | SHRINCS signature | Assembled signature |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| 1 | 147 / 150 | 1 / 7 | 96 | 228 | 548 | 745 |
| 2 | 147 / 150 | 131 / 7 | 96 | 228 | 564 | 761 |
| 3 | 98 / 101 | 0 / 6 | 96 | — | — | 196 |
| 4 | 98 / 101 | 1 / 6 | 96 | — | — | 197 |
| 5 | 147 / 150 | 1 / 7 | 32 | 228 | 580 | 777 |
| 6 | 147 / 150 | 1 / 7 | 96 | 164 | 596 | 793 |
| 7 | 98 / 101 | 0 / 6 | 32 | — | — | 196 |
| 8 | 98 / 101 | 0 / 6 | 96 | — | — | 196 |

**Coverage limits.** The node guide L187–192 publishes one expected Tripwire coordinate for index 0. None of the four JSON files supplies an address string for L37–39, a multi-block Tripwire activation and rollback trace for L196–210, or a full mempool history. TVS 52 and 82 include disabled-ECC results, and TVS 61 covers regtest decisions. These are individual spend checks. Single-leaf behavior L57–59 has separate TVS 82 coverage. The eight hybrid cases have no multi-level branch example. The node guide L271–299 identifies its SHRINCS draft as `f6ec72bce483`. The wallet SHRINCS README L43–46 identifies `ab78e53`. The BIP lines above map the corresponding operations across versions. The node fixtures belong to the pinned P2MR rules. They should not be attributed to the separate CHECKSIGMUX draft.

### Wallet and descriptor examples

The two crate READMEs give three worked cases outside the JSON totals. These are assertions printed in the documentation. No example was executed.

| Source | Inputs and expected result | Coverage limit |
| --- | --- | --- |
| Wallet `crates/shrincs/README.md` L16–33 | One 48-byte seed filled with byte 7, unbalanced depth 8, empty context and ASCII `message`. Counter 0 gives 548 bytes. An absent counter gives 5777 bytes. Both verify. | Two lengths and two decisions for BIP L3022–3342. No expected key or signature bytes. |
| Wallet `crates/p521/README.md` L16–24 | A 32-byte seed filled with byte 7, ASCII `message` and 32 zero auxiliary bytes. Verification succeeds. | One round trip for node L167–182. No public key or signature bytes to compare independently. |

The wallet and miniscript root READMEs are present at the pinned commits but outside the manifests' individual path lists. Their blobs are `d89319482e1e87981b2cb73c62b968e21e11e854` and `98163f738c88d39fe6c41e67d73fa0f0a989cc30` respectively.

* Wallet L114–153 gives four symbolic `mr()` examples. Miniscript L36–69 gives three abbreviated examples, two script templates and five key formats. The eight hybrid rows expose key and script bytes for two formats. The script file covers the other key types and thresholds through spend decisions. No complete descriptor string paired with expected serialized output was identified in these files.
* Miniscript L71–85 and wallet L139–153 describe descriptor constraints, PSBT fields, signing and fee estimates. TVS 82 compares final wallet decisions on transactions. It supplies no serialized PSBT field map, fee estimate or descriptor plan. The two `tr()` examples in each of miniscript L91–126 and wallet L176–193 use a different key format. Keep those symbolic examples separate from the P2MR corpus.

## SHRINCS specification coverage

Numbers in this table identify TVS sets. Match a row by its function name or the selector in the evidence column. The KAT names refer to the files in the next section. A coverage entry names an observable result. No claim is made that every branch was reached.

| BIP lines | Algorithm or clause | Published evidence and limits |
| --- | --- | --- |
| 395–462, 482–570, 3002–3016 | Parameters, derived values, integer encoding and length limits | 2 and 27 constant rows, 36 integer and message budgets, 42 all 256 indicators. For 70 and 81 use each marker's `input.bip_line` for the precise clause, including performance tables outside the specification. Workload rows report counts. Some also supply partial inputs and outputs, detailed below. |
| 571–589 | `xor` | No standalone result identified. |
| 590–630 | `base_2b` | 2 and 27 width and entry conditions. Set 27 rows 6–22 give 17 expected arrays. Five WOTS+C KAT blocks per version. |
| 656–851 | ADRS encoding | 54, 62, 69, 71 and 74 give complete byte fields for eight of twelve types. See the address table below for selectors and uncovered clauses. |
| 852–877 | `sha256` | 54 gives 22 digest and padding checks. 60's generic `thash` rows cover lengths 0–512, with a message recipe. Generic lengths alone do not establish typed BIP coverage. |
| 884–949 | `T_sl`, `T_sf`, `T_k` | 54 gives one 560-byte type 1 hash with a mathematical output and a separate library limit flag, plus two 512-byte type 17 hashes. 74 has three `wots_c_t_sf` rows. WOTS+C KAT has `T_sf`. No isolated `T_k` result identified. |
| 950–993 | `F`, `H` | 60 has 256 WOTS+C F rows, 74 has six. 54 includes a 32-byte FXMSS `thash_h2` case. No separate typed H result identified for XMSS or FORS. |
| 994–1022 | `H_grind` | 54, 60 and 80 have 6, 16 and 1 labeled outputs. 50, 62, 71 and 74 also carry version-specific fields. Set 70 row 101 reports two digests with partial inputs. Read the eight-byte padding results for this BIP. |
| 1030–1142 | `hmac_sha256`, `PRF`, `PRF_msg_sl`, `PRF_msg_sf` | Direct PRF in WOTS+C KAT, 60 and 74. No isolated HMAC or message PRF result identified. The randomizer inside a signature alone does not establish a separate PRF expectation. |
| 1151–1223 | `H_msg_sl`, `H_msg_sf` | 69 has 15 `h_msg_sl_digest` values, 73 has 22 `h_msg_sl` values, 71 bridge has 36 `digest_hex` values. Each is a 32-byte hex field. Values in `ht` metadata in 83 are counted separately from expectations. |
| 1286–1372 | `wots_tw_chain_iter`, `wots_c_chain_iter` | 3 and 28 for TW, 4 and 32 for C. Each also has typed KAT cases. |
| 1397–1477 | `wots_tw_message_to_indexes` and `wots_tw_message_to_indexes_alt` | One example L1446–1475 starts from 32 indexes, gives checksum 260 and final digits 1, 0, 4. Set 72 supplies 545 distinct expected arrays for the common result. No separate intermediate trace for the alternative routine. |
| 1478–1599 | `wots_tw_pubkey_gen`, `wots_tw_sign`, `wots_tw_pubkey_from_sig` | Full SHRINCS KAT blocks 26–28. Also 3 for generation and recovery, 28 and 72 for recovery. |
| 1633–1707 | `wots_c_map_digest`, `wots_c_grind_to_constant_sum` | 80 gives two index arrays. Sets 5 and 29 cover grinding behavior. Set 50 gives 16 signing counters and separate simulated loop results. WOTS+C KAT covers both routines. |
| 1708–1845 | `wots_c_pubkey_gen`, `wots_c_sign`, `wots_c_pubkey_from_sig` | WOTS+C KAT and 50, 54, 60, 62, 71, 74, 80. For 71 the main file and ADRS sign/keygen rows concern WOTS+C. Its bridge uses full stateful verification. In 74 the shape and isolation rows supply keys and signatures, the tamper rows recovery results. |
| 1923–2065 | `xmss_node`, `xmss_sign`, `xmss_pubkey_from_sig` | 6 and 31 node, 9 and 30 signing, 10 and 34 recovery. 31 gives six explicit node byte strings. Set 69 rows 18–28 each give five 16-byte `expected.layers[].recovered_root` values within full verification. Full SHRINCS KAT block 33 gives recovery. A stated signature size alone gives no byte comparison. |
| 2085–2169 | `hypertree_sign`, `hypertree_verify` | 11 and 35 signing, 12, 20 and 33 verification. 69 gives layer indexes, 83 supplies layer metadata and final results. No isolated R4 hypertree signing byte string identified. |
| 2196–2320, 3090–3138 | Tree shapes and `shrincs_sf_leaf_select` | 18, 37, 80 and FXMSS KAT blocks 7–16. 37 has 323 batches with 2,234 expected entries. No independent custom-shape traversal result identified. |
| 2326–2511 | `fxmss_node`, `fxmss_sign`, `fxmss_pubkey_from_sig` | 13, 17, 40 and 44 node, 14 and 39 signing, 15, 20 and 38 recovery. In 44 two rows give node bytes. Full verification gives indirect evidence for recovery. |
| 2553–2757 | `fors_sk_gen`, `fors_node`, `fors_sign`, `fors_pubkey_from_sig` | Full SHRINCS KAT 29–32 for secret leaf, nodes and recovery. 16 and 41 node. 69 and 73 have 11 and 22 `fors_pubkey` fields respectively. 76 carries index metadata and final outcomes. No standalone `fors_sign` output identified. |
| 2783–2821 | `slh_dsa_digest_message` | 69 includes 12 precomputed digest reductions, four framed message cases and 11 complete verification cases. All 27 have tree and leaf fields. 73 adds FORS byte splits and tree and leaf indexes. |
| 2822–2925 | `slh_dsa_sign`, `slh_dsa_verify` | 19 and 20 include one context assertion each. Full SHRINCS KAT 15–19 and TVS 80 replay cases 10, 12 and 14 give raw verification results. No independent successful SLH-DSA signing result identified outside full signatures. |
| 2933–3016, 3022–3089 | `shrincs_keygen`, `shrincs_pubkey_from_seckey` | 1, 17, 21, 23, 26, 44, 55, 79, 80. Set 21 uses a secret-key digest. Sets 55, 79 and 80 have 8, 10 and 5 expected key pairs. Set 80 has two explicit public-key extractions. |
| 3139–3243 | `shrincs_sign` | 1, 19, 23, 24, 26, 43, 55, 59, 76, 79, 80, 83. Sets 55 and 79 give 19 and 33 complete expected signatures. Sets 59, 76 and 83 use match flags. |
| 3244–3342 | `shrincs_verify` | Node JSON and TVS verify rows. 7 covers index widths, 42 length only, 49 and 67 stateful framing, 69 and 73 stateless fields, 71 and 74 stateful bridges, 76 FORS and 83 hypertree. 67 separates header and final decisions. |

The arithmetic, repetition, slicing and shift helpers in L520–570 are used throughout. Set 36 isolates unsigned encoding. No standalone vectors were identified for the other general-purpose operations in this section. The advice on signing fallibility and computation faults in L3343–3366 has no independent end-to-end operational trace in the catalog.

### Stateful verification coverage

Of 546 outer inputs with a stateful indicator, 521 meet the context and key requirements. At L3301–3320 the size range excludes 13 more, the index bound 49 and the exact length 35. The remaining **424 inputs** have 329 true and 95 false labels across 35 depths and all eight index widths. TVS 42 provides a separate length lookup for every indicator. The Phase 2 map gives file lines for each group.

At L3324–3328 those 424 rows represent **393 distinct digest inputs**. TVS 71 `-bridge` gives 36 E.digest_hex expectations. Eight other rows share all six arguments with four of those expectations. TVS 50 gives I.h_msg_sf_digest metadata on five complete inputs and one length case. The remaining 375 complete inputs have no matching digest in those fields. Historical KATs add seven separate argument tuples with decisions only.

### Stateless verification coverage

Of 295 outer inputs with indicator 255, two exceed the context limit. That leaves **293 distinct raw inputs** at L3298. Of these, 18 have other lengths and **275** supply all 5,776 bytes at L2910–2915. The latter have 109 true and 166 false labels. The Phase 2 map indexes each group by file and line. The standalone TVS 20 raw example and historical KATs are separate.

Those 275 rows contain **133 distinct message-digest inputs** at L2917. TVS 69 and 73 give a full digest expectation on 33 rows and the same four arguments recur on another 29 rows in TVS 73. TVS 83 gives a full digest in metadata on 34 rows. TVS 76 gives a FORS digest in metadata on 26 rows and references those inputs on 92 more. For the remaining 61 rows this lookup found only the decision at this stage. Count expectations, metadata and references separately.

### Address fields by BIP type

The five R4 sets below contain **337 complete address fields in 88 rows, with 209 distinct byte strings**. The counts include both representations in the six shape comparison rows. They measure available fields, without judging whether the inputs meet a typed constructor's preconditions. For BIP L665–716 the type is the tenth byte, shown here in decimal. Count only complete 22-byte hex values inside `expected`. Count 10-byte prefixes separately.

| Type | BIP lines and name | Fields | Distinct | TVS and one-based rows |
| ---: | --- | ---: | ---: | --- |
| 0 | L753–759 `WotsTwHash` | 1 | 1 | 54 row 20 |
| 1 | L769–772 `WotsTwPk` | 135 | 83 | 69 rows 2–28, five `layers[].wots_tw_pk_adrs` each |
| 2 | L775–779 `XmssTree` | 135 | 65 | 69 rows 2–28, five `layers[].xmss_root_adrs` each |
| 3 | L782–788 `ForsTree` | 0 | 0 | No direct field |
| 4 | L791–794 `ForsRoots` | 0 | 0 | No direct field |
| 5 | L762–766 `WotsTwPrf` | 0 | 0 | No direct field |
| 6 | L797–801 `ForsPrf` | 0 | 0 | No direct field |
| 16 | L804–808 `WotsCHash` | 24 | 24 | 54 rows 11–16, 71 rows 31 and 35–50, 74 row 32 |
| 17 | L823–825 `WotsCPk` | 3 | 3 | 54 row 17, 71 row 33, 74 row 33 |
| 18 | L833–835 `FxmssTree` | 1 | 1 | 54 row 19 |
| 21 | L811–820 `WotsCPrf` | 36 | 30 | 54 rows 1–10 and 21–26, 62 rows 18–29, 71 row 32, 74 row 34 |
| 22 | L828–830 `WotsCGrind` | 2 | 2 | 54 row 18, 71 row 34 |

Use `vectors-adrs.jsonl` for 71 and 74 in this table. Set 71 uses `adrs_hex`, set 74 uses `adrs`. Set 54 uses `adrs` in rows 1–20 and both `raw_adrs_u8_shape` and `bool_coerced_adrs` in rows 21–26. Set 62 has `adrs_prf_hex` plus `adrs_grind_prefix10_hex` in each of its last twelve rows. Set 74 row 35 has `adrs_prefix10`. Those 13 prefixes cover only the leading fields. For set 69 retain the layer number 0–4 alongside the JSONL position.

### State guidance and integration scope

The two state guide paths in the source key give an offloading example L100–110 with symbolic hashes and a packing example L112–127 with 32 counters per packet, 2^32 keys and 27 hashes. There is no concrete old/new root pair there. Leaf-selection vectors and the four consumption cases below do not demonstrate durable storage, restart or offloading behavior (state guide L27–99 and L129–196, wallet SHRINCS README L35–41).

At both source revisions `leaf-version-0xC2.mediawiki` and `schnorr-bip340.mediawiki` contain just a relocation notice. The separate integration draft `PIN-R4-csm` at `81bcdb2182341e15ad38089888eac635d4da228413d8a03e904558b90e5d54b6` has no published integration vectors in `leaf-version-0xc2.mediawiki` L287–294. Its companion `schnorr-bip340.mediawiki` L26–36 and L49–51 refers to existing BIP 340 checks for one step and leaves integration vectors pending. No node P2MR case is counted toward that draft.

## Known-answer test files

These files use blank-line-separated text blocks under `test/spec/vectors/`. Count each `function` and its matching `output` once. Byte strings use hex. Decimal integers, lists, optional values and composite results depend on the function.

| Pin suffix | File | Blocks | Blob |
| --- | --- | ---: | --- |
| libshrincs and libshrincs-full | `wots_c.kat` | 37 in each, identical blob | `b082d3a07d192cf5344adde03c5fe049c37ab0ed` |
| libshrincs-hgrind | `wots_c.kat` | 37 | `3c579fbde5bbab5c4477b827ad0aeea3805ef18b` |
| libshrincs-full | `fxmss.kat` | 24 | `f5331fef8a95ad7a7d7aae534e55892aa1315f56` |
| libshrincs-full | `shrincs.kat` | 33 | `2806c3ffb9defb77ea43a3f8112da75e649baad4` |

* **WOTS+C** has the same block ordering in both versions. Blocks 1–5 give base conversion. Blocks 6–21 and 22–37 each give F, PRF, T_sf, three H_grind, three chain, one grind-to-sum, two map, one key generation, one signing and two recovery cases in that order. The headers name revisions `86cfca6` and `f6ec72b`. The padding change is documented in the hgrind pin. Keep those versions separate even when inputs repeat.
* **FXMSS** blocks 1–6 check stateful verification, 7–16 leaf selection, 17–20 consumption at exhaustion, 21–23 signing refusals and 24 public key extraction. Consumption is a wrapper operation. Do not equate exhausted-state wrapper results with full SHRINCS dispatch.
* **Full SHRINCS** blocks 1–14 check complete verification, 15–19 raw SLH-DSA verification, 20–22 TW indexes, 23–25 TW chains, 26–28 TW key generation, signing and recovery, 29–32 FORS secret leaf, two nodes and recovery, and 33 XMSS recovery. Both full-branch files name the historical source `4fe68e3`. Preserve that provenance separately from the review baseline.

### Reading the 131 historical blocks

The five pinned paths contain 168 blocks. Counting the shared WOTS+C blob once leaves 131 blocks in four blobs. This counts file positions, including repeated inputs. Use the blob and one-based block number together. In each block, skip comment lines, split fields at the first ` = ` and read `function` first and `output` last. Decode hex before measuring byte lengths. The literal `empty` represents zero bytes, `none` represents an absent value and a verifier's `0` represents false.

| File | Blocks | How to read `output` |
| --- | --- | --- |
| Both WOTS+C versions | 1–5 | Space-separated decimal lists. The ordered pairs of bit width and element count are (4, 32), (13, 2), (1, 24), (8, 4) and (7, 5). |
| Both WOTS+C versions | 6–14, 18, 20, 22–30, 34, 36 | Each holds 16 bytes. |
| Both WOTS+C versions | 15–17, 31–33 | Each group gives a decimal counter and 32 indexes separated by ` : `, then a 32-index list alone, then `none`. |
| Both WOTS+C versions | 19, 21, 35, 37 | Blocks 19 and 35 hold 514-byte signatures. Blocks 21 and 37 return `none` for recovery. |
| FXMSS | 1–6 | Blocks 1–3 give `1` and 4–6 give `0`. |
| FXMSS | 7–16 | Six decimal `index : height` pairs. Blocks 9, 12, 14 and 16 give `none`. Block 15 includes a 64-bit index, so retain integer precision. |
| FXMSS | 17–24 | Blocks 17–20 give `none : index : height`. Keep the two numeric fields. Blocks 21–23 give only `none`. Block 24 holds 48 bytes. |
| SHRINCS | 1–19 | Blocks 1, 2 and 15 give `1`. The other 16 give `0`. The optional field `slh_dsa_case` links full cases 2, 10, 11 and 12 to raw cases 15, 16, 17 and 18 respectively. |
| SHRINCS | 20–33 | Blocks 20–22 each give 35 decimal indexes. Block 27 holds a 560-byte signature. Blocks 23–26 and 28–33 each hold 16 bytes. |

The two WOTS+C files have identical ordered input fields and values at 31 of 37 positions. Keep the inputs from the selected blob for blocks 16, 20, 21, 32, 36 and 37. The FXMSS and SHRINCS headers at L2–4 both identify the same historical CSV fingerprints. Their `keygen.csv` fingerprint matches both source pins' `.fp` files. For `signatures_valid.csv`, the headers identify the historical file by prefix `193d8f08` and the R1 and R4 source pins identify theirs by `d63891b6`. Use the historical CSV row numbers only within that revision.

### Historical inputs shared with the cross-tests

The 14 full and six stateful verification blocks supply **17 additional four-field inputs** beyond the 847 complete TVS inputs. Compare decoded message, signature, context and public key together. Only `shrincs.kat` block 2 matches a TVS tuple (TVS 24 line 14). Within the historical files, `fxmss.kat` blocks 1 and 6 repeat the inputs of `shrincs.kat` blocks 1 and 4 under a different operation. This gives 864 distinct inputs across the sources. The TVS counts below exclude historical blocks.

For intermediate values, `shrincs.kat` block 22 supplies the indexes for 28, which supplies the WOTS+TW leaf for 33. Block 32 gives a standalone FORS recovery result at BIP L2721–2753. The two distinct `wots_c.kat` files add eight recovery inputs beyond the 53 signature fields on 50 TVS rows. The Phase 2 map lists the corresponding block numbers, lines and fields.

## Cross-test index

Each directory is `crosstest/vectors/TVS-NNNNNN/` at the review commit. Each record is in the adjacent `TVS-NNNNNN.md`. The table lists every `vectors*.jsonl` file by filename. All rows declare `shrincs-vector/1`. Every row has exactly one of `op`, `function` and `kind`. Grouping by that field and the filename gives the selectors below. Counts include shared keys and file fingerprints. Across both baselines the expected values comprise 5,119 objects, 885 lists, 746 strings and 221 Booleans. Some strings describe an expected length or precondition in prose.

### Selecting comparison fields

| Baseline | Object | List | String | Boolean | Shared key |
| --- | ---: | ---: | ---: | ---: | ---: |
| R1 | 409 | 340 | 744 | 221 | 54 |
| R4 | 4,710 | 545 | 2 | 0 | 2 |

In R4 the top-level lists and strings all belong to TVS 72. In R1 the lists are split between TVS 27 and 37. The Boolean results are 99 true and 122 false. Many R1 strings describe a property. A length alone cannot establish equal bytes.

| R1 source | Published comparison | BIP lines |
| --- | --- | --- |
| 1 row 12 | `signature` holds 548 bytes. The other four sign records have an error, a result description or notes. | 3139–3243 |
| 28 row 25, 32 rows 16–22 | Prose includes one 16-byte WOTS-TW public key and seven WOTS+C chain outputs. Two of the latter describe an unchanged node. | 1558–1599, 1332–1372 |
| 31 rows 21–26, 34 rows 17–19, 38 rows 16–17 | Six XMSS `output_hex` values, three prose comparisons to one XMSS root and two FXMSS roots in prose. | 1923–1970, 2017–2065, 2453–2511 |
| 36 | Twelve `hex` values across widths 1, 2, 4 and 8, eight nulls and 25 budget objects. | 494–518, 536–558, 3002–3016 |
| 37 | Match each `state_ctr` array by position. The 2,234 entries comprise 1,271 pairs, 955 nulls and eight labels for shape or depth conditions. | 2196–2308, 3090–3138 |
| 42 | Each of 256 indicators has four `length_matches` flags aligned with the supplied lengths. Of 1,024 flags, 256 are true. | 436–437, 3300–3320 |
| 43, 44 | Set 43 has 15 length fields, ten with indicators, 12 errors and five exceptions. Set 44 rows 23–30 give key pairs and 34–35 give nodes. | 3139–3243, 3022–3071, 2326–2385 |

For R4 WOTS+C signing (BIP L1750–1801), the table below locates 283 complete 514-byte fields for the eight-byte padding version. For sets with alternate versions keep the source field name in the comparison record. The per-row signatures can repeat across sets.

| TVS | File | Field below `expected` | Count |
| --- | --- | --- | ---: |
| 50 | `vectors.jsonl` | `signature_8byte` | 16 |
| 54 | `vectors.jsonl` | `signature_pad8` | 7 |
| 60 | `vectors.jsonl` | `signature` | 40 |
| 62 | `vectors.jsonl` | `signature` and `signature_8b` | 3 + 12 |
| 71 | `vectors.jsonl`, `vectors-adrs.jsonl` | `hgrind8.signature` | 72 + 30 |
| 74 | `vectors.jsonl`, `vectors-adrs.jsonl` | `sig_8b` | 72 + 31 |

For verification, these paired counts show how many expectations can be compared separately in the same row. The columns count Boolean pairs in the displayed field order.

| R4 TVS | First / second | Both true | True / false | False / true | Both false |
| --- | --- | ---: | ---: | ---: | ---: |
| 47 | `pubkey_valid` / `valid` | 16 | 59 | 0 | 5 |
| 50 recovery rows only | `recover_8byte_ok` / `matches_true_pk_8byte` | 3 | 3 | 0 | 8 |
| 68 | `pubkey_valid` / `valid` | 17 | 65 | 0 | 14 |
| 67 | `validate_outer_header` / `verify` | 18 | 10 | 0 | 11 |
| 52 | `consensus_valid` / `standard_valid` | 21 | 8 | 0 | 49 |
| 61 | `consensus_valid` / `standard` | 45 | 1,059 | 0 | 560 |
| 82 | `block_valid` / `mempool_allowed` | 7 | 14 | 0 | 35 |

### R1 reference outputs beyond the expected fields

The following selectors start at `observed.r1_reference`. They locate published implementation results even where `expected` gives only prose. Count a field only at the indicated level. Nested `without_entry_assertions` results describe a different run. Keep the row's entry conditions and its original expectation alongside the observation.

| BIP lines | TVS and field | Decoded observations |
| --- | --- | --- |
| 1286–1372, 1478–1516, 1558–1599 | 3, 28 and 4, 32 · `hex` | WOTS-TW has 8 + 11 chain results, one generated key and 2 + 2 recovered keys of 16 bytes. WOTS+C has 10 + 10 chain results of 16 bytes. Separately, 28 row 16 and 32 row 14 have 15 bytes each. |
| 1923–2065 | 6, 10 · `hex` and 31, 34 · `output_hex` | XMSS has 4 + 10 nodes and 10 + 12 recovered roots of 16 bytes. For signing, 9 rows 8–12 use `hex` and 30 rows 10–18 use `result`, all 704 bytes. |
| 2085–2169 | 11 rows 10–11 · `hex` and 35 rows 13–18 · `prefix_hex`, `sha256` | Two 3,520-byte hypertree signatures in 11. The six records in 35 each give a 16-byte prefix and a 32-byte digest. |
| 2326–2511 | 13, 17, 40 · `hex` and 44 · `node` | 18 + 1 + 13 + 2 FXMSS nodes. Sets 15, 20 and 38 give 11 + 1 + 6 recovered keys in `hex`. All are 16 bytes. |
| 2386–2452 | 14 rows 1–7 and 33, 39 rows 24–34 · `hex` | 19 FXMSS signatures. Sizes are 530 bytes (12), 546 (1), 562 (5) and 4,594 (1). Set 39 also has 11 `recovered_root` fields. |
| 2553–2757 | 16 · `hex` | Ten 16-byte FORS nodes. |
| 3139–3243 | 19 and 26 · `hex`, 23 and 43 · `signature` | 12 + 12 + 18 + 15 full signatures, 50 distinct byte strings in these 57 fields. Each row retains its own context. |

The 12 signatures in 19 and 11 in 39 each reproduce the adjacent `sha256` when hashed as decoded bytes. This checks file consistency only. In 26 the four key rows each have 27 entries in `r1_keygen_trace.entry_assertions`. The 26 non-key IDs each occur once in `entry-assertions.jsonl`, including one empty map.

### Matching R4 BIP markers and workload records

TVS 70 rows 1–78 and TVS 81 rows 1–78 describe **the same 78 occurrences** on 68 lines, with 66 distinct names. In both R4 texts the ordered `CONST START` and `CONST END` pairs match the row index, line, name and printed string. Use `input.marker_index` for the join. The name fields are `input.marker_name` in 70 and `input.name` in 81. Read `expected.printed_value` and `expected.printed` respectively. A printed string preserves rounding and formatting.

| Rows in both files | BIP lines | Subject |
| --- | --- | --- |
| 1–5 | 41, 87–88 | Comparison ratios and sizes |
| 6–28 | 114–115, 138–145, 160–168 | Verification, key generation and signing workloads |
| 29–45 | 185–189, 283, 294–296, 351–353, 382–385 | Rationale and resource estimates |
| 46–55 | 403–407, 416–420 | Stateful and stateless parameters |
| 56–76 | 432–437, 445–458, 460 | Derived constants |
| 77–78 | 1620, 1702 | WOTS+C estimates |

In 81, the 26 compression records have `expected.instrumented_shrincs_py.execution_mode`. The labels describe 16 direct measurements, three component measurements with verification, two endpoint measurements, one all-32-leaf measurement and four recurrences (rows 18–19 and 27–28). The recurrences describe depths 16 and 20 using measurements through depth 12.

TVS 70 continues with 18 workload records and six controls. Row 85 gives one 16-byte `expected.sl_root_hex` for the top XMSS tree. Rows 86–91 give six 16-byte `expected.sf_root_hex` values for UXMSS depths 31 and 255 and BXMSS depths 5, 8, 10 and 12 in order (BIP L3022–3071). The rows omit seed bytes. Row 101 gives `expected.digest_libshrincs_main_4b` and `expected.digest_r4_8b` at counter zero, each 16 bytes. Its input lacks the complete hash arguments. These nine fields alone cannot support a standalone replay.

### Resolving shared inputs

Index the 56 `kind: key` rows by TVS number and `key` in that set's `vectors.jsonl`. Across all 96 files, **221 operation rows** carry a top-level `key` or an `input.key`. Of these, 152 name a shared row, 33 label inline inputs and 36 cite CSV rows. In 147 of the 152 shared references the inline key bytes equal those in the named row. The remaining five are TVS 1 signing cases. Keep the inline input whenever present, including empty strings. Equality of bytes alone does not establish a reference.

| TVS | Rows with a key label | How to read the input |
| --- | ---: | --- |
| R1 · 1 | 5 | Signing rows 11–12 and 41–43 refer to row 1 by `input.key`. All 30 verification rows supply only an inline `input.pubkey` for the key. Of these, 28 match one of rows 1–8. Rows 36 and 37 have 47 and 49 bytes respectively. Keygen rows 44–48 supply their own seed and structure. |
| R1 · 7 | 61 | Verification rows 43–103 use `input.key` and `input.pubkey`. All 42 shared rows are referenced at least once. |
| R1 · 8, 19 | 4 + 27 | Neither file has a shared row. In 8 each label equals the case ID and the public key is inline. In 19 the signing rows include `input.seckey`. |
| R1 · 23 | 30 | The 18 sign-and-verify and 12 spend cases name `keygen.csv` rows 1–6. Match both row number and tag to JSONL rows 2–7. The 48 separate verification cases link via `input.signature_of` to the 18 full signing IDs. Their `input.pubkey` values describe edits to CSV data. |
| R1 · 24 | 6 | Spend rows 26–31 cite `signatures_valid.csv` rows 1–6 respectively. Each CSV row also has four JSONL cases in rows 2–25. The first JSONL row in both 23 and 24 identifies the file fingerprint. |
| R1 · 26 | 23 | Eleven signing and ten verification cases refer to shared rows 1–4. Signing rows 28–29 use labels for inline inputs of 83 and 0 bytes. Verification rows 19–20 have no label and supply public keys equal to rows 1 and 3 respectively. |
| R4 · 69 | 11 | Rows 18–28 refer to row 1 by `input.key`. Rows 14–17 instead supply `pk_seed`, `sl_root` and `sf_root` separately. Preserve each row's components. |
| R4 · 73 | 54 | All four files use top-level `key` to name row 1 of the main file. The 12 main and 10 boundary cases each include the public key. Both 16-row mutation files also include it and refer to main row 2 by `base_vector_id`. |

For TVS 26, prefix `input.of` with `TVS-000026/` to recover the signing ID. Verification rows 12–18 link in order to signing rows 5–11, and 22, 24 and 26 link to 21, 23 and 25. In all ten pairs the key label, message and context agree, and `input.signature` equals the signing row's `observed.r1_reference.hex`. These links identify reused data. They add no independent signature outputs.

### Linking cases across files

Build the case index before reading references. All 6,971 rows with an `expected` field have distinct `id` strings. Preserve the strings as published. TVS 8, 36, 37 and 42 use 628 IDs without a `TVS-NNNNNN/` prefix. The 56 shared key rows have no case ID.

The seven fields below link **221 rows to 69 distinct cases** within their respective sets. Of these links, 143 cross files. Count each direction of a reciprocal pair once. The count of 221 rows with key labels in the preceding section is a separate total. Only 42 rows occur in both counts, ten in TVS 26 and 32 in TVS 73.

| TVS | Field | Links | Distinct cases cited | How to resolve the link |
| --- | --- | ---: | ---: | --- |
| R1 · 23 | `input.signature_of` | 48 | 18 | Look up the full signing ID. Twelve IDs occur three times each and six occur twice each. |
| R1 · 26 | `input.of` | 10 | 10 | Add the set prefix as described above. All ten links are within the main file. |
| R4 · 73 | `base_vector_id` | 32 | 1 | Both mutation files cite main row 2. |
| R4 · 74 | `input.partner_id` | 12 | 12 | Rows 1–12 of `vectors-adrs.jsonl` form six adjacent reciprocal pairs. Each `expected.partner_pk` equals its partner's `expected.pk`. |
| R4 · 76 | `fors.base_id` | 92 | 21 | The six `vectors-neg-*` files cite eight main rows 53 times and all 13 rows of `vectors-pos-2.jsonl` 39 times. Both fixed files and the swap file cite only main row 1. |
| R4 · 79 | `input.base_vector` | 7 | 6 | Rows 52–58 cite rows 24, 31, 15, 20, 29, 41 and 31 in order. |
| R4 · 83 | `ht.base_id` | 20 | 1 | Main row 19 and every row of `vectors-2.jsonl` cite main row 3. |

Three related formats need separate handling.

* **TVS 71** groups rows 1–10 of `vectors-adrs.jsonl` by five `pair` labels. Each `expected.distinct_from_peer_pubkey` contains the other row's `expected.pubkey`.
* **TVS 74** names cases in prose in `vectors-bridge.jsonl`. The last word of `purpose` in rows 37–64 identifies one of rows 2, 9, 16, 27 and 36 in that file. Keep these 28 citations separate from the structured partner links.
* **TVS 79** uses 12 local `input.key_ref` labels in 37 rows. For rows 13–45 and 50–51, the inline public key, secret key and structure match a unique keygen row in 1–10. In particular, `uxmss_d8` maps to row 3, whose ID ends in `uxmss-d8-default`. Rows 48–49 supply inline inputs. The corresponding depth-zero keygen rows 46–47 provide only `ok` and `error` in their expectations.

### Reading mixed sets

* In R1, `key` is a shared input. Sets 1, 7 and 26 have 8, 42 and 4 such rows. Sets 69 and 73 each have one in R4. In 23–25, `fingerprint` describes a file. Generic keygen, sign and verify refer to BIP L3022–3342 except in 71 as described above. The R1 0xc2 spend rows refer to node L77–136. The entry-condition sets also use BIP L482–519. BIP L512–518 assigns entry preconditions to callers. An out-of-domain assertion example alone cannot establish a required runtime error. Sets 36, 37 and 42 label observations by inspection.
* For 47 and 68, use node L167–178 and wallet P-521 README L8–14 for all verification rows. All 176 rows distinguish `pubkey_valid` from `valid`. Their class names describe the inputs. A final decision alone does not isolate a particular intermediate.
* In 52, rows 1–25 address control blocks (node L46–69), 26–48 stack and script limits (L71–75, L138–160), 49–66 hybrid thresholds (L71–136) and 67–78 stateful signatures (L109–111, BIP L1802–1845, L3244–3342). Each supplies a base64 transaction, input index and prevouts with several rule settings.
* In 61, the main file addresses leaf versions (node L60–69), opcode files L71–75, key-type files L79–99 and hash-type files L101–107. The inputs describe regtest parameters. Each expected object contains the consensus outcome, rule and standardness.
* In 82, rows 1–2 and 29–38 address policy (node L212–220), 3–7 positive paths (L77–160), 8–11 and 42–47 witness structure (L46–69), 12–28 and 39–41 key and signature processing (L77–178), 48–51 script and stack rules (L71–99, L138–160), and 52–56 disabled ECC and continuing PQC spends (L196–210). Each row separates block, mempool and wallet results.
* For 70 and 81, repeated markers are occurrences. A generated metric does not independently verify the algorithm that it describes. For 76 and 83, the `fors` and `ht` objects annotate cases. The expected fields contain verification and, where supplied, comparison flags.

### Supplemental results outside the row totals

| TVS | Relative file | What it adds |
| --- | --- | --- |
| 8 | `published-results.json` | 41 entries in `cases` for the node corpus, separate from the four JSONL examples |
| 21, 22 | `published-results.jsonl` in each | Six CSV comparison records per file, for key generation and signature verification respectively |
| 26 | `entry-assertions.jsonl` | 26 assertion reports for the non-key rows |
| 47 | `logs/int128.txt`, `logs/portable.txt`, `logs/python.txt`, `logs/rust.txt` | 80 output lines per file |
| 50 | `results.json` | Aggregate report and loop-bound checks for BIP L1669–1707 |
| 72 | `raw/node-out.txt`, `raw/wallet-out.txt` | 547 and 548 labeled output lines respectively. Join by ID. The node file labels 545 lines as transcribed. The wallet also includes the public-key generation anchor `pk-ff-anchor` (BIP L1478–1516). |
| 76, 83 | `results.tsv` in each | 118 and 38 result rows after their headers |
| 80 | `r4_replay-part1.kat`, `r4_replay-part2.kat` | 22 and 64 function/output blocks. Together they label 49 full SHRINCS verifications and 3 raw SLH-DSA verifications, 7 key generations, 2 extractions, 19 leaf selections, 1 signing, 2 WOTS+C key generations, 2 digest maps and 1 H_grind. Use KAT function labels for the replay and JSONL labels for the original records. |

### TVS 8 · R1 verification results

Use the node array for `published-results.json` and the four independent inputs for `vectors.jsonl`. Both files report `node`, `r1_reference` and `wallet` under `observed`. The two files encode their decisions differently.

| Source | How to match a case | Published decisions |
| --- | --- | --- |
| `published-results.json` | Join `cases[].row` to the one-based node position in the SHRINCS verification table above. The commit, path and blob in `corpus` identify that file. | Each of the three columns matches all 41 `expected` strings, with 29 `accepted` and 12 `rejected`. These map to node `valid` values of true and false. |
| `vectors.jsonl` | Use `id`. In file order the decoded message, context and signature lengths in bytes are (63, 0, 548), (64, 16, 580), (65, 1, 564) and (1, 16, 5777). The first three use BIP L3300–3333 and the fourth L3286–3298. | All four `expected` values and all 12 observations are Boolean true. None of the four public key, message, context and signature tuples occurs in the node array. |

All 41 `inputs_sha256` values match the SHA-256 of compact JSON containing only the node's original hex strings in key order `ctx`, `msg`, `pubkey`, `sig`. Encode as UTF-8 without whitespace or a trailing newline. This reproduces the combined fingerprints described in `TVS-000008.md` L52. TVS 25 instead hashes each decoded byte string separately. All 164 individual digests match. The report's `wallet_dependency_lock_sha256` matches the bytes of `harness/wallet-Cargo.lock`.

The 41 cases contain 35 distinct signatures. Node positions 7 and 33–35 share one signature, and positions 19 and 29–31 share another. In each group only the message or context varies. Keep all four input fields when counting cases. None of the 41 tuples occurs among the 792 inline outer verification rows in the Phase 2 map.

### TVS 21–24 · CSV references and known-answer files

The six lines of each `published-results.jsonl` file identify CSV rows by `source` and `csv_sha256`. TVS 21's six public key digests match TVS 23 lines 2–7. TVS 22's six signature digests, lengths and expectations match TVS 24 lines 2, 6, 10, 14, 18 and 22. Use the complete SHA-256 values to match decoded fields across revisions. The historical KAT and R1 CSV row numbers differ.

| Published bytes at libshrincs-full | Matching R1 fields | Complete outer verification cases |
| --- | --- | ---: |
| `fxmss.kat` L27 | Public key digest on TVS 23 line 2 and TVS 24 line 10. Only TVS 23 also supplies the relevant signatures, on lines 8, 12 and 16. | 11 on TVS 23 lines 8–18 |
| `shrincs.kat` L18–21 | TVS 24 lines 2, 6 and 14 share the public key digest. Line 14 matches the signature digest, message and context as well. Lines 16 and 17 describe the two variants of that case. | 3 on TVS 24 lines 14, 16 and 17 |

These 14 tuples are distinct from each other, the 792 inline tuples and the 41 node tuples. That gives **847 complete verification inputs** among the 921 outer rows. The Phase 2 map separates the 798 Boolean expectations from 49 observed decisions. Of the 74 remaining rows, 70 lack complete inputs in this lookup and four describe signing errors. The auxiliary reports add no rows to the 7,027 total.

### TVS 50 · R4 aggregate and per-row results

The four `verified_blobs` entries in `results.json` match their R4 pin manifests. Its `summary` gives counts by operation. Use `vectors.jsonl` for the individual `expected` and `observed` fields. The following rows partition the 36 IDs. Keep the `legacy_4byte_*` fields separate from the eight-byte padding results.

| Rows | BIP lines | Fields below `expected` |
| --- | --- | --- |
| 1–3, 9, 19–30 | 994–1022, 1633–1845 | 16 round trips give `h_grind_8byte`, `digit_sum_8byte`, `counter_8byte`, `signature_8byte`, `wots_pk`, `recover_8byte_ok` and `recovered_pk_8byte`. |
| 4–8, 10–18 | 994–1022, 1633–1668, 1802–1845 | 14 recoveries give the digest and sum, then `recover_8byte_ok`, `recovered_pk_8byte` and `matches_true_pk_8byte`. Six keys have 16 bytes and eight are null. Compare the returned key with `true_wots_pk` separately. |
| 31–36 | 3300–3333 | `valid` is true in 31–33 and false in 34–36. The reference and node supply decisions. Both library entries say `n/a`. |

The 19 inputs with `sk_seed` comprise the 16 round trips and recovery rows 5, 8 and 12. Count those three once. Only the round trips carry an expected signing result.

**Simulated loop checks** cover BIP L1669–1707. Under `grind_exhaustion_and_65535_loop_bound`, three implementations each report `exhaust` and `hit65535`. The node entry is marked verifier-only. These six reports use a mock hash and have no JSONL IDs (`TVS-000050.md` L103–110, L142). All three report 65,536 mock hash calls during signing with final counter 65,535 in both scenarios. For the reference's `hit65535`, use `sign_calls` for that count. Its `total_calls_with_verify` includes one additional call. The other five reports use `calls`.

### Joining other supplemental outputs to the R4 rows

* **47** uses whitespace-separated `id valid pubkey_valid` in all four logs. Python and Rust append a parity column. The two decision columns occur in reverse order to the paired-count table. Each log has exactly the 80 JSONL IDs, with both bits matching the corresponding `observed` entry.
* **72** uses three pipe-separated fields for ID, source and result. Both files contain the 547 JSONL IDs exactly once. Rows 1–481 use IDs ending in `ck-000` through `ck-480`, rows 482–545 use `nib-` IDs and rows 546–547 use `pk-ff` and `pk-ff-mut`. The first 545 results are comma-separated decimal arrays. The last two are hex. All 547 per file match the corresponding published expectations. The extra wallet anchor comes between the two key rows.
* **76 and 83** each have one TSV row per JSONL ID across all files in that set. Column `expected` maps to `expected.valid`. The three implementation columns are observations. Sets 76 and 83 respectively have 26 and 18 rows with both `sig_match` and `pk_match` supplied. The remaining 92 and 20 use a dash for each absent flag. Across all 156 IDs the classes and supplied expected fields match.

**TVS 80 has 86 JSONL rows and 86 replay blocks with different groupings.** Use `rocq_result.kat_case` for the 83 primary links and `rocq_result.slh_dsa_kat_case` for three additional raw checks. Cases 1–22 are in part 1 and 23–86 in part 2. The historical replay uses revision `4fe68e3` as described in `TVS-000080.md` L71, L105–110. Keep its `output` separate from the R4 JSONL `expected` field.

| JSONL file | Rows | Replay cases | BIP lines |
| --- | --- | --- | --- |
| `vectors.jsonl` | 1–7, 9–10 | 1–7, 8–9 | Key generation and extraction L3022–3089 |
| `vectors.jsonl` | 11–13 | 11, 13, 15 plus raw 10, 12, 14 | Stateless dispatch L3286–3298 and raw verification L2879–2925 |
| `vectors.jsonl` | 14–20 | 16–22 | Stateless verification L3244–3298 |
| `vectors-stateful.jsonl` | 1–25 | 23–47 | Stateful verification L3301–3333 |
| `vectors.jsonl` | 21–39 | 48–66 | Leaf selection L3090–3138 |
| `vectors-stateful.jsonl` | 26–38, 39 | 67–79, 80 | Verification and signing entry conditions L3139–3342 |
| `vectors.jsonl` | 40–41, 42, 43–44, 45 | 81–82, 83, 84–85, 86 | WOTS+C key generation L1708–1749, grinding hash L994–1022, mapping L1633–1668 and verification L3244–3342 |

Row 8 in `vectors.jsonl` records an extra check. Rows 40–41 in `vectors-stateful.jsonl` record public-key width checks. These three have no replay block. For each of the three raw cases, the published fields match the adjacent full case after removing the signature's first byte, prepending the public key's last 16 bytes to the message, taking its first two 16-byte fields as seed and stateless root, and retaining the context. The KAT token `empty` denotes zero bytes.

**Replay output formats.** Use the case numbers in the comments across both parts. These blocks are separate from the 131 historical blocks above.

| Cases | Published `output` in the replay |
| --- | --- |
| 1–9 | Seven key pairs with 82 and 48 bytes separated by ` : `, then two 48-byte public keys. |
| 10–47, 67–79, 86 | Six `1` values in 10–15 and 46 `0` values elsewhere. The `slh_dsa_case` links point from 11, 13 and 15 to 10, 12 and 14. |
| 48–66 | Ten decimal `index : height` pairs. Cases 50, 52, 56, 59, 61–64 and 66 give `none`. |
| 80–85 | Case 80 gives `none`, 81–83 each hold 16 bytes, 84 gives `none` and 85 gives 32 decimal indexes. |

### R4 · 24 sets · 52 files · 5,259 rows

| Set | File | Rows | Operation counts | Pin suffixes |
| --- | --- | ---: | --- | --- |
| TVS-000047 | `vectors.jsonl` | 80 | 80 `p521_verify_schnorr` | net-node, net-wallet |
| TVS-000049 | `vectors.jsonl` | 45 | 45 `shrincs_verify` | bip-src, net-node |
| TVS-000050 | `vectors.jsonl` | 36 | 16 `wots_c_roundtrip`, 14 `wots_c_pubkey_from_sig`, 6 `shrincs_verify_stateful` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000052 | `vectors.jsonl` | 78 | 78 `p2mr_verify_script` | net-node |
| TVS-000054 | `vectors.jsonl` | 84 | 10 `adrs_wots_c_prf`, 6 `adrs_wots_c_hash`, 1 `adrs_wots_c_pk`, 1 `adrs_wots_c_grind`, 1 `adrs_fxmss_tree`, 1 `adrs_wots_tw_hash`, 6 `structure_shape_boundary`, 22 `sha256`, 15 `thash`, 1 `thash_h2`, 2 `thash_over_cap`, 6 `h_grind`, 7 `wots_c_roundtrip`, 5 `wots_c_pubkey_from_sig` | libshrincs, libshrincs-hgrind, net-wallet |
| TVS-000055 | `vectors.jsonl` | 65 | 14 `shrincs_keygen`, 19 `shrincs_sign_verify`, 32 `shrincs_verify` | net-wallet, bip-impl, net-node, bip-src |
| TVS-000059 | `vectors.jsonl` | 55 | 22 `shrincs_sign_verify`, 33 `shrincs_verify` | net-wallet, bip-impl, net-node |
| TVS-000060 | `vectors.jsonl` | 76 | 16 `h_grind`, 40 `wots_c_keygen_sign`, 20 `wots_c_pubkey_from_sig` | libshrincs, libshrincs-hgrind, net-wallet |
| TVS-000060 | `vectors-sweep-f.jsonl` | 256 | 256 `wots_c_f` | libshrincs, libshrincs-hgrind, net-wallet |
| TVS-000060 | `vectors-sweep-prf.jsonl` | 512 | 512 `wots_c_prf` | libshrincs, libshrincs-hgrind, net-wallet |
| TVS-000060 | `vectors-sweep-thash.jsonl` | 513 | 513 `thash` | libshrincs, libshrincs-hgrind, net-wallet |
| TVS-000061 | `vectors.jsonl` | 128 | 128 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-hashtype-0.jsonl` | 128 | 128 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-hashtype-1.jsonl` | 128 | 128 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-keytype-115.jsonl` | 256 | 256 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-keytype-147.jsonl` | 256 | 256 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-keytype-49.jsonl` | 256 | 256 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-opcode-c2.jsonl` | 256 | 256 `p2mr_spend_regtest` | net-node |
| TVS-000061 | `vectors-opcode-c4.jsonl` | 256 | 256 `p2mr_spend_regtest` | net-node |
| TVS-000062 | `vectors.jsonl` | 29 | 6 `wots_c_sign_verify`, 11 `wots_c_pubkey_from_sig`, 12 `wots_c_keygen_sign_verify` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000067 | `vectors.jsonl` | 39 | 39 `verify` | net-node, bip-impl |
| TVS-000068 | `vectors.jsonl` | 96 | 96 `p521_verify_schnorr` | net-node, net-wallet |
| TVS-000069 | `vectors.jsonl` | 28 | 1 `key`, 12 `slh_dsa_digest_reduce`, 4 `slh_dsa_digest_message`, 11 `shrincs_verify` | bip-src, bip-impl, net-node, net-wallet |
| TVS-000070 | `vectors.jsonl` | 102 | 78 `bip_const_marker`, 18 `sha256_workload_measure`, 6 `workload_negative_control` | bip, bip-src, bip-impl, net-node, net-wallet, libshrincs, libshrincs-hgrind |
| TVS-000071 | `vectors.jsonl` | 72 | 72 `sign` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000071 | `vectors-adrs.jsonl` | 50 | 10 `keygen`, 20 `sign`, 20 `hash` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000071 | `vectors-bridge.jsonl` | 60 | 60 `verify` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000071 | `vectors-tamper.jsonl` | 48 | 48 `verify` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000072 | `vectors.jsonl` | 547 | 545 `wots_tw_message_to_indexes`, 2 `wots_tw_pubkey_from_sig` | bip-impl, net-wallet, net-node |
| TVS-000073 | `vectors.jsonl` | 13 | 1 `key`, 12 `verify` | bip-impl, net-node, net-wallet |
| TVS-000073 | `vectors-boundary-2.jsonl` | 10 | 10 `verify` | bip-impl, net-node, net-wallet |
| TVS-000073 | `vectors-mut-a.jsonl` | 16 | 16 `verify` | bip-impl, net-node, net-wallet |
| TVS-000073 | `vectors-mut-b.jsonl` | 16 | 16 `verify` | bip-impl, net-node, net-wallet |
| TVS-000074 | `vectors.jsonl` | 72 | 72 `wots_c_cross_shape` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000074 | `vectors-adrs.jsonl` | 51 | 12 `wots_c_shape_pair`, 11 `wots_c_index_iso`, 8 `wots_c_height_iso`, 4 `adrs_primitive`, 6 `wots_c_prf`, 6 `wots_c_f`, 3 `wots_c_t_sf`, 1 `adrs_type_collision_check` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000074 | `vectors-bridge.jsonl` | 64 | 64 `shrincs_stateful_verify` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000074 | `vectors-tamper.jsonl` | 48 | 44 `wots_c_tamper`, 4 `wots_c_hgrind_cross_pad` | libshrincs, libshrincs-hgrind, bip-impl, net-node |
| TVS-000076 | `vectors.jsonl` | 13 | 13 `shrincs_sign_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-neg-boundary-1.jsonl` | 20 | 20 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-neg-boundary-2.jsonl` | 20 | 20 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-neg-boundary-3.jsonl` | 20 | 20 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-neg-fixed-1.jsonl` | 15 | 15 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-neg-fixed-2.jsonl` | 15 | 15 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-neg-swap.jsonl` | 2 | 2 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000076 | `vectors-pos-2.jsonl` | 13 | 13 `shrincs_sign_verify` | bip-impl, net-node, net-wallet |
| TVS-000079 | `vectors.jsonl` | 58 | 14 `shrincs_keygen`, 37 `shrincs_sign_verify`, 7 `shrincs_verify` | net-node, bip-impl, net-wallet |
| TVS-000080 | `vectors.jsonl` | 45 | 8 `shrincs_keygen`, 2 `shrincs_pubkey_from_seckey`, 11 `shrincs_verify`, 19 `shrincs_sf_leaf_select`, 2 `wots_c_pubkey_gen`, 1 `h_grind`, 2 `wots_c_map_digest` | libshrincs-full, bip-impl, net-node |
| TVS-000080 | `vectors-stateful.jsonl` | 41 | 40 `shrincs_verify`, 1 `shrincs_sign` | libshrincs-full, bip-impl, net-node |
| TVS-000081 | `vectors.jsonl` | 78 | 13 `bip_ratio_metric`, 25 `bip_derived_constant`, 26 `bip_compression_count`, 14 `bip_param_constant` | bip, bip-impl, libshrincs, net-node, net-wallet |
| TVS-000082 | `vectors.jsonl` | 56 | 56 `p2mr_reject_class` | net-node, net-wallet |
| TVS-000083 | `vectors.jsonl` | 19 | 18 `shrincs_sign_verify`, 1 `shrincs_verify` | bip-impl, net-node, net-wallet |
| TVS-000083 | `vectors-2.jsonl` | 19 | 19 `shrincs_verify` | bip-impl, net-node, net-wallet |

### R1 · 44 sets · 44 files · 1,768 rows

| Set | File | Rows | Operation counts | Pin suffixes |
| --- | --- | ---: | --- | --- |
| TVS-000001 | `vectors.jsonl` | 48 | 8 `key`, 30 `verify`, 5 `sign`, 5 `keygen` | bip, bip-impl, net-node, net-wallet |
| TVS-000002 | `vectors.jsonl` | 15 | 13 `base_2b`, 2 `constant` | bip, bip-impl, net-node, net-wallet |
| TVS-000003 | `vectors.jsonl` | 16 | 13 `wots_tw_chain_iter`, 2 `wots_tw_pubkey_from_sig`, 1 `wots_tw_pubkey_gen` | bip, bip-impl, net-node, net-wallet |
| TVS-000004 | `vectors.jsonl` | 15 | 15 `wots_c_chain_iter` | bip, bip-impl, net-node, net-wallet |
| TVS-000005 | `vectors.jsonl` | 11 | 11 `wots_c_grind_to_constant_sum` | bip, bip-impl, net-node, net-wallet |
| TVS-000006 | `vectors.jsonl` | 14 | 14 `xmss_node` | bip, bip-impl, net-wallet |
| TVS-000007 | `vectors.jsonl` | 103 | 42 `key`, 61 `verify` | bip-impl, bip, net-node |
| TVS-000008 | `vectors.jsonl` | 4 | 4 `verify` | bip-impl, net-node, net-wallet |
| TVS-000009 | `vectors.jsonl` | 12 | 12 `xmss_sign` | bip, bip-impl, net-wallet |
| TVS-000010 | `vectors.jsonl` | 16 | 16 `xmss_pubkey_from_sig` | bip, bip-impl, net-node, net-wallet |
| TVS-000011 | `vectors.jsonl` | 11 | 11 `hypertree_sign` | bip, bip-impl, net-wallet |
| TVS-000012 | `vectors.jsonl` | 22 | 22 `hypertree_verify` | bip, bip-impl, net-node, net-wallet |
| TVS-000013 | `vectors.jsonl` | 39 | 39 `fxmss_node` | bip, bip-impl, net-wallet |
| TVS-000014 | `vectors.jsonl` | 33 | 33 `fxmss_sign` | bip, bip-impl, net-wallet |
| TVS-000015 | `vectors.jsonl` | 26 | 26 `fxmss_pubkey_from_sig` | bip, bip-impl, net-node, net-wallet |
| TVS-000016 | `vectors.jsonl` | 25 | 25 `fors_node` | bip, bip-impl, net-wallet |
| TVS-000017 | `vectors.jsonl` | 21 | 18 `shrincs_keygen`, 3 `fxmss_node` | bip, bip-impl, net-wallet |
| TVS-000018 | `vectors.jsonl` | 38 | 38 `shrincs_sf_leaf_select` | bip, bip-impl, net-wallet |
| TVS-000019 | `vectors.jsonl` | 28 | 27 `shrincs_sign`, 1 `slh_dsa_sign` | bip, bip-impl, net-wallet |
| TVS-000020 | `vectors.jsonl` | 41 | 34 `shrincs_verify`, 3 `fxmss_pubkey_from_sig`, 1 `slh_dsa_verify`, 3 `hypertree_verify` | bip, bip-impl, net-node, net-wallet |
| TVS-000021 | `vectors.jsonl` | 9 | 9 `keygen` | bip-vectors, bip-impl, net-node, net-wallet |
| TVS-000022 | `vectors.jsonl` | 19 | 19 `verify` | bip-vectors, bip-impl, net-node, net-wallet |
| TVS-000023 | `vectors.jsonl` | 85 | 1 `fingerprint`, 6 `keygen`, 18 `sign+verify`, 48 `verify`, 12 `p2mr-0xc2-spend` | bip-vectors, bip, bip-impl, net-wallet, net-node |
| TVS-000024 | `vectors.jsonl` | 31 | 1 `fingerprint`, 18 `verify`, 6 `sign`, 6 `p2mr-0xc2-spend` | bip-vectors, bip, bip-impl, net-wallet, net-node |
| TVS-000025 | `vectors.jsonl` | 42 | 1 `fingerprint`, 41 `verify` | net-node, bip, bip-impl, net-wallet |
| TVS-000026 | `vectors.jsonl` | 30 | 4 `key`, 13 `shrincs_sign`, 12 `shrincs_verify`, 1 `shrincs_keygen` | bip, bip-impl, net-node, net-wallet |
| TVS-000027 | `vectors.jsonl` | 24 | 22 `base_2b`, 2 `constant` | bip, bip-impl, net-node, net-wallet |
| TVS-000028 | `vectors.jsonl` | 26 | 24 `wots_tw_chain_iter`, 2 `wots_tw_pubkey_from_sig` | bip, bip-impl, net-node, net-wallet |
| TVS-000029 | `vectors.jsonl` | 17 | 17 `wots_c_grind_to_constant_sum` | bip, bip-impl, net-node, net-wallet |
| TVS-000030 | `vectors.jsonl` | 18 | 18 `xmss_sign` | bip, bip-impl |
| TVS-000031 | `vectors.jsonl` | 26 | 26 `xmss_node` | bip, bip-impl, net-node, net-wallet |
| TVS-000032 | `vectors.jsonl` | 22 | 22 `wots_c_chain_iter` | bip, bip-impl, net-node, net-wallet |
| TVS-000033 | `vectors.jsonl` | 21 | 21 `hypertree_verify` | bip, bip-impl, net-node, net-wallet |
| TVS-000034 | `vectors.jsonl` | 23 | 23 `xmss_pubkey_from_sig` | bip, bip-impl, net-node, net-wallet |
| TVS-000035 | `vectors.jsonl` | 18 | 18 `hypertree_sign` | bip, bip-impl, net-wallet, net-node |
| TVS-000036 | `vectors.jsonl` | 45 | 20 `uint_be`, 25 `message_budget` | bip, bip-impl, net-node, net-wallet |
| TVS-000037 | `vectors.jsonl` | 323 | 323 `shrincs_sf_leaf_select_batch` | bip, bip-impl, net-node, net-wallet |
| TVS-000038 | `vectors.jsonl` | 21 | 21 `fxmss_pubkey_from_sig` | bip, bip-impl, net-node, net-wallet |
| TVS-000039 | `vectors.jsonl` | 34 | 34 `fxmss_sign` | bip, bip-impl, net-wallet, net-node |
| TVS-000040 | `vectors.jsonl` | 41 | 41 `fxmss_node` | bip, bip-impl |
| TVS-000041 | `vectors.jsonl` | 32 | 32 `fors_node` | bip, bip-impl, net-node, net-wallet |
| TVS-000042 | `vectors.jsonl` | 256 | 256 `verify_length` | bip, bip-impl, net-node, net-wallet |
| TVS-000043 | `vectors.jsonl` | 32 | 32 `shrincs_sign` | bip, bip-impl, net-node, net-wallet |
| TVS-000044 | `vectors.jsonl` | 35 | 31 `shrincs_keygen`, 4 `fxmss_node` | bip, bip-impl, net-wallet |
