% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).
test(incomplete_holds_bound_for_a_false_duty) :-
    dora_rts_physical_hr_identity_and_access_profile_for(clear_desk_policy_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, incomplete).
test(complete_bound_with_its_fixed_citations) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, complete, [cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)]).
test(required_bound_with_every_duty_in_duty_order) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_not_performed, AllFalse),
    physical_hr_identity_and_access_duties_outstanding(AllFalse, outstanding(Duties), _),
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(Duties), _).
test(outstanding_bound_with_its_point_citation) :-
    dora_rts_physical_hr_identity_and_access_profile_for(reporting_channels_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([staff_aware_of_reporting_channels]), [cite(eu_reg_2024_1774_art_19_b_ii)]).
test(referral_bound_with_every_pair_in_key_order) :-
    dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_unsure, Profile),
    findall(Key - Value, member(attribute(Key, Value), Profile), Pairs),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(Pairs)]), []).
test(a_non_list_profile_is_wrong_type_bound) :-
    dora_rts_physical_hr_identity_and_access_input_problems(not_an_attribute_list, [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type_bound) :-
    dora_rts_physical_hr_identity_and_access_input_problems(_Profile, [wrong_type(profile)]).
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(colour, _Value)], [unknown_key(colour)]).
test(an_unbound_contract_value_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, _Value)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(a_float_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(access_control_policy_contains_segregation_of_duties, 1.0)], [wrong_type(access_control_policy_contains_segregation_of_duties)]).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(equal_repeated_values_are_a_duplicate_only) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, false)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(repeated_bad_values_are_a_duplicate_only) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure), attribute(financial_entity_is_article_16_1_entity, 7)], [duplicate_key(financial_entity_is_article_16_1_entity)]).

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_physical_hr_identity_and_access_status(Profile, Other).
test(complete_bound_with_the_gate_citation_is_rejected, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, complete, [cite(eu_reg_2022_2554_art_16_1)]).
test(outstanding_bound_with_the_paragraph_citation_is_rejected, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(reporting_channels_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([staff_aware_of_reporting_channels]), [cite(eu_reg_2024_1774_art_19)]).

cp_test_names([status_holds_with_the_verdict_bound, incomplete_holds_bound_for_a_false_duty, complete_bound_with_its_fixed_citations, required_bound_with_every_duty_in_duty_order, outstanding_bound_with_its_point_citation, referral_bound_with_every_pair_in_key_order, a_non_list_profile_is_wrong_type_bound, an_unbound_profile_is_wrong_type_bound, an_unknown_key_value_is_not_checked, an_unbound_contract_value_is_wrong_type, a_float_is_wrong_type, an_unbound_key_is_named_as_given, the_same_unbound_key_twice_is_one_key, equal_repeated_values_are_a_duplicate_only, repeated_bad_values_are_a_duplicate_only]).
cp_test_fail_names([every_other_bound_status_is_rejected, complete_bound_with_the_gate_citation_is_rejected, outstanding_bound_with_the_paragraph_citation_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
