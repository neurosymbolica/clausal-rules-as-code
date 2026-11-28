% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_subject/1, dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2, dsa_arts_20_21_complaints_and_out_of_court_order_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [decide_dsa_arts_20_21_complaints_and_out_of_court_order/2]).

dsa_arts_20_21_complaints_and_out_of_court_order_subject(large_provider_fully_compliant).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(large_provider_information_not_clear).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(micro_enterprise_not_designated).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(micro_enterprise_designated).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(micro_enterprise_designation_absent).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(complaint_outside_six_months_not_free).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(complaint_inside_six_months_not_free).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(complaint_system_effectiveness_unsure).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(complaint_system_not_effective).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(reversal_grounds_reversed).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(reversal_grounds_not_reversed).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(complaint_decision_not_solely_automated).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(complaint_decision_solely_automated).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(same_dispute_resolved_not_engaged).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(same_dispute_open_not_engaged).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(certification_stated_false).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(certification_absent).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(both_outside_facts_absent).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(provider_wins_no_bad_faith).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(provider_wins_bad_faith).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(provider_wins_bad_faith_unstated).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(outcome_not_decided).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(person_stated_not_concerned).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(person_key_missing).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(empty_profile).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(profile_wrong_type).
dsa_arts_20_21_complaints_and_out_of_court_order_subject(profile_duplicate_key).

dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile) :-
    subject_edits(Subject, ProfileEdits),
    baseline_profile(Baseline),
    apply_edits(ProfileEdits, Baseline, Profile).

baseline_profile([attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(complaint_lodged_within_six_months_after_person_informed, true), attribute(complaint_can_be_lodged_electronically_and_free_of_charge, true), attribute(complaint_system_effective, true), attribute(complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, true), attribute(complaint_submitted_through_system, true), attribute(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, true), attribute(complaint_contains_sufficient_grounds_for_reversal, false), attribute(decision_reversed_without_undue_delay, true), attribute(complainant_informed_of_reasoned_decision_without_undue_delay, true), attribute(complainant_informed_of_out_of_court_settlement_and_other_redress, true), attribute(complaint_decision_supervised_by_appropriately_qualified_staff, true), attribute(complaint_decision_not_solely_automated, true), attribute(out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, true), attribute(out_of_court_body_selected_by_person_concerned, true), attribute(same_dispute_already_resolved, false), attribute(provider_engaged_in_good_faith_with_out_of_court_body, true), attribute(out_of_court_decision_outcome, decided_in_favour_of_recipient), attribute(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false), attribute(selected_out_of_court_body_certified, attested(true, attestation(host_service, recorded_moment, stated_reason, none))), attribute(designated_as_very_large_online_platform, attested(false, attestation(host_service, recorded_moment, stated_reason, none)))]).

subject_edits(large_provider_fully_compliant, []).
subject_edits(large_provider_information_not_clear, [set(out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, false)]).
subject_edits(micro_enterprise_not_designated, [set(provider_qualifies_as_micro_or_small_enterprise, true)]).
subject_edits(micro_enterprise_designated, [set(provider_qualifies_as_micro_or_small_enterprise, true), set(designated_as_very_large_online_platform, attested(true, attestation(host_service, recorded_moment, stated_reason, none)))]).
subject_edits(micro_enterprise_designation_absent, [set(provider_qualifies_as_micro_or_small_enterprise, true), drop(designated_as_very_large_online_platform)]).
subject_edits(complaint_outside_six_months_not_free, [set(complaint_lodged_within_six_months_after_person_informed, false), set(complaint_can_be_lodged_electronically_and_free_of_charge, false)]).
subject_edits(complaint_inside_six_months_not_free, [set(complaint_can_be_lodged_electronically_and_free_of_charge, false)]).
subject_edits(complaint_system_effectiveness_unsure, [set(complaint_system_effective, unsure)]).
subject_edits(complaint_system_not_effective, [set(complaint_system_effective, false)]).
subject_edits(reversal_grounds_reversed, [set(complaint_contains_sufficient_grounds_for_reversal, true), set(decision_reversed_without_undue_delay, true)]).
subject_edits(reversal_grounds_not_reversed, [set(complaint_contains_sufficient_grounds_for_reversal, true), set(decision_reversed_without_undue_delay, false)]).
subject_edits(complaint_decision_not_solely_automated, [set(complaint_decision_not_solely_automated, true)]).
subject_edits(complaint_decision_solely_automated, [set(complaint_decision_not_solely_automated, false)]).
subject_edits(same_dispute_resolved_not_engaged, [set(same_dispute_already_resolved, true), set(provider_engaged_in_good_faith_with_out_of_court_body, false)]).
subject_edits(same_dispute_open_not_engaged, [set(provider_engaged_in_good_faith_with_out_of_court_body, false)]).
subject_edits(certification_stated_false, [set(selected_out_of_court_body_certified, attested(false, attestation(host_service, recorded_moment, stated_reason, none)))]).
subject_edits(certification_absent, [drop(selected_out_of_court_body_certified)]).
subject_edits(both_outside_facts_absent, [set(provider_qualifies_as_micro_or_small_enterprise, true), drop(designated_as_very_large_online_platform), drop(selected_out_of_court_body_certified)]).
subject_edits(provider_wins_no_bad_faith, [set(out_of_court_decision_outcome, decided_in_favour_of_provider), set(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, false)]).
subject_edits(provider_wins_bad_faith, [set(out_of_court_decision_outcome, decided_in_favour_of_provider), set(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, true)]).
subject_edits(provider_wins_bad_faith_unstated, [set(out_of_court_decision_outcome, decided_in_favour_of_provider), drop(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith)]).
subject_edits(outcome_not_decided, [set(out_of_court_decision_outcome, not_decided_in_favour_of_either)]).
subject_edits(person_stated_not_concerned, [set(person_concerned_is_recipient_or_notice_submitter, false)]).
subject_edits(person_key_missing, [drop(person_concerned_is_recipient_or_notice_submitter)]).
subject_edits(empty_profile, [clear]).
subject_edits(profile_wrong_type, [set(complaint_system_effective, maybe)]).
subject_edits(profile_duplicate_key, [add(complaint_system_effective, false)]).

apply_edits([], Profile, Profile).
apply_edits([ProfileEdit|RemainingEdits], ProfileIn, ProfileOut) :-
    apply_edit(ProfileEdit, ProfileIn, ProfileNext),
    apply_edits(RemainingEdits, ProfileNext, ProfileOut).

apply_edit(set(AttributeKey, AttributeValue), ProfileIn, ProfileOut) :-
    drop_attribute(ProfileIn, AttributeKey, Remaining),
    append(Remaining, [attribute(AttributeKey, AttributeValue)], ProfileOut).
apply_edit(drop(AttributeKey), ProfileIn, ProfileOut) :-
    drop_attribute(ProfileIn, AttributeKey, ProfileOut).
apply_edit(add(AttributeKey, AttributeValue), ProfileIn, ProfileOut) :-
    append(ProfileIn, [attribute(AttributeKey, AttributeValue)], ProfileOut).
apply_edit(clear, _, []).

drop_attribute([], _, []).
drop_attribute([attribute(ElementKey, _)|Elements], AttributeKey, Remaining) :-
    ElementKey == AttributeKey,
    drop_attribute(Elements, AttributeKey, Remaining).
drop_attribute([attribute(ElementKey, ElementValue)|Elements], AttributeKey, [attribute(ElementKey, ElementValue)|Remaining]) :-
    ElementKey \== AttributeKey,
    drop_attribute(Elements, AttributeKey, Remaining).

dsa_arts_20_21_complaints_and_out_of_court_order_assess(Subject, Result) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile),
    decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, dsa_arts_20_21_complaints_and_out_of_court_order_subject(Subject), Subjects),
    findall(Subject - Profile, (member(Subject, Subjects), dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile)), Pairs),
    length(Subjects, SubjectCount),
    length(Pairs, SubjectCount).
test(the_baseline_has_twenty_four_keys) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    length(Profile, 24).
