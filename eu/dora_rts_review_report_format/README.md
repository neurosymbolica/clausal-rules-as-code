# eu/dora_rts_review_report_format

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

What a financial entity's report on the review of its ICT risk management framework must be and contain under Article 27 of Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management tools, methods, processes and policies), read with Article 16(1), first subparagraph, of Regulation (EU) 2022/2554 (DORA: Articles 5 to 15 do not apply to the entities it lists, the gate) and Article 6(5), third sentence, of DORA (the report is submitted to the competent authority upon its request, the request). For ONE financial entity and its report three queries answer which of the twenty-nine duties of Article 27 apply (ict_risk_framework_review_report_duties_required), whether the report meets all of them (ict_risk_framework_review_report_duties_complete) and which are outstanding (ict_risk_framework_review_report_duties_outstanding). Each duty key is a caller judgement (true, false, unsure); an unsure judgement that can still decide is handed to a lawyer as needs_legal_review. Out of scope: the review itself, the request and the duty to submit (DORA Article 6), whether the entity is a financial entity within the scope of DORA (presupposed), the simplified framework of DORA ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 167 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
