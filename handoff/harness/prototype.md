# SHRINCS and P2MR conformance prototype

**3509 pass, 0 fail, 313 not checkable** across 3822 checks.

3673 distinct TVS JSONL rows, 21 KAT records, 41 direct node cases and 8 P2MR rows. Some JSONL rows supply both intermediate values and final decisions. The direct cases repeat the 41 inputs referenced by TVS-000025.

Of 3501 comparable SHRINCS checks, 3344 use published expectations, 151 use recorded reference outputs and 6 check input metadata. The P2MR checks compare intermediate bytes for one two-leaf tree.

## SHRINCS

The table counts each function once per selected row, even when it returns
several fields. The expected column includes precondition and range checks.
Both WOTS+C KAT files repeat the same PRF cases.

The bridge file adds 36 stateful expected digests. Its signatures use one-, two-
and eight-byte leaf indexes. The PRF sweep covers each depth byte from 0 to 255
with both values of the balance flag. Six more PRF cases vary only the chain
index across 0, 1, 15, 16, 30 and 31 with a fixed node index of 4294967298.
A passing row makes no claim about whether a signer can use that configuration.

| Function | Checks | Expected | Observed | Input metadata | Pass | Fail | Not checkable |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `H_msg_sf` | 42 | 36 | 0 | 6 | 42 | 0 | 0 |
| `H_msg_sl` | 37 | 37 | 0 | 0 | 37 | 0 | 0 |
| `PRF` | 522 | 522 | 0 | 0 | 522 | 0 | 0 |
| `adrs_fxmss_tree` | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| `adrs_primitive` | 4 | 4 | 0 | 0 | 4 | 0 | 0 |
| `adrs_type_collision_check` | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| `adrs_wots_c_grind` | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| `adrs_wots_c_hash` | 6 | 6 | 0 | 0 | 6 | 0 | 0 |
| `adrs_wots_c_pk` | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| `adrs_wots_c_prf` | 10 | 10 | 0 | 0 | 10 | 0 | 0 |
| `adrs_wots_tw_hash` | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| `base_2b` | 35 | 25 | 10 | 0 | 35 | 0 | 0 |
| `fors_node` | 59 | 2 | 18 | 0 | 20 | 0 | 39 |
| `fors_pubkey_from_sig` | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| `fxmss_node` | 87 | 2 | 30 | 0 | 32 | 0 | 55 |
| `fxmss_pubkey_from_sig` | 50 | 0 | 17 | 0 | 17 | 0 | 33 |
| `h_grind` | 23 | 23 | 0 | 0 | 23 | 0 | 0 |
| `hypertree_verify` | 46 | 0 | 8 | 0 | 8 | 0 | 38 |
| `sha256` | 22 | 22 | 0 | 0 | 22 | 0 | 0 |
| `shrincs_verify` | 962 | 839 | 49 | 0 | 888 | 0 | 74 |
| `slh_dsa_digest_message` | 4 | 4 | 0 | 0 | 4 | 0 | 0 |
| `slh_dsa_digest_reduce` | 12 | 12 | 0 | 0 | 12 | 0 | 0 |
| `slh_dsa_verify` | 9 | 8 | 0 | 0 | 8 | 0 | 1 |
| `thash` | 528 | 528 | 0 | 0 | 528 | 0 | 0 |
| `uint_be` | 20 | 20 | 0 | 0 | 20 | 0 | 0 |
| `wots_c_f` | 262 | 262 | 0 | 0 | 262 | 0 | 0 |
| `wots_c_pubkey_from_sig` | 436 | 421 | 0 | 0 | 421 | 0 | 15 |
| `wots_tw_message_to_indexes` | 545 | 545 | 0 | 0 | 545 | 0 | 0 |
| `wots_tw_pubkey_from_sig` | 7 | 3 | 4 | 0 | 7 | 0 | 0 |
| `xmss_node` | 40 | 6 | 4 | 0 | 10 | 0 | 30 |
| `xmss_pubkey_from_sig` | 40 | 1 | 11 | 0 | 12 | 0 | 28 |

The byte comparisons produced 33 distinct stateless digests,
42 distinct stateful digests and 520 distinct PRF outputs.

## Reproduction and sources

To reproduce the coverage checks and this table, run both commands from the
worker directory with the snapshot available locally.

```sh
python3 -I drafts/harness/test_check.py --snapshot b2fa87d3f410cd39d9dedb26a5bfac8283a828f4
python3 -I drafts/harness/check.py --snapshot b2fa87d3f410cd39d9dedb26a5bfac8283a828f4
```

Omit `--snapshot` to use the local `upstream/main` at the start of each command.
The script reads local Git objects as data, checks the R4 pins and verifies
each input blob ID. It stops on changed inputs. It uses Python's standard
library for byte packing and SHA-256. No project implementation runs.

For a receipt, append `--rows` and one or more space-separated IDs to the
checker command. For example, `--rows TVS-000025/433-case00 node:0` checks
the reference and its source. Use exact JSONL IDs, `node:0` through `node:40`
for zero-based fixture indexes, `p2mr:1` through `p2mr:8` for hybrid rows,
or a KAT source and its first line, such as `libshrincs:52`. A shared JSONL
ID runs every listed comparison on that row. The receipt gives SHA-256
hashes of the checker and the selected sources. Exit codes are 0 for all
pass, 1 for a failed comparison, 2 for invalid selection and 3 for incomplete
coverage without a failure.

Review snapshot `b2fa87d3f410cd39d9dedb26a5bfac8283a828f4`. The specification is `PIN-R4-bip`,
commit `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de`, file `bip-XXXX.md`, blob `1269d9fabe800d835f1cec0a09066c6c3a4cb763`.

* L405–407, 536, 2807, 2908–2917 and 3286–3328 define the header fields and message framing. The script takes the randomizer from the signature header when present. It binds the other root after the context. On the stateful path it decodes the variable-width index and encodes the index in eight bytes. TVS-000050 also supplies input coordinates that the script checks against the header.
* L1151–1213 define both hashes. TVS-000069 uses `expected.h_msg_sl_digest`. Lines 14–17 supply the fields directly. Lines 18–28 and TVS-000073 use signature and public key bytes. Both TVS-000073 files use `expected.h_msg_sl`. TVS-000071 uses `expected.digest_hex` for the first 36 bridge rows. The digest calculation reads only the signature, public key, context and message. The other 24 bridge rows publish only a verification decision. TVS-000050 supplies `input.h_msg_sf_digest` as intermediate metadata, so those six checks establish internal consistency only.
* L675–713, 735–750, 811–820 and 1050–1073 specify the address and PRF. The field `tree_balanced` supplies the shape byte per L2206–2207. TVS-000060 supplies `node_index` as a decimal string and TVS-000074 uses an integer. Both encode the index in eight bytes. The comparison uses `expected.output` for the sweep and `output` for KATs.
* TVS-000074 lines 36–41 supply both seeds and all address fields for `wots_c_prf`. Lines 34 and 51 supply a generic `msg` field. Their checks use raw address words and the supplied message without treating it as a signing seed.

### Phase 1 coverage

* L494–518, 536–558 and 593–628 define unsigned encoding and bit groups. For `uint_be` the comparison includes the range flag and hex value, including null for out-of-range values. Eight `base_2b` cases check only whether a caller precondition fails. No exception location or implementation behavior is asserted. For TVS-000002 lines 4–13 the expected text describes the result, so the exact digits come from `observed.r1_reference.result`.
* L665–835 define the address layouts. The six typed operations compare all 22 bytes. The generic TVS-000074 cases check the published address, type and hash fields, including the ten-byte prefix for type 22. Line 51 compares both published outputs and their inequality for that input only.
* L852–870 and 900–989 give the SHA-256 and tweaked hash framing. The `thash` rows test the common byte layout for arbitrary supplied messages. They make no claim about admissible caller lengths or library limits. TVS-000060.md L101 defines the affine message encoding (blob `b909f65a4a29ec468a5beeda9d0c7983a3a0d44e`). The sweep includes every length from 0 to 512. The `wots_c_f` cases include all 256 height bytes.
* L433, 994–1014 and 1659–1660 define the eight-byte padding and digit mapping used for `h_grind`. The comparisons omit historical four-byte variants. L416 and 445–448, 1397–1422 define the 32 message digits and three checksum digits for WOTS-TW. All 35 digits are compared in order.
* L417–418, 452–460 and 2783–2819 define the digest split. The checks include the 17-byte FORS digest, raw and reduced tree and leaf indexes, discarded bits and trailing bytes. L769–779, 2053–2054 and 2159–2163 give the five layers of address metadata. Phase 2 checks the signature decisions separately.

### Phase 2 coverage

The verifier reads public inputs and returns a decision. A correctly rejected
signature passes its check. A missing input or an out-of-domain helper call
is **not checkable**. The last column before the result gives the reason in
those cases. Counts of expected, observed and metadata comparisons exclude them.

* L1323–1327, 1364–1368, 1579–1595, 1652–1664 and 1820–1841 specify chain completion and compression. WOTS+C uses the two-byte counter in the signature. A null result differs from a recovered key that fails a comparison. TVS 62 lines 8–10 each compare two recoveries in one row. Lines 11–14 supply 34 of the required 514 bytes, so a digest sum alone does not count as a key recovery.
* The WOTS+C total includes 50 named JSONL rows and 382 related rows in TVS 50, 54, 60, 62, 71 and 74. These include recorded signatures from round trips and rows labelled by their original signing operation. Only the R4 verification side is checked. Eight legacy verifier rows and three rows with no signature are outside the comparison, in addition to the four short inputs. The four R4-compatible WOTS+C KAT blocks are separate.
* L1505–1512, 1735–1745, 1944–1966, 2346–2381, 2586 and 2619–2648 specify independent node computations from published fixture seeds. L2038–2061, 2477–2507 and 2721–2753 reconstruct roots using the supplied siblings. L2148–2165 and 2901–2922 define hypertree and SLH-DSA verification. The eleven TVS 69 verification rows also compare the FORS key and all five layer roots per row. TVS 73 supplies 22 additional FORS keys. The first 36 TVS 71 bridge rows also compare the two-byte WOTS+C counter.
* L482–518 and the individual entry conditions govern helper inputs. Of 324 historical standalone rows, 100 admit a comparison. For the other 224 the table gives the first failed type or entry condition. Historical exceptions, recursion outcomes and observations with assertions disabled are not verification outputs.
* L3277–3338 govern both outer paths. Of 921 JSONL rows, 792 carry complete inline data, 41 use TVS 25 node references and 14 use TVS 23–24 references. The 847 complete tuples include 798 expected decisions and 49 historical observations. By first byte, 546 are stateful (329 accepted), 295 stateless (109 accepted) and six have empty signatures (all rejected). The other 74 comprise 55 missing public keys, 15 missing base signatures and four signing errors. No signing operation runs.
* The 41 direct checks read `msg`, `sig`, `ctx` and `pubkey` from `src/test/data/shrincs_vectors.json` and compare the decision with the Boolean `valid` on the listed line. Of 30 stateful cases, 22 are accepted and eight rejected. Of 11 stateless cases, seven are accepted and four rejected. The function table counts both sources, giving 962 outer checks and 847 distinct complete tuples.
* TVS 23 lines 8–18 use the public key at `fxmss.kat` L27 after checking the SHA-256 on line 2 of TVS 23. Linked rows use the named signature and published key edit. TVS 24 lines 14, 16 and 17 use `shrincs.kat` L18–21 after matching the key and signature fingerprints, context and message. TVS 25 uses the indexed node case and checks all four input lengths and hashes plus the decision.
* Supplementary blocks use the eight-byte WOTS+C pin, the stateless helpers and raw SLH-DSA cases in `shrincs.kat`, and the three raw SLH-DSA cases in TVS 80. Historical stateful decisions use another specification revision. For TVS 80 the outer checks use the R4 JSONL expectations, without counting duplicate replay inputs.

The review vector tree is `d17b96f159c5e6651e35d202234d0911fad90f21`. The checker reads the blob IDs for
Phase 2 JSONL files from this fixed tree. The following table lists the Phase 1
sources and additional pins. The two full KAT files are read at commit `8d3798fe60f03e12ad71669e55e1e993d7737029`
under `test/spec/vectors/` and checked by blob ID independently of the manifest.

JSONL paths are relative to `crosstest/vectors/`. The PRF cases use
`test/spec/vectors/wots_c.kat` at the named R4 pins. Lines are one-based.

| Source | Commit or snapshot | Blob |
| --- | --- | --- |
| `TVS-000002/vectors.jsonl` | review snapshot | `80d17bc642601e8ea532e83d8c86943bdfa25784` |
| `TVS-000027/vectors.jsonl` | review snapshot | `cff50415d7ddd8f1a4f80febd22332bdbec9ddc6` |
| `TVS-000036/vectors.jsonl` | review snapshot | `66ad213da481b3b2f60fb22b9077ba3c2cb19f61` |
| `TVS-000050/vectors.jsonl` | review snapshot | `782b23b831fc9f1a85055ba76a1da6c22f151683` |
| `TVS-000054/vectors.jsonl` | review snapshot | `e7fe62e2058ab676ef68b825f8d02843d38a9f19` |
| `TVS-000060/vectors-sweep-f.jsonl` | review snapshot | `79a456e77365813bb1283dc6eec99dd6e8d5b3d8` |
| `TVS-000060/vectors-sweep-prf.jsonl` | review snapshot | `0167377159fc5115cdd04ce3823a832fed67e555` |
| `TVS-000060/vectors-sweep-thash.jsonl` | review snapshot | `115f1880026a1793fb8fbee2dc842b1f907959ff` |
| `TVS-000060/vectors.jsonl` | review snapshot | `d03f0f6841e47e72992b9b019ba25138ee442a80` |
| `TVS-000069/vectors.jsonl` | review snapshot | `60936c9eb3d4a4ede654da90c8f0656081c998c1` |
| `TVS-000071/vectors-bridge.jsonl` | review snapshot | `e6ce605dda1b6fdd2ac506d2c2fe7146ec24c4a7` |
| `TVS-000072/vectors.jsonl` | review snapshot | `aec64875585dda07ff98781e1e94487c3d6b6adc` |
| `TVS-000073/vectors-boundary-2.jsonl` | review snapshot | `713e25754b98d49cb0b539befc980835b946be02` |
| `TVS-000073/vectors.jsonl` | review snapshot | `6d2acf3c4ac9e2ff14866032b4fd0d5a703d57d4` |
| `TVS-000074/vectors-adrs.jsonl` | review snapshot | `acbae01dac2b08fe4a6373f020b329f4605a8b43` |
| `TVS-000080/vectors.jsonl` | review snapshot | `0bb4c0b551d3657a03fdd1444a56887756cd7f22` |
| PIN-R4-libshrincs | `e33b4a62a686330f68b043e1c75ff70deeb8db71` | `b082d3a07d192cf5344adde03c5fe049c37ab0ed` |
| PIN-R4-libshrincs-hgrind | `db679c5747bb63d21c9f4e6859b92b4729a0b672` | `3c579fbde5bbab5c4477b827ad0aeea3805ef18b` |
| `fxmss.kat` | `8d3798fe60f03e12ad71669e55e1e993d7737029` | `f5331fef8a95ad7a7d7aae534e55892aa1315f56` |
| `shrincs.kat` | `8d3798fe60f03e12ad71669e55e1e993d7737029` | `2806c3ffb9defb77ea43a3f8112da75e649baad4` |
| `TVS-000080/r4_replay-part1.kat` | review snapshot | `cfd8afa50dd6c64cfe80b2579c27047d9eb85b00` |
| `src/test/data/shrincs_vectors.json` | `d8b78453361927175ce9c3c4465bd9294659f26a` | `29175c1f53f024838b0aced093c51f31e63813f2` |

## SHRINCS per-vector results

Phase 1 uses the operation names in the table, with `PRF` covering
`wots_c_prf` and the KAT records. The message hashes use the named fields above.
`expected` alone means the entire expected object or array was compared.
A negative signature case can pass its digest check. No generator was run.
The inventory test scans JSONL files under `crosstest/vectors/` and excludes
the third-party TVS-000075 set. It checks operation names and also looks for
message hash fields on other operations. It matches each digest by file,
line, function, vector ID and reference field. The generic `expected.digest_hex`
field is specific to the TVS-000071 bridge in this selection.
Related operations with other names, such as
`thash_h2` and `thash_over_cap`, are outside the selection.


### `TVS-000001/vectors.jsonl` (30 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000001/451-ctx-255-sf` | 9 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-ctx-256-sf` | 10 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-ctx-255-sl` | 13 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-ctx-256-sl` | 14 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-msg-0-ctx-0` | 15 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafidx-15-depth4` | 16 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafidx-16-depth4` | 17 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafidx-255-depth4` | 18 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafidx-1-depth1` | 19 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafidx-2-depth1` | 20 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-64-valid` | 21 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-64-idx-max` | 22 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-65-valid` | 23 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-65-idx-max` | 24 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-9-valid` | 25 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-9-idx-2p9` | 26 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-9-idx-2p9m1` | 27 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-17-valid` | 28 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-17-idx-2p17` | 29 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-17-idx-2p17m1` | 30 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-63-valid` | 31 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-63-idx-2p63` | 32 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-63-idx-2p63m1` | 33 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-255-valid` | 34 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-leafdepth-255-idx-max` | 35 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-pk-47` | 36 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-pk-49` | 37 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-siglen-minus1` | 38 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-siglen-plus1` | 39 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000001/451-sig-empty` | 40 | `shrincs_verify` | `expected (Boolean)` | pass |

### `TVS-000002/vectors.jsonl` (13 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000002/434-b0` | 1 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000002/434-outlen0` | 2 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000002/434-b0-outlen0` | 3 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000002/434-b1-inside` | 4 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-outlen1-inside` | 5 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-b4-n32` | 6 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-short-x` | 7 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-empty-x` | 8 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-b13-n10` | 9 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-b24` | 10 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-b25` | 11 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-b33` | 12 | `base_2b` | `observed.r1_reference.result` | pass |
| `TVS-000002/434-b57` | 13 | `base_2b` | `observed.r1_reference.result` | pass |

### `TVS-000003/vectors.jsonl` (2 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000003/435-verify-ff` | 14 | `wots_tw_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000003/435-verify-00` | 15 | `wots_tw_pubkey_from_sig` | `observed.r1_reference.hex` | pass |

### `TVS-000006/vectors.jsonl` (4 pass, 0 fail, 10 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000006/438-h10-i0` | 1 | `xmss_node` | `node height exceeds 9` | not checkable |
| `TVS-000006/438-h9-i1` | 2 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000006/438-h8-i2` | 3 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000006/438-h1-i256` | 4 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000006/438-h0-i512` | 5 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000006/438-h0-i2p32` | 6 | `xmss_node` | `node_index outside UInt32` | not checkable |
| `TVS-000006/438-h0-ineg1` | 7 | `xmss_node` | `node_index outside UInt32` | not checkable |
| `TVS-000006/438-hneg1` | 8 | `xmss_node` | `node_height outside UInt32` | not checkable |
| `TVS-000006/438-layer256` | 9 | `xmss_node` | `layer outside UInt8` | not checkable |
| `TVS-000006/438-tree2p64` | 10 | `xmss_node` | `tree_address outside UInt64` | not checkable |
| `TVS-000006/438-h0-i511` | 11 | `xmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000006/438-h8-i1` | 12 | `xmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000006/438-h9-i0` | 13 | `xmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000006/438-h9-i0-lmax` | 14 | `xmss_node` | `observed.r1_reference.hex` | pass |

### `TVS-000007/vectors.jsonl` (61 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000007/305-pos-d1-i0` | 43 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d1-i1` | 44 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d8-i2p8m1` | 45 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d9-i2p8` | 46 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d9-i2p9m1` | 47 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d16-i2p16m1` | 48 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d17-i2p16` | 49 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d24-i2p24m1` | 50 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d25-i2p24` | 51 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d32-i2p32m1` | 52 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d33-i2p32` | 53 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d33-i2p33m1` | 54 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d40-i2p40m1` | 55 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d41-i2p40` | 56 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d48-i2p48m1` | 57 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d49-i2p48` | 58 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d56-i2p56m1` | 59 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d57-i2p56` | 60 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d63-i2p63m1` | 61 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d64-i2p63` | 62 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d64-i2p64m1` | 63 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d65-i2p64m1` | 64 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d100-i5` | 65 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d255-i2p64m1` | 66 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d40-i2p32p1-ctx255` | 67 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-pos-d64-i2p32-msg228` | 68 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d1-i2` | 69 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d1-i2p8m1` | 70 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d7-i128` | 71 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d7-i2p8m1` | 72 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d9-i2p9` | 73 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d9-i2p16m1` | 74 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d17-i2p17` | 75 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d25-i2p25` | 76 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d33-i2p33` | 77 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d41-i2p41` | 78 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d49-i2p49` | 79 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d57-i2p57` | 80 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d63-i2p63` | 81 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-range-d63-i2p64m1` | 82 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-i5-valid` | 83 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-index-4-bytes` | 84 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-index-6-bytes` | 85 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-plus-1` | 86 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-minus-1` | 87 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-minus-node` | 88 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-plus-node` | 89 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-as-d34` | 90 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-as-d32` | 91 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-len-d33-as-stateless` | 92 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-size-d255-plus-1` | 93 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-size-d1-minus-1` | 94 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-ctr-lowest` | 95 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-ctr-second` | 96 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-ctr-highest` | 97 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-ctr-invalid` | 98 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-ctr-swapped` | 99 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-move-d9-i256-to-257` | 100 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-move-d9-i256-to-1` | 101 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-move-d64-i2p64m1-to-2p32m1` | 102 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000007/305-move-d33-i2p32-to-0` | 103 | `shrincs_verify` | `expected (Boolean)` | pass |

### `TVS-000008/vectors.jsonl` (4 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `stateful-msg63-empty-ctx` | 1 | `shrincs_verify` | `expected (Boolean)` | pass |
| `stateful-msg64-binary-ctx` | 2 | `shrincs_verify` | `expected (Boolean)` | pass |
| `stateful-msg65-one-byte-ctx` | 3 | `shrincs_verify` | `expected (Boolean)` | pass |
| `stateless-msg1-binary-ctx` | 4 | `shrincs_verify` | `expected (Boolean)` | pass |

### `TVS-000010/vectors.jsonl` (4 pass, 0 fail, 12 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000010/440-kp511-valid` | 1 | `xmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000010/440-kp0-valid` | 2 | `xmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000010/440-kp510-wrong-leaf` | 3 | `xmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000010/440-kp512` | 4 | `xmss_pubkey_from_sig` | `XMSS leaf index exceeds 511` | not checkable |
| `TVS-000010/440-kp-u32max` | 5 | `xmss_pubkey_from_sig` | `XMSS leaf index exceeds 511` | not checkable |
| `TVS-000010/440-kp-2p32` | 6 | `xmss_pubkey_from_sig` | `keypair_index outside UInt32` | not checkable |
| `TVS-000010/440-kp-neg1` | 7 | `xmss_pubkey_from_sig` | `keypair_index outside UInt32` | not checkable |
| `TVS-000010/440-layer256` | 8 | `xmss_pubkey_from_sig` | `layer outside UInt8` | not checkable |
| `TVS-000010/440-tree2p64` | 9 | `xmss_pubkey_from_sig` | `tree_address outside UInt64` | not checkable |
| `TVS-000010/440-lmax-tmax-valid` | 10 | `xmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000010/440-sig703` | 11 | `xmss_pubkey_from_sig` | `XMSS signature has 703 bytes, needs 704` | not checkable |
| `TVS-000010/440-sig705` | 12 | `xmss_pubkey_from_sig` | `XMSS signature has 705 bytes, needs 704` | not checkable |
| `TVS-000010/440-sig0` | 13 | `xmss_pubkey_from_sig` | `XMSS signature has 0 bytes, needs 704` | not checkable |
| `TVS-000010/440-msg15` | 14 | `xmss_pubkey_from_sig` | `message has 15 bytes, needs 16` | not checkable |
| `TVS-000010/440-msg17` | 15 | `xmss_pubkey_from_sig` | `message has 17 bytes, needs 16` | not checkable |
| `TVS-000010/440-pkseed15` | 16 | `xmss_pubkey_from_sig` | `pk_seed has 15 bytes, needs 16` | not checkable |

### `TVS-000012/vectors.jsonl` (4 pass, 0 fail, 18 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000012/442-ti0-li0-valid` | 1 | `hypertree_verify` | `observed.r1_reference.result` | pass |
| `TVS-000012/442-timax-limax-valid` | 2 | `hypertree_verify` | `observed.r1_reference.result` | pass |
| `TVS-000012/442-ti-2p36` | 3 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000012/442-ti-2p37m1` | 4 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000012/442-ti-u64max` | 5 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000012/442-ti-2p64` | 6 | `hypertree_verify` | `tree_index outside UInt64` | not checkable |
| `TVS-000012/442-li-512` | 7 | `hypertree_verify` | `leaf index exceeds 511` | not checkable |
| `TVS-000012/442-li-u32max` | 8 | `hypertree_verify` | `leaf index exceeds 511` | not checkable |
| `TVS-000012/442-li-2p32` | 9 | `hypertree_verify` | `leaf_index outside UInt32` | not checkable |
| `TVS-000012/442-both-out` | 10 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000012/442-ti-neg1` | 11 | `hypertree_verify` | `tree_index outside UInt64` | not checkable |
| `TVS-000012/442-li-neg1` | 12 | `hypertree_verify` | `leaf_index outside UInt32` | not checkable |
| `TVS-000012/442-wrong-ti` | 13 | `hypertree_verify` | `observed.r1_reference.result` | pass |
| `TVS-000012/442-wrong-li` | 14 | `hypertree_verify` | `observed.r1_reference.result` | pass |
| `TVS-000012/442-sig3521` | 15 | `hypertree_verify` | `hypertree signature has 3521 bytes, needs 3520` | not checkable |
| `TVS-000012/442-sig3519` | 16 | `hypertree_verify` | `hypertree signature has 3519 bytes, needs 3520` | not checkable |
| `TVS-000012/442-sig7040` | 17 | `hypertree_verify` | `hypertree signature has 7040 bytes, needs 3520` | not checkable |
| `TVS-000012/442-sig0-msg-is-root` | 18 | `hypertree_verify` | `hypertree signature has 0 bytes, needs 3520` | not checkable |
| `TVS-000012/442-msg15` | 19 | `hypertree_verify` | `message has 15 bytes, needs 16` | not checkable |
| `TVS-000012/442-msg17` | 20 | `hypertree_verify` | `message has 17 bytes, needs 16` | not checkable |
| `TVS-000012/442-root15` | 21 | `hypertree_verify` | `sl_root has 15 bytes, needs 16` | not checkable |
| `TVS-000012/442-root17` | 22 | `hypertree_verify` | `sl_root has 17 bytes, needs 16` | not checkable |

### `TVS-000013/vectors.jsonl` (16 pass, 0 fail, 23 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000013/443-shape2` | 1 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000013/443-shape255` | 2 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000013/443-shape256` | 3 | `fxmss_node` | `tree_shape outside UInt8` | not checkable |
| `TVS-000013/443-u3-h251-i0` | 4 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000013/443-b3-h251-i0` | 5 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000013/443-u3-h252-i0` | 6 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u255-h0-i0` | 7 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u255-hneg1` | 8 | `fxmss_node` | `node_height outside UInt8` | not checkable |
| `TVS-000013/443-d0-u` | 9 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-d0-b` | 10 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u3-h255-i1` | 11 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000013/443-b3-h255-i1` | 12 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000013/443-b3-h252-i8` | 13 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000013/443-b3-h252-i7` | 14 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u3-h254-i2` | 15 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000013/443-u3-h254-i1` | 16 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-b64-h191-i2p64` | 17 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000013/443-b64-h191-imax` | 18 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-b64-h192-ilast` | 19 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-b65-h190-i0` | 20 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000013/443-b65-root` | 21 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000013/443-b255-root` | 22 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000013/443-u65-h190-i1` | 23 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u3-h253-i2` | 24 | `fxmss_node` | `index outside unbalanced tree` | not checkable |
| `TVS-000013/443-u3-h253-i3` | 25 | `fxmss_node` | `index outside unbalanced tree` | not checkable |
| `TVS-000013/443-u3-h253-i1` | 26 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u3-h253-i0` | 27 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u255-h190-i2p64` | 28 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000013/443-u255-h190-i1` | 29 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u3-h253-ineg1` | 30 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000013/443-u3-root` | 31 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-b1-root` | 32 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-b3-root` | 33 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-u255-root` | 34 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000013/443-h256` | 35 | `fxmss_node` | `node_height outside UInt8` | not checkable |
| `TVS-000013/443-depth256-h0-i0` | 36 | `fxmss_node` | `tree_depth outside UInt8` | not checkable |
| `TVS-000013/443-depth256-h0-i1` | 37 | `fxmss_node` | `tree_depth outside UInt8` | not checkable |
| `TVS-000013/443-b3-h252-ineg1` | 38 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000013/443-pkseed-15` | 39 | `fxmss_node` | `pk_seed has 15 bytes, needs 16` | not checkable |

### `TVS-000015/vectors.jsonl` (10 pass, 0 fail, 16 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000015/445-u3-l254-i1` | 1 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-u3-l253-i1` | 2 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-u3-l252-i0` | 3 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-b1-l254-i0` | 4 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-b3-l252-i7` | 5 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-u255-l0-i0` | 6 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-l255-514` | 7 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000015/445-l254-i2` | 8 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-l254-imax` | 9 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-u3-counter0` | 10 | `fxmss_pubkey_from_sig` | `observed.r1_reference.result` | pass |
| `TVS-000015/445-u3-badsib` | 11 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000015/445-digest-31` | 12 | `fxmss_pubkey_from_sig` | `digest has 31 bytes, needs 32` | not checkable |
| `TVS-000015/445-len-529` | 13 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000015/445-len-531` | 14 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 531 bytes, needs 530` | not checkable |
| `TVS-000015/445-len-546` | 15 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 546 bytes, needs 530` | not checkable |
| `TVS-000015/445-len-514-h254` | 16 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000015/445-empty` | 17 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000015/445-s253-at-h254` | 18 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 546 bytes, needs 530` | not checkable |
| `TVS-000015/445-len-4593-h0` | 19 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 4593 bytes, needs 4594` | not checkable |
| `TVS-000015/445-len-4595-h0` | 20 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000015/445-s0-at-h1` | 21 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 4594 bytes, needs 4578` | not checkable |
| `TVS-000015/445-h256-498` | 22 | `fxmss_pubkey_from_sig` | `leaf_height outside UInt8` | not checkable |
| `TVS-000015/445-h256-514` | 23 | `fxmss_pubkey_from_sig` | `leaf_height outside UInt8` | not checkable |
| `TVS-000015/445-hneg1-4610` | 24 | `fxmss_pubkey_from_sig` | `leaf_height outside UInt8` | not checkable |
| `TVS-000015/445-ineg1` | 25 | `fxmss_pubkey_from_sig` | `leaf_index outside UInt64` | not checkable |
| `TVS-000015/445-i2p64` | 26 | `fxmss_pubkey_from_sig` | `leaf_index outside UInt64` | not checkable |

### `TVS-000016/vectors.jsonl` (9 pass, 0 fail, 16 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000016/446-h14-i0` | 1 | `fors_node` | `node height exceeds 13` | not checkable |
| `TVS-000016/446-h2p32m1-i0` | 2 | `fors_node` | `node height exceeds 13` | not checkable |
| `TVS-000016/446-h2p32-i0` | 3 | `fors_node` | `node_height outside UInt32` | not checkable |
| `TVS-000016/446-h13-i10` | 4 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000016/446-h12-i20` | 5 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000016/446-h1-i40960` | 6 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000016/446-h0-i81920` | 7 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000016/446-h13-i2p32m1` | 8 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000016/446-h0-i2p32` | 9 | `fors_node` | `node_index outside UInt32` | not checkable |
| `TVS-000016/446-h0-i0` | 10 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h0-i81919` | 11 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h0-i8192` | 12 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h1-i40959` | 13 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h12-i19` | 14 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h13-i0` | 15 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h13-i9` | 16 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h13-i9-callermax` | 17 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h0-i0-typemax` | 18 | `fors_node` | `observed.r1_reference.hex` | pass |
| `TVS-000016/446-h0-ineg1` | 19 | `fors_node` | `node_index outside UInt32` | not checkable |
| `TVS-000016/446-hneg1` | 20 | `fors_node` | `node_height outside UInt32` | not checkable |
| `TVS-000016/446-layer256` | 21 | `fors_node` | `layer outside UInt8` | not checkable |
| `TVS-000016/446-tree2p64` | 22 | `fors_node` | `tree_address outside UInt64` | not checkable |
| `TVS-000016/446-kp2p32` | 23 | `fors_node` | `keypair_index outside UInt32` | not checkable |
| `TVS-000016/446-kpneg1` | 24 | `fors_node` | `keypair_index outside UInt32` | not checkable |
| `TVS-000016/446-skseed-15` | 25 | `fors_node` | `sk_seed has 15 bytes, needs 16` | not checkable |

### `TVS-000017/vectors.jsonl` (1 pass, 0 fail, 2 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000017/447-h-fxmss-shape2` | 19 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000017/447-h-fxmss-b65` | 20 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000017/447-h-fxmss-d0` | 21 | `fxmss_node` | `observed.r1_reference.hex` | pass |

### `TVS-000020/vectors.jsonl` (36 pass, 0 fail, 5 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000020/450-sf-min` | 1 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sf-max` | 2 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sl` | 3 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-ctx-255` | 4 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-empty-msg-ctx` | 5 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-u3-last-leaf` | 6 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-b8-idx255` | 7 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-u255-d9` | 8 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-u255-d65` | 9 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-ctx-256` | 10 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-ctx-256-pk-47` | 11 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-pk-0` | 12 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-pk-47` | 13 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-pk-49` | 14 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-pk-82-seckey` | 15 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sig-empty` | 16 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sig-1-00` | 17 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sig-1-ff` | 18 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sf-547` | 19 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sf-549` | 20 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sf-4618` | 21 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sf-4620` | 22 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sl-5776` | 23 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sl-5778` | 24 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-ind-254-to-253` | 25 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-ind-254-to-255` | 26 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-ind-0-to-1` | 27 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sl-ind-255-to-0` | 28 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-idx-2-depth1` | 29 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-idx-8-depth3` | 30 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-idx-7-depth3` | 31 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-counter-none` | 32 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-auth-flip` | 33 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-sl-other-sfroot` | 34 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000020/450-h-fxmsspk-530` | 35 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000020/450-h-fxmsspk-531` | 36 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 531 bytes, needs 530` | not checkable |
| `TVS-000020/450-h-fxmsspk-h253` | 37 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 530 bytes, needs 546` | not checkable |
| `TVS-000020/450-h-slhverify-ctx256` | 38 | `slh_dsa_verify` | `SLH-DSA context exceeds 255 bytes` | not checkable |
| `TVS-000020/450-h-htverify-tree2p36` | 39 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000020/450-h-htverify-leaf512` | 40 | `hypertree_verify` | `leaf index exceeds 511` | not checkable |
| `TVS-000020/450-h-htverify-max-inside` | 41 | `hypertree_verify` | `observed.r1_reference.result` | pass |

### `TVS-000022/vectors.jsonl` (19 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000022/compact-depth-8` | 1 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-9` | 2 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-16` | 3 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-17` | 4 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-24` | 5 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-25` | 6 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-32` | 7 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-33` | 8 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-40` | 9 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-41` | 10 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-48` | 11 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-49` | 12 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-56` | 13 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-57` | 14 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-64` | 15 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/compact-depth-65` | 16 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/balanced-index-255` | 17 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/balanced-index-256` | 18 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000022/stateless` | 19 | `shrincs_verify` | `expected (Boolean)` | pass |

### `TVS-000023/vectors.jsonl` (11 pass, 0 fail, 55 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000023/431-bxmss-5-sf-first` | 8 | `shrincs_verify` | `observed.r1_reference.verify` | pass |
| `TVS-000023/431-bxmss-5-sf-first-bad-pk-seed` | 9 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sf-first-bad-sl-root` | 10 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sf-first-bad-sf-root` | 11 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sf-last` | 12 | `shrincs_verify` | `observed.r1_reference.verify` | pass |
| `TVS-000023/431-bxmss-5-sf-last-bad-pk-seed` | 13 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sf-last-bad-sl-root` | 14 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sf-last-bad-sf-root` | 15 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sl` | 16 | `shrincs_verify` | `observed.r1_reference.verify` | pass |
| `TVS-000023/431-bxmss-5-sl-bad-sl-root` | 17 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-5-sl-bad-sf-root` | 18 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000023/431-bxmss-8-sf-first` | 19 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-first-bad-pk-seed` | 20 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-first-bad-sl-root` | 21 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-first-bad-sf-root` | 22 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-last` | 23 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-last-bad-pk-seed` | 24 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-last-bad-sl-root` | 25 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sf-last-bad-sf-root` | 26 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sl` | 27 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sl-bad-sl-root` | 28 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-bxmss-8-sl-bad-sf-root` | 29 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-first` | 30 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-first-bad-pk-seed` | 31 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-first-bad-sl-root` | 32 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-first-bad-sf-root` | 33 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-last` | 34 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-last-bad-pk-seed` | 35 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-last-bad-sl-root` | 36 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sf-last-bad-sf-root` | 37 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sl` | 38 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sl-bad-sl-root` | 39 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-5-sl-bad-sf-root` | 40 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-first` | 41 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-first-bad-pk-seed` | 42 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-first-bad-sl-root` | 43 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-first-bad-sf-root` | 44 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-last` | 45 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-last-bad-pk-seed` | 46 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-last-bad-sl-root` | 47 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sf-last-bad-sf-root` | 48 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sl` | 49 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sl-bad-sl-root` | 50 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-6-sl-bad-sf-root` | 51 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-first` | 52 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-first-bad-pk-seed` | 53 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-first-bad-sl-root` | 54 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-first-bad-sf-root` | 55 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-last` | 56 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-last-bad-pk-seed` | 57 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-last-bad-sl-root` | 58 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sf-last-bad-sf-root` | 59 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sl` | 60 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sl-bad-sl-root` | 61 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-8-sl-bad-sf-root` | 62 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-first` | 63 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-first-bad-pk-seed` | 64 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-first-bad-sl-root` | 65 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-first-bad-sf-root` | 66 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-last` | 67 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-last-bad-pk-seed` | 68 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-last-bad-sl-root` | 69 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sf-last-bad-sf-root` | 70 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sl` | 71 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sl-bad-sl-root` | 72 | `shrincs_verify` | `CSV public key unavailable` | not checkable |
| `TVS-000023/431-uxmss-255-sl-bad-sf-root` | 73 | `shrincs_verify` | `CSV public key unavailable` | not checkable |

### `TVS-000024/vectors.jsonl` (3 pass, 0 fail, 15 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000024/432-row1-verify` | 2 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row1-msg` | 4 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row1-idx` | 5 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row2-verify` | 6 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row2-msg` | 8 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row2-idx` | 9 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row3-verify` | 10 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row3-msg` | 12 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row3-idx` | 13 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row4-verify` | 14 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000024/432-row4-msg` | 16 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000024/432-row4-r` | 17 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000024/432-row5-verify` | 18 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row5-msg` | 20 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row5-idx` | 21 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row6-verify` | 22 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row6-msg` | 24 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |
| `TVS-000024/432-row6-idx` | 25 | `shrincs_verify` | `CSV base signature unavailable` | not checkable |

### `TVS-000025/vectors.jsonl` (41 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000025/433-case00` | 2 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case01` | 3 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case02` | 4 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case03` | 5 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case04` | 6 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case05` | 7 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case06` | 8 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case07` | 9 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case08` | 10 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case09` | 11 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case10` | 12 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case11` | 13 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case12` | 14 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case13` | 15 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case14` | 16 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case15` | 17 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case16` | 18 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case17` | 19 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case18` | 20 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case19` | 21 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case20` | 22 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case21` | 23 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case22` | 24 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case23` | 25 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case24` | 26 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case25` | 27 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case26` | 28 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case27` | 29 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case28` | 30 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case29` | 31 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case30` | 32 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case31` | 33 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case32` | 34 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case33` | 35 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case34` | 36 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case35` | 37 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case36` | 38 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case37` | 39 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case38` | 40 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case39` | 41 | `shrincs_verify` | `expected (Boolean)` | pass |
| `TVS-000025/433-case40` | 42 | `shrincs_verify` | `expected (Boolean)` | pass |

### `TVS-000026/vectors.jsonl` (12 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000026/305-sl-leaf511-l0l1-verify` | 12 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-sl-leaf511-l2-verify` | 13 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-sl-leaf511-l3l4-verify` | 14 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-sf-b1-c0-verify` | 15 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-sf-b1-c1-verify` | 16 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-sf-u255-c254-verify` | 17 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-sf-b8-c255-ctx255-verify` | 18 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-vf-ctr65535` | 19 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-vf-d255-imax-ctr65535` | 20 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-neg-optrand-15-verify` | 22 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-neg-optrand-17-verify` | 24 | `shrincs_verify` | `observed.r1_reference.result` | pass |
| `TVS-000026/305-neg-optrand-0-verify` | 26 | `shrincs_verify` | `observed.r1_reference.result` | pass |

### `TVS-000027/vectors.jsonl` (22 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000027/neg-b0` | 1 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000027/neg-b-minus1` | 2 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000027/neg-outlen0` | 3 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000027/neg-outlen-minus1` | 4 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000027/neg-both-zero` | 5 | `base_2b` | `expected (precondition)` | pass |
| `TVS-000027/bound-b1-outlen1-msb1` | 6 | `base_2b` | `expected` | pass |
| `TVS-000027/bound-b1-outlen8` | 7 | `base_2b` | `expected` | pass |
| `TVS-000027/bound-b4-outlen1-max` | 8 | `base_2b` | `expected` | pass |
| `TVS-000027/bound-b4-outlen3-checksum` | 9 | `base_2b` | `expected` | pass |
| `TVS-000027/bound-b4-outlen32-wots` | 10 | `base_2b` | `expected` | pass |
| `TVS-000027/bound-b13-outlen10-fors-max` | 11 | `base_2b` | `expected` | pass |
| `TVS-000027/short-x-empty-b4-n2` | 12 | `base_2b` | `expected` | pass |
| `TVS-000027/short-x-1byte-b4-n3` | 13 | `base_2b` | `expected` | pass |
| `TVS-000027/short-x-nonbyte-b5-n3` | 14 | `base_2b` | `expected` | pass |
| `TVS-000027/short-x-fors-16bytes` | 15 | `base_2b` | `expected` | pass |
| `TVS-000027/overlong-x-trailing-bits-ignored` | 16 | `base_2b` | `expected` | pass |
| `TVS-000027/wide-b24-wallet-max` | 17 | `base_2b` | `expected` | pass |
| `TVS-000027/wide-b25-above-wallet-debug` | 18 | `base_2b` | `expected` | pass |
| `TVS-000027/wide-b32-u32-max` | 19 | `base_2b` | `expected` | pass |
| `TVS-000027/wide-b33-u32-truncation` | 20 | `base_2b` | `expected` | pass |
| `TVS-000027/wide-b57-u64-boundary` | 21 | `base_2b` | `expected` | pass |
| `TVS-000027/wide-b65-u64-shift-loss` | 22 | `base_2b` | `expected` | pass |

### `TVS-000028/vectors.jsonl` (2 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000028/pos-caller-verify-roundtrip` | 25 | `wots_tw_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000028/pos-caller-verify-all-ff` | 26 | `wots_tw_pubkey_from_sig` | `observed.r1_reference.hex` | pass |

### `TVS-000031/vectors.jsonl` (6 pass, 0 fail, 20 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000031/neg-height-10` | 1 | `xmss_node` | `node height exceeds 9` | not checkable |
| `TVS-000031/neg-height-u32max` | 2 | `xmss_node` | `node height exceeds 9` | not checkable |
| `TVS-000031/neg-height-2p32` | 3 | `xmss_node` | `node_height outside UInt32` | not checkable |
| `TVS-000031/neg-h0-idx-512` | 4 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000031/neg-h1-idx-256` | 5 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000031/neg-h2-idx-128` | 6 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000031/neg-h8-idx-2` | 7 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000031/neg-h9-idx-1` | 8 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000031/neg-h0-idx-u32max` | 9 | `xmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000031/neg-height-minus1` | 10 | `xmss_node` | `node_height outside UInt32` | not checkable |
| `TVS-000031/neg-idx-minus1-h0` | 11 | `xmss_node` | `node_index outside UInt32` | not checkable |
| `TVS-000031/neg-idx-2p32-h0` | 12 | `xmss_node` | `node_index outside UInt32` | not checkable |
| `TVS-000031/neg-layer-minus1` | 13 | `xmss_node` | `layer outside UInt8` | not checkable |
| `TVS-000031/neg-layer-256` | 14 | `xmss_node` | `layer outside UInt8` | not checkable |
| `TVS-000031/neg-tree-minus1` | 15 | `xmss_node` | `tree_address outside UInt64` | not checkable |
| `TVS-000031/neg-tree-2p64` | 16 | `xmss_node` | `tree_address outside UInt64` | not checkable |
| `TVS-000031/neg-skseed-15b` | 17 | `xmss_node` | `sk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000031/neg-skseed-17b` | 18 | `xmss_node` | `sk_seed has 17 bytes, needs 16` | not checkable |
| `TVS-000031/neg-pkseed-15b` | 19 | `xmss_node` | `pk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000031/neg-pkseed-17b` | 20 | `xmss_node` | `pk_seed has 17 bytes, needs 16` | not checkable |
| `TVS-000031/pos-h0-idx-0` | 21 | `xmss_node` | `expected.output_hex` | pass |
| `TVS-000031/pos-h0-idx-511` | 22 | `xmss_node` | `expected.output_hex` | pass |
| `TVS-000031/pos-h0-idx-511-max-layer-tree` | 23 | `xmss_node` | `expected.output_hex` | pass |
| `TVS-000031/pos-h1-idx-0` | 24 | `xmss_node` | `expected.output_hex` | pass |
| `TVS-000031/pos-h1-idx-255` | 25 | `xmss_node` | `expected.output_hex` | pass |
| `TVS-000031/pos-h2-idx-127` | 26 | `xmss_node` | `expected.output_hex` | pass |

### `TVS-000033/vectors.jsonl` (3 pass, 0 fail, 18 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000033/ti-2p36` | 1 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000033/ti-u64max` | 2 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000033/ti-2p64` | 3 | `hypertree_verify` | `tree_index outside UInt64` | not checkable |
| `TVS-000033/ti-neg1` | 4 | `hypertree_verify` | `tree_index outside UInt64` | not checkable |
| `TVS-000033/li-512` | 5 | `hypertree_verify` | `leaf index exceeds 511` | not checkable |
| `TVS-000033/li-u32max` | 6 | `hypertree_verify` | `leaf index exceeds 511` | not checkable |
| `TVS-000033/li-2p32` | 7 | `hypertree_verify` | `leaf_index outside UInt32` | not checkable |
| `TVS-000033/li-neg1` | 8 | `hypertree_verify` | `leaf_index outside UInt32` | not checkable |
| `TVS-000033/both-out` | 9 | `hypertree_verify` | `tree index exceeds 36 bits` | not checkable |
| `TVS-000033/sig-short-3519` | 10 | `hypertree_verify` | `hypertree signature has 3519 bytes, needs 3520` | not checkable |
| `TVS-000033/sig-empty-0` | 11 | `hypertree_verify` | `hypertree signature has 0 bytes, needs 3520` | not checkable |
| `TVS-000033/sig-long-3521` | 12 | `hypertree_verify` | `hypertree signature has 3521 bytes, needs 3520` | not checkable |
| `TVS-000033/msg-short-15-zero` | 13 | `hypertree_verify` | `message has 15 bytes, needs 16` | not checkable |
| `TVS-000033/msg-long-17` | 14 | `hypertree_verify` | `message has 17 bytes, needs 16` | not checkable |
| `TVS-000033/pkseed-short-15` | 15 | `hypertree_verify` | `pk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000033/pkseed-long-17` | 16 | `hypertree_verify` | `pk_seed has 17 bytes, needs 16` | not checkable |
| `TVS-000033/slroot-short-15` | 17 | `hypertree_verify` | `sl_root has 15 bytes, needs 16` | not checkable |
| `TVS-000033/slroot-long-17` | 18 | `hypertree_verify` | `sl_root has 17 bytes, needs 16` | not checkable |
| `TVS-000033/valid-lower-edge` | 19 | `hypertree_verify` | `observed.r1_reference.result` | pass |
| `TVS-000033/valid-upper-edge` | 20 | `hypertree_verify` | `observed.r1_reference.result` | pass |
| `TVS-000033/valid-wrong-root` | 21 | `hypertree_verify` | `observed.r1_reference.result` | pass |

### `TVS-000034/vectors.jsonl` (7 pass, 0 fail, 16 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000034/440-kp-512` | 1 | `xmss_pubkey_from_sig` | `XMSS leaf index exceeds 511` | not checkable |
| `TVS-000034/440-kp-513` | 2 | `xmss_pubkey_from_sig` | `XMSS leaf index exceeds 511` | not checkable |
| `TVS-000034/440-kp-65535` | 3 | `xmss_pubkey_from_sig` | `XMSS leaf index exceeds 511` | not checkable |
| `TVS-000034/440-kp-u32max` | 4 | `xmss_pubkey_from_sig` | `XMSS leaf index exceeds 511` | not checkable |
| `TVS-000034/440-kp-2p32` | 5 | `xmss_pubkey_from_sig` | `keypair_index outside UInt32` | not checkable |
| `TVS-000034/440-kp-512-short-sig` | 6 | `xmss_pubkey_from_sig` | `XMSS signature has 0 bytes, needs 704` | not checkable |
| `TVS-000034/440-kp-neg1` | 7 | `xmss_pubkey_from_sig` | `keypair_index outside UInt32` | not checkable |
| `TVS-000034/440-layer-256` | 8 | `xmss_pubkey_from_sig` | `layer outside UInt8` | not checkable |
| `TVS-000034/440-layer-neg1` | 9 | `xmss_pubkey_from_sig` | `layer outside UInt8` | not checkable |
| `TVS-000034/440-tree-2p64` | 10 | `xmss_pubkey_from_sig` | `tree_address outside UInt64` | not checkable |
| `TVS-000034/440-tree-neg1` | 11 | `xmss_pubkey_from_sig` | `tree_address outside UInt64` | not checkable |
| `TVS-000034/440-sig-703` | 12 | `xmss_pubkey_from_sig` | `XMSS signature has 703 bytes, needs 704` | not checkable |
| `TVS-000034/440-sig-705` | 13 | `xmss_pubkey_from_sig` | `XMSS signature has 705 bytes, needs 704` | not checkable |
| `TVS-000034/440-msg-15` | 14 | `xmss_pubkey_from_sig` | `message has 15 bytes, needs 16` | not checkable |
| `TVS-000034/440-msg-17` | 15 | `xmss_pubkey_from_sig` | `message has 17 bytes, needs 16` | not checkable |
| `TVS-000034/440-pkseed-15` | 16 | `xmss_pubkey_from_sig` | `pk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000034/440-valid-kp-0-roundtrip` | 17 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |
| `TVS-000034/440-valid-kp-1-roundtrip` | 18 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |
| `TVS-000034/440-valid-kp-511-roundtrip` | 19 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |
| `TVS-000034/440-valid-synth-kp-0` | 20 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |
| `TVS-000034/440-valid-synth-kp-511` | 21 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |
| `TVS-000034/440-valid-layer-4-tree-max36` | 22 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |
| `TVS-000034/440-valid-layer-255-tree-u64max` | 23 | `xmss_pubkey_from_sig` | `observed.r1_reference.output_hex` | pass |

### `TVS-000036/vectors.jsonl` (20 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `036-u8-below` | 1 | `uint_be` | `expected` | pass |
| `036-u8-zero` | 2 | `uint_be` | `expected` | pass |
| `036-u8-order` | 3 | `uint_be` | `expected` | pass |
| `036-u8-last` | 4 | `uint_be` | `expected` | pass |
| `036-u8-above` | 5 | `uint_be` | `expected` | pass |
| `036-u16-below` | 6 | `uint_be` | `expected` | pass |
| `036-u16-zero` | 7 | `uint_be` | `expected` | pass |
| `036-u16-order` | 8 | `uint_be` | `expected` | pass |
| `036-u16-last` | 9 | `uint_be` | `expected` | pass |
| `036-u16-above` | 10 | `uint_be` | `expected` | pass |
| `036-u32-below` | 11 | `uint_be` | `expected` | pass |
| `036-u32-zero` | 12 | `uint_be` | `expected` | pass |
| `036-u32-order` | 13 | `uint_be` | `expected` | pass |
| `036-u32-last` | 14 | `uint_be` | `expected` | pass |
| `036-u32-above` | 15 | `uint_be` | `expected` | pass |
| `036-u64-below` | 16 | `uint_be` | `expected` | pass |
| `036-u64-zero` | 17 | `uint_be` | `expected` | pass |
| `036-u64-order` | 18 | `uint_be` | `expected` | pass |
| `036-u64-last` | 19 | `uint_be` | `expected` | pass |
| `036-u64-above` | 20 | `uint_be` | `expected` | pass |

### `TVS-000038/vectors.jsonl` (6 pass, 0 fail, 15 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000038/445-sig-short-1` | 1 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000038/445-sig-long-1` | 2 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 531 bytes, needs 530` | not checkable |
| `TVS-000038/445-sig-empty` | 3 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000038/445-sig-wots-only-h254` | 4 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000038/445-sig-height-mismatch` | 5 | `fxmss_pubkey_from_sig` | `FXMSS signature at given height has 530 bytes, needs 546` | not checkable |
| `TVS-000038/445-sig-over-max` | 6 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |
| `TVS-000038/445-height-256` | 7 | `fxmss_pubkey_from_sig` | `leaf_height outside UInt8` | not checkable |
| `TVS-000038/445-height-neg1` | 8 | `fxmss_pubkey_from_sig` | `leaf_height outside UInt8` | not checkable |
| `TVS-000038/445-index-neg1` | 9 | `fxmss_pubkey_from_sig` | `leaf_index outside UInt64` | not checkable |
| `TVS-000038/445-index-2p64` | 10 | `fxmss_pubkey_from_sig` | `leaf_index outside UInt64` | not checkable |
| `TVS-000038/445-digest-31` | 11 | `fxmss_pubkey_from_sig` | `digest has 31 bytes, needs 32` | not checkable |
| `TVS-000038/445-digest-33` | 12 | `fxmss_pubkey_from_sig` | `digest has 33 bytes, needs 32` | not checkable |
| `TVS-000038/445-pkseed-15` | 13 | `fxmss_pubkey_from_sig` | `pk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000038/445-pkseed-17` | 14 | `fxmss_pubkey_from_sig` | `pk_seed has 17 bytes, needs 16` | not checkable |
| `TVS-000038/445-bad-wotsc-sum` | 15 | `fxmss_pubkey_from_sig` | `observed.r1_reference.result` | pass |
| `TVS-000038/445-h254-i1-valid` | 16 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000038/445-h253-i2-valid` | 17 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000038/445-h0-i0-max-valid` | 18 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000038/445-h0-u64max-valid` | 19 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000038/445-h254-u64max-valid` | 20 | `fxmss_pubkey_from_sig` | `observed.r1_reference.hex` | pass |
| `TVS-000038/445-h255-i0-depth0` | 21 | `fxmss_pubkey_from_sig` | `FXMSS signature outside 530–4594 bytes` | not checkable |

### `TVS-000040/vectors.jsonl` (13 pass, 0 fail, 28 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000040/443-shape-2` | 1 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000040/443-shape-255` | 2 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000040/443-shape-neg1` | 3 | `fxmss_node` | `tree_shape outside UInt8` | not checkable |
| `TVS-000040/443-shape-2-precedence` | 4 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000040/443-u-depth-exceed-by1` | 5 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000040/443-b-depth-exceed-by1` | 6 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000040/443-u-d0-h254` | 7 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000040/443-b-d64-h190` | 8 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000040/443-depth-precedes-idx` | 9 | `fxmss_node` | `node below tree depth` | not checkable |
| `TVS-000040/443-root-idx1-u` | 10 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000040/443-root-idx1-b` | 11 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000040/443-b-d3-h252-idx8` | 12 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000040/443-b-d3-h254-idx2` | 13 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000040/443-u-d3-h254-idx2` | 14 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000040/443-idx-precedes-bxmss-depth` | 15 | `fxmss_node` | `node index out of range at this height` | not checkable |
| `TVS-000040/443-b-d65-root` | 16 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000040/443-b-d255-root` | 17 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000040/443-b-d65-leaf` | 18 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000040/443-u-d3-h253-idx2` | 19 | `fxmss_node` | `index outside unbalanced tree` | not checkable |
| `TVS-000040/443-u-d3-h252-idx3` | 20 | `fxmss_node` | `index outside unbalanced tree` | not checkable |
| `TVS-000040/443-u-d255-h0-idx2` | 21 | `fxmss_node` | `index outside unbalanced tree` | not checkable |
| `TVS-000040/443-idx-neg1-u` | 22 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000040/443-idx-neg1-b` | 23 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000040/443-height-256` | 24 | `fxmss_node` | `node_height outside UInt8` | not checkable |
| `TVS-000040/443-height-neg1-u255` | 25 | `fxmss_node` | `node_height outside UInt8` | not checkable |
| `TVS-000040/443-depth-256-u-leaf` | 26 | `fxmss_node` | `tree_depth outside UInt8` | not checkable |
| `TVS-000040/443-depth-neg1-u` | 27 | `fxmss_node` | `tree_depth outside UInt8` | not checkable |
| `TVS-000040/443-idx-2p64-b64` | 28 | `fxmss_node` | `node_index outside UInt64` | not checkable |
| `TVS-000040/443-pos-u-d1-root` | 29 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-u-d1-lchild` | 30 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-u-d1-rchild` | 31 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-b-d1-root` | 32 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-u-d3-root` | 33 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-u-d3-rleaf-d1` | 34 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-b-d3-root` | 35 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-b-d3-maxleaf` | 36 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-b-d64-maxleaf` | 37 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-u-d255-leaf0` | 38 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-pos-u-d255-leaf1` | 39 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-depth0-u-root-accepted` | 40 | `fxmss_node` | `observed.r1_reference.hex` | pass |
| `TVS-000040/443-depth0-b-root-accepted` | 41 | `fxmss_node` | `observed.r1_reference.hex` | pass |

### `TVS-000041/vectors.jsonl` (9 pass, 0 fail, 23 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000041/neg-height-14` | 1 | `fors_node` | `node height exceeds 13` | not checkable |
| `TVS-000041/neg-height-15` | 2 | `fors_node` | `node height exceeds 13` | not checkable |
| `TVS-000041/neg-height-u32max` | 3 | `fors_node` | `node height exceeds 13` | not checkable |
| `TVS-000041/neg-height-u32overflow` | 4 | `fors_node` | `node_height outside UInt32` | not checkable |
| `TVS-000041/neg-index-h0-81920` | 5 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000041/neg-index-h1-40960` | 6 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000041/neg-index-h2-20480` | 7 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000041/neg-index-h12-20` | 8 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000041/neg-index-h13-10` | 9 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000041/neg-index-h13-u32max` | 10 | `fors_node` | `node index out of range at this height` | not checkable |
| `TVS-000041/neg-index-h0-u32overflow` | 11 | `fors_node` | `node_index outside UInt32` | not checkable |
| `TVS-000041/neg-type-height-minus1` | 12 | `fors_node` | `node_height outside UInt32` | not checkable |
| `TVS-000041/neg-type-index-minus1` | 13 | `fors_node` | `node_index outside UInt32` | not checkable |
| `TVS-000041/neg-type-layer-minus1` | 14 | `fors_node` | `layer outside UInt8` | not checkable |
| `TVS-000041/neg-type-layer-256` | 15 | `fors_node` | `layer outside UInt8` | not checkable |
| `TVS-000041/neg-type-tree-minus1` | 16 | `fors_node` | `tree_address outside UInt64` | not checkable |
| `TVS-000041/neg-type-tree-2p64` | 17 | `fors_node` | `tree_address outside UInt64` | not checkable |
| `TVS-000041/neg-type-keypair-minus1` | 18 | `fors_node` | `keypair_index outside UInt32` | not checkable |
| `TVS-000041/neg-type-keypair-2p32` | 19 | `fors_node` | `keypair_index outside UInt32` | not checkable |
| `TVS-000041/neg-type-skseed-15` | 20 | `fors_node` | `sk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000041/neg-type-skseed-17` | 21 | `fors_node` | `sk_seed has 17 bytes, needs 16` | not checkable |
| `TVS-000041/neg-type-pkseed-15` | 22 | `fors_node` | `pk_seed has 15 bytes, needs 16` | not checkable |
| `TVS-000041/neg-type-pkseed-17` | 23 | `fors_node` | `pk_seed has 17 bytes, needs 16` | not checkable |
| `TVS-000041/pos-h0-i0` | 24 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h0-i8192` | 25 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h0-i81919` | 26 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h1-i0` | 27 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h1-i40959` | 28 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h2-i0` | 29 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h2-i20479` | 30 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h0-i0-callermax` | 31 | `fors_node` | `observed.r1_spec_model.hex` | pass |
| `TVS-000041/pos-h0-i0-typemax` | 32 | `fors_node` | `observed.r1_spec_model.hex` | pass |

### `TVS-000044/vectors.jsonl` (2 pass, 0 fail, 2 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000044/helper-fxmss-node-shape2` | 32 | `fxmss_node` | `undefined tree shape` | not checkable |
| `TVS-000044/helper-fxmss-node-bxmss-d65` | 33 | `fxmss_node` | `balanced depth exceeds 64` | not checkable |
| `TVS-000044/helper-fxmss-node-uxmss-d0` | 34 | `fxmss_node` | `expected.node` | pass |
| `TVS-000044/helper-fxmss-node-bxmss-d0` | 35 | `fxmss_node` | `expected.node` | pass |

### `TVS-000049/vectors.jsonl` (45 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000049/valid-d1-i0` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d1-imax` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d7-i0` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d7-imax` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d8-i0` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d8-imax` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d9-i0` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d9-imax` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d31-i0` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d31-imax` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d32-i0` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d32-imax` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d33-i0` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d33-imax` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d63-i0` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d63-imax` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d64-i0` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d64-imax` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d65-i0` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d65-imax` | 20 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d128-i0` | 21 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d128-imax` | 22 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d255-i0` | 23 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d255-imax` | 24 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d64-bit63` | 25 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d65-bit63` | 26 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-d66-bit63` | 27 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-range-d1` | 28 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-range-d7` | 29 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-range-d9` | 30 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-range-d31` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-range-d33` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-range-d63` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-sum-d1` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-sum-d16` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-ctx0` | 36 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-ctx21` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/valid-ctx255` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-ctx256` | 39 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-len-plus1` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-len-minus1` | 41 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-empty` | 42 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-pk47` | 43 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-pk49` | 44 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000049/reject-indicator-other` | 45 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000050/vectors.jsonl` (42 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000050/counter-min-0` | 1 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-min-255` | 2 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-min-256` | 3 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-min-256-le-swap` | 4 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-max-65535-valid` | 5 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-max-65535-badsum-239` | 6 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-max-65535-badsum-241` | 7 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/counter-main4b-min-0-rejected-by-8b` | 8 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/nonminimal-c1-base` | 9 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/nonminimal-c2-counter-swap` | 10 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/nonminimal-c2-valid-chains` | 11 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/dual-valid-4b-8b-same-counter-0` | 12 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/badsum-239-chain0-zero` | 13 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/badsum-241-chain0-max` | 14 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/badsum-239-chain31-zero` | 15 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/badsum-241-chain31-max` | 16 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/chain0-bitflip-recovers-wrong-pk` | 17 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/chain31-bitflip-recovers-wrong-pk` | 18 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-uxmss-d0-h255-i0` | 19 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-bxmss-d0-h255-i0` | 20 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-uxmss-d1-h254-i0` | 21 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-bxmss-d1-h254-i1` | 22 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-uxmss-d64-h191-i_u32max` | 23 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-bxmss-d64-h191-i_u32max_plus1` | 24 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-uxmss-d64-h191-i_asym` | 25 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-bxmss-d64-h191-i_u64max` | 26 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-uxmss-d255-h0-i0` | 27 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-bxmss-d255-h0-i_u32max` | 28 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-uxmss-d255-h0-i_u32max_plus1` | 29 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/coord-bxmss-d255-h0-i_u64max` | 30 | `wots_c_pubkey_from_sig` | `expected.recovered_pk_8byte` | pass |
| `TVS-000050/verify-e2e-counter0-d1` | 31 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-counter0-d1` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000050/verify-e2e-counter256-d64-u32p1` | 32 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-counter256-d64-u32p1` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000050/verify-e2e-nonminimal-c2-valid-d64` | 33 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-nonminimal-c2-valid-d64` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000050/verify-e2e-nonminimal-c2-swap-d64` | 34 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-nonminimal-c2-swap-d64` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000050/verify-e2e-badsum239-d255` | 35 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-badsum239-d255` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000050/verify-e2e-extra-chains-32-35-d1` | 36 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-extra-chains-32-35-d1` | 36 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000054/vectors.jsonl` (75 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000054/adrs-prf-min-zero` | 1 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-bal-d1-c14` | 2 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-unbal-d8-ff` | 3 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-bal-d32-100` | 4 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-bal-d63-u32max` | 5 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-bal-d64-u32plus1` | 6 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-unbal-d128-i63max` | 7 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-unbal-d255-u64max` | 8 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-bal-d65-raw` | 9 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-prf-bal-d255-raw` | 10 | `adrs_wots_c_prf` | `expected.adrs` | pass |
| `TVS-000054/adrs-hash-zero` | 11 | `adrs_wots_c_hash` | `expected.adrs` | pass |
| `TVS-000054/adrs-hash-c14-h14` | 12 | `adrs_wots_c_hash` | `expected.adrs` | pass |
| `TVS-000054/adrs-hash-c15-h15` | 13 | `adrs_wots_c_hash` | `expected.adrs` | pass |
| `TVS-000054/adrs-hash-c31-h35` | 14 | `adrs_wots_c_hash` | `expected.adrs` | pass |
| `TVS-000054/adrs-hash-c35-highbit` | 15 | `adrs_wots_c_hash` | `expected.adrs` | pass |
| `TVS-000054/adrs-hash-allmax` | 16 | `adrs_wots_c_hash` | `expected.adrs` | pass |
| `TVS-000054/adrs-wots-c-pk-max` | 17 | `adrs_wots_c_pk` | `expected.adrs` | pass |
| `TVS-000054/adrs-wots-c-grind-highbit` | 18 | `adrs_wots_c_grind` | `expected.adrs` | pass |
| `TVS-000054/adrs-fxmss-tree-boundary` | 19 | `adrs_fxmss_tree` | `expected.adrs` | pass |
| `TVS-000054/adrs-wots-tw-hash-c34-h15` | 20 | `adrs_wots_tw_hash` | `expected.adrs` | pass |
| `TVS-000054/sha256-len-0` | 27 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-1-0x80` | 28 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-54` | 29 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-55` | 30 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-56` | 31 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-57` | 32 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-63` | 33 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-64` | 34 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-65` | 35 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-112-hgrind4` | 36 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-116-hgrind8` | 37 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-119` | 38 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-120` | 39 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-127` | 40 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-128` | 41 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-129` | 42 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-598-tsf32` | 43 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-631` | 44 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-632` | 45 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-640` | 46 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-646-tsl35` | 47 | `sha256` | `expected` | pass |
| `TVS-000054/sha256-len-662-tsf36` | 48 | `sha256` | `expected` | pass |
| `TVS-000054/thash-msglen-0` | 49 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m16-allzero` | 50 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m16-allff` | 51 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m16-highbit-80` | 52 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m16-nibbles-0ff0` | 53 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m33-rem55` | 55 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m34-rem56` | 56 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m41-rem63` | 57 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m42-rem0` | 58 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m43-rem1` | 59 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m481-rem55` | 60 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m482-rem56` | 61 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m490-rem0` | 62 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m512-tsf-max` | 63 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/thash-m512-tsf-allff` | 64 | `thash` | `expected.full_sha256, out16, total_preimage_len, rem_mod_64` | pass |
| `TVS-000054/hgrind-ctr-0-allzero` | 67 | `h_grind` | `expected.out16_pad8, nibble_sum_pad8, constant_sum_hit_pad8` | pass |
| `TVS-000054/hgrind-ctr-1-allff` | 68 | `h_grind` | `expected.out16_pad8, nibble_sum_pad8, constant_sum_hit_pad8` | pass |
| `TVS-000054/hgrind-ctr-00ff-nibbles` | 69 | `h_grind` | `expected.out16_pad8, nibble_sum_pad8, constant_sum_hit_pad8` | pass |
| `TVS-000054/hgrind-ctr-0100-carry` | 70 | `h_grind` | `expected.out16_pad8, nibble_sum_pad8, constant_sum_hit_pad8` | pass |
| `TVS-000054/hgrind-ctr-8000-msb` | 71 | `h_grind` | `expected.out16_pad8, nibble_sum_pad8, constant_sum_hit_pad8` | pass |
| `TVS-000054/hgrind-ctr-ffff-max` | 72 | `h_grind` | `expected.out16_pad8, nibble_sum_pad8, constant_sum_hit_pad8` | pass |
| `TVS-000054/wots-c-rt-allzero` | 73 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-rt-allff-max` | 74 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-rt-highbit-80` | 75 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-rt-nibbles-0ff0` | 76 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-rt-aa55-u32max` | 77 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-rt-idx-100` | 78 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-rt-idx-ff` | 79 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000054/wots-c-reject-non-const-sum` | 80 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000054/wots-c-reject-ctr-ffff` | 81 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000054/wots-c-reject-crosspad-4b-on-8b` | 82 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000054/wots-c-mut-chain0-msb` | 83 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000054/wots-c-mut-chain31-lsb` | 84 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |

### `TVS-000055/vectors.jsonl` (51 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000055/e2e-sign-bxmss-d1-ctr0` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d1-ctr1` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d1-ctr2` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d8-ctr255` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d9-ctr255` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d9-ctr256` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d12-ctr0` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-bxmss-d12-ctr4095` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-uxmss-d1-ctr0` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-uxmss-d1-ctr1` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-uxmss-d8-ctr8` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-uxmss-d64-ctr64` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/e2e-sign-uxmss-d255-ctr255` | 21 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/slh-det-ctx0` | 22 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/slh-det-ctx1-00` | 23 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/slh-det-ctx255` | 24 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/slh-hedged-ctx0` | 25 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/slh-hedged-ctx1-00` | 26 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/slh-hedged-ctx255` | 27 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d33-i0` | 28 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d33-i2p32m1` | 29 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d33-i2p32` | 30 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d63-i2p63m1` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d64-i0` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d64-i2p63m1` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d64-i2p63` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d64-i2p64m1` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d128-i2p64m1` | 36 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/valid-synth-d255-i2p64m1` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-highbits-d9-0x0200` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-highbits-d9-0x8000` | 39 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-highbits-d33-2p33` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-highbits-d33-msb` | 41 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-highbits-d63-2p63` | 42 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-highbits-d63-u64max` | 43 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-auth-trunc16-d9` | 44 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-auth-append16-d9` | 45 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-auth-trunc16-d64` | 46 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-auth-append16-d64` | 47 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-empty-sig` | 48 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-len-minus1` | 49 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-len-plus1` | 50 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-pk47` | 51 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-pk49` | 52 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-bitflip-auth-d64` | 53 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-swap-auth-d64` | 54 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-wrong-slroot-d9` | 55 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-wotsc-badsum-d9` | 56 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-sf-ctx256` | 57 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-slh-ctx-mismatch` | 58 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000055/neg-slh-wrong-sfroot` | 59 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000059/vectors.jsonl` (55 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000059/bxmss-d1-c0` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d1-c0-neg-sig` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d1-c1` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d4-c0` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d4-c15` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d12-c0` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d12-c255` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d12-c256` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d12-c4095` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/bxmss-d12-c4095-neg-sig` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d1-c0` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d1-c1` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d64-c0` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d64-c63` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d64-c64` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d128-c127` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d128-c128` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d255-c0` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d255-c254` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d255-c255` | 20 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/uxmss-d255-c255-neg-msg` | 21 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b33-i0` | 22 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b33-i2p32m1` | 23 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b33-i2p32` | 24 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b33-i2p32-neg-idx` | 25 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b33-i2p32-neg-sib` | 26 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b33-imax` | 27 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b63-i0` | 28 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b63-i2p32` | 29 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b63-i2p63m1` | 30 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b63-i2p63m1-neg-idx` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b63-i2p63m1-neg-sib` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b64-i0` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b64-i2p32` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b64-i2p63m1` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b64-i2p64m1` | 36 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b64-i2p64m1-neg-idx` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-b64-i2p64m1-neg-sib` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-u64-h191-i0` | 39 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/ext-u255-h0-i0` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-base` | 41 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-highbit-0200` | 42 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-highbit-8000` | 43 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d1-highbit-02` | 44 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-trunc16` | 45 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-ext16` | 46 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-trunc1` | 47 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-ctx256` | 48 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/neg-d9-pk47` | 49 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/sl-det-ctx0` | 50 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/sl-det-ctx255` | 51 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/sl-hedged-ctx1-00` | 52 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/sl-hedged-ctx255` | 53 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/sl-hedged-ctx255-neg-ctx` | 54 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000059/sl-hedged-ctx255-neg-sig` | 55 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000060/vectors-sweep-f.jsonl` (256 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000060/f-height-000` | 1 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-001` | 2 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-002` | 3 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-003` | 4 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-004` | 5 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-005` | 6 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-006` | 7 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-007` | 8 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-008` | 9 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-009` | 10 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-010` | 11 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-011` | 12 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-012` | 13 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-013` | 14 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-014` | 15 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-015` | 16 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-016` | 17 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-017` | 18 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-018` | 19 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-019` | 20 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-020` | 21 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-021` | 22 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-022` | 23 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-023` | 24 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-024` | 25 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-025` | 26 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-026` | 27 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-027` | 28 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-028` | 29 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-029` | 30 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-030` | 31 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-031` | 32 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-032` | 33 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-033` | 34 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-034` | 35 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-035` | 36 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-036` | 37 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-037` | 38 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-038` | 39 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-039` | 40 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-040` | 41 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-041` | 42 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-042` | 43 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-043` | 44 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-044` | 45 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-045` | 46 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-046` | 47 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-047` | 48 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-048` | 49 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-049` | 50 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-050` | 51 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-051` | 52 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-052` | 53 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-053` | 54 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-054` | 55 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-055` | 56 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-056` | 57 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-057` | 58 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-058` | 59 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-059` | 60 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-060` | 61 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-061` | 62 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-062` | 63 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-063` | 64 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-064` | 65 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-065` | 66 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-066` | 67 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-067` | 68 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-068` | 69 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-069` | 70 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-070` | 71 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-071` | 72 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-072` | 73 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-073` | 74 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-074` | 75 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-075` | 76 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-076` | 77 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-077` | 78 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-078` | 79 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-079` | 80 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-080` | 81 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-081` | 82 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-082` | 83 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-083` | 84 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-084` | 85 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-085` | 86 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-086` | 87 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-087` | 88 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-088` | 89 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-089` | 90 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-090` | 91 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-091` | 92 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-092` | 93 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-093` | 94 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-094` | 95 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-095` | 96 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-096` | 97 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-097` | 98 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-098` | 99 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-099` | 100 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-100` | 101 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-101` | 102 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-102` | 103 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-103` | 104 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-104` | 105 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-105` | 106 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-106` | 107 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-107` | 108 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-108` | 109 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-109` | 110 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-110` | 111 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-111` | 112 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-112` | 113 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-113` | 114 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-114` | 115 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-115` | 116 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-116` | 117 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-117` | 118 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-118` | 119 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-119` | 120 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-120` | 121 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-121` | 122 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-122` | 123 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-123` | 124 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-124` | 125 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-125` | 126 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-126` | 127 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-127` | 128 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-128` | 129 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-129` | 130 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-130` | 131 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-131` | 132 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-132` | 133 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-133` | 134 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-134` | 135 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-135` | 136 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-136` | 137 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-137` | 138 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-138` | 139 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-139` | 140 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-140` | 141 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-141` | 142 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-142` | 143 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-143` | 144 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-144` | 145 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-145` | 146 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-146` | 147 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-147` | 148 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-148` | 149 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-149` | 150 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-150` | 151 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-151` | 152 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-152` | 153 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-153` | 154 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-154` | 155 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-155` | 156 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-156` | 157 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-157` | 158 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-158` | 159 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-159` | 160 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-160` | 161 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-161` | 162 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-162` | 163 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-163` | 164 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-164` | 165 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-165` | 166 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-166` | 167 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-167` | 168 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-168` | 169 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-169` | 170 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-170` | 171 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-171` | 172 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-172` | 173 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-173` | 174 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-174` | 175 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-175` | 176 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-176` | 177 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-177` | 178 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-178` | 179 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-179` | 180 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-180` | 181 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-181` | 182 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-182` | 183 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-183` | 184 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-184` | 185 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-185` | 186 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-186` | 187 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-187` | 188 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-188` | 189 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-189` | 190 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-190` | 191 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-191` | 192 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-192` | 193 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-193` | 194 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-194` | 195 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-195` | 196 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-196` | 197 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-197` | 198 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-198` | 199 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-199` | 200 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-200` | 201 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-201` | 202 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-202` | 203 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-203` | 204 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-204` | 205 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-205` | 206 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-206` | 207 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-207` | 208 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-208` | 209 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-209` | 210 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-210` | 211 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-211` | 212 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-212` | 213 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-213` | 214 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-214` | 215 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-215` | 216 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-216` | 217 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-217` | 218 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-218` | 219 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-219` | 220 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-220` | 221 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-221` | 222 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-222` | 223 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-223` | 224 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-224` | 225 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-225` | 226 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-226` | 227 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-227` | 228 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-228` | 229 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-229` | 230 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-230` | 231 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-231` | 232 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-232` | 233 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-233` | 234 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-234` | 235 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-235` | 236 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-236` | 237 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-237` | 238 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-238` | 239 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-239` | 240 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-240` | 241 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-241` | 242 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-242` | 243 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-243` | 244 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-244` | 245 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-245` | 246 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-246` | 247 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-247` | 248 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-248` | 249 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-249` | 250 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-250` | 251 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-251` | 252 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-252` | 253 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-253` | 254 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-254` | 255 | `wots_c_f` | `expected.output` | pass |
| `TVS-000060/f-height-255` | 256 | `wots_c_f` | `expected.output` | pass |

### `TVS-000060/vectors-sweep-prf.jsonl` (512 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000060/prf-bal0-depth-000` | 1 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-001` | 2 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-002` | 3 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-003` | 4 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-004` | 5 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-005` | 6 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-006` | 7 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-007` | 8 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-008` | 9 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-009` | 10 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-010` | 11 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-011` | 12 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-012` | 13 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-013` | 14 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-014` | 15 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-015` | 16 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-016` | 17 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-017` | 18 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-018` | 19 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-019` | 20 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-020` | 21 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-021` | 22 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-022` | 23 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-023` | 24 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-024` | 25 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-025` | 26 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-026` | 27 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-027` | 28 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-028` | 29 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-029` | 30 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-030` | 31 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-031` | 32 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-032` | 33 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-033` | 34 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-034` | 35 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-035` | 36 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-036` | 37 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-037` | 38 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-038` | 39 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-039` | 40 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-040` | 41 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-041` | 42 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-042` | 43 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-043` | 44 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-044` | 45 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-045` | 46 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-046` | 47 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-047` | 48 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-048` | 49 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-049` | 50 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-050` | 51 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-051` | 52 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-052` | 53 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-053` | 54 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-054` | 55 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-055` | 56 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-056` | 57 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-057` | 58 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-058` | 59 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-059` | 60 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-060` | 61 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-061` | 62 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-062` | 63 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-063` | 64 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-064` | 65 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-065` | 66 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-066` | 67 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-067` | 68 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-068` | 69 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-069` | 70 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-070` | 71 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-071` | 72 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-072` | 73 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-073` | 74 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-074` | 75 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-075` | 76 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-076` | 77 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-077` | 78 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-078` | 79 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-079` | 80 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-080` | 81 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-081` | 82 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-082` | 83 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-083` | 84 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-084` | 85 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-085` | 86 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-086` | 87 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-087` | 88 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-088` | 89 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-089` | 90 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-090` | 91 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-091` | 92 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-092` | 93 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-093` | 94 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-094` | 95 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-095` | 96 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-096` | 97 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-097` | 98 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-098` | 99 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-099` | 100 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-100` | 101 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-101` | 102 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-102` | 103 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-103` | 104 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-104` | 105 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-105` | 106 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-106` | 107 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-107` | 108 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-108` | 109 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-109` | 110 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-110` | 111 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-111` | 112 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-112` | 113 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-113` | 114 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-114` | 115 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-115` | 116 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-116` | 117 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-117` | 118 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-118` | 119 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-119` | 120 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-120` | 121 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-121` | 122 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-122` | 123 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-123` | 124 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-124` | 125 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-125` | 126 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-126` | 127 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-127` | 128 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-128` | 129 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-129` | 130 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-130` | 131 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-131` | 132 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-132` | 133 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-133` | 134 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-134` | 135 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-135` | 136 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-136` | 137 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-137` | 138 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-138` | 139 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-139` | 140 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-140` | 141 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-141` | 142 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-142` | 143 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-143` | 144 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-144` | 145 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-145` | 146 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-146` | 147 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-147` | 148 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-148` | 149 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-149` | 150 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-150` | 151 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-151` | 152 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-152` | 153 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-153` | 154 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-154` | 155 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-155` | 156 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-156` | 157 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-157` | 158 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-158` | 159 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-159` | 160 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-160` | 161 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-161` | 162 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-162` | 163 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-163` | 164 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-164` | 165 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-165` | 166 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-166` | 167 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-167` | 168 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-168` | 169 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-169` | 170 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-170` | 171 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-171` | 172 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-172` | 173 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-173` | 174 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-174` | 175 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-175` | 176 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-176` | 177 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-177` | 178 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-178` | 179 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-179` | 180 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-180` | 181 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-181` | 182 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-182` | 183 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-183` | 184 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-184` | 185 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-185` | 186 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-186` | 187 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-187` | 188 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-188` | 189 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-189` | 190 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-190` | 191 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-191` | 192 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-192` | 193 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-193` | 194 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-194` | 195 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-195` | 196 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-196` | 197 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-197` | 198 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-198` | 199 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-199` | 200 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-200` | 201 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-201` | 202 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-202` | 203 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-203` | 204 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-204` | 205 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-205` | 206 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-206` | 207 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-207` | 208 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-208` | 209 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-209` | 210 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-210` | 211 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-211` | 212 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-212` | 213 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-213` | 214 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-214` | 215 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-215` | 216 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-216` | 217 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-217` | 218 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-218` | 219 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-219` | 220 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-220` | 221 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-221` | 222 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-222` | 223 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-223` | 224 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-224` | 225 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-225` | 226 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-226` | 227 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-227` | 228 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-228` | 229 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-229` | 230 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-230` | 231 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-231` | 232 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-232` | 233 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-233` | 234 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-234` | 235 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-235` | 236 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-236` | 237 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-237` | 238 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-238` | 239 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-239` | 240 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-240` | 241 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-241` | 242 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-242` | 243 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-243` | 244 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-244` | 245 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-245` | 246 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-246` | 247 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-247` | 248 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-248` | 249 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-249` | 250 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-250` | 251 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-251` | 252 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-252` | 253 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-253` | 254 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-254` | 255 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal0-depth-255` | 256 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-000` | 257 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-001` | 258 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-002` | 259 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-003` | 260 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-004` | 261 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-005` | 262 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-006` | 263 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-007` | 264 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-008` | 265 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-009` | 266 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-010` | 267 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-011` | 268 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-012` | 269 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-013` | 270 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-014` | 271 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-015` | 272 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-016` | 273 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-017` | 274 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-018` | 275 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-019` | 276 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-020` | 277 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-021` | 278 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-022` | 279 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-023` | 280 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-024` | 281 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-025` | 282 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-026` | 283 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-027` | 284 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-028` | 285 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-029` | 286 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-030` | 287 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-031` | 288 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-032` | 289 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-033` | 290 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-034` | 291 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-035` | 292 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-036` | 293 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-037` | 294 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-038` | 295 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-039` | 296 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-040` | 297 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-041` | 298 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-042` | 299 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-043` | 300 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-044` | 301 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-045` | 302 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-046` | 303 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-047` | 304 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-048` | 305 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-049` | 306 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-050` | 307 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-051` | 308 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-052` | 309 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-053` | 310 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-054` | 311 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-055` | 312 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-056` | 313 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-057` | 314 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-058` | 315 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-059` | 316 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-060` | 317 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-061` | 318 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-062` | 319 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-063` | 320 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-064` | 321 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-065` | 322 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-066` | 323 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-067` | 324 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-068` | 325 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-069` | 326 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-070` | 327 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-071` | 328 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-072` | 329 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-073` | 330 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-074` | 331 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-075` | 332 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-076` | 333 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-077` | 334 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-078` | 335 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-079` | 336 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-080` | 337 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-081` | 338 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-082` | 339 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-083` | 340 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-084` | 341 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-085` | 342 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-086` | 343 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-087` | 344 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-088` | 345 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-089` | 346 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-090` | 347 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-091` | 348 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-092` | 349 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-093` | 350 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-094` | 351 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-095` | 352 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-096` | 353 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-097` | 354 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-098` | 355 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-099` | 356 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-100` | 357 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-101` | 358 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-102` | 359 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-103` | 360 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-104` | 361 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-105` | 362 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-106` | 363 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-107` | 364 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-108` | 365 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-109` | 366 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-110` | 367 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-111` | 368 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-112` | 369 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-113` | 370 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-114` | 371 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-115` | 372 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-116` | 373 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-117` | 374 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-118` | 375 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-119` | 376 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-120` | 377 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-121` | 378 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-122` | 379 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-123` | 380 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-124` | 381 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-125` | 382 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-126` | 383 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-127` | 384 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-128` | 385 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-129` | 386 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-130` | 387 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-131` | 388 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-132` | 389 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-133` | 390 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-134` | 391 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-135` | 392 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-136` | 393 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-137` | 394 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-138` | 395 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-139` | 396 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-140` | 397 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-141` | 398 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-142` | 399 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-143` | 400 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-144` | 401 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-145` | 402 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-146` | 403 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-147` | 404 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-148` | 405 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-149` | 406 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-150` | 407 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-151` | 408 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-152` | 409 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-153` | 410 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-154` | 411 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-155` | 412 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-156` | 413 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-157` | 414 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-158` | 415 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-159` | 416 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-160` | 417 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-161` | 418 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-162` | 419 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-163` | 420 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-164` | 421 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-165` | 422 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-166` | 423 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-167` | 424 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-168` | 425 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-169` | 426 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-170` | 427 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-171` | 428 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-172` | 429 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-173` | 430 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-174` | 431 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-175` | 432 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-176` | 433 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-177` | 434 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-178` | 435 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-179` | 436 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-180` | 437 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-181` | 438 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-182` | 439 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-183` | 440 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-184` | 441 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-185` | 442 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-186` | 443 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-187` | 444 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-188` | 445 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-189` | 446 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-190` | 447 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-191` | 448 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-192` | 449 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-193` | 450 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-194` | 451 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-195` | 452 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-196` | 453 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-197` | 454 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-198` | 455 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-199` | 456 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-200` | 457 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-201` | 458 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-202` | 459 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-203` | 460 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-204` | 461 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-205` | 462 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-206` | 463 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-207` | 464 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-208` | 465 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-209` | 466 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-210` | 467 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-211` | 468 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-212` | 469 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-213` | 470 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-214` | 471 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-215` | 472 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-216` | 473 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-217` | 474 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-218` | 475 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-219` | 476 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-220` | 477 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-221` | 478 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-222` | 479 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-223` | 480 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-224` | 481 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-225` | 482 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-226` | 483 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-227` | 484 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-228` | 485 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-229` | 486 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-230` | 487 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-231` | 488 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-232` | 489 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-233` | 490 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-234` | 491 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-235` | 492 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-236` | 493 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-237` | 494 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-238` | 495 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-239` | 496 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-240` | 497 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-241` | 498 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-242` | 499 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-243` | 500 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-244` | 501 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-245` | 502 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-246` | 503 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-247` | 504 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-248` | 505 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-249` | 506 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-250` | 507 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-251` | 508 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-252` | 509 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-253` | 510 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-254` | 511 | `PRF` | `expected.output` | pass |
| `TVS-000060/prf-bal1-depth-255` | 512 | `PRF` | `expected.output` | pass |

### `TVS-000060/vectors-sweep-thash.jsonl` (513 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000060/thash-len-000` | 1 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-001` | 2 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-002` | 3 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-003` | 4 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-004` | 5 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-005` | 6 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-006` | 7 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-007` | 8 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-008` | 9 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-009` | 10 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-010` | 11 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-011` | 12 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-012` | 13 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-013` | 14 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-014` | 15 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-015` | 16 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-016` | 17 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-017` | 18 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-018` | 19 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-019` | 20 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-020` | 21 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-021` | 22 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-022` | 23 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-023` | 24 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-024` | 25 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-025` | 26 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-026` | 27 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-027` | 28 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-028` | 29 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-029` | 30 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-030` | 31 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-031` | 32 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-032` | 33 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-033` | 34 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-034` | 35 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-035` | 36 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-036` | 37 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-037` | 38 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-038` | 39 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-039` | 40 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-040` | 41 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-041` | 42 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-042` | 43 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-043` | 44 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-044` | 45 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-045` | 46 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-046` | 47 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-047` | 48 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-048` | 49 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-049` | 50 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-050` | 51 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-051` | 52 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-052` | 53 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-053` | 54 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-054` | 55 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-055` | 56 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-056` | 57 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-057` | 58 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-058` | 59 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-059` | 60 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-060` | 61 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-061` | 62 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-062` | 63 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-063` | 64 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-064` | 65 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-065` | 66 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-066` | 67 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-067` | 68 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-068` | 69 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-069` | 70 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-070` | 71 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-071` | 72 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-072` | 73 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-073` | 74 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-074` | 75 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-075` | 76 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-076` | 77 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-077` | 78 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-078` | 79 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-079` | 80 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-080` | 81 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-081` | 82 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-082` | 83 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-083` | 84 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-084` | 85 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-085` | 86 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-086` | 87 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-087` | 88 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-088` | 89 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-089` | 90 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-090` | 91 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-091` | 92 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-092` | 93 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-093` | 94 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-094` | 95 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-095` | 96 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-096` | 97 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-097` | 98 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-098` | 99 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-099` | 100 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-100` | 101 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-101` | 102 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-102` | 103 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-103` | 104 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-104` | 105 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-105` | 106 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-106` | 107 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-107` | 108 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-108` | 109 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-109` | 110 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-110` | 111 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-111` | 112 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-112` | 113 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-113` | 114 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-114` | 115 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-115` | 116 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-116` | 117 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-117` | 118 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-118` | 119 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-119` | 120 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-120` | 121 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-121` | 122 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-122` | 123 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-123` | 124 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-124` | 125 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-125` | 126 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-126` | 127 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-127` | 128 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-128` | 129 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-129` | 130 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-130` | 131 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-131` | 132 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-132` | 133 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-133` | 134 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-134` | 135 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-135` | 136 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-136` | 137 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-137` | 138 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-138` | 139 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-139` | 140 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-140` | 141 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-141` | 142 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-142` | 143 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-143` | 144 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-144` | 145 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-145` | 146 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-146` | 147 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-147` | 148 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-148` | 149 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-149` | 150 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-150` | 151 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-151` | 152 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-152` | 153 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-153` | 154 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-154` | 155 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-155` | 156 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-156` | 157 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-157` | 158 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-158` | 159 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-159` | 160 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-160` | 161 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-161` | 162 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-162` | 163 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-163` | 164 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-164` | 165 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-165` | 166 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-166` | 167 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-167` | 168 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-168` | 169 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-169` | 170 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-170` | 171 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-171` | 172 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-172` | 173 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-173` | 174 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-174` | 175 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-175` | 176 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-176` | 177 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-177` | 178 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-178` | 179 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-179` | 180 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-180` | 181 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-181` | 182 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-182` | 183 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-183` | 184 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-184` | 185 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-185` | 186 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-186` | 187 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-187` | 188 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-188` | 189 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-189` | 190 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-190` | 191 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-191` | 192 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-192` | 193 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-193` | 194 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-194` | 195 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-195` | 196 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-196` | 197 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-197` | 198 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-198` | 199 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-199` | 200 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-200` | 201 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-201` | 202 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-202` | 203 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-203` | 204 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-204` | 205 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-205` | 206 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-206` | 207 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-207` | 208 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-208` | 209 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-209` | 210 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-210` | 211 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-211` | 212 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-212` | 213 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-213` | 214 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-214` | 215 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-215` | 216 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-216` | 217 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-217` | 218 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-218` | 219 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-219` | 220 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-220` | 221 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-221` | 222 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-222` | 223 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-223` | 224 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-224` | 225 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-225` | 226 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-226` | 227 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-227` | 228 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-228` | 229 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-229` | 230 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-230` | 231 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-231` | 232 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-232` | 233 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-233` | 234 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-234` | 235 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-235` | 236 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-236` | 237 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-237` | 238 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-238` | 239 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-239` | 240 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-240` | 241 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-241` | 242 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-242` | 243 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-243` | 244 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-244` | 245 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-245` | 246 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-246` | 247 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-247` | 248 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-248` | 249 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-249` | 250 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-250` | 251 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-251` | 252 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-252` | 253 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-253` | 254 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-254` | 255 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-255` | 256 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-256` | 257 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-257` | 258 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-258` | 259 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-259` | 260 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-260` | 261 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-261` | 262 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-262` | 263 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-263` | 264 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-264` | 265 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-265` | 266 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-266` | 267 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-267` | 268 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-268` | 269 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-269` | 270 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-270` | 271 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-271` | 272 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-272` | 273 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-273` | 274 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-274` | 275 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-275` | 276 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-276` | 277 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-277` | 278 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-278` | 279 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-279` | 280 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-280` | 281 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-281` | 282 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-282` | 283 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-283` | 284 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-284` | 285 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-285` | 286 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-286` | 287 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-287` | 288 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-288` | 289 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-289` | 290 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-290` | 291 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-291` | 292 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-292` | 293 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-293` | 294 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-294` | 295 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-295` | 296 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-296` | 297 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-297` | 298 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-298` | 299 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-299` | 300 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-300` | 301 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-301` | 302 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-302` | 303 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-303` | 304 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-304` | 305 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-305` | 306 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-306` | 307 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-307` | 308 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-308` | 309 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-309` | 310 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-310` | 311 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-311` | 312 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-312` | 313 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-313` | 314 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-314` | 315 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-315` | 316 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-316` | 317 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-317` | 318 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-318` | 319 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-319` | 320 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-320` | 321 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-321` | 322 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-322` | 323 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-323` | 324 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-324` | 325 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-325` | 326 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-326` | 327 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-327` | 328 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-328` | 329 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-329` | 330 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-330` | 331 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-331` | 332 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-332` | 333 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-333` | 334 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-334` | 335 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-335` | 336 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-336` | 337 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-337` | 338 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-338` | 339 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-339` | 340 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-340` | 341 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-341` | 342 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-342` | 343 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-343` | 344 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-344` | 345 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-345` | 346 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-346` | 347 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-347` | 348 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-348` | 349 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-349` | 350 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-350` | 351 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-351` | 352 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-352` | 353 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-353` | 354 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-354` | 355 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-355` | 356 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-356` | 357 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-357` | 358 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-358` | 359 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-359` | 360 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-360` | 361 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-361` | 362 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-362` | 363 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-363` | 364 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-364` | 365 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-365` | 366 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-366` | 367 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-367` | 368 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-368` | 369 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-369` | 370 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-370` | 371 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-371` | 372 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-372` | 373 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-373` | 374 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-374` | 375 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-375` | 376 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-376` | 377 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-377` | 378 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-378` | 379 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-379` | 380 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-380` | 381 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-381` | 382 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-382` | 383 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-383` | 384 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-384` | 385 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-385` | 386 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-386` | 387 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-387` | 388 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-388` | 389 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-389` | 390 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-390` | 391 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-391` | 392 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-392` | 393 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-393` | 394 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-394` | 395 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-395` | 396 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-396` | 397 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-397` | 398 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-398` | 399 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-399` | 400 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-400` | 401 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-401` | 402 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-402` | 403 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-403` | 404 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-404` | 405 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-405` | 406 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-406` | 407 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-407` | 408 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-408` | 409 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-409` | 410 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-410` | 411 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-411` | 412 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-412` | 413 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-413` | 414 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-414` | 415 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-415` | 416 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-416` | 417 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-417` | 418 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-418` | 419 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-419` | 420 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-420` | 421 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-421` | 422 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-422` | 423 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-423` | 424 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-424` | 425 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-425` | 426 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-426` | 427 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-427` | 428 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-428` | 429 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-429` | 430 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-430` | 431 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-431` | 432 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-432` | 433 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-433` | 434 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-434` | 435 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-435` | 436 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-436` | 437 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-437` | 438 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-438` | 439 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-439` | 440 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-440` | 441 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-441` | 442 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-442` | 443 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-443` | 444 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-444` | 445 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-445` | 446 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-446` | 447 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-447` | 448 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-448` | 449 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-449` | 450 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-450` | 451 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-451` | 452 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-452` | 453 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-453` | 454 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-454` | 455 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-455` | 456 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-456` | 457 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-457` | 458 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-458` | 459 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-459` | 460 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-460` | 461 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-461` | 462 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-462` | 463 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-463` | 464 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-464` | 465 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-465` | 466 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-466` | 467 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-467` | 468 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-468` | 469 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-469` | 470 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-470` | 471 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-471` | 472 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-472` | 473 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-473` | 474 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-474` | 475 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-475` | 476 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-476` | 477 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-477` | 478 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-478` | 479 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-479` | 480 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-480` | 481 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-481` | 482 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-482` | 483 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-483` | 484 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-484` | 485 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-485` | 486 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-486` | 487 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-487` | 488 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-488` | 489 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-489` | 490 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-490` | 491 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-491` | 492 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-492` | 493 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-493` | 494 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-494` | 495 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-495` | 496 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-496` | 497 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-497` | 498 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-498` | 499 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-499` | 500 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-500` | 501 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-501` | 502 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-502` | 503 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-503` | 504 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-504` | 505 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-505` | 506 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-506` | 507 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-507` | 508 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-508` | 509 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-509` | 510 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-510` | 511 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-511` | 512 | `thash` | `expected.output` | pass |
| `TVS-000060/thash-len-512` | 513 | `thash` | `expected.output` | pass |

### `TVS-000060/vectors.jsonl` (76 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000060/hgrind-ctr-00000` | 1 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-00001` | 2 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-00002` | 3 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-00255` | 4 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-00256` | 5 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-00257` | 6 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-04095` | 7 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-04096` | 8 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-32767` | 9 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-32768` | 10 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-32769` | 11 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-65279` | 12 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-65280` | 13 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-65534` | 14 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-65535` | 15 | `h_grind` | `expected.output` | pass |
| `TVS-000060/hgrind-ctr-04660` | 16 | `h_grind` | `expected.output` | pass |
| `TVS-000060/wots-c-sign-00` | 17 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-00` | 18 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-01` | 19 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-01` | 20 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-02` | 21 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-02` | 22 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-03` | 23 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-03` | 24 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-04` | 25 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-04` | 26 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-05` | 27 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-05` | 28 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-06` | 29 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-06` | 30 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-07` | 31 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-07` | 32 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-08` | 33 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-08` | 34 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-09` | 35 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-09` | 36 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-10` | 37 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-10` | 38 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-11` | 39 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-11` | 40 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-12` | 41 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-12` | 42 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-13` | 43 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-13` | 44 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-14` | 45 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-14` | 46 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-15` | 47 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-15` | 48 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-16` | 49 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-16` | 50 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-17` | 51 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-17` | 52 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-18` | 53 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-18` | 54 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-19` | 55 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-verify-ctr-plus1-19` | 56 | `wots_c_pubkey_from_sig` | `expected.result (reject)` | pass |
| `TVS-000060/wots-c-sign-20` | 57 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-21` | 58 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-22` | 59 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-23` | 60 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-24` | 61 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-25` | 62 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-26` | 63 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-27` | 64 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-28` | 65 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-29` | 66 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-30` | 67 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-31` | 68 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-32` | 69 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-33` | 70 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-34` | 71 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-35` | 72 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-36` | 73 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-37` | 74 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-38` | 75 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |
| `TVS-000060/wots-c-sign-39` | 76 | `wots_c_pubkey_from_sig` | `expected.public_key` | pass |

### `TVS-000062/vectors.jsonl` (22 pass, 0 fail, 7 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000062/boundary-8b-minimal-ctr0` | 1 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/boundary-8b-minimal-ctr255` | 2 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/boundary-8b-minimal-ctr256` | 3 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/boundary-8b-counter-65535-valid` | 4 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/boundary-4b-minimal-ctr0` | 5 | `wots_c_pubkey_from_sig` | `no WOTS+C signature bytes` | not checkable |
| `TVS-000062/boundary-4b-minimal-ctr255` | 6 | `wots_c_pubkey_from_sig` | `no WOTS+C signature bytes` | not checkable |
| `TVS-000062/boundary-4b-minimal-ctr256` | 7 | `wots_c_pubkey_from_sig` | `no WOTS+C signature bytes` | not checkable |
| `TVS-000062/vneg-nonminimal-counter-0` | 8 | `wots_c_pubkey_from_sig` | `expected.expected_pk, mutated_c2_recovered_pk` | pass |
| `TVS-000062/vneg-nonminimal-counter-1` | 9 | `wots_c_pubkey_from_sig` | `expected.expected_pk, mutated_c2_recovered_pk` | pass |
| `TVS-000062/vneg-nonminimal-counter-2` | 10 | `wots_c_pubkey_from_sig` | `expected.expected_pk, mutated_c2_recovered_pk` | pass |
| `TVS-000062/vneg-badsum-sum239_c0` | 11 | `wots_c_pubkey_from_sig` | `incomplete inputs (private note)` | not checkable |
| `TVS-000062/vneg-badsum-sum241_c0` | 12 | `wots_c_pubkey_from_sig` | `incomplete inputs (private note)` | not checkable |
| `TVS-000062/vneg-badsum-sum239_c256` | 13 | `wots_c_pubkey_from_sig` | `incomplete inputs (private note)` | not checkable |
| `TVS-000062/vneg-badsum-sum241_c65535` | 14 | `wots_c_pubkey_from_sig` | `incomplete inputs (private note)` | not checkable |
| `TVS-000062/vneg-chain-flip-0` | 15 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000062/vneg-chain-flip-15` | 16 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000062/vneg-chain-flip-31` | 17 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000062/coord-uxmss_d0_h0_i0` | 18 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-bxmss_d0_h0_i0` | 19 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-uxmss_d1_h0_i0` | 20 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-bxmss_d1_h0_i1` | 21 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-uxmss_d64_h0_u32max` | 22 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-uxmss_d64_h0_u32overflow` | 23 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-uxmss_d64_h64_u64max` | 24 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-bxmss_d12_h0_maxleaf` | 25 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-uxmss_d255_h254_i0` | 26 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-uxmss_d255_h255_u64max` | 27 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-bxmss_d255_h0_u32max` | 28 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |
| `TVS-000062/coord-bxmss_d255_h255_u64max` | 29 | `wots_c_pubkey_from_sig` | `expected.wots_pk` | pass |

### `TVS-000067/vectors.jsonl` (39 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000067/pos-d1-idx0` | 1 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d1-idx1` | 2 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d8-idx255` | 3 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d9-idx256` | 4 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d16-idx65535` | 5 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d17-idx65536` | 6 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d24-idx16777215` | 7 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d32-idxmax` | 8 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d33-idx2p32` | 9 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d48-idxmax` | 10 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d56-idxmax` | 11 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d63-idxmax` | 12 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d64-idx2p63` | 13 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d64-idxu64max` | 14 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d65-idxu64max` | 15 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d128-idx2p63` | 16 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-d255-idxu64max` | 17 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/pos-ctx255` | 18 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-pk-47b` | 19 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-pk-49b` | 20 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-ctx-256b-valid-sig` | 21 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-sig-empty` | 22 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-stateless-1b` | 23 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-stateless-5776b` | 24 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-stateless-5778b` | 25 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-stateful-d1-minus1` | 26 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-stateful-d1-plus1` | 27 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-indicator-depth-inversion` | 28 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-oob-idx-d1` | 29 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-oob-idx-d63` | 30 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-oob-idx-d7` | 31 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-oob-idx-d31` | 32 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-wots-sum-239` | 33 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-wots-sum-241` | 34 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-flip-r` | 35 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-flip-wots-chain` | 36 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-flip-auth-node` | 37 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-flip-sl-root` | 38 | `shrincs_verify` | `expected.verify` | pass |
| `TVS-000067/neg-flip-msg` | 39 | `shrincs_verify` | `expected.verify` | pass |

### `TVS-000069/vectors.jsonl` (42 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000069/red-01-tree-nibble-0x0` | 2 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-02-tree-nibble-0xf` | 3 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-03-tree-bit36-discarded` | 4 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-04-tree-bit35-kept-control` | 5 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-05-leaf-high7-0x00-leaf0` | 6 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-06-leaf-high7-0x7f-leaf0` | 7 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-07-leaf-bit8-kept-control` | 8 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-08-leaf-high7-0x7f-leaf511` | 9 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-09-unused-tail-ff` | 10 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-10-all-zero-endpoints` | 11 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-11-all-max-endpoints` | 12 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/red-12-distinct-9bit-layer-walk` | 13 | `slh_dsa_digest_reduce` | `expected` | pass |
| `TVS-000069/dig-01-empty-msg-empty-ctx` | 14 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-01-empty-msg-empty-ctx` | 14 | `slh_dsa_digest_message` | `expected` | pass |
| `TVS-000069/dig-02-max-ctx-255` | 15 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-02-max-ctx-255` | 15 | `slh_dsa_digest_message` | `expected` | pass |
| `TVS-000069/dig-03-ctx-mismatch-control` | 16 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-03-ctx-mismatch-control` | 16 | `slh_dsa_digest_message` | `expected` | pass |
| `TVS-000069/dig-04-sf-root-binding-control` | 17 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-04-sf-root-binding-control` | 17 | `slh_dsa_digest_message` | `expected` | pass |
| `TVS-000069/pos-01-empty-msg-empty-ctx` | 18 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-01-empty-msg-empty-ctx` | 18 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/pos-02-high-nibble-0xf-leaf-0` | 19 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-02-high-nibble-0xf-leaf-0` | 19 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/pos-03-high-bit39-leaf-511` | 20 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-03-high-bit39-leaf-511` | 20 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/pos-04-nibble-0x0-max-ctx-255` | 21 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-04-nibble-0x0-max-ctx-255` | 21 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/pos-05-layer4-upper-36bit-complete` | 22 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-05-layer4-upper-36bit-complete` | 22 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/neg-01-changed-message-replay` | 23 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-01-changed-message-replay` | 23 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/neg-02-mut-randomizer-R` | 24 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-02-mut-randomizer-R` | 24 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/neg-03-mut-fors-sig` | 25 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-03-mut-fors-sig` | 25 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/neg-04-mut-ht-layer0-wots` | 26 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-04-mut-ht-layer0-wots` | 26 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/neg-05-mut-ht-layer2-auth` | 27 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-05-mut-ht-layer2-auth` | 27 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |
| `TVS-000069/neg-06-mut-ht-layer4-auth-last-byte` | 28 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-06-mut-ht-layer4-auth-last-byte` | 28 | `shrincs_verify` | `expected.valid, fors_pubkey, layers[].recovered_root` | pass |

### `TVS-000071/vectors-adrs.jsonl` (30 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000071/c2-killer-m2-depth0-h0-a` | 1 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m2-depth0-h0-b` | 2 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m2-depth0-h255-maxidx-a` | 3 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m2-depth0-h255-maxidx-b` | 4 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m4-unbal-8-vs-9-a` | 5 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m4-unbal-8-vs-9-b` | 6 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m4-unbal-1-vs-255-a` | 7 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m4-unbal-1-vs-255-b` | 8 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m4-unbal-0-vs-1-a` | 9 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c2-killer-m4-unbal-0-vs-1-b` | 10 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-0` | 11 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-1` | 12 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-u32max` | 13 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-2p32` | 14 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-2p32p1` | 15 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-2p48` | 16 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-2p63m1` | 17 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-2p63` | 18 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-u64maxm1` | 19 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-u64max` | 20 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-highlimb-a` | 21 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-index-idx-highlimb-b` | 22 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-000` | 23 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-001` | 24 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-002` | 25 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-063` | 26 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-127` | 27 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-253` | 28 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-254` | 29 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |
| `TVS-000071/c3-height-255` | 30 | `wots_c_pubkey_from_sig` | `expected.pubkey` | pass |

### `TVS-000071/vectors-bridge.jsonl` (96 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000071/c6-valid-00-bal-d1-q0` | 1 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-00-bal-d1-q0` | 1 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-01-bal-d1-q1` | 2 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-01-bal-d1-q1` | 2 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-02-bal-d1-q0` | 3 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-02-bal-d1-q0` | 3 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-03-bal-d1-q1` | 4 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-03-bal-d1-q1` | 4 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-04-bal-d1-q0` | 5 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-04-bal-d1-q0` | 5 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-05-bal-d1-q1` | 6 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-05-bal-d1-q1` | 6 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-06-bal-d8-q0` | 7 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-06-bal-d8-q0` | 7 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-07-bal-d8-q1` | 8 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-07-bal-d8-q1` | 8 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-08-bal-d8-q42` | 9 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-08-bal-d8-q42` | 9 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-09-bal-d8-q127` | 10 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-09-bal-d8-q127` | 10 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-10-bal-d8-q128` | 11 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-10-bal-d8-q128` | 11 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-11-bal-d8-q255` | 12 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-11-bal-d8-q255` | 12 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-12-bal-d12-q0` | 13 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-12-bal-d12-q0` | 13 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-13-bal-d12-q1` | 14 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-13-bal-d12-q1` | 14 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-14-bal-d12-q511` | 15 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-14-bal-d12-q511` | 15 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-15-bal-d12-q2047` | 16 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-15-bal-d12-q2047` | 16 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-16-bal-d12-q2048` | 17 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-16-bal-d12-q2048` | 17 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-17-bal-d12-q4095` | 18 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-17-bal-d12-q4095` | 18 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-18-unbal-d1-q0` | 19 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-18-unbal-d1-q0` | 19 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-19-unbal-d1-q1` | 20 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-19-unbal-d1-q1` | 20 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-20-unbal-d1-q0` | 21 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-20-unbal-d1-q0` | 21 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-21-unbal-d1-q1` | 22 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-21-unbal-d1-q1` | 22 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-22-unbal-d1-q0` | 23 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-22-unbal-d1-q0` | 23 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-23-unbal-d1-q1` | 24 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-23-unbal-d1-q1` | 24 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-24-unbal-d8-q0` | 25 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-24-unbal-d8-q0` | 25 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-25-unbal-d8-q1` | 26 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-25-unbal-d8-q1` | 26 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-26-unbal-d8-q3` | 27 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-26-unbal-d8-q3` | 27 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-27-unbal-d8-q5` | 28 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-27-unbal-d8-q5` | 28 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-28-unbal-d8-q7` | 29 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-28-unbal-d8-q7` | 29 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-29-unbal-d8-q8` | 30 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-29-unbal-d8-q8` | 30 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-30-unbal-d255-q0` | 31 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-30-unbal-d255-q0` | 31 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-31-unbal-d255-q1` | 32 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-31-unbal-d255-q1` | 32 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-32-unbal-d255-q7` | 33 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-32-unbal-d255-q7` | 33 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-33-unbal-d255-q63` | 34 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-33-unbal-d255-q63` | 34 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-34-unbal-d255-q128` | 35 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-34-unbal-d255-q128` | 35 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-valid-35-unbal-d255-q255` | 36 | `H_msg_sf` | `expected.digest_hex` | pass |
| `TVS-000071/c6-valid-35-unbal-d255-q255` | 36 | `shrincs_verify` | `expected.valid, wots_counter` | pass |
| `TVS-000071/c6-tamper-00-msg-bal-d1` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-01-msg-bal-d8` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-02-msg-unbal-d8` | 39 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-03-msg-unbal-d255` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-04-ind-bal-d1` | 41 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-05-ind-bal-d8` | 42 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-06-ind-unbal-d8` | 43 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-07-ind-unbal-d255` | 44 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-08-hdr-r-bal-d8` | 45 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-09-hdr-r-unbal-d255` | 46 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-10-hdr-idx-bal-d8` | 47 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-11-hdr-idx-unbal-d8` | 48 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-12-auth-bal-d1` | 49 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-13-auth-bal-d8` | 50 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-14-auth-unbal-d8` | 51 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-15-auth-unbal-d255` | 52 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-16-wots-ctr-bal-d8` | 53 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-17-wots-ctr-unbal-d8` | 54 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-18-wots-chain-bal-d1` | 55 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-19-wots-chain-unbal-d255` | 56 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-20-ctx-bal-d8` | 57 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-21-ctx-unbal-d255` | 58 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-22-pk-sfroot-bal-d8` | 59 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000071/c6-tamper-23-pk-seed-unbal-d255` | 60 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000071/vectors-tamper.jsonl` (42 pass, 0 fail, 6 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000071/c5-tree-balanced-flip-pad8` | 1 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-balanced-cross-sig-pad8` | 2 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-balanced-flip-pad4` | 3 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |
| `TVS-000071/c5-tree-balanced-cross-sig-pad4` | 4 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |
| `TVS-000071/c5-tree-depth-0-pad8` | 5 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-depth-1-pad8` | 6 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-depth-7-pad8` | 7 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-depth-9-pad8` | 8 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-depth-255-pad8` | 9 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-tree-depth-9-pad4` | 10 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |
| `TVS-000071/c5-node-height-flip-b0` | 11 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-height-flip-b7` | 12 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-height-zero` | 13 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-height-max255` | 14 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-index-low-b0` | 15 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-index-low-b15` | 16 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-index-low-b31` | 17 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-index-high-b32` | 18 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-index-high-b48` | 19 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-node-index-high-b63` | 20 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-pk-seed-b0` | 21 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-pk-seed-b7` | 22 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-pk-seed-b15` | 23 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-msg-b0` | 24 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-msg-b15` | 25 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-msg-b31` | 26 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-counter-plus1` | 27 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-counter-minus1` | 28 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-counter-flip-msb` | 29 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-counter-flip-lsb` | 30 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-counter-next-valid-sum` | 31 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-counter-max-ffff` | 32 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-sig-chain-0-b0` | 33 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-sig-chain-15-b7` | 34 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-sig-chain-31-b15` | 35 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-sig-chain-swap-0-1` | 36 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-sig-chain-0-zero` | 37 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-sig-chain-31-ff` | 38 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-digest-sum-sum241` | 39 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-digest-sum-sumlow` | 40 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-digest-sum-sumhigh` | 41 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-digest-sum-sum239` | 42 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-hgrind-4to8-s0` | 43 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-hgrind-8to4-s0` | 44 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |
| `TVS-000071/c5-hgrind-4to8-s1` | 45 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-hgrind-8to4-s1` | 46 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |
| `TVS-000071/c5-hgrind-4to8-s2` | 47 | `wots_c_pubkey_from_sig` | `expected.recovered_pubkey` | pass |
| `TVS-000071/c5-hgrind-8to4-s2` | 48 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |

### `TVS-000071/vectors.jsonl` (72 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000071/c1-grid-000` | 1 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-001` | 2 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-002` | 3 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-003` | 4 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-004` | 5 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-005` | 6 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-006` | 7 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-007` | 8 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-008` | 9 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-009` | 10 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-010` | 11 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-011` | 12 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-012` | 13 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-013` | 14 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-014` | 15 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-015` | 16 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-016` | 17 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-017` | 18 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-018` | 19 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-019` | 20 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-020` | 21 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-021` | 22 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-022` | 23 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-023` | 24 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-024` | 25 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-025` | 26 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-026` | 27 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-027` | 28 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-028` | 29 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-029` | 30 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-030` | 31 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-031` | 32 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-032` | 33 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-033` | 34 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-034` | 35 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-035` | 36 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-036` | 37 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-037` | 38 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-038` | 39 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-039` | 40 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-040` | 41 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-041` | 42 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-042` | 43 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-043` | 44 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-044` | 45 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-045` | 46 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-046` | 47 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-047` | 48 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-048` | 49 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-049` | 50 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-050` | 51 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-051` | 52 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-052` | 53 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-053` | 54 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-054` | 55 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-055` | 56 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-056` | 57 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-057` | 58 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-058` | 59 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-059` | 60 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-060` | 61 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-061` | 62 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-062` | 63 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-063` | 64 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-064` | 65 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-065` | 66 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-066` | 67 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-067` | 68 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-068` | 69 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-069` | 70 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-070` | 71 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |
| `TVS-000071/c1-grid-071` | 72 | `wots_c_pubkey_from_sig` | `expected.hgrind8.recovered_pubkey` | pass |

### `TVS-000072/vectors.jsonl` (547 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000072/ck-000` | 1 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-001` | 2 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-002` | 3 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-003` | 4 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-004` | 5 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-005` | 6 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-006` | 7 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-007` | 8 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-008` | 9 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-009` | 10 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-010` | 11 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-011` | 12 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-012` | 13 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-013` | 14 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-014` | 15 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-015` | 16 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-016` | 17 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-017` | 18 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-018` | 19 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-019` | 20 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-020` | 21 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-021` | 22 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-022` | 23 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-023` | 24 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-024` | 25 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-025` | 26 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-026` | 27 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-027` | 28 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-028` | 29 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-029` | 30 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-030` | 31 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-031` | 32 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-032` | 33 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-033` | 34 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-034` | 35 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-035` | 36 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-036` | 37 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-037` | 38 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-038` | 39 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-039` | 40 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-040` | 41 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-041` | 42 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-042` | 43 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-043` | 44 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-044` | 45 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-045` | 46 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-046` | 47 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-047` | 48 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-048` | 49 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-049` | 50 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-050` | 51 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-051` | 52 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-052` | 53 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-053` | 54 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-054` | 55 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-055` | 56 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-056` | 57 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-057` | 58 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-058` | 59 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-059` | 60 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-060` | 61 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-061` | 62 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-062` | 63 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-063` | 64 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-064` | 65 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-065` | 66 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-066` | 67 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-067` | 68 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-068` | 69 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-069` | 70 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-070` | 71 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-071` | 72 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-072` | 73 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-073` | 74 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-074` | 75 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-075` | 76 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-076` | 77 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-077` | 78 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-078` | 79 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-079` | 80 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-080` | 81 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-081` | 82 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-082` | 83 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-083` | 84 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-084` | 85 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-085` | 86 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-086` | 87 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-087` | 88 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-088` | 89 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-089` | 90 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-090` | 91 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-091` | 92 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-092` | 93 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-093` | 94 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-094` | 95 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-095` | 96 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-096` | 97 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-097` | 98 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-098` | 99 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-099` | 100 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-100` | 101 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-101` | 102 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-102` | 103 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-103` | 104 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-104` | 105 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-105` | 106 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-106` | 107 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-107` | 108 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-108` | 109 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-109` | 110 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-110` | 111 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-111` | 112 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-112` | 113 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-113` | 114 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-114` | 115 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-115` | 116 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-116` | 117 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-117` | 118 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-118` | 119 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-119` | 120 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-120` | 121 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-121` | 122 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-122` | 123 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-123` | 124 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-124` | 125 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-125` | 126 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-126` | 127 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-127` | 128 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-128` | 129 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-129` | 130 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-130` | 131 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-131` | 132 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-132` | 133 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-133` | 134 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-134` | 135 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-135` | 136 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-136` | 137 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-137` | 138 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-138` | 139 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-139` | 140 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-140` | 141 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-141` | 142 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-142` | 143 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-143` | 144 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-144` | 145 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-145` | 146 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-146` | 147 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-147` | 148 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-148` | 149 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-149` | 150 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-150` | 151 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-151` | 152 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-152` | 153 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-153` | 154 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-154` | 155 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-155` | 156 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-156` | 157 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-157` | 158 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-158` | 159 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-159` | 160 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-160` | 161 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-161` | 162 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-162` | 163 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-163` | 164 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-164` | 165 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-165` | 166 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-166` | 167 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-167` | 168 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-168` | 169 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-169` | 170 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-170` | 171 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-171` | 172 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-172` | 173 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-173` | 174 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-174` | 175 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-175` | 176 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-176` | 177 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-177` | 178 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-178` | 179 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-179` | 180 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-180` | 181 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-181` | 182 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-182` | 183 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-183` | 184 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-184` | 185 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-185` | 186 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-186` | 187 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-187` | 188 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-188` | 189 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-189` | 190 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-190` | 191 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-191` | 192 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-192` | 193 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-193` | 194 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-194` | 195 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-195` | 196 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-196` | 197 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-197` | 198 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-198` | 199 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-199` | 200 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-200` | 201 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-201` | 202 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-202` | 203 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-203` | 204 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-204` | 205 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-205` | 206 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-206` | 207 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-207` | 208 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-208` | 209 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-209` | 210 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-210` | 211 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-211` | 212 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-212` | 213 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-213` | 214 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-214` | 215 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-215` | 216 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-216` | 217 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-217` | 218 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-218` | 219 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-219` | 220 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-220` | 221 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-221` | 222 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-222` | 223 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-223` | 224 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-224` | 225 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-225` | 226 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-226` | 227 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-227` | 228 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-228` | 229 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-229` | 230 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-230` | 231 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-231` | 232 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-232` | 233 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-233` | 234 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-234` | 235 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-235` | 236 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-236` | 237 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-237` | 238 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-238` | 239 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-239` | 240 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-240` | 241 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-241` | 242 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-242` | 243 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-243` | 244 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-244` | 245 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-245` | 246 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-246` | 247 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-247` | 248 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-248` | 249 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-249` | 250 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-250` | 251 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-251` | 252 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-252` | 253 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-253` | 254 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-254` | 255 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-255` | 256 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-256` | 257 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-257` | 258 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-258` | 259 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-259` | 260 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-260` | 261 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-261` | 262 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-262` | 263 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-263` | 264 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-264` | 265 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-265` | 266 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-266` | 267 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-267` | 268 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-268` | 269 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-269` | 270 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-270` | 271 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-271` | 272 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-272` | 273 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-273` | 274 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-274` | 275 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-275` | 276 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-276` | 277 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-277` | 278 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-278` | 279 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-279` | 280 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-280` | 281 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-281` | 282 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-282` | 283 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-283` | 284 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-284` | 285 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-285` | 286 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-286` | 287 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-287` | 288 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-288` | 289 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-289` | 290 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-290` | 291 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-291` | 292 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-292` | 293 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-293` | 294 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-294` | 295 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-295` | 296 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-296` | 297 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-297` | 298 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-298` | 299 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-299` | 300 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-300` | 301 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-301` | 302 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-302` | 303 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-303` | 304 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-304` | 305 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-305` | 306 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-306` | 307 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-307` | 308 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-308` | 309 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-309` | 310 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-310` | 311 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-311` | 312 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-312` | 313 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-313` | 314 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-314` | 315 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-315` | 316 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-316` | 317 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-317` | 318 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-318` | 319 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-319` | 320 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-320` | 321 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-321` | 322 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-322` | 323 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-323` | 324 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-324` | 325 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-325` | 326 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-326` | 327 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-327` | 328 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-328` | 329 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-329` | 330 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-330` | 331 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-331` | 332 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-332` | 333 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-333` | 334 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-334` | 335 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-335` | 336 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-336` | 337 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-337` | 338 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-338` | 339 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-339` | 340 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-340` | 341 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-341` | 342 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-342` | 343 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-343` | 344 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-344` | 345 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-345` | 346 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-346` | 347 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-347` | 348 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-348` | 349 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-349` | 350 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-350` | 351 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-351` | 352 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-352` | 353 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-353` | 354 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-354` | 355 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-355` | 356 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-356` | 357 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-357` | 358 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-358` | 359 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-359` | 360 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-360` | 361 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-361` | 362 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-362` | 363 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-363` | 364 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-364` | 365 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-365` | 366 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-366` | 367 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-367` | 368 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-368` | 369 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-369` | 370 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-370` | 371 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-371` | 372 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-372` | 373 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-373` | 374 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-374` | 375 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-375` | 376 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-376` | 377 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-377` | 378 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-378` | 379 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-379` | 380 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-380` | 381 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-381` | 382 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-382` | 383 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-383` | 384 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-384` | 385 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-385` | 386 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-386` | 387 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-387` | 388 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-388` | 389 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-389` | 390 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-390` | 391 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-391` | 392 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-392` | 393 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-393` | 394 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-394` | 395 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-395` | 396 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-396` | 397 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-397` | 398 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-398` | 399 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-399` | 400 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-400` | 401 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-401` | 402 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-402` | 403 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-403` | 404 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-404` | 405 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-405` | 406 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-406` | 407 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-407` | 408 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-408` | 409 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-409` | 410 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-410` | 411 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-411` | 412 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-412` | 413 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-413` | 414 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-414` | 415 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-415` | 416 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-416` | 417 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-417` | 418 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-418` | 419 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-419` | 420 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-420` | 421 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-421` | 422 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-422` | 423 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-423` | 424 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-424` | 425 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-425` | 426 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-426` | 427 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-427` | 428 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-428` | 429 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-429` | 430 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-430` | 431 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-431` | 432 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-432` | 433 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-433` | 434 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-434` | 435 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-435` | 436 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-436` | 437 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-437` | 438 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-438` | 439 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-439` | 440 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-440` | 441 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-441` | 442 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-442` | 443 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-443` | 444 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-444` | 445 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-445` | 446 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-446` | 447 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-447` | 448 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-448` | 449 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-449` | 450 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-450` | 451 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-451` | 452 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-452` | 453 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-453` | 454 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-454` | 455 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-455` | 456 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-456` | 457 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-457` | 458 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-458` | 459 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-459` | 460 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-460` | 461 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-461` | 462 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-462` | 463 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-463` | 464 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-464` | 465 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-465` | 466 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-466` | 467 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-467` | 468 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-468` | 469 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-469` | 470 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-470` | 471 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-471` | 472 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-472` | 473 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-473` | 474 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-474` | 475 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-475` | 476 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-476` | 477 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-477` | 478 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-478` | 479 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-479` | 480 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/ck-480` | 481 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-00-00` | 482 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-00-15` | 483 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-01-00` | 484 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-01-15` | 485 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-02-00` | 486 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-02-15` | 487 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-03-00` | 488 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-03-15` | 489 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-04-00` | 490 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-04-15` | 491 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-05-00` | 492 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-05-15` | 493 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-06-00` | 494 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-06-15` | 495 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-07-00` | 496 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-07-15` | 497 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-08-00` | 498 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-08-15` | 499 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-09-00` | 500 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-09-15` | 501 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-10-00` | 502 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-10-15` | 503 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-11-00` | 504 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-11-15` | 505 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-12-00` | 506 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-12-15` | 507 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-13-00` | 508 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-13-15` | 509 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-14-00` | 510 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-14-15` | 511 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-15-00` | 512 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-15-15` | 513 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-16-00` | 514 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-16-15` | 515 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-17-00` | 516 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-17-15` | 517 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-18-00` | 518 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-18-15` | 519 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-19-00` | 520 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-19-15` | 521 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-20-00` | 522 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-20-15` | 523 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-21-00` | 524 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-21-15` | 525 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-22-00` | 526 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-22-15` | 527 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-23-00` | 528 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-23-15` | 529 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-24-00` | 530 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-24-15` | 531 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-25-00` | 532 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-25-15` | 533 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-26-00` | 534 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-26-15` | 535 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-27-00` | 536 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-27-15` | 537 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-28-00` | 538 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-28-15` | 539 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-29-00` | 540 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-29-15` | 541 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-30-00` | 542 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-30-15` | 543 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-31-00` | 544 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/nib-31-15` | 545 | `wots_tw_message_to_indexes` | `expected` | pass |
| `TVS-000072/pk-ff` | 546 | `wots_tw_pubkey_from_sig` | `expected (hex)` | pass |
| `TVS-000072/pk-ff-mut` | 547 | `wots_tw_pubkey_from_sig` | `expected (hex)` | pass |

### `TVS-000073/vectors-boundary-2.jsonl` (20 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000073/c1-fors-t6-min-0` | 1 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t6-min-0` | 1 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t6-max-8191` | 2 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t6-max-8191` | 2 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t7-min-0` | 3 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t7-min-0` | 3 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t7-max-8191` | 4 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t7-max-8191` | 4 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t8-min-0` | 5 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t8-min-0` | 5 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t8-max-8191` | 6 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t8-max-8191` | 6 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t9-min-0` | 7 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t9-min-0` | 7 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t9-max-8191` | 8 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t9-max-8191` | 8 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c2-bytesplit-0` | 9 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c2-bytesplit-0` | 9 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c2-bytesplit-1` | 10 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c2-bytesplit-1` | 10 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |

### `TVS-000073/vectors-mut-a.jsonl` (16 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000073/c3-mut1b-00-indicator-0` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-01-r-first` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-02-r-last` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-03-fors-t0-sk` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-04-fors-t1-sk` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-05-fors-t2-sk` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-06-fors-t3-sk` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-07-fors-t4-sk` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-08-fors-t5-sk` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-09-fors-t6-sk` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-10-fors-t7-sk` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-11-fors-t8-sk` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-12-fors-t9-sk` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-13-fors-t0-auth-l0` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-14-fors-t0-auth-l12` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-15-fors-t1-auth-l0` | 16 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000073/vectors-mut-b.jsonl` (16 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000073/c3-mut1b-16-fors-t2-auth-l3` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-17-fors-t3-auth-l6` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-18-fors-t4-auth-l9` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-19-fors-t5-auth-l12` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-20-fors-t6-auth-l1` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-21-fors-t7-auth-l5` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-22-fors-t8-auth-l10` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-23-fors-t9-auth-l0` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-24-fors-t9-auth-l12` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-25-ht-l0-wots-start` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-26-ht-l2-wots-mid` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-27-ht-l4-wots-end` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-28-ht-l0-xmss-auth` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c3-mut1b-29-ht-l4-xmss-auth-end` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c4-swap208-00-t0-t1` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000073/c4-swap208-01-t0-t9` | 16 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000073/vectors.jsonl` (24 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000073/c1-fors-t0-min-0` | 2 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t0-min-0` | 2 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t0-max-8191` | 3 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t0-max-8191` | 3 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t1-min-0` | 4 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t1-min-0` | 4 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t1-max-8191` | 5 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t1-max-8191` | 5 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t2-min-0` | 6 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t2-min-0` | 6 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t2-max-8191` | 7 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t2-max-8191` | 7 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t3-min-0` | 8 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t3-min-0` | 8 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t3-max-8191` | 9 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t3-max-8191` | 9 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t4-min-0` | 10 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t4-min-0` | 10 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t4-max-8191` | 11 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t4-max-8191` | 11 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t5-min-0` | 12 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t5-min-0` | 12 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |
| `TVS-000073/c1-fors-t5-max-8191` | 13 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t5-max-8191` | 13 | `shrincs_verify` | `expected.valid, fors_pubkey` | pass |

### `TVS-000074/vectors-adrs.jsonl` (48 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000074/pair-m2_h0_i0-a-b0-d0` | 1 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m2_h0_i0-b-b1-d0` | 2 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m2_h255_imax-a-b0-d0` | 3 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m2_h255_imax-b-b1-d0` | 4 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d8_d9-a-b0-d8` | 5 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d8_d9-b-b0-d9` | 6 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d1_d255-a-b0-d1` | 7 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d1_d255-b-b0-d255` | 8 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d0_d1-a-b0-d0` | 9 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d0_d1-b-b0-d1` | 10 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d64_d128-a-b0-d64` | 11 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/pair-m4_d64_d128-b-b0-d128` | 12 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0000000000000000` | 13 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0000000000000001` | 14 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x00000000ffffffff` | 15 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0000000100000000` | 16 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0000000100000001` | 17 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0000010000000000` | 18 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0001000000000000` | 19 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0100000000000000` | 20 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x8000000000000000` | 21 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0x0102030405060708` | 22 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-idx-0xffffffffffffffff` | 23 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-000` | 24 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-001` | 25 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-002` | 26 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-063` | 27 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-127` | 28 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-128` | 29 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-254` | 30 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/iso-height-255` | 31 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/adrs-type-hash-16` | 32 | `adrs_primitive` | `expected` | pass |
| `TVS-000074/adrs-type-pk-17` | 33 | `adrs_primitive` | `expected` | pass |
| `TVS-000074/adrs-type-prf-21` | 34 | `adrs_primitive` | `expected` | pass |
| `TVS-000074/adrs-type-grind-22` | 35 | `adrs_primitive` | `expected.adrs_prefix10, type_byte, out_8b` | pass |
| `TVS-000074/adrs-prf-chain-00` | 36 | `PRF` | `expected.out` | pass |
| `TVS-000074/adrs-prf-chain-01` | 37 | `PRF` | `expected.out` | pass |
| `TVS-000074/adrs-prf-chain-15` | 38 | `PRF` | `expected.out` | pass |
| `TVS-000074/adrs-prf-chain-16` | 39 | `PRF` | `expected.out` | pass |
| `TVS-000074/adrs-prf-chain-30` | 40 | `PRF` | `expected.out` | pass |
| `TVS-000074/adrs-prf-chain-31` | 41 | `PRF` | `expected.out` | pass |
| `TVS-000074/adrs-f-c00-j00` | 42 | `wots_c_f` | `expected.out` | pass |
| `TVS-000074/adrs-f-c00-j01` | 43 | `wots_c_f` | `expected.out` | pass |
| `TVS-000074/adrs-f-c00-j14` | 44 | `wots_c_f` | `expected.out` | pass |
| `TVS-000074/adrs-f-c15-j07` | 45 | `wots_c_f` | `expected.out` | pass |
| `TVS-000074/adrs-f-c31-j00` | 46 | `wots_c_f` | `expected.out` | pass |
| `TVS-000074/adrs-f-c31-j14` | 47 | `wots_c_f` | `expected.out` | pass |
| `TVS-000074/adrs-prf-vs-hash-type-byte9` | 51 | `adrs_type_collision_check` | `expected` | pass |

### `TVS-000074/vectors-bridge.jsonl` (64 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000074/bridge-valid-s1-d001-k0-ctr0` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d001-k1-ctr1` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d001-k2-ctr0` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d001-k3-ctr1` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d001-k4-ctr0` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d001-k5-ctr1` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d008-k0-ctr0` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d008-k1-ctr1` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d008-k2-ctr42` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d008-k3-ctr127` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d008-k4-ctr254` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d008-k5-ctr255` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d012-k0-ctr0` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d012-k1-ctr1` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d012-k2-ctr1024` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d012-k3-ctr2048` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d012-k4-ctr4094` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s1-d012-k5-ctr4095` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d001-k0-ctr0` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d001-k1-ctr1` | 20 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d001-k2-ctr0` | 21 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d001-k3-ctr1` | 22 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d001-k4-ctr0` | 23 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d001-k5-ctr1` | 24 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d008-k0-ctr0` | 25 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d008-k1-ctr1` | 26 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d008-k2-ctr3` | 27 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d008-k3-ctr6` | 28 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d008-k4-ctr7` | 29 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d008-k5-ctr8` | 30 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d255-k0-ctr0` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d255-k1-ctr1` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d255-k2-ctr63` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d255-k3-ctr127` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d255-k4-ctr254` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-valid-s0-d255-k5-ctr255` | 36 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-msg-0` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-msg-1` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-msg-2` | 39 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-msg-3` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-indicator-0` | 41 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-indicator-1` | 42 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-indicator-2` | 43 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-indicator-3` | 44 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-header-0-r0` | 45 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-header-1-r15` | 46 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-header-2-idx_lo` | 47 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-header-3-idx_hi` | 48 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-auth-0-bottom` | 49 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-auth-1-mid` | 50 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-auth-2-bottom` | 51 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-auth-3-top` | 52 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-wotsctr-0` | 53 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-wotsctr-1` | 54 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-wotsctr-2` | 55 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-wotsctr-3` | 56 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-ctx-0-append` | 57 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-ctx-1-flip` | 58 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-ctx-2-flip` | 59 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-ctx-3-over255` | 60 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-pk-0-pk_seed` | 61 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-pk-1-sl_root` | 62 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-pk-2-sf_root` | 63 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000074/bridge-tamper-pk-3-sf_root_end` | 64 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000074/vectors-tamper.jsonl` (46 pass, 0 fail, 2 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000074/tamper-balanced-flip-d0` | 1 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-balanced-flip-d1` | 2 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-balanced-flip-d8` | 3 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-balanced-flip-d64` | 4 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-depth-flip-b0-d0vs1` | 5 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-depth-flip-b0-d1vs0` | 6 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-depth-flip-b0-d8vs9` | 7 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-depth-flip-b0-d1vs255` | 8 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-depth-flip-b1-d0vs1` | 9 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-depth-flip-b1-d8vs9` | 10 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-height-plus1` | 11 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-height-minus1` | 12 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-height-xor80` | 13 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-height-xor02` | 14 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit0` | 15 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit7` | 16 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit8` | 17 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit31` | 18 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit32` | 19 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit40` | 20 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit48` | 21 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-index-bit63` | 22 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-pkseed-byte0` | 23 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-pkseed-byte5` | 24 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-pkseed-byte11` | 25 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-pkseed-byte15` | 26 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-msg-byte0` | 27 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-msg-byte1` | 28 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-msg-byte16` | 29 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-msg-byte31` | 30 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-counter-plus1` | 31 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-counter-minus1` | 32 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-counter-xor0002` | 33 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-counter-xor0100` | 34 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-counter-xor8000` | 35 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-counter-nonminimal_valid_sum` | 36 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-chain-00` | 37 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-chain-01` | 38 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-chain-15` | 39 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-chain-16` | 40 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-chain-30` | 41 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-chain-31` | 42 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-badsum-239` | 43 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-badsum-241` | 44 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-xpad-anchor1-sig4_on_ver8` | 45 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-xpad-anchor1-sig8_on_ver4` | 46 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |
| `TVS-000074/tamper-xpad-anchor2-sig4_on_ver8` | 47 | `wots_c_pubkey_from_sig` | `expected.recovered_pk` | pass |
| `TVS-000074/tamper-xpad-anchor2-sig8_on_ver4` | 48 | `wots_c_pubkey_from_sig` | `legacy four-byte verifier outside R4` | not checkable |

### `TVS-000074/vectors.jsonl` (72 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000074/grid-b0-d000-h000-i0000000000000000` | 1 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d000-h000-i0000000100000000` | 2 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d000-h000-iffffffffffffffff` | 3 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d000-h255-i0000000000000000` | 4 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d000-h255-i0000000100000000` | 5 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d000-h255-iffffffffffffffff` | 6 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d001-h000-i0000000000000000` | 7 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d001-h000-i0000000100000000` | 8 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d001-h000-iffffffffffffffff` | 9 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d001-h255-i0000000000000000` | 10 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d001-h255-i0000000100000000` | 11 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d001-h255-iffffffffffffffff` | 12 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d008-h000-i0000000000000000` | 13 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d008-h000-i0000000100000000` | 14 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d008-h000-iffffffffffffffff` | 15 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d008-h255-i0000000000000000` | 16 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d008-h255-i0000000100000000` | 17 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d008-h255-iffffffffffffffff` | 18 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d032-h000-i0000000000000000` | 19 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d032-h000-i0000000100000000` | 20 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d032-h000-iffffffffffffffff` | 21 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d032-h255-i0000000000000000` | 22 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d032-h255-i0000000100000000` | 23 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d032-h255-iffffffffffffffff` | 24 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d064-h000-i0000000000000000` | 25 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d064-h000-i0000000100000000` | 26 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d064-h000-iffffffffffffffff` | 27 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d064-h255-i0000000000000000` | 28 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d064-h255-i0000000100000000` | 29 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d064-h255-iffffffffffffffff` | 30 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d128-h000-i0000000000000000` | 31 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d128-h000-i0000000100000000` | 32 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d128-h000-iffffffffffffffff` | 33 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d128-h255-i0000000000000000` | 34 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d128-h255-i0000000100000000` | 35 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d128-h255-iffffffffffffffff` | 36 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d255-h000-i0000000000000000` | 37 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d255-h000-i0000000100000000` | 38 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d255-h000-iffffffffffffffff` | 39 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d255-h255-i0000000000000000` | 40 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d255-h255-i0000000100000000` | 41 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b0-d255-h255-iffffffffffffffff` | 42 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d000-h000-i0000000000000000` | 43 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d000-h000-i0000000100000000` | 44 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d000-h000-iffffffffffffffff` | 45 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d000-h255-i0000000000000000` | 46 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d000-h255-i0000000100000000` | 47 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d000-h255-iffffffffffffffff` | 48 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d001-h000-i0000000000000000` | 49 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d001-h000-i0000000100000000` | 50 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d001-h000-iffffffffffffffff` | 51 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d001-h255-i0000000000000000` | 52 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d001-h255-i0000000100000000` | 53 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d001-h255-iffffffffffffffff` | 54 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d008-h000-i0000000000000000` | 55 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d008-h000-i0000000100000000` | 56 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d008-h000-iffffffffffffffff` | 57 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d008-h255-i0000000000000000` | 58 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d008-h255-i0000000100000000` | 59 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d008-h255-iffffffffffffffff` | 60 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d032-h000-i0000000000000000` | 61 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d032-h000-i0000000100000000` | 62 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d032-h000-iffffffffffffffff` | 63 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d032-h255-i0000000000000000` | 64 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d032-h255-i0000000100000000` | 65 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d032-h255-iffffffffffffffff` | 66 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d064-h000-i0000000000000000` | 67 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d064-h000-i0000000100000000` | 68 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d064-h000-iffffffffffffffff` | 69 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d064-h255-i0000000000000000` | 70 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d064-h255-i0000000100000000` | 71 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |
| `TVS-000074/grid-b1-d064-h255-iffffffffffffffff` | 72 | `wots_c_pubkey_from_sig` | `expected.pk` | pass |

### `TVS-000076/vectors-neg-boundary-1.jsonl` (20 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/neg-min-t0-sk` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t0-auth0` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t0-auth12` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t0-sk` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t0-auth0` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t0-auth12` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t1-sk` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t1-auth0` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t1-auth12` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t1-sk` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t1-auth0` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t1-auth12` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t2-sk` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t2-auth0` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t2-auth12` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t2-sk` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t2-auth0` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t2-auth12` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t3-sk` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t3-auth0` | 20 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors-neg-boundary-2.jsonl` (20 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/neg-min-t3-auth12` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t3-sk` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t3-auth0` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t3-auth12` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t4-sk` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t4-auth0` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t4-auth12` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t4-sk` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t4-auth0` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t4-auth12` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t5-sk` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t5-auth0` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t5-auth12` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t5-sk` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t5-auth0` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t5-auth12` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t6-sk` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t6-auth0` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t6-auth12` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t6-sk` | 20 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors-neg-boundary-3.jsonl` (20 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/neg-max-t6-auth0` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t6-auth12` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t7-sk` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t7-auth0` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t7-auth12` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t7-sk` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t7-auth0` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t7-auth12` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t8-sk` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t8-auth0` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t8-auth12` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t8-sk` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t8-auth0` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t8-auth12` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t9-sk` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t9-auth0` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-min-t9-auth12` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t9-sk` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t9-auth0` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-max-t9-auth12` | 20 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors-neg-fixed-1.jsonl` (15 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/neg-fixed-t0-sk` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t0-auth0` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t0-auth12` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t1-sk` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t1-auth0` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t1-auth12` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t2-sk` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t2-auth0` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t2-auth12` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t3-sk` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t3-auth0` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t3-auth12` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t4-sk` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t4-auth0` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t4-auth12` | 15 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors-neg-fixed-2.jsonl` (15 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/neg-fixed-t5-sk` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t5-auth0` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t5-auth12` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t6-sk` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t6-auth0` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t6-auth12` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t7-sk` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t7-auth0` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t7-auth12` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t8-sk` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t8-auth0` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t8-auth12` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t9-sk` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t9-auth0` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-fixed-t9-auth12` | 15 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors-neg-swap.jsonl` (2 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/neg-swap-auth-t0-t1` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/neg-swap-auth-t8-t9` | 2 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors-pos-2.jsonl` (13 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/pos-13-t2-max` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-14-t8-min` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-15-t4-max` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-16-t0-min` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-17-t2-min` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-18-t5-min` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-19-t1-min` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-20-t7-min` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-21-t1-max` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-22-t3-min` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-23-t8-max` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-24-t0-max` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-25-t4-min` | 13 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000076/vectors.jsonl` (13 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000076/pos-00-straddle-t4-01` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-01-straddle-t8-10` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-02-straddle-t0-01` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-03-straddle-t8-01` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-04-straddle-t4-10` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-05-t6-max` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-06-t5-max` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-07-straddle-t0-10` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-08-t6-min` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-09-t3-max` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-10-t9-min` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-11-t7-max` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000076/pos-12-t9-max` | 13 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000079/vectors.jsonl` (40 pass, 0 fail, 4 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000079/sign-bxmss-d1-ctr0` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d1-ctr1` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d5-p2mr-ctr0` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d5-p2mr-ctr31` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d8-ctr0` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d8-ctr255` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d9-ctr0` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d9-ctr256` | 20 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d9-ctr511` | 21 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d12-ctr0` | 22 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-bxmss-d12-ctr4095` | 23 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d1-ctr0` | 24 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d8-default-ctr0` | 25 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d8-default-ctr7` | 26 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d12-ctr0` | 27 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d12-ctr7` | 28 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d12-ctr8` | 29 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d12-ctr11` | 30 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr0` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr8` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr16` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr24` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr32` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr40` | 36 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr48` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr56` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-uxmss-d60-p2mr-ctr59` | 39 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-stateless-uxmss-d60-ctx0-det` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-stateless-uxmss-d60-ctx255-det` | 41 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-stateless-bxmss-d5-ctx0-hedged` | 42 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-stateless-bxmss-d5-ctx255-hedged` | 43 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-stateless-bxmss-d1-exhausted-ctx0` | 44 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/sign-stateless-uxmss-d60-exhausted-ctx255` | 45 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/delta-sign-uxmss-d0` | 48 | `shrincs_verify` | `signing error, no signature or verification decision` | not checkable |
| `TVS-000079/delta-sign-bxmss-d0` | 49 | `shrincs_verify` | `signing error, no signature or verification decision` | not checkable |
| `TVS-000079/delta-sign-stateful-ctx256` | 50 | `shrincs_verify` | `signing error, no signature or verification decision` | not checkable |
| `TVS-000079/delta-sign-stateless-ctx256` | 51 | `shrincs_verify` | `signing error, no signature or verification decision` | not checkable |
| `TVS-000079/delta-verify-ctx256` | 52 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/vneg-stateful-msg-flip` | 53 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/vneg-stateful-ctx-mismatch` | 54 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/vneg-stateful-sig-flip` | 55 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/vneg-stateful-truncated` | 56 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/vneg-stateless-sig-flip` | 57 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000079/vneg-wrong-pubkey` | 58 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000080/r4_replay-part1.kat` (3 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000080` | 55 | `slh_dsa_verify` | `output` | pass |
| `TVS-000080` | 73 | `slh_dsa_verify` | `output` | pass |
| `TVS-000080` | 91 | `slh_dsa_verify` | `output` | pass |

### `TVS-000080/vectors-stateful.jsonl` (40 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000080/sf-verify-bxmss-d01` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d02` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d03` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d04` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d05` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d06` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d07` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d08` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d09` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d10` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d11` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-bxmss-d12` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d01` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d02` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d03` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d04` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d05` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d06` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d07` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d08` | 20 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d09` | 21 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d10` | 22 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d11` | 23 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d12` | 24 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sf-verify-uxmss-d65-deep-leaf` | 25 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-empty-signature` | 26 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-ctx-256-stateful` | 27 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-ctx-256-stateless` | 28 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sl-sig-short-5136` | 29 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sl-sig-long-5138` | 30 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sf-sig-below-min-547` | 31 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sf-sig-above-max-4621` | 32 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sf-indicator-len-mismatch` | 33 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sf-leaf-index-oob-d01` | 34 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sf-leaf-index-oob-d07` | 35 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-sf-leaf-index-oob-d63` | 36 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-opposite-indicator-sl-as-sf` | 37 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-opposite-indicator-sf-as-sl` | 38 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-verify-pubkey-47-bytes` | 40 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/neg-verify-pubkey-49-bytes` | 41 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000080/vectors.jsonl` (12 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000080/sl-verify-valid-det-empty-ctx` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-valid-rand-nonempty-ctx` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-valid-ctx-255` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-wrong-message` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-wrong-ctx` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-wrong-partner-sf-root` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-wrong-sl-root` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-flipped-r` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-flipped-fors` | 19 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/sl-verify-neg-flipped-hypertree` | 20 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000080/iso-h-grind-4b-vs-8b` | 42 | `h_grind` | `expected.digest_16` | pass |
| `TVS-000080/iso-dual-valid-counter-sf-verify` | 45 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000083/vectors-2.jsonl` (19 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000083/neg-swap-l1-l2` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-swap-l2-l3` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-swap-l3-l4` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-swap-l0-l4` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l0-to-l1` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l1-to-l0` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l1-to-l2` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l2-to-l1` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l2-to-l3` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l3-to-l2` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l3-to-l4` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-auth-l4-to-l3` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-count-short-top` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-count-short-bottom` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-count-long-top` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-count-long-bottom` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-replay-tree-hi` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-replay-leaf-hi` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-replay-both-hi` | 19 | `shrincs_verify` | `expected.valid` | pass |

### `TVS-000083/vectors.jsonl` (19 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000083/pos-00-l3-leaf0` | 1 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-01-tree-f0` | 2 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-02-hi-all+leaf-fe` | 3 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-03-l2-leaf0` | 4 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-04-leaf-01` | 5 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-05-l0-leaf0` | 6 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-06-l1-leaf0` | 7 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-07-l2-leaf511` | 8 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-08-tree-0f` | 9 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-09-l4-leaf511` | 10 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-10-l3-leaf511` | 11 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-11-l0-leaf511` | 12 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-12-l4-leaf0` | 13 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-13-l1-leaf511` | 14 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-14-tree-top13-ones` | 15 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-15-tree-top13-zero` | 16 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-16-l12-leaf511` | 17 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/pos-17-l12-leaf0` | 18 | `shrincs_verify` | `expected.valid` | pass |
| `TVS-000083/neg-swap-l0-l1` | 19 | `shrincs_verify` | `expected.valid` | pass |

### `src/test/data/shrincs_vectors.json` (41 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `node:0` | 7 | `shrincs_verify` | `valid` | pass |
| `node:1` | 15 | `shrincs_verify` | `valid` | pass |
| `node:2` | 23 | `shrincs_verify` | `valid` | pass |
| `node:3` | 31 | `shrincs_verify` | `valid` | pass |
| `node:4` | 39 | `shrincs_verify` | `valid` | pass |
| `node:5` | 47 | `shrincs_verify` | `valid` | pass |
| `node:6` | 55 | `shrincs_verify` | `valid` | pass |
| `node:7` | 63 | `shrincs_verify` | `valid` | pass |
| `node:8` | 71 | `shrincs_verify` | `valid` | pass |
| `node:9` | 79 | `shrincs_verify` | `valid` | pass |
| `node:10` | 87 | `shrincs_verify` | `valid` | pass |
| `node:11` | 95 | `shrincs_verify` | `valid` | pass |
| `node:12` | 103 | `shrincs_verify` | `valid` | pass |
| `node:13` | 111 | `shrincs_verify` | `valid` | pass |
| `node:14` | 119 | `shrincs_verify` | `valid` | pass |
| `node:15` | 127 | `shrincs_verify` | `valid` | pass |
| `node:16` | 135 | `shrincs_verify` | `valid` | pass |
| `node:17` | 143 | `shrincs_verify` | `valid` | pass |
| `node:18` | 151 | `shrincs_verify` | `valid` | pass |
| `node:19` | 159 | `shrincs_verify` | `valid` | pass |
| `node:20` | 167 | `shrincs_verify` | `valid` | pass |
| `node:21` | 175 | `shrincs_verify` | `valid` | pass |
| `node:22` | 183 | `shrincs_verify` | `valid` | pass |
| `node:23` | 191 | `shrincs_verify` | `valid` | pass |
| `node:24` | 199 | `shrincs_verify` | `valid` | pass |
| `node:25` | 207 | `shrincs_verify` | `valid` | pass |
| `node:26` | 215 | `shrincs_verify` | `valid` | pass |
| `node:27` | 223 | `shrincs_verify` | `valid` | pass |
| `node:28` | 231 | `shrincs_verify` | `valid` | pass |
| `node:29` | 239 | `shrincs_verify` | `valid` | pass |
| `node:30` | 247 | `shrincs_verify` | `valid` | pass |
| `node:31` | 255 | `shrincs_verify` | `valid` | pass |
| `node:32` | 263 | `shrincs_verify` | `valid` | pass |
| `node:33` | 271 | `shrincs_verify` | `valid` | pass |
| `node:34` | 279 | `shrincs_verify` | `valid` | pass |
| `node:35` | 287 | `shrincs_verify` | `valid` | pass |
| `node:36` | 295 | `shrincs_verify` | `valid` | pass |
| `node:37` | 303 | `shrincs_verify` | `valid` | pass |
| `node:38` | 311 | `shrincs_verify` | `valid` | pass |
| `node:39` | 319 | `shrincs_verify` | `valid` | pass |
| `node:40` | 327 | `shrincs_verify` | `valid` | pass |

### `test/spec/vectors/shrincs.kat` (10 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `libshrincs-full` | 125 | `slh_dsa_verify` | `output` | pass |
| `libshrincs-full` | 134 | `slh_dsa_verify` | `output` | pass |
| `libshrincs-full` | 143 | `slh_dsa_verify` | `output` | pass |
| `libshrincs-full` | 152 | `slh_dsa_verify` | `output` | pass |
| `libshrincs-full` | 161 | `slh_dsa_verify` | `output` | pass |
| `libshrincs-full` | 240 | `wots_tw_pubkey_from_sig` | `output` | pass |
| `libshrincs-full` | 260 | `fors_node` | `output` | pass |
| `libshrincs-full` | 271 | `fors_node` | `output` | pass |
| `libshrincs-full` | 282 | `fors_pubkey_from_sig` | `output` | pass |
| `libshrincs-full` | 292 | `xmss_pubkey_from_sig` | `output` | pass |

### `test/spec/vectors/wots_c.kat` (8 pass, 0 fail, 0 not checkable)

| Vector or KAT pin suffix | Line | Function | Reference field or reason | Result |
| --- | ---: | --- | --- | --- |
| `libshrincs` | 52 | `PRF` | `output` | pass |
| `libshrincs-hgrind` | 52 | `PRF` | `output` | pass |
| `libshrincs-hgrind` | 165 | `wots_c_pubkey_from_sig` | `output` | pass |
| `libshrincs-hgrind` | 173 | `wots_c_pubkey_from_sig` | `output` | pass |
| `libshrincs` | 190 | `PRF` | `output` | pass |
| `libshrincs-hgrind` | 190 | `PRF` | `output` | pass |
| `libshrincs-hgrind` | 303 | `wots_c_pubkey_from_sig` | `output` | pass |
| `libshrincs-hgrind` | 311 | `wots_c_pubkey_from_sig` | `output` | pass |

## P2MR hybrid serialization

The node guide `doc/p2mr-pqc.md` at `PIN-R4-net-node` commit `d8b78453361927175ce9c3c4465bd9294659f26a`
has blob `3b020bd70810c933a4b8315e2915e1bd0ffa10ea`. Lines 258–269 identify the fixture
`src/test/data/p2mr_hybrid_secp256k1_vectors.json`, blob `8edc966210718e40727c6b632dbd650adea97970`.
Line numbers below locate each `leaf_version` in the one-based vector order.

* The only key inputs are the three public components on fixture lines 5, 7 and 11. Guide lines 79–88 and 142–150 give their order and the PQC type byte. Each fixture script uses OP_PUSHDATA1, the key length, the assembled key and OP_CHECKSIG.
* Guide lines 30–42 and 52–65 define the program and control block and refer to BIP 341 for tagged hashing. Each TapLeaf input contains the version, a one-byte CompactSize length and the script. TapBranch takes the two computed leaf hashes in lexicographic order. Each control block uses the odd control byte and the other computed hash. No published hash or branch is used to build the tree.
* Each row compares `pubkey`, `leaf_script`, `leaf_hash`, `control_block`, `merkle_root` and `script_pubkey`. Guide lines 46–54 and fixture line 2 also allow checking the script and control bytes at witness indices 1 and 2 and the length-prefixed output script after the eight-byte amount in the selected prevout.

All nine comparisons must pass for a row to pass. Rows 5–8 carry expected
spend errors. These checks cover serialization only. They do not evaluate
signatures, transaction validity, the expected errors or deeper trees.

| Vector | Line | Leaf version | Fields matched | Result | Unmatched fields |
| ---: | ---: | --- | ---: | --- | --- |
| 1 | 18 | `0xc2` | 9/9 | pass | — |
| 2 | 51 | `0xc2` | 9/9 | pass | — |
| 3 | 84 | `0xc4` | 9/9 | pass | — |
| 4 | 114 | `0xc4` | 9/9 | pass | — |
| 5 | 144 | `0xc2` | 9/9 | pass | — |
| 6 | 177 | `0xc2` | 9/9 | pass | — |
| 7 | 210 | `0xc4` | 9/9 | pass | — |
| 8 | 240 | `0xc4` | 9/9 | pass | — |
