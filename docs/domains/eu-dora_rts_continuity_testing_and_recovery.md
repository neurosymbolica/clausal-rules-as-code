# For ONE financial entity presupposed to be within the scope of DORA, the duties of Commission Delegated Regulation (EU) 2024/1774 Article 25 (testing of the ICT business ...

`eu/dora_rts_continuity_testing_and_recovery`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 156/156 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE financial entity presupposed to be within the scope of DORA, the duties of Commission Delegated Regulation (EU) 2024/1774 Article 25 (testing of the ICT business continuity plans, paragraphs 1 to 5) and Article 26 (ICT response and recovery plans, paragraphs 1 to 4), gated by Regulation (EU) 2022/2554 Article 16(1), first subparagraph (Articles 5 to 15 of DORA do not apply to the entities it lists, answered simplified_framework_entity). Three queries: which of the twenty-three duties apply (required), whether all of them are performed (complete or incomplete), and which are outstanding. Each duty is a caller judgement (true, false or unsure); an unsure judgement that decides goes to a lawyer (needs_legal_review, open_textured). Out of scope: whether the entity is a financial entity in scope of DORA, who the Article 16(1) entities are and their simplified ICT risk management framework (DORA Art 16(1) second subparagraph, (2), (3); RTS Art 28 to 41), DORA Articles 11 and 14, RTS Articles 1 to 24 and 27, and every date.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 32022R2554 | as pinned | 2026-11-20 | `a4af16b4c89bc0d4...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `c22db6d15b84f1d5...` |
| CELEX 32024R1774 | as pinned | 2026-11-20 | `74095fde47a6e5fb...` |
| CELEX 32024R1774 | as pinned | 2026-11-25 | `fa02972d7e2dc22d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/dora_rts_continuity_testing_and_recovery){ .md-button }

## Provisions deferred, and what follows

??? info "simplified_framework_duties"

    **Why:** Art 16(1), first subparagraph, of DORA (Articles 5 to 15 do not apply to the entities it lists) is formalised as the gate of every query (reading (2)). Not formalised: who those entities are, which the caller states, and the lead words of the second subparagraph, which introduce the duties of the simplified ICT risk management framework; those are not formalised in this order.

    **Consequence for a user:** simplified_framework_entity says only that Articles 25 and 26 of the RTS do not apply; it gives none of the duties the entity has instead.

??? info "simplified_framework_duty_list"

    **Why:** Art 16(1), second subparagraph, points (a) to (h), of DORA list the duties of the simplified ICT risk management framework, among them business continuity plans (point (f)) and their testing (point (g)), and Art 16(2) requires that framework to be documented and reviewed. They bind only the entities of Article 16(1), for which every query answers simplified_framework_entity.

    **Consequence for a user:** The order does not check the simplified framework.

??? info "rts_art_28_whom_it_names"

    **Why:** Art 28(1) of the RTS is quoted and read only for whom it names, 'The financial entities referred to in Article 16(1) of Regulation (EU) 2022/2554' (reading (2)). Not formalised: its duty to have in place an internal governance and control framework.

    **Consequence for a user:** simplified_framework_entity gives none of the duties of Art 28(1).

??? info "rts_art_28_further_duties"

    **Why:** Art 28(2) to (6) of the RTS are about 'the financial entities referred to in paragraph 1', those Art 28(1) names. They bind only those entities, for which every query answers simplified_framework_entity; no limb reads them.

    **Consequence for a user:** The order does not check Art 28(2) to (6).

