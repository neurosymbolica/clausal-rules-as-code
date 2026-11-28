% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [decide_data_act_exceptional_need_data_sharing/2, data_act_exceptional_need_data_sharing_status/2, data_act_exceptional_need_data_sharing_checklist/2, data_act_exceptional_need_data_sharing_decision_resolvable/1, data_act_exceptional_need_data_sharing_status_values/1]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_subject/1, data_act_exceptional_need_data_sharing_profile_for/2, data_act_exceptional_need_data_sharing_assess/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [exceptional_need_status/3, data_request_requirements_status/3, data_holder_duty_status/3, decline_period_status/3, personal_data_treatment_status/3, compensation_status/3, received_data_act_status/3, received_data_erasure_status/3, cross_border_notification_status/3, data_act_exceptional_need_data_sharing_eligibility/2]).

expected_status(duty_public_emergency_must_be_made_available, data_must_be_made_available).
expected_status(duty_union_body_must_be_made_available, data_must_be_made_available).
expected_status(duty_other_requester_not_applicable, not_applicable).
expected_status(duty_law_enforcement_not_applicable, not_applicable).
expected_status(duty_natural_person_holder_not_applicable, not_applicable).
expected_status(duty_need_not_limited_no_duty, no_duty).
expected_status(duty_request_not_duly_reasoned_no_duty, no_duty).
expected_status(duty_article_17_unmet_may_be_declined, request_may_be_declined).
expected_status(duty_no_control_may_be_declined, request_may_be_declined).
expected_status(duty_earlier_similar_request_may_be_declined, request_may_be_declined).
expected_status(duty_other_need_must_be_made_available, data_must_be_made_available).
expected_status(duty_other_need_small_enterprise_no_duty, no_duty).
expected_status(duty_other_need_personal_data_no_duty, no_duty).
expected_status(duty_statistics_relief_public_sector_body_must_be_made_available, data_must_be_made_available).
expected_status(duty_statistics_relief_commission_no_duty, no_duty).
expected_status(duty_reasons_absent_indeterminate, indeterminate([request_duly_reasoned])).
expected_status(duty_reasons_unsure_needs_legal_review, needs_legal_review(open_textured(request_duly_reasoned, cite(eu_reg_2023_2854_art_14_t1)), [inputs_relied_on([requester_kind - public_sector_body, request_serves_law_enforcement_customs_or_taxation - false, data_holder_is_legal_person_not_public_sector_body - true, need_limited_in_time_and_scope - true, public_emergency_exists - true, data_necessary_to_respond_to_public_emergency - true, data_not_obtainable_by_alternative_means_in_time - true, request_duly_reasoned - unsure, request_meets_article_17_requirements - true, data_holder_has_control_over_requested_data - true, earlier_similar_request_not_erased - false])])).
expected_status(duty_unlisted_key_input_problem, input_problems([unknown_key(request_reference_number)])).
expected_status(decline_emergency_at_limit, indeterminate([requester_kind])).
expected_status(decline_emergency_beyond_limit, indeterminate([requester_kind])).
expected_status(decline_other_need_at_limit, indeterminate([requester_kind])).
expected_status(decline_other_need_beyond_limit, indeterminate([requester_kind])).

near_miss(duty_public_emergency_must_be_made_available, duty_other_requester_not_applicable).
near_miss(duty_public_emergency_must_be_made_available, duty_law_enforcement_not_applicable).
near_miss(duty_public_emergency_must_be_made_available, duty_natural_person_holder_not_applicable).
near_miss(duty_public_emergency_must_be_made_available, duty_need_not_limited_no_duty).
near_miss(duty_public_emergency_must_be_made_available, duty_request_not_duly_reasoned_no_duty).
near_miss(duty_public_emergency_must_be_made_available, duty_article_17_unmet_may_be_declined).
near_miss(duty_public_emergency_must_be_made_available, duty_no_control_may_be_declined).
near_miss(duty_public_emergency_must_be_made_available, duty_earlier_similar_request_may_be_declined).
near_miss(duty_public_emergency_must_be_made_available, duty_reasons_absent_indeterminate).
near_miss(duty_public_emergency_must_be_made_available, duty_reasons_unsure_needs_legal_review).
near_miss(duty_public_emergency_must_be_made_available, duty_unlisted_key_input_problem).
near_miss(duty_union_body_must_be_made_available, duty_other_requester_not_applicable).
near_miss(duty_other_need_must_be_made_available, duty_other_need_small_enterprise_no_duty).
near_miss(duty_other_need_must_be_made_available, duty_other_need_personal_data_no_duty).
near_miss(duty_statistics_relief_public_sector_body_must_be_made_available, duty_statistics_relief_commission_no_duty).

subject_status(Subject, Status) :-
    data_act_exceptional_need_data_sharing_assess(Subject, data_act_exceptional_need_data_sharing_verdict(Status, _Citations)).

test(every_subject_resolves_to_its_expected_status_once) :-
    findall(Subject - Status, (data_act_exceptional_need_data_sharing_subject(Subject), subject_status(Subject, Status)), Actual),
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    clausal_msort(Actual, Sorted),
    clausal_msort(Expected, Sorted).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, (data_act_exceptional_need_data_sharing_subject(Subject), data_act_exceptional_need_data_sharing_profile_for(Subject, Profile), data_act_exceptional_need_data_sharing_checklist(Profile, [_FirstItem|_OtherItems])), Checked),
    findall(Subject, data_act_exceptional_need_data_sharing_subject(Subject), Subjects),
    length(Subjects, Count),
    length(Checked, Count).
test(every_near_miss_control_gets_a_different_status) :-
    findall(Positive - Control, (near_miss(Positive, Control), subject_status(Positive, PositiveStatus), subject_status(Control, ControlStatus), dif(PositiveStatus, ControlStatus)), Differing),
    findall(Positive - Control, near_miss(Positive, Control), Pairs),
    length(Pairs, Count),
    length(Differing, Count).
test(every_subject_is_resolvable) :-
    findall(Subject, (data_act_exceptional_need_data_sharing_subject(Subject), data_act_exceptional_need_data_sharing_profile_for(Subject, Profile), data_act_exceptional_need_data_sharing_decision_resolvable(Profile)), Resolved),
    findall(Subject, data_act_exceptional_need_data_sharing_subject(Subject), Subjects),
    length(Subjects, Count),
    length(Resolved, Count).
test(the_public_emergency_duty_carries_its_citations) :-
    data_act_exceptional_need_data_sharing_assess(duty_public_emergency_must_be_made_available, Verdict),
    Verdict == data_act_exceptional_need_data_sharing_verdict(data_must_be_made_available, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)]).
test(the_public_emergency_duty_is_a_listed_status) :-
    subject_status(duty_public_emergency_must_be_made_available, Status),
    data_act_exceptional_need_data_sharing_status_values(StatusValues),
    member(Status, StatusValues).
test(the_status_call_agrees_with_the_verdict) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_article_17_unmet_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_status(Profile, Status),
    Status == request_may_be_declined.
test(a_decline_ground_cites_article_18_2) :-
    data_act_exceptional_need_data_sharing_assess(duty_no_control_may_be_declined, data_act_exceptional_need_data_sharing_verdict(request_may_be_declined, Citations)),
    Citations == [cite(eu_reg_2023_2854_art_18_2)].
test(the_commission_gets_no_statistics_relief) :-
    subject_status(duty_statistics_relief_commission_no_duty, Status),
    Status == no_duty.
test(law_enforcement_is_not_applicable_with_its_citations) :-
    data_act_exceptional_need_data_sharing_assess(duty_law_enforcement_not_applicable, Verdict),
    Verdict == data_act_exceptional_need_data_sharing_verdict(not_applicable, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)]).
test(a_status_compound_has_no_citations) :-
    data_act_exceptional_need_data_sharing_assess(duty_reasons_absent_indeterminate, data_act_exceptional_need_data_sharing_verdict(indeterminate([request_duly_reasoned]), Citations)),
    Citations == [].
test(an_input_problem_has_no_citations) :-
    data_act_exceptional_need_data_sharing_assess(duty_unlisted_key_input_problem, data_act_exceptional_need_data_sharing_verdict(input_problems([unknown_key(request_reference_number)]), Citations)),
    Citations == [].
test(a_duty_profile_is_eligible) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_other_need_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, eligible, [_FirstItem|_OtherItems])).
test(a_decline_ground_is_ineligible) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_earlier_similar_request_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, ineligible, _Items)).
test(absent_reasons_are_indeterminate) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_reasons_absent_indeterminate, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, indeterminate, _Items)).
test(exceptional_need_status_other_requester_is_not_applicable) :-
    findall(Result - Citations, exceptional_need_status([attribute(requester_kind, other_requester)], Result, Citations), Answers),
    Answers == [not_applicable - [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)]].
test(exceptional_need_status_public_emergency) :-
    exceptional_need_status([attribute(requester_kind, public_sector_body), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true)], Result, Citations),
    Result == exceptional_need_public_emergency,
    Citations == [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_1_a)].
test(exceptional_need_status_other_need) :-
    exceptional_need_status([attribute(requester_kind, public_sector_body), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, false), attribute(data_requested_include_personal_data, false), attribute(data_holder_is_micro_or_small_enterprise, false), attribute(specific_task_and_data_gap_identified, true), attribute(purchase_on_market_exhausted, true), attribute(other_means_exhausted, true)], Result, Citations),
    Result == exceptional_need_other,
    Citations == [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_1_b), cite(eu_reg_2023_2854_art_15_3)].
test(exceptional_need_status_not_limited_is_no_need) :-
    exceptional_need_status([attribute(requester_kind, commission), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, false)], Result, Citations),
    Result == no_exceptional_need,
    Citations == [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_2)].
test(data_request_requirements_status_other_requester_is_not_applicable) :-
    data_request_requirements_status([attribute(requester_kind, other_requester)], Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)].
test(data_request_requirements_status_meets_requirements) :-
    request_profile(true, Profile),
    findall(Result - Citations, data_request_requirements_status(Profile, Result, Citations), Answers),
    Answers == [request_meets_requirements - [cite(eu_reg_2023_2854_art_17_1), cite(eu_reg_2023_2854_art_17_2)]].
test(data_request_requirements_status_not_online_does_not_meet) :-
    request_profile(false, Profile),
    data_request_requirements_status(Profile, Result, Citations),
    Result == request_does_not_meet_requirements,
    Citations == [cite(eu_reg_2023_2854_art_17_1), cite(eu_reg_2023_2854_art_17_2)].
test(data_holder_duty_status_must_be_made_available) :-
    findall(Result - Citations, duty_answer(duty_public_emergency_must_be_made_available, Result, Citations), Answers),
    Answers == [data_must_be_made_available - [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)]].
test(data_holder_duty_status_may_be_declined) :-
    duty_answer(duty_no_control_may_be_declined, Result, Citations),
    Result == request_may_be_declined,
    Citations == [cite(eu_reg_2023_2854_art_18_2)].
test(data_holder_duty_status_no_duty) :-
    duty_answer(duty_need_not_limited_no_duty, Result, Citations),
    Result == no_duty,
    Citations == [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_15_1)].
test(data_holder_duty_status_not_applicable) :-
    duty_answer(duty_natural_person_holder_not_applicable, Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)].
test(a_referral_context_starts_with_inputs_and_may_carry_provenance) :-
    duty_answer(duty_reasons_unsure_needs_legal_review, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)|Rest]), Citations),
    Key == request_duly_reasoned,
    Citation == cite(eu_reg_2023_2854_art_14_t1),
    Citations == [],
    Rest == [],
    ExtendedContext = [inputs_relied_on(Pairs), provenance(data_holder_duty_status, [Citation])],
    ExtendedContext = [inputs_relied_on(_FirstPairs), provenance(_Clause, [cite(_CitationKey)])].
test(an_emergency_decline_at_five_days_is_in_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile),
    decline_period_status(Profile, Result, Citations),
    Result == decline_in_time,
    Citations == [cite(eu_reg_2023_2854_art_18_2)].
test(an_emergency_decline_at_six_days_is_out_of_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_beyond_limit, Profile),
    decline_period_status(Profile, Result, _Citations),
    Result == decline_out_of_time.
test(an_other_need_decline_at_thirty_days_is_in_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_other_need_at_limit, Profile),
    decline_period_status(Profile, Result, _Citations),
    Result == decline_in_time.
test(an_other_need_decline_at_thirty_one_days_is_out_of_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_other_need_beyond_limit, Profile),
    decline_period_status(Profile, Result, _Citations),
    Result == decline_out_of_time.
test(personal_data_treatment_status_no_personal_data_is_not_applicable) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, false)], Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_18_4)].
test(personal_data_treatment_status_disclosure_pseudonymises) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, true)], Result, Citations),
    Result == pseudonymise,
    Citations == [cite(eu_reg_2023_2854_art_18_4)].
test(personal_data_treatment_status_no_disclosure_anonymises) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, false)], Result, _Citations),
    Result == anonymise.
test(an_emergency_request_to_a_large_holder_is_free_of_charge) :-
    compensation_status([attribute(request_made_under, article_15_1_a), attribute(data_holder_is_micro_or_small_enterprise, false)], Result, Citations),
    Result == free_of_charge,
    Citations == [cite(eu_reg_2023_2854_art_20_1)].
test(an_emergency_request_to_a_small_holder_is_compensated_if_claimed) :-
    compensation_status([attribute(request_made_under, article_15_1_a), attribute(data_holder_is_micro_or_small_enterprise, true)], Result, _Citations),
    Result == fair_compensation_due_if_claimed.
test(received_data_act_status_compatible_own_use_is_permitted) :-
    received_data_act_status([attribute(received_data_act_kind, own_use), attribute(act_serves_competing_product, false), attribute(use_compatible_with_request_purpose, true)], Result, Citations),
    Result == use_permitted,
    Citations == [cite(eu_reg_2023_2854_art_19_1_a), cite(eu_reg_2023_2854_art_19_2_a), cite(eu_reg_2023_2854_art_22_2)].
test(received_data_act_status_incompatible_own_use_is_not_permitted) :-
    received_data_act_status([attribute(received_data_act_kind, own_use), attribute(act_serves_competing_product, false), attribute(use_compatible_with_request_purpose, false)], Result, _Citations),
    Result == use_not_permitted.
test(received_data_act_status_reuse_is_not_permitted) :-
    received_data_act_status([attribute(received_data_act_kind, making_available_for_reuse)], Result, Citations),
    Result == sharing_not_permitted,
    Citations == [cite(eu_reg_2023_2854_art_17_3), cite(eu_reg_2023_2854_art_17_4), cite(eu_reg_2023_2854_art_19_2_b), cite(eu_reg_2023_2854_art_21_1), cite(eu_reg_2023_2854_art_21_2)].
test(received_data_act_status_eurostat_sharing_is_permitted_with_notice) :-
    received_data_act_status([attribute(received_data_act_kind, sharing_with_statistical_institute_or_eurostat), attribute(act_serves_competing_product, false)], Result, Citations),
    Result == sharing_permitted_with_notice_to_data_holder,
    Citations == [cite(eu_reg_2023_2854_art_17_4), cite(eu_reg_2023_2854_art_21_1), cite(eu_reg_2023_2854_art_21_5)].
test(received_data_erasure_status_end_of_necessity_gives_erasure) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, true), attribute(archiving_required_by_public_access_law, false)], Result, Citations),
    Result == erasure_and_notice_due,
    Citations == [cite(eu_reg_2023_2854_art_19_1_c)].
test(received_data_erasure_status_archiving_stops_erasure) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, true), attribute(archiving_required_by_public_access_law, true)], Result, _Citations),
    Result == erasure_not_due.
test(cross_border_notification_status_abroad_requires_notice) :-
    cross_border_notification_status([attribute(requester_kind, public_sector_body), attribute(data_holder_established_in_other_member_state, true)], Result, Citations),
    Result == prior_notification_required,
    Citations == [cite(eu_reg_2023_2854_art_22_3)].
test(cross_border_notification_status_home_needs_no_notice) :-
    cross_border_notification_status([attribute(requester_kind, public_sector_body), attribute(data_holder_established_in_other_member_state, false)], Result, _Citations),
    Result == no_prior_notification_required.
test(cross_border_notification_status_other_requester_is_not_applicable) :-
    cross_border_notification_status([attribute(requester_kind, other_requester)], Result, _Citations),
    Result == not_applicable.

test(a_decline_ground_is_not_a_duty, fail) :-
    subject_status(duty_article_17_unmet_may_be_declined, data_must_be_made_available).
test(the_commission_statistics_case_is_not_a_duty, fail) :-
    subject_status(duty_statistics_relief_commission_no_duty, data_must_be_made_available).
test(a_decline_ground_is_not_eligible, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_earlier_similar_request_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, eligible, _Items)).
test(exceptional_need_status_not_limited_is_not_an_emergency, fail) :-
    exceptional_need_status([attribute(requester_kind, commission), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, false)], exceptional_need_public_emergency, _Citations).
test(data_request_requirements_status_not_online_is_not_met, fail) :-
    request_profile(false, Profile),
    data_request_requirements_status(Profile, request_meets_requirements, _Citations).
test(data_holder_duty_status_no_duty_is_not_a_duty, fail) :-
    duty_answer(duty_need_not_limited_no_duty, data_must_be_made_available, _Citations).
test(an_emergency_decline_at_six_days_is_not_in_time, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_beyond_limit, Profile),
    decline_period_status(Profile, decline_in_time, _Citations).
test(personal_data_treatment_status_no_disclosure_is_not_pseudonymised, fail) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, false)], pseudonymise, _Citations).
test(an_emergency_request_to_a_small_holder_is_not_free, fail) :-
    compensation_status([attribute(request_made_under, article_15_1_a), attribute(data_holder_is_micro_or_small_enterprise, true)], free_of_charge, _Citations).
test(received_data_act_status_incompatible_own_use_is_not_use_permitted, fail) :-
    received_data_act_status([attribute(received_data_act_kind, own_use), attribute(act_serves_competing_product, false), attribute(use_compatible_with_request_purpose, false)], use_permitted, _Citations).
test(received_data_erasure_status_archiving_is_not_erasure, fail) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, true), attribute(archiving_required_by_public_access_law, true)], erasure_and_notice_due, _Citations).
test(cross_border_notification_status_home_is_not_notice_required, fail) :-
    cross_border_notification_status([attribute(requester_kind, public_sector_body), attribute(data_holder_established_in_other_member_state, false)], prior_notification_required, _Citations).

request_profile(Online, [attribute(requester_kind, commission), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(data_requested_include_personal_data, false), attribute(request_specifies_data_and_metadata, true), attribute(request_demonstrates_exceptional_need, true), attribute(request_explains_purpose_use_and_duration, true), attribute(request_specifies_expected_erasure_if_possible, true), attribute(request_justifies_choice_of_data_holder, true), attribute(request_specifies_bodies_and_third_parties_to_share_with, true), attribute(request_states_legal_provision_allocating_task, true), attribute(request_specifies_both_deadlines, true), attribute(request_makes_best_efforts_against_data_holder_liability, true), attribute(request_in_writing_clear_and_plain, true), attribute(request_specific_and_within_data_holder_control, true), attribute(request_proportionate_and_duly_justified, true), attribute(request_respects_data_holder_legitimate_aims, true), attribute(request_informs_of_penalties, true), attribute(request_made_available_online, Online)]).

duty_answer(Subject, Result, Citations) :-
    data_act_exceptional_need_data_sharing_profile_for(Subject, Profile),
    data_holder_duty_status(Profile, Result, Citations).

cp_test_names([every_subject_resolves_to_its_expected_status_once, every_subject_has_a_non_empty_checklist, every_near_miss_control_gets_a_different_status, every_subject_is_resolvable, the_public_emergency_duty_carries_its_citations, the_public_emergency_duty_is_a_listed_status, the_status_call_agrees_with_the_verdict, a_decline_ground_cites_article_18_2, the_commission_gets_no_statistics_relief, law_enforcement_is_not_applicable_with_its_citations, a_status_compound_has_no_citations, an_input_problem_has_no_citations, a_duty_profile_is_eligible, a_decline_ground_is_ineligible, absent_reasons_are_indeterminate, exceptional_need_status_other_requester_is_not_applicable, exceptional_need_status_public_emergency, exceptional_need_status_other_need, exceptional_need_status_not_limited_is_no_need, data_request_requirements_status_other_requester_is_not_applicable, data_request_requirements_status_meets_requirements, data_request_requirements_status_not_online_does_not_meet, data_holder_duty_status_must_be_made_available, data_holder_duty_status_may_be_declined, data_holder_duty_status_no_duty, data_holder_duty_status_not_applicable, a_referral_context_starts_with_inputs_and_may_carry_provenance, an_emergency_decline_at_five_days_is_in_time, an_emergency_decline_at_six_days_is_out_of_time, an_other_need_decline_at_thirty_days_is_in_time, an_other_need_decline_at_thirty_one_days_is_out_of_time, personal_data_treatment_status_no_personal_data_is_not_applicable, personal_data_treatment_status_disclosure_pseudonymises, personal_data_treatment_status_no_disclosure_anonymises, an_emergency_request_to_a_large_holder_is_free_of_charge, an_emergency_request_to_a_small_holder_is_compensated_if_claimed, received_data_act_status_compatible_own_use_is_permitted, received_data_act_status_incompatible_own_use_is_not_permitted, received_data_act_status_reuse_is_not_permitted, received_data_act_status_eurostat_sharing_is_permitted_with_notice, received_data_erasure_status_end_of_necessity_gives_erasure, received_data_erasure_status_archiving_stops_erasure, cross_border_notification_status_abroad_requires_notice, cross_border_notification_status_home_needs_no_notice, cross_border_notification_status_other_requester_is_not_applicable]).
cp_test_fail_names([a_decline_ground_is_not_a_duty, the_commission_statistics_case_is_not_a_duty, a_decline_ground_is_not_eligible, exceptional_need_status_not_limited_is_not_an_emergency, data_request_requirements_status_not_online_is_not_met, data_holder_duty_status_no_duty_is_not_a_duty, an_emergency_decline_at_six_days_is_not_in_time, personal_data_treatment_status_no_disclosure_is_not_pseudonymised, an_emergency_request_to_a_small_holder_is_not_free, received_data_act_status_incompatible_own_use_is_not_use_permitted, received_data_erasure_status_archiving_is_not_erasure, cross_border_notification_status_home_is_not_notice_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
