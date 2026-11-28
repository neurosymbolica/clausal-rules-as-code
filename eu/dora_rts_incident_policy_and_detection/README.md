# eu/dora_rts_incident_policy_and_detection

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE financial entity presupposed to be within the scope of DORA: which of the seventeen duties of Commission Delegated Regulation (EU) 2024/1774 Article 22 (the ICT-related incident policy, its points (a) to (e) and its second subparagraph) and Article 23(1) to (6) (detection of anomalous activities and the criteria for ICT-related incident detection and response) apply to it, whether it has performed all of them, and which are outstanding, each duty judged by the caller (true, false or unsure; unsure is referred to a lawyer). The one relief formalised is Regulation (EU) 2022/2554 Article 16(1), first subparagraph: an entity listed there is answered simplified_framework_entity. Out of scope: whether the entity is a financial entity within DORA, the simplified ICT risk management framework (DORA Art 16(1) second subparagraph, (2), (3); RTS Art 28), proportionality (DORA Art 4, RTS Art 1, quoted only), DORA Articles 10, 15 and 17, RTS Article 12, Delegated Regulation (EU) 2024/1772, the other RTS articles and any date of application.

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 149 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
