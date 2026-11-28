# ae/uae_pdpl_breach_notification

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

UAE Federal Decree by Law No. (45) of 2021 Concerning the Protection of Personal Data (PDPL), Art 9(1), 9(2) and 9(3) read with the Art 1 definition of Data Breach. (a) pdpl_breach_notifications_due/3: for one actor (a controller or a processor) and one breach, which of the three Art 9 notices it must give (processor to controller, Art 9(3); controller to the Bureau, Art 9(1); controller to the data subject, Art 9(2)), or none_required. (b) pdpl_breach_notice_content/3: whether a notice to the Bureau gives the Art 9(1) items a to f, naming the first item lacking. The unsure judgements (the breach and the two prejudice tests) are handed to the user as needs_legal_review; a missing key is named one at a time. Out of scope (named gaps, never guessed): the period, measures and requirements of the notices (left to the Executive Regulations, Art 28, not known to be issued); the Bureau's verification and penalties (Art 9(4), Art 26); commencement and scope (Arts 2, 3, 31); the controller's and processor's other duties (Arts 7, 8, 10 to 12, 20, 21); the rest of the Decree-Law; the Arabic text; the free-zone regimes (DIFC, ADGM).

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 202 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Citation records carry a label and a link to UAE Legislation portal (uaelegislation.gov.ae); no statute text is quoted and none is pinned in this folder (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. This folder reproduces no statute text; read the law at the linked source. See the repository `NOTICE`.
