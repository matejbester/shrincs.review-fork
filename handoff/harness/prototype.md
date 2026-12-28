# SHRINCS conformance prototype

**37 pass, 0 fail, 0 not checkable** across 37 selected rows.

31 rows use published expected outputs. The other 6 check consistency with input metadata only.

The first check recomputes 32-byte message hashes on both signing paths.
The second recomputes the 16-byte PRF output for a WOTS+C address.
Each row compares the full output byte string. Distinct outputs count repeated
values once within each function. The two KAT files repeat the same PRF cases.

| Function | Rows | Distinct computed outputs | Pass | Fail | Not checkable |
| --- | ---: | ---: | ---: | ---: | ---: |
| `H_msg_sl` | 27 | 23 | 27 | 0 | 0 |
| `H_msg_sf` | 6 | 6 | 6 | 0 | 0 |
| `PRF` | 4 | 2 | 4 | 0 | 0 |

## Reproduction and sources

To reproduce this table from the worker directory with the snapshot available locally, run
`python3 -I drafts/harness/check.py --snapshot 4b07d0b53d8d5410f332d140281dcda8cbd17e5b`.
Omit `--snapshot` to check the current local `upstream/main`.
The script reads local Git objects as data, checks the R4 pins and verifies
each input blob ID. It stops on changed inputs. It uses Python's standard
library for byte packing and SHA-256. No project implementation runs.

Review snapshot `4b07d0b53d8d5410f332d140281dcda8cbd17e5b`. The specification is `PIN-R4-bip`,
commit `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de`, file `bip-XXXX.md`, blob `1269d9fabe800d835f1cec0a09066c6c3a4cb763`.

* L405–407, 536, 2807, 2908–2917 and 3286–3328 define the header fields and message framing. The script takes the randomizer from the signature header when present. It binds the other root after the context. On the stateful path it decodes the variable-width index and checks the published coordinates before encoding the index in eight bytes.
* L1151–1213 define both hashes. TVS-000069 uses `expected.h_msg_sl_digest`. Lines 14–17 supply the fields directly. Lines 18–28 and TVS-000073 use signature and public key bytes. TVS-000073 uses `expected.h_msg_sl`. TVS-000050 supplies `input.h_msg_sf_digest` as intermediate metadata, so those six checks establish internal consistency only.
* L675–713, 735–750, 811–820 and 1050–1073 specify the address and PRF. The KAT field `tree_balanced` supplies the shape byte per L2206–2207. Depth and index are encoded as given. The comparison uses `output` and makes no claim about valid signer configurations.

The JSONL paths are `crosstest/vectors/<set>/vectors.jsonl`. KAT paths are
`test/spec/vectors/wots_c.kat` at the named R4 pins. Lines are one-based.

| Source | Commit or snapshot | Blob |
| --- | --- | --- |
| TVS-000050 | review snapshot | `782b23b831fc9f1a85055ba76a1da6c22f151683` |
| TVS-000069 | review snapshot | `60936c9eb3d4a4ede654da90c8f0656081c998c1` |
| TVS-000073 | review snapshot | `6d2acf3c4ac9e2ff14866032b4fd0d5a703d57d4` |
| PIN-R4-libshrincs | `e33b4a62a686330f68b043e1c75ff70deeb8db71` | `b082d3a07d192cf5344adde03c5fe049c37ab0ed` |
| PIN-R4-libshrincs-hgrind | `db679c5747bb63d21c9f4e6859b92b4729a0b672` | `3c579fbde5bbab5c4477b827ad0aeea3805ef18b` |

## Per-vector results

Selection covers all rows with the named message hash fields in the three
sets and both direct PRF records in each KAT. Other operations and key metadata are
outside the selection. A negative signature case can pass its digest check.
These results do not establish signature validity, digest reduction,
other address types, or the per-message randomizers. The R4 BIP vector
pin lists CSV fingerprints only. No generator was run.

| Vector or KAT pin suffix | Line | Function | Reference field | Result |
| --- | ---: | --- | --- | --- |
| `TVS-000050/verify-e2e-counter0-d1` | 31 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-counter256-d64-u32p1` | 32 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-nonminimal-c2-valid-d64` | 33 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-nonminimal-c2-swap-d64` | 34 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-badsum239-d255` | 35 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000050/verify-e2e-extra-chains-32-35-d1` | 36 | `H_msg_sf` | `input.h_msg_sf_digest` | pass |
| `TVS-000069/dig-01-empty-msg-empty-ctx` | 14 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-02-max-ctx-255` | 15 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-03-ctx-mismatch-control` | 16 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/dig-04-sf-root-binding-control` | 17 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-01-empty-msg-empty-ctx` | 18 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-02-high-nibble-0xf-leaf-0` | 19 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-03-high-bit39-leaf-511` | 20 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-04-nibble-0x0-max-ctx-255` | 21 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/pos-05-layer4-upper-36bit-complete` | 22 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-01-changed-message-replay` | 23 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-02-mut-randomizer-R` | 24 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-03-mut-fors-sig` | 25 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-04-mut-ht-layer0-wots` | 26 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-05-mut-ht-layer2-auth` | 27 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000069/neg-06-mut-ht-layer4-auth-last-byte` | 28 | `H_msg_sl` | `expected.h_msg_sl_digest` | pass |
| `TVS-000073/c1-fors-t0-min-0` | 2 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t0-max-8191` | 3 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t1-min-0` | 4 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t1-max-8191` | 5 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t2-min-0` | 6 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t2-max-8191` | 7 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t3-min-0` | 8 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t3-max-8191` | 9 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t4-min-0` | 10 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t4-max-8191` | 11 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t5-min-0` | 12 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `TVS-000073/c1-fors-t5-max-8191` | 13 | `H_msg_sl` | `expected.h_msg_sl` | pass |
| `libshrincs` | 52 | `PRF` | `output` | pass |
| `libshrincs` | 190 | `PRF` | `output` | pass |
| `libshrincs-hgrind` | 52 | `PRF` | `output` | pass |
| `libshrincs-hgrind` | 190 | `PRF` | `output` | pass |
