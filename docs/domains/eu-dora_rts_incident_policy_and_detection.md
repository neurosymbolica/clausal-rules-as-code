# For ONE financial entity presupposed to be within the scope of DORA: which of the seventeen duties of Commission Delegated Regulation (EU) 2024/1774 Article 22 (the ...

`eu/dora_rts_incident_policy_and_detection`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 149/149 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE financial entity presupposed to be within the scope of DORA: which of the seventeen duties of Commission Delegated Regulation (EU) 2024/1774 Article 22 (the ICT-related incident policy, its points (a) to (e) and its second subparagraph) and Article 23(1) to (6) (detection of anomalous activities and the criteria for ICT-related incident detection and response) apply to it, whether it has performed all of them, and which are outstanding, each duty judged by the caller (true, false or unsure; unsure is referred to a lawyer). The one relief formalised is Regulation (EU) 2022/2554 Article 16(1), first subparagraph: an entity listed there is answered simplified_framework_entity. Out of scope: whether the entity is a financial entity within DORA, the simplified ICT risk management framework (DORA Art 16(1) second subparagraph, (2), (3); RTS Art 28), proportionality (DORA Art 4, RTS Art 1, quoted only), DORA Articles 10, 15 and 17, RTS Article 12, Delegated Regulation (EU) 2024/1772, the other RTS articles and any date of application.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-25 | `e1eb7a10edd8922f...` |
| CELEX 32022R2554 | as pinned | 2026-11-25 | `fb9145764e12f88f...` |
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `aaf71c76c6da750e...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `862793b8afaf60ac...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `27f51bcf46a0a224...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_incident_policy_and_detection){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** DORA Art 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists), is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; those are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that RTS Articles 22 and 23 do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** DORA Art 16(1), second subparagraph, points (a) to (h), list the duties of the simplified ICT risk management framework, among them that sources of ICT risk and anomalies are allowed to be promptly identified and detected and ICT-related incidents promptly handled (point (d)), and DORA Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of DORA Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "proportionality_principle"

    **Why:** DORA Art 4(1) and RTS Article 1 are quoted and not formalised: they are read as governing how a duty is performed, which the caller judges, and as removing no duty (reading (14)); RTS Article 1 is also quoted for its words on Titles II and III (reading (3)).

    **Consequence for a user:** No duty is removed for size (open question (Q14)).

??? info "proportionality_in_other_chapters"

    **Why:** DORA Art 4(2) is not quoted and no limb or reading rests on it (reading (14)).

    **Consequence for a user:** None for these answers.

??? info "simplified_framework_governance"

    **Why:** RTS Article 28 sets rules of the simplified ICT risk management framework of the entities of DORA Article 16(1), for which every query answers simplified_framework_entity. Art 28(1) and the lead words of Art 28(2) are quoted for the words that address that framework to those entities (reading (3)); the rest is not quoted.

    **Consequence for a user:** The order does not check the simplified framework.

