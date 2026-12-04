# The method for setting the amount of an administrative fine under Article 83(1) to (6) of Regulation (EU) 2016/679 (GDPR), read with the EDPB Guidelines 04/2022 on the ...

`eu/data_protection/gdpr_fine_calculation`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 193/193 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The method for setting the amount of an administrative fine under Article 83(1) to (6) of Regulation (EU) 2016/679 (GDPR), read with the EDPB Guidelines 04/2022 on the calculation of administrative fines, version 2.1 (guidance of the European Data Protection Board, not law). Decided here: the legal maximum (tier by infringed provision under Art 83(4) to (6), the fixed amount or the percentage of the undertaking's turnover whichever is higher, and the maximum of the gravest infringement under Art 83(3)), the range of the starting amount for the caller's stated level of seriousness (Guidelines para 60), the optional turnover adjustment range (paras 65 and 66), whether a proposed amount stays within the legal maximum (para 113), and the direction the Guidelines state for each of twelve aggravating, mitigating and final-review factors (Art 83(1) and (2)(c) to (f), (h) to (k)). Every amount is an integer number of euro cents. Never decided: the fine itself, whether a fine may be imposed, the point inside a range, the weight of a circumstance, whether the infringer is an undertaking and what its turnover is, the level of seriousness, concurrence of offences, fixed amounts, fines on ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 02016R0679 | 2016-05-04 | 2026-10-29 | `6a2a99fb44e34eab...` |
| edpb-guidelines-04-2022-v2-1-adopted | as pinned | 2026-11-20 | `0290157a62a18b1d...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/data_protection/gdpr_fine_calculation){ .md-button }

## Provisions deferred, and what follows

??? info "art83_7_public_authorities"

    **Why:** Each Member State may lay down whether and to what extent administrative fines may be imposed on public authorities and bodies. That is Member State law, not pinned and not formalised here; the order has no key for a public authority (reading (14)). Quoted in sources for that reading only.

    **Consequence for a user:** For a public authority or body the caller must check the Member State rule itself; the order returns the Regulation's and the Guidelines' general method (Q14).

??? info "guidelines_chapter_1_introduction_scope_applicability"

    **Why:** Paragraphs 1 to 14: legal framework, objective, scope and applicability of the Guidelines. Paragraphs 4, 6, 9 and 10 are quoted in sources for readings (1) and (14) (what the Guidelines are; to whom they apply), but no limb decides who the infringer is: the order has no key for a public authority or a natural person not acting as an undertaking.

    **Consequence for a user:** The caller checks itself whether the Guidelines apply to the infringer (paragraphs 9 and 10; Q14) and how far they bind (Q1).

??? info "guidelines_fixed_amounts"

    **Why:** Paragraphs 18 to 20: a supervisory authority may decide that certain infringements are punished with a predetermined fixed amount, subject to national law. Which infringements and which amounts is each authority's decision and is not in the text.

    **Consequence for a user:** No answer says whether a fixed amount applies; the caller checks the practice of the supervisory authority concerned (Q2).

??? info "guidelines_concurrence_of_offences"

    **Why:** Paragraphs 30 to 37: concurrence of offences (specialty, subsidiarity, consumption), where one infringement precludes or subsumes another and the fine is calculated on the superseding infringement only. Not formalised; paragraph 31 is quoted for reading (4).

    **Consequence for a user:** The caller applies paragraphs 30 to 37 first and names only the superseding infringement in infringed_provisions (Q7).

