% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [decide_dora_ctpp_designation/2, dora_ctpp_designation_status/2, dora_ctpp_designation_checklist/2, dora_ctpp_designation_decision_resolvable/1, dora_ctpp_designation_status_values/1]).
:- use_module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_subject/1, dora_ctpp_designation_profile_for/2, dora_ctpp_designation_assess/2]).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [ctpp_designation_criteria_status/3, ctpp_step_1_indicators/3, ctpp_lead_overseer/3, ctpp_designated_provider_duties/3]).
:- use_module(m__eu_dora_ctpp_designation_queries, [dora_ctpp_designation_what_if/4]).

expected_status(fulfilling_provider, step_1_sub_criteria_fulfilled).
expected_status(financial_entity_provider, designation_not_applicable(financial_entity)).
expected_status(exempted_payment_institution_provider, designation_not_applicable(financial_entity)).
expected_status(not_an_ict_provider, not_an_ict_third_party_service_provider).
expected_status(oversight_framework_provider, designation_not_applicable(article_127_2_tfeu_oversight_framework)).
expected_status(intra_group_provider, designation_not_applicable(ict_intra_group_service_provider)).
expected_status(single_member_state_provider, designation_not_applicable(single_member_state_provider)).
expected_status(solely_one_member_state_entities_active_elsewhere, step_1_sub_criteria_fulfilled).
expected_status(entity_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
expected_status(asset_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
expected_status(shares_met_in_different_categories, step_1_sub_criteria_not_fulfilled).
expected_status(other_systemically_important_score_above_floor, step_1_sub_criteria_fulfilled).
expected_status(other_systemically_important_score_at_floor, step_1_sub_criteria_not_fulfilled).
expected_status(three_other_systemically_important_institutions, step_1_sub_criteria_fulfilled).
expected_status(two_other_systemically_important_institutions, step_1_sub_criteria_not_fulfilled).
expected_status(three_other_systemic_entities_served, step_1_sub_criteria_fulfilled).
expected_status(two_other_systemic_entities_served, step_1_sub_criteria_not_fulfilled).
expected_status(difficult_migration_share_at_threshold, step_1_sub_criteria_fulfilled).
expected_status(difficult_migration_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
expected_status(without_alternative_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
expected_status(pooled_payment_institutions, step_1_sub_criteria_fulfilled).
expected_status(payment_institution_record_alone, step_1_sub_criteria_not_fulfilled).
expected_status(exempted_payment_institution_record_only, step_1_sub_criteria_fulfilled).
expected_status(entity_type_missing, indeterminate([dora_entity_type])).
expected_status(oversight_framework_fact_missing, indeterminate([provider_subject_to_article_127_2_tfeu_oversight_framework])).
expected_status(intra_group_fact_missing, indeterminate([provider_is_ict_intra_group_service_provider])).
expected_status(point_iv_fact_missing, indeterminate([provider_provides_ict_services_solely_in_one_member_state])).
expected_status(float_count_given, input_problems([wrong_type(g_sii_served_count)])).
expected_status(directive_2013_36_exempted_type_given, input_problems([wrong_type(dora_entity_type)])).
expected_status(duplicate_key_given, input_problems([duplicate_key(g_sii_served_count)])).
expected_status(unknown_key_given, input_problems([unknown_key(annual_turnover)])).
expected_status(lead_overseer_two_way_tie, step_1_sub_criteria_fulfilled).
expected_status(lead_overseer_one_below_tie, step_1_sub_criteria_fulfilled).
expected_status(lead_overseer_one_above_tie, step_1_sub_criteria_fulfilled).
expected_status(lead_overseer_three_way_tie, step_1_sub_criteria_fulfilled).
expected_status(not_designated_provider, step_1_sub_criteria_fulfilled).
expected_status(designated_provider_outside_group_in_union, step_1_sub_criteria_fulfilled).

near_miss_pair(fulfilling_provider, financial_entity_provider).
near_miss_pair(fulfilling_provider, not_an_ict_provider).
near_miss_pair(fulfilling_provider, oversight_framework_provider).
near_miss_pair(fulfilling_provider, intra_group_provider).
near_miss_pair(solely_one_member_state_entities_active_elsewhere, single_member_state_provider).
near_miss_pair(fulfilling_provider, entity_share_one_below_threshold).
near_miss_pair(fulfilling_provider, asset_share_one_below_threshold).
near_miss_pair(fulfilling_provider, shares_met_in_different_categories).
near_miss_pair(other_systemically_important_score_above_floor, other_systemically_important_score_at_floor).
near_miss_pair(three_other_systemically_important_institutions, two_other_systemically_important_institutions).
near_miss_pair(three_other_systemic_entities_served, two_other_systemic_entities_served).
near_miss_pair(difficult_migration_share_at_threshold, difficult_migration_share_one_below_threshold).
near_miss_pair(fulfilling_provider, without_alternative_share_one_below_threshold).
near_miss_pair(pooled_payment_institutions, payment_institution_record_alone).

expected_indicators(fulfilling_provider, step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])).
expected_indicators(financial_entity_provider, step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])).
expected_indicators(pooled_payment_institutions, step_1_indicators([sub_criteria_1_1_and_1_2([payment_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])).
expected_indicators(payment_institution_record_alone, step_1_indicators([sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])).
expected_indicators(exempted_payment_institution_record_only, step_1_indicators([sub_criteria_1_1_and_1_2([exempted_payment_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])).
expected_indicators(difficult_migration_share_at_threshold, step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_2([credit_institution])])).
expected_indicators(two_other_systemically_important_institutions, step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_2, sub_criterion_4_1([credit_institution])])).
expected_indicators(float_count_given, input_problems([wrong_type(g_sii_served_count)])).

expected_lead_overseer(fulfilling_provider, lead_overseer(eba), [cite(eu_reg_2022_2554_art_31_1_b)]).
expected_lead_overseer(lead_overseer_two_way_tie, lead_overseer_tied([eba, eiopa]), [cite(eu_reg_2022_2554_art_31_1_b)]).
expected_lead_overseer(lead_overseer_one_below_tie, lead_overseer(eba), [cite(eu_reg_2022_2554_art_31_1_b)]).
expected_lead_overseer(lead_overseer_one_above_tie, lead_overseer(eiopa), [cite(eu_reg_2022_2554_art_31_1_b)]).
expected_lead_overseer(lead_overseer_three_way_tie, lead_overseer_tied([eba, eiopa, esma]), [cite(eu_reg_2022_2554_art_31_1_b)]).
expected_lead_overseer(entity_type_missing, indeterminate([total_assets_of_users_within_eba_responsibility]), []).

expected_duties(fulfilling_provider, required([designate_coordination_point, notify_financial_entities_of_designation, notify_lead_overseer_of_subsidiary_management_changes]), [cite(eu_reg_2022_2554_art_31_4), cite(eu_reg_2022_2554_art_31_5), cite(eu_reg_2022_2554_art_31_13)]).
expected_duties(not_designated_provider, not_designated_as_critical, [cite(eu_reg_2022_2554_art_31_1_a)]).
expected_duties(designated_provider_outside_group_in_union, required([notify_financial_entities_of_designation]), [cite(eu_reg_2022_2554_art_31_5)]).
expected_duties(entity_type_missing, indeterminate([provider_designated_as_critical]), []).

step_1_citations([cite(eu_reg_2022_2554_art_31_1_a), cite(eu_reg_2022_2554_art_31_2), cite(eu_reg_2022_2554_art_31_3), cite(eu_reg_2024_1502_art_1_1), cite(eu_reg_2024_1502_art_1_2), cite(eu_reg_2024_1502_art_2_1), cite(eu_reg_2024_1502_art_2_4), cite(eu_reg_2024_1502_art_3_1), cite(eu_reg_2024_1502_art_3_2), cite(eu_reg_2024_1502_art_3_3), cite(eu_reg_2024_1502_art_5_1), cite(eu_reg_2024_1502_art_5_4)]).

same_citations(Actual, Expected) :-
    clausal_msort(Actual, SortedActual),
    clausal_msort(Expected, SortedExpected),
    SortedActual == SortedExpected.

subject_gets_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Result, dora_ctpp_designation_assess(Subject, dora_ctpp_designation_verdict(Result, _)), Results),
    Results == [Expected].

subject_has_cited_checklist(Subject) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    dora_ctpp_designation_checklist(Profile, [FirstItem|OtherItems]),
    maplist(cited_item, [FirstItem|OtherItems]).

cited_item(item(_, _, cite(_))).

subject_citations_fit(Subject) :-
    dora_ctpp_designation_assess(Subject, dora_ctpp_designation_verdict(Result, Citations)),
    citations_fit(Result, Citations).

citations_fit(indeterminate(_), []).
citations_fit(input_problems(_), []).
citations_fit(Result, [_|_]) :-
    final_result(Result).

final_result(designation_not_applicable(_)).
final_result(not_an_ict_third_party_service_provider).
final_result(step_1_sub_criteria_fulfilled).
final_result(step_1_sub_criteria_not_fulfilled).

subject_status_in_vocabulary(Subject) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    dora_ctpp_designation_status(Profile, Status),
    dora_ctpp_designation_status_values(StatusValues),
    member(Status, StatusValues).

subject_resolvable(Subject) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    dora_ctpp_designation_decision_resolvable(Profile).

near_miss_differs(Positive - Control) :-
    dora_ctpp_designation_assess(Positive, dora_ctpp_designation_verdict(PositiveResult, _)),
    dora_ctpp_designation_assess(Control, dora_ctpp_designation_verdict(ControlResult, _)),
    expected_status(Positive, PositiveResult),
    expected_status(Control, ControlResult),
    dif(PositiveResult, ControlResult).

subject_answers_once_per_query(Subject) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(StatusResult - StatusCitations, ctpp_designation_criteria_status(Profile, StatusResult, StatusCitations), StatusAnswers),
    length(StatusAnswers, 1),
    findall(IndicatorResult - IndicatorCitations, ctpp_step_1_indicators(Profile, IndicatorResult, IndicatorCitations), IndicatorAnswers),
    length(IndicatorAnswers, 1),
    findall(OverseerResult - OverseerCitations, ctpp_lead_overseer(Profile, OverseerResult, OverseerCitations), OverseerAnswers),
    length(OverseerAnswers, 1),
    findall(DutiesResult - DutiesCitations, ctpp_designated_provider_duties(Profile, DutiesResult, DutiesCitations), DutiesAnswers),
    length(DutiesAnswers, 1).

indicators_match(Subject) :-
    expected_indicators(Subject, Expected),
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Result, ctpp_step_1_indicators(Profile, Result, _), Results),
    Results == [Expected].

lead_overseer_matches(Subject) :-
    expected_lead_overseer(Subject, Expected, ExpectedCitations),
    dora_ctpp_designation_profile_for(Subject, Profile),
    ctpp_lead_overseer(Profile, Result, Citations),
    Result == Expected,
    same_citations(Citations, ExpectedCitations).

duties_match(Subject) :-
    expected_duties(Subject, Expected, ExpectedCitations),
    dora_ctpp_designation_profile_for(Subject, Profile),
    ctpp_designated_provider_duties(Profile, Result, Citations),
    Result == Expected,
    same_citations(Citations, ExpectedCitations).

all_subjects(Subjects) :-
    findall(Subject, dora_ctpp_designation_subject(Subject), Subjects).

test(every_subject_resolves_to_its_expected_status) :-
    all_subjects(Subjects),
    Subjects = [_|_],
    maplist(subject_gets_expected_status, Subjects).
test(every_subject_has_a_non_empty_cited_checklist) :-
    all_subjects(Subjects),
    maplist(subject_has_cited_checklist, Subjects).
test(every_final_answer_is_cited_and_every_status_compound_is_not) :-
    all_subjects(Subjects),
    maplist(subject_citations_fit, Subjects).
test(every_status_is_in_the_verdict_vocabulary) :-
    all_subjects(Subjects),
    maplist(subject_status_in_vocabulary, Subjects).
test(every_subject_is_resolvable) :-
    all_subjects(Subjects),
    maplist(subject_resolvable, Subjects).
test(every_query_answers_exactly_once_for_every_subject) :-
    all_subjects(Subjects),
    maplist(subject_answers_once_per_query, Subjects).
test(every_near_miss_control_gets_the_opposite_verdict) :-
    findall(Positive - Control, near_miss_pair(Positive, Control), Pairs),
    Pairs = [_|_],
    maplist(near_miss_differs, Pairs).
test(every_expected_indicator_answer_holds) :-
    findall(Subject, expected_indicators(Subject, _), Subjects),
    maplist(indicators_match, Subjects).
test(every_expected_lead_overseer_answer_holds) :-
    findall(Subject, expected_lead_overseer(Subject, _, _), Subjects),
    maplist(lead_overseer_matches, Subjects).
test(every_expected_duties_answer_holds) :-
    findall(Subject, expected_duties(Subject, _, _), Subjects),
    maplist(duties_match, Subjects).
test(the_fulfilling_provider_cites_the_step_1_list) :-
    dora_ctpp_designation_assess(fulfilling_provider, dora_ctpp_designation_verdict(step_1_sub_criteria_fulfilled, Citations)),
    step_1_citations(Expected),
    same_citations(Citations, Expected).
test(an_unfulfilled_provider_cites_the_same_step_1_list) :-
    dora_ctpp_designation_assess(entity_share_one_below_threshold, dora_ctpp_designation_verdict(step_1_sub_criteria_not_fulfilled, Citations)),
    step_1_citations(Expected),
    same_citations(Citations, Expected).
test(a_financial_entity_is_excluded_under_point_i) :-
    dora_ctpp_designation_assess(financial_entity_provider, dora_ctpp_designation_verdict(designation_not_applicable(financial_entity), Citations)),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_i)]).
test(a_single_member_state_provider_is_excluded_under_point_iv) :-
    dora_ctpp_designation_assess(single_member_state_provider, dora_ctpp_designation_verdict(designation_not_applicable(single_member_state_provider), Citations)),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_iv)]).
test(an_undertaking_of_no_listed_type_is_not_a_provider) :-
    dora_ctpp_designation_assess(not_an_ict_provider, dora_ctpp_designation_verdict(not_an_ict_third_party_service_provider, Citations)),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_31_1_a)]).
test(a_score_of_3001_fulfils) :-
    dora_ctpp_designation_assess(other_systemically_important_score_above_floor, dora_ctpp_designation_verdict(step_1_sub_criteria_fulfilled, _)).
test(pooled_payment_institutions_are_named_by_the_main_atom) :-
    dora_ctpp_designation_profile_for(pooled_payment_institutions, Profile),
    ctpp_step_1_indicators(Profile, step_1_indicators([sub_criteria_1_1_and_1_2([payment_institution])|_]), _).
test(a_synonym_record_alone_is_named_by_the_synonym) :-
    dora_ctpp_designation_profile_for(exempted_payment_institution_record_only, Profile),
    ctpp_step_1_indicators(Profile, step_1_indicators([sub_criteria_1_1_and_1_2([exempted_payment_institution])|_]), _).
test(the_directive_2013_36_atom_is_a_wrong_type) :-
    dora_ctpp_designation_assess(directive_2013_36_exempted_type_given, dora_ctpp_designation_verdict(input_problems([wrong_type(dora_entity_type)]), [])).
test(the_first_fact_of_point_iv_is_asked) :-
    dora_ctpp_designation_assess(point_iv_fact_missing, dora_ctpp_designation_verdict(indeterminate([provider_provides_ict_services_solely_in_one_member_state]), [])).
test(what_if_the_provider_were_a_credit_institution) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_what_if(Profile, dora_entity_type, credit_institution, Status),
    Status == designation_not_applicable.
test(what_if_the_entities_served_were_active_elsewhere) :-
    dora_ctpp_designation_profile_for(single_member_state_provider, Profile),
    dora_ctpp_designation_what_if(Profile, financial_entities_served_are_active_only_in_that_member_state, false, Status),
    Status == step_1_sub_criteria_fulfilled.
test(what_if_with_a_float_value_is_refused) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_what_if(Profile, g_sii_served_count, 2.0, Status),
    Status == input_problems.

test(the_fulfilling_provider_is_not_found_unfulfilled, fail) :-
    dora_ctpp_designation_assess(fulfilling_provider, dora_ctpp_designation_verdict(step_1_sub_criteria_not_fulfilled, _)).
test(an_entity_share_one_below_ten_percent_is_not_fulfilled, fail) :-
    dora_ctpp_designation_assess(entity_share_one_below_threshold, dora_ctpp_designation_verdict(step_1_sub_criteria_fulfilled, _)).
test(a_financial_entity_is_not_fulfilled, fail) :-
    dora_ctpp_designation_assess(financial_entity_provider, dora_ctpp_designation_verdict(step_1_sub_criteria_fulfilled, _)).
test(point_iv_needs_both_facts, fail) :-
    dora_ctpp_designation_assess(solely_one_member_state_entities_active_elsewhere, dora_ctpp_designation_verdict(designation_not_applicable(_), _)).
test(a_score_of_exactly_3000_does_not_fulfil, fail) :-
    dora_ctpp_designation_assess(other_systemically_important_score_at_floor, dora_ctpp_designation_verdict(step_1_sub_criteria_fulfilled, _)).
test(the_directive_2013_36_atom_is_never_a_financial_entity, fail) :-
    dora_ctpp_designation_assess(directive_2013_36_exempted_type_given, dora_ctpp_designation_verdict(designation_not_applicable(financial_entity), _)).
test(a_two_way_tie_names_no_single_overseer, fail) :-
    dora_ctpp_designation_profile_for(lead_overseer_two_way_tie, Profile),
    ctpp_lead_overseer(Profile, lead_overseer(_), _).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_a_non_empty_cited_checklist, every_final_answer_is_cited_and_every_status_compound_is_not, every_status_is_in_the_verdict_vocabulary, every_subject_is_resolvable, every_query_answers_exactly_once_for_every_subject, every_near_miss_control_gets_the_opposite_verdict, every_expected_indicator_answer_holds, every_expected_lead_overseer_answer_holds, every_expected_duties_answer_holds, the_fulfilling_provider_cites_the_step_1_list, an_unfulfilled_provider_cites_the_same_step_1_list, a_financial_entity_is_excluded_under_point_i, a_single_member_state_provider_is_excluded_under_point_iv, an_undertaking_of_no_listed_type_is_not_a_provider, a_score_of_3001_fulfils, pooled_payment_institutions_are_named_by_the_main_atom, a_synonym_record_alone_is_named_by_the_synonym, the_directive_2013_36_atom_is_a_wrong_type, the_first_fact_of_point_iv_is_asked, what_if_the_provider_were_a_credit_institution, what_if_the_entities_served_were_active_elsewhere, what_if_with_a_float_value_is_refused]).
cp_test_fail_names([the_fulfilling_provider_is_not_found_unfulfilled, an_entity_share_one_below_ten_percent_is_not_fulfilled, a_financial_entity_is_not_fulfilled, point_iv_needs_both_facts, a_score_of_exactly_3000_does_not_fulfil, the_directive_2013_36_atom_is_never_a_financial_entity, a_two_way_tie_names_no_single_overseer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
