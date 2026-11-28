# The duties of the simplified ICT risk management framework in Commission Delegated Regulation (EU) 2024/1774 (the RTS), Title III, Articles 28 to 35 (governance and ...

`eu/dora_rts_simplified_policies_and_controls`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 180/180 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The duties of the simplified ICT risk management framework in Commission Delegated Regulation (EU) 2024/1774 (the RTS), Title III, Articles 28 to 35 (governance and organisation, the information security policy and measures, classification of functions and assets, ICT risk management, physical and environmental security, access control, ICT operations security, and data, system and network security), gated by Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph. For ONE financial entity it decides which duties apply (simplified_policies_and_controls_duties_required), whether the entity has performed all of them as the caller judges (simplified_policies_and_controls_duties_complete) and which are outstanding (simplified_policies_and_controls_duties_outstanding). Out of scope: whether the entity is a financial entity within the scope of DORA and whether it is one of the entities of Article 16(1) (the caller states the gate); Articles 1 to 27 and 36 to 42 of the RTS; DORA Article 16(1), second subparagraph, points (a) to (h), Article 16(2) and (3). Whether a duty is performed is an open-textured judgement handed to the caller; an unsure judgement is referred to a lawyer.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `fa02972d7e2dc22d...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `b9bce7e7f89c9faf...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `87821d89bbd6bad2...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `ee0fa8eba2d6b743...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `9e9d47ff1e5c3524...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `3fe0c4dce8678b37...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `5cd4212c4074d2bb...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `effeda4592ea0c2d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_simplified_policies_and_controls){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_entities"

    **Why:** Art 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists), is formalised as the gate of every query (reading (1)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework of DORA itself; those are not formalised in this order.

    **Consequence for a user:** not_article_16_1_entity says only that the entity is not one of the entities of Article 16(1) to which the quoted words of RTS Articles 28 to 35 address their duties, so none of the duties of this order is its duty; it says nothing about any other provision. PARTLY FORMALISED: the first subparagraph as the gate only.

??? info "simplified_framework_duty_list"

    **Why:** Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework in DORA, and Art 16(2) requires that framework to be documented and reviewed (reading (11)).

    **Consequence for a user:** complete and none_outstanding say nothing about these duties (open question (Q11)).

??? info "outsourced_verification_of_compliance"

    **Why:** Art 28(3) permits the outsourcing of the tasks of verifying compliance with ICT risk management requirements and keeps the entity fully responsible for that verification. It sets no duty with an output of its own (reading (10)).

    **Consequence for a user:** No answer turns on it; a verification done by a provider is judged under Art 28(5) and (6) as done by the entity (open question (Q10)).

