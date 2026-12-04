# Regulation (EU) 2016/679 (GDPR), Chapter V: given a transfer profile, may a transfer of personal data to a third country or an international organisation take place, and ...

`eu/data_protection/gdpr_chapter_v_transfers`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 198/198 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Regulation (EU) 2016/679 (GDPR), Chapter V: given a transfer profile, may a transfer of personal data to a third country or an international organisation take place, and on WHICH basis of the cascade -- Art 45(1) adequacy decision (an attested outside fact, Art 45(3)), then Art 46(1) appropriate safeguards (the user's judgement) or approved binding corporate rules (Art 46(2)(b) with Art 47(1), an attested outside fact), then the claimed Art 49(1) derogation (points (a) to (g) or the second subparagraph), with the Art 49(2) register limits, the Art 49(3) public-authority carve-out and the Art 49(4) recognition of the public interest. Open-textured judgements (necessity, important public interest, compelling legitimate interests, the adequacy of safeguards) are the user's and an unsure one is referred to a lawyer; an absent adequacy fact on which the answer turns is referred as an unresolved cross reference to Art 45(3). Onward transfers (Art 44) and third-country judgments or decisions (Art 48) are recorded only. Out of scope: the Art 6 lawful basis (sibling gdpr-art6-lawfulness), the content of binding corporate rules under Art 47(2) (sibling gdpr-binding-corporate-rules), the ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| CELEX 02016R0679 | 2016-05-04 | 2026-09-05 | `d394c2e970597f1e...` |
| CELEX 02016R0679 | 2016-05-04 | 2026-09-05 | `4c863c474020224f...` |
| CELEX 02016R0679 | 2016-05-04 | 2026-09-05 | `8ec2982c82aa6e6b...` |
| CELEX 02016R0679 | 2016-05-04 | 2026-09-05 | `ad2caffaf9909d27...` |
| CELEX 02016R0679 | 2016-05-04 | 2026-09-05 | `ba71e390dcb232b9...` |
| CELEX 02016R0679 | 2016-05-04 | 2026-09-05 | `ee6ad917aa8bffd4...` |
| CELEX 02016R0679 | 2016-05-04 | 2026-11-30 | `535682859c9b56c0...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/eu/data_protection/gdpr_chapter_v_transfers){ .md-button }

## Provisions deferred, and what follows

??? info "adequacy_decision_content"

    **Why:** Art 45(2) (what the Commission assesses), (4)-(7) (monitoring, repeal and consultation) and (9) (decisions under the former Directive): whether a given country is covered by a decision is the OUTSIDE FACT adequacy_decision_in_force, not derived here.

    **Consequence for a user:** the caller or the host states, with evidence, that a decision is in force; the order does not check the review, repeal or suspension machinery.

??? info "art_46_instrument_mechanics"

    **Why:** Art 46(2) points (a) and (c) to (f) and Art 46(3) (point (b), binding corporate rules, is read by stage two through the outside fact binding_corporate_rules_approved): which instrument supplies the appropriate safeguards (public-authority instrument, binding corporate rules, standard clauses, code of conduct, certification, authorised contractual clauses, administrative arrangements) arrives inside the judgement safeguard_in_place; the sub-conditions and authorisations are out of scope.

    **Consequence for a user:** The answer takes safeguard_in_place as given: the caller must check which Art 46(2) or (3) instrument applies and that its conditions and any authorisation are met itself.

??? info "art_46_consistency_and_transitional"

    **Why:** Art 46(4) (consistency mechanism) and (5) (transitional validity of older authorisations) are procedure and transition, not conditions scored here.

    **Consequence for a user:** The answer does not check the consistency mechanism or whether an older authorisation is still valid: the caller must check Art 46(4) and (5) itself before setting safeguard_in_place.

??? info "art_47_2_binding_corporate_rules_content"

    **Why:** Art 47(2) lists the content binding corporate rules must have (points (a) to (n)); it is formalised in the sibling order gdpr-binding-corporate-rules (binding_corporate_rules_content/3 and binding_corporate_rules_content_checklist/2). This order reads only the approval under Art 47(1), as the attested outside fact binding_corporate_rules_approved (amended 2026-11-18).

    **Consequence for a user:** The answer does not check the content of binding corporate rules under Art 47(2): it takes the approval under Art 47(1) as attested; the caller checks the content with the sibling order gdpr-binding-corporate-rules.

??? info "art_47_3_implementing_acts"

    **Why:** Art 47(3) concerns implementing acts on the format and procedures for the exchange of information on binding corporate rules; it does not change whether a transfer may take place.

    **Consequence for a user:** The answer does not apply Art 47(3).

??? info "art_49_5_and_6_limits_and_records"

    **Why:** Art 49(5) (Union or Member State law may limit transfers of specific categories where there is no adequacy decision) and Art 49(6) (the controller documents the assessment and safeguards) are a power and a record-keeping duty, not conditions scored here.

    **Consequence for a user:** the order does not check a national limit under Art 49(5). The caller must check any such limit, and document the assessment and safeguards under Art 49(6), itself.

??? info "art_96_previously_concluded_agreements"

    **Why:** Art 96 (quoted above; reading (8)): international agreements involving the transfer of personal data to third countries or international organisations which were concluded by Member States before 24 May 2016, and which comply with Union law as applicable before that date, remain in force until amended, replaced or revoked. No stage of the cascade reads it and no key stands for it; whether it should be formalised as an attested outside fact is Q13 (added 2026-11-30).

    **Consequence for a user:** This order does not apply Art 96: for a transfer that rests on an agreement concluded by a Member State before 24 May 2016 that complies with the Union law of that time, the answers of this order do not say the transfer is lawful by virtue of Art 96; the caller must treat that as outside the order and ask a lawyer.

??? info "art_47_1_approval_conditions"

    **Why:** Art 47(1) has the competent supervisory authority approve binding corporate rules that meet points (a) to (c). The order reads the approval as ONE attested outside fact, binding_corporate_rules_approved (reading (5), Q7), and never checks points (a) to (c); no citation key of the order names these units, so no clause can carry them.

    **Consequence for a user:** The answer takes the approval of binding corporate rules under Art 47(1) as attested by the caller or the host and does not check that the rules are legally binding, confer enforceable rights or meet Art 47(2); the caller must check that itself (content: sibling gdpr-binding-corporate-rules).

??? info "art_49_1_points_a_and_g_unit_keys"

    **Why:** Points (a) (explicit consent after being informed of the risks) and (g) (transfer from a public register) are applied by stage three through the crisp flags explicit_consent_obtained and the four register flags, under the marker keys eu_reg_2016_679_art_49_1_a and eu_reg_2016_679_art_49_1_g; no citation key of the order names these units, so the scoring run cannot count those clauses.

    **Consequence for a user:** The answer relies on the caller for the crisp facts: that consent was explicit and given after being informed of the risks, and that the register is public by law and its consultation conditions are fulfilled; the order does not check those facts itself.

??? info "art_49_2_to_4_limits_unit_keys"

    **Why:** Art 49(2) (register limits), Art 49(3) (public-authority carve-out of points (a) to (c) and the second subparagraph) and Art 49(4) (public interest recognised in law) are read by stage three (readings (3) and (4), Q10, Q11) under the marker keys eu_reg_2016_679_art_49_2, _3 and _4; no citation key of the order names these units, so the scoring run cannot count those clauses.

    **Consequence for a user:** The answer reads Art 49(2) only through register_not_entire and a present-false register_requester_condition_met, Art 49(3) only through a present-true public_authority_public_powers, and Art 49(4) only inside the judgement important_public_interest; the caller must state those facts and judgements on that reading.

