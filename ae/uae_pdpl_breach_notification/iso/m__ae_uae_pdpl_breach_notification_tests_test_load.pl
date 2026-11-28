% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_citations, [citation/2, citation_vocabulary/1, implements/1]).

test(the_notices_due_term_carries_its_list) :-
    Result = notices_due([controller_notifies_bureau, controller_notifies_data_subject]),
    Result = notices_due(Notices),
    Notices == [controller_notifies_bureau, controller_notifies_data_subject].
test(the_missing_item_term_carries_its_item) :-
    Result = missing_item(item_b_data_protection_officer_details),
    Result = missing_item(Item),
    Item == item_b_data_protection_officer_details.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([actor_aware_of_breach]),
    Result = indeterminate([Key]),
    Key == actor_aware_of_breach.
test(the_referral_term_carries_reason_and_pairs) :-
    Result = needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - processor])]),
    Result = needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Input == breach_or_violation_of_personal_data,
    CitationKey == uae_pdpl_art_1_data_breach,
    Pairs == [actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - processor].
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([duplicate_key(actor_role), wrong_type(actor_aware_of_breach), unknown_key(colour)]),
    Result = input_problems([First|Rest]),
    First == duplicate_key(actor_role),
    Rest == [wrong_type(actor_aware_of_breach), unknown_key(colour)].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = uae_pdpl_breach_notification_verdict(notification_required, [cite(uae_pdpl_art_9_1)]),
    Verdict = uae_pdpl_breach_notification_verdict(Status, Citations),
    Status == notification_required,
    Citations == [cite(uae_pdpl_art_9_1)].
test(the_compound_of_the_same_name_unifies_with_itself) :-
    indeterminate([actor_role]) = indeterminate([actor_role]).
test(the_final_atoms_are_distinct) :-
    dif(none_required, complete).
test(the_notice_atoms_are_distinct) :-
    dif(processor_notifies_controller, controller_notifies_bureau),
    dif(processor_notifies_controller, controller_notifies_data_subject),
    dif(controller_notifies_bureau, controller_notifies_data_subject).
test(the_item_atoms_are_distinct) :-
    Items = [item_a_nature_of_breach, item_b_data_protection_officer_details, item_c_effects_of_breach, item_d_corrective_measures, item_e_documents_of_violation_and_corrective_actions, item_f_other_bureau_requirements],
    sort(Items, Sorted),
    length(Sorted, 6).
test(the_verdict_status_atoms_are_distinct) :-
    Statuses = [notification_required, no_notification_required, indeterminate, needs_legal_review, input_problems],
    sort(Statuses, Sorted),
    length(Sorted, 5).
test(the_role_atoms_are_distinct) :-
    dif(controller, processor).
test(the_bureau_notice_citation_is_recorded) :-
    citation(uae_pdpl_art_9_1, _Record).
test(every_vocabulary_key_is_recorded) :-
    findall(Key, citation_vocabulary(Key), Keys),
    length(Keys, 10),
    findall(Key, (citation_vocabulary(Key), citation(Key, _)), Recorded),
    Recorded == Keys.
test(the_vocabulary_names_each_returned_key_once) :-
    findall(Key, citation_vocabulary(Key), Keys),
    sort(Keys, Sorted),
    Sorted == [uae_pdpl_art_1_data_breach, uae_pdpl_art_9_1, uae_pdpl_art_9_1_a, uae_pdpl_art_9_1_b, uae_pdpl_art_9_1_c, uae_pdpl_art_9_1_d, uae_pdpl_art_9_1_e, uae_pdpl_art_9_1_f, uae_pdpl_art_9_2, uae_pdpl_art_9_3].
test(a_deferred_key_is_recorded) :-
    citation(uae_pdpl_art_28, _Record).
test(the_marker_holds_for_a_recorded_key) :-
    implements(uae_pdpl_art_9_3).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, unsure), attribute(actor_role, processor)], Problems), Answers),
    Answers == [[]].
test(a_role_given_unsure_is_wrong_type) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(actor_role, unsure)], Problems), Answers),
    Answers == [[wrong_type(actor_role)]].
test(a_repeated_contract_key_is_duplicate_key) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(actor_role, controller), attribute(actor_role, controller)], Problems), Answers),
    Answers == [[duplicate_key(actor_role)]].
test(an_unknown_key_is_named_and_its_value_is_not_checked) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(colour, 42), attribute(colour, blue)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(contract_problems_come_before_unknown_keys) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(colour, blue), attribute(actor_aware_of_breach, unsure)], Problems), Answers),
    Answers == [[wrong_type(actor_aware_of_breach), unknown_key(colour)]].

test(a_bare_atom_is_not_the_compound_of_the_same_name, fail) :-
    indeterminate = indeterminate([actor_role]).
test(a_deferred_key_is_recorded_but_not_in_the_vocabulary, fail) :-
    citation_vocabulary(uae_pdpl_art_28).
test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(uae_pdpl_art_9_5).
test(a_role_given_unsure_is_not_well_formed, fail) :-
    uae_pdpl_breach_notification_input_problems([attribute(actor_role, unsure)], []).

cp_test_names([the_notices_due_term_carries_its_list, the_missing_item_term_carries_its_item, the_indeterminate_term_names_one_key, the_referral_term_carries_reason_and_pairs, the_input_problems_term_carries_its_problems, the_verdict_term_carries_status_and_citations, the_compound_of_the_same_name_unifies_with_itself, the_final_atoms_are_distinct, the_notice_atoms_are_distinct, the_item_atoms_are_distinct, the_verdict_status_atoms_are_distinct, the_role_atoms_are_distinct, the_bureau_notice_citation_is_recorded, every_vocabulary_key_is_recorded, the_vocabulary_names_each_returned_key_once, a_deferred_key_is_recorded, the_marker_holds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_role_given_unsure_is_wrong_type, a_repeated_contract_key_is_duplicate_key, an_unknown_key_is_named_and_its_value_is_not_checked, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, contract_problems_come_before_unknown_keys]).
cp_test_fail_names([a_bare_atom_is_not_the_compound_of_the_same_name, a_deferred_key_is_recorded_but_not_in_the_vocabulary, the_marker_fails_for_an_unrecorded_key, a_role_given_unsure_is_not_well_formed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
