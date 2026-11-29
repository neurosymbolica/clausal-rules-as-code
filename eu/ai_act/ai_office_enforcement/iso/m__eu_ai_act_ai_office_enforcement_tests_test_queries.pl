% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_queries, [ai_office_enforcement_profile_keys/1, ai_office_enforcement_what_if/4, not_applicable_on_date/0, request_meets_article_75a_3/0, officials_may_seal/0, periodic_penalty_payment_may_be_imposed/0, publication_does_not_state_what_article_75d_4_requires/0, date/3, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1]).
:- use_module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [ai_office_enforcement_status/2, ai_office_enforcement_checklist/2, non_compliance_procedure/4, limitation_period_start/4, fine_tier/4]).

test(profile_keys_are_the_contract_keys) :-
    ai_office_enforcement_profile_keys(ProfileKeys),
    ProfileKeys == [information_request_form, request_states_the_legal_basis, request_states_the_purpose, request_specifies_the_information_required, request_sets_the_period_for_providing_the_information, request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, request_indicates_the_fines_of_article_99_5, request_indicates_the_right_of_review_by_the_court_of_justice, copy_of_the_request_sent_to_the_market_surveillance_authority, provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, provider_informed_of_the_relevant_fines_of_article_99_5, provider_informed_of_the_right_of_review_by_the_court_of_justice, market_surveillance_authority_informed_before_the_inspection, inspection_act, premises_land_or_property_of_the_operator_concerned_located_in_the_union, material_relevant_to_the_execution_of_the_officials_tasks, person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, investigation_started, operator_notified_of_the_investigation, reasonable_grounds_to_suspect_non_compliance, commitments_offered_during_proceedings_under_article_75a_2, ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, commitments_made_binding_by_decision, material_change_in_the_facts_on_which_the_decision_was_based, operator_acts_contrary_to_its_commitments, decision_based_on_incomplete_incorrect_or_misleading_information, ai_office_finding, preliminary_findings_communicated_to_the_operator, preliminary_findings_explain_the_measures, non_compliance_decision_orders_measures, measures_implemented, conduct_to_be_fined, conduct_to_be_compelled, limitation_subject, file_item, decision_adopted_under, publication_states_the_names_of_the_parties, publication_states_the_main_content_including_any_penalties].
test(what_if_flips_a_seal_to_a_permission) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(inspection_power, [attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, false)], date(2026, 9, 1)), sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, true, officials_may_seal).
test(what_if_unsure_sends_the_seal_to_a_lawyer) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(inspection_power, [attribute(inspection_act, seal_premises_books_or_records), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, true)], date(2026, 9, 1)), sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, unsure, needs_legal_review(open_textured(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, cite(eu_reg_2024_1689_art_75a_4_e)), [inputs_relied_on([sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection - unsure])])).
test(what_if_a_wrong_value_is_an_input_problem) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(fine_tier, [], date(2026, 9, 1)), conduct_to_be_fined, speeding, input_problems([wrong_type(conduct_to_be_fined)])).
test(what_if_keeps_the_date) :-
    ai_office_enforcement_what_if(ai_office_enforcement_request(file_access, [attribute(file_item, confidential_information)], date(2026, 8, 1)), file_item, other_item_of_the_file, not_applicable_on_date).
test(what_if_leaves_the_profile_unchanged) :-
    Profile = [attribute(file_item, confidential_information)],
    ai_office_enforcement_what_if(ai_office_enforcement_request(file_access, Profile, date(2026, 9, 1)), file_item, other_item_of_the_file, access_under_the_terms_of_a_negotiated_disclosure),
    ai_office_enforcement_status(ai_office_enforcement_request(file_access, Profile, date(2026, 9, 1)), not_covered_by_the_right_of_access_to_the_file).
test(what_if_gives_one_answer) :-
    findall(Result, ai_office_enforcement_what_if(ai_office_enforcement_request(investigation_step, [], date(2026, 9, 1)), investigation_started, false, Result), Results),
    Results == [indeterminate([reasonable_grounds_to_suspect_non_compliance])].
test(status_determination_reads_the_result) :-
    ai_office_enforcement_status(ai_office_enforcement_request(commitments_decision, [attribute(commitments_offered_during_proceedings_under_article_75a_2, true), attribute(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, true)], date(2026, 9, 1)), commitments_to_be_rejected_in_a_reasoned_decision).
test(obligation_surfacing_names_the_duty_due) :-
    non_compliance_procedure([attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, false)], date(2026, 9, 1), preliminary_findings_to_be_communicated_first, [cite(eu_reg_2024_1689_art_75c_2)]).
test(deadline_names_the_day_the_period_runs_from) :-
    limitation_period_start([attribute(limitation_subject, power_to_enforce_a_decision)], date(2026, 9, 1), five_years_from_the_day_the_decision_becomes_final, [cite(eu_reg_2024_1689_art_75c_8)]).
test(factual_lookup_names_the_paragraph_of_article_99) :-
    fine_tier([attribute(conduct_to_be_fined, failure_to_comply_with_a_decision_or_measure_of_the_ai_office)], date(2026, 9, 1), subject_to_administrative_fines_as_referred_to_in_article_99_4, _).
test(justification_carries_a_citation_per_item) :-
    ai_office_enforcement_checklist(ai_office_enforcement_request(measures_description_duty, [attribute(non_compliance_decision_orders_measures, true)], date(2026, 9, 1)), Checklist),
    Checklist = [item(verdict, indeterminate([measures_implemented]), []), item(non_compliance_decision_orders_measures, value(true), cite(eu_reg_2024_1689_art_75c_3)), item(measures_implemented, unknown([measures_implemented]), cite(eu_reg_2024_1689_art_75c_3))].
test(the_input_check_is_re_exported) :-
    ai_office_enforcement_input_problems([attribute(file_item, 7)], [wrong_type(file_item)]).
test(result_atoms_are_served) :-
    not_applicable_on_date,
    request_meets_article_75a_3,
    officials_may_seal,
    periodic_penalty_payment_may_be_imposed,
    publication_does_not_state_what_article_75d_4_requires.
test(constructors_recognise_their_shapes) :-
    date(2026, 8, 2),
    indeterminate([file_item]),
    needs_legal_review(open_textured(material_change_in_the_facts_on_which_the_decision_was_based, cite(eu_reg_2024_1689_art_75b_a)), [inputs_relied_on([material_change_in_the_facts_on_which_the_decision_was_based - unsure])]),
    open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)),
    inputs_relied_on([]),
    provenance(step_4, [cite(eu_reg_2024_1689_art_75b)]),
    input_problems([unknown_key(foo)]).
test(problem_terms_are_data) :-
    Problem = duplicate_key(file_item),
    Problem = duplicate_key(Key),
    Key == file_item.

test(an_atom_is_not_an_indeterminate_list, fail) :-
    indeterminate(file_item).

cp_test_names([profile_keys_are_the_contract_keys, what_if_flips_a_seal_to_a_permission, what_if_unsure_sends_the_seal_to_a_lawyer, what_if_a_wrong_value_is_an_input_problem, what_if_keeps_the_date, what_if_leaves_the_profile_unchanged, what_if_gives_one_answer, status_determination_reads_the_result, obligation_surfacing_names_the_duty_due, deadline_names_the_day_the_period_runs_from, factual_lookup_names_the_paragraph_of_article_99, justification_carries_a_citation_per_item, the_input_check_is_re_exported, result_atoms_are_served, constructors_recognise_their_shapes, problem_terms_are_data]).
cp_test_fail_names([an_atom_is_not_an_indeterminate_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
