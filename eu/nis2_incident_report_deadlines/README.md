# eu/nis2_incident_report_deadlines

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For a significant incident to which Article 23(4) of Directive (EU) 2022/2555 (NIS 2) applies, the date and hour at which the period for each reporting step ends: the early warning (24 hours from becoming aware, point (a)), the incident notification (72 hours, point (b), or 24 hours for a trust service provider whose trust services are affected, last sentence of Art 23(4)), the final report (one month after the incident notification, point (d)) and, for an ongoing incident, the progress report and the final report one month after handling (point (e)); and whether a submission made at a given date and hour was within that end (met / not_met). A submission recorded before the moment its period runs from is refused as contradictory input. The one-month limits are counted under Regulation (EEC, Euratom) No 1182/71 Arts 2 and 3 (drafter's reading), with a move off a Saturday, Sunday or caller-listed public holiday. A labelled second reading gives the end counted from the end of the hour of becoming aware (Regulation 1182/71 Art 3(1) first subparagraph and Art 3(2)(a)); it is not the order's own legal end. Out of scope: whether the incident is significant, whether the entity is ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 186 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
