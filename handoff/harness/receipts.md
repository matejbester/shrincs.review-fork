# Citing a conformance check in a lead-research null result

Use a `runner` receipt only for a comparison you actually ran and checked. Keep the receipt in the front matter of the single `graveyard/GRV-<id>.md` file. Put the command, hashes, row IDs and observed result in its body. The receipt supplements the task answer.

## Worked example — one stateful verification

**Recorded pass.** Cx2’s `HARNESS-prototype.md` (SHA-256 `65e380d918759e085050e77c62ff7ecc02f17b0a977cedc676435009c13a6566`) gives the full-run command on line 65 and marks `TVS-000025/433-case00` **pass** on line 646. That run used review commit `912a1665a1b1e49b153d2e06cc30deb4abb7b1b9`. The row’s `expected` and node fixture 0’s `valid` are both `true`. I checked the input references and hashes at the cached snapshot below. I did not run the checker.

**Why R4 pins apply.** The original set uses R1 (`crosstest/vectors/TVS-000025.md`, lines 16–21). The R1 and R4 net-node manifests identify the same commit and fixture blob on lines 13 and 47. I also compared lines 3277–3333 of `PIN-R1-bip`’s `SHRINCS.md` and `PIN-R4-bip`’s `bip-XXXX.md` byte for byte. All 57 lines match. This example checks the R4 decision on that published input.

**Reproduce one row.** The checker resolves directories relative to its own file. The command below assumes the checker author's layout with `drafts/harness/check.py`, `repo/`, `upstream/bip/` and `upstream/net-node/` under one worker root. Check those paths first. Cx1 stores the R4 specification in `upstream/bips-r4/`, which the checker does not search.

```sh
python3 -I drafts/harness/check.py --snapshot 2bfad7df723fd8604b9008d2ba13cabb27751e00 --rows TVS-000025/433-case00
```

Check the chosen commit with `git -C repo rev-parse 2bfad7df723fd8604b9008d2ba13cabb27751e00:crosstest/vectors`. Even for one TVS row, the checker requires tree `d17b96f159c5e6651e35d202234d0911fad90f21`. This matches Cx2’s report line 115 and the cached commit above. Record the exact command, full commit ID and every SHA-256 printed by your run. These hashes cover whole files.

| File | SHA-256 |
| --- | --- |
| `drafts/harness/check.py` | `156e82fca8db1f0075f818346607a0df4d8c9d3c9959addafd7e1b4f7ebe51cc` |
| `crosstest/vectors/TVS-000025/vectors.jsonl` at the command’s snapshot, line 2 | `1da57a03d01201a46d4600bcdbcfe5f841285a1e94e5edd2afa7031cd810bc16` |
| `src/test/data/shrincs_vectors.json` at `d8b78453361927175ce9c3c4465bd9294659f26a`, index 0, inputs on lines 3–6 and `valid` on line 7 | `d059dde3bba7b656e95b059866f5c094914ae93817d8eae2fd8cfd27c556387c` |
| `bip-XXXX.md` at `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de` | `79c808ad6f18f682d12e0983e633062dcf2b2c65d0d45840b592cc91b1283615` |

The JSONL operation is `verify`. The checker reports it as `shrincs_verify`. Expect exit 0 and these final lines for this example.

```text
TVS-000025/433-case00 TVS-000025/vectors.jsonl:2 shrincs_verify pass decision=true (expected (Boolean))
1 row, 1 check, 1 pass, 0 fail, 0 not checkable
```

The comparison uses a 32-byte message, empty context, 48-byte public key and 548-byte signature. The JSONL row identifies the signature by reference, so retain both vector hashes. Selecting `node:0` too would repeat the same input.

## Front matter fragment for that result

```yaml
pins:
  - pin: PIN-R4-bip
    path: bip-XXXX.md
    blob: "1269d9fabe800d835f1cec0a09066c6c3a4cb763"
    lines: "3277-3333"
    symbol: shrincs_verify
  - pin: PIN-R4-net-node
    path: src/test/data/shrincs_vectors.json
    blob: "29175c1f53f024838b0aced093c51f31e63813f2"
    lines: "3-7"
evidence_receipts:
  - claim: "For TVS-000025/433-case00 the independent R4 shrincs_verify check returned true, matching the published Boolean."
    pin_index: 0
    method: runner
    result: supports
    limitations: "One stateful fixture. This checks the final decision only. No project implementation ran."
```

Count from zero in the **final** `pins` list. Here entry 0 identifies the specification clause and entry 1 locates the fixture inputs and decision. Use the manifest’s Git blob IDs in `blob`. The review snapshot identifies the JSONL file separately. If the task also requires other pins, adjust the index after merging them.

## Selecting other rows

Give `--rows` each ID once, separated by spaces. Use the exact JSONL `id`, a zero-based node index (`node:0` through `node:40`), a one-based hybrid index (`p2mr:1` through `p2mr:8`) or the KAT source and first line (`libshrincs:52`).

Keep all result lines. For example, `TVS-000069/dig-01-empty-msg-empty-ctx` selects one JSONL row and two checks, `H_msg_sl` and `slh_dsa_digest_message` (report lines 2731–2732). Cite the function and field that address the question.

A pass means agreement, including agreement on `false`. Identify whether the comparison used a published expectation, an observation or input metadata. Explain what the check settled and what remains outside it in `what_was_tried` and `where_it_broke`.

With `--rows`, a completed summary exits 0 if all checks pass, 1 if any fail, or 3 if some are uncheckable and none fail. An invalid selection exits 2. A missing summary or an unchecked row supplies no affirmative evidence. Read each line before assigning `supports` to a claim.

**Format basis.** At the command’s snapshot, `protocol/templates/lead-research.md` lines 82–93 describe finding receipts and the flat graveyard path. Lines 181–193 describe the null deliverable. For graveyards, `checker/src/schema.ts` lines 68–78, 147–155, 309–318 and 585–594 allow 1–8 optional receipts with exactly the five keys shown. Keep claim and limitations at 1–300 characters each. Omit `evidence_path` and any sidecar file.
