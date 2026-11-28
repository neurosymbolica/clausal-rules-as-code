% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [exceptional_need_status/3, data_request_requirements_status/3, data_holder_duty_status/3, decline_period_status/3, personal_data_treatment_status/3, compensation_status/3, received_data_act_status/3, received_data_erasure_status/3, cross_border_notification_status/3, decide_data_act_exceptional_need_data_sharing/2, data_act_exceptional_need_data_sharing_status/2, data_act_exceptional_need_data_sharing_checklist/2, data_act_exceptional_need_data_sharing_eligibility/2, data_act_exceptional_need_data_sharing_decision_resolvable/1, data_act_exceptional_need_data_sharing_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_kernel, [data_act_exceptional_need_data_sharing_input_problems/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_citations, [implements/1]).

decline_limit_working_days(article_15_1_a, Limit, cite(eu_reg_2023_2854_art_18_2)) :-
    implements(eu_reg_2023_2854_art_18_2),
    Limit #= 5.
decline_limit_working_days(article_15_1_b, Limit, cite(eu_reg_2023_2854_art_18_2)) :-
    implements(eu_reg_2023_2854_art_18_2),
    Limit #= 30.

data_act_exceptional_need_data_sharing_status_values([data_must_be_made_available, request_may_be_declined, no_duty, not_applicable]).

result_citations(exceptional_need_status, not_applicable, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)]).
result_citations(exceptional_need_status, no_exceptional_need, [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_2)]).
result_citations(exceptional_need_status, exceptional_need_public_emergency, [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_1_a)]).
result_citations(exceptional_need_status, exceptional_need_other, [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_1_b), cite(eu_reg_2023_2854_art_15_3)]).
result_citations(data_request_requirements_status, not_applicable, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)]).
result_citations(data_request_requirements_status, request_does_not_meet_requirements, [cite(eu_reg_2023_2854_art_17_1), cite(eu_reg_2023_2854_art_17_2)]).
result_citations(data_request_requirements_status, request_meets_requirements, [cite(eu_reg_2023_2854_art_17_1), cite(eu_reg_2023_2854_art_17_2)]).
result_citations(data_holder_duty_status, not_applicable, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_16_2)]).
result_citations(data_holder_duty_status, no_duty, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_15_1)]).
result_citations(data_holder_duty_status, request_may_be_declined, [cite(eu_reg_2023_2854_art_18_2)]).
result_citations(data_holder_duty_status, data_must_be_made_available, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)]).
result_citations(decline_period_status, decline_out_of_time, [cite(eu_reg_2023_2854_art_18_2)]).
result_citations(decline_period_status, decline_in_time, [cite(eu_reg_2023_2854_art_18_2)]).
result_citations(personal_data_treatment_status, not_applicable, [cite(eu_reg_2023_2854_art_18_4)]).
result_citations(personal_data_treatment_status, pseudonymise, [cite(eu_reg_2023_2854_art_18_4)]).
result_citations(personal_data_treatment_status, anonymise, [cite(eu_reg_2023_2854_art_18_4)]).
result_citations(compensation_status, free_of_charge, [cite(eu_reg_2023_2854_art_20_1)]).
result_citations(compensation_status, fair_compensation_due_if_claimed, [cite(eu_reg_2023_2854_art_20_2), cite(eu_reg_2023_2854_art_20_3)]).
result_citations(compensation_status, no_compensation, [cite(eu_reg_2023_2854_art_20_4)]).
result_citations(compensation_status, fair_compensation_due, [cite(eu_reg_2023_2854_art_20_2)]).
result_citations(received_data_act_status, use_not_permitted, [cite(eu_reg_2023_2854_art_19_1_a), cite(eu_reg_2023_2854_art_19_2_a), cite(eu_reg_2023_2854_art_22_2)]).
result_citations(received_data_act_status, use_permitted, [cite(eu_reg_2023_2854_art_19_1_a), cite(eu_reg_2023_2854_art_19_2_a), cite(eu_reg_2023_2854_art_22_2)]).
result_citations(received_data_act_status, sharing_not_permitted, [cite(eu_reg_2023_2854_art_17_3), cite(eu_reg_2023_2854_art_17_4), cite(eu_reg_2023_2854_art_19_2_b), cite(eu_reg_2023_2854_art_21_1), cite(eu_reg_2023_2854_art_21_2)]).
result_citations(received_data_act_status, sharing_permitted_with_notice_to_data_holder, [cite(eu_reg_2023_2854_art_17_4), cite(eu_reg_2023_2854_art_21_1), cite(eu_reg_2023_2854_art_21_5)]).
result_citations(received_data_erasure_status, erasure_not_due, [cite(eu_reg_2023_2854_art_19_1_c)]).
result_citations(received_data_erasure_status, erasure_and_notice_due, [cite(eu_reg_2023_2854_art_19_1_c)]).
result_citations(cross_border_notification_status, not_applicable, [cite(eu_reg_2023_2854_art_22_3)]).
result_citations(cross_border_notification_status, no_prior_notification_required, [cite(eu_reg_2023_2854_art_22_3)]).
result_citations(cross_border_notification_status, prior_notification_required, [cite(eu_reg_2023_2854_art_22_3)]).

referral_citation(exceptional_need_status, request_serves_law_enforcement_customs_or_taxation, cite(eu_reg_2023_2854_art_16_2)).
referral_citation(exceptional_need_status, need_limited_in_time_and_scope, cite(eu_reg_2023_2854_art_15_1)).
referral_citation(exceptional_need_status, public_emergency_exists, cite(eu_reg_2023_2854_art_15_1_a)).
referral_citation(exceptional_need_status, data_necessary_to_respond_to_public_emergency, cite(eu_reg_2023_2854_art_15_1_a)).
referral_citation(exceptional_need_status, data_not_obtainable_by_alternative_means_in_time, cite(eu_reg_2023_2854_art_15_1_a)).
referral_citation(exceptional_need_status, data_holder_is_micro_or_small_enterprise, cite(eu_reg_2023_2854_art_15_2)).
referral_citation(exceptional_need_status, specific_task_and_data_gap_identified, cite(eu_reg_2023_2854_art_15_1_b_i)).
referral_citation(exceptional_need_status, purchase_on_market_exhausted, cite(eu_reg_2023_2854_art_15_1_b_ii)).
referral_citation(exceptional_need_status, other_means_exhausted, cite(eu_reg_2023_2854_art_15_1_b_ii)).
referral_citation(data_request_requirements_status, request_serves_law_enforcement_customs_or_taxation, cite(eu_reg_2023_2854_art_16_2)).
referral_citation(data_request_requirements_status, request_specifies_data_and_metadata, cite(eu_reg_2023_2854_art_17_1_a)).
referral_citation(data_request_requirements_status, request_demonstrates_exceptional_need, cite(eu_reg_2023_2854_art_17_1_b)).
referral_citation(data_request_requirements_status, request_explains_purpose_use_and_duration, cite(eu_reg_2023_2854_art_17_1_c)).
referral_citation(data_request_requirements_status, request_specifies_expected_erasure_if_possible, cite(eu_reg_2023_2854_art_17_1_d)).
referral_citation(data_request_requirements_status, request_justifies_choice_of_data_holder, cite(eu_reg_2023_2854_art_17_1_e)).
referral_citation(data_request_requirements_status, request_specifies_bodies_and_third_parties_to_share_with, cite(eu_reg_2023_2854_art_17_1_f)).
referral_citation(data_request_requirements_status, request_specifies_personal_data_measures, cite(eu_reg_2023_2854_art_17_1_g)).
referral_citation(data_request_requirements_status, request_makes_best_efforts_against_data_holder_liability, cite(eu_reg_2023_2854_art_17_1_j)).
referral_citation(data_request_requirements_status, request_in_writing_clear_and_plain, cite(eu_reg_2023_2854_art_17_2_a)).
referral_citation(data_request_requirements_status, request_specific_and_within_data_holder_control, cite(eu_reg_2023_2854_art_17_2_b)).
referral_citation(data_request_requirements_status, request_proportionate_and_duly_justified, cite(eu_reg_2023_2854_art_17_2_c)).
referral_citation(data_request_requirements_status, request_respects_data_holder_legitimate_aims, cite(eu_reg_2023_2854_art_17_2_d)).
referral_citation(data_request_requirements_status, non_personal_data_shown_insufficient, cite(eu_reg_2023_2854_art_17_2_e)).
referral_citation(data_request_requirements_status, personal_data_requested_pseudonymised_with_measures, cite(eu_reg_2023_2854_art_17_2_e)).
referral_citation(data_request_requirements_status, request_made_available_online, cite(eu_reg_2023_2854_art_17_2_h)).
referral_citation(data_request_requirements_status, request_notified_to_supervisory_authority, cite(eu_reg_2023_2854_art_17_2_i)).
referral_citation(data_holder_duty_status, request_serves_law_enforcement_customs_or_taxation, cite(eu_reg_2023_2854_art_16_2)).
referral_citation(data_holder_duty_status, need_limited_in_time_and_scope, cite(eu_reg_2023_2854_art_15_1)).
referral_citation(data_holder_duty_status, public_emergency_exists, cite(eu_reg_2023_2854_art_15_1_a)).
referral_citation(data_holder_duty_status, data_necessary_to_respond_to_public_emergency, cite(eu_reg_2023_2854_art_15_1_a)).
referral_citation(data_holder_duty_status, data_not_obtainable_by_alternative_means_in_time, cite(eu_reg_2023_2854_art_15_1_a)).
referral_citation(data_holder_duty_status, data_holder_is_micro_or_small_enterprise, cite(eu_reg_2023_2854_art_15_2)).
referral_citation(data_holder_duty_status, specific_task_and_data_gap_identified, cite(eu_reg_2023_2854_art_15_1_b_i)).
referral_citation(data_holder_duty_status, purchase_on_market_exhausted, cite(eu_reg_2023_2854_art_15_1_b_ii)).
referral_citation(data_holder_duty_status, other_means_exhausted, cite(eu_reg_2023_2854_art_15_1_b_ii)).
referral_citation(data_holder_duty_status, request_duly_reasoned, cite(eu_reg_2023_2854_art_14_t1)).
referral_citation(data_holder_duty_status, request_meets_article_17_requirements, cite(eu_reg_2023_2854_art_18_2_c)).
referral_citation(data_holder_duty_status, data_holder_has_control_over_requested_data, cite(eu_reg_2023_2854_art_18_2_a)).
referral_citation(data_holder_duty_status, earlier_similar_request_not_erased, cite(eu_reg_2023_2854_art_18_2_b)).
referral_citation(decline_period_status, decline_without_undue_delay, cite(eu_reg_2023_2854_art_18_2)).
referral_citation(personal_data_treatment_status, disclosure_of_personal_data_required, cite(eu_reg_2023_2854_art_18_4)).
referral_citation(compensation_status, data_holder_is_micro_or_small_enterprise, cite(eu_reg_2023_2854_art_20_3)).
referral_citation(received_data_act_status, act_serves_competing_product, cite(eu_reg_2023_2854_art_19_2_a)).
referral_citation(received_data_act_status, use_compatible_with_request_purpose, cite(eu_reg_2023_2854_art_19_1_a)).
referral_citation(received_data_act_status, exchange_for_article_15_tasks_and_specified_in_request, cite(eu_reg_2023_2854_art_17_4)).
referral_citation(received_data_act_status, research_compatible_with_request_purpose, cite(eu_reg_2023_2854_art_21_1_a)).
referral_citation(received_data_act_status, research_recipient_not_for_profit_or_public_interest_mission, cite(eu_reg_2023_2854_art_21_2)).
referral_citation(received_data_act_status, research_recipient_under_significant_commercial_influence, cite(eu_reg_2023_2854_art_21_2)).
referral_citation(received_data_erasure_status, data_no_longer_necessary_for_stated_purpose, cite(eu_reg_2023_2854_art_19_1_c)).

query_keys(exceptional_need_status, [requester_kind, request_serves_law_enforcement_customs_or_taxation, need_limited_in_time_and_scope, public_emergency_exists, data_necessary_to_respond_to_public_emergency, data_not_obtainable_by_alternative_means_in_time, data_requested_include_personal_data, data_holder_is_micro_or_small_enterprise, specific_task_and_data_gap_identified, purchase_on_market_exhausted, task_is_official_statistics, purchase_not_allowed_by_national_law, other_means_exhausted]).
query_keys(data_request_requirements_status, [requester_kind, request_serves_law_enforcement_customs_or_taxation, data_requested_include_personal_data, request_made_under, request_specifies_data_and_metadata, request_demonstrates_exceptional_need, request_explains_purpose_use_and_duration, request_specifies_expected_erasure_if_possible, request_justifies_choice_of_data_holder, request_specifies_bodies_and_third_parties_to_share_with, request_specifies_personal_data_measures, request_states_legal_provision_allocating_task, request_specifies_both_deadlines, request_makes_best_efforts_against_data_holder_liability, request_in_writing_clear_and_plain, request_specific_and_within_data_holder_control, request_proportionate_and_duly_justified, request_respects_data_holder_legitimate_aims, non_personal_data_shown_insufficient, personal_data_requested_pseudonymised_with_measures, request_informs_of_penalties, request_transmitted_to_data_coordinator, request_made_available_online, request_notified_to_supervisory_authority]).
query_keys(data_holder_duty_status, [requester_kind, request_serves_law_enforcement_customs_or_taxation, data_holder_is_legal_person_not_public_sector_body, need_limited_in_time_and_scope, public_emergency_exists, data_necessary_to_respond_to_public_emergency, data_not_obtainable_by_alternative_means_in_time, data_requested_include_personal_data, data_holder_is_micro_or_small_enterprise, specific_task_and_data_gap_identified, purchase_on_market_exhausted, task_is_official_statistics, purchase_not_allowed_by_national_law, other_means_exhausted, request_duly_reasoned, request_meets_article_17_requirements, data_holder_has_control_over_requested_data, earlier_similar_request_not_erased]).
query_keys(decline_period_status, [request_made_under, working_days_from_receipt_to_decline, decline_without_undue_delay]).
query_keys(personal_data_treatment_status, [data_requested_include_personal_data, disclosure_of_personal_data_required]).
query_keys(compensation_status, [data_holder_is_micro_or_small_enterprise, task_is_official_statistics, purchase_not_allowed_by_national_law, request_made_under]).
query_keys(received_data_act_status, [received_data_act_kind, act_serves_competing_product, use_compatible_with_request_purpose, exchange_for_article_15_tasks_and_specified_in_request, delegation_by_publicly_available_agreement, research_compatible_with_request_purpose, research_recipient_not_for_profit_or_public_interest_mission, research_recipient_under_significant_commercial_influence]).
query_keys(received_data_erasure_status, [data_no_longer_necessary_for_stated_purpose, archiving_required_by_public_access_law]).
query_keys(cross_border_notification_status, [requester_kind, data_holder_established_in_other_member_state]).

key_kind(requester_kind, requester_kind).
key_kind(request_serves_law_enforcement_customs_or_taxation, judgement).
key_kind(data_holder_is_legal_person_not_public_sector_body, boolean).
key_kind(need_limited_in_time_and_scope, judgement).
key_kind(public_emergency_exists, judgement).
key_kind(data_necessary_to_respond_to_public_emergency, judgement).
key_kind(data_not_obtainable_by_alternative_means_in_time, judgement).
key_kind(data_requested_include_personal_data, boolean).
key_kind(data_holder_is_micro_or_small_enterprise, judgement).
key_kind(specific_task_and_data_gap_identified, judgement).
key_kind(purchase_on_market_exhausted, judgement).
key_kind(task_is_official_statistics, boolean).
key_kind(purchase_not_allowed_by_national_law, boolean).
key_kind(other_means_exhausted, judgement).
key_kind(request_duly_reasoned, judgement).
key_kind(request_meets_article_17_requirements, judgement).
key_kind(data_holder_has_control_over_requested_data, judgement).
key_kind(earlier_similar_request_not_erased, judgement).
key_kind(request_made_under, request_made_under).
key_kind(request_specifies_data_and_metadata, judgement).
key_kind(request_demonstrates_exceptional_need, judgement).
key_kind(request_explains_purpose_use_and_duration, judgement).
key_kind(request_specifies_expected_erasure_if_possible, judgement).
key_kind(request_justifies_choice_of_data_holder, judgement).
key_kind(request_specifies_bodies_and_third_parties_to_share_with, judgement).
key_kind(request_specifies_personal_data_measures, judgement).
key_kind(request_states_legal_provision_allocating_task, boolean).
key_kind(request_specifies_both_deadlines, boolean).
key_kind(request_makes_best_efforts_against_data_holder_liability, judgement).
key_kind(request_in_writing_clear_and_plain, judgement).
key_kind(request_specific_and_within_data_holder_control, judgement).
key_kind(request_proportionate_and_duly_justified, judgement).
key_kind(request_respects_data_holder_legitimate_aims, judgement).
key_kind(non_personal_data_shown_insufficient, judgement).
key_kind(personal_data_requested_pseudonymised_with_measures, judgement).
key_kind(request_informs_of_penalties, boolean).
key_kind(request_transmitted_to_data_coordinator, boolean).
key_kind(request_made_available_online, judgement).
key_kind(request_notified_to_supervisory_authority, judgement).
key_kind(working_days_from_receipt_to_decline, non_negative_integer).
key_kind(decline_without_undue_delay, judgement).
key_kind(disclosure_of_personal_data_required, judgement).
key_kind(received_data_act_kind, received_data_act_kind).
key_kind(act_serves_competing_product, judgement).
key_kind(use_compatible_with_request_purpose, judgement).
key_kind(exchange_for_article_15_tasks_and_specified_in_request, judgement).
key_kind(delegation_by_publicly_available_agreement, boolean).
key_kind(research_compatible_with_request_purpose, judgement).
key_kind(research_recipient_not_for_profit_or_public_interest_mission, judgement).
key_kind(research_recipient_under_significant_commercial_influence, judgement).
key_kind(data_no_longer_necessary_for_stated_purpose, judgement).
key_kind(archiving_required_by_public_access_law, boolean).
key_kind(data_holder_established_in_other_member_state, boolean).

kind_domain(judgement, [true, false]).
kind_domain(boolean, [true, false]).
kind_domain(requester_kind, [public_sector_body, commission, european_central_bank, union_body, other_requester]).
kind_domain(request_made_under, [article_15_1_a, article_15_1_b]).
kind_domain(received_data_act_kind, [own_use, making_available_for_reuse, exchange_with_public_body, making_available_to_delegated_third_party, sharing_for_research, sharing_with_statistical_institute_or_eurostat, sharing_with_other_third_party]).
kind_domain(non_negative_integer, [0, AboveEmergencyLimit, AboveOtherLimit]) :-
    implements(eu_reg_2023_2854_art_18_2),
    AboveEmergencyLimit #= 5 + 1,
    AboveOtherLimit #= 30 + 1.

exceptional_need_status(Profile, Result, Citations) :-
    answer_query(exceptional_need_status, Profile, Result, Citations).

data_request_requirements_status(Profile, Result, Citations) :-
    answer_query(data_request_requirements_status, Profile, Result, Citations).

data_holder_duty_status(Profile, Result, Citations) :-
    answer_query(data_holder_duty_status, Profile, Result, Citations).

decline_period_status(Profile, Result, Citations) :-
    answer_query(decline_period_status, Profile, Result, Citations).

personal_data_treatment_status(Profile, Result, Citations) :-
    answer_query(personal_data_treatment_status, Profile, Result, Citations).

compensation_status(Profile, Result, Citations) :-
    answer_query(compensation_status, Profile, Result, Citations).

received_data_act_status(Profile, Result, Citations) :-
    answer_query(received_data_act_status, Profile, Result, Citations).

received_data_erasure_status(Profile, Result, Citations) :-
    answer_query(received_data_erasure_status, Profile, Result, Citations).

cross_border_notification_status(Profile, Result, Citations) :-
    answer_query(cross_border_notification_status, Profile, Result, Citations).

answer_query(Query, Profile, Result, Citations) :-
    data_act_exceptional_need_data_sharing_input_problems(Profile, Problems),
    answer_checked(Problems, Query, Profile, Result, Citations).

answer_checked([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
answer_checked([], Query, Profile, Result, Citations) :-
    resolve_query(Query, Profile, Result, Citations).

resolve_query(Query, Profile, Result, Citations) :-
    query_keys(Query, Keys),
    completion_environment(Keys, Profile, Environment),
    findall(Answer - Path, decision_tree(Query, Environment, [], Path, Answer), Leaves),
    pairs_keys(Leaves, Answers),
    sort(Answers, DistinctAnswers),
    settle(DistinctAnswers, Query, Profile, Keys, Environment, Leaves, Result, Citations).

settle([Answer], Query, _, _, _, _, Answer, Citations) :-
    result_citations(Query, Answer, Citations).
settle([_, _|_], Query, Profile, Keys, Environment, Leaves, Result, []) :-
    sorted_leaves(Leaves, SortedLeaves),
    findall(Key - (FirstPath - SecondPath), single_conflict_pair(SortedLeaves, Key, FirstPath, SecondPath), ConflictPairs),
    pairs_keys(ConflictPairs, ConflictKeys),
    sort(ConflictKeys, MatteringKeys),
    keys_in_state(Keys, Profile, absent, AbsentKeys),
    first_named_key(AbsentKeys, AbsentKeys, MatteringKeys, ConflictPairs, Environment, Named),
    unsettled_answer(Named, Query, Profile, Keys, MatteringKeys, Result).

unsettled_answer(key(Key), _, _, _, _, indeterminate([Key])).
unsettled_answer(none, Query, Profile, Keys, MatteringKeys, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    keys_in_state(Keys, Profile, unsure, UnsureKeys),
    first_mattering(UnsureKeys, MatteringKeys, Key),
    referral_citation(Query, Key, Citation),
    present_pairs(Keys, Profile, Pairs).

decision_tree(exceptional_need_status, Environment, PathIn, PathOut, Answer) :-
    requester_scope(Environment, PathIn, PathNext, Scope),
    exceptional_need_in_scope(Scope, Environment, PathNext, PathOut, Answer).
decision_tree(data_request_requirements_status, Environment, PathIn, PathOut, Answer) :-
    requester_scope(Environment, PathIn, PathNext, Scope),
    request_in_scope(Scope, Environment, PathNext, PathOut, Answer).
decision_tree(data_holder_duty_status, Environment, PathIn, PathOut, Answer) :-
    requester_scope(Environment, PathIn, PathNext, Scope),
    duty_in_scope(Scope, Environment, PathNext, PathOut, Answer).
decision_tree(decline_period_status, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_18_2),
    pick(request_made_under, Environment, PathIn, PathBasis, Basis),
    pick(working_days_from_receipt_to_decline, Environment, PathBasis, PathDays, Days),
    decline_limit_working_days(Basis, Limit, _Citation),
    period_position(Days, Limit, Position),
    period_answer(Position, Environment, PathDays, PathOut, Answer).
decision_tree(personal_data_treatment_status, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_18_4),
    pick(data_requested_include_personal_data, Environment, PathIn, PathNext, Personal),
    treatment_answer(Personal, Environment, PathNext, PathOut, Answer).
decision_tree(compensation_status, Environment, PathIn, PathOut, Answer) :-
    pick(request_made_under, Environment, PathIn, PathNext, Basis),
    compensation_basis(Basis, Environment, PathNext, PathOut, Answer).
decision_tree(received_data_act_status, Environment, PathIn, PathOut, Answer) :-
    pick(received_data_act_kind, Environment, PathIn, PathNext, Kind),
    act_answer(Kind, Environment, PathNext, PathOut, Answer).
decision_tree(received_data_erasure_status, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_19_1_c),
    pick(data_no_longer_necessary_for_stated_purpose, Environment, PathIn, PathNext, Ended),
    erasure_answer(Ended, Environment, PathNext, PathOut, Answer).
decision_tree(cross_border_notification_status, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_22_3),
    pick(requester_kind, Environment, PathIn, PathNext, Kind),
    cross_border_answer(Kind, Environment, PathNext, PathOut, Answer).

requester_scope(Environment, PathIn, PathOut, Scope) :-
    pick(requester_kind, Environment, PathIn, PathNext, Kind),
    requester_kind_scope(Kind, Environment, PathNext, PathOut, Scope).

requester_kind_scope(other_requester, _, Path, Path, excluded) :-
    implements(eu_reg_2023_2854_art_14_t1).
requester_kind_scope(Kind, Environment, PathIn, PathOut, Scope) :-
    named_requester(Kind),
    pick(request_serves_law_enforcement_customs_or_taxation, Environment, PathIn, PathOut, Serves),
    law_enforcement_scope(Serves, Scope).

named_requester(public_sector_body) :-
    implements(eu_reg_2023_2854_art_2_28).
named_requester(commission) :-
    implements(eu_reg_2023_2854_art_14_t1).
named_requester(european_central_bank) :-
    implements(eu_reg_2023_2854_art_14_t1).
named_requester(union_body) :-
    implements(eu_reg_2023_2854_art_2_27).

law_enforcement_scope(true, excluded) :-
    implements(eu_reg_2023_2854_art_16_2).
law_enforcement_scope(false, included) :-
    implements(eu_reg_2023_2854_art_16_2).

exceptional_need_in_scope(excluded, _, Path, Path, not_applicable) :-
    implements(eu_reg_2023_2854_art_16_2).
exceptional_need_in_scope(included, Environment, PathIn, PathOut, Need) :-
    exceptional_need(Environment, PathIn, PathOut, Need).

exceptional_need(Environment, PathIn, PathOut, Need) :-
    implements(eu_reg_2023_2854_art_15_1),
    pick(need_limited_in_time_and_scope, Environment, PathIn, PathNext, Limited),
    limited_need(Limited, Environment, PathNext, PathOut, Need).

limited_need(false, _, Path, Path, no_exceptional_need) :-
    implements(eu_reg_2023_2854_art_15_1).
limited_need(true, Environment, PathIn, PathOut, Need) :-
    public_emergency_point(Environment, PathIn, PathNext, Emergency),
    emergency_need(Emergency, Environment, PathNext, PathOut, Need).

public_emergency_point(Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_1_a),
    pick(public_emergency_exists, Environment, PathIn, PathNext, Exists),
    emergency_exists_point(Exists, Environment, PathNext, PathOut, Holds).

emergency_exists_point(false, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_2_29).
emergency_exists_point(true, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_2_29),
    pick(data_necessary_to_respond_to_public_emergency, Environment, PathIn, PathNext, Necessary),
    necessary_point(Necessary, Environment, PathNext, PathOut, Holds).

necessary_point(false, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_15_1_a).
necessary_point(true, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_1_a),
    pick(data_not_obtainable_by_alternative_means_in_time, Environment, PathIn, PathOut, Holds).

emergency_need(true, _, Path, Path, exceptional_need_public_emergency) :-
    implements(eu_reg_2023_2854_art_15_1_a).
emergency_need(false, Environment, PathIn, PathOut, Need) :-
    other_need_point(Environment, PathIn, PathOut, Holds),
    other_need(Holds, Need).

other_need(true, exceptional_need_other) :-
    implements(eu_reg_2023_2854_art_15_1_b).
other_need(false, no_exceptional_need) :-
    implements(eu_reg_2023_2854_art_15_1).

other_need_point(Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_1_b),
    pick(data_requested_include_personal_data, Environment, PathIn, PathNext, Personal),
    personal_point(Personal, Environment, PathNext, PathOut, Holds).

personal_point(true, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_2_3).
personal_point(false, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_2_4),
    pick(data_holder_is_micro_or_small_enterprise, Environment, PathIn, PathNext, Micro),
    micro_point(Micro, Environment, PathNext, PathOut, Holds).

micro_point(true, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_15_2),
    implements(eu_reg_2023_2854_art_2_26).
micro_point(false, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_2),
    pick(specific_task_and_data_gap_identified, Environment, PathIn, PathNext, Specific),
    specific_point(Specific, Environment, PathNext, PathOut, Holds).

specific_point(false, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_15_1_b_i).
specific_point(true, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_1_b_i),
    purchase_point(Environment, PathIn, PathNext, Purchase),
    purchase_holds(Purchase, Environment, PathNext, PathOut, Holds).

purchase_holds(false, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_15_1_b_ii).
purchase_holds(true, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_1_b_ii),
    pick(other_means_exhausted, Environment, PathIn, PathOut, Holds).

purchase_point(Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_1_b_ii),
    pick(purchase_on_market_exhausted, Environment, PathIn, PathNext, Exhausted),
    market_point(Exhausted, Environment, PathNext, PathOut, Holds).

market_point(true, _, Path, Path, true) :-
    implements(eu_reg_2023_2854_art_15_1_b_ii).
market_point(false, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_3),
    pick(requester_kind, Environment, PathIn, PathNext, Kind),
    statistics_relief_point(Kind, Environment, PathNext, PathOut, Holds).

statistics_relief_point(public_sector_body, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_3),
    pick(task_is_official_statistics, Environment, PathIn, PathNext, Statistics),
    statistics_point(Statistics, Environment, PathNext, PathOut, Holds).
statistics_relief_point(Kind, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_15_3),
    other_than_public_sector_body(Kind).

other_than_public_sector_body(commission).
other_than_public_sector_body(european_central_bank).
other_than_public_sector_body(union_body).
other_than_public_sector_body(other_requester).

statistics_point(false, _, Path, Path, false) :-
    implements(eu_reg_2023_2854_art_15_3).
statistics_point(true, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_15_3),
    pick(purchase_not_allowed_by_national_law, Environment, PathIn, PathOut, Holds).

request_in_scope(excluded, _, Path, Path, not_applicable) :-
    implements(eu_reg_2023_2854_art_16_2).
request_in_scope(included, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_1),
    general_request_points(Points),
    all_tests_hold(Points, Environment, PathIn, PathNext, General),
    general_outcome(General, Environment, PathNext, PathOut, Answer).

general_request_points([request_specifies_data_and_metadata - true, request_demonstrates_exceptional_need - true, request_explains_purpose_use_and_duration - true, request_specifies_expected_erasure_if_possible - true, request_justifies_choice_of_data_holder - true, request_specifies_bodies_and_third_parties_to_share_with - true, request_states_legal_provision_allocating_task - true, request_specifies_both_deadlines - true, request_makes_best_efforts_against_data_holder_liability - true, request_in_writing_clear_and_plain - true, request_specific_and_within_data_holder_control - true, request_proportionate_and_duly_justified - true, request_respects_data_holder_legitimate_aims - true, request_informs_of_penalties - true]) :-
    implements(eu_reg_2023_2854_art_17_1),
    implements(eu_reg_2023_2854_art_17_1_h),
    implements(eu_reg_2023_2854_art_17_1_i),
    implements(eu_reg_2023_2854_art_17_2),
    implements(eu_reg_2023_2854_art_17_2_f).

general_outcome(false, _, Path, Path, request_does_not_meet_requirements) :-
    implements(eu_reg_2023_2854_art_17_2).
general_outcome(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_2_e),
    pick(data_requested_include_personal_data, Environment, PathIn, PathPersonal, Personal),
    personal_request_points(Personal, Environment, PathPersonal, PathPoints, PersonalHolds),
    personal_outcome(PersonalHolds, Environment, PathPoints, PathOut, Answer).

personal_request_points(false, _, Path, Path, true) :-
    implements(eu_reg_2023_2854_art_17_2_e).
personal_request_points(true, Environment, PathIn, PathOut, Holds) :-
    implements(eu_reg_2023_2854_art_17_1_g),
    implements(eu_reg_2023_2854_art_17_2_e),
    all_tests_hold([request_specifies_personal_data_measures - true, request_made_under - article_15_1_a, non_personal_data_shown_insufficient - true, personal_data_requested_pseudonymised_with_measures - true], Environment, PathIn, PathOut, Holds).

personal_outcome(false, _, Path, Path, request_does_not_meet_requirements) :-
    implements(eu_reg_2023_2854_art_17_2_e).
personal_outcome(true, Environment, PathIn, PathOut, Answer) :-
    pick(requester_kind, Environment, PathIn, PathNext, Kind),
    publicity_outcome(Kind, Environment, PathNext, PathOut, Answer).

publicity_outcome(public_sector_body, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_2_g),
    pick(request_transmitted_to_data_coordinator, Environment, PathIn, PathNext, Transmitted),
    transmitted_outcome(Transmitted, Environment, PathNext, PathOut, Answer).
publicity_outcome(Kind, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_2_h),
    union_level_requester(Kind),
    pick(request_made_available_online, Environment, PathIn, PathOut, Online),
    requirement_answer(Online, Answer).

union_level_requester(commission).
union_level_requester(european_central_bank).
union_level_requester(union_body).

transmitted_outcome(false, _, Path, Path, request_does_not_meet_requirements) :-
    implements(eu_reg_2023_2854_art_17_2_g).
transmitted_outcome(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_2_i),
    pick(data_requested_include_personal_data, Environment, PathIn, PathNext, Personal),
    supervisory_outcome(Personal, Environment, PathNext, PathOut, Answer).

supervisory_outcome(false, _, Path, Path, request_meets_requirements) :-
    implements(eu_reg_2023_2854_art_17_2_i).
supervisory_outcome(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_2_i),
    pick(request_notified_to_supervisory_authority, Environment, PathIn, PathOut, Notified),
    requirement_answer(Notified, Answer).

requirement_answer(true, request_meets_requirements) :-
    implements(eu_reg_2023_2854_art_17_2).
requirement_answer(false, request_does_not_meet_requirements) :-
    implements(eu_reg_2023_2854_art_17_2).

duty_in_scope(excluded, _, Path, Path, not_applicable) :-
    implements(eu_reg_2023_2854_art_16_2).
duty_in_scope(included, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_14_t1),
    implements(eu_reg_2023_2854_art_2_13),
    pick(data_holder_is_legal_person_not_public_sector_body, Environment, PathIn, PathNext, Legal),
    legal_person_duty(Legal, Environment, PathNext, PathOut, Answer).

legal_person_duty(false, _, Path, Path, not_applicable) :-
    implements(eu_reg_2023_2854_art_14_t1).
legal_person_duty(true, Environment, PathIn, PathOut, Answer) :-
    exceptional_need(Environment, PathIn, PathNext, Need),
    need_duty(Need, Environment, PathNext, PathOut, Answer).

need_duty(no_exceptional_need, _, Path, Path, no_duty) :-
    implements(eu_reg_2023_2854_art_15_1).
need_duty(Need, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_14_t1),
    existing_need(Need),
    pick(request_duly_reasoned, Environment, PathIn, PathNext, Reasoned),
    reasoned_duty(Reasoned, Environment, PathNext, PathOut, Answer).

existing_need(exceptional_need_public_emergency).
existing_need(exceptional_need_other).

reasoned_duty(false, _, Path, Path, no_duty) :-
    implements(eu_reg_2023_2854_art_14_t1).
reasoned_duty(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_18_2),
    decline_ground_tests(Tests),
    all_tests_hold(Tests, Environment, PathIn, PathOut, NoGround),
    ground_duty(NoGround, Answer).

decline_ground_tests([request_meets_article_17_requirements - true, data_holder_has_control_over_requested_data - true, earlier_similar_request_not_erased - false]) :-
    implements(eu_reg_2023_2854_art_18_2_a),
    implements(eu_reg_2023_2854_art_18_2_b),
    implements(eu_reg_2023_2854_art_18_2_c).

ground_duty(false, request_may_be_declined) :-
    implements(eu_reg_2023_2854_art_18_2).
ground_duty(true, data_must_be_made_available) :-
    implements(eu_reg_2023_2854_art_18_1).

period_position(Days, Limit, beyond) :-
    implements(eu_reg_2023_2854_art_18_2),
    Days #> Limit.
period_position(Days, Limit, within) :-
    implements(eu_reg_2023_2854_art_18_2),
    Days #=< Limit.

period_answer(beyond, _, Path, Path, decline_out_of_time) :-
    implements(eu_reg_2023_2854_art_18_2).
period_answer(within, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_18_2),
    pick(decline_without_undue_delay, Environment, PathIn, PathOut, WithoutDelay),
    undue_delay_answer(WithoutDelay, Answer).

undue_delay_answer(false, decline_out_of_time) :-
    implements(eu_reg_2023_2854_art_18_2).
undue_delay_answer(true, decline_in_time) :-
    implements(eu_reg_2023_2854_art_18_2).

treatment_answer(false, _, Path, Path, not_applicable) :-
    implements(eu_reg_2023_2854_art_18_4).
treatment_answer(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_18_4),
    pick(disclosure_of_personal_data_required, Environment, PathIn, PathOut, Disclosure),
    disclosure_answer(Disclosure, Answer).

disclosure_answer(true, pseudonymise) :-
    implements(eu_reg_2023_2854_art_18_4).
disclosure_answer(false, anonymise) :-
    implements(eu_reg_2023_2854_art_18_4).

compensation_basis(article_15_1_a, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_20_1),
    pick(data_holder_is_micro_or_small_enterprise, Environment, PathIn, PathOut, Micro),
    emergency_compensation(Micro, Answer).
compensation_basis(article_15_1_b, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_20_2),
    pick(task_is_official_statistics, Environment, PathIn, PathNext, Statistics),
    statistics_compensation(Statistics, Environment, PathNext, PathOut, Answer).

emergency_compensation(false, free_of_charge) :-
    implements(eu_reg_2023_2854_art_20_1).
emergency_compensation(true, fair_compensation_due_if_claimed) :-
    implements(eu_reg_2023_2854_art_20_3).

statistics_compensation(false, _, Path, Path, fair_compensation_due) :-
    implements(eu_reg_2023_2854_art_20_2).
statistics_compensation(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_20_4),
    pick(purchase_not_allowed_by_national_law, Environment, PathIn, PathOut, Banned),
    purchase_ban_compensation(Banned, Answer).

purchase_ban_compensation(true, no_compensation) :-
    implements(eu_reg_2023_2854_art_20_4).
purchase_ban_compensation(false, fair_compensation_due) :-
    implements(eu_reg_2023_2854_art_20_2).

act_answer(own_use, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_19_1),
    pick(act_serves_competing_product, Environment, PathIn, PathNext, Competing),
    own_use_answer(Competing, Environment, PathNext, PathOut, Answer).
act_answer(Kind, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_19_2),
    sharing_act(Kind),
    pick(act_serves_competing_product, Environment, PathIn, PathNext, Competing),
    sharing_answer(Competing, Kind, Environment, PathNext, PathOut, Answer).

sharing_act(making_available_for_reuse).
sharing_act(exchange_with_public_body).
sharing_act(making_available_to_delegated_third_party).
sharing_act(sharing_for_research).
sharing_act(sharing_with_statistical_institute_or_eurostat).
sharing_act(sharing_with_other_third_party).

own_use_answer(true, _, Path, Path, use_not_permitted) :-
    implements(eu_reg_2023_2854_art_19_2_a).
own_use_answer(false, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_19_1_a),
    implements(eu_reg_2023_2854_art_22_2),
    pick(use_compatible_with_request_purpose, Environment, PathIn, PathOut, Compatible),
    compatible_use_answer(Compatible, Answer).

compatible_use_answer(true, use_permitted) :-
    implements(eu_reg_2023_2854_art_19_1_a).
compatible_use_answer(false, use_not_permitted) :-
    implements(eu_reg_2023_2854_art_19_1_a).

sharing_answer(true, _, _, Path, Path, sharing_not_permitted) :-
    implements(eu_reg_2023_2854_art_19_2_b).
sharing_answer(false, Kind, Environment, PathIn, PathOut, Answer) :-
    named_sharing(Kind, Environment, PathIn, PathOut, Answer).

named_sharing(making_available_for_reuse, _, Path, Path, sharing_not_permitted) :-
    implements(eu_reg_2023_2854_art_17_3).
named_sharing(sharing_with_other_third_party, _, Path, Path, sharing_not_permitted) :-
    implements(eu_reg_2023_2854_art_21_1).
named_sharing(exchange_with_public_body, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_4),
    pick(exchange_for_article_15_tasks_and_specified_in_request, Environment, PathIn, PathOut, Specified),
    sharing_permission(Specified, Answer).
named_sharing(making_available_to_delegated_third_party, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_17_4),
    pick(delegation_by_publicly_available_agreement, Environment, PathIn, PathOut, Agreement),
    sharing_permission(Agreement, Answer).
named_sharing(sharing_for_research, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_21_1_a),
    implements(eu_reg_2023_2854_art_21_2),
    all_tests_hold([research_compatible_with_request_purpose - true, research_recipient_not_for_profit_or_public_interest_mission - true, research_recipient_under_significant_commercial_influence - false], Environment, PathIn, PathOut, Permitted),
    sharing_permission(Permitted, Answer).
named_sharing(sharing_with_statistical_institute_or_eurostat, _, Path, Path, sharing_permitted_with_notice_to_data_holder) :-
    implements(eu_reg_2023_2854_art_21_1_b).

sharing_permission(true, sharing_permitted_with_notice_to_data_holder) :-
    implements(eu_reg_2023_2854_art_21_5).
sharing_permission(false, sharing_not_permitted) :-
    implements(eu_reg_2023_2854_art_21_1).

erasure_answer(false, _, Path, Path, erasure_not_due) :-
    implements(eu_reg_2023_2854_art_19_1_c).
erasure_answer(true, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_19_1_c),
    pick(archiving_required_by_public_access_law, Environment, PathIn, PathOut, Archiving),
    archiving_answer(Archiving, Answer).

archiving_answer(true, erasure_not_due) :-
    implements(eu_reg_2023_2854_art_19_1_c).
archiving_answer(false, erasure_and_notice_due) :-
    implements(eu_reg_2023_2854_art_19_1_c).

cross_border_answer(other_requester, _, Path, Path, not_applicable) :-
    implements(eu_reg_2023_2854_art_22_3).
cross_border_answer(public_sector_body, Environment, PathIn, PathOut, Answer) :-
    implements(eu_reg_2023_2854_art_22_3),
    pick(data_holder_established_in_other_member_state, Environment, PathIn, PathOut, Abroad),
    abroad_answer(Abroad, Answer).
cross_border_answer(Kind, _, Path, Path, prior_notification_required) :-
    implements(eu_reg_2023_2854_art_22_3),
    union_level_requester(Kind).

abroad_answer(true, prior_notification_required) :-
    implements(eu_reg_2023_2854_art_22_3).
abroad_answer(false, no_prior_notification_required) :-
    implements(eu_reg_2023_2854_art_22_3).

all_tests_hold([], _, Path, Path, true).
all_tests_hold([Key - Wanted|Tests], Environment, PathIn, PathOut, Holds) :-
    pick(Key, Environment, PathIn, PathNext, Value),
    same_term_t(Value, Wanted, Same),
    test_step(Same, Tests, Environment, PathNext, PathOut, Holds).

test_step(false, _, _, Path, Path, false).
test_step(true, Tests, Environment, PathIn, PathOut, Holds) :-
    all_tests_hold(Tests, Environment, PathIn, PathOut, Holds).

pick(Key, Environment, PathIn, PathOut, Value) :-
    path_lookup(PathIn, Key, Found),
    pick_found(Found, Key, Environment, PathIn, PathOut, Value).

pick_found(found(Value), _, _, Path, Path, Value).
pick_found(none, Key, Environment, PathIn, [Key - Value|PathIn], Value) :-
    path_lookup(Environment, Key, found(Domain)),
    member(Value, Domain).

path_lookup([], _, none).
path_lookup([Present - Value|_], Key, found(Value)) :-
    Present == Key.
path_lookup([Present - _|Entries], Key, Found) :-
    Present \== Key,
    path_lookup(Entries, Key, Found).

completion_environment([], _, []).
completion_environment([Key|Keys], Profile, [Key - Domain|Entries]) :-
    key_state(Profile, Key, State),
    state_domain(State, Profile, Key, Domain),
    completion_environment(Keys, Profile, Entries).

state_domain(absent, _, Key, Domain) :-
    key_kind(Key, Kind),
    kind_domain(Kind, Domain).
state_domain(unsure, _, _, [true, false]).
state_domain(given, Profile, Key, [Value]) :-
    profile_get(Profile, Key, Value).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    given_state(Value, State).

given_state(Value, unsure) :-
    Value == unsure.
given_state(Value, given) :-
    Value \== unsure.

keys_in_state([], _, _, []).
keys_in_state([Key|Keys], Profile, State, Selected) :-
    key_state(Profile, Key, KeyState),
    same_term_t(KeyState, State, Same),
    keep_key(Same, Key, Rest, Selected),
    keys_in_state(Keys, Profile, State, Rest).

keep_key(true, Key, Rest, [Key|Rest]).
keep_key(false, _, Rest, Rest).

present_pairs([], _, []).
present_pairs([Key|Keys], Profile, Pairs) :-
    key_state(Profile, Key, State),
    present_pair(State, Profile, Key, Rest, Pairs),
    present_pairs(Keys, Profile, Rest).

present_pair(absent, _, _, Rest, Rest).
present_pair(unsure, _, Key, Rest, [Key - unsure|Rest]).
present_pair(given, Profile, Key, Rest, [Key - Value|Rest]) :-
    profile_get(Profile, Key, Value).

sorted_leaves([], []).
sorted_leaves([Answer - Path|Leaves], [Answer - SortedPath|SortedLeaves]) :-
    keysort(Path, SortedPath),
    sorted_leaves(Leaves, SortedLeaves).

single_conflict_pair(Leaves, Key, FirstPath, SecondPath) :-
    append(_, [FirstAnswer - FirstPath|Later], Leaves),
    member(SecondAnswer - SecondPath, Later),
    FirstAnswer \== SecondAnswer,
    path_conflict(FirstPath, SecondPath, none, Conflict),
    Conflict = one(Key).

path_conflict(_, _, many, many).
path_conflict([], _, State, State) :-
    open_state(State).
path_conflict([_|_], [], State, State) :-
    open_state(State).
path_conflict([FirstKey - _FirstValue|FirstRest], [SecondKey - SecondValue|SecondRest], State, Conflict) :-
    open_state(State),
    FirstKey @< SecondKey,
    path_conflict(FirstRest, [SecondKey - SecondValue|SecondRest], State, Conflict).
path_conflict([FirstKey - FirstValue|FirstRest], [SecondKey - _SecondValue|SecondRest], State, Conflict) :-
    open_state(State),
    FirstKey @> SecondKey,
    path_conflict([FirstKey - FirstValue|FirstRest], SecondRest, State, Conflict).
path_conflict([FirstKey - FirstValue|FirstRest], [SecondKey - SecondValue|SecondRest], State, Conflict) :-
    open_state(State),
    FirstKey == SecondKey,
    value_conflict(FirstValue, SecondValue, FirstKey, State, NextState),
    path_conflict(FirstRest, SecondRest, NextState, Conflict).

open_state(none).
open_state(one(_)).

value_conflict(FirstValue, SecondValue, _, State, State) :-
    FirstValue == SecondValue.
value_conflict(FirstValue, SecondValue, Key, State, NextState) :-
    FirstValue \== SecondValue,
    add_conflict(State, Key, NextState).

add_conflict(none, Key, one(Key)).
add_conflict(one(_), _, many).

first_named_key([], _, _, _, _, none).
first_named_key([Key|Keys], AbsentKeys, MatteringKeys, ConflictPairs, Environment, Named) :-
    memberd_t(Key, MatteringKeys, Matters),
    candidate_truth(Matters, Key, AbsentKeys, ConflictPairs, Environment, Candidate),
    named_step(Candidate, Key, Keys, AbsentKeys, MatteringKeys, ConflictPairs, Environment, Named).

candidate_truth(false, _, _, _, _, false).
candidate_truth(true, Key, AbsentKeys, ConflictPairs, Environment, Candidate) :-
    behind_any_t(AbsentKeys, Key, ConflictPairs, Environment, Behind),
    truth_not(Behind, Candidate).

named_step(true, Key, _, _, _, _, _, key(Key)).
named_step(false, _, Keys, AbsentKeys, MatteringKeys, ConflictPairs, Environment, Named) :-
    first_named_key(Keys, AbsentKeys, MatteringKeys, ConflictPairs, Environment, Named).

behind_any_t([], _, _, _, false).
behind_any_t([Other|Others], Key, ConflictPairs, Environment, Truth) :-
    Other == Key,
    behind_any_t(Others, Key, ConflictPairs, Environment, Truth).
behind_any_t([Other|Others], Key, ConflictPairs, Environment, Truth) :-
    Other \== Key,
    behind_t(Key, Other, ConflictPairs, Environment, Behind),
    behind_more(Behind, Others, Key, ConflictPairs, Environment, Truth).

behind_more(true, _, _, _, _, true).
behind_more(false, Others, Key, ConflictPairs, Environment, Truth) :-
    behind_any_t(Others, Key, ConflictPairs, Environment, Truth).

behind_t(Key, Other, ConflictPairs, Environment, Truth) :-
    path_lookup(Environment, Other, found(OtherDomain)),
    path_lookup(Environment, Key, found(KeyDomain)),
    matters_for_values(OtherDomain, Key, Other, ConflictPairs, KeyTruths),
    some_but_not_all_t(KeyTruths, FirstTruth),
    matters_for_values(KeyDomain, Other, Key, ConflictPairs, OtherTruths),
    every_true_t(OtherTruths, SecondTruth),
    truth_and(FirstTruth, SecondTruth, Truth).

matters_for_values([], _, _, _, []).
matters_for_values([Value|Values], Key, Other, ConflictPairs, [Truth|Truths]) :-
    matters_for_t(ConflictPairs, Key, Other, Value, Truth),
    matters_for_values(Values, Key, Other, ConflictPairs, Truths).

matters_for_t([], _, _, _, false).
matters_for_t([PairKey - (FirstPath - SecondPath)|Pairs], Key, Other, Value, Truth) :-
    PairKey == Key,
    compatible_t(FirstPath, Other, Value, FirstTruth),
    compatible_t(SecondPath, Other, Value, SecondTruth),
    truth_and(FirstTruth, SecondTruth, BothTruth),
    matters_found(BothTruth, Pairs, Key, Other, Value, Truth).
matters_for_t([PairKey - _|Pairs], Key, Other, Value, Truth) :-
    PairKey \== Key,
    matters_for_t(Pairs, Key, Other, Value, Truth).

matters_found(true, _, _, _, _, true).
matters_found(false, Pairs, Key, Other, Value, Truth) :-
    matters_for_t(Pairs, Key, Other, Value, Truth).

compatible_t(Path, Key, Value, Truth) :-
    path_lookup(Path, Key, Found),
    found_compatible(Found, Value, Truth).

found_compatible(none, _, true).
found_compatible(found(Present), Value, Truth) :-
    same_term_t(Present, Value, Truth).

some_but_not_all_t(Truths, Truth) :-
    memberd_t(true, Truths, HasTrue),
    memberd_t(false, Truths, HasFalse),
    truth_and(HasTrue, HasFalse, Truth).

every_true_t(Truths, Truth) :-
    memberd_t(false, Truths, HasFalse),
    truth_not(HasFalse, Truth).

first_mattering([Key|Keys], MatteringKeys, Found) :-
    memberd_t(Key, MatteringKeys, Matters),
    mattering_step(Matters, Key, Keys, MatteringKeys, Found).

mattering_step(true, Key, _, _, Key).
mattering_step(false, _, Keys, MatteringKeys, Found) :-
    first_mattering(Keys, MatteringKeys, Found).

same_term_t(First, Second, true) :-
    First == Second.
same_term_t(First, Second, false) :-
    First \== Second.

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_not(true, false).
truth_not(false, true).

decide_data_act_exceptional_need_data_sharing(Profile, data_act_exceptional_need_data_sharing_verdict(Status, Citations)) :-
    data_holder_duty_status(Profile, Status, Citations).

data_act_exceptional_need_data_sharing_status(Profile, Status) :-
    decide_data_act_exceptional_need_data_sharing(Profile, data_act_exceptional_need_data_sharing_verdict(Status, _Citations)).

data_act_exceptional_need_data_sharing_decision_resolvable(Profile) :-
    decide_data_act_exceptional_need_data_sharing(Profile, _Verdict).

data_act_exceptional_need_data_sharing_checklist(Profile, Items) :-
    data_act_exceptional_need_data_sharing_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _, [item(input, unmet(input_problems([Problem|Problems])), cite(eu_reg_2023_2854_art_14_t1))]).
checklist_for([], Profile, [item(requester_named, RequesterStatus, cite(eu_reg_2023_2854_art_14_t1)), item(not_law_enforcement_customs_or_taxation, ScopeStatus, cite(eu_reg_2023_2854_art_16_2)), item(data_holder_legal_person, LegalStatus, cite(eu_reg_2023_2854_art_14_t1)), item(exceptional_need, NeedStatus, cite(eu_reg_2023_2854_art_15_1)), item(request_duly_reasoned, ReasonedStatus, cite(eu_reg_2023_2854_art_14_t1)), item(article_17_requirements_met, RequirementsStatus, cite(eu_reg_2023_2854_art_18_2_c)), item(data_holder_control, ControlStatus, cite(eu_reg_2023_2854_art_18_2_a)), item(no_earlier_similar_request, EarlierStatus, cite(eu_reg_2023_2854_art_18_2_b))]) :-
    requester_row(Profile, RequesterStatus),
    value_row(Profile, request_serves_law_enforcement_customs_or_taxation, false, law_enforcement_customs_or_taxation, ScopeStatus),
    value_row(Profile, data_holder_is_legal_person_not_public_sector_body, true, not_legal_person_outside_public_sector, LegalStatus),
    need_row(Profile, NeedStatus),
    value_row(Profile, request_duly_reasoned, true, request_not_duly_reasoned, ReasonedStatus),
    value_row(Profile, request_meets_article_17_requirements, true, article_17_not_met, RequirementsStatus),
    value_row(Profile, data_holder_has_control_over_requested_data, true, no_control_over_data, ControlStatus),
    value_row(Profile, earlier_similar_request_not_erased, false, earlier_similar_request_not_erased, EarlierStatus).

requester_row(Profile, Status) :-
    implements(eu_reg_2023_2854_art_14_t1),
    key_state(Profile, requester_kind, State),
    requester_row_status(State, Profile, Status).

requester_row_status(absent, _, unknown([requester_kind])).
requester_row_status(unsure, _, unknown([requester_kind])).
requester_row_status(given, Profile, Status) :-
    profile_get(Profile, requester_kind, Kind),
    memberd_t(Kind, [public_sector_body, commission, european_central_bank, union_body], Named),
    matched_status(Named, requester_not_named, Status).

value_row(Profile, Key, Wanted, Reason, Status) :-
    key_state(Profile, Key, State),
    row_status(State, Profile, Key, Wanted, Reason, Status).

row_status(absent, _, Key, _, _, unknown([Key])).
row_status(unsure, _, Key, _, _, unknown([Key])).
row_status(given, Profile, Key, Wanted, Reason, Status) :-
    profile_get(Profile, Key, Value),
    same_term_t(Value, Wanted, Same),
    matched_status(Same, Reason, Status).

matched_status(true, _, met).
matched_status(false, Reason, unmet(Reason)).

need_row(Profile, Status) :-
    implements(eu_reg_2023_2854_art_15_1),
    exceptional_need_status(Profile, Result, _Citations),
    need_row_status(Result, Status).

need_row_status(exceptional_need_public_emergency, met).
need_row_status(exceptional_need_other, met).
need_row_status(no_exceptional_need, unmet(no_exceptional_need)).
need_row_status(not_applicable, unmet(chapter_not_applicable)).
need_row_status(indeterminate(Keys), unknown(Keys)).
need_row_status(needs_legal_review(open_textured(Key, _), _), unknown([Key])).

data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, Decision, Items)) :-
    data_act_exceptional_need_data_sharing_checklist(Profile, Items),
    item_kinds(Items, Kinds),
    memberd_t(unmet, Kinds, HasUnmet),
    memberd_t(unknown, Kinds, HasUnknown),
    checklist_decision(HasUnmet, HasUnknown, Decision).

item_kinds([], []).
item_kinds([item(_, Status, _)|Items], [Kind|Kinds]) :-
    status_kind(Status, Kind),
    item_kinds(Items, Kinds).

status_kind(met, met).
status_kind(unmet(_), unmet).
status_kind(unknown(_), unknown).

checklist_decision(true, _, ineligible).
checklist_decision(false, true, indeterminate).
checklist_decision(false, false, eligible).

test(an_empty_profile_asks_first_for_the_requester) :-
    exceptional_need_status([], Result, Citations),
    Result == indeterminate([requester_kind]),
    Citations == [].
test(a_public_emergency_gives_an_exceptional_need) :-
    exceptional_need_status([attribute(requester_kind, commission), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true)], Result, Citations),
    Result == exceptional_need_public_emergency,
    Citations == [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_1_a)].
test(an_unsure_limit_goes_to_a_lawyer) :-
    exceptional_need_status([attribute(requester_kind, public_sector_body), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, unsure), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true)], Result, Citations),
    Result == needs_legal_review(open_textured(need_limited_in_time_and_scope, cite(eu_reg_2023_2854_art_15_1)), [inputs_relied_on([requester_kind - public_sector_body, request_serves_law_enforcement_customs_or_taxation - false, need_limited_in_time_and_scope - unsure, public_emergency_exists - true, data_necessary_to_respond_to_public_emergency - true, data_not_obtainable_by_alternative_means_in_time - true])]),
    Citations == [].
test(an_other_requester_is_not_applicable_whatever_is_absent) :-
    data_request_requirements_status([attribute(requester_kind, other_requester)], Result, _),
    Result == not_applicable.
test(a_full_duty_profile_gives_the_duty) :-
    findall(Result - Citations, data_holder_duty_status([attribute(requester_kind, public_sector_body), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(data_holder_is_legal_person_not_public_sector_body, true), attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true), attribute(request_duly_reasoned, true), attribute(request_meets_article_17_requirements, true), attribute(data_holder_has_control_over_requested_data, true), attribute(earlier_similar_request_not_erased, false)], Result, Citations), Answers),
    Answers == [data_must_be_made_available - [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)]].
test(a_full_duty_profile_is_eligible) :-
    data_act_exceptional_need_data_sharing_eligibility([attribute(requester_kind, public_sector_body), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(data_holder_is_legal_person_not_public_sector_body, true), attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true), attribute(request_duly_reasoned, true), attribute(request_meets_article_17_requirements, true), attribute(data_holder_has_control_over_requested_data, true), attribute(earlier_similar_request_not_erased, false)], assessment(data_holder_duty, eligible, _)).
test(a_late_emergency_decline_is_out_of_time) :-
    decline_period_status([attribute(request_made_under, article_15_1_a), attribute(working_days_from_receipt_to_decline, 6)], Result, Citations),
    Result == decline_out_of_time,
    Citations == [cite(eu_reg_2023_2854_art_18_2)].
test(within_thirty_days_the_undue_delay_is_asked) :-
    decline_period_status([attribute(request_made_under, article_15_1_b), attribute(working_days_from_receipt_to_decline, 6)], Result, _),
    Result == indeterminate([decline_without_undue_delay]).
test(the_basis_of_the_request_is_asked_before_the_delay) :-
    decline_period_status([attribute(working_days_from_receipt_to_decline, 10)], Result, _),
    Result == indeterminate([request_made_under]).
test(an_unknown_key_is_an_input_problem) :-
    compensation_status([attribute(foo, 1)], Result, Citations),
    Result == input_problems([unknown_key(foo)]),
    Citations == [].
test(sharing_with_eurostat_is_permitted_with_notice) :-
    received_data_act_status([attribute(received_data_act_kind, sharing_with_statistical_institute_or_eurostat), attribute(act_serves_competing_product, false)], Result, Citations),
    Result == sharing_permitted_with_notice_to_data_holder,
    Citations == [cite(eu_reg_2023_2854_art_17_4), cite(eu_reg_2023_2854_art_21_1), cite(eu_reg_2023_2854_art_21_5)].
test(the_commission_always_notifies_first) :-
    cross_border_notification_status([attribute(requester_kind, commission)], Result, _),
    Result == prior_notification_required.
test(official_statistics_with_a_purchase_ban_get_no_compensation) :-
    compensation_status([attribute(request_made_under, article_15_1_b), attribute(task_is_official_statistics, true), attribute(purchase_not_allowed_by_national_law, true)], Result, _),
    Result == no_compensation.
test(personal_data_disclosed_are_pseudonymised) :-
    personal_data_treatment_status([attribute(data_requested_include_personal_data, true), attribute(disclosure_of_personal_data_required, true)], Result, _),
    Result == pseudonymise.
test(erasure_waits_for_the_end_of_necessity) :-
    received_data_erasure_status([attribute(data_no_longer_necessary_for_stated_purpose, false)], Result, _),
    Result == erasure_not_due.

test(a_public_emergency_is_not_no_exceptional_need, fail) :-
    exceptional_need_status([attribute(requester_kind, commission), attribute(request_serves_law_enforcement_customs_or_taxation, false), attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true)], no_exceptional_need, _).
