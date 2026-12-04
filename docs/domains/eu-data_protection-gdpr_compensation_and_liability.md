# Whether the party a claim for compensation is made against (the caller, stated as the controller or the processor of one processing, one claim at a time) is liable for ...

`eu/data_protection/gdpr_compensation_and_liability`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 204/204 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Whether the party a claim for compensation is made against (the caller, stated as the controller or the processor of one processing, one claim at a time) is liable for the damage under Regulation (EU) 2016/679 Article 82(1) to (3): the three conditions of Art 82(1) (damage, an infringement of the Regulation, the causal link) taken as the caller's tri-state judgements and never tested; the controller and processor limbs of Art 82(2) read from the caller's crisp statements; and the exemption of Art 82(3) read from an attested outside fact that is copied, never judged. Out of scope: the amount of compensation, joint liability for the entire damage and recourse (Art 82(4) and (5), deferred), the competent court (Art 82(6) and Art 79), fines and penalties (Arts 83 and 84), who is a controller or a processor (Art 4(7) and (8)) and which obligations are directed to processors (Art 28). Open-textured judgements and the sufficiency of the proof of non-responsibility are handed to the user or a lawyer.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 02016R0679 | 2016-05-04 | 2026-11-12 | `1c7185b3977928ee...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/data_protection/gdpr_compensation_and_liability){ .md-button }

## Provisions deferred, and what follows

??? info "joint_liability_for_the_entire_damage"

    **Why:** Art 82(4) makes each controller or processor involved in the same processing liable for the entire damage where they are responsible under paragraphs 2 and 3. The order answers for ONE party; it does not model several parties or the entire-damage rule (Q6).

    **Consequence for a user:** liable_for_damage never says that the caller is liable for the entire damage or only for a part of it.

??? info "recourse_between_those_involved"

    **Why:** Art 82(5) entitles a party that has paid full compensation to claim back from the others the part corresponding to their part of responsibility. It is a claim between parties after payment and no limb of this order reads it.

    **Consequence for a user:** The answers never say whether or how much a party may claim back.

