% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [data_act_exceptional_need_data_sharing_status_values/1, exceptional_need_status/3, data_request_requirements_status/3, data_holder_duty_status/3, decline_period_status/3, personal_data_treatment_status/3, compensation_status/3, received_data_act_status/3, received_data_erasure_status/3, cross_border_notification_status/3]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_profile_for/2]).

duty_status(Subject, Status) :-
    data_act_exceptional_need_data_sharing_profile_for(Subject, Profile),
    data_holder_duty_status(Profile, Status, _Citations).

request_profile(RequesterKind, Online, [attribute(requester_kind, RequesterKind), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(data_requested_include_personal_data, false), attribute(request_specifies_data_and_metadata, true), attribute(request_demonstrates_exceptional_need, true), attribute(request_explains_purpose_use_and_duration, true), attribute(request_specifies_expected_erasure_if_possible, true), attribute(request_justifies_choice_of_data_holder, true), attribute(request_specifies_bodies_and_third_parties_to_share_with, true), attribute(request_states_legal_provision_allocating_task, true), attribute(request_specifies_both_deadlines, true), attribute(request_makes_best_efforts_against_data_holder_liability, true), attribute(request_in_writing_clear_and_plain, true), attribute(request_specific_and_within_data_holder_control, true), attribute(request_proportionate_and_duly_justified, true), attribute(request_respects_data_holder_legitimate_aims, true), attribute(request_informs_of_penalties, true), attribute(request_made_available_online, Online)]).

test(the_status_table_has_a_near_miss_atom) :-
    data_act_exceptional_need_data_sharing_status_values(StatusValues),
    StatusValues = [_, _|_].
test(public_emergency_duty_positive) :-
    duty_status(duty_public_emergency_must_be_made_available, data_must_be_made_available).
test(public_emergency_duty_not_reasoned_has_no_duty) :-
    duty_status(duty_request_not_duly_reasoned_no_duty, no_duty).
test(union_body_duty_positive) :-
    duty_status(duty_union_body_must_be_made_available, data_must_be_made_available).
test(other_requester_is_not_applicable) :-
    duty_status(duty_other_requester_not_applicable, not_applicable).
test(law_enforcement_is_not_applicable) :-
    duty_status(duty_law_enforcement_not_applicable, not_applicable).
test(natural_person_holder_is_not_applicable) :-
    duty_status(duty_natural_person_holder_not_applicable, not_applicable).
test(need_not_limited_has_no_duty) :-
    duty_status(duty_need_not_limited_no_duty, no_duty).
test(other_need_duty_positive) :-
    duty_status(duty_other_need_must_be_made_available, data_must_be_made_available).
test(other_need_small_enterprise_has_no_duty) :-
    duty_status(duty_other_need_small_enterprise_no_duty, no_duty).
test(other_need_personal_data_has_no_duty) :-
    duty_status(duty_other_need_personal_data_no_duty, no_duty).
test(statistics_relief_public_sector_body_positive) :-
    duty_status(duty_statistics_relief_public_sector_body_must_be_made_available, data_must_be_made_available).
test(statistics_relief_commission_has_no_duty) :-
    duty_status(duty_statistics_relief_commission_no_duty, no_duty).
test(article_17_ground_positive) :-
    duty_status(duty_article_17_unmet_may_be_declined, request_may_be_declined).
test(control_ground_positive) :-
    duty_status(duty_no_control_may_be_declined, request_may_be_declined).
test(earlier_request_ground_positive) :-
    duty_status(duty_earlier_similar_request_may_be_declined, request_may_be_declined).
test(absent_reasons_are_indeterminate) :-
    duty_status(duty_reasons_absent_indeterminate, indeterminate([request_duly_reasoned])).
test(unsure_reasons_go_to_a_lawyer) :-
    duty_status(duty_reasons_unsure_needs_legal_review, needs_legal_review(open_textured(request_duly_reasoned, cite(eu_reg_2023_2854_art_14_t1)), _Context)).
test(an_unlisted_key_is_an_input_problem) :-
    duty_status(duty_unlisted_key_input_problem, input_problems([unknown_key(request_reference_number)])).
test(public_emergency_need_positive) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    exceptional_need_status(Profile, exceptional_need_public_emergency, _Citations).
test(need_not_limited_is_no_exceptional_need) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_need_not_limited_no_duty, Profile),
    exceptional_need_status(Profile, no_exceptional_need, _Citations).
test(commission_request_meets_requirements) :-
    request_profile(commission, true, Profile),
    data_request_requirements_status(Profile, request_meets_requirements, [cite(eu_reg_2023_2854_art_17_1), cite(eu_reg_2023_2854_art_17_2)]).
test(commission_request_not_online_falls_short) :-
    request_profile(commission, false, Profile),
    data_request_requirements_status(Profile, request_does_not_meet_requirements, _Citations).
test(decline_at_the_limit_is_in_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile),
    decline_period_status(Profile, decline_in_time, _Citations).
test(decline_one_day_over_is_out_of_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_beyond_limit, Profile),
    decline_period_status(Profile, decline_out_of_time, _Citations).
test(decline_with_undue_delay_is_out_of_time) :-
    decline_period_status([attribute(request_made_under, article_15_1_b), attribute(working_days_from_receipt_to_decline, 3), attribute(decline_without_undue_delay, false)], decline_out_of_time, _Citations).
test(disclosed_personal_data_are_pseudonymised) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, true)], pseudonymise, [cite(eu_reg_2023_2854_art_18_4)]).
test(undisclosed_personal_data_are_anonymised) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, false)], anonymise, _Citations).
test(no_personal_data_is_not_applicable) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, false)], not_applicable, _Citations).
test(emergency_data_from_a_large_holder_are_free) :-
    compensation_status([attribute(request_made_under, article_15_1_a), attribute(data_holder_is_micro_or_small_enterprise, false)], free_of_charge, [cite(eu_reg_2023_2854_art_20_1)]).
test(emergency_data_from_a_small_holder_are_paid_if_claimed) :-
    compensation_status([attribute(request_made_under, article_15_1_a), attribute(data_holder_is_micro_or_small_enterprise, true)], fair_compensation_due_if_claimed, _Citations).
test(statistics_with_a_purchase_ban_get_no_compensation) :-
    compensation_status([attribute(request_made_under, article_15_1_b), attribute(task_is_official_statistics, true), attribute(purchase_not_allowed_by_national_law, true)], no_compensation, [cite(eu_reg_2023_2854_art_20_4)]).
test(statistics_without_a_ban_get_fair_compensation) :-
    compensation_status([attribute(request_made_under, article_15_1_b), attribute(task_is_official_statistics, true), attribute(purchase_not_allowed_by_national_law, false)], fair_compensation_due, _Citations).
test(compatible_own_use_is_permitted) :-
    received_data_act_status([attribute(received_data_act_kind, own_use), attribute(act_serves_competing_product, false), attribute(use_compatible_with_request_purpose, true)], use_permitted, _Citations).
test(incompatible_own_use_is_refused) :-
    received_data_act_status([attribute(received_data_act_kind, own_use), attribute(act_serves_competing_product, false), attribute(use_compatible_with_request_purpose, false)], use_not_permitted, _Citations).
test(delegation_by_public_agreement_is_permitted_with_notice) :-
    received_data_act_status([attribute(received_data_act_kind, making_available_to_delegated_third_party), attribute(act_serves_competing_product, false), attribute(delegation_by_publicly_available_agreement, true)], sharing_permitted_with_notice_to_data_holder, _Citations).
test(reuse_is_never_permitted) :-
    received_data_act_status([attribute(received_data_act_kind, making_available_for_reuse), attribute(act_serves_competing_product, false)], sharing_not_permitted, _Citations).
test(data_no_longer_necessary_must_be_erased) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, true), attribute(archiving_required_by_public_access_law, false)], erasure_and_notice_due, [cite(eu_reg_2023_2854_art_19_1_c)]).
test(archived_data_are_kept) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, true), attribute(archiving_required_by_public_access_law, true)], erasure_not_due, _Citations).
test(public_sector_body_abroad_notifies_first) :-
    cross_border_notification_status([attribute(requester_kind, public_sector_body), attribute(data_holder_established_in_other_member_state, true)], prior_notification_required, [cite(eu_reg_2023_2854_art_22_3)]).
test(public_sector_body_at_home_needs_no_notice) :-
    cross_border_notification_status([attribute(requester_kind, public_sector_body), attribute(data_holder_established_in_other_member_state, false)], no_prior_notification_required, _Citations).
test(other_requester_cross_border_is_not_applicable) :-
    cross_border_notification_status([attribute(requester_kind, other_requester)], not_applicable, _Citations).

test(public_emergency_duty_not_reasoned_is_not_a_duty, fail) :-
    duty_status(duty_request_not_duly_reasoned_no_duty, data_must_be_made_available).
test(other_requester_is_not_a_duty, fail) :-
    duty_status(duty_other_requester_not_applicable, data_must_be_made_available).
test(law_enforcement_is_not_a_duty, fail) :-
    duty_status(duty_law_enforcement_not_applicable, data_must_be_made_available).
test(natural_person_holder_is_not_a_duty, fail) :-
    duty_status(duty_natural_person_holder_not_applicable, data_must_be_made_available).
test(need_not_limited_is_not_a_duty, fail) :-
    duty_status(duty_need_not_limited_no_duty, data_must_be_made_available).
test(other_need_small_enterprise_is_not_a_duty, fail) :-
    duty_status(duty_other_need_small_enterprise_no_duty, data_must_be_made_available).
test(other_need_personal_data_is_not_a_duty, fail) :-
    duty_status(duty_other_need_personal_data_no_duty, data_must_be_made_available).
test(statistics_relief_commission_is_not_a_duty, fail) :-
    duty_status(duty_statistics_relief_commission_no_duty, data_must_be_made_available).
test(article_17_ground_is_not_a_duty, fail) :-
    duty_status(duty_article_17_unmet_may_be_declined, data_must_be_made_available).
test(control_ground_is_not_a_duty, fail) :-
    duty_status(duty_no_control_may_be_declined, data_must_be_made_available).
test(earlier_request_ground_is_not_a_duty, fail) :-
    duty_status(duty_earlier_similar_request_may_be_declined, data_must_be_made_available).
test(absent_reasons_are_not_a_duty, fail) :-
    duty_status(duty_reasons_absent_indeterminate, data_must_be_made_available).
test(unsure_reasons_are_not_indeterminate, fail) :-
    duty_status(duty_reasons_unsure_needs_legal_review, indeterminate(_Keys)).
test(an_unlisted_key_is_not_a_duty, fail) :-
    duty_status(duty_unlisted_key_input_problem, data_must_be_made_available).
test(need_not_limited_is_not_a_public_emergency_need, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_need_not_limited_no_duty, Profile),
    exceptional_need_status(Profile, exceptional_need_public_emergency, _Citations).
test(commission_request_not_online_does_not_meet, fail) :-
    request_profile(commission, false, Profile),
    data_request_requirements_status(Profile, request_meets_requirements, _Citations).
test(decline_one_day_over_is_not_in_time, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_beyond_limit, Profile),
    decline_period_status(Profile, decline_in_time, _Citations).
test(undisclosed_personal_data_are_not_pseudonymised, fail) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, false)], pseudonymise, _Citations).
test(emergency_data_from_a_small_holder_are_not_free, fail) :-
    compensation_status([attribute(request_made_under, article_15_1_a), attribute(data_holder_is_micro_or_small_enterprise, true)], free_of_charge, _Citations).
test(statistics_without_a_ban_are_not_uncompensated, fail) :-
    compensation_status([attribute(request_made_under, article_15_1_b), attribute(task_is_official_statistics, true), attribute(purchase_not_allowed_by_national_law, false)], no_compensation, _Citations).
test(incompatible_own_use_is_not_permitted_use, fail) :-
    received_data_act_status([attribute(received_data_act_kind, own_use), attribute(act_serves_competing_product, false), attribute(use_compatible_with_request_purpose, false)], use_permitted, _Citations).
test(archived_data_are_not_due_for_erasure, fail) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, true), attribute(archiving_required_by_public_access_law, true)], erasure_and_notice_due, _Citations).
test(public_sector_body_at_home_does_not_notify_first, fail) :-
    cross_border_notification_status([attribute(requester_kind, public_sector_body), attribute(data_holder_established_in_other_member_state, false)], prior_notification_required, _Citations).

cp_test_names([the_status_table_has_a_near_miss_atom, public_emergency_duty_positive, public_emergency_duty_not_reasoned_has_no_duty, union_body_duty_positive, other_requester_is_not_applicable, law_enforcement_is_not_applicable, natural_person_holder_is_not_applicable, need_not_limited_has_no_duty, other_need_duty_positive, other_need_small_enterprise_has_no_duty, other_need_personal_data_has_no_duty, statistics_relief_public_sector_body_positive, statistics_relief_commission_has_no_duty, article_17_ground_positive, control_ground_positive, earlier_request_ground_positive, absent_reasons_are_indeterminate, unsure_reasons_go_to_a_lawyer, an_unlisted_key_is_an_input_problem, public_emergency_need_positive, need_not_limited_is_no_exceptional_need, commission_request_meets_requirements, commission_request_not_online_falls_short, decline_at_the_limit_is_in_time, decline_one_day_over_is_out_of_time, decline_with_undue_delay_is_out_of_time, disclosed_personal_data_are_pseudonymised, undisclosed_personal_data_are_anonymised, no_personal_data_is_not_applicable, emergency_data_from_a_large_holder_are_free, emergency_data_from_a_small_holder_are_paid_if_claimed, statistics_with_a_purchase_ban_get_no_compensation, statistics_without_a_ban_get_fair_compensation, compatible_own_use_is_permitted, incompatible_own_use_is_refused, delegation_by_public_agreement_is_permitted_with_notice, reuse_is_never_permitted, data_no_longer_necessary_must_be_erased, archived_data_are_kept, public_sector_body_abroad_notifies_first, public_sector_body_at_home_needs_no_notice, other_requester_cross_border_is_not_applicable]).
cp_test_fail_names([public_emergency_duty_not_reasoned_is_not_a_duty, other_requester_is_not_a_duty, law_enforcement_is_not_a_duty, natural_person_holder_is_not_a_duty, need_not_limited_is_not_a_duty, other_need_small_enterprise_is_not_a_duty, other_need_personal_data_is_not_a_duty, statistics_relief_commission_is_not_a_duty, article_17_ground_is_not_a_duty, control_ground_is_not_a_duty, earlier_request_ground_is_not_a_duty, absent_reasons_are_not_a_duty, unsure_reasons_are_not_indeterminate, an_unlisted_key_is_not_a_duty, need_not_limited_is_not_a_public_emergency_need, commission_request_not_online_does_not_meet, decline_one_day_over_is_not_in_time, undisclosed_personal_data_are_not_pseudonymised, emergency_data_from_a_small_holder_are_not_free, statistics_without_a_ban_are_not_uncompensated, incompatible_own_use_is_not_permitted_use, archived_data_are_not_due_for_erasure, public_sector_body_at_home_does_not_notify_first]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
