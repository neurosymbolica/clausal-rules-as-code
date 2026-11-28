# The duties of ONE financial entity on ICT operations (Article 8) and on capacity and performance management (Article 9) of Commission Delegated Regulation (EU) 2024/1774 ...

`eu/dora_rts_ict_operations_and_capacity`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 174/174 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The duties of ONE financial entity on ICT operations (Article 8) and on capacity and performance management (Article 9) of Commission Delegated Regulation (EU) 2024/1774 (the RTS on the ICT risk management framework), read with Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph, as the gate of every query: Articles 8 and 9 do not bind the entities it lists (answer simplified_framework_entity). Three questions are answered: which of the twenty-five duties apply (rts_ict_operations_and_capacity_duties_required), whether all of them are performed as the caller judges it (rts_ict_operations_and_capacity_duties_complete), and which are outstanding (rts_ict_operations_and_capacity_duties_outstanding). Each duty is a caller judgement (true, false or unsure; unsure is handed to a lawyer as needs_legal_review). One duty, Art 8(2), second subparagraph, third sentence, applies only when the entity develops or tests in the production environment. Out of scope: whether the entity is a financial entity within the scope of DORA, the simplified ICT risk management framework (DORA Art 16(1), second subparagraph, (2), (3); RTS Article 28), the other articles of the RTS and Articles ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `238da4d7a84d92fd...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `d5b71474f08776a2...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_ict_operations_and_capacity){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 of DORA do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; Articles not formalised here are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that Articles 8 and 9 of the RTS do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "rts_article_28_1_governance_framework"

    **Why:** RTS Art 28(1) is quoted only for its opening words, which name 'The financial entities referred to in Article 16(1) of Regulation (EU) 2022/2554'; the effect of the gate rests on them (reading (2)). Not formalised: the internal governance and control framework the paragraph requires of those entities.

    **Consequence for a user:** simplified_framework_entity gives none of the duties of RTS Article 28.

??? info "rts_article_28_further_rules"

    **Why:** RTS Art 28(2) to (6), with the points of paragraph 2, set further rules (duties and, in paragraph 3, a permission to outsource) for the financial entities referred to in its paragraph 1, for which every query answers simplified_framework_entity. They are pinned and not quoted, because no limb reads them.

    **Consequence for a user:** The order does not check them.

