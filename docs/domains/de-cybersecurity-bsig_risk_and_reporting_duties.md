# German BSI-Gesetz of 2 December 2025 (BSIG), the transposition of Directive (EU) 2022/2555, pinned German text de-bsig-2025 (the German text alone is authoritative; ...

`de/cybersecurity/bsig_risk_and_reporting_duties`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 236/236 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

German BSI-Gesetz of 2 December 2025 (BSIG), the transposition of Directive (EU) 2022/2555, pinned German text de-bsig-2025 (the German text alone is authoritative; every reading is the drafter's, not a lawyer's). For ONE entity (and, in the incident queries, ONE event; in the threat query, ONE cyber threat; in the liability query, ONE management body and ONE breach) the package answers: whether the risk-management measures of section 30 Absatz 1 to 3 apply and what they name, with the priority of the Commission implementing act for the Einrichtungsarten of Absatz 3; whether the further duties of operators of critical facilities of section 31 apply; whether an incident is a significant security incident under section 2 Nr. 11 and Nr. 40, with a referral where a regulation under section 56 Absatz 5 is attested to define the term or is not stated; which reports of section 32 Absatz 1 to 3 are due and with which limit; whether an early initial report or an incident report was made in time (within 24 or 72 whole hours, rounded up, and unverzueglich); the END day of the one month of section 32 Absatz 1 Satz 1 Nr. 4 and whether the report due then met it; the duty to inform the ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| de-bsig-2025 | as pinned | 2026-11-28 | `16ead009a4e37292...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/de/cybersecurity/bsig_risk_and_reporting_duties){ .md-button }

## Provisions deferred, and what follows

??? info "definitions_of_section_2_not_used"

    **Why:** The definitions of § 2 other than Nr. 6, 10, 11, 13, 22, 40 and 41 (Nr. 1 to 5, 7 to 9, 12, 14 to 21, 23 to 39 and 42 to 46, with their letters) define terms no limb of this order reads: among them the Einrichtungsarten that § 30 Absatz 3 names, which the caller's key einrichtungsart_named_in_section_30_absatz_3 carries (reading (5)), and the kritische Dienstleistung of Nr. 24, of which § 32 Absatz 3 speaks and which only the content of a report concerns.

    **Consequence for a user:** No answer decides whether an entity is one of the defined kinds; the caller's keys carry it.

??? info "who_is_a_management_body"

    **Why:** § 2 Nr. 13 is PARTLY formalised: its second half (heads of entities of the federal administration are not Geschäftsleitung) is read through the key entity_of_the_federal_administration (reading (18)). Its first half (a natural person appointed by law, statutes or articles of association to manage the business and to represent the entity) is not decided: management_duties answers for the management bodies of the entity as a whole and management_liability presupposes a management body (open question (Q12)).

    **Consequence for a user:** No answer says whether a given person is a Geschäftsleitung.

??? info "appropriateness_of_measures_not_assessed"

    **Why:** These units are PARTLY formalised: they are read for who has the duty and are listed in the BASIS of risk_management_measures_duty and of critical_facility_operator_duties (reading (4), reading (6)). Not formalised: whether measures taken are 'geeignete, verhältnismäßige und wirksame' measures, the weighing of the proportionality factors of § 30 Absatz 1 Satz 2, the state of the art and the standards of § 30 Absatz 2 Satz 1, whether further measures are proportionate under § 31 Absatz 1, and whether systems for attack detection meet § 31 Absatz 2 Satz 2 to 5.

    **Consequence for a user:** The answers say that a duty applies and what it names; they never say that an entity complies with it.

??? info "later_implementing_acts_and_ministerial_regulation"

    **Why:** § 30 Absatz 4 (requirements of an implementing act under Article 21(5) second subparagraph of the NIS 2 Directive prevail over the measures of Absatz 2 so far as they conflict) and Absatz 5 (the Federal Ministry of the Interior may specify and extend the requirements by regulation) turn on acts that are not pinned; no key carries them and no limb reads them.

    **Consequence for a user:** The measures listed in the BASIS are those of § 30 Absatz 2 as printed; a later act that prevails over them or extends them is not reflected.

??? info "certified_ict_products_services_and_processes"

    **Why:** § 30 Absatz 6 (ICT products, services and processes determined by a regulation under § 56 Absatz 3 may be used only with a European cybersecurity certificate) needs that regulation, which is not pinned; not formalised.

    **Consequence for a user:** No answer says whether an entity must use certified ICT products, services or processes.

??? info "no_additional_obligations_from_voluntary_reports"

    **Why:** § 30 Absatz 7 (the exchange of information under § 6 and a voluntary report under § 5 must not lead to additional obligations for the reporting entity) limits what others may impose; no limb reads it.

    **Consequence for a user:** No answer changes because an entity made a voluntary report.

??? info "sector_specific_security_standards"

    **Why:** § 30 Absatz 8 and 9 (particularly important entities, their sector associations and operators of critical facilities may propose sector-specific security standards; the Bundesamt determines on request whether they are suitable, in agreement with other authorities and without fees) give a permission and a procedure of the Bundesamt; no limb reads them.

    **Consequence for a user:** No answer says whether a sector-specific security standard exists or satisfies § 30.

??? info "content_of_the_early_initial_report_and_the_incident_report"

    **Why:** § 32 Absatz 1 Satz 1 Nr. 1 to 3 are PARTLY formalised: read for the three reports and their limits (reading (9), reading (13)). Not formalised: what the reports must state (the suspicion of unlawful or malicious acts and of cross-border effects in Nr. 1; the confirmation or update, the initial assessment and the indicators of compromise in Nr. 2; the relevant status updates in Nr. 3).

    **Consequence for a user:** No answer says whether a report contains what the law requires.

??? info "content_of_the_final_report"

    **Why:** § 32 Absatz 1 Satz 1 Nr. 4 letters a to d (a detailed description of the incident with its severity and effects; the type of threat or root cause; the remedial measures taken and ongoing; where applicable the cross-border effects) state what the final report contains; the content of a report is not checked.

    **Consequence for a user:** No answer says whether a final report contains what the law requires.

??? info "recipient_of_the_reports"

    **Why:** These units are PARTLY formalised: read for the duty to report and for the final report after handling (reading (9), reading (11)). Not formalised: to whom a report goes (the joint reporting office set up by the Bundesamt and the Bundesamt für Bevölkerungsschutz und Katastrophenhilfe in Absatz 1 Satz 1; 'dem Bundesamt' in Absatz 2 Satz 2; open question (Q4)).

    **Consequence for a user:** No answer names the recipient of a report.

??? info "lawfulness_of_the_order_to_inform_recipients"

    **Why:** § 35 Absatz 1 Satz 1 is PARTLY formalised: read for the duty that an order of the Bundesamt creates (reading (16)). Not formalised: the discretion of the Bundesamt (the words 'kann das Bundesamt' and 'anordnen') and whether the incident 'die Erbringung des jeweiligen Dienstes beeinträchtigen könnte' (open question (Q9)).

    **Consequence for a user:** The answer takes an order of the Bundesamt as given and never says whether it was lawful.

??? info "company_law_liability_rules"

    **Why:** Whether the company law governing the entity contains a liability rule in the sense of § 38 Absatz 2 Satz 1 is the caller's key company_law_contains_liability_rule (reading (19)); the content of that law is not formalised.

    **Consequence for a user:** liable_under_company_law_rules says only that the liability follows company law; the caller applies that law.

