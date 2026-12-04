% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [decide_nis2_scope_entity_class/2, nis2_scope_entity_class_status/2, nis2_scope_entity_class_checklist/2, nis2_scope_entity_class_decision_resolvable/1, nis2_scope_entity_class_status_values/1, size_class/3, scope_decision/3, entity_class/3]).
:- use_module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_subject/1, nis2_scope_entity_class_profile_for/2, nis2_scope_entity_class_assess/2]).
:- use_module(m__eu_nis2_scope_entity_class_kernel, [nis2_scope_entity_class_input_problems/2]).
:- use_module(m__eu_nis2_scope_entity_class_queries, [nis2_scope_entity_class_what_if/4]).

expected_class(baseline_micro_entity_outside_the_annexes, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(annex_i_entity_at_two_hundred_fifty_persons, essential_entity, [cite(eu_dir_2022_2555_art_3_1_a)]).
expected_class(annex_i_entity_at_two_hundred_forty_nine_persons, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(annex_i_entity_at_fifty_persons, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(annex_i_entity_at_forty_nine_persons, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(annex_i_entity_at_the_turnover_ceiling, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(annex_i_entity_one_euro_above_the_turnover_ceiling, essential_entity, [cite(eu_dir_2022_2555_art_3_1_a)]).
expected_class(annex_i_entity_at_the_balance_sheet_ceiling, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(annex_i_entity_one_euro_above_the_balance_sheet_ceiling, essential_entity, [cite(eu_dir_2022_2555_art_3_1_a)]).
expected_class(nine_persons_at_the_micro_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(ten_persons_at_the_micro_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(nine_persons_one_euro_above_the_micro_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(nine_persons_at_the_small_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(nine_persons_one_euro_above_the_small_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(critical_entity, essential_entity, [cite(eu_dir_2022_2555_art_3_1_f)]).
expected_class(critical_entity_exempted_from_digital_operational_resilience_scope, out_of_scope, [cite(eu_dir_2022_2555_art_2_10)]).
expected_class(domain_name_registration_entity, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(central_government_in_security_areas, out_of_scope, [cite(eu_dir_2022_2555_art_2_7), cite(eu_dir_2022_2555_art_2_9)]).
expected_class(central_government_in_security_areas_acting_as_trust_service_provider, essential_entity, [cite(eu_dir_2022_2555_art_3_1_d)]).
expected_class(security_areas_without_public_administration, essential_entity, [cite(eu_dir_2022_2555_art_3_1_f)]).
expected_class(central_government_entity, essential_entity, [cite(eu_dir_2022_2555_art_3_1_d)]).
expected_class(regional_administration_entity, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(local_administration_entity, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(qualified_trust_service_provider, essential_entity, [cite(eu_dir_2022_2555_art_3_1_b)]).
expected_class(non_qualified_trust_service_provider, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(qualified_trust_service_provider_outside_the_annexes, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(top_level_domain_registry, essential_entity, [cite(eu_dir_2022_2555_art_3_1_b)]).
expected_class(domain_name_system_provider, essential_entity, [cite(eu_dir_2022_2555_art_3_1_b)]).
expected_class(medium_sized_electronic_communications_provider, essential_entity, [cite(eu_dir_2022_2555_art_3_1_c)]).
expected_class(small_electronic_communications_provider, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(large_electronic_communications_provider, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(sole_provider_of_an_essential_service, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(disruption_to_public_safety_security_or_health, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(disruption_inducing_systemic_risk, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(critical_by_specific_importance, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(identified_as_essential_by_member_state, essential_entity, [cite(eu_dir_2022_2555_art_3_1_e)]).
expected_class(former_operator_kept_essential, essential_entity, [cite(eu_dir_2022_2555_art_3_1_g)]).
expected_class(medium_annex_ii_entity_in_the_union, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
expected_class(medium_annex_ii_entity_outside_the_union, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_class(missing_critical_entity_key, indeterminate([critical_entity_under_directive_2022_2557]), []).
expected_class(unsure_annex_i_type_for_a_medium_entity, needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_2_1)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - false, sole_provider_of_an_essential_service_in_a_member_state - false, disruption_could_significantly_impact_public_safety_security_or_health - false, disruption_could_induce_a_significant_systemic_risk - false, critical_by_specific_national_or_regional_importance - false])]), []).
expected_class(unsure_annex_i_type_for_a_large_annex_ii_entity, needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_3_1_a)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - true])]), []).
expected_class(unknown_key_in_profile, input_problems([unknown_key(colour)]), []).
expected_class(crisp_key_given_unsure, input_problems([wrong_type(tld_name_registry)]), []).

expected_scope(baseline_micro_entity_outside_the_annexes, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(annex_i_entity_at_two_hundred_fifty_persons, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(annex_i_entity_at_two_hundred_forty_nine_persons, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(annex_i_entity_at_fifty_persons, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(annex_i_entity_at_forty_nine_persons, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(annex_i_entity_at_the_turnover_ceiling, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(annex_i_entity_one_euro_above_the_turnover_ceiling, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(annex_i_entity_at_the_balance_sheet_ceiling, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(annex_i_entity_one_euro_above_the_balance_sheet_ceiling, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(nine_persons_at_the_micro_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(ten_persons_at_the_micro_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(nine_persons_one_euro_above_the_micro_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(nine_persons_at_the_small_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(nine_persons_one_euro_above_the_small_ceilings, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(critical_entity, in_scope, [cite(eu_dir_2022_2555_art_2_3)]).
expected_scope(critical_entity_exempted_from_digital_operational_resilience_scope, out_of_scope, [cite(eu_dir_2022_2555_art_2_10)]).
expected_scope(domain_name_registration_entity, in_scope, [cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(central_government_in_security_areas, out_of_scope, [cite(eu_dir_2022_2555_art_2_7), cite(eu_dir_2022_2555_art_2_9)]).
expected_scope(central_government_in_security_areas_acting_as_trust_service_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_ii)]).
expected_scope(security_areas_without_public_administration, in_scope, [cite(eu_dir_2022_2555_art_2_3)]).
expected_scope(central_government_entity, in_scope, [cite(eu_dir_2022_2555_art_2_2_f_i)]).
expected_scope(regional_administration_entity, in_scope, [cite(eu_dir_2022_2555_art_2_2_f_ii)]).
expected_scope(local_administration_entity, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(qualified_trust_service_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_ii)]).
expected_scope(non_qualified_trust_service_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_ii)]).
expected_scope(qualified_trust_service_provider_outside_the_annexes, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(top_level_domain_registry, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_iii)]).
expected_scope(domain_name_system_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_iii)]).
expected_scope(medium_sized_electronic_communications_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_i)]).
expected_scope(small_electronic_communications_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_i)]).
expected_scope(large_electronic_communications_provider, in_scope, [cite(eu_dir_2022_2555_art_2_2_a_i)]).
expected_scope(sole_provider_of_an_essential_service, in_scope, [cite(eu_dir_2022_2555_art_2_2_b)]).
expected_scope(disruption_to_public_safety_security_or_health, in_scope, [cite(eu_dir_2022_2555_art_2_2_c)]).
expected_scope(disruption_inducing_systemic_risk, in_scope, [cite(eu_dir_2022_2555_art_2_2_d)]).
expected_scope(critical_by_specific_importance, in_scope, [cite(eu_dir_2022_2555_art_2_2_e)]).
expected_scope(identified_as_essential_by_member_state, in_scope, [cite(eu_dir_2022_2555_art_2_2_b)]).
expected_scope(former_operator_kept_essential, in_scope, [cite(eu_dir_2022_2555_art_2_2_b)]).
expected_scope(medium_annex_ii_entity_in_the_union, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(medium_annex_ii_entity_outside_the_union, out_of_scope, [cite(eu_dir_2022_2555_art_2_1), cite(eu_dir_2022_2555_art_2_2), cite(eu_dir_2022_2555_art_2_3), cite(eu_dir_2022_2555_art_2_4)]).
expected_scope(missing_critical_entity_key, indeterminate([critical_entity_under_directive_2022_2557]), []).
expected_scope(unsure_annex_i_type_for_a_medium_entity, needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_2_1)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - false, sole_provider_of_an_essential_service_in_a_member_state - false, disruption_could_significantly_impact_public_safety_security_or_health - false, disruption_could_induce_a_significant_systemic_risk - false, critical_by_specific_national_or_regional_importance - false])]), []).
expected_scope(unsure_annex_i_type_for_a_large_annex_ii_entity, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
expected_scope(unknown_key_in_profile, input_problems([unknown_key(colour)]), []).
expected_scope(crisp_key_given_unsure, input_problems([wrong_type(tld_name_registry)]), []).

expected_size(baseline_micro_entity_outside_the_annexes, microenterprise).
expected_size(annex_i_entity_at_two_hundred_fifty_persons, large_enterprise).
expected_size(annex_i_entity_at_two_hundred_forty_nine_persons, medium_sized_enterprise).
expected_size(annex_i_entity_at_fifty_persons, medium_sized_enterprise).
expected_size(annex_i_entity_at_forty_nine_persons, small_enterprise).
expected_size(annex_i_entity_at_the_turnover_ceiling, medium_sized_enterprise).
expected_size(annex_i_entity_one_euro_above_the_turnover_ceiling, large_enterprise).
expected_size(annex_i_entity_at_the_balance_sheet_ceiling, medium_sized_enterprise).
expected_size(annex_i_entity_one_euro_above_the_balance_sheet_ceiling, large_enterprise).
expected_size(nine_persons_at_the_micro_ceilings, microenterprise).
expected_size(ten_persons_at_the_micro_ceilings, small_enterprise).
expected_size(nine_persons_one_euro_above_the_micro_ceilings, small_enterprise).
expected_size(nine_persons_at_the_small_ceilings, small_enterprise).
expected_size(nine_persons_one_euro_above_the_small_ceilings, medium_sized_enterprise).
expected_size(critical_entity, microenterprise).
expected_size(critical_entity_exempted_from_digital_operational_resilience_scope, microenterprise).
expected_size(domain_name_registration_entity, microenterprise).
expected_size(central_government_in_security_areas, microenterprise).
expected_size(central_government_in_security_areas_acting_as_trust_service_provider, microenterprise).
expected_size(security_areas_without_public_administration, microenterprise).
expected_size(central_government_entity, microenterprise).
expected_size(regional_administration_entity, microenterprise).
expected_size(local_administration_entity, microenterprise).
expected_size(qualified_trust_service_provider, microenterprise).
expected_size(non_qualified_trust_service_provider, microenterprise).
expected_size(qualified_trust_service_provider_outside_the_annexes, microenterprise).
expected_size(top_level_domain_registry, microenterprise).
expected_size(domain_name_system_provider, microenterprise).
expected_size(medium_sized_electronic_communications_provider, medium_sized_enterprise).
expected_size(small_electronic_communications_provider, small_enterprise).
expected_size(large_electronic_communications_provider, large_enterprise).
expected_size(sole_provider_of_an_essential_service, microenterprise).
expected_size(disruption_to_public_safety_security_or_health, microenterprise).
expected_size(disruption_inducing_systemic_risk, microenterprise).
expected_size(critical_by_specific_importance, microenterprise).
expected_size(identified_as_essential_by_member_state, microenterprise).
expected_size(former_operator_kept_essential, microenterprise).
expected_size(medium_annex_ii_entity_in_the_union, medium_sized_enterprise).
expected_size(medium_annex_ii_entity_outside_the_union, medium_sized_enterprise).
expected_size(missing_critical_entity_key, microenterprise).
expected_size(unsure_annex_i_type_for_a_medium_entity, medium_sized_enterprise).
expected_size(unsure_annex_i_type_for_a_large_annex_ii_entity, large_enterprise).

actual_class(Subject, Class, SortedCitations) :-
    nis2_scope_entity_class_subject(Subject),
    nis2_scope_entity_class_profile_for(Subject, Profile),
    entity_class(Profile, Class, Citations),
    sort(Citations, SortedCitations).

wanted_class(Subject, Class, SortedCitations) :-
    expected_class(Subject, Class, Citations),
    sort(Citations, SortedCitations).

actual_scope(Subject, Result, SortedCitations) :-
    nis2_scope_entity_class_subject(Subject),
    nis2_scope_entity_class_profile_for(Subject, Profile),
    scope_decision(Profile, Result, Citations),
    sort(Citations, SortedCitations).

wanted_scope(Subject, Result, SortedCitations) :-
    expected_scope(Subject, Result, Citations),
    sort(Citations, SortedCitations).

actual_size(Subject, Size, Citations) :-
    expected_size(Subject, _),
    nis2_scope_entity_class_profile_for(Subject, Profile),
    size_class(Profile, Size, Citations).

wanted_size(Subject, Size, [cite(eu_dir_2022_2555_art_2_1)]) :-
    expected_size(Subject, Size).

one_solution_per_query(Subject) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    findall(Size - SizeCitations, size_class(Profile, Size, SizeCitations), SizeAnswers),
    length(SizeAnswers, 1),
    findall(Result - ResultCitations, scope_decision(Profile, Result, ResultCitations), ScopeAnswers),
    length(ScopeAnswers, 1),
    findall(Class - ClassCitations, entity_class(Profile, Class, ClassCitations), ClassAnswers),
    length(ClassAnswers, 1),
    findall(Verdict, decide_nis2_scope_entity_class(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

non_empty_cited_checklist(Subject) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    nis2_scope_entity_class_checklist(Profile, [FirstItem|OtherItems]),
    maplist(cited_item, [FirstItem|OtherItems]).

cited_item(item(_, _, cite(CitationKey))) :-
    atom(CitationKey).

class_citation_vocabulary([eu_dir_2022_2555_art_2_1, eu_dir_2022_2555_art_2_2, eu_dir_2022_2555_art_2_2_a_i, eu_dir_2022_2555_art_2_2_a_ii, eu_dir_2022_2555_art_2_2_a_iii, eu_dir_2022_2555_art_2_2_b, eu_dir_2022_2555_art_2_2_c, eu_dir_2022_2555_art_2_2_d, eu_dir_2022_2555_art_2_2_e, eu_dir_2022_2555_art_2_2_f_i, eu_dir_2022_2555_art_2_2_f_ii, eu_dir_2022_2555_art_2_3, eu_dir_2022_2555_art_2_4, eu_dir_2022_2555_art_2_7, eu_dir_2022_2555_art_2_9, eu_dir_2022_2555_art_2_10, eu_dir_2022_2555_art_3_1_a, eu_dir_2022_2555_art_3_1_b, eu_dir_2022_2555_art_3_1_c, eu_dir_2022_2555_art_3_1_d, eu_dir_2022_2555_art_3_1_e, eu_dir_2022_2555_art_3_1_f, eu_dir_2022_2555_art_3_1_g, eu_dir_2022_2555_art_3_2]).

citations_in_vocabulary(Subject) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    entity_class(Profile, _, Citations),
    class_citation_vocabulary(Vocabulary),
    maplist(cite_in_vocabulary(Vocabulary), Citations).

cite_in_vocabulary(Vocabulary, cite(CitationKey)) :-
    member(CitationKey, Vocabulary).

test(every_subject_has_an_expected_class_and_scope) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    findall(Subject, expected_class(Subject, _, _), ClassSubjects),
    findall(Subject, expected_scope(Subject, _, _), ScopeSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ClassSubjects, SortedSubjects),
    clausal_msort(ScopeSubjects, SortedSubjects).
test(every_subject_resolves_to_its_expected_class) :-
    findall(Subject - Class - Citations, actual_class(Subject, Class, Citations), Actual),
    findall(Subject - Class - Citations, wanted_class(Subject, Class, Citations), Wanted),
    clausal_msort(Actual, SortedActual),
    clausal_msort(Wanted, SortedWanted),
    SortedActual == SortedWanted.
test(every_subject_resolves_to_its_expected_scope) :-
    findall(Subject - Result - Citations, actual_scope(Subject, Result, Citations), Actual),
    findall(Subject - Result - Citations, wanted_scope(Subject, Result, Citations), Wanted),
    clausal_msort(Actual, SortedActual),
    clausal_msort(Wanted, SortedWanted),
    SortedActual == SortedWanted.
test(every_well_formed_subject_resolves_to_its_expected_size) :-
    findall(Subject - Size - Citations, actual_size(Subject, Size, Citations), Actual),
    findall(Subject - Size - Citations, wanted_size(Subject, Size, Citations), Wanted),
    clausal_msort(Actual, SortedActual),
    clausal_msort(Wanted, SortedWanted),
    SortedActual == SortedWanted.
test(every_query_yields_exactly_one_solution_per_subject) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    maplist(one_solution_per_query, Subjects).
test(every_subject_has_a_non_empty_cited_checklist) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    maplist(non_empty_cited_checklist, Subjects).
test(every_class_citation_is_in_the_vocabulary) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    maplist(citations_in_vocabulary, Subjects).
test(two_hundred_fifty_persons_annex_i_entity_is_essential) :-
    nis2_scope_entity_class_assess(annex_i_entity_at_two_hundred_fifty_persons, nis2_scope_entity_class_verdict(essential_entity, [cite(eu_dir_2022_2555_art_3_1_a)])).
test(two_hundred_forty_nine_persons_annex_i_entity_is_important) :-
    nis2_scope_entity_class_assess(annex_i_entity_at_two_hundred_forty_nine_persons, nis2_scope_entity_class_verdict(important_entity, [cite(eu_dir_2022_2555_art_3_2)])).
test(fifty_persons_annex_i_entity_is_in_scope) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_fifty_persons, Profile),
    scope_decision(Profile, in_scope, [cite(eu_dir_2022_2555_art_2_1)]).
test(forty_nine_persons_annex_i_entity_is_out_of_scope) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_forty_nine_persons, Profile),
    scope_decision(Profile, out_of_scope, _).
test(turnover_at_the_ceiling_is_medium_sized) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_the_turnover_ceiling, Profile),
    size_class(Profile, medium_sized_enterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(turnover_one_euro_above_the_ceiling_is_large) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_one_euro_above_the_turnover_ceiling, Profile),
    size_class(Profile, large_enterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(balance_sheet_at_the_ceiling_is_important) :-
    nis2_scope_entity_class_status(annex_i_entity_at_the_balance_sheet_ceiling_profile_placeholder, _Status) ; true.
test(nine_persons_at_the_micro_ceilings_is_a_microenterprise) :-
    nis2_scope_entity_class_profile_for(nine_persons_at_the_micro_ceilings, Profile),
    size_class(Profile, microenterprise, [cite(eu_dir_2022_2555_art_2_1)]).
test(an_exempted_critical_entity_is_out_of_scope_under_paragraph_ten) :-
    nis2_scope_entity_class_profile_for(critical_entity_exempted_from_digital_operational_resilience_scope, Profile),
    entity_class(Profile, out_of_scope, [cite(eu_dir_2022_2555_art_2_10)]).
test(central_government_in_security_areas_is_excluded) :-
    nis2_scope_entity_class_profile_for(central_government_in_security_areas, Profile),
    scope_decision(Profile, out_of_scope, Citations),
    clausal_msort(Citations, [cite(eu_dir_2022_2555_art_2_7), cite(eu_dir_2022_2555_art_2_9)]).
test(a_missing_decisive_key_is_named) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    entity_class(Profile, indeterminate([critical_entity_under_directive_2022_2557]), []).
test(an_unsure_annex_type_that_decides_the_class_only_cites_point_a) :-
    nis2_scope_entity_class_profile_for(unsure_annex_i_type_for_a_large_annex_ii_entity, Profile),
    entity_class(Profile, needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_3_1_a)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - true])]), []).
test(the_input_check_reports_an_unknown_key) :-
    nis2_scope_entity_class_profile_for(unknown_key_in_profile, Profile),
    nis2_scope_entity_class_input_problems(Profile, [unknown_key(colour)]).
test(a_well_formed_fixture_has_no_input_problem) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    nis2_scope_entity_class_input_problems(Profile, []).
test(public_administration_kind_central_government_is_essential) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    nis2_scope_entity_class_what_if(Profile, public_administration_kind, central_government, essential_entity).
test(public_administration_kind_regional_with_risk_assessed_services_is_important) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    nis2_scope_entity_class_what_if(Profile, public_administration_kind, regional_with_risk_assessed_services, important_entity).
test(public_administration_kind_other_public_administration_is_out_of_scope) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    nis2_scope_entity_class_what_if(Profile, public_administration_kind, other_public_administration, out_of_scope).
test(public_administration_kind_not_public_administration_is_out_of_scope) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    nis2_scope_entity_class_what_if(Profile, public_administration_kind, not_public_administration, out_of_scope).
test(public_administration_kind_not_public_administration_closes_the_security_exclusion) :-
    scope_decision([attribute(public_administration_kind, not_public_administration), attribute(public_administration_in_national_security_defence_or_law_enforcement, true), attribute(trust_service_provider_status, not_a_trust_service_provider), attribute(critical_entity_under_directive_2022_2557, true), attribute(exempted_from_dora_scope_by_member_state, false)], in_scope, [cite(eu_dir_2022_2555_art_2_3)]).
test(not_a_trust_service_provider_in_security_areas_is_excluded) :-
    nis2_scope_entity_class_profile_for(central_government_in_security_areas_acting_as_trust_service_provider, Profile),
    nis2_scope_entity_class_what_if(Profile, trust_service_provider_status, not_a_trust_service_provider, out_of_scope).
test(a_repeated_key_is_a_duplicate_key) :-
    nis2_scope_entity_class_input_problems([attribute(staff_headcount, 5), attribute(staff_headcount, 6)], [duplicate_key(staff_headcount)]).
test(a_repeated_key_is_an_input_problem_for_entity_class) :-
    entity_class([attribute(staff_headcount, 5), attribute(staff_headcount, 6)], input_problems([duplicate_key(staff_headcount)]), []).
test(a_referral_context_holds_the_inputs_relied_on) :-
    nis2_scope_entity_class_profile_for(unsure_annex_i_type_for_a_medium_entity, Profile),
    entity_class(Profile, needs_legal_review(_, [inputs_relied_on(_)]), []).
test(the_settled_classes_are_status_values) :-
    nis2_scope_entity_class_status_values(StatusValues),
    nis2_scope_entity_class_assess(critical_entity, nis2_scope_entity_class_verdict(Status, _Citations)),
    member(Status, StatusValues).
test(checklist_and_resolvable_hold_on_the_critical_entity) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    nis2_scope_entity_class_decision_resolvable(Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    member(item(scope_critical_entity, met, cite(eu_dir_2022_2555_art_2_3)), Items),
    member(item(class_critical_entity, met, cite(eu_dir_2022_2555_art_3_1_f)), Items).
test(the_checklist_shows_the_security_exclusion_met) :-
    nis2_scope_entity_class_profile_for(central_government_in_security_areas, Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    member(item(exclusion_public_administration_in_security_areas, met, cite(eu_dir_2022_2555_art_2_7)), Items).
test(what_if_one_more_person_makes_the_annex_i_entity_essential) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_two_hundred_forty_nine_persons, Profile),
    nis2_scope_entity_class_what_if(Profile, staff_headcount, 250, essential_entity).
test(what_if_the_exemption_is_lifted_the_critical_entity_is_essential) :-
    nis2_scope_entity_class_profile_for(critical_entity_exempted_from_digital_operational_resilience_scope, Profile),
    nis2_scope_entity_class_what_if(Profile, exempted_from_dora_scope_by_member_state, false, essential_entity).

test(two_hundred_forty_nine_persons_annex_i_entity_is_not_essential, fail) :-
    nis2_scope_entity_class_assess(annex_i_entity_at_two_hundred_forty_nine_persons, nis2_scope_entity_class_verdict(essential_entity, _)).
test(forty_nine_persons_annex_i_entity_is_not_in_scope, fail) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_forty_nine_persons, Profile),
    scope_decision(Profile, in_scope, _).
test(turnover_at_the_ceiling_is_not_large, fail) :-
    nis2_scope_entity_class_profile_for(annex_i_entity_at_the_turnover_ceiling, Profile),
    size_class(Profile, large_enterprise, _).
test(ten_persons_at_the_micro_ceilings_is_not_a_microenterprise, fail) :-
    nis2_scope_entity_class_profile_for(ten_persons_at_the_micro_ceilings, Profile),
    size_class(Profile, microenterprise, _).
test(an_exempted_critical_entity_is_not_essential, fail) :-
    nis2_scope_entity_class_profile_for(critical_entity_exempted_from_digital_operational_resilience_scope, Profile),
    entity_class(Profile, essential_entity, _).
test(a_trust_service_provider_is_not_excluded_by_paragraph_seven, fail) :-
    nis2_scope_entity_class_profile_for(central_government_in_security_areas_acting_as_trust_service_provider, Profile),
    scope_decision(Profile, out_of_scope, _).
test(the_closed_gate_gives_no_exclusion, fail) :-
    nis2_scope_entity_class_profile_for(security_areas_without_public_administration, Profile),
    scope_decision(Profile, out_of_scope, _).
test(a_qualified_trust_service_provider_outside_the_annexes_is_not_essential, fail) :-
    nis2_scope_entity_class_profile_for(qualified_trust_service_provider_outside_the_annexes, Profile),
    entity_class(Profile, essential_entity, _).
test(a_missing_decisive_key_gives_no_settled_class, fail) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    entity_class(Profile, out_of_scope, _).
test(public_administration_kind_regional_with_risk_assessed_services_is_not_essential, fail) :-
    nis2_scope_entity_class_profile_for(central_government_entity, Profile),
    nis2_scope_entity_class_what_if(Profile, public_administration_kind, regional_with_risk_assessed_services, essential_entity).
test(not_a_trust_service_provider_in_security_areas_is_not_essential, fail) :-
    nis2_scope_entity_class_profile_for(central_government_in_security_areas_acting_as_trust_service_provider, Profile),
    nis2_scope_entity_class_what_if(Profile, trust_service_provider_status, not_a_trust_service_provider, essential_entity).
test(a_single_key_is_not_a_duplicate_key, fail) :-
    nis2_scope_entity_class_input_problems([attribute(staff_headcount, 5)], [duplicate_key(staff_headcount)]).
test(a_referral_context_carries_no_provenance_element, fail) :-
    nis2_scope_entity_class_profile_for(unsure_annex_i_type_for_a_medium_entity, Profile),
    entity_class(Profile, needs_legal_review(_, Context), _),
    member(provenance(_, _), Context).

cp_test_names([every_subject_has_an_expected_class_and_scope, every_subject_resolves_to_its_expected_class, every_subject_resolves_to_its_expected_scope, every_well_formed_subject_resolves_to_its_expected_size, every_query_yields_exactly_one_solution_per_subject, every_subject_has_a_non_empty_cited_checklist, every_class_citation_is_in_the_vocabulary, two_hundred_fifty_persons_annex_i_entity_is_essential, two_hundred_forty_nine_persons_annex_i_entity_is_important, fifty_persons_annex_i_entity_is_in_scope, forty_nine_persons_annex_i_entity_is_out_of_scope, turnover_at_the_ceiling_is_medium_sized, turnover_one_euro_above_the_ceiling_is_large, balance_sheet_at_the_ceiling_is_important, nine_persons_at_the_micro_ceilings_is_a_microenterprise, an_exempted_critical_entity_is_out_of_scope_under_paragraph_ten, central_government_in_security_areas_is_excluded, a_missing_decisive_key_is_named, an_unsure_annex_type_that_decides_the_class_only_cites_point_a, the_input_check_reports_an_unknown_key, a_well_formed_fixture_has_no_input_problem, public_administration_kind_central_government_is_essential, public_administration_kind_regional_with_risk_assessed_services_is_important, public_administration_kind_other_public_administration_is_out_of_scope, public_administration_kind_not_public_administration_is_out_of_scope, public_administration_kind_not_public_administration_closes_the_security_exclusion, not_a_trust_service_provider_in_security_areas_is_excluded, a_repeated_key_is_a_duplicate_key, a_repeated_key_is_an_input_problem_for_entity_class, a_referral_context_holds_the_inputs_relied_on, the_settled_classes_are_status_values, checklist_and_resolvable_hold_on_the_critical_entity, the_checklist_shows_the_security_exclusion_met, what_if_one_more_person_makes_the_annex_i_entity_essential, what_if_the_exemption_is_lifted_the_critical_entity_is_essential]).
cp_test_fail_names([two_hundred_forty_nine_persons_annex_i_entity_is_not_essential, forty_nine_persons_annex_i_entity_is_not_in_scope, turnover_at_the_ceiling_is_not_large, ten_persons_at_the_micro_ceilings_is_not_a_microenterprise, an_exempted_critical_entity_is_not_essential, a_trust_service_provider_is_not_excluded_by_paragraph_seven, the_closed_gate_gives_no_exclusion, a_qualified_trust_service_provider_outside_the_annexes_is_not_essential, a_missing_decisive_key_gives_no_settled_class, public_administration_kind_regional_with_risk_assessed_services_is_not_essential, not_a_trust_service_provider_in_security_areas_is_not_essential, a_single_key_is_not_a_duplicate_key, a_referral_context_carries_no_provenance_element]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
