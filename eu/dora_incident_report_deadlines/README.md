# eu/dora_incident_report_deadlines

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE major ICT-related incident of ONE financial entity, the END of the time limit of each of the three reports named by Article 19(4) of Regulation (EU) 2022/2554 (DORA) -- the initial notification, the intermediate report and the final report -- under Article 5(1), 5(2) and 5(4) to (6) of Commission Delegated Regulation (EU) 2025/301, the one month of the final report counted under Articles 1 and 3 of Regulation (EEC, Euratom) No 1182/71; for each report, the END as period_end(DATE, HOUR, MINUTE) and whether a submission at a given moment met it (met or not_met). The four, 24 and 72 hours are counted by plain addition, a partial hour counted as a whole hour; an END falling on a Saturday, a Sunday or a bank holiday of the caller's list moves to noon of the next working day, unless Art 5(5) or a notified Art 5(6) decision takes the initial notification or intermediate report out of that rule. Out of scope (deferred or excluded): whether the incident is major or when it should have been classified, whether a report is due, who is a financial entity, which authority receives a report, its content, the updated intermediate report, the triggers of Art 19(4)(b) and (c), informing ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 329 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
