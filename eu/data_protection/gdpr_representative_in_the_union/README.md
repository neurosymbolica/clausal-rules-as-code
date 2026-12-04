# eu/data_protection/gdpr_representative_in_the_union

> **Disclaimer.** These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

## Scope

Drafter's reading, not a lawyer's; not lawyer-reviewed; not legal advice. What Article 27(3), (4) and (5) of Regulation (EU) 2016/679 (GDPR) state about the representative in the Union of one controller or processor not established in the Union, as rules over facts the caller states. Three queries: representative_establishment_check/3 (Art 27(3): is the representative established in one of the Member States where the data subjects are), representative_mandate_check/3 (Art 27(4): does the mandate let supervisory authorities and data subjects address the representative on all issues related to processing) and representative_addressable_by/3 (Art 27(4): does the paragraph name this addresser on this issue). Every final answer reached after a designated representative carries legal_action_not_barred (Art 27(5)); the answers reached before it carry article_27_5_not_reached. Whether a representative must be designated (Art 27(1) and (2)) is decided in gdpr-territorial-material-scope and taken here as the stated key representative_requirement. Out of scope: the competence or adequacy of a representative, any role in breach notification (Arts 33 and 34), records of processing (Art 30), ...

## Where the open questions are

- `manifest.yaml`: `deferred_set` and `excluded_set` list the provisions deliberately not implemented, with the reason and the consequence for a user; `operative_readings` (where present) records readings of ambiguous text.
- `SIGNATURE.md`: the inputs the domain expects, the answers it gives, and the readings it takes.
- Answers that turn on an unsettled reading are returned as a referral for legal review rather than as a definite answer.

## What was checked

- 211 tests, passing on Clausal Prolog, Scryer Prolog and Trealla Prolog (see the repository README).
- Every citation record quotes its statute word for word against the pinned text under `sources/` (`_tools/check_citations.py`).
- This domain has no provision-tracking ledger (`provisions.yaml`): the share of the statute it covers has not been accounted unit by unit.

Licence: EUPL-1.2. The statute text under `sources/` is not an official version of the law; see the repository `NOTICE`.
