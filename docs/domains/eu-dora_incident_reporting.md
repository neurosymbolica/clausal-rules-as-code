# Reporting of major ICT-related incidents by financial entities under Article 19 of Regulation (EU) 2022/2554 (DORA). The classification of an incident as major comes ...

`eu/dora_incident_reporting`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 228/228 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Reporting of major ICT-related incidents by financial entities under Article 19 of Regulation (EU) 2022/2554 (DORA). The classification of an incident as major comes from Articles 6, 8(1) and 9 of Commission Delegated Regulation (EU) 2024/1772. The time limits come from Article 5(1), (2) and (4) to (6) of Commission Delegated Regulation (EU) 2025/301. The pinned texts are the original OJ texts as published. The order decides five things for ONE ICT-related incident of a financial entity to which Article 19 applies. (1) Whether the incident is major (2024/1772 Art 8(1)), or whether the entity recorded it as classified major (DORA Art 18(1)). (2) Which reports are due and their limits (DORA Art 19(4), 2025/301 Art 5(1)). (3) Whether the clients must be informed (DORA Art 19(3), first sentence). (4) Whether the initial notification was submitted in time (Art 5(1)(a) and (2), and the weekend rule of Art 5(4) to (6)). (5) Whether the intermediate report was submitted in time (Art 5(1)(b) and the weekend rule). Out of scope (deferred or excluded sets): who is a financial entity; which competent authority receives the reports; the templates and the content of the reports; recurring ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-13 | `94183e3c81859d45...` |
| CELEX 32022R2554 | as pinned | 2026-11-13 | `a82f28eba1475086...` |
| CELEX 32022R2554 | as pinned | 2026-11-13 | `17750ac2d9114467...` |
| CELEX 32022R2554 | as pinned | 2026-11-13 | `53f32326489d279b...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `0bc334e5427325cb...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `ecdf51e513c2099c...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `f3261992898e7330...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `4599ccb770ae55d6...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `17c8c3f19c80885d...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `50509c0a72dcbdce...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `7dd34a91c305b8bf...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `7382b2439644b535...` |
| CELEX 32024R1772 | as pinned | 2026-11-13 | `7b445465a73ee5eb...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `a1b7bf73e24bf1cc...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `84642cb7583be2e1...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `037ecbdf4c2803ef...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `b25699c898788a32...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `1d927f2c67be028f...` |
| CELEX 32025R0301 | as pinned | 2026-11-13 | `48c4b38851a65caf...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_incident_reporting){ .md-button }

## Provisions deferred, and what follows

??? info "headings_and_lead_words"

    **Why:** The lead words of DORA Art 19(4) ('Financial entities shall, within the time limits to be laid down in accordance with Article 20, first paragraph, point (a), point (ii), submit the following to the relevant competent authority:') carry no rule of their own: they introduce points (a) to (c), which are read, and the time limits come from Delegated Regulation 2025/301 Art 5. The headings of DORA Art 19 and of 2025/301 Art 5 and the lead words of 2025/301 Art 5(1) are quoted with the units they head.

    **Consequence for a user:** None for a caller: the reports come from the points.

??? info "authority_templates_and_transmission_words_of_article_19_1"

    **Why:** DORA Art 19(1) is read for its duty (financial entities report major ICT-related incidents, through the reports of paragraph 4). Its words on the relevant competent authority (Article 46) and a single authority, the significant credit institutions reporting to the national authority that transmits to the ECB, the templates of Article 20, alternative means where a template is technically impossible, the information the reports must include, and additional reporting to NIS2 authorities or CSIRTs are not formalised (reading (14)).

    **Consequence for a user:** No answer says to which authority, on which template or through which channel a report goes.

??? info "triggers_of_the_intermediate_and_final_reports"

    **Why:** Points (b) and (c) of DORA Art 19(4) are read for the reports they name. The trigger 'as soon as the status of the original incident has changed significantly or the handling ... has changed based on new information available', the updated notifications 'every time a relevant status update is available, as well as upon a specific request of the competent authority', and the conditions of the final report ('when the root cause analysis has been completed ... and when the actual impact figures are available to replace estimates') are not formalised: the limits of 2025/301 Art 5(1) are listed instead (readings (10) and (11); open questions (Q8) and (Q16)).

    **Consequence for a user:** No answer says whether an earlier status change made the intermediate report due before 72 hours, or whether the root cause analysis is complete.

??? info "second_sentence_of_article_19_3"

    **Why:** DORA Art 19(3) is read for its first sentence (reading (12)). Its words 'without undue delay as soon as they become aware of it' and 'about the measures that have been taken to mitigate the adverse effects' are not checked, and its second sentence (informing potentially affected clients of protection measures in the case of a significant cyber threat) is not formalised (open question (Q14)).

    **Consequence for a user:** No answer says when or with what content clients are informed, or covers significant cyber threats.

??? info "threshold_figures_computed_by_the_caller"

    **Why:** The figures of Art 9(1)(a) to (f) and 9(3)(a) and (b) of Delegated Regulation 2024/1772 (10 % of clients, 100 000 clients, 30 % of financial counterparts, 10 % of transactions by number and value, relevant clients, 24 hours of duration, 2 hours of downtime) are quoted, and each paragraph is read as ONE threshold key that the caller fills in (reading (4); open question (Q9)).

    **Consequence for a user:** The answers presuppose that the caller applied the figures correctly; no figure is computed.

??? info "measurement_of_the_criteria"

    **Why:** Arts 1 to 5 and 7 of Delegated Regulation 2024/1772 say how each criterion is measured (clients, counterparts and transactions, including relevance and estimates; reputational impact; duration and service downtime; geographical spread; data losses; economic impact, its cost items and exclusions). They are applied by the caller when it fills in the threshold keys (reading (4)).

    **Consequence for a user:** The answers presuppose that the caller measured each criterion as these Articles say.

??? info "recurring_incidents"

    **Why:** Art 8(2) of Delegated Regulation 2024/1772 (recurring incidents counted as one major incident; monthly assessment; not for microenterprises and Art 16(1) entities) is not formalised: the order classifies one incident (reading (5); open question (Q4)).

    **Consequence for a user:** A not_major answer is about the one incident only: it does NOT cover a series of recurring incidents that together count as one major incident under Art 8(2) (assessed monthly; not for microenterprises or the financial entities of DORA Art 16(1)); no answer says whether such a series exists.

??? info "content_of_the_reports"

    **Why:** Arts 1 to 4 of Delegated Regulation 2025/301 list the information each initial notification, intermediate report and final report must give. The content of a report is not formalised (reading (14)).

    **Consequence for a user:** No answer checks what a report contains.

??? info "notice_of_a_delay"

    **Why:** Art 5(3) of Delegated Regulation 2025/301 requires an entity unable to meet a time limit to inform the competent authority without undue delay, no later than the limit, and explain the reasons. It is not formalised; it does not make a late report on time (reading (14)).

    **Consequence for a user:** No answer says whether the delay was notified; a late report stays late.

??? info "voluntary_notification_of_cyber_threats"

    **Why:** DORA Art 19(2) lets financial entities notify significant cyber threats on a voluntary basis, and Art 6 of Delegated Regulation 2025/301 gives the content of such a notification; a possibility rule with no time limit, not formalised.

    **Consequence for a user:** No answer covers voluntary notifications.

??? info "outsourcing_of_reporting"

    **Why:** DORA Art 19(5) lets the entity outsource the reporting to a third-party service provider and keeps it fully responsible. It changes no answer of this order (the duties and limits stay the entity's) and is not formalised.

    **Consequence for a user:** The answers apply to the entity whether or not the reporting is outsourced.

??? info "incident_management_and_classification_process"

    **Why:** DORA Art 17 (the ICT-related incident management process: detect, manage, notify, record, early warning indicators, procedures, roles, communication plans, reporting to senior management, response procedures), the heading of Art 18 and Art 18(2) (the classification of significant cyber threats) are internal duties of the entity, and the process itself is not formalised. Art 18(1) has its own row (classification_criteria_of_article_18_1).

    **Consequence for a user:** No answer says whether the entity's process is adequate.

??? info "classification_criteria_of_article_18_1"

    **Why:** DORA Art 18(1) is read for the classification the entity makes: the recorded classification incident_classified_as_major is that classification (reading (16); open question (Q20)). Its criteria, points (a) to (f), which Delegated Regulation 2024/1772 specifies, are not formalised as such: they are read through the keys of readings (3) and (4) when incident_classified_as_major is not true, and not read at all when it is true.

    **Consequence for a user:** No answer checks that a recorded classification as major applied the criteria of Art 18(1) correctly, and a key given beside it is not read (open question (Q20)); a recorded classification as not major changes no answer.

??? info "lead_words_of_article_6_and_article_9_5"

    **Why:** The heading and lead words of Art 6 of Delegated Regulation 2024/1772 (the entity assesses whether the incident affects critical services) and the lead words of its Art 9(5) carry no rule of their own: they introduce points that are read, the points of Art 6 through the judgement key critical_services_affected (reading (3); open question (Q10)) and points (a) and (b) of Art 9(5) as the two threshold keys data_losses_impact_threshold_met and data_losses_malicious_access_threshold_met (reading (4); open question (Q3)).

    **Consequence for a user:** None for a caller: the answers come from the points.

