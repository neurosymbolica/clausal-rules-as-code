# eu/ai_act/high_risk_requirements

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

Whether, on an assessment day, one of nine requirements of Chapter III, Section 2 of Regulation (EU) 2024/1689 (Art 9(1) risk management system, Art 10(1) and (6) data and data governance, Art 11(1) technical documentation, Art 12(1) record-keeping, Art 12(3) minimum logging for point 1(a) Annex III systems, Art 13(1) and (2) transparency, Art 14(1) human oversight, Art 14(5) separate verification by two persons, Art 15(1) accuracy, robustness and cybersecurity) applies to one AI system, read with Art 8(1), the dates of Art 113, third paragraph, point (c) and the transitional rules of Art 111(1) and (2); and whether one element must be in the technical documentation (Annex IV, Art 11(2)) or in the instructions for use (Art 13(3), Art 15(3)). Out of scope: whether the system MEETS a requirement (open words, deferred), the scope of the Regulation (Art 2), the high-risk classification (Art 6, Annexes I and III, the caller's facts), the provider's duties (Art 16), Art 4a and Annex X membership. Open-textured judgements (significant changes in design, intended use by public authorities) are handed to the user and referred to a lawyer.

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 223 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
