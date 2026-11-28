# What a financial entity's report on the review of its ICT risk management framework must be and contain under Article 27(1) and (2) of Commission Delegated Regulation ...

`eu/dora_rts_review_report_format`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 198/198 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

What a financial entity's report on the review of its ICT risk management framework must be and contain under Article 27(1) and (2) of Commission Delegated Regulation (EU) 2024/1774 (the format: a searchable electronic format; the content: points (a) to (l) and the three sentences of the second subparagraph for points (c) and (f)), for ONE financial entity and its report. Three queries: which duties apply (ict_risk_framework_review_report_duties_required), whether the report meets all of them (ict_risk_framework_review_report_duties_complete) and which are outstanding (ict_risk_framework_review_report_duties_outstanding). Gated by Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists: simplified_framework_entity), read with the addressee words of RTS Article 28(1), and by the request of DORA Article 6(5), third sentence (no request: framework_review_report_not_requested). Every item of the report is a caller judgement (true, false or unsure); an unsure judgement that decides goes to a lawyer. Out of scope: whether the entity is a financial entity within DORA (presupposed), the review itself, the request and the ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-23 | `b92e332ba25e5ead...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `0c7b02812c8b28e7...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `8481b2d953c04926...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_review_report_format){ .md-button }

## Provisions deferred, and what follows

??? info "report_on_review_upon_request"

    **Why:** DORA Art 6(5), third sentence (a report on the review of the ICT risk management framework is submitted to the competent authority upon its request), is the ground of the request key and of step (G4) of every query (reading (3)); the key is this order's own caller key, its meaning stated in reading (3). Not formalised here: the first two sentences, the documentation and review of the framework and its occasions, and its continuous improvement.

    **Consequence for a user:** The answers do not say whether or when the framework was reviewed, or whether the report was submitted; they say what Article 27 requires of the report the authority requested.

??? info "ict_risk_management_framework"

    **Why:** DORA Art 6(1) to (4) and (6) to (10), with the points of paragraph 8, set the ICT risk management framework itself: its content, the management of ICT risk, the control function, internal audit, the digital operational resilience strategy and the options of paragraphs 9 and 10. No limb of this order reads them.

    **Consequence for a user:** complete and none_outstanding say nothing about the framework itself (open question (Q17)).

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework, which are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that Article 27 does not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_addressees"

    **Why:** RTS Art 28(1) is quoted for its words 'The financial entities referred to in Article 16(1) of Regulation (EU) 2022/2554', which reading (2) reads beside DORA Art 16(1) and RTS Art 27(1); no limb reads it and no answer turns on it. Not formalised: the internal governance and control framework it requires of those entities.

    **Consequence for a user:** simplified_framework_entity says only that Article 27 does not apply; it does not check the framework of Art 28(1).

??? info "simplified_framework_governance"

    **Why:** RTS Art 28(2) to (6), with the points of paragraph 2, set duties of the financial entities referred to in Art 28(1) within their simplified ICT risk management framework: the management body, the outsourcing of compliance verification, the segregation of control functions and the internal audit. They bind only those entities, for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check them.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

