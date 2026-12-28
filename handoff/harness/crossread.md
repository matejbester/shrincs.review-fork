# Cx2 checker against the R4 specification

**Latest review** — Cx2 reports 3,509 passes, zero failures and 313 cases without a comparison. The [41 direct node checks](#direct-node-checks-and-row-selection) bring the total to 3,822. They reuse inputs already counted in the [earlier report](#integrated-report-and-intermediate-values). I checked the references and counts independently and read the checker as text. I did not run it.

The [Phase 1](#phase-1-rows-by-source) and [Phase 2](#phase-2-rows-by-source) tables link all 31 SHRINCS report rows to checker revision F and R4 clauses. The earlier sections retain their original revision numbers.

## Initial 645-line revision

**I read the selected SHRINCS computations the same way as Cx2.** Three limits matter when interpreting the table. A header can supply a digest even when full verification stops earlier. A generic hash row can test the byte layout without satisfying a specific caller's input type. A comparison can cover only selected fields of a larger expected object. The examples below identify where each limit applies.

I read `cx2/drafts/harness/check.py` as text, 645 lines, SHA-256 `edb4c640a5863435df37913733ff43c3a2178dc938c5c35cd0d720b1460f5e72`. I did not import or execute the checker, its tests or project code. This is a review of the calculation and selection rules. It supplies no execution verdicts.

- **C** refers to that checker. **B** refers to `bip-XXXX.md` at `PIN-R4-bip`, commit `7bfbd444c4dd8b3899413509b4c0fec5a5c3a1de`, blob `1269d9fabe800d835f1cec0a09066c6c3a4cb763`.
- I used cached review commit `2bfad7df723fd8604b9008d2ba13cabb27751e00`. The two refresh attempts timed out. I checked the 16 distinct vector path and blob pairs from C28–43 and C139–151, the TVS 60 description blob and the BIP, node and two library manifests. TVS numbers refer to `crosstest/vectors/TVS-NNNNNN/vectors.jsonl`, with any suffix before `.jsonl`. Lines are one-based.
- A separate data scan counted **2,069 distinct TVS rows**. The seven source intervals select 597 rows and the operation names select 1,476. TVS 69 lines 14–17 occur in both. With four PRF records from two KAT files, that gives **2,077 SHRINCS comparisons**. Eight separate node fixture rows bring the planned count to **2,085**. Counts include preconditions, observations and metadata.

## Message hashes and their callers

| C function | B clauses | Independent reading |
| --- | --- | --- |
| `message_hash` C94–100, stateless | B1151–1177 | The inner hash takes R, the unpadded seed, the stateless root and the bound message. The outer hash takes R, seed, all 32 inner bytes and four zero bytes. The message bound subtracts 48 from the SHA-256 limit. The helper keeps all 32 output bytes. |
| `message_hash` C94–100, stateful | B1180–1213 | Insert the nine position bytes before the bound message in the inner input and after the inner digest in the outer input. The position is a height and an eight-byte big-endian index. The subtracted length is 57. Even a position containing only zeros has length nine and takes the stateful branch. |
| `digest_case` C103–112, 123–128 | B536–539, 2908–2917, 3280–3298, 3322–3328 | The key splits into seed, stateless root, stateful root. Prefix the original message with zero, one context-length byte, context and the opposite root, in that order. On the stateless path B3298 inserts the stateful root before B2908 adds the context. TVS 69 lines 14–17 supply the four 16-byte fields directly. Other selected rows use signature bytes 1–16 for R. |
| `digest_case` C113–122 | B405–407, 3306–3316, 1208 | The indicator is the height. Subtract it from 255 for depth and round the smaller of depth and 64 up to a byte count. The check against a power of two is equivalent for these inputs because an eight-byte field already fits in 64 bits. Decode once, then use eight index bytes in the hash. TVS 50 also checks the three position annotations. |
| `slh_dsa_digest_reduce` C207–217 | B417–420, 452–460, 2807–2817 | Keep bytes [0,17) intact. Read [17,22) and [22,24) as separate big-endian integers and retain their low 36 and 9 bits. The two quotients and bytes [24,32) are TVS diagnostics. B2817 returns only the FORS digest and two reduced indexes. |
| `slh_dsa_digest_reduce` C218–225 | B689–691, 711–712, 768–779, 1595, 2053–2054, 2156–2165 | Record the current tree and keypair before division by 512. The quotient is the next tree and the remainder is the next keypair. Type 1 uses the current keypair. Type 2 at the last parent has height 9 and index zero because the keypair fits in nine bits. Five address pairs are compared. No parent hash or final root comparison occurs here. |
| `slh_dsa_digest_message` C228–230 | B2804–2817, 2908, 2917, 3298 | C first builds a SHRINCS-bound message, then partitions its stateless digest. The four TVS 69 message rows check the full digest separately as well. The 12 reduce rows start with supplied digest bytes. |

**Where verification stops.** I would count TVS 50 line 36 only as a check of `input.h_msg_sf_digest`. Height 254 gives depth one and a one-byte index. The supplied 612 bytes leave 594 bytes after the header, while B3319 requires 530. B3326 is therefore outside that row's verification path. C103–128 deliberately needs only the header. The other five TVS 50 rows have the prescribed length. All six digest references are metadata. TVS 71 `-bridge` lines 1–36 supply explicit expected digest fields. The 37 stateless references come from TVS 69 lines 14–28 and the two TVS 73 ranges at C35–38. The helper applies the hash input limits, without purporting to enforce B3262, B2910 or the full stateful framing.

## Address fields and hashes

| C function | B clauses | Independent reading |
| --- | --- | --- |
| `address` C154–157 | B536–558, 665–682, 735–750 | Big-endian widths 1, 8, 1, 4, 4, 4 total 22. Converting a string index to an integer belongs to the vector reader. B specifies the bytes. |
| `typed_address` C160–165 | B689, 696, 710, 752–759, 803–808 | Type 0 stores keypair, chain and step. Type 16 leaves the first word zero and uses the next two for chain and step. |
| `typed_address` C166–169 | B699, 713, 810–820, 2206–2207 | Type 21 stores shape, depth, then two zero bytes. The two shifted bytes occupy disjoint positions, so combining them by bitwise OR agrees with addition. Chain goes in word two. The last word stays zero. Checking shape 0 or 1 and byte depth is appropriate for the fixture fields. These checks do not establish an admissible tree configuration. |
| `typed_address` C170–171 | B697–700, 711–714, 822–835 | Types 17, 18 and 22 each have three zero words. The full serialized type 22 address is separate from the prefix used for grinding. |
| `hash_parts` C87–91 and `sha256_fields` C279–282 | B533, 854–870 | Ordered updates hash the concatenation. The first 16 bytes are a prefix of the 32-byte result. The remainder and block count are fixture diagnostics. The latter rounds the length plus one padding marker byte and eight length bytes up to whole 64-byte blocks. |
| `thash` C174–177 | B900–901, 922–923, 944–945, 966–967, 988–989, 1066–1069 | Extend the 16-byte seed to 64 bytes with zeros, then append 22 address bytes and the payload. This helper returns 32 bytes. Each named BIP primitive here returns the first 16. The truncation occurs at the relevant caller. |
| `wots_c_prf` C131–134 | B811–820, 1050–1074 | The type 21 address precedes the 16-byte fixture seed in the hash input despite the order of the BIP parameters. This covers the WOTS+C specialization. There are 512 TVS 60 rows, six TVS 74 rows and two records per KAT file. |
| `wots_c_f` C274–276 | B803–808, 952–969 | Type 16, one 16-byte message, first 16 digest bytes. C341–343 selects the field spelling for each of the 256 TVS 60 and six TVS 74 cases. |
| `h_grind` C180–184 and `phase_result` C344–353 | B403–404, 433, 828–830, 994–1020, 1659–1664 | After the 64-byte seed block come ten address bytes, 32 digest bytes, eight zeros and two big-endian counter bytes. The first 16 output bytes give 32 digits. Only TVS 54 lines 67–72 compare their sum and equality to 240. TVS 60 supplies 16 outputs and TVS 80 line 42 one. Legacy four-byte padding is excluded. |
| `address_fields` C187–204, including `packed` and `output` | B685–719, 735–750, 966–967, 1011–1012, 1066–1069 | Six typed operations cover 20 address rows. TVS 74 `-adrs` lines 32–34 use supplied payload words. Line 35 takes the ten-byte prefix and the eight-zero-byte result. Line 51 holds its three supplied words fixed and compares two type-specific outputs and the Boolean for that pair. |
| `thash_fields` C285–299 | B900–989 and TVS 60 description L101 | The affine coefficients 157, 59 and 17 match the vector description's three hex constants. Reduction to one byte agrees with the specified modulus. The 513 lengths give a truncated output. TVS 54's 15 literal messages give both lengths of digest and diagnostics on 86 plus the message length. The library capacity flag is outside this comparison. |

**Scope of the generic rows.** For example, TVS 74 `-adrs` line 33 supplies a 16-byte payload and type 17. B922 requires 512 chain bytes for a full `T_sf` call. I count the row as address and common framing coverage only. Likewise, C187–204 handles generic words directly, independently of the shape interpretation in C166–169.

## Integer and digit helpers

| C function | B clauses | Independent reading |
| --- | --- | --- |
| `uint_be` C249–254 and C334–336 | B494–518, 536–558 | Widths 1, 2, 4 and 8 cover the 20 TVS 36 cases. Overflow becomes a false range flag and null hex in the fixture. The BIP defines encoding only within range. Its general byte conversion also serves other widths. |
| `base_2b` C257–264 | B561–568, 593–628 | A short input is shifted left to append zero bits. A long input is shifted right to keep the requested leading bits. Splitting from the highest group preserves leading zeros because the output count is fixed. Width and count must both be positive. |
| `wots_tw_message_to_indexes` C267–271 | B416, 445–448, 1397–1422, 1454–1475 | The 32 complements sum to 480 minus the digit sum. The checksum fits three nibbles since it is at most 480. The first needs no extra mask. B1458's 260 gives 1, 0, 4 in that order. All 545 TVS 72 rows compare the full 35-element array. |
| `digit_result` C302–321 | B593–596, 1412–1420 | TVS 2 lines 1–3 and TVS 27 lines 1–5 compare precondition classifications. TVS 2 lines 4–13 take digits from the R1 observation. TVS 27 lines 6–22 have expected arrays. An assertion location is outside this comparison. |

## Fixture handling and reporting

These functions implement the local comparison rules. The SHRINCS BIP imposes no Git, JSONL or report format.

| C functions | What the reader can infer |
| --- | --- |
| `git`, `require`, `read_blob`, `pinned`, `octets` C58–84 | Reads Git objects, checks blob identities and manifest entries, and decodes pairs of hex digits with optional length checks. A failed requirement stops processing. B536–539 concerns the decoded bytes. |
| `field_result` C233–246 and `compare` C386–389 | Shared fields are compared with JSON types preserved. A differing shared field takes precedence over missing fields. Extra expected keys can remain unchecked. Missing byte references are uncheckable and malformed byte encodings raise a validation error. |
| `phase_result`, `phase_op`, `collect_phase` C324–374 | Dispatch uses `op` on 11 listed files. The phase filter selects 1,476 rows. The digest and PRF ranges have a separate selector. |
| `kat_records` C377–383 and `collect` C392–420 | Selects the seven ranges at C28–43 and PRF blocks starting at lines 52 and 190 of each `test/spec/vectors/wots_c.kat`. I checked those four starts in the two commits at C44–49. Rows from the two files are counted separately. |
| `render`, `render_group`, `snapshot`, entry point C491–645 | The source path and line identify distinct TVS rows. Individual checks count separately. The final status tests for failures. A successful exit alone does not establish that every comparison was checkable. |

### Node fixture outside the SHRINCS BIP

`tagged_hash` C423–425, `hybrid_tree` C428–452, `HybridRow.status` C460–465, `hybrid_row` C468–477 and `collect_hybrid` C480–488 have no SHRINCS algorithm clause. I used `PIN-R4-net-node` commit `d8b78453361927175ce9c3c4465bd9294659f26a`, `doc/p2mr-pqc.md` L35–42, 46–56, 64–65, 79–85, 142–150 and 260–264 for scope. The guide delegates tagged hashing to BIP 341. I did not review that external specification.

The two assembled public keys have lengths 147 and 98. With the fixture's push and final opcode, the scripts have lengths 150 and 101. Each control block has one version byte with low bit set and one 32-byte sibling. The compared output program has 34 bytes. The two witness positions and the amount-stripped prevout supplement six named fields. The row status requires all nine comparisons. This covers serialization of the one two-leaf fixture only.

The reviewed file ends at C645. The Phase 2 recovery and verification functions in `HARNESS-phase2.md` have no corresponding implementations in this snapshot. Recheck the file fingerprint before carrying these line references forward.

## Which published values does the checker compare?

**All 75 selected TVS rows with a `valid` field use a digest as their reference.** In this snapshot C checks a message hash on those rows. The final verification decision remains a separate Phase 2 comparison. For example, on TVS 71 `-bridge` line 1, C compares `digest_hex` alone. The six other header and counter fields and `valid` are outside that comparison.

I matched the selectors at C28–43, C139–151 and C359–374 to the field names at C187–246, C279–356 and C392–409. Counts below use distinct file and line pairs on the snapshot above. They exclude the KATs and node fixture. I inspected field names, types and array lengths without computing the outputs.

| Reference selected | Rows | Interpretation |
| --- | ---: | --- |
| Entire expected object | 1,392 | Every top-level key is selected, including one-key objects. |
| Entire expected array | 562 | 17 base conversions and 545 WOTS+TW index arrays. |
| Part of the expected object | 91 | 69 digest rows and 22 rows with additional diagnostics. |
| Expected precondition | 8 | C checks the assertion prefix only. |
| R1 observation | 10 | C uses the published result array instead of the prose expectation. |
| Input annotation | 6 | C uses the supplied stateful digest. |
| **Total** | **2,069** | **1,954 select the entire expected object or array.** |

### Lookup by source line

Field names are relative to `expected` unless another source is specified. The two tables partition the 2,069 rows. TVS 69 lines 14–17 occur in both C selectors. Their combined selection covers the full object, so each appears once below.

| TVS and lines | Rows | Complete object or array selected |
| --- | ---: | --- |
| 27 L6–22 and 72 L1–545 | 562 | All digits in order. TVS 27 has `out_len` elements per row and TVS 72 has 35. |
| 36 L1–20 | 20 | `in_range`, `hex` |
| 54 L1–20 | 20 | `adrs` |
| 54 L27–48 | 22 | `digest32`, `truncated16`, `padded_blocks`, `rem_mod_64` |
| 60 L1–16 and its three sweeps | 1,297 | `output` for grinding, then `-sweep-f` L1–256, `-sweep-prf` L1–512 and `-sweep-thash` L1–513 |
| 69 L2–17 | 16 | `fors_digest`, `tree_index`, `leaf_index`, `raw_tree_index_40b`, `raw_leaf_index_16b`, `discarded_tree_nibble`, `discarded_leaf_high7`, `unused_tail_8b`, `layers`. L14–17 add `h_msg_sl_digest`. |
| 74 `-adrs` L32–34 | 3 | `adrs`, `type_byte`, `out` |
| 74 `-adrs` L36–47 | 12 | `out` for PRF on L36–41 and F on L42–47 |
| 74 `-adrs` L51 | 1 | `out_hash`, `out_prf`, `distinct` |
| 80 L42 | 1 | `digest_16` |

Each of the 80 layer entries on TVS 69 L2–17 contains exactly `layer`, `tree_address`, `keypair_index`, `wots_tw_pk_adrs` and `xmss_root_adrs`. C239–240 compares the array in order, sorting object keys. The eleven later rows L18–28 have a separate selection below.

| TVS and lines | Rows | Selected value | What remains outside the comparison |
| --- | ---: | --- | --- |
| 2 L1–3 and 27 L1–5 | 8 | Prefix `AssertionError ` including the trailing space | Assertion location and remaining text |
| 2 L4–13 | 10 | `observed.r1_reference.result` | Prose expectation |
| 50 L31–36 | 6 | `input.h_msg_sf_digest` | `valid` |
| 54 L49–53 and L55–64 | 15 | `full_sha256`, `out16`, `total_preimage_len`, `rem_mod_64` | `within_libshrincs_thash_cap` |
| 54 L67–72 | 6 | `out16_pad8`, `nibble_sum_pad8`, `constant_sum_hit_pad8` | `out16_pad4_legacy`, `nibble_sum_pad4_legacy` |
| 69 L18–28 | 11 | `h_msg_sl_digest` | Eleven other keys per row, including `layers`, `fors_pubkey`, `reject_stage` and `valid` |
| 71 `-bridge` L1–36 | 36 | `digest_hex` | `leaf_depth`, `leaf_height`, `leaf_index`, `leaf_index_size`, `r_hex`, `wots_counter`, `valid` |
| 73 L2–13 and `-boundary-2` L1–10 | 22 | `h_msg_sl` | Ten other keys on 20 rows and nine on the last two boundary rows. All include `valid`. |
| 74 `-adrs` L35 | 1 | `adrs_prefix10`, `type_byte`, `out_8b` | `out_4b` |

**Recount.** Among 1,489 object rows, C selects 1,768 of 2,393 top-level key occurrences. Count `layers` once per object. The 625 remaining occurrences comprise 6 in TVS 50, 27 in TVS 54, 121 in TVS 69, 252 in TVS 71, 218 in TVS 73 and one in TVS 74. TVS 54 L54 and L65–66 use the same five expected keys as L49, but their operation names are `thash_h2` and `thash_over_cap`. C359–363 selects only `thash` from these three names, so those three lines enter neither count.

## Reconciliation of the Phase 1 report

I checked C491–530 and C620–627 against Cx2's `HARNESS-prototype.md`, SHA-256 `ca32e26164a66bb814ecc5300083f7bdcb243c91515f217a43538aa28e007025`. The report names review commit `62b82cd0a3f1a8490bc9dfc8722689b1edac4279`. That commit was unavailable in the local shallow clone. All 16 TVS blobs listed at report L83–98 matched the cached commit above. The two KAT blobs at L99–100 and the node fixture also matched their pins.

**All 2,077 SHRINCS detail entries matched.** I independently built a list from the pinned data using source path, line, vector ID or KAT pin suffix, function and reference label. I compared multiplicities, checked the 17 group headings at L117–2277 and summed all 20 function rows at L23–42. I checked the eight node entries at L2296–2303 by ordinal, source line and leaf version. The reported status columns add up. This checks the accounting only. I did not recompute the reported outputs.

| Source of reference | Checks | Recount |
| --- | ---: | --- |
| Published TVS expectations | 2,057 | Includes eight precondition classifications. TVS 69 L14–17 contribute four message hashes and four digest partitions across four rows. |
| Published KAT outputs | 4 | Each pin supplies a record at L52 and L190. The record fields match between pins at both positions. |
| Recorded observations | 10 | TVS 2 L4–13 account for all ten in the `base_2b` group. |
| Input metadata | 6 | TVS 50 L31–36 account for all six in the `H_msg_sf` group. |

The first two groups give the report's 2,061 expected comparisons. TVS rows alone give 2,073 checks on 2,069 distinct file and line pairs. The eight node rows bring the grand total to 2,085 checks.

**Repeated reference bytes.** I counted decoded published values separately from the reported computed values at L44–45. Of the 37 stateless digests, 33 are distinct. TVS 69 L19 and L25–28 share one value. All 42 stateful digests are distinct, including the six annotations. The 36 bridge expectations use one index byte on 27 rows, two on six and eight on three. The 522 PRF references contain 520 distinct values. Only the two repeated KAT pairs reduce this count. The TVS 60 PRF sweep supplies every combination of two shape values and 256 depth bytes once.

## Phase 2 verification functions

**D** denotes the 888-line `check.py` revision, SHA-256 `a0fb68900b3dc1b76f33b733e2b8575b886284b6b47f6d911ee12c6f2cd6962b`. **B** still denotes R4 blob `1269d9fabe800d835f1cec0a09066c6c3a4cb763`. I read D as text. D395–423 and D879–888 collect the earlier checks and node fixture. No Phase 2 row reaches these new functions from that entry point in D. The 2,085 reported checks therefore provide no execution evidence for the new functions.

### Shared operations and WOTS recovery

| D function | B lines | Independent reading |
| --- | --- | --- |
| `OutsideDomain`, `domain`, `uint`, `fixed` D428–444 and `sl_address` D479–483 | 482–518, 665–674, 752–801 | The helper checks lengths on decoded bytes and unsigned ranges on integers. The stateless tuple has a 16-byte seed, an 8-bit layer, a 64-bit tree and a 32-bit pair. An entry precondition failure has no specified return value. Keep that case separate from an optional key returning null or a verifier returning false. |
| `compress` D447–448 with D154–157, 174–177 | 689–716, 900–901, 922–923, 944–945, 966–967, 988–989, 1066–1069 | The caller supplies the address type and input length. The shared framing truncates to 16 bytes for a single chain step, a pair of children, a list of tips or roots, and the fixture PRF. |
| `chunks` D461–462 and `chain_tips` D451–458 | 403–404, 416, 432, 445–449, 710–711, 1313–1327, 1355–1368, 1587–1595, 1834–1841 | Each 16-byte piece starts at its digit and uses step numbers through 14. Digit 15 leaves the piece unchanged. Type 0 retains the keypair and type 16 uses zero. Concatenating the tips in chain order gives 560 bytes under type 1 or 512 under type 17. |
| `grind_bytes`, `h_grind` D180–187 and `wots_c_pubkey_from_sig` D465–476 | 433, 536–558, 828–830, 1011–1012, 1652–1664, 1820–1841 | The first two bytes of a 514-byte signature already encode the counter in the order B1012 needs. D preserves both bytes, including any leading zero. The fixture wrapper packs the integer separately. The ten-byte address prefix, digest, eight zeros and counter follow the padded seed. A sum other than 240 yields no key. The remaining 512 bytes supply 32 chain pieces. |
| `wots_tw_pubkey_from_sig` D486–490 with D260–274 | 445–449, 593–628, 1412–1420, 1579–1595 | The 16-byte message supplies 32 high-first nibbles. Three checksum nibbles complete the 35 starting positions. This function accepts a UInt32 pair. The nine-bit restriction belongs to the XMSS caller at B2046. |

### Standalone nodes and recovery paths

| D function | B lines | Independent reading |
| --- | --- | --- |
| `fixture_leaf` D493–500 | 694, 699, 713, 715, 761–766, 810–820, 1498–1512, 1727–1745 | A missing pair selects the stateful case. Pair zero still selects WOTS-TW. Type 5 uses the pair and chain. Type 21 uses shape and depth in the first two bytes and the chain in the next word. Both start every chain at zero. These fixture calls build leaves from published seeds. |
| `subtree` and nested `visit` D503–510, `coordinates` D513–517 | 1952–1966, 2362–2381, 2628–2648 | Test the leaf condition first. Otherwise concatenate children at twice the index and its successor one level lower, then use the current parent address. The index limit is the tree count times two to the remaining height for XMSS and FORS. FXMSS has separate bounds. |
| `xmss_node` D520–526 | 418, 774–779, 1944–1966 | Height is at most nine. At zero the index is the WOTS-TW pair. Type 2 uses zero, height and index as payload words. |
| `fxmss_node` and nested `leaf` D529–547 | 405–407, 832–835, 2204–2212, 2346–2381 | Check the two shapes, depth, width and index restrictions. Height equal to 255 minus configured depth ends both shapes. Index one also ends an unbalanced branch. The type 18 parent uses absolute height and index. These shape checks apply to node construction. |
| `ascend` D550–555 | 2053–2061, 2497–2507, 2739–2751 | At step k starting from zero, the current index is the original shifted right by k. Its low bit chooses sibling order. Its quotient by two selects the parent. D passes the one-based level to each address builder. |
| `fxmss_pubkey_from_sig` D558–568 | 434–435, 2471–2472, 2477–2507 | Both the inclusive 530–4,594 range and the exact size of 514 plus 16 bytes per level apply. Every UInt64 index is permitted here. The outer verifier checks fit at the encoded depth. A null WOTS+C key propagates. The first parent is one height above the leaf. |
| `xmss_pubkey_from_sig` D571–577 | 449–450, 2038–2061 | The pair must be below 512. The 704 bytes split into 560 for recovery and nine 16-byte siblings. The parent heights run from one through nine. |
| `fors_node` with `location` and `leaf` D580–594 | 419–420, 781–788, 796–801, 2572–2586, 2619–2648 | Indexes span all ten trees. At height zero the type 6 address has a zero middle word. The type 3 address uses height zero for the leaf and the current height for each parent. Both preserve the pair and global index at their level. |
| `fors_pubkey_from_sig` and `location` D597–610 | 452–453, 593–628, 790–794, 944–945, 2721–2753 | The leading 130 bits of 17 bytes select ten offsets. Each 224-byte section has a 16-byte preimage and 13 siblings. Adding 8,192 times the tree ordinal gives the global index. After 13 divisions its quotient is the tree ordinal. Type 4 compresses the ten ordered roots. |

### Verification and trace fields

| D function | B lines | Independent reading |
| --- | --- | --- |
| `hypertree_verify` D613–627 | 417–418, 450–451, 456, 2148–2165 | The starting tree uses at most 36 bits and the leaf at most nine. Each of five 704-byte sections supplies the next message. The old tree divided by 512 gives the next tree and its remainder the next leaf. Compare the fifth root with the stateless root. |
| `slh_dsa_verify` D630–643 with D94–100, 210–228 | 452–460, 1151–1177, 2804–2817, 2886–2922 | The message limit simplifies to 2^61 minus 306. The signature splits at 16, 2,256 and 5,776 bytes. D checks length before allocating the contextualized message. B2908 builds it first. Both give false on a wrong length within the input domain. The first 17 digest bytes and reduced indexes feed FORS at layer zero. Its key enters the hypertree. |
| `shrincs_verify` D646–653 | 455, 3002–3014, 3261–3298 | The message cap is 2^61 minus 384. Here an overlong context returns false, whereas B2904 makes the context bound a precondition for a direct SLH-DSA call. D groups the context, key size and empty signature checks before unpacking. Indicator 255 removes one byte and prefixes the message with the stateful root. |
| `shrincs_verify` D654–663 | 405–407, 436–437, 1180–1213, 3300–3338 | The length must lie in 548–4,619. The index uses up to eight bytes, rounded up from depth. D tests index fit at every depth using Python integers. At depth 64 or more the encoded width already guarantees fit, matching B3312–3314. Check the exact remainder before hashing. Bind the stateless root after context. D compares directly with the 16-byte stateful root, so a null recovery gives false as in B3330–3333. |

**Trace order matters.** With an initially empty trace, a direct hypertree call appends five root strings. A full stateless call that reaches FORS appends the FORS key first, then those five roots. On TVS 69 L18–28 the six corresponding fields are `expected.fors_pubkey` and `expected.layers[j].recovered_root` for j from zero to four. These 11 rows have 66 such fields. TVS 73 supplies the FORS key on 22 rows without the five root fields. D654–663 appends nothing on the stateful path. These counts describe available references. A comparison requires a row selector and a caller that reads the trace.

## Phase 2 selection and reporting

**E** denotes the 1,193-line checker, SHA-256 `a9e27c66380146db3952601dcdb56964e6429dcfae87fa69c0a46a08f0e2b27e`. The D function lines above still apply. E1012–1013 now combines the hash checks, verification rows and supplementary KATs. E1184–1193 also collects the node fixture. I counted inputs and reference fields independently from the cached vector tree `d17b96f159c5e6651e35d202234d0911fad90f21`. These are predicted counts, with no pass or fail assignments.

| Phase 2 group | Selected | With comparison | Without comparison |
| --- | ---: | ---: | ---: |
| Helpers other than WOTS+C | 326 | 102 | 224 |
| WOTS+C recovery | 432 | 417 | 15 |
| Outer verification | 921 | 847 | 74 |
| Supplementary KATs | 17 | 17 | 0 |
| **Total** | **1,696** | **1,383** | **313** |

### How the selectors relate to the clauses

- **File selection.** `verification_files` E682–690, `verification_op` E867–875 and `collect_verification` E878–896 are local reporting rules. The 96 JSONL files contain 7,027 rows without blank lines. Reading either operation field and separating TVS 71's WOTS+C cases by the node height yields 1,679 selected rows. Each row has one Phase 2 label. The collector records an unmet input condition separately from a false Boolean.
- **Helper values.** `helper_value` and `helper_result` E783–824 apply the argument order in the D tables. The R1 partition in `HARNESS-phase2.md` gives 100 eligible rows and 224 outside the B482–518 types or function preconditions. TVS 31 and 44 supply eight eligible expected fields. The other 92 use observations, including the TVS 41 model. Two more TVS 72 rows give expected hex directly. The string indicating no key becomes null before type comparison.
- **WOTS+C.** `wots_result` and nested `recover` E827–864 use B1011–1012 and B1820–1841. Of 50 named and 382 related rows, eight use legacy verifier padding, three lack a signature and four have incomplete inputs (private note). Three other rows at L8–10 each compare two keys in one row. The 417 comparable rows therefore describe 420 recoveries.
- **Resolving inputs.** `reference_inputs`, `fingerprint` and `outer_args` E693–758 reconstruct the four B3277–3279 arguments. TVS 23 uses the key at `fxmss.kat` L27. TVS 24 uses the tuple at `shrincs.kat` L18–21. Both blobs match the full pin cited in the map. TVS 25 references 41 indexed node cases in blob `29175c1f53f024838b0aced093c51f31e63813f2`. The three lookups add 11, three and 41 tuples to 792 inline tuples. The 74 exclusions comprise 55 missing keys, 15 missing base signatures and four signing errors.
- **Outer results.** `outer_result` E761–780 uses 798 expected decisions and 49 historical observations. TVS 67 uses the verify field. TVS 23's three eligible combined cases use the observed verify field. E776–779 adds the six trace fields on each of 11 TVS 69 rows to its Boolean comparison, in B2919–2922 and B2159–2165 order. It reads no trace fields from TVS 73.
- **Supplementary records.** `supplementary_kats` E904–941 reads the output as hex, a Boolean digit or the word for no key. The WOTS+C file at the hgrind pin contributes L165, 173, 303 and 311. The full pin's `shrincs.kat` contributes SLH-DSA at L125, 134, 143, 152 and 161, WOTS-TW at L240, FORS nodes at L260 and 271, FORS recovery at L282 and XMSS recovery at L292. TVS 80's `r4_replay-part1.kat` blob `cfd8afa50dd6c64cfe80b2579c27047d9eb85b00` contributes three SLH-DSA records at L55, 73 and 91. The corresponding B lines are in the D tables.

**Combined report check.** For E1016–1058 and E1140–1141 I matched physical file and line pairs across the selections. Phase 1 and Phase 2 share 75 rows, comprising six in TVS 50, 11 in TVS 69, 36 in TVS 71 and 22 in TVS 73. The union is 2,069 + 1,679 − 75 = **3,673 distinct JSONL rows**. The four earlier overlaps within Phase 1 remain separate checks. Adding 21 KAT records and eight node rows gives **3,781 checks**. Of 3,773 SHRINCS entries, 3,460 have comparisons, comprising 3,303 expected values or classifications, 151 observations and six input annotations. The remaining 313 have no comparison.

## Integrated report and intermediate values

**F** is the 1,201-line checker, SHA-256 `ea198789399c5889d8d8fd2e7d3ca26abc6da54fb57673314973d1fd7b565144`. **P** is Cx2’s `HARNESS-prototype.md`, SHA-256 `4bcc8fcd33aa0847a3df3f63ee4c854db2b7d9fe4a86933925c3fec1014b6c3b`. These identify the files I read. P names snapshot `b06e9caabf9261704420f962f289e2004d59db57`. That commit was unavailable here after two fetch timeouts. Its reported vector tree matches the cached tree used for E. I checked the 22 source rows at P114–135 by blob ID and confirmed the BIP pin and blob at the cached manifest’s L14 and L17.

### Phase 1 rows by source

The [earlier clause notes](#message-hashes-and-their-callers) use revision C. This index uses the integrated checker F and the 20 Phase 1 SHRINCS summary rows in P. Each count is the number of detail entries for the functions on those report lines. The eight node serialization cases are separate.

| Report lines | Checker functions and lines | R4 lines | Checks |
| --- | --- | --- | ---: |
| 23–24 | `message_hash` 94–100, `digest_case` 103–128 | 1151–1213, 2908–2917, 3280–3328 | 79 |
| 25 | `wots_c_prf` 131–134 | 811–820, 1050–1074 | 522 |
| 26–33 | `address` 154–157, `typed_address` 160–171, `address_fields` 190–207 | 665–719, 735–835, 966–967, 1011–1012, 1066–1069 | 25 |
| 34 | `base_2b` 260–267, `digit_result` 305–324 | 561–568, 593–628 | 35 |
| 39 | `grind_bytes` 180–182, `h_grind` 185–187 | 994–1020, 1659–1664 | 23 |
| 41 | `hash_parts` 87–91, `sha256_fields` 282–285 | 533, 854–870 | 22 |
| 43–44 | `slh_dsa_digest_reduce` 210–228, `slh_dsa_digest_message` 231–233 | 2804–2817, 2908–2917, 3298 | 16 |
| 46 | `thash` 174–177, `thash_fields` 288–302 | 900–989, 1066–1069 | 528 |
| 47 | `uint_be` 252–257 | 494–518, 536–558 | 20 |
| 48 | `wots_c_f` 277–279 | 803–808, 952–969 | 262 |
| 50 | `wots_tw_message_to_indexes` 270–274 | 1397–1422, 1454–1475 | 545 |
| **Total** | | | **2,077** |

F395–423 collects 597 JSONL checks and four known-answer records for P23–25. F327–377 supplies the remaining 1,476 checks, including the eight address operations on P26–33. The 2,077 checks use 2,061 published expectations, ten historical observations for `base_2b` and six input annotations for `H_msg_sf`. The latter six also have a separate outer verification entry in Phase 2.

### Phase 2 rows by source

The [clause index](HARNESS-phase2.md#clause-index) counts JSONL rows by their published operation name. The checker groups them by the function it checks. **713 rows use that function’s name, 966 use another name and 17 come from known-answer files.** I joined P’s Phase 2 entries to the 96 JSONL files by path and line, checked the vector IDs and compared each function name with the row’s `op` or `function`. All 1,679 selected JSONL positions are distinct within Phase 2. P supplies the comparison outcomes.

The R4 column spans each specification section up to the next heading. The checker column gives the definition in F, and the report column points to the summary row in P. Of the 1,383 Phase 2 comparisons, **1,242 use published expectations and 141 use historical observations**. None uses input metadata. The [function notes](#phase-2-verification-functions) explain the checks within these ranges.

| Function | R4 lines | Checker lines | Report line | Same name | Other name | KAT | Total | Compared | No comparison |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `fors_pubkey_from_sig` | 2699–2757 | 597–610 | 36 | 0 | 0 | 1 | 1 | 1 | 0 |
| `slh_dsa_verify` | 2879–2925 | 630–643 | 45 | 1 | 0 | 8 | 9 | 8 | 1 |
| `wots_tw_pubkey_from_sig` | 1558–1599 | 486–490 | 51 | 6 | 0 | 1 | 7 | 7 | 0 |
| `xmss_pubkey_from_sig` | 2017–2065 | 571–577 | 53 | 39 | 0 | 1 | 40 | 12 | 28 |
| `xmss_node` | 1923–1970 | 520–526 | 52 | 40 | 0 | 0 | 40 | 10 | 30 |
| `hypertree_verify` | 2127–2169 | 613–627 | 40 | 46 | 0 | 0 | 46 | 8 | 38 |
| `wots_c_pubkey_from_sig` | 1802–1845 | 465–476 | 49 | 50 | 382 | 4 | 436 | 421 | 15 |
| `fxmss_pubkey_from_sig` | 2453–2511 | 558–568 | 38 | 50 | 0 | 0 | 50 | 17 | 33 |
| `fors_node` | 2591–2652 | 580–594 | 35 | 57 | 0 | 2 | 59 | 20 | 39 |
| `fxmss_node` | 2326–2385 | 529–547 | 37 | 87 | 0 | 0 | 87 | 32 | 55 |
| `shrincs_verify` | 3244–3342 | 646–663 | 42 | 337 | 584 | 0 | 921 | 847 | 74 |
| **Total** | | | | **713** | **966** | **17** | **1,696** | **1,383** | **313** |

Only two functions draw on other operation names. WOTS+C recovery takes 10 `keygen`, 92 `sign` and 48 `verify` rows from TVS 71, plus 232 rows with other `wots_c_` names. Outer verification takes the other 374 `verify` rows, 70 stateful rows and 140 combined signing and verification rows. Thus the map’s 921 outer rows already include all 584 with other names. To reproduce the Phase 2 total from the map’s opening counts, add 375 lower-level rows, one SLH-DSA row, 921 outer rows, 382 additional WOTS+C rows and 17 KAT records.

### What changed in the comparisons

F761–788 checks the outer decision and, for 69 of the 847 complete tuples, additional fields. The following counts are from the JSONL data. True and false refer to the **published decision**. A row can pass its comparison when the decision is false.

| Source | True | False | Extra fields checked within those rows | Count |
| --- | ---: | ---: | --- | ---: |
| TVS 69 L18–28 | 5 | 6 | FORS key and five recovered roots | 66 |
| TVS 73 main L2–13 and boundary-2 L1–10 | 22 | 0 | FORS key | 22 |
| TVS 71 bridge L1–36 | 36 | 0 | Encoded WOTS+C counter | 36 |
| Remaining complete tuples | 375 | 403 | Decision only in the outer check | 0 |
| **Total** | **438** | **409** | | **124** |

- **Stateless trace.** F630–643 obtains the FORS key before the five calls to XMSS recovery in F613–627. This follows B2913–2922 and B2159–2165. F776–779 compares all six entries on TVS 69. F780–782 now compares only the first entry on the 22 TVS 73 rows with a published key. I confirmed the 33 key fields and 55 layer roots each decode to 16 bytes. The other 32 TVS 73 outer rows supply a decision alone.
- **Stateful counter.** F783–787 reads two big-endian bytes after the indicator, randomizer and variable-width leaf index. B405–407 and B3306–3319 define that offset. B2484–2493 takes the initial 514 bytes of the remaining signature as the WOTS+C signature. B537 and B1827 decode its first two bytes. I located the same counter from the other end by subtracting 16 bytes per authentication level and 514 bytes from the total signature length. All 36 counters agree with the published field. The starting offsets are 18 on 27 rows, 19 on six and 25 on three, counting from zero. The 36 fields contain 31 distinct integers. This checks parsing of a supplied counter. It does not test how a signer selected it.
- **Line references.** The D verification function locations still apply. For F, use L791–832 for helpers, L835–872 for WOTS+C, L875–904 for selection and collection, L912–949 for supplementary records, L1020–1063 for collection and totals and L1176–1183 for detail tables. The additional fields contribute to each row’s result. They add no separate checks to P.

### Independent reconciliation

I read the 7,027 in-scope JSONL rows as data and selected operations and digest fields independently of P’s detail rows. The set of **3,752** file, one-based line, function and vector ID combinations matched P exactly. Of the 3,673 physical rows, 3,594 occur once and 79 twice. The second appearances comprise 15 in TVS 69, 36 in TVS 71, 22 in TVS 73 and six in TVS 50. I checked that the named reference fields exist for all 3,439 comparable JSONL entries, including each part of the multi-field references.

| Source | Comparable | Without comparison | Total |
| --- | ---: | ---: | ---: |
| JSONL | 3,439 | 313 | 3,752 |
| Known-answer records | 21 | 0 | 21 |
| Node serialization fixtures | 8 | 0 | 8 |
| **Total** | **3,468** | **313** | **3,781** |

I matched each known-answer record to its pin or replay file, function line and output field, and all eight node positions to the fixture’s leaf-version lines. Summing the SHRINCS detail entries reproduced all 69 file headings and 31 function rows, including 3,303 expectations, 151 observations and six input annotations. The 41 node verification cases are already present through TVS 25. The eight serialization fixtures are separate.

The 313 exclusions also reconcile by row. The [R1 partition](HARNESS-phase2.md#which-r1-observations-can-be-compared) correctly predicts 100 comparable rows and 224 exclusions. Each of the 130 type or width cases and 94 entry-condition cases has a reason in the corresponding category. The 15 WOTS+C exclusions comprise six legacy cases in TVS 71, two in TVS 74, three missing signatures in TVS 62 and four with incomplete inputs there (private note). The 74 outer exclusions comprise 55 unavailable keys in TVS 23, 15 unavailable signatures in TVS 24 and four signing errors in TVS 79. These are limits on comparisons. P supplies the execution results.

## Direct node checks and row selection

I read the updated Cx2 checker (SHA-256 `156e82fca8db1f0075f818346607a0df4d8c9d3c9959addafd7e1b4f7ebe51cc`) and report (SHA-256 `65e380d918759e085050e77c62ff7ecc02f17b0a977cedc676435009c13a6566`). The report names review snapshot `912a1665a1b1e49b153d2e06cc30deb4abb7b1b9`. Its vector tree at line 115 matches the cached snapshot used for the [receipt example](HARNESS-receipts.md).

The new checks at report lines 4257–4297 use the 41 cases in `PIN-R4-net-node`, `src/test/data/shrincs_vectors.json`, blob `29175c1f53f024838b0aced093c51f31e63813f2`. For each zero-based index i I matched the case to TVS 25 line i + 2. All four byte lengths and SHA-256 values match, as do the three inline fields and the expected Boolean. Each report entry points at the corresponding `valid` line. The published decisions are true for 22 of 30 stateful cases and seven of 11 stateless cases.

| Checker lines | What the step checks |
| --- | --- |
| 718–736 | Read the node cases, identify each decision line and supply message, signature, context and public key in B3277–3279 order. Compare with the Boolean at that index. |
| 669–686 | B3277–3338 governs both paths. The direct cases call the same function as the TVS rows. The direct path compares only the final decision. |
| 793–802, 811–826 | TVS 25 first resolves the fixture and checks lengths, hashes, inline bytes and decision. The independent computation then compares its Boolean with the row’s expectation. |
| 1276–1337 | Row selection and hashing are reporting steps. The receipt includes the node fixture when TVS 25 supplies the ID. A comparison can pass when the decision is false. |

Outer verification now has 962 checks, comprising 839 expectations, 49 observations and 74 without a comparison. The 888 comparable checks still represent **847 distinct complete inputs**. The report adds 41 passes to the earlier 3,468. The 313 unchecked entries remain outside the pass count.
