# eu/dora_rts_review_report_format

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

What a financial entity's report on the review of its ICT risk management framework must be and contain under Article 27(1) and (2) of Commission Delegated Regulation (EU) 2024/1774 (the format: a searchable electronic format; the content: points (a) to (l) and the three sentences of the second subparagraph for points (c) and (f)), for ONE financial entity and its report. Three queries: which duties apply (ict_risk_framework_review_report_duties_required), whether the report meets all of them (ict_risk_framework_review_report_duties_complete) and which are outstanding (ict_risk_framework_review_report_duties_outstanding). Gated by Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists: simplified_framework_entity), read with the addressee words of RTS Article 28(1), and by the request of DORA Article 6(5), third sentence (no request: framework_review_report_not_requested). Every item of the report is a caller judgement (true, false or unsure); an unsure judgement that decides goes to a lawyer. Out of scope: whether the entity is a financial entity within DORA (presupposed), the review itself, the request and the ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 198 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
