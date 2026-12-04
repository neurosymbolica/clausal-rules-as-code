# For ONE entity and ONE event, under D.Lgs. 4 settembre 2024, n. 138 (the Italian transposition of Directive (EU) 2022/2555), testo vigente al 29 novembre 2026: whether ...

`it/cybersecurity/nis2_decree_incident_notification`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 296/296 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For ONE entity and ONE event, under D.Lgs. 4 settembre 2024, n. 138 (the Italian transposition of Directive (EU) 2022/2555), testo vigente al 29 novembre 2026: whether the incident is significant (art. 25, comma 4, art. 2, comma 1, lettera t)); whether it must be notified to CSIRT Italia and, if not, on which ground (art. 25, comma 1, with art. 3, commi 14 e 15, art. 4, commi 3-6, art. 5, comma 1, art. 6, art. 32, comma 3, art. 33, comma 1, lettere b) e c), art. 41, comma 1, art. 42, comma 1, lettera c)); which steps are due, with which limit and content (art. 25, commi 2, 5 e 6); whether a step came within its hours and without undue delay; when the one-month limits end and whether a report met them (art. 25, comma 5, lettere d) ed e)); what the entity must tell the recipients of its services (art. 25, commi 9 e 10); under which lettera of art. 38, comma 9 a missed notification falls (art. 38, commi 8, lettera a), 9 e 14); and whether a voluntary notification is provided for (art. 26, comma 1). Out of scope and handed to the caller or a lawyer: how an entity gets its class (Allegati I and II not pinned), the date from which the duty binds an entity and the determinations of the ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| it-dlgs-138-2024-allegato-iii | as pinned | 2026-11-29 | `f764aef09df88e73...` |
| it-dlgs-138-2024-allegato-iv | as pinned | 2026-11-29 | `51d80323d75b21ba...` |
| it-dlgs-138-2024 | as pinned | 2026-11-29 | `de3627fa5f9f18d6...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/it/cybersecurity/nis2_decree_incident_notification){ .md-button }

## Provisions deferred, and what follows

??? info "definitions_of_article_2_not_used"

    **Why:** The definitions of Art 2(1) other than points (b), (d), (i), (t), (u), (bb), (cc), (qq) and (tt) define terms no limb of this order reads (among them the sectors, services and types of entity that decide whether and how an entity falls within the decree, which the caller's key entity_class carries, reading (3)).

    **Consequence for a user:** No answer decides whether an entity is one of the defined kinds; the caller's keys carry it.

??? info "how_an_entity_falls_within_the_decree_and_gets_its_class"

    **Why:** Art 3(2) to (13) (size ceilings, entities regardless of size, public administrations, Annex IV entities, identified entities, related enterprises, the safeguard clause, the identification by the authority), Art 4(1), (2), (7) and (8) and Art 5(2) to (5) (main establishment, representative) decide whether an entity falls within the decree, of which class and under which jurisdiction. They are not formalised: the caller states the result in entity_class, under_italian_jurisdiction and excluded_by_article_4 (reading (3), reading (4), reading (5), open question (Q14)).

    **Consequence for a user:** The answers follow the class, the jurisdiction and the Article 4 statement as the caller gives them.

??? info "registration_listing_and_other_duties_of_the_entity"

    **Why:** Art 7(1) and (4) to (7) (registration on the digital platform and the information to give), Art 17 (voluntary information sharing), Art 23 (duties of the management bodies), Art 24 (risk-management measures), Art 27 and 28 (certification schemes and standards), Art 29 (domain name registration data) and Art 30 (the yearly listing of activities and services) are duties or permissions of the entity other than incident notification. Art 7(2) and (3) are read only for the list and the communication that the class and the application fact rest on (reading (3), reading (9)).

    **Consequence for a user:** No answer says whether an entity complies with these duties.

??? info "other_paragraphs_of_article_25"

    **Why:** Art 25(3) (the notification does not expose the notifying entity to increased liability), (7) and (8) (the answer, guidance and support of CSIRT Italia), (11) (the Agency may inform the public) and (12) (the Agency adopts technical means and procedures to simplify notifications) state no step, limit or content of the entity's notification; no limb reads them.

    **Consequence for a user:** No answer says what liability follows from a notification or what CSIRT Italia or the Agency must do.

??? info "no_further_obligations_from_a_voluntary_notification"

    **Why:** Art 26(3) (a voluntary notification imposes no obligation the notifying entity would not have had without it, without prejudice to criminal investigation) limits what may follow from a voluntary notification; no limb reads it (reading (23)).

    **Consequence for a user:** No answer says what follows from a voluntary notification.

??? info "other_powers_of_the_authority_under_articles_31_and_32"

    **Why:** Art 31(5) (recommendations), (6) (sectoral tables), (7) (communications with the authority go primarily through the digital platform) and Art 32(4) (the designation of a representative does not affect the obligations) are not read; Art 31(1) to (4) and Art 32(1) and (2) reach the answers only through the outside fact acn_terms_under_article_31_differ (reading (10)).

    **Consequence for a user:** No answer says through which channel a communication with the authority is made.

??? info "other_points_of_article_33"

    **Why:** Art 33(1)(a) (the obligations of Decree-Law 105/2019 count as at least equivalent to those of this decree) and (d) (information on perimeter entities may be excluded from the communications of Article 22) are not read; points (b) and (c) are read through their keys (reading (8)).

    **Consequence for a user:** No answer compares the obligations of Decree-Law 105/2019 with those of this decree.

??? info "other_paragraphs_of_article_38"

    **Why:** Art 38(1) to (7), (10) to (13), (15) and (16) (the exercise of the sanctioning power, the criteria for amounts, suspension of certificates, personal responsibility of natural persons, the sanctions for other infringements, repetition and its increase, late registration, the tools for settling proceedings, the use of the proceeds) are not formalised: missed_notification_consequence reads only Art 38(8)(a), (9) for which of its lettere applies, and (14) (reading (22)). The amounts, percentages and minima of Art 38(9) are quoted but not formalised.

    **Consequence for a user:** No answer states an amount, an increase or a person's liability.

??? info "annex_iii_categories_and_annex_iv_types"

    **Why:** Allegato III (the categories of public administrations) and Allegato IV (further types of entity) are pinned but not formalised: whether the entity is a public administration of Allegato III, or an entity of Allegato IV point 1 publicly owned or controlled or of point 4 identified under Art 40(4), is the caller's key public_administration_or_annex_iv_entity (reading (22)); every other use of the annexes is carried by entity_class (reading (3)).

    **Consequence for a user:** No answer decides whether an entity belongs to a category of Allegato III or a type of Allegato IV.

??? info "rest_of_article_38_8_a"

    **Why:** Art 38(8)(a) is PARTLY formalised: read for the failure to comply with the incident notification obligations of Art 25 (reading (22)). Not formalised: the failure to comply with Article 23 and with the risk-management obligations of Article 24, which the same point names.

    **Consequence for a user:** No answer concerns Articles 23 and 24.

??? info "amounts_of_article_38_9"

    **Why:** Art 38(9)(a) to (d) are PARTLY formalised: read only for which lettera applies to the entity, named by a band atom (reading (22)). Not formalised: the maximum amounts, the turnover percentages, the minima and the reduction by one third.

    **Consequence for a user:** No answer states an amount of a sanction.

??? info "acn_determinations_on_article_25"

    **Why:** These determinations decide two things this order does not decide: from when the Art 25 obligations bind an entity listed and informed under Art 7(3) (the start, and any graduated timing), and whether time limits, modalities, specifications, suspensions or non-application set for the entity differ from Art 25's own text. Both reach the answers only through the two attested outside facts (reading (9), reading (10)).

    **Consequence for a user:** With either outside fact absent where it matters, or the second attested true, the answer is a referral to a lawyer.

