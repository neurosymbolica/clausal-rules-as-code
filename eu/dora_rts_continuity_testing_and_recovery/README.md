# eu/dora_rts_continuity_testing_and_recovery

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

For ONE financial entity presupposed to be within the scope of DORA, the duties of Commission Delegated Regulation (EU) 2024/1774 Article 25 (testing of the ICT business continuity plans, paragraphs 1 to 5) and Article 26 (ICT response and recovery plans, paragraphs 1 to 4), gated by Regulation (EU) 2022/2554 Article 16(1), first subparagraph (Articles 5 to 15 of DORA do not apply to the entities it lists, answered simplified_framework_entity). Three queries: which of the twenty-three duties apply (required), whether all of them are performed (complete or incomplete), and which are outstanding. Each duty is a caller judgement (true, false or unsure); an unsure judgement that decides goes to a lawyer (needs_legal_review, open_textured). Out of scope: whether the entity is a financial entity in scope of DORA, who the Article 16(1) entities are and their simplified ICT risk management framework (DORA Art 16(1) second subparagraph, (2), (3); RTS Art 28 to 41), DORA Articles 11 and 14, RTS Articles 1 to 24 and 27, and every date.

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 156 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
