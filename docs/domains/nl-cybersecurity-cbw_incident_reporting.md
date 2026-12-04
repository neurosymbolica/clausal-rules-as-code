# Reporting of significant incidents under the Dutch Cyberbeveiligingswet (Cbw, Staatsblad 2026, 187; the transposition of Directive (EU) 2022/2555) and the ...

`nl/cybersecurity/cbw_incident_reporting`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 274/274 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

Reporting of significant incidents under the Dutch Cyberbeveiligingswet (Cbw, Staatsblad 2026, 187; the transposition of Directive (EU) 2022/2555) and the Cyberbeveiligingsbesluit (Staatsblad 2026, 189), in force from 15 August 2026, for ONE entity and ONE event (or ONE significant cyber threat). Decided here: whether the event is a significant incident (Cbw Art 25(2) with Art 1); whether the entity must report it and, if not, on which ground (Art 25(1) with Arts 4 to 7, 31 and 32); which reports are due, with which limit and to which recipient roles (Arts 26 to 29 and 95(2), Besluit Arts 2 and 25); what each report contains (Arts 26(2), 27(1), 28, 29, Besluit Art 24); whether an early warning or notification came in time (Arts 26(1), 27(1), 27(2)); the end of a one-month period and whether it was met (Art 29); the duties to inform the recipients of services (Art 30 with Art 38); and to whom a voluntary notification may go (Art 33(1)). Out of scope (caller key, deferred or referred to a lawyer): how an entity gets its class (the sector tables of Bijlage 1 and 2), the establishment rules of Art 4, significance criteria and sector-specific Union acts that are not pinned (attested ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| nl-cbesluit-2026 | as pinned | 2026-11-29 | `f546ba3277197b6a...` |
| nl-cbw-2026 | as pinned | 2026-11-29 | `b604872359e23be0...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/nl/cybersecurity/cbw_incident_reporting){ .md-button }

## Provisions deferred, and what follows

??? info "definitions_of_article_1_not_used"

    **Why:** The definitions of Cbw Art 1 other than those cited (essentiële entiteit, belangrijke entiteit, bevoegde autoriteit, bijna-incident, CSIRT, cyberdreiging, incident, significant incident, significante cyberdreiging, verlener van vertrouwensdiensten and vertrouwensdienst) define terms no limb of this order reads: among them the kinds of entity of Art 4(3), which the caller's key within_dutch_scope_under_article_4 carries (reading (4)), and Onze Minister, the Minister of Justice and Security, who is named in reading (9).

    **Consequence for a user:** No answer decides whether an entity is one of the defined kinds; the caller's keys carry it.

??? info "purpose_and_implementing_rules"

    **Why:** Cbw Art 2 (the purpose and scope of the Act as a whole) and Art 3 (rules to implement the NIS2 Directive by general administrative order, not pinned) state no rule this order applies to a report.

    **Consequence for a user:** None for an entity caller beyond the scope keys of reading (4).

??? info "who_is_an_essential_or_important_entity"

    **Why:** Cbw Arts 8 to 13 decide which entities are essential or important (by the sector tables of Bijlage 1 and 2, which are not pinned, by size under Recommendation 2003/361/EC, and by ministerial designation). The class is the caller's key entity_class (reading (2)); this order does not apply these articles.

    **Consequence for a user:** Every answer follows the class the caller gives.

??? info "central_contact_point_competent_authorities_and_csirt_tasks"

    **Why:** Cbw Art 14 (the central contact point), Art 15 with its table of competent authorities by sector and subsector (row and cell units art15-p1-t1-*) and paragraphs 2 to 6, Art 16(2) to (7) (the CSIRT's tasks), Art 17 (coordinated vulnerability disclosure), Art 18 (cyber crisis management), Arts 19 and 20 (the national strategy and crisis plan). The order names the recipients of a report as the roles csirt and competent_authority and does not name which minister is the competent authority for the entity's sector (reading (9), open question (Q9)).

    **Consequence for a user:** No answer names the body that fills a recipient role.

??? info "risk_management_and_governance_duties"

    **Why:** Cbw Arts 21, 21a, 22, 23 and 24 (risk-management measures, ministerial rules on them, their sector-specific equivalents and exemptions, and the duties of the management body) are duties outside incident reporting.

    **Consequence for a user:** No answer says whether an entity has taken adequate measures.

??? info "voluntary_reports_processing_and_vulnerability_reports"

    **Why:** Cbw Art 33(2) and (3) (the CSIRT processes voluntary notifications and may forward them) bind the CSIRT; Art 34 concerns voluntary reports of vulnerabilities to the coordinator, not incidents.

    **Consequence for a user:** voluntary_report_possible names where a voluntary notification may go; what the CSIRT does with it is not answered.

??? info "rules_on_reports_not_pinned"

    **Why:** Cbw Art 35 and Besluit Art 26 allow rules (by or under general administrative order; by ministerial regulation) elaborating Arts 26 to 30, 33 and 34, among them the data each report must consist of and the manner of reporting. Such rules are not pinned (see also the row rules_under_article_35_and_besluit_article_26); the order quotes these two units and reads no rule from them (readings (8) and (12), open question (Q7)).

    **Consequence for a user:** The lists of report_content and the limits of incident_reporting_steps are those of the pinned text only.

??? info "rules_under_article_35_and_besluit_article_26"

    **Why:** A limit for the interim report of Art 28, or further data or manners of reporting, set by a regulation under Cbw Art 35 or Besluit Art 26: not pinned and not read. The interim report carries the LIMIT no_limit_stated_in_pinned_text (reading (8)); naming what such a regulation decides is all this order does.

    **Consequence for a user:** If such a rule sets a limit or an item, the answers do not reflect it.

??? info "registration_information_cooperation_and_data"

    **Why:** Cbw Arts 42 to 67 (jurisdiction of other Member States for certain entities, the national register and the information entities must give for it, the Enisa register, domain name registration data, cooperation of the authorities, and the processing of data). Some are duties of entities, but none concerns reporting an incident.

    **Consequence for a user:** No answer says whether an entity is registered or has given the registration information.

??? info "supervision_and_enforcement"

    **Why:** Cbw Arts 68 to 93: supervision and enforcement, among them the administrative fines of Arts 80 and 87. Enforcement is outside this order's scope; Arts 25 to 29 state no consequence of their own (reading (20)).

    **Consequence for a user:** No answer says whether a fine or a supervisory measure follows a missed limit.

??? info "evaluation_and_transitional_rules"

    **Why:** Cbw Art 94 (evaluation report), Art 95(1) with its points (decisions taken under the Wbni stay under the old law), Arts 96 to 98 (other transitional rules). Art 95(2) is cited (reading (16)).

    **Consequence for a user:** No answer applies the old law to a decision taken under the Wbni.

??? info "amendments_repeal_and_entry_into_force"

    **Why:** Cbw Arts 99 to 105 amend other acts (including the wijzig-artikel units of Arts 101 to 103b and 105), Art 104 makes later amendments of the NIS2 Directive count for the references to it, and Art 106 repeals the Wbni (read only as the moment of Art 95(2), reading (16)). Art 107 is cited for the in-force presupposition (reading (18)).

    **Consequence for a user:** None for a caller beyond reading (16) and reading (18).

??? info "besluit_csirt_coordinator_and_csirt_requirements"

    **Why:** Besluit Art 2(2) (another CSIRT may be designated by a regulation that is not pinned; quoted for reading (9)), Art 2(3) (the coordinator for vulnerability disclosure) and Art 3 (requirements for CSIRTs).

    **Consequence for a user:** RECIPIENTS names the role csirt, never the body designated by a regulation under Art 2(2).

??? info "besluit_measures_and_training"

    **Why:** Besluit Art 1 (the definition of Implementing Regulation (EU) 2024/2690), Art 4 (Besluit Arts 6 to 18 do not apply to the entities named there, in view of that Implementing Regulation; Art 4 concerns the measures, not incident reporting) and Arts 5 to 22 (risk-management measures, ministerial rules on them, and the training of management bodies).

    **Consequence for a user:** No answer concerns risk-management measures or training.

??? info "besluit_significance_criteria_follow_up"

    **Why:** Besluit Art 23(3) (the Minister concerned evaluates the criteria at least every four years) and Art 23(4) (the entities keep a decision setting criteria for them confidential). The criteria themselves reach the answers only through the outside fact significance_criteria_not_pinned_apply (reading (7)).

    **Consequence for a user:** No answer says whether an entity has kept such a decision confidential.

??? info "besluit_registration_authorities_and_data"

    **Why:** Besluit Art 27 (further registration information), Art 28 (designation of authorities under Cbw Art 51(2)(i)) and Art 29 (personal data processed by the central contact point).

    **Consequence for a user:** None for an incident report.

??? info "besluit_amendments_of_other_decrees"

    **Why:** Besluit Art 30 inserts into the Besluit EU-verordeningen Wft a rule that banks, trading venues, central securities depositories and central counterparties also send the ICT-incident reports and voluntary notifications of Article 19 of Regulation (EU) 2022/2554 to the CSIRT designated under Cbw Art 16(1) for banking and financial-market infrastructure: a duty under that Regulation, not under Cbw Arts 25 to 29. Besluit Arts 31 to 33 amend other decrees (electronic communications continuity, telecommunications security, drinking water) and Art 34 withdraws the Besluit beveiliging netwerk- en informatiesystemen.

    **Consequence for a user:** No answer states a reporting duty under Regulation (EU) 2022/2554 or under the amended decrees.

??? info "establishment_rules_of_article_4"

    **Why:** Cbw Art 4 is PARTLY formalised: it is cited for the key within_dutch_scope_under_article_4, which the caller sets by applying the establishment, main-establishment and representative rules of paragraphs 1 to 5 (reading (4)). The order does not apply those rules itself.

    **Consequence for a user:** No answer decides where an entity is established or has its main establishment.

??? info "significance_criteria_not_pinned"

    **Why:** Criteria set by or under general administrative order under Cbw Art 25(3) and (4) and Besluit Art 23(1) and (2), and the implementing acts under Article 23(11) of the NIS2 Directive (among them Implementing Regulation (EU) 2024/2690): not pinned and not read. They reach the answers only through the attested outside fact significance_criteria_not_pinned_apply (reading (7)).

    **Consequence for a user:** With the outside fact attested true or absent where it matters, the answer is a referral to a lawyer.

??? info "sector_specific_union_acts_not_pinned"

    **Why:** The sector-specific legal acts of the European Union of Cbw Art 31 and Regulation (EU) 2022/2554 (Art 2(4), read by Cbw Art 7): not pinned and not read. They reach the answers only through the outside fact equivalent_sector_specific_union_reporting_act and the key excluded_from_regulation_2022_2554_by_article_2_4 (reading (4)).

    **Consequence for a user:** The caller's statement is followed and never checked.

??? info "general_rule_on_time_limits"

    **Why:** The Algemene termijnenwet (the Dutch general act on time limits that end on a Saturday, a Sunday or a public holiday): not pinned and not read. The one-month limits are counted as reading (13) states and no shift is applied (open question (Q3)).

    **Consequence for a user:** The caller checks whether the end of a one-month limit moves under that act.

??? info "old_network_and_information_systems_act"

    **Why:** The Wet beveiliging netwerk- en informatiesystemen (Wbni), Arts 10 and 13, named by Cbw Art 95(2): not pinned and not read. Whether a notification under them was made is the caller's key wbni_notification_made_before_article_106 (reading (16)).

    **Consequence for a user:** The caller decides whether a Wbni notification was made about the incident.

