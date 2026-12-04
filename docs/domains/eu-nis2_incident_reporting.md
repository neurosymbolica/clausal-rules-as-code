# For an essential or important entity (taken as given) and an incident (taken as given) under Directive (EU) 2022/2555 (NIS 2) Article 23: whether the incident is ...

`eu/nis2_incident_reporting`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 228/228 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For an essential or important entity (taken as given) and an incident (taken as given) under Directive (EU) 2022/2555 (NIS 2) Article 23: whether the incident is significant under Art 23(3) (two alternative judgement limbs, or the entity's own recorded classification as significant); which reporting steps of Art 23(4) points (a) to (e) and its last sentence are due and with which limit (24 or 72 hours from becoming aware, on request, one month after the notification, at the final report, one month after handling); which of those steps hold whichever way an unanswered trust-service or ongoing-incident fact is answered; and whether a submitted early warning or incident notification met its hour limit and was made without undue delay. Out of scope: the entity class (Arts 2, 3), the definition of incident (Art 6), the recipient authority (Arts 8, 10), sector-specific acts (Art 4), the content of each report, Art 23(2) and the recipient notice of Art 23(1), the authority-side duties of Art 23(5) to (10), the implementing acts of Art 23(11) (Implementing Regulation (EU) 2024/2690), and computing calendar-month periods (Regulation 1182/71). Open-textured judgements (severe, considerable, ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022L2555 | as pinned | 2026-11-11 | `a43c2a5e54b91f73...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/nis2_incident_reporting){ .md-button }

## Provisions deferred, and what follows

??? info "recipient_and_threat_communication"

    **Why:** Art 23(2) (communicate to the recipients of services potentially affected by a significant cyber threat the measures they can take, and where appropriate the threat itself) turns on "where applicable" and "where appropriate" and on a significant cyber threat, not an incident; no limb of this order reads it. The same is true of the second sentence of Art 23(1) (notify recipients of services of significant incidents likely to adversely affect them, where appropriate).

    **Consequence for a user:** The answers do not say whether the entity must inform the recipients of its services; the caller must check Art 23(1) second sentence and Art 23(2) itself.

??? info "content_of_the_steps"

    **Why:** The content of the final report (points (d)(i) to (iv)), and of the early warning and incident notification (suspected unlawful or malicious acts, cross-border impact, initial assessment, indicators of compromise, in points (a) and (b)), is not checked: this order lists the steps and their hour limits and judges timeliness only. A content check would have the shape of the content check of the GDPR breach notification order.

    **Consequence for a user:** The answers do not say whether a report contains what Art 23(4) requires; the caller must check the content itself.

??? info "implementing_acts_on_significance"

    **Why:** Art 23(11) empowers the Commission to adopt implementing acts specifying the cases in which an incident is significant, and required it to do so by 17 October 2024 for DNS service providers, TLD name registries, cloud computing, data centre, content delivery network, managed service and managed security service providers, and for online marketplaces, online search engines and social networking services platforms. Implementing Regulation (EU) 2024/2690 is such an act; it is pinned by the external pin but is NOT part of this order's extract, so its thresholds are not applied.

    **Consequence for a user:** For those entity types the significance answer is the Directive's general test only; the caller must apply Implementing Regulation (EU) 2024/2690 itself.

