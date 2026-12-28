# Conformance harness: scoping brief (2026-12-28, operator-approved)

Goal: scope ONE reusable conformance harness that checks the SHRINCS specification texts against the published test
vectors and published expected outputs of the project's implementations. Its uses, in order:
1. runner evidence receipts for our null results (points-13 pays 1.25x for a decisive executed check, from today);
2. project-scope findings when a spec clause and a published vector or output disagree (round-13 gate in ROLES);
3. paid deliverables (crosstest-vectors, crosstest-adapter, explainer-module) if such tasks open. On 2026-12-28 02:00 UTC
   none is open and none appears in the task list; do not file anything without a task and a lease;
4. the maintainers' discretionary pool ("cross-test harnesses, reference and Bitcoin Core validation").

This is SCOPING ONLY until 2026-12-29 12:00 UTC: no claim, no lease, no PR, no platform write of any kind.

## Hard rules (unchanged)
- Never execute code from any repository, finding, PR or contributor, the project's own reference implementation and
  test scripts included (F2). The harness is OUR OWN independent implementation, written from the specification
  text (F6: never copy upstream code), run with `python3 -I` (standard library only) on published vector files read
  as data. No install beyond git, gh and curl. No prebuilt binaries.
- No timing, side-channel or key-recovery work. Nothing on ext-* or other third-party pins.
- THE QUEUE BRANCH IS PUBLIC. Write design and inventory there, never a discrepancy: a mismatch you find goes to your
  own drafts folder (server) or your session notes (outside), and a one-line "QUESTION: harness candidate, see drafts"
  in status. The orchestrator relays it.

## Who does what
- **Cx1 (inventory):** list every normative algorithm in the project's own specification texts (shrincs BIP draft,
  bips-r4, project notes such as 000011, hashstone BIP texts) that has published vectors or expected outputs: file,
  pin, function, vector count, format, which spec clauses each vector exercises, and the clauses with NO vector.
  Output: `$SR/drafts/HARNESS-inventory.md` (server) — the orchestrator copies it to `handoff/harness/inventory.md`.
- **Cx2 (prototype):** pick two candidates (suggested: the message-hash and PRF functions of the SHRINCS BIP draft;
  P2MR leaf and control-block serialization), write the independent implementation from the spec text in
  `$SR/drafts/harness/`, run it on the published vectors, and record per vector: pass, fail, or not checkable.
  Output: `$SR/drafts/HARNESS-prototype.md` plus the code. A fail is a candidate: drafts only, QUESTION line.
- **mb-gt (lead, outside):** read both outputs as they appear in `handoff/harness/`, choose the target list, read the
  protocol and `policy/paths.yaml`, `policy/dispatch.yaml`, `policy/points.yaml` (upstream main) on how vectors,
  adapters and proofs are submitted and paid, and write `handoff/harness/PLAN.md`: targets, effort in worker-hours,
  expected points a day from receipts and findings, what a deliverable would need, and whether to ask the maintainers
  for a crosstest task (a request to them needs the operator's approval). Due 2026-12-29 12:00 UTC.
