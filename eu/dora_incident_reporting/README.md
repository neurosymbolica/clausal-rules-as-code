# eu/dora_incident_reporting

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

Reporting of major ICT-related incidents by financial entities under Article 19 of Regulation (EU) 2022/2554 (DORA). The classification of an incident as major comes from Articles 6, 8(1) and 9 of Commission Delegated Regulation (EU) 2024/1772. The time limits come from Article 5(1), (2) and (4) to (6) of Commission Delegated Regulation (EU) 2025/301. The pinned texts are the original OJ texts as published. The order decides five things for ONE ICT-related incident of a financial entity to which Article 19 applies. (1) Whether the incident is major (2024/1772 Art 8(1)), or whether the entity recorded it as classified major (DORA Art 18(1)). (2) Which reports are due and their limits (DORA Art 19(4), 2025/301 Art 5(1)). (3) Whether the clients must be informed (DORA Art 19(3), first sentence). (4) Whether the initial notification was submitted in time (Art 5(1)(a) and (2), and the weekend rule of Art 5(4) to (6)). (5) Whether the intermediate report was submitted in time (Art 5(1)(b) and the weekend rule). Out of scope (deferred or excluded sets): who is a financial entity; which competent authority receives the reports; the templates and the content of the reports; recurring ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 228 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
