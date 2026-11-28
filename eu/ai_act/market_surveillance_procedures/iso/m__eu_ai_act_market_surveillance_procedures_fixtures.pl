% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_subject/1, market_surveillance_procedures_profile_for/2, market_surveillance_procedures_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [decide_market_surveillance_procedures/2]).

subject_case(risk_before_the_general_date, risk_procedure_status, [date(2026, 8, 1)]).
subject_case(risk_on_the_general_date_without_reason, risk_procedure_status, [date(2026, 8, 2)]).
subject_case(risk_evaluation_required, risk_procedure_status, [date(2026, 9, 1)]).
subject_case(risk_corrective_action, risk_procedure_status, [date(2026, 9, 1)]).
subject_case(risk_provisional_measures, risk_procedure_status, [date(2026, 9, 1)]).
subject_case(risk_missing_judgement, risk_procedure_status, [date(2026, 8, 2)]).
subject_case(risk_absent_outside_fact, risk_procedure_status, [date(2027, 1, 1)]).
subject_case(risk_unsure_judgement, risk_procedure_status, [date(2027, 1, 1)]).
subject_case(risk_unknown_key, risk_procedure_status, [date(2027, 1, 1)]).
subject_case(risk_impossible_date, risk_procedure_status, [date(2027, 2, 29)]).
subject_case(classification_before_annex_three_date, classification_procedure_status, [date(2027, 12, 1)]).
subject_case(classification_provider_must_comply, classification_procedure_status, [date(2027, 12, 2)]).
subject_case(classification_article_79_applies, classification_procedure_status, [date(2027, 12, 2)]).
subject_case(classification_not_classified_as_not_high_risk, classification_procedure_status, [date(2027, 12, 2)]).
subject_case(classification_without_reason, classification_procedure_status, [date(2027, 12, 2)]).
subject_case(classification_evaluation_required, classification_procedure_status, [date(2027, 12, 2)]).
subject_case(fine_before_annex_three_date, classification_fine_status, [date(2027, 12, 1)]).
subject_case(fine_both_grounds, classification_fine_status, [date(2027, 12, 2)]).
subject_case(fine_misclassification_only, classification_fine_status, [date(2027, 12, 2)]).
subject_case(fine_late_compliance_only, classification_fine_status, [date(2027, 12, 2)]).
subject_case(fine_no_ground, classification_fine_status, [date(2027, 12, 2)]).
subject_case(fine_not_classified, classification_fine_status, [date(2027, 12, 2)]).
subject_case(fine_without_high_risk_finding, classification_fine_status, [date(2027, 12, 2)]).
subject_case(compliant_risk_before_annex_three_date, compliant_risk_procedure_status, [date(2027, 12, 1)]).
subject_case(compliant_risk_annex_three_on_its_date, compliant_risk_procedure_status, [date(2027, 12, 2)]).
subject_case(compliant_risk_annex_one_before_its_date, compliant_risk_procedure_status, [date(2028, 8, 1)]).
subject_case(compliant_risk_annex_one_on_its_date, compliant_risk_procedure_status, [date(2028, 8, 2)]).
subject_case(compliant_risk_without_finding, compliant_risk_procedure_status, [date(2028, 1, 1)]).
subject_case(formal_before_annex_three_date, formal_non_compliance_status, [date(2027, 12, 1)]).
subject_case(formal_conforming_system, formal_non_compliance_status, [date(2027, 12, 2)]).
subject_case(formal_ce_marking_in_violation, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_ce_marking_not_affixed, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_declaration_not_drawn_up, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_declaration_drawn_up_incorrectly, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_registration_not_carried_out, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_no_authorised_representative, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_representative_not_required, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_technical_documentation_unavailable, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_non_compliance_persists, formal_non_compliance_status, [date(2028, 1, 1)]).
subject_case(formal_annex_one_before_its_date, formal_non_compliance_status, [date(2028, 8, 1)]).
subject_case(formal_annex_one_on_its_date, formal_non_compliance_status, [date(2028, 8, 2)]).
subject_case(provisional_before_the_general_date, provisional_measure_status, [date(2026, 7, 30), date(2026, 8, 1)]).
subject_case(provisional_objection_raised, provisional_measure_status, [date(2026, 11, 30), date(2026, 10, 1)]).
subject_case(provisional_day_after_period_end, provisional_measure_status, [date(2026, 11, 30), date(2026, 12, 1)]).
subject_case(provisional_on_period_end, provisional_measure_status, [date(2026, 11, 30), date(2026, 11, 30)]).
subject_case(safeguard_before_the_general_date, safeguard_time_limit, [objection_period, date(2026, 8, 1)]).
subject_case(safeguard_objection_period_article_5, safeguard_time_limit, [objection_period, date(2026, 8, 2)]).
subject_case(safeguard_objection_period_general, safeguard_time_limit, [objection_period, date(2026, 8, 2)]).
subject_case(safeguard_commission_period_article_5, safeguard_time_limit, [commission_decision_period, date(2026, 8, 2)]).
subject_case(safeguard_commission_period_general, safeguard_time_limit, [commission_decision_period, date(2026, 8, 2)]).
subject_case(safeguard_unknown_period, safeguard_time_limit, [weekly, date(2026, 9, 1)]).

market_surveillance_procedures_subject(Subject) :-
    subject_case(Subject, _Query, _Arguments).

attested_value(true, attested(true, attestation(host, recorded_at, stated_reason, none))).
attested_value(false, attested(false, attestation(host, recorded_at, stated_reason, none))).

risk_profile(Reason, Finding, Corrective, [attribute(authority_has_sufficient_reason_to_consider_a_risk, ReasonFact), attribute(authority_found_non_compliance, FindingFact), attribute(corrective_action_under_article_79_adequate_and_in_time, Corrective)]) :-
    attested_value(Reason, ReasonFact),
    attested_value(Finding, FindingFact).

classification_profile(Classified, Reason, Finding, Corrective, [attribute(classified_by_the_provider_as_non_high_risk_under_article_6_3, Classified), attribute(authority_has_sufficient_reason_to_consider_the_system_high_risk, ReasonFact), attribute(authority_found_the_system_high_risk, FindingFact), attribute(corrective_action_under_article_80_adequate_and_in_time, Corrective)]) :-
    attested_value(Reason, ReasonFact),
    attested_value(Finding, FindingFact).

fine_profile(Classified, Finding, Brought, Misclassification, [attribute(classified_by_the_provider_as_non_high_risk_under_article_6_3, Classified), attribute(authority_found_the_system_high_risk, FindingFact), attribute(brought_into_compliance_within_the_article_80_period, Brought), attribute(authority_established_misclassification_to_circumvent, MisclassificationFact)]) :-
    attested_value(Finding, FindingFact),
    attested_value(Misclassification, MisclassificationFact).

compliant_profile(Classification, Finding, [attribute(high_risk_classification, Classification), attribute(authority_found_that_the_compliant_system_presents_a_risk, FindingFact)]) :-
    attested_value(Finding, FindingFact).

formal_profile(Classification, Marking, Declaration, Registration, Required, Appointed, Documentation, Persists, [attribute(high_risk_classification, Classification), attribute(ce_marking_state, Marking), attribute(eu_declaration_of_conformity_state, Declaration), attribute(registration_in_the_eu_database_carried_out, Registration), attribute(authorised_representative_required, Required), attribute(authorised_representative_appointed, Appointed), attribute(technical_documentation_available, Documentation), attribute(non_compliance_persists_after_the_period, Persists)]).

provisional_profile(Objection, [attribute(objection_raised_within_the_period, ObjectionFact)]) :-
    attested_value(Objection, ObjectionFact).

safeguard_profile(Ground, [attribute(non_compliance_with_the_article_5_prohibition, Ground)]).

market_surveillance_procedures_profile_for(risk_before_the_general_date, [attribute(authority_has_sufficient_reason_to_consider_a_risk, Fact)]) :-
    attested_value(false, Fact).
market_surveillance_procedures_profile_for(risk_on_the_general_date_without_reason, [attribute(authority_has_sufficient_reason_to_consider_a_risk, Fact)]) :-
    attested_value(false, Fact).
market_surveillance_procedures_profile_for(risk_evaluation_required, Profile) :-
    risk_profile(true, false, true, Profile).
market_surveillance_procedures_profile_for(risk_corrective_action, Profile) :-
    risk_profile(true, true, true, Profile).
market_surveillance_procedures_profile_for(risk_provisional_measures, Profile) :-
    risk_profile(true, true, false, Profile).
market_surveillance_procedures_profile_for(risk_missing_judgement, []).
market_surveillance_procedures_profile_for(risk_absent_outside_fact, [attribute(corrective_action_under_article_79_adequate_and_in_time, true)]).
market_surveillance_procedures_profile_for(risk_unsure_judgement, Profile) :-
    risk_profile(true, true, unsure, Profile).
market_surveillance_procedures_profile_for(risk_unknown_key, [attribute(colour, red)]).
market_surveillance_procedures_profile_for(risk_impossible_date, []).
market_surveillance_procedures_profile_for(classification_before_annex_three_date, Profile) :-
    classification_profile(true, true, true, true, Profile).
market_surveillance_procedures_profile_for(classification_provider_must_comply, Profile) :-
    classification_profile(true, true, true, true, Profile).
market_surveillance_procedures_profile_for(classification_article_79_applies, Profile) :-
    classification_profile(true, true, true, false, Profile).
market_surveillance_procedures_profile_for(classification_not_classified_as_not_high_risk, Profile) :-
    classification_profile(false, true, true, true, Profile).
market_surveillance_procedures_profile_for(classification_without_reason, Profile) :-
    classification_profile(true, false, true, true, Profile).
market_surveillance_procedures_profile_for(classification_evaluation_required, Profile) :-
    classification_profile(true, true, false, true, Profile).
market_surveillance_procedures_profile_for(fine_before_annex_three_date, Profile) :-
    fine_profile(true, true, false, true, Profile).
market_surveillance_procedures_profile_for(fine_both_grounds, Profile) :-
    fine_profile(true, true, false, true, Profile).
market_surveillance_procedures_profile_for(fine_misclassification_only, Profile) :-
    fine_profile(true, true, true, true, Profile).
market_surveillance_procedures_profile_for(fine_late_compliance_only, Profile) :-
    fine_profile(true, true, false, false, Profile).
market_surveillance_procedures_profile_for(fine_no_ground, Profile) :-
    fine_profile(true, true, true, false, Profile).
market_surveillance_procedures_profile_for(fine_not_classified, Profile) :-
    fine_profile(false, true, false, true, Profile).
market_surveillance_procedures_profile_for(fine_without_high_risk_finding, Profile) :-
    fine_profile(true, false, false, true, Profile).
market_surveillance_procedures_profile_for(compliant_risk_before_annex_three_date, Profile) :-
    compliant_profile(classified_under_annex_iii, true, Profile).
market_surveillance_procedures_profile_for(compliant_risk_annex_three_on_its_date, Profile) :-
    compliant_profile(classified_under_annex_iii, true, Profile).
market_surveillance_procedures_profile_for(compliant_risk_annex_one_before_its_date, Profile) :-
    compliant_profile(classified_under_annex_i_only, true, Profile).
market_surveillance_procedures_profile_for(compliant_risk_annex_one_on_its_date, Profile) :-
    compliant_profile(classified_under_annex_i_only, true, Profile).
market_surveillance_procedures_profile_for(compliant_risk_without_finding, Profile) :-
    compliant_profile(classified_under_annex_iii, false, Profile).
market_surveillance_procedures_profile_for(formal_before_annex_three_date, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_correctly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_conforming_system, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_correctly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_ce_marking_in_violation, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_violation_of_article_48, drawn_up_correctly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_ce_marking_not_affixed, Profile) :-
    formal_profile(classified_under_annex_iii, not_affixed, drawn_up_correctly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_declaration_not_drawn_up, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, not_drawn_up, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_declaration_drawn_up_incorrectly, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_incorrectly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_registration_not_carried_out, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_correctly, false, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_no_authorised_representative, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_correctly, true, true, false, true, false, Profile).
market_surveillance_procedures_profile_for(formal_representative_not_required, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_correctly, true, false, false, true, false, Profile).
market_surveillance_procedures_profile_for(formal_technical_documentation_unavailable, Profile) :-
    formal_profile(classified_under_annex_iii, affixed_in_accordance_with_article_48, drawn_up_correctly, true, true, true, false, false, Profile).
market_surveillance_procedures_profile_for(formal_non_compliance_persists, Profile) :-
    formal_profile(classified_under_annex_iii, not_affixed, drawn_up_correctly, true, true, true, true, true, Profile).
market_surveillance_procedures_profile_for(formal_annex_one_before_its_date, Profile) :-
    formal_profile(classified_under_annex_i_only, affixed_in_accordance_with_article_48, drawn_up_correctly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(formal_annex_one_on_its_date, Profile) :-
    formal_profile(classified_under_annex_i_only, affixed_in_accordance_with_article_48, drawn_up_correctly, true, true, true, true, false, Profile).
market_surveillance_procedures_profile_for(provisional_before_the_general_date, Profile) :-
    provisional_profile(false, Profile).
market_surveillance_procedures_profile_for(provisional_objection_raised, Profile) :-
    provisional_profile(true, Profile).
market_surveillance_procedures_profile_for(provisional_day_after_period_end, Profile) :-
    provisional_profile(false, Profile).
market_surveillance_procedures_profile_for(provisional_on_period_end, Profile) :-
    provisional_profile(false, Profile).
market_surveillance_procedures_profile_for(safeguard_before_the_general_date, Profile) :-
    safeguard_profile(true, Profile).
market_surveillance_procedures_profile_for(safeguard_objection_period_article_5, Profile) :-
    safeguard_profile(true, Profile).
market_surveillance_procedures_profile_for(safeguard_objection_period_general, Profile) :-
    safeguard_profile(false, Profile).
market_surveillance_procedures_profile_for(safeguard_commission_period_article_5, Profile) :-
    safeguard_profile(true, Profile).
market_surveillance_procedures_profile_for(safeguard_commission_period_general, Profile) :-
    safeguard_profile(false, Profile).
market_surveillance_procedures_profile_for(safeguard_unknown_period, Profile) :-
    safeguard_profile(false, Profile).

market_surveillance_procedures_assess(Subject, Verdict) :-
    subject_case(Subject, Query, Arguments),
    market_surveillance_procedures_profile_for(Subject, Profile),
    decide_market_surveillance_procedures(request(Query, Profile, Arguments), Verdict).
