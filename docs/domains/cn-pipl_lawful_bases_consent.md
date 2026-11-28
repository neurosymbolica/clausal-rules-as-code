# For ONE processing activity of a personal information handler, as on the day of that activity: what the pinned 2021 text of the Personal Information Protection Law of ...

`cn/pipl_lawful_bases_consent`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 223/223 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE processing activity of a personal information handler, as on the day of that activity: what the pinned 2021 text of the Personal Information Protection Law of the PRC requires on the lawful bases of processing (Art 13(1) items (1) to (7), one item relied on per question), the Art 13(2) exception to consent, the validity and renewal of consent (Art 14), a convenient way to withdraw consent (Art 15(1)), refusal of products or services over consent (Art 16), notice and its exceptions (Arts 17, 18), the conditions for processing sensitive personal information (Art 28), separate and written consent (Art 29), the added notice for sensitive information (Art 30) and minors under fourteen (Art 31). Each of ten queries answers one requirement on its own; no answer says whether the processing is lawful overall. Open-textured judgements (necessity, reasonable scope, full knowledge, voluntariness, explicitness, convenience, sensitivity, strictness) are stated by the caller and, when unsure, handed to a lawyer as needs_legal_review. Out of scope: territorial scope (Art 3) and who is a handler (Art 73 item (1)), decided in the sibling order pipl-cross-border-transfer; provision outside ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| cn-pipl-2021 | as pinned | 2026-11-13T01:31:57+00:00 | `2fab7c45c4079a2a...` |
| cn-pipl-2021 | as pinned | 2026-11-13T01:31:57+00:00 | `6b553f6bf6a8f0a0...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/cn/pipl_lawful_bases_consent){ .md-button }

## Provisions deferred, and what follows

??? info "territorial_scope_and_handler"

    **Why:** Article 3 (territorial scope) and Article 73 item (1) (the personal information handler) are formalised by the scope query of the sibling order pipl-cross-border-transfer, from the same pinned text; this order does not read them (Q17).

    **Consequence for a user:** Each answer of this order holds only where the scope query of pipl-cross-border-transfer gives in_scope.

??? info "entry_into_force"

    **Why:** Article 74 (in force from 1 November 2021) is read only through the caller's crisp key pinned_text_in_force_at_processing; no limb computes a date (Q1).

    **Consequence for a user:** A processing before 1 November 2021 is stated by the caller as pinned_text_in_force_at_processing false.

??? info "other_laws_on_sensitive_information"

    **Why:** Article 32 lets laws and administrative regulations that require a licence or impose other restrictions on processing sensitive personal information apply; those laws are not pinned (Q22).

    **Consequence for a user:** The answers never say whether a licence or another restriction applies to sensitive information.

??? info "laws_and_administrative_regulations_referred_to"

    **Why:** What those laws say is a crisp caller statement (other_case_prescribed_by_law, confidentiality_or_no_notice_prescribed_by_law, written_consent_prescribed_by_law) or part of the judgement notice_covers_listed_matters (Q3).

    **Consequence for a user:** The answers rely on the caller's statements; the order never checks another law.

??? info "pipl_articles_outside_the_pin"

    **Why:** Those articles are not pinned; the separate-consent rules among them are named as outside this order (Q19, Q17, Q7).

    **Consequence for a user:** The answers never apply those articles; provision outside the territory is answered by the sibling order pipl-cross-border-transfer.

??? info "later_amendments"

    **Why:** Whether a later amendment changed the pinned articles is not established (Q1).

    **Consequence for a user:** The caller states it through pinned_text_in_force_at_processing.

