# eu/dora_rts_incident_policy_and_detection

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

The duties of ONE financial entity under Articles 22 (the ICT-related incident management policy) and 23(1) to (6) (detection of anomalous activities and the criteria for ICT-related incident detection and response) of Commission Delegated Regulation (EU) 2024/1774 (the RTS), gated by Regulation (EU) 2022/2554 (DORA) Article 16(1), first subparagraph (Articles 5 to 15 do not apply to the entities it lists). Three questions: which of the seventeen duties apply (rts_incident_policy_and_detection_duties_required), whether all are performed (rts_incident_policy_and_detection_duties_complete) and which are outstanding (rts_incident_policy_and_detection_duties_outstanding). Each duty is a caller judgement true, false or unsure; an unsure judgement is handed to a lawyer (needs_legal_review, open_textured), never replaced by a crisp test. Out of scope: whether the entity is a financial entity within the scope of DORA (presupposed), who the entities of DORA Art 16(1) are and their simplified ICT risk management framework (DORA Art 16(1) second subparagraph, (2), (3); RTS Art 28), proportionality (DORA Art 4, RTS Art 1: read as removing no duty), the provisions Articles 22 and 23 name (DORA ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 184 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
