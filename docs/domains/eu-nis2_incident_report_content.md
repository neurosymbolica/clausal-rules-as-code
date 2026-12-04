# What each reporting step of Article 23(4) of Directive (EU) 2022/2555 (NIS 2) must contain and to whom the steps go, read from the pinned text of Article 23 (32022L2555, ...

`eu/nis2_incident_report_content`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 195/195 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

What each reporting step of Article 23(4) of Directive (EU) 2022/2555 (NIS 2) must contain and to whom the steps go, read from the pinned text of Article 23 (32022L2555, original OJ text). Four questions are answered for one significant incident of one essential or important entity: report_content_requirement (whether and how Art 23 names a content item for a step: required, required where applicable, required where available, or not named), report_content_items (every item named for a step, in a fixed order), report_recipient (the CSIRT or, where the Member State so provides, the competent authority, as a role only) and onward_transmission_duties (the duties the Member State ensures under the fifth and sixth sentences of Art 23(1); an unsure cross-border or cross-sectoral judgement is referred to a lawyer). Out of scope and handed to the caller or a sibling domain: any clock or time limit of a step, whether the incident is significant (Art 23(3)), whether the entity is essential or important, which Member State or body is meant, whether a report as written gives the information right, Art 23(2), Art 23(5) to (10), implementing acts under Art 23(11) and national transposing law.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022L2555 | as pinned | 2026-11-11 | `a43c2a5e54b91f73...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/nis2_incident_report_content){ .md-button }

## Provisions deferred, and what follows

??? info "duty_to_notify_recipients_of_services_and_liability"

    **Why:** Art 23(1) is cited for its first, third, fifth and sixth sentences (readings (10), (14) and (15)). Its second sentence (where appropriate, entities notify the recipients of their services of significant incidents likely to adversely affect the provision of those services) is not formalised, and its fourth sentence (the mere act of notification does not subject the notifying entity to increased liability) is read by no limb (reading (12)). The duty of the first sentence to notify at all is presupposed (reading (1)).

    **Consequence for a user:** The answers do not say whether the entity must inform the recipients of its services, nor anything about liability.

??? info "recipient_and_threat_communication"

    **Why:** Art 23(2) (communicate to the recipients of services potentially affected by a significant cyber threat the measures or remedies they can take, and where appropriate the threat itself) concerns a significant cyber threat and the recipients of services, not a step of Art 23(4); no limb of this order reads it.

    **Consequence for a user:** The answers do not say what the entity must communicate to the recipients of its services; the caller checks Art 23(2) itself.

??? info "significance_of_the_incident"

    **Why:** Art 23(3) with points (a) and (b) says when an incident is significant. This order presupposes a significant incident (reading (1)); the significance test is not formalised in this order and is not read here.

    **Consequence for a user:** The answers presuppose a significant incident; the caller establishes significance first.

??? info "time_limits_of_the_steps"

    **Why:** These units are cited for the content of the steps and the recipient. Their time words (24 hours, 72 hours, upon request, one month after the incident notification, at that time, one month after the handling, and the trust service provider's 24 hours in the second subparagraph of Art 23(4)) are quoted and not formalised in this order (reading (12)): no time is computed or checked here.

    **Consequence for a user:** No answer says whether or when a step is due or whether it was made in time.

??? info "implementing_acts"

    **Why:** Art 23(11) empowers the Commission to adopt implementing acts further specifying the type of information, the format and the procedure of a notification, and implementing acts on the cases in which an incident is significant. No implementing act is pinned in this domain and none is read; Implementing Regulation (EU) 2024/2690 is not pinned here and is not read (reading (13), open question (Q12)).

    **Consequence for a user:** The answers give the content named by Art 23 alone; an entity to which an implementing act applies checks that act itself.

