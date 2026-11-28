# Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management tools, methods, processes and policies), Articles 1 to 3 (Title II), read with Regulation ...

`eu/dora_rts_policies_and_risk_management`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 173/173 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management tools, methods, processes and policies), Articles 1 to 3 (Title II), read with Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph, as the gate of every query (its effect grounded on DORA Article 15 and RTS Article 28(1)). For ONE financial entity it decides which of the twenty-seven duties of Articles 1 to 3 apply (rts_policies_and_risk_management_duties_required/3), whether the entity has performed all of them as the caller judges (rts_policies_and_risk_management_duties_complete/3) and which are outstanding (rts_policies_and_risk_management_duties_outstanding/3). Each duty is an open-textured caller judgement (true, false or unsure); an unsure judgement that decides is referred to a lawyer as needs_legal_review. DORA Article 4(1) is read as governing how a duty is performed, never as removing one. Out of scope: whether the entity is a financial entity within DORA, who the entities of DORA Article 16(1) are and the simplified framework of Title III, the other chapters of Title II (Articles 4 to 27), DORA Articles 5 to 14, and any date of application.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-25 | `e1eb7a10edd8922f...` |
| CELEX 32022R2554 | as pinned | 2026-11-25 | `fb9145764e12f88f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `aaf71c76c6da750e...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `1a377bffce8fe460...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `a6fa5c12084b62ec...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_policies_and_risk_management){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 of DORA do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; those are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that Articles 1 to 3 of the RTS do not apply; it gives none of the duties the entity has instead.

??? info "article_1_title_iii_words"

    **Why:** Article 1 of the RTS is formalised as one duty for the ICT security policies, procedures, protocols and tools referred to in Title II (reading (4)); its words on the simplified ICT risk management framework referred to in Title III are not formalised in this order.

    **Consequence for a user:** No answer says how the size and risk profile are taken into account in the simplified framework.

??? info "proportionality_principle"

    **Why:** DORA Art 4(1) is read as governing how a duty is performed, not as removing a duty (reading (13)); Art 4(2), on Chapters III, IV and V, Section I, of DORA, is not formalised in this order.

    **Consequence for a user:** No duty is removed for size.

??? info "standards_mandate_and_title_iii_ground"

    **Why:** DORA Art 15, its lead words and point (a), and Art 28(1) of the RTS are read only as the ground of the gate's effect (reading (2)); the mandate itself and the governance duty of Art 28(1) are not formalised in this order.

    **Consequence for a user:** None for these answers; the gate key carries who is an entity of Article 16(1).

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

