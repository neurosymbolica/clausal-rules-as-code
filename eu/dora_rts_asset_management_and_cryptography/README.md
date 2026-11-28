# eu/dora_rts_asset_management_and_cryptography

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE financial entity, presupposed to be a financial entity within the scope of DORA: which of the duties of Commission Delegated Regulation (EU) 2024/1774 (RTS) Articles 4 and 5 (ICT asset management policy and procedure) and Articles 6 and 7 (encryption and cryptographic controls, cryptographic key management) apply to it (rts_asset_management_and_cryptography_duties_required/3), whether it has performed all of them as the caller judges each duty (rts_asset_management_and_cryptography_duties_complete/3), and which are outstanding (rts_asset_management_and_cryptography_duties_outstanding/3). The rule of DORA Article 16(1), first subparagraph, is the gate of every query: an entity listed there is answered simplified_framework_entity. The only other relief is Art 4(2)(c), which does not apply to microenterprises. Each duty is a caller judgement (true, false or unsure); an unsure duty that decides is handed to a lawyer as needs_legal_review. Out of scope: the simplified ICT risk management framework (DORA Art 16(1) second subparagraph to 16(3), RTS Articles 28 to 41), the other RTS articles, DORA Articles 4, 8 to 10 and 15, entity scope and type, proportionality as a condition, ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 160 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
