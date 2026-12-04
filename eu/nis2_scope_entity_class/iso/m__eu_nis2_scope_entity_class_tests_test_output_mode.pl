% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [decide_nis2_scope_entity_class/2, nis2_scope_entity_class_status/2, size_class/3, scope_decision/3, entity_class/3]).
:- use_module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_profile_for/2]).

expected(baseline_micro_entity_outside_the_annexes, microenterprise, out_of_scope, negative, out_of_scope, negative).
expected(annex_i_entity_at_two_hundred_fifty_persons, large_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), essential_entity, keys([eu_dir_2022_2555_art_3_1_a])).
expected(annex_i_entity_at_two_hundred_forty_nine_persons, medium_sized_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(annex_i_entity_at_fifty_persons, medium_sized_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(annex_i_entity_at_forty_nine_persons, small_enterprise, out_of_scope, negative, out_of_scope, negative).
expected(annex_i_entity_at_the_turnover_ceiling, medium_sized_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(annex_i_entity_one_euro_above_the_turnover_ceiling, large_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), essential_entity, keys([eu_dir_2022_2555_art_3_1_a])).
expected(annex_i_entity_at_the_balance_sheet_ceiling, medium_sized_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(annex_i_entity_one_euro_above_the_balance_sheet_ceiling, large_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), essential_entity, keys([eu_dir_2022_2555_art_3_1_a])).
expected(nine_persons_at_the_micro_ceilings, microenterprise, out_of_scope, negative, out_of_scope, negative).
expected(ten_persons_at_the_micro_ceilings, small_enterprise, out_of_scope, negative, out_of_scope, negative).
expected(nine_persons_one_euro_above_the_micro_ceilings, small_enterprise, out_of_scope, negative, out_of_scope, negative).
expected(nine_persons_at_the_small_ceilings, small_enterprise, out_of_scope, negative, out_of_scope, negative).
expected(nine_persons_one_euro_above_the_small_ceilings, medium_sized_enterprise, out_of_scope, negative, out_of_scope, negative).
expected(critical_entity, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_3]), essential_entity, keys([eu_dir_2022_2555_art_3_1_f])).
expected(critical_entity_exempted_from_digital_operational_resilience_scope, microenterprise, out_of_scope, keys([eu_dir_2022_2555_art_2_10]), out_of_scope, keys([eu_dir_2022_2555_art_2_10])).
expected(domain_name_registration_entity, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_4]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(central_government_in_security_areas, microenterprise, out_of_scope, keys([eu_dir_2022_2555_art_2_7, eu_dir_2022_2555_art_2_9]), out_of_scope, keys([eu_dir_2022_2555_art_2_7, eu_dir_2022_2555_art_2_9])).
expected(central_government_in_security_areas_acting_as_trust_service_provider, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_ii]), essential_entity, keys([eu_dir_2022_2555_art_3_1_d])).
expected(security_areas_without_public_administration, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_3]), essential_entity, keys([eu_dir_2022_2555_art_3_1_f])).
expected(central_government_entity, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_f_i]), essential_entity, keys([eu_dir_2022_2555_art_3_1_d])).
expected(regional_administration_entity, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_f_ii]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(local_administration_entity, microenterprise, out_of_scope, negative, out_of_scope, negative).
expected(qualified_trust_service_provider, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_ii]), essential_entity, keys([eu_dir_2022_2555_art_3_1_b])).
expected(non_qualified_trust_service_provider, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_ii]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(qualified_trust_service_provider_outside_the_annexes, microenterprise, out_of_scope, negative, out_of_scope, negative).
expected(top_level_domain_registry, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_iii]), essential_entity, keys([eu_dir_2022_2555_art_3_1_b])).
expected(domain_name_system_provider, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_iii]), essential_entity, keys([eu_dir_2022_2555_art_3_1_b])).
expected(medium_sized_electronic_communications_provider, medium_sized_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_i]), essential_entity, keys([eu_dir_2022_2555_art_3_1_c])).
expected(small_electronic_communications_provider, small_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_i]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(large_electronic_communications_provider, large_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_a_i]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(sole_provider_of_an_essential_service, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_b]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(disruption_to_public_safety_security_or_health, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_c]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(disruption_inducing_systemic_risk, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_d]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(critical_by_specific_importance, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_e]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(identified_as_essential_by_member_state, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_b]), essential_entity, keys([eu_dir_2022_2555_art_3_1_e])).
expected(former_operator_kept_essential, microenterprise, in_scope, keys([eu_dir_2022_2555_art_2_2_b]), essential_entity, keys([eu_dir_2022_2555_art_3_1_g])).
expected(medium_annex_ii_entity_in_the_union, medium_sized_enterprise, in_scope, keys([eu_dir_2022_2555_art_2_1]), important_entity, keys([eu_dir_2022_2555_art_3_2])).
expected(medium_annex_ii_entity_outside_the_union, medium_sized_enterprise, out_of_scope, negative, out_of_scope, negative).

citation_keys(negative, [eu_dir_2022_2555_art_2_1, eu_dir_2022_2555_art_2_2, eu_dir_2022_2555_art_2_3, eu_dir_2022_2555_art_2_4]).
citation_keys(keys(Keys), Keys).

expected_citations(Selector, Citations) :-
    citation_keys(Selector, Keys),
    maplist(cite_term, Keys, Citations).

cite_term(Key, cite(Key)).

same_set(FirstList, SecondList) :-
    clausal_msort(FirstList, Sorted),
    clausal_msort(SecondList, Sorted).

expected_row(expected(Subject, Size, ScopeResult, ScopeSelector, Class, ClassSelector)) :-
    expected(Subject, Size, ScopeResult, ScopeSelector, Class, ClassSelector).

size_row_holds(expected(Subject, Size, _, _, _, _)) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    findall(Answer - Citations, size_class(Profile, Answer, Citations), [Got - GotCitations]),
    Got == Size,
    GotCitations == [cite(eu_dir_2022_2555_art_2_1)].

scope_row_holds(expected(Subject, _, ScopeResult, ScopeSelector, _, _)) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    findall(Answer - Citations, scope_decision(Profile, Answer, Citations), [Got - GotCitations]),
    Got == ScopeResult,
    expected_citations(ScopeSelector, Wanted),
    same_set(GotCitations, Wanted).

class_row_holds(expected(Subject, _, _, _, Class, ClassSelector)) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    findall(Answer - Citations, entity_class(Profile, Answer, Citations), [Got - GotCitations]),
    Got == Class,
    expected_citations(ClassSelector, Wanted),
    same_set(GotCitations, Wanted).

test(every_tabled_subject_gets_exactly_its_size) :-
    findall(Row, expected_row(Row), Rows),
    Rows = [_|_],
    maplist(size_row_holds, Rows).
test(every_tabled_subject_gets_exactly_its_scope_and_citations) :-
    findall(Row, expected_row(Row), Rows),
    Rows = [_|_],
    maplist(scope_row_holds, Rows).
test(every_tabled_subject_gets_exactly_its_class_and_citations) :-
    findall(Row, expected_row(Row), Rows),
    Rows = [_|_],
    maplist(class_row_holds, Rows).
test(a_missing_critical_entity_key_is_named_for_scope_and_class) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    findall(Result - Citations, scope_decision(Profile, Result, Citations), [indeterminate([critical_entity_under_directive_2022_2557]) - []]),
    findall(Class - Citations, entity_class(Profile, Class, Citations), [indeterminate([critical_entity_under_directive_2022_2557]) - []]),
    findall(Size - Citations, size_class(Profile, Size, Citations), [microenterprise - [cite(eu_dir_2022_2555_art_2_1)]]).
test(an_unsure_annex_type_that_decides_the_scope_refers_to_article_2_1) :-
    nis2_scope_entity_class_profile_for(unsure_annex_i_type_for_a_medium_entity, Profile),
    Referral = needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_2_1)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - false, sole_provider_of_an_essential_service_in_a_member_state - false, disruption_could_significantly_impact_public_safety_security_or_health - false, disruption_could_induce_a_significant_systemic_risk - false, critical_by_specific_national_or_regional_importance - false])]),
    findall(Result - Citations, scope_decision(Profile, Result, Citations), [Referral - []]),
    findall(Class - Citations, entity_class(Profile, Class, Citations), [Referral - []]).
test(an_unsure_annex_i_type_that_decides_only_the_class_refers_to_article_3_1_a) :-
    nis2_scope_entity_class_profile_for(unsure_annex_i_type_for_a_large_annex_ii_entity, Profile),
    findall(Result - Citations, scope_decision(Profile, Result, Citations), [in_scope - [cite(eu_dir_2022_2555_art_2_1)]]),
    findall(Class - Citations, entity_class(Profile, Class, Citations), [needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_3_1_a)), [inputs_relied_on([annex_i_type - unsure, annex_ii_type - true])]) - []]).
test(an_unknown_key_gives_input_problems_alone) :-
    nis2_scope_entity_class_profile_for(unknown_key_in_profile, Profile),
    findall(Class - Citations, entity_class(Profile, Class, Citations), [input_problems([unknown_key(colour)]) - []]).
test(a_small_headcount_and_turnover_settle_a_microenterprise) :-
    findall(Size - Citations, size_class([attribute(staff_headcount, 5), attribute(annual_turnover_eur, 1000000)], Size, Citations), [microenterprise - [cite(eu_dir_2022_2555_art_2_1)]]).
test(a_balance_sheet_at_the_ceiling_settles_medium_without_the_turnover) :-
    findall(Size - Citations, size_class([attribute(staff_headcount, 100), attribute(annual_balance_sheet_total_eur, 43000000)], Size, Citations), [medium_sized_enterprise - [cite(eu_dir_2022_2555_art_2_1)]]).
test(a_turnover_above_the_ceiling_asks_for_the_balance_sheet) :-
    findall(Size - Citations, size_class([attribute(staff_headcount, 100), attribute(annual_turnover_eur, 60000000)], Size, Citations), [indeterminate([annual_balance_sheet_total_eur]) - []]).
test(both_figures_above_the_ceilings_settle_large_without_the_headcount) :-
    findall(Size - Citations, size_class([attribute(annual_turnover_eur, 50000001), attribute(annual_balance_sheet_total_eur, 43000001)], Size, Citations), [large_enterprise - [cite(eu_dir_2022_2555_art_2_1)]]).
test(a_dora_exemption_alone_settles_out_of_scope) :-
    findall(Result - Citations, scope_decision([attribute(exempted_from_dora_scope_by_member_state, true)], Result, Citations), [out_of_scope - [cite(eu_dir_2022_2555_art_2_10)]]).
test(the_baseline_profile_yields_exactly_one_status) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    findall(Status, nis2_scope_entity_class_status(Profile, Status), Statuses),
    Statuses == [out_of_scope].
test(the_verdict_carries_a_citation) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    decide_nis2_scope_entity_class(Profile, nis2_scope_entity_class_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_verdict_is_the_class_answer) :-
    nis2_scope_entity_class_profile_for(top_level_domain_registry, Profile),
    findall(Verdict, decide_nis2_scope_entity_class(Profile, Verdict), [nis2_scope_entity_class_verdict(essential_entity, [cite(eu_dir_2022_2555_art_3_1_b)])]).

cp_test_names([every_tabled_subject_gets_exactly_its_size, every_tabled_subject_gets_exactly_its_scope_and_citations, every_tabled_subject_gets_exactly_its_class_and_citations, a_missing_critical_entity_key_is_named_for_scope_and_class, an_unsure_annex_type_that_decides_the_scope_refers_to_article_2_1, an_unsure_annex_i_type_that_decides_only_the_class_refers_to_article_3_1_a, an_unknown_key_gives_input_problems_alone, a_small_headcount_and_turnover_settle_a_microenterprise, a_balance_sheet_at_the_ceiling_settles_medium_without_the_turnover, a_turnover_above_the_ceiling_asks_for_the_balance_sheet, both_figures_above_the_ceilings_settle_large_without_the_headcount, a_dora_exemption_alone_settles_out_of_scope, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_verdict_is_the_class_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
