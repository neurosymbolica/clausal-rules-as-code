# Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management supplementing Regulation (EU) 2022/2554, DORA), Articles 18 (physical and environmental ...

`eu/dora_rts_physical_hr_identity_and_access`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 190/190 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management supplementing Regulation (EU) 2022/2554, DORA), Articles 18 (physical and environmental security policy), 19 (ICT security elements of the human resource policy), 20 (identity management) and 21 (access control), with DORA Article 16(1), first subparagraph, as the gate of every query. For ONE financial entity, presupposed to be a financial entity within the scope of DORA, it answers which of the thirty-six duties apply (physical_hr_identity_and_access_duties_required/3), whether all of them are performed (physical_hr_identity_and_access_duties_complete/3) and which are outstanding (physical_hr_identity_and_access_duties_outstanding/3). Each duty is a caller judgement (true, false or unsure); an unsure duty that decides is handed to a lawyer as needs_legal_review(open_textured(Key, cite(Key)), ...). An entity listed in DORA Art 16(1), first subparagraph, is answered simplified_framework_entity. Out of scope: whether the entity is a financial entity within the scope of DORA (open question Q1); the simplified ICT risk management framework (DORA Art 16(1) second subparagraph, 16(2) and 16(3); RTS Articles ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-25 | `e1eb7a10edd8922f...` |
| CELEX 32022R2554 | as pinned | 2026-11-25 | `fb9145764e12f88f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `aaf71c76c6da750e...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `46572456a74d842c...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `01388035eac9cfd9...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `3eb150fab43f8d49...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `818bd8b9a90f9f66...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_physical_hr_identity_and_access){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 of DORA do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; those are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that RTS Articles 18 to 21 do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, among them the protection of relevant physical components and infrastructures (point (a)), and DORA Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "rts_article_1_lead"

    **Why:** RTS Art 1 is PARTLY FORMALISED: its lead words are read only for readings (2) and (16): that they set the policies of Title II beside the simplified framework of Title III, and that size, risk profile and complexity are taken into account when the policies are developed and implemented. No duty of its own is formalised.

    **Consequence for a user:** No answer turns on Art 1 beyond the gate's reading (open question (Q16)).

??? info "rts_article_1_elements"

    **Why:** RTS Art 1, points (a) to (e), list elements of complexity to be taken into account; this order reads no key on them (reading (16)).

    **Consequence for a user:** None for these answers: no answer turns on size or complexity.

??? info "rts_article_28_1_addressees"

    **Why:** RTS Art 28(1) is PARTLY FORMALISED: it is read only for whom it addresses, the financial entities referred to in DORA Article 16(1) (reading (2)). Its duty, the internal governance and control framework of those entities, is not formalised in this order.

    **Consequence for a user:** simplified_framework_entity gives none of the duties of RTS Art 28 (open question (Q2)).

??? info "rts_article_28_simplified_governance"

    **Why:** RTS Art 28(2) to (6) set the governance of the simplified ICT risk management framework of the financial entities referred to in DORA Article 16(1), for which every query answers simplified_framework_entity (reading (2)).

    **Consequence for a user:** The order does not check the simplified framework.

??? info "dora_article_4_1_proportionality"

    **Why:** DORA Art 4(1) is PARTLY FORMALISED: it is read only for reading (16), as bearing on how a duty is performed, which the caller judges. No key reads it.

    **Consequence for a user:** No answer turns on it (open question (Q16)).

??? info "dora_article_4_2"

    **Why:** DORA Art 4(2) concerns the application of Chapters III, IV and V, Section I, of DORA, which this order does not read.

    **Consequence for a user:** None for these answers.

??? info "dora_article_15_quoted"

    **Why:** DORA Art 15, lead words and point (b), is PARTLY FORMALISED: it is read only for reading (15), that the words of RTS Art 20(1) and Art 21 match the controls of access management rights of DORA Article 9(4)(c). Otherwise it is a mandate to the European Supervisory Authorities for technical standards; no key reads it.

    **Consequence for a user:** No answer turns on it (open question (Q15)).

