# eu/dora_rts_continuity_policy_components

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE financial entity presupposed to be within the scope of DORA: which of the components of the ICT business continuity policy under Article 24(1) to (4) of Commission Delegated Regulation (EU) 2024/1774 (with the extra components of central counterparties, central securities depositories and trading venues) and which of the communication duties of Article 14(1) to (3) of Regulation (EU) 2022/2554 (DORA) apply to it (rts_continuity_policy_components_duties_required), whether it has performed all of them as the caller judges each (rts_continuity_policy_components_duties_complete) and which are outstanding (rts_continuity_policy_components_duties_outstanding); an entity listed in DORA Article 16(1), first subparagraph, is answered simplified_framework_entity. Each duty is a caller judgement (true, false or unsure); unsure is referred to a lawyer as needs_legal_review. Out of scope: whether the entity is a financial entity within scope (DORA Articles 2 and 3), the simplified ICT risk management framework (DORA Article 16(1), second subparagraph, (2) and (3); RTS Article 28), proportionality (DORA Article 4; RTS Article 1), DORA Articles 5 to 13, 15 and 17 to 20, and the other ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 172 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
