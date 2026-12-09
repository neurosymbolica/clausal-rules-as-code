# The content of the reports a financial entity makes on a major ICT-related incident under Article 19(4) of Regulation (EU) 2022/2554 (DORA), as set by Commission ...

`eu/dora_incident_report_content`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 233/233 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The content of the reports a financial entity makes on a major ICT-related incident under Article 19(4) of Regulation (EU) 2022/2554 (DORA), as set by Commission Implementing Regulation (EU) 2025/302, Articles 1 to 8 with Annexes I to IV: which data field of the Annex I template a report must or may complete (the three Mandatory for columns of Annex II), the field type of each data field, the duties of each report, joint submission, recurring incidents, the secure electronic channels, reclassification as non-major, outsourcing of the reporting, aggregated reporting, and the notification of significant cyber threats (Annexes III and IV); plus which information Articles 1 to 4 and 6 of Commission Delegated Regulation (EU) 2025/301 list for each document. Out of scope: any clock or time limit (Article 5 of Delegated Regulation (EU) 2025/301, sibling order dora-incident-report-deadlines), whether an incident is major or a threat significant (Delegated Regulation (EU) 2024/1772, caller facts and judgements; unsure judgements are handed to a lawyer), who is a financial entity, and whether a value entered in a field is right.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32025R0301 | as pinned | 2026-12-08 | `a1b7bf73e24bf1cc...` |
| CELEX 32025R0301 | as pinned | 2026-12-08 | `84642cb7583be2e1...` |
| CELEX 32025R0301 | as pinned | 2026-12-08 | `037ecbdf4c2803ef...` |
| CELEX 32025R0301 | as pinned | 2026-12-08 | `b25699c898788a32...` |
| CELEX 32025R0301 | as pinned | 2026-12-08 | `1d927f2c67be028f...` |
| CELEX 32025R0301 | as pinned | 2026-12-08 | `48c4b38851a65caf...` |
| CELEX 32025R0301 | as pinned | 2026-12-08 | `71d86b901ac38fbc...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `1c4550e2451e4026...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `a445f8d7db8e959d...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `029af04d37b33ccc...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `88276fb6b73f70b2...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `ad005faa59c79ca3...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `176f938ea6174bcf...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `a649e74dd00d916d...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `442f5e3c79695ca5...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `ae3de855a36a6cbf...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `d5523666b5af9759...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `7d6049a5f3f00950...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `d57aea36d2713849...` |
| CELEX 32025R0302 | as pinned | 2026-11-28 | `f99e71f4da9ac8f6...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_incident_report_content){ .md-button }

## Provisions deferred, and what follows

??? info "annex_division_units"

    **Why:** Each annex division unit carries the annex title and the column heads of its table; those of Annexes I and II also carry the four section headings of the template (General information about the financial entity; Content of the initial notification; Content of the intermediate report; Content of the final report), and that of Annex II its footnotes, which give the full titles of acts the rows name. The order reads the column heads only to name the columns of THE FIELD TABLE and does not formalise the section headings or the footnotes; the joined division text is never quoted.

    **Consequence for a user:** No answer says which section of the template a field belongs to.

??? info "glossary_descriptions_and_instructions"

    **Why:** Each Annex II and Annex IV row is read for its "Mandatory" column or columns and the first words of its "Field type" cell only (readings (6) and (16)). Its description, its instructions (for example how to measure a duration, how to round a percentage, what to report in aggregated reporting, the minimum precision of a monetary amount) and the choice values of its "Field type" cell are quoted and not formalised (open questions (Q19) and (Q20)).

    **Consequence for a user:** No answer says what a field must contain or whether an entered value is right.

??? info "annex_ii_field_1_5_sub_units"

    **Why:** The 2 sub-units inside the Annex II row of field 1.5 (incident_field_1_5) set out what to give as the names in aggregated reporting (a list of the names of all financial entities affected, and the third-party provider submitting the aggregated report). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_1_5 only; no answer lists its options or items.

??? info "annex_ii_field_1_6_sub_units"

    **Why:** The 2 sub-units inside the Annex II row of field 1.6 (incident_field_1_6) set out what to give as the LEI codes in aggregated reporting (a list of the LEI codes of all financial entities affected, and the third-party provider submitting the aggregated report). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_1_6 only; no answer lists its options or items.

??? info "annex_ii_field_3_18_sub_units"

    **Why:** The 3 sub-units inside the Annex II row of field 3.18 (incident_field_3_18) set out the kinds of impact in other Member States that the field reads (clients and financial counterparts, branches or group entities, financial market infrastructures or third-party providers). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_3_18 only; no answer lists its options or items.

??? info "annex_ii_field_3_19_sub_units"

    **Why:** The 6 sub-units inside the Annex II row of field 3.19 (incident_field_3_19) set out the items on which the impact and severity in each affected Member State are assessed (clients, financial counterparts, branches, group entities, financial market infrastructures, third-party providers). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_3_19 only; no answer lists its options or items.

??? info "annex_ii_field_3_25_sub_units"

    **Why:** The 10 sub-units inside the Annex II row of field 3.25 (incident_field_3_25) set out the threats and techniques the entity may choose from (from social engineering to supply-chain attack, and other). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_3_25 only; no answer lists its options or items.

??? info "annex_ii_field_3_27_sub_units"

    **Why:** The 8 sub-units inside the Annex II row of field 3.27 (incident_field_3_27) set out the functional areas and business processes the entity may name. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_3_27 only; no answer lists its options or items.

??? info "annex_ii_field_3_29_sub_units"

    **Why:** The 4 sub-units inside the Annex II row of field 3.29 (incident_field_3_29) set out the information to give about affected infrastructure components where available (version, outsourcing, sharing, resilience arrangements). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_3_29 only; no answer lists its options or items.

??? info "annex_ii_field_3_35_sub_units"

    **Why:** The 10 sub-units inside the Annex II row of field 3.35 (incident_field_3_35) set out the categories of indicators of compromise to give. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_3_35 only; no answer lists its options or items.

??? info "annex_ii_field_4_1_sub_units"

    **Why:** The 5 sub-units inside the Annex II row of field 4.1 (incident_field_4_1) set out the high-level root cause categories. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_4_1 only; no answer lists its options or items.

??? info "annex_ii_field_4_2_sub_units"

    **Why:** The 33 sub-units inside the Annex II row of field 4.2 (incident_field_4_2) set out the detailed root cause categories under each high-level category, with descriptions. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_4_2 only; no answer lists its options or items.

??? info "annex_ii_field_4_3_sub_units"

    **Why:** The 22 sub-units inside the Annex II row of field 4.3 (incident_field_4_3) set out the additional root cause categories under the process failure items. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_4_3 only; no answer lists its options or items.

??? info "annex_ii_field_4_6_sub_units"

    **Why:** The 6 sub-units inside the Annex II row of field 4.6 (incident_field_4_6) set out the points the incident resolution description must contain (resolution actions, third-party involvement, adapted procedures, added controls, lessons learnt). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_4_6 only; no answer lists its options or items.

??? info "annex_ii_field_4_13_sub_units"

    **Why:** The 14 sub-units inside the Annex II row of field 4.13 (incident_field_4_13) set out the items of gross direct and indirect costs and losses to take into account. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of incident_field_4_13 only; no answer lists its options or items.

??? info "annex_iv_field_13_sub_units"

    **Why:** The 4 sub-units inside the Annex IV row of field 13 (cyber_threat_field_13) set out the items the description of the significant cyber threat must give (overview, risks, probability of materialisation, source of information). They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of cyber_threat_field_13 only; no answer lists its options or items.

??? info "annex_iv_field_19_sub_units"

    **Why:** The 10 sub-units inside the Annex IV row of field 19 (cyber_threat_field_19) set out the categories of indicators of compromise to give. They say what the field contains, not whether it is required; the order does not formalise field contents (reading (16), open question (Q19)).

    **Consequence for a user:** report_field_type gives the kind of cyber_threat_field_19 only; no answer lists its options or items.

