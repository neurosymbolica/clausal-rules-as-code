% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_queries, [ai_office_enforcement_profile_keys/1, ai_office_enforcement_what_if/4, not_applicable_on_date/0, request_does_not_state_what_article_75a_3_requires/0, request_content_complete_and_copy_still_to_be_sent/0, request_meets_article_75a_3/0, provider_not_informed_as_article_75a_4_requires/0, prior_information_of_the_market_surveillance_authority_missing/0, inspection_information_duties_met/0, officials_may_enter/0, no_power_to_enter_under_article_75a_4_a/0, officials_may_examine/0, no_power_to_examine_under_article_75a_4_b/0, officials_may_take_or_obtain_copies_or_extracts/0, officials_may_ask_for_explanations_and_record_the_answers/0, no_power_to_ask_under_article_75a_4_d/0, officials_may_seal/0, no_power_to_seal_under_article_75a_4_e/0, operator_to_be_notified_of_the_investigation/0, notification_duty_under_article_75a_2_met/0, may_adopt_a_decision_to_start_an_investigation/0, no_investigation_decision_under_article_75a_2/0, no_commitments_to_decide_on/0, commitments_to_be_rejected_in_a_reasoned_decision/0, commitments_may_be_made_binding_by_decision/0, no_commitment_decision_to_reopen/0, may_reopen_the_proceedings/0, no_ground_to_reopen_under_article_75b/0, proceeding_to_be_closed_by_decision/0, preliminary_findings_to_be_communicated_first/0, preliminary_findings_to_explain_the_measures/0, non_compliance_decision_to_be_adopted/0, no_measures_ordered_in_the_decision/0, description_of_the_measures_taken_now_due/0, description_due_upon_implementation_of_the_measures/0, subject_to_administrative_fines_as_referred_to_in_article_99_5/0, subject_to_administrative_fines_as_referred_to_in_article_99_4/0, no_periodic_penalty_payment_under_article_75c_5/0, periodic_penalty_payment_may_be_imposed/0, five_years_from_the_day_the_infringement_is_committed/0, five_years_from_the_day_the_infringement_ceases/0, five_years_from_the_day_the_decision_becomes_final/0, access_under_the_terms_of_a_negotiated_disclosure/0, not_covered_by_the_right_of_access_to_the_file/0, no_publication_duty_under_article_75d_4/0, publication_states_what_article_75d_4_requires/0, publication_does_not_state_what_article_75d_4_requires/0, date/3, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_citations, [implements/1]).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [ai_office_enforcement_status/2]).

ai_office_enforcement_profile_keys(Keys) :-
    implements(eu_reg_2024_1689_art_75_1),
    implements(eu_reg_2024_1689_art_3_3),
    implements(eu_reg_2024_1689_art_3_4),
    implements(eu_reg_2024_1689_art_3_8),
    implements(eu_reg_2024_1689_art_3_26),
    implements(eu_reg_2024_1689_art_3_47),
    implements(eu_reg_2024_1689_art_3_48),
    Keys = [information_request_form, request_states_the_legal_basis, request_states_the_purpose, request_specifies_the_information_required, request_sets_the_period_for_providing_the_information, request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, request_indicates_the_fines_of_article_99_5, request_indicates_the_right_of_review_by_the_court_of_justice, copy_of_the_request_sent_to_the_market_surveillance_authority, provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, provider_informed_of_the_relevant_fines_of_article_99_5, provider_informed_of_the_right_of_review_by_the_court_of_justice, market_surveillance_authority_informed_before_the_inspection, inspection_act, premises_land_or_property_of_the_operator_concerned_located_in_the_union, material_relevant_to_the_execution_of_the_officials_tasks, person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, investigation_started, operator_notified_of_the_investigation, reasonable_grounds_to_suspect_non_compliance, commitments_offered_during_proceedings_under_article_75a_2, ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, commitments_made_binding_by_decision, material_change_in_the_facts_on_which_the_decision_was_based, operator_acts_contrary_to_its_commitments, decision_based_on_incomplete_incorrect_or_misleading_information, ai_office_finding, preliminary_findings_communicated_to_the_operator, preliminary_findings_explain_the_measures, non_compliance_decision_orders_measures, measures_implemented, conduct_to_be_fined, conduct_to_be_compelled, limitation_subject, file_item, decision_adopted_under, publication_states_the_names_of_the_parties, publication_states_the_main_content_including_any_penalties].

ai_office_enforcement_what_if(ai_office_enforcement_request(Query, Profile, AssessmentDate), OverriddenKey, NewValue, NewResult) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis),
    ai_office_enforcement_status(ai_office_enforcement_request(Query, Hypothesis, AssessmentDate), NewResult).

overridden_profile(Profile, Key, Value, Hypothesis) :-
    exclude(attribute_with_key(Key), Profile, OtherItems),
    append(OtherItems, [attribute(Key, Value)], Hypothesis).

attribute_with_key(Key, attribute(ItemKey, _)) :-
    ItemKey == Key.

not_applicable_on_date.

request_does_not_state_what_article_75a_3_requires.

request_content_complete_and_copy_still_to_be_sent.

request_meets_article_75a_3.

provider_not_informed_as_article_75a_4_requires.

prior_information_of_the_market_surveillance_authority_missing.

inspection_information_duties_met.

officials_may_enter.

no_power_to_enter_under_article_75a_4_a.

officials_may_examine.

no_power_to_examine_under_article_75a_4_b.

officials_may_take_or_obtain_copies_or_extracts.

officials_may_ask_for_explanations_and_record_the_answers.

no_power_to_ask_under_article_75a_4_d.

officials_may_seal.

no_power_to_seal_under_article_75a_4_e.

operator_to_be_notified_of_the_investigation.

notification_duty_under_article_75a_2_met.

may_adopt_a_decision_to_start_an_investigation.

no_investigation_decision_under_article_75a_2.

no_commitments_to_decide_on.

commitments_to_be_rejected_in_a_reasoned_decision.

commitments_may_be_made_binding_by_decision.

no_commitment_decision_to_reopen.

may_reopen_the_proceedings.

no_ground_to_reopen_under_article_75b.

proceeding_to_be_closed_by_decision.

preliminary_findings_to_be_communicated_first.

preliminary_findings_to_explain_the_measures.

non_compliance_decision_to_be_adopted.

no_measures_ordered_in_the_decision.

description_of_the_measures_taken_now_due.

description_due_upon_implementation_of_the_measures.

subject_to_administrative_fines_as_referred_to_in_article_99_5.

subject_to_administrative_fines_as_referred_to_in_article_99_4.

no_periodic_penalty_payment_under_article_75c_5.

periodic_penalty_payment_may_be_imposed.

five_years_from_the_day_the_infringement_is_committed.

five_years_from_the_day_the_infringement_ceases.

five_years_from_the_day_the_decision_becomes_final.

access_under_the_terms_of_a_negotiated_disclosure.

not_covered_by_the_right_of_access_to_the_file.

no_publication_duty_under_article_75d_4.

publication_states_what_article_75d_4_requires.

publication_does_not_state_what_article_75d_4_requires.

date(Year, Month, Day) :-
    integer(Year),
    integer(Month),
    integer(Day).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_]).

open_textured(Judgement, cite(_)) :-
    atom(Judgement).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    atom(Clause),
    clausal_is_list(Citations).

input_problems(Problems) :-
    clausal_is_list(Problems).

test(the_schema_has_forty_keys) :-
    ai_office_enforcement_profile_keys(Keys),
    length(Keys, 40).
test(what_if_grounds_turn_into_a_permission) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(investigation_step, [attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, false)], date(2026, 9, 1)), reasonable_grounds_to_suspect_non_compliance, true, may_adopt_a_decision_to_start_an_investigation).
test(what_if_without_grounds_gives_no_decision) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(investigation_step, [attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, true)], date(2026, 9, 1)), reasonable_grounds_to_suspect_non_compliance, false, no_investigation_decision_under_article_75a_2).
test(what_if_adds_an_absent_key) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(fine_tier, [], date(2026, 9, 1)), conduct_to_be_fined, supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request, subject_to_administrative_fines_as_referred_to_in_article_99_5).
test(what_if_replaces_a_duplicated_key) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file), attribute(file_item, confidential_information)], date(2026, 9, 1)), file_item, other_item_of_the_file, access_under_the_terms_of_a_negotiated_disclosure).
test(the_input_check_is_re_exported) :-
    ai_office_enforcement_input_problems([attribute(foo, true)], [unknown_key(foo)]).
test(result_atoms_are_served) :-
    not_applicable_on_date,
    publication_does_not_state_what_article_75d_4_requires.
test(constructors_recognise_their_shapes) :-
    date(2026, 8, 2),
    indeterminate([file_item]),
    needs_legal_review(open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)), [inputs_relied_on([])]),
    input_problems([wrong_type(profile)]).

test(what_if_without_grounds_is_not_a_permission, fail) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(investigation_step, [attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, true)], date(2026, 9, 1)), reasonable_grounds_to_suspect_non_compliance, false, may_adopt_a_decision_to_start_an_investigation).
test(a_date_of_atoms_is_not_a_date, fail) :-
    date(year, month, day).
