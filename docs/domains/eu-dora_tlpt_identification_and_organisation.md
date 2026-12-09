# For ONE financial entity within the scope of Regulation (EU) 2022/2554 and ONE TLPT of that entity, six questions under Articles 1 to 8 of Commission Delegated ...

`eu/dora_tlpt_identification_and_organisation`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 235/235 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE financial entity within the scope of Regulation (EU) 2022/2554 and ONE TLPT of that entity, six questions under Articles 1 to 8 of Commission Delegated Regulation (EU) 2025/1190 (the RTS on threat-led penetration testing): how Art 2(2) and 2(3) place the entity among those the TLPT authorities shall require to perform TLPT (tlpt_identification_status, with the list of Art 2(2), its thresholds, the outcome of the authority's assessment named by its 'unless' words, and the group rule of Art 2(3)); which of the twenty-five organisational and risk-management duties of Articles 4, 5, 6, 7 and 8(1) apply, whether they are all performed, and which are outstanding; whether the threat intelligence provider and external testers meet the sixteen selection requirements of Art 7(1)(a) to (f) or may be contracted under the exception of Art 7(2); and which authority 'TLPT authority' in Articles 9 to 15 refers to under Art 8(2). Out of scope, handed to the TLPT authority or a sibling order: whether the entity must carry out TLPT at all and how often (Regulation (EU) 2022/2554 Art 26, order dora-tlpt), the carve-outs of Art 26(1), the factors of the authority's assessment under Art 2(1), ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32025R1190 | as pinned | 2026-11-20 | `b2241f7e6c4bd94b...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `343a5ca69430aed9...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `c1ac8b462e5c21ee...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `248f2dfd1b38d1e3...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `29f9745d9c612592...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `fcb169e79c0ca974...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `a22ecab349adf1ab...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `b0bfe6cb4210d517...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_tlpt_identification_and_organisation){ .md-button }

## Provisions deferred, and what follows

??? info "article_2_1_assessment_factors"

    **Why:** Authority discretion: the factors of Art 2(1), points (a) and (b), and the two lists the TLPT authority shall consider where possible are weighed by the TLPT authority in its assessment; they give no decidable test (reading (14)). The lead words of Art 2(1) are quoted and cited.

    **Consequence for a user:** left_to_assessment_under_article_2_1 never means that the entity is not required to perform TLPT; the outcome of the assessment reaches the order only through the caller's fact tlpt_authority_assessment_indicates_tlpt_not_justified (Q1).

??? info "definitions_read_through_the_caller"

    **Why:** Article 1, points (1) to (5), (7) with (a) to (c), (9) to (11), (15), (16) and (18), are quoted for reading (3). Whether a person, team, authority, piece of information or test meets a definition is the caller's statement in the keys that use the defined words; no step tests a definition.

    **Consequence for a user:** The answers take the caller's use of the defined words as given.

