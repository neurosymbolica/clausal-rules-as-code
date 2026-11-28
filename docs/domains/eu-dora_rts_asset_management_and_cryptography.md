# For ONE financial entity, presupposed to be a financial entity within the scope of DORA: which of the duties of Commission Delegated Regulation (EU) 2024/1774 (RTS) ...

`eu/dora_rts_asset_management_and_cryptography`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 160/160 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE financial entity, presupposed to be a financial entity within the scope of DORA: which of the duties of Commission Delegated Regulation (EU) 2024/1774 (RTS) Articles 4 and 5 (ICT asset management policy and procedure) and Articles 6 and 7 (encryption and cryptographic controls, cryptographic key management) apply to it (rts_asset_management_and_cryptography_duties_required/3), whether it has performed all of them as the caller judges each duty (rts_asset_management_and_cryptography_duties_complete/3), and which are outstanding (rts_asset_management_and_cryptography_duties_outstanding/3). The rule of DORA Article 16(1), first subparagraph, is the gate of every query: an entity listed there is answered simplified_framework_entity. The only other relief is Art 4(2)(c), which does not apply to microenterprises. Each duty is a caller judgement (true, false or unsure); an unsure duty that decides is handed to a lawyer as needs_legal_review. Out of scope: the simplified ICT risk management framework (DORA Art 16(1) second subparagraph to 16(3), RTS Articles 28 to 41), the other RTS articles, DORA Articles 4, 8 to 10 and 15, entity scope and type, proportionality as a condition, ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-25 | `e1eb7a10edd8922f...` |
| CELEX 32022R2554 | as pinned | 2026-11-25 | `fb9145764e12f88f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `aaf71c76c6da750e...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `36903f6fc23bec55...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `06f67e0c767653c9...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `23d5f0f519178c75...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `d9b118e11e75d227...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_asset_management_and_cryptography){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 of DORA do not apply to the entities it lists), is formalised as the gate of every query (reading (2)): on the quoted words of DORA Articles 15 and 16(1) and RTS Articles 1, 4(1), 6(1) and 28(1), RTS Articles 4 to 7 are read as not binding those entities. Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework.

    **Consequence for a user:** simplified_framework_entity says only that RTS Articles 4 to 7 do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "simplified_framework_governance"

    **Why:** RTS Article 28 sets the governance and organisation of the simplified ICT risk management framework of the entities of DORA Article 16(1); it sits in Title III of the RTS (placement only, read under the interim line). Its quoted paragraph 1 names the financial entities referred to in Article 16(1) of DORA, for which every query answers simplified_framework_entity; it is quoted for the reading of the gate (reading (2)).

    **Consequence for a user:** The order does not check the simplified framework; the gate's reading rests in part on the quoted words of Art 28(1).

??? info "proportionality_principle"

    **Why:** DORA Article 4(1) and (2) and RTS Article 1 say how the rules are implemented and what is taken into account when the policies and the framework are developed and implemented. The order reads them as part of the caller's judgement of how each duty of Articles 4 to 7 is performed, not as a condition of any duty (reading (20)); Art 4(2) concerns Chapters III, IV and V, Section I, of DORA and no duty of this order.

    **Consequence for a user:** No duty is removed for size beyond the text's own exception (open question (Q18)).

