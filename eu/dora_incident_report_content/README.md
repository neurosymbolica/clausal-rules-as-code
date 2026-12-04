# eu/dora_incident_report_content

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

Commission Implementing Regulation (EU) 2025/302, Articles 1 to 8 with Annexes I to IV (original OJ text, CELEX 32025R0302): the content of the reports a financial entity makes on a major ICT-related incident under Article 19(4) of Regulation (EU) 2022/2554 (DORA) and of the notification of a significant cyber threat. Decided here, from caller facts and caller judgements, for one entity and one incident or cyber threat: which data field of the Annex I template each report must or may complete (the three Mandatory-for columns of Annex II), the field type of each of the 96 fields, the duties of each report (Art 1, Art 7(3)), joint submission (Art 2), recurring incidents (Art 3), the secure electronic channels (Art 4), reclassification as non-major (Art 5), outsourcing of the reporting (Art 6), aggregated reporting (Art 7(1) and (2)), and the Annex III template and Annex IV fields for significant cyber threats (Art 8). Out of scope: any clock or time limit (Delegated Regulation (EU) 2025/301, not pinned; the caller states time_limits_met), whether an incident is major or a threshold of Delegated Regulation (EU) 2024/1772 is met (caller judgements; unsure is referred to a lawyer), who ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 264 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
