# eu/dora_rts_continuity_policy_components

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE financial entity presupposed to be within the scope of Regulation (EU) 2022/2554 (DORA): which of the components of the ICT business continuity policy required by Article 24 of Commission Delegated Regulation (EU) 2024/1774 (with the extra components of Art 24(2) for central counterparties, Art 24(3) for central securities depositories and Art 24(4) for trading venues) and which of the communication duties of DORA Article 14(1) to (3) apply to it (rts_continuity_policy_components_duties_required), whether it has performed all of them as the caller judges each one (rts_continuity_policy_components_duties_complete), and which are outstanding (rts_continuity_policy_components_duties_outstanding); with the rule of DORA Article 16(1), first subparagraph, that Articles 5 to 15 do not apply to the entities it lists (answered simplified_framework_entity). Every duty is a caller judgement (true, false or unsure); an unsure judgement that decides is referred to a lawyer as open_textured. Out of scope: whether the entity is a financial entity in scope (DORA Articles 2 and 3), the simplified ICT risk management framework (DORA Art 16(1) second subparagraph, (2), (3); RTS Article 28), ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 169 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
