# uk/uk_pecr_breach_notification

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

UK law in force (drafter's reading, not a lawyer's). Regulation 5A(1) to (7) of the Privacy and Electronic Communications (EC Directive) Regulations 2003 (S.I. 2003/2426), in the legislation.gov.uk revised text valid from 30 September 2026, read with reg 5(1) (service provider) and the definitions in reg 2(1), and with Art 2(1) to (3) of Commission Regulation (EU) No 611/2013 as it has effect in the United Kingdom. Four questions are answered: which notifications of a personal data breach are due, to the Commission only or to the Commission and the subscriber or user (personal_data_breach_notification_status/3); whether the notification to the Commission was in time and in order, the caller giving the whole hours since awareness with a partial hour rounded up and this order comparing that number with 72 (breach_notification_verdict/4); whether that notification holds what reg 5A(4) asks (authority_notification_content_check/3); and whether the notification to the subscriber or user meets reg 5A(3) timing and reg 5A(5) content (subscriber_or_user_notification_check/3). Open-textured points (provider of a public electronic communications service, personal data breach, likely adverse ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 175 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
