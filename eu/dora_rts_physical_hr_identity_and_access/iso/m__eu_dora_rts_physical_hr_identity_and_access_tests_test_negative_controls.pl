% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).

with_value([], _, _, []).
with_value([attribute(ProfileKey, _)|Remaining], ProfileKey, Value, [attribute(ProfileKey, Value)|Replaced]) :-
    with_value(Remaining, ProfileKey, Value, Replaced).
with_value([attribute(OtherKey, OtherValue)|Remaining], ProfileKey, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, ProfileKey),
    with_value(Remaining, ProfileKey, Value, Replaced).

without_key([], _, []).
without_key([attribute(ProfileKey, _)|Remaining], ProfileKey, Kept) :-
    without_key(Remaining, ProfileKey, Kept).
without_key([attribute(OtherKey, OtherValue)|Remaining], ProfileKey, [attribute(OtherKey, OtherValue)|Kept]) :-
    dif(OtherKey, ProfileKey),
    without_key(Remaining, ProfileKey, Kept).

failed_with_absent_profile(Profile) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Failed),
    without_key(Failed, dedicated_accounts_used_for_administrative_tasks_where_possible, Profile).

failed_and_settled_profile(Profile) :-
    dora_rts_physical_hr_identity_and_access_profile_for(failed_and_unsure, Unsure),
    with_value(Unsure, physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, true, Profile).

test(the_status_table_has_the_three_final_atoms) :-
    dora_rts_physical_hr_identity_and_access_status_values(StatusValues),
    StatusValues == [complete, incomplete, simplified_framework_entity].
test(complete_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, complete, _).
test(incomplete_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, incomplete, _).
test(incomplete_before_absent_positive) :-
    failed_with_absent_profile(Profile),
    physical_hr_identity_and_access_duties_complete(Profile, incomplete, _).
test(gate_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(absent_duty_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(absent_before_unsure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, indeterminate([access_control_policy_uses_strong_authentication_methods_where_required]), []).
test(referral_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(unsure_without_failure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b)), [inputs_relied_on(_)]), []).
test(outstanding_absent_route_positive) :-
    failed_with_absent_profile(Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate([dedicated_accounts_used_for_administrative_tasks_where_possible]), []).
test(outstanding_referral_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(failed_and_unsure, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, needs_legal_review(open_textured(physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, cite(eu_reg_2024_1774_art_18_1)), [inputs_relied_on(_)]), []).
test(outstanding_referral_route_settled_lists_the_duty) :-
    failed_and_settled_profile(Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([automated_privileged_access_management]), [cite(eu_reg_2024_1774_art_21)]).
test(none_outstanding_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).
test(outstanding_list_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([protection_of_premises_data_centres_and_sensitive_areas]), _).
test(required_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(_), _).
test(required_gate_absent_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile),
    physical_hr_identity_and_access_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(input_problems_route_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(unknown_key_given, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, input_problems([unknown_key(turnover_band)]), []).
test(gate_unsure_is_wrong_type_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_given_unsure, Profile),
    physical_hr_identity_and_access_duties_required(Profile, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(duplicate_gate_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(duplicate_gate_key, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]), []).
test(facade_status_positive) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, incomplete).

test(complete_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, complete, _).
test(incomplete_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, incomplete, _).
test(incomplete_before_absent_near_miss, fail) :-
    failed_with_absent_profile(Profile),
    physical_hr_identity_and_access_duties_complete(Profile, indeterminate(_), _).
test(gate_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, simplified_framework_entity, _).
test(gate_absent_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, indeterminate(_), _).
test(absent_duty_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(unsure_without_failure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, indeterminate(_), _).
test(referral_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(failed_and_unsure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(_, _), _).
test(outstanding_absent_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate(_), _).
test(outstanding_referral_route_near_miss, fail) :-
    failed_and_settled_profile(Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, needs_legal_review(_, _), _).
test(none_outstanding_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).
test(outstanding_list_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(_), _).
test(outstanding_never_cites_the_paragraph_of_a_point, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(_), Citations),
    member(cite(eu_reg_2024_1774_art_18_2), Citations).
test(required_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(_), _).
test(required_gate_absent_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, indeterminate(_), _).
test(input_problems_route_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, input_problems(_), _).
test(gate_unsure_is_wrong_type_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, input_problems(_), _).
test(duplicate_gate_is_never_also_wrong_type, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(duplicate_gate_key, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, input_problems(Problems), _),
    member(wrong_type(_), Problems).
test(facade_status_near_miss, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, incomplete).

cp_test_names([the_status_table_has_the_three_final_atoms, complete_route_positive, incomplete_route_positive, incomplete_before_absent_positive, gate_route_positive, gate_absent_route_positive, absent_duty_route_positive, referral_route_positive, outstanding_absent_route_positive, outstanding_referral_route_positive, outstanding_referral_route_settled_lists_the_duty, none_outstanding_route_positive, outstanding_list_route_positive, required_route_positive, required_gate_absent_route_positive, input_problems_route_positive, gate_unsure_is_wrong_type_positive, duplicate_gate_positive, facade_status_positive]).
cp_test_fail_names([complete_route_near_miss, incomplete_route_near_miss, incomplete_before_absent_near_miss, gate_route_near_miss, gate_absent_route_near_miss, absent_duty_route_near_miss, referral_route_near_miss, outstanding_absent_route_near_miss, outstanding_referral_route_near_miss, none_outstanding_route_near_miss, outstanding_list_route_near_miss, outstanding_never_cites_the_paragraph_of_a_point, required_route_near_miss, required_gate_absent_route_near_miss, input_problems_route_near_miss, gate_unsure_is_wrong_type_near_miss, duplicate_gate_is_never_also_wrong_type, facade_status_near_miss]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
