% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_queries, [gdpr_representative_in_the_union_profile_keys/1, gdpr_representative_in_the_union_what_if/4, scope_not_settled/0, no_representative_duty/0, no_representative_designated/0, not_established_in_a_member_state/0, established_in_a_member_state_of_the_data_subjects/0, not_established_in_a_member_state_of_the_data_subjects/0, mandate_does_not_meet_article_27_4/0, mandate_meets_article_27_4/0, outside_article_27_4/0, named_in_article_27_4/0, not_named_not_excluded/0, legal_action_not_barred/0, article_27_5_not_reached/0, representative_result/2, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [gdpr_representative_in_the_union_status/2, gdpr_representative_in_the_union_checklist/2, representative_mandate_check/3, representative_addressable_by/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_profile_for/2]).

cited_item(item(_, _, cite(_))).

test(profile_keys_are_the_contract_keys) :-
    gdpr_representative_in_the_union_profile_keys(ProfileKeys),
    ProfileKeys == [representative_requirement, representative_designated, representative_member_state, data_subject_member_states, mandate_covers_supervisory_authorities, mandate_covers_data_subjects, mandate_covers_all_issues_related_to_processing, issue_related_to_processing, addresser].
test(the_reexported_input_check_names_a_duplicate) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject), attribute(addresser, data_subject)], [duplicate_key(addresser)]).
test(status_determination_gives_one_status) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    findall(Status, gdpr_representative_in_the_union_status(Profile, Status), Statuses),
    Statuses == [representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))].
test(compliance_check_of_a_full_mandate) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    representative_mandate_check(Profile, representative_result(mandate_meets_article_27_4, legal_action_not_barred), [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).
test(compliance_check_of_a_mandate_without_data_subjects) :-
    gdpr_representative_in_the_union_profile_for(mandate_without_data_subjects, Profile),
    representative_mandate_check(Profile, representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred), _Citations).
test(the_checklist_cites_each_item) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    findall(Items, gdpr_representative_in_the_union_checklist(Profile, Items), Checklists),
    Checklists == [[item(establishment_in_a_member_state_of_the_data_subjects, representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), cite(eu_reg_2016_679_art_27_3)), item(mandate_to_be_addressed, representative_result(mandate_meets_article_27_4, legal_action_not_barred), cite(eu_reg_2016_679_art_27_4)), item(addresser_named_in_article_27_4, representative_result(named_in_article_27_4, legal_action_not_barred), cite(eu_reg_2016_679_art_27_4))]].
test(every_checklist_item_carries_a_citation) :-
    gdpr_representative_in_the_union_profile_for(mandate_unsure_on_all_issues, Profile),
    gdpr_representative_in_the_union_checklist(Profile, Items),
    length(Items, 3),
    maplist(cited_item, Items).
test(what_if_an_unsettled_scope_answer_settles_every_query) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    findall(Status, gdpr_representative_in_the_union_what_if(Profile, representative_requirement, not_reached, Status), Statuses),
    Statuses == [representative_answers(representative_result(scope_not_settled, article_27_5_not_reached), representative_result(scope_not_settled, article_27_5_not_reached), representative_result(scope_not_settled, article_27_5_not_reached))].
test(what_if_another_addresser_changes_only_the_addresser_answer) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    gdpr_representative_in_the_union_what_if(Profile, addresser, other_addresser, Status),
    Status == representative_answers(representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(not_named_not_excluded, legal_action_not_barred)).
test(what_if_an_unsure_reach_hands_the_judgement_to_a_lawyer) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    gdpr_representative_in_the_union_what_if(Profile, mandate_covers_all_issues_related_to_processing, unsure, representative_answers(_, MandateResult, _)),
    MandateResult = needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on(_)]).
test(the_answer_atom_predicates_hold) :-
    scope_not_settled,
    no_representative_duty,
    no_representative_designated,
    not_established_in_a_member_state,
    established_in_a_member_state_of_the_data_subjects,
    not_established_in_a_member_state_of_the_data_subjects,
    mandate_does_not_meet_article_27_4,
    mandate_meets_article_27_4,
    outside_article_27_4,
    named_in_article_27_4,
    not_named_not_excluded,
    legal_action_not_barred,
    article_27_5_not_reached.
test(the_result_constructors_recognise_their_shapes) :-
    representative_result(scope_not_settled, article_27_5_not_reached),
    indeterminate([addresser]),
    open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)),
    inputs_relied_on([addresser - data_subject]),
    needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([issue_related_to_processing - unsure])]),
    input_problems([wrong_type(addresser)]),
    wrong_type(profile),
    wrong_type(addresser),
    duplicate_key(addresser).

test(another_addresser_is_never_a_permission, fail) :-
    gdpr_representative_in_the_union_profile_for(other_addresser_on_a_processing_issue, Profile),
    representative_addressable_by(Profile, representative_result(named_in_article_27_4, _), _Citations).
test(a_legal_action_atom_is_not_an_outcome, fail) :-
    representative_result(legal_action_not_barred, legal_action_not_barred).
test(an_empty_problem_list_is_not_input_problems, fail) :-
    input_problems([]).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_names_a_duplicate, status_determination_gives_one_status, compliance_check_of_a_full_mandate, compliance_check_of_a_mandate_without_data_subjects, the_checklist_cites_each_item, every_checklist_item_carries_a_citation, what_if_an_unsettled_scope_answer_settles_every_query, what_if_another_addresser_changes_only_the_addresser_answer, what_if_an_unsure_reach_hands_the_judgement_to_a_lawyer, the_answer_atom_predicates_hold, the_result_constructors_recognise_their_shapes]).
cp_test_fail_names([another_addresser_is_never_a_permission, a_legal_action_atom_is_not_an_outcome, an_empty_problem_list_is_not_input_problems]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
