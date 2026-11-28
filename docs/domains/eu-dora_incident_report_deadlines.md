# For ONE major ICT-related incident of ONE financial entity, the END of the time limit of each of the three reports named by Article 19(4) of Regulation (EU) 2022/2554 ...

`eu/dora_incident_report_deadlines`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 329/329 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE major ICT-related incident of ONE financial entity, the END of the time limit of each of the three reports named by Article 19(4) of Regulation (EU) 2022/2554 (DORA) -- the initial notification, the intermediate report and the final report -- under Article 5(1), 5(2) and 5(4) to (6) of Commission Delegated Regulation (EU) 2025/301, the one month of the final report counted under Articles 1 and 3 of Regulation (EEC, Euratom) No 1182/71; for each report, the END as period_end(DATE, HOUR, MINUTE) and whether a submission at a given moment met it (met or not_met). The four, 24 and 72 hours are counted by plain addition, a partial hour counted as a whole hour; an END falling on a Saturday, a Sunday or a bank holiday of the caller's list moves to noon of the next working day, unless Art 5(5) or a notified Art 5(6) decision takes the initial notification or intermediate report out of that rule. Out of scope (deferred or excluded): whether the incident is major or when it should have been classified, whether a report is due, who is a financial entity, which authority receives a report, its content, the updated intermediate report, the triggers of Art 19(4)(b) and (c), informing ...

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

    **Why:** Art 5(3) of Delegated Regulation 2025/301 (an entity unable to meet a limit informs the competent authority without undue delay, but no later than the limit, and explains the reasons) is a separate duty, not formalised.

    **Consequence for a user:** A not_met answer says nothing about whether the delay was announced or explained.

??? info "public_holidays_of_regulation_1182_71"

    **Why:** Art 2(1) of Regulation 1182/71 defines public holidays for that Regulation (the days designated in the Member State or institution in which action is to be taken, published by the Commission). This order reads the bank holidays of Art 5(4) of Delegated Regulation 2025/301 from the caller's list bank_holidays instead (open question (Q8), open question (Q4)).

    **Consequence for a user:** The caller gives the bank holidays; no published list is read.

??? info "hour_and_day_rules_of_regulation_1182_71"

    **Why:** The first sentence of Art 3(1) and Art 3(2)(a) of Regulation 1182/71 (periods in hours: the hour of the event not counted; the end with the expiry of the last hour) are not applied to the hour limits, which are counted by plain addition (reading (6); open question (Q1)). Art 3(2)(b) (periods in days) and Art 3(2)(d) (parts of months) are not engaged: no limit of this order is in days or in parts of months.

    **Consequence for a user:** Every hour END is the earlier of the two readings of open question (Q1): under the other it would be later, by up to one hour.

??? info "shift_of_regulation_1182_71_article_3_4"

    **Why:** Art 3(4) of Regulation 1182/71 (a period expressed otherwise than in hours whose last day is a public holiday, Sunday or Saturday ends with the expiry of the last hour of the following working day) is read as displaced by Art 5(4) of Delegated Regulation 2025/301 for the final report (reading (11); open question (Q4)), and by its own words it does not reach the hour limits. Its words 'a period expressed otherwise than in hours' are quoted for reading (11).

    **Consequence for a user:** A final report END on a non-working day moves to noon of the next working day, not to its end.

??? info "two_working_days_of_regulation_1182_71"

    **Why:** Art 3(5) of Regulation 1182/71 (any period of two days or more includes at least two working days) is not formalised: the one-month period is not checked for its working days.

    **Consequence for a user:** A one-month period whose days the caller lists almost all as bank holidays is not extended by Art 3(5).

??? info "lead_words_of_delegated_regulation_article_5_1"

    **Why:** The lead words of Art 5(1) of Delegated Regulation 2025/301 ('Financial entities shall submit the initial notification and the intermediate and final reports as referred to in Article 19(4), points (a), (b) and (c), of Regulation (EU) 2022/2554 within the following time limits') only introduce points (a) to (c), which are formalised under their own keys; the duty to submit itself is presupposed (reading (2)) and no answer key of the order names this paragraph.

    **Consequence for a user:** None for a caller; the limits are those of points (a) to (c).

