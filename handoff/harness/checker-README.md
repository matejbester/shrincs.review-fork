# SHRINCS and P2MR conformance checker

This independent Python checker compares SHRINCS hash and signature verification
results with published vectors. It also checks nine serialization fields per
P2MR hybrid case. It reads local Git objects as data. It runs no project code,
generates no signatures and does not evaluate P2MR spends.

## Run the full check

Start in the workspace root containing `drafts/harness/`, `repo/` and
`upstream/`. Keep the checker and its tests together in `drafts/harness/`.
The scripts locate the workspace relative to `check.py`. Use Python 3 with
the standard library and Git on PATH. The recorded run used Python 3.14.4
and Git 2.53.0. The local Git directories listed below must contain the
specified commits. No checkout or network access is needed.

```sh
SNAP=b2fa87d3f410cd39d9dedb26a5bfac8283a828f4
python3 -I drafts/harness/test_check.py --snapshot "$SNAP"
python3 -I drafts/harness/check.py --snapshot "$SNAP" > drafts/HARNESS-latest.md
head -n 3 drafts/HARNESS-latest.md
```

Expect 56 tests and `OK`. The Markdown report starts with the title and
the following summary line.

```text
**3509 pass, 0 fail, 313 not checkable** across 3822 checks.
```

The report covers 3,743 row IDs. Some rows contribute several comparisons.
The 41 direct node cases repeat inputs referenced by TVS-000025. A pass
means the comparison matched, including expected rejections. The report
distinguishes expected values, recorded observations and input metadata.
It gives a reason for each incomplete check, including missing inputs and
limits on the size of a computation. The full run exits 0 when there are
no failed comparisons, even with incomplete checks.

Both scripts accept a full 40-character lowercase commit ID. Omitting
`--snapshot` resolves the local `upstream/main` once per invocation. Use the
explicit commit to reproduce these results. If Git lacks that commit or the
checker reports a changed pin or vector inventory, check the local objects
against the table and manifest below before comparing totals.

## Check selected rows

From the same shell, supply exact IDs separated by spaces. The first example
compares a JSONL reference with its direct node fixture. The second shows
how one JSONL row can contribute two checks.

```sh
python3 -I drafts/harness/check.py --snapshot "$SNAP" --rows TVS-000025/433-case00 node:0
python3 -I drafts/harness/check.py --snapshot "$SNAP" --rows TVS-000071/c6-valid-00-bal-d1-q0 p2mr:8 libshrincs:52 node:40
```

The two receipts end with these lines, respectively.

```text
2 rows, 2 checks, 2 pass, 0 fail, 0 not checkable
4 rows, 5 checks, 5 pass, 0 fail, 0 not checkable
```

| Source | ID to use |
| --- | --- |
| TVS JSONL | Copy the exact vector ID from the full report. All comparisons for that ID run. |
| Node fixture | `node:0` through `node:40` in zero-based order |
| P2MR hybrid fixture | `p2mr:1` through `p2mr:8` in one-based order |
| Known-answer test (KAT) | Join the source name and one-based start line from the report, as in `libshrincs:52`. |

A receipt prints the snapshot, SHA-256 values for the checker and selected
sources, then the results in request order. Keep the command with its output.
For Boolean checks, `decision=false` records a rejection. The separate
`pass` or `fail` field states whether it matched the reference.

With `--rows`, exit 0 means all checks passed, 1 means a comparison failed,
2 means invalid arguments or selection (including duplicate or unknown IDs),
and 3 means at least one check was incomplete with no failures. A Git or
Python error interrupts the run. Only use receipts with a final summary.

## Pinned inputs and SHA-256

| Directory relative to workspace | Snapshot or R4 pin | Git commit |
| --- | --- | --- |
| `repo` | review snapshot | `b2fa87d3f410cd39d9dedb26a5bfac8283a828f4` |
| `upstream/bip` | `PIN-R4-bip` | `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de` |
| `upstream/libshrincs-8d3798fe` | `PIN-R4-libshrincs-full` | `8d3798fe60f03e12ad71669e55e1e993d7737029` |
| `upstream/libshrincs-db679c57` | `PIN-R4-libshrincs-hgrind` | `db679c5747bb63d21c9f4e6859b92b4729a0b672` |
| `upstream/libshrincs-e33b4a62` | `PIN-R4-libshrincs` | `e33b4a62a686330f68b043e1c75ff70deeb8db71` |
| `upstream/net-node` | `PIN-R4-net-node` | `d8b78453361927175ce9c3c4465bd9294659f26a` |

The Git tree ID for `repo` at `crosstest/vectors/` is
`d17b96f159c5e6651e35d202234d0911fad90f21`. The [input manifest](inputs.tsv)
lists SHA-256 over the raw bytes of each of the 114 files read by the
regression suite, including inventory reads, pin documents and fixtures.
A receipt lists only the sources for the selected comparisons.

| Package file | SHA-256 |
| --- | --- |
| `check.py` | `156e82fca8db1f0075f818346607a0df4d8c9d3c9959addafd7e1b4f7ebe51cc` |
| `test_check.py` | `eb479afdb53e2abad34e66c57e67cafb714bdc51a464ca2688e7a1b10babf415` |
| `inputs.tsv` | `a915d0ea3f60e1dc432aa2c502a127709453214c6b63f77bbb2f721c0bc3c01b` |

To check every input independently from the workspace root, run the following
command. Expect `114 input files verified`.

```sh
python3 -I - <<'PY'
import csv, hashlib, subprocess
with open("drafts/harness/inputs.tsv", newline="", encoding="utf-8") as stream:
    rows = list(csv.reader(stream, delimiter="\t"))[1:]
for expected, folder, rev, path in rows:
    data = subprocess.check_output(["git", "-C", folder, "cat-file", "blob", f"{rev}:{path}"])
    if hashlib.sha256(data).hexdigest() != expected:
        raise SystemExit(f"SHA-256 mismatch in {folder} at {rev} for {path}")
print(f"{len(rows)} input files verified")
PY
```
