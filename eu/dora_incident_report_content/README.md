# eu/dora_incident_report_content

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

The content of the reports a financial entity makes on a major ICT-related incident under Article 19(4) of Regulation (EU) 2022/2554 (DORA), as set by Commission Implementing Regulation (EU) 2025/302, Articles 1 to 8 with Annexes I to IV: which data field of the Annex I template a report must or may complete (the three Mandatory for columns of Annex II), the field type of each data field, the duties of each report, joint submission, recurring incidents, the secure electronic channels, reclassification as non-major, outsourcing of the reporting, aggregated reporting, and the notification of significant cyber threats (Annexes III and IV); plus which information Articles 1 to 4 and 6 of Commission Delegated Regulation (EU) 2025/301 list for each document. Out of scope: any clock or time limit (Article 5 of Delegated Regulation (EU) 2025/301, sibling order dora-incident-report-deadlines), whether an incident is major or a threat significant (Delegated Regulation (EU) 2024/1772, caller facts and judgements; unsure judgements are handed to a lawyer), who is a financial entity, and whether a value entered in a field is right.

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 233 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
