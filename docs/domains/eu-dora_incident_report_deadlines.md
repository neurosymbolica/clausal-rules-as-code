# The END of the time limits of the three reports of a major ICT-related incident under Art 19(4) of Regulation (EU) 2022/2554 (DORA) -- the initial notification, the ...

`eu/dora_incident_report_deadlines`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 278/278 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The END of the time limits of the three reports of a major ICT-related incident under Art 19(4) of Regulation (EU) 2022/2554 (DORA) -- the initial notification, the intermediate report and the final report -- with the limits of Art 5(1) and 5(2) of Commission Delegated Regulation (EU) 2025/301, the weekend and bank holiday rule of Art 5(4) and its exclusions in Art 5(5) and 5(6), and the one month of the final report counted under Art 3(1) and 3(2)(c) of Regulation (EEC, Euratom) No 1182/71. For each report it gives the END as a date, clock hour and minute, and whether a submission at a given moment met it; for the initial notification and the intermediate report it also gives the other reading's END counted from the start of the hour (the drafter's reading, not this book's own END). For the notice of a delay of Art 5(3) it gives the END by which the notice is to be given (the report's own END), whether a notice at a recorded moment met it, and the two parts of the duty. Out of scope (deferred or excluded): whether the incident is major, whether a report is due, whether the entity is unable to report in time, whether a notice came without undue delay, who is a financial entity, ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 31971R1182 | as pinned | 2026-11-05 | `cf9451469dd7aa34...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `c7d819a8ee942b7c...` |
| CELEX 31971R1182 | as pinned | 2026-11-05 | `55a56126f24456ad...` |
| CELEX 32022R2554 | as pinned | 2026-11-13 | `17750ac2d9114467...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `1d927f2c67be028f...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_incident_report_deadlines){ .md-button }

## Provisions deferred, and what follows

??? info "headings"

    **Why:** The headings of DORA Art 19 ('Reporting of major ICT-related incidents and voluntary notification of significant cyber threats') and of Art 5 of Delegated Regulation 2025/301 ('Time limits for the initial notification, and for the intermediate and final reports') name their Articles; the units 'Article 2' and 'Article 3' of Regulation 1182/71 carry only the Article number. No rule of this order rests on them.

    **Consequence for a user:** None for a caller.

??? info "other_paragraphs_of_dora_article_19"

    **Why:** DORA Art 19(1) (the duty to report to the competent authority, the templates and the channels), 19(2) (voluntary notification of significant cyber threats), 19(3) (informing clients), 19(5) (outsourcing of the reporting) and 19(6) to (8) (what the authorities do with a report) say nothing about the time limits this order computes (reading (2)).

    **Consequence for a user:** No answer says to whom, how or whether a report is made, or anything on clients or cyber threats.

??? info "triggers_and_open_textured_words"

    **Why:** Points (b) and (c) of DORA Art 19(4) and points (a) and (b) of Art 5(1) of Delegated Regulation 2025/301 are read for their limits. The triggers 'as soon as the status of the original incident has changed significantly or the handling of the major ICT-related incident has changed based on new information available', the updated notifications, the conditions of the final report (root cause analysis completed, actual impact figures available), the words 'as early as possible' and the updated intermediate report of the second sentence of Art 5(1)(b) ('without undue delay, and in any case when the regular activities have been recovered') are not formalised (readings (3) and (8); open question (Q10)).

    **Consequence for a user:** No answer says whether a report was due earlier than its END, or gives an END for an updated intermediate report.

??? info "informing_the_authority_of_a_delay"

    **Why:** Art 5(3) of Delegated Regulation 2025/301 is formalised for the END by which the notice of a delay is to be given, whether a notice given at a recorded moment was given no later than that END, and the two parts of the duty (reading (16)). Not formalised: whether the entity is 'unable to submit' a report within its time limit (presupposed, open question (Q17)); 'without undue delay' (left to the caller, open question (Q18)); whether the reasons were explained and what the notice said; and whether a report submitted after its END can itself serve as the notice (not answered, open question (Q19)). The END for the notice is the report's own END after the relief of Art 5(4) and, for the initial notification, with Art 5(2): the drafter's reading. The alternative, the END BEFORE RELIEF of 'the time limits set out in paragraph 1', is named and not computed; the text does not say which is right (open question (Q16)).

    **Consequence for a user:** A met answer of a delay-notice query says only that the recorded moment of the notice is no later than the report's END; it says nothing about whether the entity was unable to report, whether the notice came without undue delay, or whether the reasons were explained. Under the reading of open question (Q16) that is not chosen, a notice later than the END BEFORE RELIEF and not later than noon of the next working day would not be met.

??? info "public_holidays_of_regulation_1182_71"

    **Why:** Art 2(1) of Regulation 1182/71 defines public holidays for that Regulation (the days designated in the Member State or institution in which action is to be taken, published by the Commission). This order reads the bank holidays of Art 5(4) of Delegated Regulation 2025/301 from the caller's list bank_holidays instead (open question (Q8), open question (Q4)).

    **Consequence for a user:** The caller gives the bank holidays; no published list is read.

??? info "hour_and_day_rules_of_regulation_1182_71"

    **Why:** The first sentence of Art 3(1) and Art 3(2)(a) of Regulation 1182/71 (periods in hours: the hour of the event not counted; the end with the expiry of the last hour) are not applied to the hour limits, which are counted by plain addition (reading (6); open question (Q1)). No query applies them: the second END of notification_period_end_other_reading counts from the start of the hour, not from its end, and the end_of_hour END they would give, later than the own END, is named and not computed (reading (15); open question (Q14)). Art 3(2)(b) (periods in days) and Art 3(2)(d) (parts of months) are not engaged: no limit of this order is in days or in parts of months.

    **Consequence for a user:** Every hour END is the earlier of the two readings of open question (Q1): under the other it would be later, by up to one hour. The second END of notification_period_end_other_reading is earlier still, by up to 59 minutes.

??? info "shift_of_regulation_1182_71_article_3_4"

    **Why:** Art 3(4) of Regulation 1182/71 (a period expressed otherwise than in hours whose last day is a public holiday, Sunday or Saturday ends with the expiry of the last hour of the following working day) is read as displaced by Art 5(4) of Delegated Regulation 2025/301 for the final report (reading (11); open question (Q4)), and by its own words it does not reach the hour limits. Its words 'a period expressed otherwise than in hours' are quoted for reading (11).

    **Consequence for a user:** A final report END on a non-working day moves to noon of the next working day, not to its end.

??? info "two_working_days_of_regulation_1182_71"

    **Why:** Art 3(5) of Regulation 1182/71 (any period of two days or more includes at least two working days) is not formalised: the one-month period is not checked for its working days.

    **Consequence for a user:** A one-month period whose days the caller lists almost all as bank holidays is not extended by Art 3(5).

??? info "lead_words_of_article_5_1_of_delegated_regulation_2025_301"

    **Why:** The lead words of Art 5(1) of Delegated Regulation 2025/301 ('Financial entities shall submit the initial notification and the intermediate and final reports ... within the following time limits') carry no limit of their own; the limits are read from its points (a) to (c), each with its own citation key. No citation key of the order names the lead words, so they are read only through the points (readings (6) to (9)).

    **Consequence for a user:** None for a caller; every END and every met or not_met cites the point of Art 5(1) that gives its limit.

