# uk/uk_pecr_breach_notification

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

UK law in force (drafter's reading, not a lawyer's): regulation 5A of the Privacy and Electronic Communications (EC Directive) Regulations 2003 (S.I. 2003/2426), text valid from 30 September 2026, read with reg 2(1) and reg 5(1) and with Article 2(1) to (3) of Regulation (EU) No 611/2013 as it has effect in the United Kingdom. Decided here: which notifications of a personal data breach are due (to the Information Commission, and to the subscriber or user under reg 5A(3), (6) and (7)); whether the notification to the Commission was in time and in order (reg 5A(2) and (3A), 72 hours compared with the caller's HOURS_ELAPSED, a partial hour rounded up); whether it holds what reg 5A(4) asks; whether a notification to the subscriber or user meets reg 5A(3) timing and reg 5A(5); and on which day and hour (UTC) the 72 hours end, by this order's own end_of_hour reading (Art 3 of Regulation (EEC, Euratom) No 1182/71, through Art 2(2) of Regulation No 611/2013) and by the drafter's start_of_hour reading, one hour earlier. Open-textured judgements (service provider, personal data breach, likely adverse effect, undue delay, where feasible) are stated by the user, and an unsure judgement that ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 199 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
