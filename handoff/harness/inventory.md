# SHRINCS conformance vector inventory

Provisional snapshot from cached review commit `2bfad7df723fd8604b9008d2ba13cabb27751e00`, baseline R4. Refresh pending. Counts describe published expectations only. Positions are one-based within the named file. No implementation was run.

## SHRINCS BIP and node fixtures

* `PIN-R4-bip` at `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de`, `bip-XXXX.md` L1397–1477. One worked example for `wots_tw_message_to_indexes` gives 32 message indexes, checksum 260 and final three digits 1, 0, 4. The example begins at the digit stage. It does not independently test message bytes to digits (L590–630).
* `PIN-R4-bip-src` and `PIN-R4-bip-vectors` at `aba7b302fbd97059a52f06c3feb2acde9d3f56e0`. The two files `vectors/keygen.csv.fp` and `vectors/signatures_valid.csv.fp` identify CSVs by fingerprint. CSV row counts are unknown from these files.
* `PIN-R4-net-node` at `d8b78453361927175ce9c3c4465bd9294659f26a`. All files below are relative to `src/test/data/`. Each JSON array element represents one case.

| File | Cases | Published output |
| --- | ---: | --- |
| shrincs_vectors.json | 41 | 29 true and 12 false in valid |
| p521_schnorr_vectors.json | 64 | 34 true and 30 false in valid |
| p2mr_script_vectors.json | 152 | 46 null error and 35 null standard_error, counted separately |
| p2mr_hybrid_secp256k1_vectors.json | 8 | Nested vectors array with intermediate values and transaction, 4 null error |

### SHRINCS verification

Every row of `shrincs_vectors.json` supplies pubkey, msg, ctx, sig and an expected Boolean for `shrincs_verify` (BIP L3244–3342). Comments identify the following groups. Intermediate function outputs have no independent expected values in this file.

| Rows | Coverage in bip-XXXX.md |
| --- | --- |
| 1–6, 10–14, 16–21, 25–28, 37 | Stateful dispatch and FXMSS reconstruction L2453–2511 across several tree shapes |
| 7–9, 15, 22–24 | Stateless dispatch and SLH-DSA verification L2879–2925 |
| 29–31, 33–35 | Message and context binding on both paths, L2965–2973 and verification |
| 32, 36, 38–41 | Indicator, leaf index and all-zero signature cases under verification |

Key generation, public key derivation, leaf selection and signing (L3022–3243) have no direct output assertions in these 41 records.
