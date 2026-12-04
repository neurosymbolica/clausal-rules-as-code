% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [decide_gdpr_representative_in_the_union/2, gdpr_representative_in_the_union_status/2, gdpr_representative_in_the_union_checklist/2, gdpr_representative_in_the_union_decision_resolvable/1, gdpr_representative_in_the_union_status_values/1, representative_establishment_check/3, representative_mandate_check/3, representative_addressable_by/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_subject/1, gdpr_representative_in_the_union_profile_for/2, gdpr_representative_in_the_union_assess/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).

subject_answers(Subject, EstablishmentResult, MandateResult, AddresserResult, Citations) :-
    gdpr_representative_in_the_union_assess(Subject, gdpr_representative_in_the_union_verdict(representative_answers(EstablishmentResult, MandateResult, AddresserResult), Citations)).

all_final_citations([cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).

establishment_answers(Subject, Answers) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    findall(Result - Citations, representative_establishment_check(Profile, Result, Citations), Answers).

mandate_answers(Subject, Answers) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    findall(Result - Citations, representative_mandate_check(Profile, Result, Citations), Answers).

addresser_answers(Subject, Answers) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    findall(Result - Citations, representative_addressable_by(Profile, Result, Citations), Answers).

test(every_subject_resolves_exactly_once) :-
    findall(Subject, gdpr_representative_in_the_union_subject(Subject), Subjects),
    length(Subjects, 15),
    findall(Subject - Verdict, (member(Subject, Subjects), gdpr_representative_in_the_union_assess(Subject, Verdict)), Assessed),
    length(Assessed, 15).
test(every_subject_is_resolvable) :-
    findall(Subject, (gdpr_representative_in_the_union_subject(Subject), gdpr_representative_in_the_union_profile_for(Subject, Profile), gdpr_representative_in_the_union_decision_resolvable(Profile)), Resolvable),
    length(Resolvable, 15).
test(a_representative_meeting_article_27_meets_every_check) :-
    subject_answers(representative_meeting_article_27, EstablishmentResult, MandateResult, AddresserResult, Citations),
    EstablishmentResult == representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred),
    MandateResult == representative_result(mandate_meets_article_27_4, legal_action_not_barred),
    AddresserResult == representative_result(named_in_article_27_4, legal_action_not_barred),
    all_final_citations(FinalCitations),
    Citations == FinalCitations.
test(a_representative_outside_the_data_subject_states_fails_article_27_3) :-
    subject_answers(representative_outside_the_data_subject_states, EstablishmentResult, MandateResult, _, _),
    EstablishmentResult == representative_result(not_established_in_a_member_state_of_the_data_subjects, legal_action_not_barred),
    MandateResult == representative_result(mandate_meets_article_27_4, legal_action_not_barred).
test(a_representative_in_no_member_state_fails_before_the_list_is_read) :-
    subject_answers(representative_in_no_member_state, representative_result(not_established_in_a_member_state, legal_action_not_barred), _, _, _).
test(a_mandate_without_data_subjects_does_not_meet_article_27_4) :-
    subject_answers(mandate_without_data_subjects, EstablishmentResult, MandateResult, _, _),
    MandateResult == representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred),
    EstablishmentResult == representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred).
test(an_unsure_mandate_is_handed_to_a_lawyer) :-
    subject_answers(mandate_unsure_on_all_issues, _, MandateResult, _, Citations),
    MandateResult == needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, mandate_covers_supervisory_authorities - true, mandate_covers_data_subjects - true, mandate_covers_all_issues_related_to_processing - unsure])]),
    all_final_citations(FinalCitations),
    Citations == FinalCitations.
test(another_addresser_is_not_named_not_excluded) :-
    subject_answers(other_addresser_on_a_processing_issue, _, _, AddresserResult, _),
    AddresserResult == representative_result(not_named_not_excluded, legal_action_not_barred).
test(a_data_subject_is_named_in_article_27_4) :-
    subject_answers(data_subject_addresser_on_a_processing_issue, _, _, representative_result(named_in_article_27_4, legal_action_not_barred), _).
test(an_issue_outside_processing_is_outside_article_27_4) :-
    subject_answers(issue_outside_processing, _, _, representative_result(outside_article_27_4, legal_action_not_barred), _).
test(an_unsure_issue_with_an_addresser_is_handed_to_a_lawyer) :-
    subject_answers(issue_unsure_with_supervisory_authority, _, _, AddresserResult, _),
    AddresserResult == needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, issue_related_to_processing - unsure, addresser - supervisory_authority])]).
test(an_unsure_issue_still_names_the_missing_addresser) :-
    subject_answers(issue_unsure_without_addresser, EstablishmentResult, _, AddresserResult, _),
    AddresserResult == indeterminate([addresser]),
    EstablishmentResult == representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred).
test(a_scope_not_settled_gives_scope_not_settled_everywhere) :-
    subject_answers(scope_not_settled_in_the_scope_order, EstablishmentResult, MandateResult, AddresserResult, Citations),
    EstablishmentResult == representative_result(scope_not_settled, article_27_5_not_reached),
    MandateResult == representative_result(scope_not_settled, article_27_5_not_reached),
    AddresserResult == representative_result(scope_not_settled, article_27_5_not_reached),
    Citations == [].
test(an_exemption_gives_no_representative_duty) :-
    subject_answers(exempt_under_article_27_2_a, EstablishmentResult, MandateResult, AddresserResult, Citations),
    EstablishmentResult == representative_result(no_representative_duty, article_27_5_not_reached),
    MandateResult == representative_result(no_representative_duty, article_27_5_not_reached),
    AddresserResult == representative_result(no_representative_duty, article_27_5_not_reached),
    Citations == [].
test(no_designation_gives_no_representative_designated) :-
    subject_answers(representative_not_designated, EstablishmentResult, MandateResult, AddresserResult, Citations),
    EstablishmentResult == representative_result(no_representative_designated, article_27_5_not_reached),
    MandateResult == representative_result(no_representative_designated, article_27_5_not_reached),
    AddresserResult == representative_result(no_representative_designated, article_27_5_not_reached),
    Citations == [].
test(a_missing_scope_answer_is_named_by_every_query) :-
    subject_answers(scope_answer_missing, EstablishmentResult, MandateResult, AddresserResult, Citations),
    EstablishmentResult == indeterminate([representative_requirement]),
    MandateResult == indeterminate([representative_requirement]),
    AddresserResult == indeterminate([representative_requirement]),
    Citations == [].
test(a_designation_stated_as_unsure_is_an_input_problem) :-
    subject_answers(designation_stated_as_unsure, EstablishmentResult, MandateResult, AddresserResult, Citations),
    EstablishmentResult == input_problems([wrong_type(representative_designated)]),
    MandateResult == input_problems([wrong_type(representative_designated)]),
    AddresserResult == input_problems([wrong_type(representative_designated)]),
    Citations == [].
test(establishment_check_established_in_a_member_state_of_the_data_subjects) :-
    establishment_answers(representative_meeting_article_27, Answers),
    Answers == [representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]].
test(establishment_check_not_established_in_a_member_state_of_the_data_subjects) :-
    establishment_answers(representative_outside_the_data_subject_states, Answers),
    Answers == [representative_result(not_established_in_a_member_state_of_the_data_subjects, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]].
test(establishment_check_not_established_in_a_member_state) :-
    establishment_answers(representative_in_no_member_state, Answers),
    Answers == [representative_result(not_established_in_a_member_state, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]].
test(establishment_check_scope_not_settled) :-
    establishment_answers(scope_not_settled_in_the_scope_order, Answers),
    Answers == [representative_result(scope_not_settled, article_27_5_not_reached) - []].
test(establishment_check_no_representative_duty) :-
    establishment_answers(exempt_under_article_27_2_a, Answers),
    Answers == [representative_result(no_representative_duty, article_27_5_not_reached) - []].
test(establishment_check_no_representative_designated) :-
    establishment_answers(representative_not_designated, Answers),
    Answers == [representative_result(no_representative_designated, article_27_5_not_reached) - []].
test(establishment_check_names_the_missing_requirement) :-
    establishment_answers(scope_answer_missing, Answers),
    Answers == [indeterminate([representative_requirement]) - []].
test(establishment_check_names_the_missing_data_subject_list) :-
    findall(Result - Citations, representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland)], Result, Citations), Answers),
    Answers == [indeterminate([data_subject_member_states]) - []].
test(establishment_check_names_the_member_state_before_the_list) :-
    representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true)], indeterminate([representative_member_state]), []).
test(establishment_check_reads_the_list_as_a_set) :-
    findall(Result, representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, france), attribute(data_subject_member_states, [france, france, ireland])], Result, _Citations), Results),
    Results == [representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred)].
test(establishment_check_input_problems) :-
    establishment_answers(designation_stated_as_unsure, Answers),
    Answers == [input_problems([wrong_type(representative_designated)]) - []].
test(mandate_check_mandate_meets_article_27_4) :-
    mandate_answers(representative_meeting_article_27, Answers),
    Answers == [representative_result(mandate_meets_article_27_4, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]].
test(mandate_check_mandate_does_not_meet_article_27_4) :-
    mandate_answers(mandate_without_data_subjects, Answers),
    Answers == [representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]].
test(mandate_check_unsure_goes_to_a_lawyer) :-
    mandate_answers(mandate_unsure_on_all_issues, Answers),
    Answers == [needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, mandate_covers_supervisory_authorities - true, mandate_covers_data_subjects - true, mandate_covers_all_issues_related_to_processing - unsure])]) - []].
test(mandate_check_scope_not_settled) :-
    mandate_answers(scope_not_settled_in_the_scope_order, Answers),
    Answers == [representative_result(scope_not_settled, article_27_5_not_reached) - []].
test(mandate_check_no_representative_duty) :-
    mandate_answers(exempt_under_article_27_2_a, Answers),
    Answers == [representative_result(no_representative_duty, article_27_5_not_reached) - []].
test(mandate_check_no_representative_designated) :-
    mandate_answers(representative_not_designated, Answers),
    Answers == [representative_result(no_representative_designated, article_27_5_not_reached) - []].
test(mandate_check_names_the_missing_requirement) :-
    mandate_answers(scope_answer_missing, Answers),
    Answers == [indeterminate([representative_requirement]) - []].
test(mandate_check_names_the_first_absent_element) :-
    representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_all_issues_related_to_processing, unsure)], indeterminate([mandate_covers_data_subjects]), []).
test(mandate_check_input_problems) :-
    mandate_answers(designation_stated_as_unsure, Answers),
    Answers == [input_problems([wrong_type(representative_designated)]) - []].
test(addressable_by_named_in_article_27_4) :-
    addresser_answers(representative_meeting_article_27, Answers),
    Answers == [representative_result(named_in_article_27_4, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]].
test(addressable_by_data_subject_is_named) :-
    addresser_answers(data_subject_addresser_on_a_processing_issue, Answers),
    Answers == [representative_result(named_in_article_27_4, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]].
test(addressable_by_not_named_not_excluded) :-
    addresser_answers(other_addresser_on_a_processing_issue, Answers),
    Answers == [representative_result(not_named_not_excluded, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]].
test(addressable_by_outside_article_27_4) :-
    addresser_answers(issue_outside_processing, Answers),
    Answers == [representative_result(outside_article_27_4, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]].
test(addressable_by_unsure_issue_goes_to_a_lawyer) :-
    addresser_answers(issue_unsure_with_supervisory_authority, Answers),
    Answers == [needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, issue_related_to_processing - unsure, addresser - supervisory_authority])]) - []].
test(addressable_by_unsure_issue_names_the_missing_addresser) :-
    addresser_answers(issue_unsure_without_addresser, Answers),
    Answers == [indeterminate([addresser]) - []].
test(addressable_by_scope_not_settled) :-
    addresser_answers(scope_not_settled_in_the_scope_order, Answers),
    Answers == [representative_result(scope_not_settled, article_27_5_not_reached) - []].
test(addressable_by_no_representative_duty) :-
    addresser_answers(exempt_under_article_27_2_a, Answers),
    Answers == [representative_result(no_representative_duty, article_27_5_not_reached) - []].
test(addressable_by_no_representative_designated) :-
    addresser_answers(representative_not_designated, Answers),
    Answers == [representative_result(no_representative_designated, article_27_5_not_reached) - []].
test(addressable_by_names_the_missing_requirement) :-
    addresser_answers(scope_answer_missing, Answers),
    Answers == [indeterminate([representative_requirement]) - []].
test(addressable_by_input_problems) :-
    addresser_answers(designation_stated_as_unsure, Answers),
    Answers == [input_problems([wrong_type(representative_designated)]) - []].
test(the_input_check_passes_a_fixture_profile) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    gdpr_representative_in_the_union_input_problems(Profile, []).
test(the_input_check_names_an_unknown_key) :-
    gdpr_representative_in_the_union_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_status_is_the_three_answers) :-
    gdpr_representative_in_the_union_profile_for(representative_outside_the_data_subject_states, Profile),
    gdpr_representative_in_the_union_status(Profile, representative_answers(representative_result(not_established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), representative_result(mandate_meets_article_27_4, legal_action_not_barred), representative_result(named_in_article_27_4, legal_action_not_barred))).
test(every_final_outcome_is_in_the_status_vocabulary) :-
    gdpr_representative_in_the_union_status_values(StatusValues),
    findall(Atom, (gdpr_representative_in_the_union_subject(Subject), subject_answers(Subject, EstablishmentResult, MandateResult, AddresserResult, _), member(representative_result(Outcome, LegalAction), [EstablishmentResult, MandateResult, AddresserResult]), member(Atom, [Outcome, LegalAction])), Atoms),
    sort(Atoms, DistinctAtoms),
    subtract(DistinctAtoms, StatusValues, Unlisted),
    Unlisted == [].
test(the_checklist_carries_one_cited_item_per_query) :-
    gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, Profile),
    gdpr_representative_in_the_union_checklist(Profile, Checklist),
    Checklist = [_FirstItem|_OtherItems],
    length(Checklist, 3),
    member(item(establishment_in_a_member_state_of_the_data_subjects, representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), cite(eu_reg_2016_679_art_27_3)), Checklist),
    member(item(mandate_to_be_addressed, representative_result(mandate_meets_article_27_4, legal_action_not_barred), cite(eu_reg_2016_679_art_27_4)), Checklist),
    member(item(addresser_named_in_article_27_4, representative_result(named_in_article_27_4, legal_action_not_barred), cite(eu_reg_2016_679_art_27_4)), Checklist).
test(the_checklist_of_a_near_miss_records_the_failure) :-
    gdpr_representative_in_the_union_profile_for(mandate_without_data_subjects, Profile),
    gdpr_representative_in_the_union_checklist(Profile, Checklist),
    member(item(mandate_to_be_addressed, representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred), cite(eu_reg_2016_679_art_27_4)), Checklist).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, (gdpr_representative_in_the_union_subject(Subject), gdpr_representative_in_the_union_profile_for(Subject, Profile), gdpr_representative_in_the_union_checklist(Profile, [_|_])), Checked),
    length(Checked, 15).
test(an_unbound_profile_gets_one_input_problem_answer) :-
    findall(Verdict, decide_gdpr_representative_in_the_union(_, Verdict), Verdicts),
    Verdicts == [gdpr_representative_in_the_union_verdict(representative_answers(input_problems([wrong_type(profile)]), input_problems([wrong_type(profile)]), input_problems([wrong_type(profile)])), [])].

test(a_representative_outside_the_data_subject_states_is_not_established_there, fail) :-
    subject_answers(representative_outside_the_data_subject_states, representative_result(established_in_a_member_state_of_the_data_subjects, _), _, _, _).
test(a_representative_in_the_data_subject_states_is_not_outside_them, fail) :-
    subject_answers(representative_meeting_article_27, representative_result(not_established_in_a_member_state_of_the_data_subjects, _), _, _, _).
test(a_representative_in_no_member_state_is_not_established_in_their_state, fail) :-
    subject_answers(representative_in_no_member_state, representative_result(established_in_a_member_state_of_the_data_subjects, _), _, _, _).
test(a_mandate_without_data_subjects_does_not_meet_it, fail) :-
    subject_answers(mandate_without_data_subjects, _, representative_result(mandate_meets_article_27_4, _), _, _).
test(a_full_mandate_is_not_a_failing_mandate, fail) :-
    subject_answers(representative_meeting_article_27, _, representative_result(mandate_does_not_meet_article_27_4, _), _, _).
test(an_unsure_mandate_is_not_decided_crisply, fail) :-
    subject_answers(mandate_unsure_on_all_issues, _, representative_result(_, _), _, _).
test(another_addresser_is_not_named, fail) :-
    subject_answers(other_addresser_on_a_processing_issue, _, _, representative_result(named_in_article_27_4, _), _).
test(a_data_subject_is_not_merely_not_excluded, fail) :-
    subject_answers(data_subject_addresser_on_a_processing_issue, _, _, representative_result(not_named_not_excluded, _), _).
test(an_issue_outside_processing_is_not_named, fail) :-
    subject_answers(issue_outside_processing, _, _, representative_result(named_in_article_27_4, _), _).
test(a_processing_issue_is_not_outside_article_27_4, fail) :-
    subject_answers(representative_meeting_article_27, _, _, representative_result(outside_article_27_4, _), _).
test(an_unsure_issue_without_addresser_is_not_yet_for_a_lawyer, fail) :-
    subject_answers(issue_unsure_without_addresser, _, _, needs_legal_review(_, _), _).
test(a_required_representative_is_not_scope_not_settled, fail) :-
    subject_answers(representative_meeting_article_27, representative_result(scope_not_settled, _), _, _, _).
test(an_exemption_does_not_reach_article_27_5, fail) :-
    subject_answers(exempt_under_article_27_2_a, representative_result(_, legal_action_not_barred), _, _, _).
test(a_designated_representative_is_not_undesignated, fail) :-
    subject_answers(representative_meeting_article_27, representative_result(no_representative_designated, _), _, _, _).
test(a_well_formed_profile_has_no_input_problem, fail) :-
    subject_answers(representative_meeting_article_27, input_problems(_), _, _, _).
test(establishment_check_outside_the_states_is_not_established_there, fail) :-
    gdpr_representative_in_the_union_profile_for(representative_outside_the_data_subject_states, Profile),
    representative_establishment_check(Profile, representative_result(established_in_a_member_state_of_the_data_subjects, _), _).
test(mandate_check_a_failing_mandate_does_not_meet_it, fail) :-
    gdpr_representative_in_the_union_profile_for(mandate_without_data_subjects, Profile),
    representative_mandate_check(Profile, representative_result(mandate_meets_article_27_4, _), _).
test(addressable_by_another_addresser_is_not_named, fail) :-
    gdpr_representative_in_the_union_profile_for(other_addresser_on_a_processing_issue, Profile),
    representative_addressable_by(Profile, representative_result(named_in_article_27_4, _), _).
test(the_input_check_passes_no_unknown_key, fail) :-
    gdpr_representative_in_the_union_input_problems([attribute(colour, red)], []).

cp_test_names([every_subject_resolves_exactly_once, every_subject_is_resolvable, a_representative_meeting_article_27_meets_every_check, a_representative_outside_the_data_subject_states_fails_article_27_3, a_representative_in_no_member_state_fails_before_the_list_is_read, a_mandate_without_data_subjects_does_not_meet_article_27_4, an_unsure_mandate_is_handed_to_a_lawyer, another_addresser_is_not_named_not_excluded, a_data_subject_is_named_in_article_27_4, an_issue_outside_processing_is_outside_article_27_4, an_unsure_issue_with_an_addresser_is_handed_to_a_lawyer, an_unsure_issue_still_names_the_missing_addresser, a_scope_not_settled_gives_scope_not_settled_everywhere, an_exemption_gives_no_representative_duty, no_designation_gives_no_representative_designated, a_missing_scope_answer_is_named_by_every_query, a_designation_stated_as_unsure_is_an_input_problem, establishment_check_established_in_a_member_state_of_the_data_subjects, establishment_check_not_established_in_a_member_state_of_the_data_subjects, establishment_check_not_established_in_a_member_state, establishment_check_scope_not_settled, establishment_check_no_representative_duty, establishment_check_no_representative_designated, establishment_check_names_the_missing_requirement, establishment_check_names_the_missing_data_subject_list, establishment_check_names_the_member_state_before_the_list, establishment_check_reads_the_list_as_a_set, establishment_check_input_problems, mandate_check_mandate_meets_article_27_4, mandate_check_mandate_does_not_meet_article_27_4, mandate_check_unsure_goes_to_a_lawyer, mandate_check_scope_not_settled, mandate_check_no_representative_duty, mandate_check_no_representative_designated, mandate_check_names_the_missing_requirement, mandate_check_names_the_first_absent_element, mandate_check_input_problems, addressable_by_named_in_article_27_4, addressable_by_data_subject_is_named, addressable_by_not_named_not_excluded, addressable_by_outside_article_27_4, addressable_by_unsure_issue_goes_to_a_lawyer, addressable_by_unsure_issue_names_the_missing_addresser, addressable_by_scope_not_settled, addressable_by_no_representative_duty, addressable_by_no_representative_designated, addressable_by_names_the_missing_requirement, addressable_by_input_problems, the_input_check_passes_a_fixture_profile, the_input_check_names_an_unknown_key, the_status_is_the_three_answers, every_final_outcome_is_in_the_status_vocabulary, the_checklist_carries_one_cited_item_per_query, the_checklist_of_a_near_miss_records_the_failure, every_subject_has_a_non_empty_checklist, an_unbound_profile_gets_one_input_problem_answer]).
cp_test_fail_names([a_representative_outside_the_data_subject_states_is_not_established_there, a_representative_in_the_data_subject_states_is_not_outside_them, a_representative_in_no_member_state_is_not_established_in_their_state, a_mandate_without_data_subjects_does_not_meet_it, a_full_mandate_is_not_a_failing_mandate, an_unsure_mandate_is_not_decided_crisply, another_addresser_is_not_named, a_data_subject_is_not_merely_not_excluded, an_issue_outside_processing_is_not_named, a_processing_issue_is_not_outside_article_27_4, an_unsure_issue_without_addresser_is_not_yet_for_a_lawyer, a_required_representative_is_not_scope_not_settled, an_exemption_does_not_reach_article_27_5, a_designated_representative_is_not_undesignated, a_well_formed_profile_has_no_input_problem, establishment_check_outside_the_states_is_not_established_there, mandate_check_a_failing_mandate_does_not_meet_it, addressable_by_another_addresser_is_not_named, the_input_check_passes_no_unknown_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
