# For ONE financial entity presupposed to be within the scope of DORA: which of the duties on logging (Article 12), network security management (Article 13) and protecting ...

`eu/dora_rts_logging_and_network_security`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 140/140 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE financial entity presupposed to be within the scope of DORA: which of the duties on logging (Article 12), network security management (Article 13) and protecting information in transit (Article 14) of Commission Delegated Regulation (EU) 2024/1774 apply to it (rts_logging_and_network_security_duties_required), whether it has performed all of them as the caller judges each one (rts_logging_and_network_security_duties_complete), and which are outstanding (rts_logging_and_network_security_duties_outstanding); with the gate of DORA Article 16(1), first subparagraph, under which every query answers simplified_framework_entity. Each duty is a caller judgement (true, false or unsure); an unsure judgement that decides goes to a lawyer as needs_legal_review. Out of scope: the simplified ICT risk management framework of DORA Article 16(1), second subparagraph, (2) and (3) and RTS Article 28 (deferred); the other articles of the RTS and DORA Articles 4 to 15; whether the entity is a financial entity in scope of DORA; dates of application. Every reading is the drafter's reading, not a lawyer's.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-25 | `e1eb7a10edd8922f...` |
| CELEX 32022R2554 | as pinned | 2026-11-25 | `fb9145764e12f88f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `aaf71c76c6da750e...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `d51d1b4aff2a6604...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `83d411373ee78fe4...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `53c194d290cd2a85...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_logging_and_network_security){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; those are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that Articles 12 to 14 of the technical standards do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "technical_standards_mandate_of_dora_article_15"

    **Why:** DORA Art 15, lead words, closing subparagraphs and point (a), gives the European Supervisory Authorities the mandate for the technical standards that specify the ICT security policies of DORA Article 9(2). It is quoted and read for the gate (reading (2)); it gives no duty to a financial entity, and nothing of it is formalised as a step.

    **Consequence for a user:** None for these answers beyond the reading of the gate.

??? info "overall_risk_profile_and_complexity"

    **Why:** Article 1 of the technical standards, heading and lead words, is quoted and read for the gate (it names Title II and Title III) and for proportionality (what is taken into account when the policies are developed and implemented), readings (2) and (14). Not formalised as a step: what is taken into account is part of the caller's judgement of each duty.

    **Consequence for a user:** None for a caller beyond those readings.

??? info "overall_risk_profile_and_complexity_elements"

    **Why:** Article 1, points (a) to (e), of the technical standards list elements to be taken into account; they are part of the caller's judgement of each duty and are not read (reading (14)).

    **Consequence for a user:** The order does not check how the entity took them into account.

??? info "simplified_framework_governance"

    **Why:** Article 28(1) and Article 28(2), lead words, of the technical standards are quoted and read for the gate: they give the entities of DORA Article 16(1) their simplified ICT risk management framework (reading (2)). The duties they set for those entities are not formalised.

    **Consequence for a user:** simplified_framework_entity gives none of those duties.

??? info "simplified_framework_governance_rest"

    **Why:** Article 28(2), points (a) to (i), and Article 28(3) to (6) of the technical standards set duties of the simplified ICT risk management framework of the entities of DORA Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "proportionality_principle_of_dora"

    **Why:** DORA Article 4(1) and (2) are pinned and not read: the proportionality reading rests on Article 1 of the technical standards (reading (14)), and no step rests on DORA Article 4.

    **Consequence for a user:** None for these answers.

