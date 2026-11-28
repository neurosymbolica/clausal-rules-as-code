# Data Protection (Jersey) Law 2018, official consolidated version showing the law from 2 October 2026 to Current: Art 20 (notification of a personal data breach to the ...

`je/je_data_protection_law_2018_art_20_breach_notification`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 222/222 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Data Protection (Jersey) Law 2018, official consolidated version showing the law from 2 October 2026 to Current: Art 20 (notification of a personal data breach to the Authority and its communication to the data subject) with Art 22(1)(g) (the processor's duty to notify the controller) and the Art 1(1) definitions of 'Authority' and 'Authority Law'. Four questions are answered: whether the controller's notification to the Authority was in time and in order (breach_notification_verdict/4: the risk exception and the written form of Art 20(1), the 72 hours of Art 20(1) on a caller-measured HOURS_ELAPSED with a partial hour rounded up, undue delay inside them, and the reasons for the delay of Art 20(2) after them; a late notification is never ineligible on lateness alone); which duties the controller or the processor has (notification_obligation/2: Art 20(1), the documentation of every breach under Art 20(5), the communication of Art 20(6) with the conditions of Art 20(7) and the decisions of the Authority under Art 20(8), and Art 22(1)(g)); whether a notification holds what Art 20(3) and (4) ask (authority_notification_content_check/2); and whether a communication to the data subjects ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| jersey-dpl-2018-art1 | as pinned | 2026-11-27 | `f4f92ddb45c8e280...` |
| jersey-dpl-2018-art20 | as pinned | 2026-11-27 | `fbbb0aa8241b2cc4...` |
| jersey-dpl-2018-art22 | as pinned | 2026-11-27 | `62f0c0f7808790c9...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/je/je_data_protection_law_2018_art_20_breach_notification){ .md-button }

## Provisions deferred, and what follows

??? info "definitions_of_breach_controller_and_processor"

    **Why:** Art 1(1) defines 'personal data breach', 'controller' and 'processor' (quoted above with the deferral marker). No query asks whether an incident is a personal data breach or whether a person is a controller or a processor: every query takes the breach as given and the caller states party_role (reading (16)).

    **Consequence for a user:** A caller first checks that the incident meets the definition of a personal data breach and that party_role is right; no answer says so.

