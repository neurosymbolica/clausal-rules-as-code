# For ONE financial entity presupposed to be within the scope of DORA: which of the components of the ICT business continuity policy under Article 24(1) to (4) of ...

`eu/dora_rts_continuity_policy_components`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 172/172 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE financial entity presupposed to be within the scope of DORA: which of the components of the ICT business continuity policy under Article 24(1) to (4) of Commission Delegated Regulation (EU) 2024/1774 (with the extra components of central counterparties, central securities depositories and trading venues) and which of the communication duties of Article 14(1) to (3) of Regulation (EU) 2022/2554 (DORA) apply to it (rts_continuity_policy_components_duties_required), whether it has performed all of them as the caller judges each (rts_continuity_policy_components_duties_complete) and which are outstanding (rts_continuity_policy_components_duties_outstanding); an entity listed in DORA Article 16(1), first subparagraph, is answered simplified_framework_entity. Each duty is a caller judgement (true, false or unsure); unsure is referred to a lawyer as needs_legal_review. Out of scope: whether the entity is a financial entity within scope (DORA Articles 2 and 3), the simplified ICT risk management framework (DORA Article 16(1), second subparagraph, (2) and (3); RTS Article 28), proportionality (DORA Article 4; RTS Article 1), DORA Articles 5 to 13, 15 and 17 to 20, and the other ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-25 | `e1eb7a10edd8922f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `9d8417590d37be81...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `fb9145764e12f88f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `aaf71c76c6da750e...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `54b7c0e78680b936...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_continuity_policy_components){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; those are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that the duties of this order do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, among them business continuity plans with response and recovery measures (point (f)) and their testing (point (g)), and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "rts_simplified_framework_governance"

    **Why:** RTS Article 28 sets the governance and organisation duties of the financial entities referred to in DORA Article 16(1), as part of their simplified ICT risk management framework; Art 28(1) and the lead words of Art 28(2) are quoted for reading (2). They bind only those entities, for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check them.

