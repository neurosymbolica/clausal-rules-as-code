# eu/dora_rts_policies_and_risk_management

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management tools, methods, processes and policies), Articles 1 to 3 (Title II), read with Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph, as the gate of every query (its effect grounded on DORA Article 15 and RTS Article 28(1)). For ONE financial entity it decides which of the twenty-seven duties of Articles 1 to 3 apply (rts_policies_and_risk_management_duties_required/3), whether the entity has performed all of them as the caller judges (rts_policies_and_risk_management_duties_complete/3) and which are outstanding (rts_policies_and_risk_management_duties_outstanding/3). Each duty is an open-textured caller judgement (true, false or unsure); an unsure judgement that decides is referred to a lawyer as needs_legal_review. DORA Article 4(1) is read as governing how a duty is performed, never as removing one. Out of scope: whether the entity is a financial entity within DORA, who the entities of DORA Article 16(1) are and the simplified framework of Title III, the other chapters of Title II (Articles 4 to 27), DORA Articles 5 to 14, and any date of application.

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 173 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
