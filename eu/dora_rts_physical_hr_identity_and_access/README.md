# eu/dora_rts_physical_hr_identity_and_access

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

Commission Delegated Regulation (EU) 2024/1774 (the RTS on ICT risk management supplementing Regulation (EU) 2022/2554, DORA), Articles 18 (physical and environmental security policy), 19 (ICT security elements of the human resource policy), 20 (identity management) and 21 (access control), with DORA Article 16(1), first subparagraph, as the gate of every query. For ONE financial entity, presupposed to be a financial entity within the scope of DORA, it answers which of the thirty-six duties apply (physical_hr_identity_and_access_duties_required/3), whether all of them are performed (physical_hr_identity_and_access_duties_complete/3) and which are outstanding (physical_hr_identity_and_access_duties_outstanding/3). Each duty is a caller judgement (true, false or unsure); an unsure duty that decides is handed to a lawyer as needs_legal_review(open_textured(Key, cite(Key)), ...). An entity listed in DORA Art 16(1), first subparagraph, is answered simplified_framework_entity. Out of scope: whether the entity is a financial entity within the scope of DORA (open question Q1); the simplified ICT risk management framework (DORA Art 16(1) second subparagraph, 16(2) and 16(3); RTS Articles ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 190 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
