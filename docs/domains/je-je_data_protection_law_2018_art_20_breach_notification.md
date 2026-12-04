# Data Protection (Jersey) Law 2018, Art 20 (notification of a personal data breach to the Data Protection Authority and its communication to the data subject) with Art ...

`je/je_data_protection_law_2018_art_20_breach_notification`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 216/216 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Data Protection (Jersey) Law 2018, Art 20 (notification of a personal data breach to the Data Protection Authority and its communication to the data subject) with Art 22(1)(g) (the processor's duty to notify the controller), in the official consolidated text showing the law from 2 October 2026; Art 1(1) definition of 'personal data breach' read as the caller's optional judgement personal_data_breach_occurred. Answered here: whether the controller's notification to the Authority was in time and in order (breach_notification_verdict/4); which duties the controller or the processor has (notification_obligation/2); whether a notification holds what Art 20(3) and (4) ask (authority_notification_content_check/2); whether a communication to the data subjects meets Art 20(6) (data_subject_communication_check/2); when the 72 hours end, by this order's own legal end (authority_notification_period_end/3, Regulation 1182/71 Art 3 as a counting reading) and by the drafter's start-of-hour reading (notification_period_end_other_reading/4). Open-textured assessments (risk, high risk, undue delay, proportionate, appropriate, possible, disproportionate, clear and plain) are the caller's judgements ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 31971R1182 | as pinned | 2026-11-05 | `cf9451469dd7aa34...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `c7d819a8ee942b7c...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `55a56126f24456ad...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `27a4c5d981f76151...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `359886d5081f218d...` |
| jersey-dpl-2018-art1 | as pinned | 2026-11-27 | `f4f92ddb45c8e280...` |
| jersey-dpl-2018-art20 | as pinned | 2026-11-27 | `fbbb0aa8241b2cc4...` |
| jersey-dpl-2018-art22 | as pinned | 2026-11-27 | `62f0c0f7808790c9...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/je/je_data_protection_law_2018_art_20_breach_notification){ .md-button }

## Provisions deferred, and what follows

??? info "definitions_of_controller_and_processor"

    **Why:** Art 1(1) defines 'controller' and 'processor' (quoted above with the deferral marker). No query asks whether a person is a controller or a processor: the caller states party_role (reading (16)). The definition of 'personal data breach' left this row on 2026-12-01: it is read by reading (18) as the judgement personal_data_breach_occurred.

    **Consequence for a user:** A caller first checks that party_role is right; no answer says so.

??? info "regulation_1182_71_article_1_scope"

    **Why:** Article 1 (with its title) limits Regulation (EEC, Euratom) No 1182/71 to acts of the Council or Commission; the Data Protection (Jersey) Law 2018 is not such an act. This order uses Article 3 only as the counting reading of the end of the 72 hours (reading (17), open question (r)), so no rule reads Article 1 (amendment 2026-12-01).

    **Consequence for a user:** The end that authority_notification_period_end/3 gives is the same as before the amendment and agrees with Article 3 read as a counting reading; a caller for whom that reading does not hold in Jersey law asks a lawyer (open question (r)). breach_notification_verdict/4 reads the hours the caller measures and applies no counting rule (reading (11)).

