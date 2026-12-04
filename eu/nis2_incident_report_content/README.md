# eu/nis2_incident_report_content

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

What each reporting step of Article 23(4) of Directive (EU) 2022/2555 (NIS 2) must contain and to whom the steps go, read from the pinned text of Article 23 (32022L2555, original OJ text). Four questions are answered for one significant incident of one essential or important entity: report_content_requirement (whether and how Art 23 names a content item for a step: required, required where applicable, required where available, or not named), report_content_items (every item named for a step, in a fixed order), report_recipient (the CSIRT or, where the Member State so provides, the competent authority, as a role only) and onward_transmission_duties (the duties the Member State ensures under the fifth and sixth sentences of Art 23(1); an unsure cross-border or cross-sectoral judgement is referred to a lawyer). Out of scope and handed to the caller or a sibling domain: any clock or time limit of a step, whether the incident is significant (Art 23(3)), whether the entity is essential or important, which Member State or body is meant, whether a report as written gives the information right, Art 23(2), Art 23(5) to (10), implementing acts under Art 23(11) and national transposing law.

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 195 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
