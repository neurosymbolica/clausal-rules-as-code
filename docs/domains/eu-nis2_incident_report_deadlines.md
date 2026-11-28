# For a significant incident under Article 23 of Directive (EU) 2022/2555 (NIS 2), this order gives the date and hour at which the period for each reporting step ends, and ...

`eu/nis2_incident_report_deadlines`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 179/179 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For a significant incident under Article 23 of Directive (EU) 2022/2555 (NIS 2), this order gives the date and hour at which the period for each reporting step ends, and whether a report submitted at a given date and hour was within that end. The steps are the early warning (24 hours from becoming aware, Art 23(4)(a)), the incident notification (72 hours, or 24 hours for a trust service provider whose trust services are affected, Art 23(4)(b) and the last sentence of Art 23(4)), the final report (one month after the incident notification, Art 23(4)(d)), and, for an ongoing incident, the progress report and the final report one month after the handling of the incident (Art 23(4)(e)). The months are counted under Regulation (EEC, Euratom) No 1182/71 Arts 2 and 3, with a move off a Saturday, Sunday or public holiday listed by the caller, as the drafter's reading. Out of scope, for the lawyer or a sibling domain: whether the entity is essential or important, whether the incident is significant, whether a report was made without undue delay, what a report must contain, the intermediate report on request, time zones, and what national transposing law adds. This is not legal advice and ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 31971R1182 | as pinned | 2026-11-05 | `cf9451469dd7aa34...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `c7d819a8ee942b7c...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `55a56126f24456ad...` |
| CELEX 32022L2555 | as pinned | 2026-11-11 | `a43c2a5e54b91f73...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/nis2_incident_report_deadlines){ .md-button }

## Provisions deferred, and what follows

??? info "application_of_the_periods_regulation"

    **Why:** Art 1 of Regulation (EEC, Euratom) No 1182/71 says the Regulation applies, save as otherwise provided, to acts of the Council or Commission. No limb reads it: the order applies Arts 2 and 3 to every one-month limit it computes, as its own reading (reading (7)), and does not test whether Art 1 reaches the Directive or the national transposing law (Q1).

    **Consequence for a user:** The one-month ENDs are those of the Regulation; if the Regulation does not govern the limit, the caller must count the month under the rule that does.

??? info "hour_rules_of_the_periods_regulation"

    **Why:** Art 3(2)(a) (a period in hours starts at the beginning of the first hour and ends with the expiry of its last hour), read with Art 3(1) first subparagraph (the hour of the event is not counted), would end each hour limit one hour later than this order's plain addition. The order does not apply them to the hour limits of Art 23(4) (reading (5), Q2). Art 3(1) is cited for its second subparagraph only; its first subparagraph is deferred here (partial).

    **Consequence for a user:** An hour END is the anchor hour plus N hours; under the Regulation's hour rules it would be one hour later. The caller who applies them adds one hour.

??? info "duty_to_notify_and_significance"

    **Why:** Art 23(1) sets the duty of essential and important entities to notify significant incidents without undue delay (and, where appropriate, to notify the recipients of their services); Art 23(3) with points (a) and (b) says when an incident is significant (severe operational disruption or financial loss for the entity; considerable damage to other persons). This order takes a significant incident of an essential or important entity as given and computes the periods only (reading (2)).

    **Consequence for a user:** The answers say nothing about whether a report is due at all; the caller first establishes that the incident is significant and that the entity is essential or important.

??? info "recipient_and_threat_communication"

    **Why:** Art 23(2) (communicate to recipients of services potentially affected by a significant cyber threat the measures they can take, and where appropriate the threat itself) has no period; no limb reads it.

    **Consequence for a user:** The answers do not say whether or when recipients of services must be informed.

??? info "intermediate_report_on_request"

    **Why:** Point (c) (an intermediate report on relevant status updates upon the request of a CSIRT or the competent authority) sets no period in the text: the request sets it. It is not a STEP (reading (3)).

    **Consequence for a user:** No END is computed for an intermediate report; the caller reads the period from the request.

??? info "content_of_the_final_report"

    **Why:** Points (d)(i) to (iv) list what the final report must contain (description, severity and impact; type of threat or root cause; mitigation measures; cross-border impact). This order computes periods only; it does not check content.

    **Consequence for a user:** The answers do not say whether a report contains what Art 23(4) requires.

??? info "implementing_acts"

    **Why:** Art 23(11) empowers the Commission to adopt implementing acts on the type of information, the format and the procedure of notifications, and on the cases in which an incident is significant. Such acts are not pinned here; the order reads the periods of Art 23(4) only.

    **Consequence for a user:** The answers apply no implementing act on the type of information, the format or the procedure of notifications, or on the cases in which an incident is significant; the caller checks any applicable implementing act for those matters. The periods are read from Art 23(4) alone.

