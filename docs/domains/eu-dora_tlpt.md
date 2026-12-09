# Who must carry out advanced testing by means of threat-led penetration testing (TLPT) under Regulation (EU) 2022/2554 (DORA), and how often, from Article 26(1) and ...

`eu/dora_tlpt`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 239/239 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Who must carry out advanced testing by means of threat-led penetration testing (TLPT) under Regulation (EU) 2022/2554 (DORA), and how often, from Article 26(1) and Article 26(8), third subparagraph, points (a) to (c), and from Article 2(1) and (2) of Commission Delegated Regulation (EU) 2025/1190 (the TLPT RTS); and, since the amendment of 2026-12-08, the requirements of Article 27 DORA for the testers of one kind (external or internal) that a financial entity uses for one TLPT. Five questions about one financial entity: tlpt_identification_basis (the carve-outs of Art 26(1), then the point of Art 2(2) of the TLPT RTS that lists the entity); tlpt_duty (whether the entity, once identified by the authority, must carry out TLPT and at what frequency); tlpt_tester_requirements_required, tlpt_tester_requirements_complete and tlpt_tester_requirements_outstanding (which requirements of Art 27 apply, whether all are met, which are not). The authority's assessment under Art 26(8)(a) to (c) and Art 2(1) of the TLPT RTS is cited, not formalised; open judgements on the testers (suitability, expertise, insurance cover, contract terms) are referred to a lawyer. Out of scope: the requirements ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-20 | `853da4994d0f0cee...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a61231aed964682d...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `b2241f7e6c4bd94b...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `343a5ca69430aed9...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `c1ac8b462e5c21ee...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `248f2dfd1b38d1e3...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `29f9745d9c612592...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `fcb169e79c0ca974...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `a22ecab349adf1ab...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `b0bfe6cb4210d517...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `3d86c7f5528f94c9...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `b425ac4e530ce5a0...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `41bd924df74d36ae...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `f4db9cdc2b66544c...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `9c416e7dcfd039bc...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `b52409d601addf66...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `e8c89595af773876...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `408fe51f04337bed...` |
| CELEX 32025R1190 | as pinned | 2026-11-20 | `1178012272aa0603...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_tlpt){ .md-button }

## Provisions deferred, and what follows

??? info "article_26_8_testers"

    **Why:** Art 26(8), third subparagraph (the competent authorities identify the financial entities required to perform TLPT), with its points (a) to (c), is formalised (readings (2), (11), (13)). Not formalised here: the first subparagraph (financial entities contract testers in accordance with Article 27, and contract external testers every three tests where they use internal testers) and the second subparagraph (significant credit institutions use only external testers). They are requirements for the testers that Article 27, formalised here since the amendment of 2026-12-08, does not state; the tester queries do not read them (reading (28)), and they remain for the order eu/dora-tlpt-testers-and-tests.

    **Consequence for a user:** tlpt_required does not check the testers. The tester queries answer tlpt_tester_kind internal_testers as given: they do not check that external testers are contracted every three tests, nor that a significant credit institution uses only external testers.

??? info "rts_article_2_3_groups"

    **Why:** Art 2(3) of the TLPT RTS: where several financial entities of a group sharing ICT systems, or using the same ICT intra-group service provider, meet the criteria of Art 2(2), the TLPT authorities decide whether TLPT on an individual basis is relevant, consulting the authority of the parent undertaking. A decision of the authorities (reading (12)).

    **Consequence for a user:** listed_for_tlpt is given for each entity of such a group that meets a point; the authorities' decision reaches tlpt_duty only through identified_by_tlpt_authority_as_required_to_perform_tlpt (open question (Q11)).

??? info "rts_entry_into_force"

    **Why:** Article 17 of the TLPT RTS: entry into force on the twentieth day following publication. The publication date is not in the pinned text; the order reads no date (reading (16)).

    **Consequence for a user:** The answers take the TLPT RTS as in force (open question (Q17)).

??? info "article_26_8_assessment_criteria"

    **Why:** Art 26(8), third subparagraph, points (a) to (c): the impact-related factors, the financial stability concerns and the ICT risk profile on which the competent authority identifies the entities required to perform TLPT. They are the authority's assessment, for which no key stands (reading (11), open question (Q12)); the identification itself is the caller's fact identified_by_tlpt_authority_as_required_to_perform_tlpt, and the points are cited through cite(eu_reg_2022_2554_art_26_8). No citation key of the order names the points separately.

    **Consequence for a user:** No answer weighs the factors of points (a) to (c): tlpt_duty takes the identification as given, and not_listed_for_tlpt leaves the authority free to identify the entity on its assessment.

??? info "rts_article_2_1_assessment_criteria"

    **Why:** Art 2(1) of the TLPT RTS, points (a) and (b) with their sub-points and the points for the purposes of points (a)(i) and (a)(v): the impact-related, systemic and ICT risk-related criteria of the TLPT authority's assessment. The assessment is the authority's and no key stands for it (reading (11), open questions (Q10), (Q12)); Art 2(1) is cited as checked through cite(eu_reg_2025_1190_art_2_1) whenever an entity is not listed. No citation key of the order names the sub-points.

    **Consequence for a user:** not_listed_for_tlpt does not mean the entity need not carry out TLPT: the authority may still identify it on these criteria, and that identification reaches tlpt_duty only through identified_by_tlpt_authority_as_required_to_perform_tlpt.

