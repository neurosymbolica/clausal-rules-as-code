# Conditions the Personal Information Protection Law of the PRC (2021 adoption text, formalised from the Chinese text) sets for ONE provision (actual or planned) of ...

`cn/pipl_cross_border_transfer`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 240/240 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Conditions the Personal Information Protection Law of the PRC (2021 adoption text, formalised from the Chinese text) sets for ONE provision (actual or planned) of personal information by the caller to a recipient outside the territory of the PRC. Seven separate queries, each answering one requirement: pipl_cross_border_scope (Art 3 territorial scope and Art 73 item (1), the personal information handler); transfer_condition (Art 38(1) items (1) to (4), Art 38(2) treaty route, Art 40 second sentence: in the Article 40 case only the security assessment or a dispensation meets the condition); localisation_duty (Art 40 first sentence, storage within the territory); notice_and_separate_consent (Art 39); recipient_protection_measures (Art 38(3)); foreign_authority_provision (Art 41 second sentence, approval of the competent authorities); and restriction_list_status (Art 42). Every query first reads whether the pinned 2021 text is the text in force on the day of the provision. Open-textured judgements (handler status, the Art 3(2) purposes, the Art 39 notice and separate consent, the Art 38(3) necessary measures) are handed to a lawyer as needs_legal_review; no crisp test is invented. Out ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| cn-pipl-2021 | as pinned | 2026-11-13T01:31:57+00:00 | `6651fa3524fa4922...` |
| cn-pipl-2021 | as pinned | 2026-11-13T01:31:57+00:00 | `d2b0228858e01170...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/cn/pipl_cross_border_transfer){ .md-button }

## Provisions deferred, and what follows

??? info "security_assessment_and_dispensations"

    **Why:** Whether the assessment was passed or dispensed with is a crisp caller statement (security_assessment_passed, security_assessment_dispensed_with; Q6).

    **Consequence for a user:** The answers rely on the caller's statement; the order never checks an assessment.

??? info "protection_certification_rules"

    **Why:** Whether certification was obtained is a crisp caller statement (protection_certification_obtained; Q6).

    **Consequence for a user:** The answers rely on the caller's statement.

??? info "standard_contract"

    **Why:** Whether the standard contract was concluded is a crisp caller statement (standard_contract_concluded; Q6).

    **Consequence for a user:** The answers never check a contract against the standard contract.

??? info "other_prescribed_conditions_and_quantity"

    **Why:** Whether another prescribed condition is met and whether the quantity is reached are crisp caller statements (other_prescribed_condition_met, reaches_prescribed_quantity; Q6).

    **Consequence for a user:** The answers rely on the caller's statements; the order holds no threshold.

??? info "critical_information_infrastructure_designation"

    **Why:** Whether the caller is a critical information infrastructure operator is a crisp caller statement (critical_information_infrastructure_operator; Q6).

    **Consequence for a user:** The answers rely on the caller's statement.

??? info "pipl_articles_outside_the_pin"

    **Why:** The definition of personal information, the lawful bases other than consent, entrusted processing and the in-force article are not pinned (Q1, Q5, Q8).

    **Consequence for a user:** The answers rely on the caller's statements about these points (pinned_text_in_force_at_provision, decides_purposes_and_means).

??? info "later_amendments"

    **Why:** Whether a later amendment changed the pinned articles is not established (Q1).

    **Consequence for a user:** The caller states it through pinned_text_in_force_at_provision.

