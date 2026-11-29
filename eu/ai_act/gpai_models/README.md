# eu/ai_act/gpai_models

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE general-purpose AI model and the provider the caller names, under Regulation (EU) 2024/1689 (AI Act), consolidated text 02024R1689-20260727: (1) whether on a day the model is a general-purpose AI model with systemic risk (Art 3(63), Art 51(1) and (2), Art 52(2) to (4), Art 113(b)); (2) whether the provider's notification to the Commission under Art 52(1) came within the two-week outer limit (Art 52(1), Art 111(3), Art 113(b)); (3) whether one of ten provider obligations of Arts 53(1)(a) to (d), 53(3), 54(1) and (2) and 55(1)(a) to (d) applies on a day, with the open-source exceptions of Art 53(2) and Art 54(6) and the transitional period of Art 111(3); (4) the minimum elements Annex XI and Annex XII list for the technical documentation and the information to downstream providers. Out of scope (caller or lawyer): the scope of the Regulation (Art 2), who the provider is and when the model is placed on the market, the content of each duty and how compliance is shown (codes of practice, harmonised standards, Art 53(4), Art 55(2), Art 56), the words 'without delay' and the content of the notification, delegated acts amending thresholds or Annexes, the criteria of Annex XIII, ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 286 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
