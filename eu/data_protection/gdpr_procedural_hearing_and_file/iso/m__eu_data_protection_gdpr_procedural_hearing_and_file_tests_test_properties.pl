% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [preliminary_findings_check/3, time_limit_check/4, complainant_findings_check/3, new_elements_hearing_check/3, file_access_check/3, confidentiality_claim_check/3, gdpr_procedural_hearing_and_file_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_fixtures, [gdpr_procedural_hearing_and_file_subject/1, gdpr_procedural_hearing_and_file_assess/2]).

verdict_count(Subject, Count) :-
    findall(Verdict, gdpr_procedural_hearing_and_file_assess(Subject, Verdict), Verdicts),
    length(Verdicts, Count).

test(totality_and_determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject - Count, (gdpr_procedural_hearing_and_file_subject(Subject), verdict_count(Subject, Count)), Counts),
    findall(Subject - 1, gdpr_procedural_hearing_and_file_subject(Subject), Expected),
    Counts == Expected.
test(every_subject_verdict_has_the_citation_shape_of_its_kind) :-
    findall(Subject, gdpr_procedural_hearing_and_file_subject(Subject), Subjects),
    findall(Subject, shaped_subject(Subject), ShapedSubjects),
    sort(Subjects, SubjectSet),
    sort(ShapedSubjects, SubjectSet).
test(both_shapes_occur_among_the_subjects) :-
    findall(Shape, (gdpr_procedural_hearing_and_file_subject(Subject), gdpr_procedural_hearing_and_file_assess(Subject, Verdict), verdict_shape(Verdict, Shape)), Shapes),
    sort(Shapes, ShapeSet),
    ShapeSet == [final, status].
test(both_checklist_outcomes_occur_among_the_subjects) :-
    gdpr_procedural_hearing_and_file_assess(findings_complete, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, []), _)),
    gdpr_procedural_hearing_and_file_assess(claim_only_reasons_missing, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met, [_|_]), _)).
test(reply_window_within_days_are_twenty_one_to_forty_two) :-
    within_days(preliminary_findings_reply, preliminary_findings_reply_time_limit_days, Days),
    numlist(21, 42, Days).
test(complainant_window_within_days_are_twenty_one_to_forty_two) :-
    within_days(complainant_views, complainant_views_time_limit_days, Days),
    numlist(21, 42, Days).
test(new_elements_window_within_days_are_twenty_one_to_forty_two) :-
    within_days(new_elements_views, new_elements_views_time_limit_days, Days),
    numlist(21, 42, Days).
test(substantiation_window_within_days_are_zero_to_forty_two) :-
    within_days(confidentiality_substantiation, confidentiality_substantiation_time_limit_days, Days),
    numlist(0, 42, Days).
test(every_day_count_gives_exactly_one_answer) :-
    findall(Day - Result, (between(0, 60, Day), time_limit_check([attribute(new_elements_views_time_limit_days, Day)], new_elements_views, Result, _)), Answers),
    length(Answers, 61).
test(empty_profile_names_the_first_key_of_each_query) :-
    findall(Result, preliminary_findings_check([], Result, _), [FindingsResult]),
    FindingsResult == indeterminate([preliminary_findings_include_findings_of_the_investigation]),
    findall(Result, complainant_findings_check([], Result, _), [ComplainantResult]),
    ComplainantResult == indeterminate([complaint_received_on_matter_of_preliminary_findings]),
    findall(Result, new_elements_hearing_check([], Result, _), [HearingResult]),
    HearingResult == indeterminate([revised_draft_decision_finds_infringement]),
    findall(Result, file_access_check([], Result, _), [AccessResult]),
    AccessResult == indeterminate([document_kind]),
    findall(Result, confidentiality_claim_check([], Result, _), [ClaimResult]),
    ClaimResult == indeterminate([confidential_information_clearly_identified]).
test(file_access_grid_every_profile_has_exactly_one_answer) :-
    findall(Count, (grid_profile(Profile), file_access_answer_count(Profile, Count)), Counts),
    length(Counts, 288),
    sort(Counts, CountSet),
    CountSet == [1].

verdict_shape(gdpr_procedural_hearing_and_file_verdict(indeterminate(_), []), status).
verdict_shape(gdpr_procedural_hearing_and_file_verdict(needs_legal_review(_, _), []), status).
verdict_shape(gdpr_procedural_hearing_and_file_verdict(input_problems(_), []), status).
verdict_shape(gdpr_procedural_hearing_and_file_verdict(Result, [_|_]), final) :-
    final_result(Result).

final_result(checklist_result(_, _)).
final_result(access_result(_, _)).
final_result(Outcome) :-
    atom(Outcome),
    gdpr_procedural_hearing_and_file_status_values(StatusValues),
    member(Outcome, StatusValues).

shaped_subject(Subject) :-
    gdpr_procedural_hearing_and_file_subject(Subject),
    gdpr_procedural_hearing_and_file_assess(Subject, Verdict),
    verdict_shape(Verdict, _).

test(no_subject_is_met_with_unmet_items, fail) :-
    gdpr_procedural_hearing_and_file_subject(Subject),
    gdpr_procedural_hearing_and_file_assess(Subject, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, [_|_]), _)).
test(no_subject_is_not_met_without_unmet_items, fail) :-
    gdpr_procedural_hearing_and_file_subject(Subject),
    gdpr_procedural_hearing_and_file_assess(Subject, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met, []), _)).
test(file_access_grid_without_national_rules_never_has_a_basis, fail) :-
    grid_profile(Profile),
    file_access_check(Profile, access_result(_, [_|_]), _).

within_days(Window, DayKey, Days) :-
    findall(Day, (between(0, 60, Day), time_limit_check([attribute(DayKey, Day)], Window, time_limit_within_the_bounds, _)), Days).

optional_attribute(_, absent, []).
optional_attribute(ProfileKey, present(Value), [attribute(ProfileKey, Value)]).

kind_choice(absent).
kind_choice(present(internal_communication_within_a_supervisory_authority)).
kind_choice(present(document_outside_the_administrative_file)).
kind_choice(present(correspondence_or_deliberations_between_supervisory_authorities)).
kind_choice(present(relevant_and_reasoned_objection_relied_on_for_revised_draft)).
kind_choice(present(other_document_in_the_administrative_file)).

judgement_choice(absent).
judgement_choice(present(true)).
judgement_choice(present(false)).
judgement_choice(present(unsure)).

requester_choice(absent).
requester_choice(present(party_under_investigation)).
requester_choice(present(complainant)).

grid_profile(Profile) :-
    kind_choice(KindChoice),
    judgement_choice(ConfidentialityChoice),
    requester_choice(RequesterChoice),
    judgement_choice(AdverseChoice),
    optional_attribute(document_kind, KindChoice, KindPart),
    optional_attribute(document_contains_confidential_information_under_article_25_1, ConfidentialityChoice, ConfidentialityPart),
    optional_attribute(access_requester, RequesterChoice, RequesterPart),
    optional_attribute(decision_liable_to_affect_complainant_adversely, AdverseChoice, AdversePart),
    append([KindPart, ConfidentialityPart, [attribute(access_to_objection_necessary_to_make_views_known, true)], RequesterPart, AdversePart], Profile).

file_access_answer_count(Profile, Count) :-
    findall(Result, file_access_check(Profile, Result, _), Results),
    length(Results, Count).

cp_test_names([totality_and_determinism_every_subject_has_exactly_one_verdict, every_subject_verdict_has_the_citation_shape_of_its_kind, both_shapes_occur_among_the_subjects, both_checklist_outcomes_occur_among_the_subjects, reply_window_within_days_are_twenty_one_to_forty_two, complainant_window_within_days_are_twenty_one_to_forty_two, new_elements_window_within_days_are_twenty_one_to_forty_two, substantiation_window_within_days_are_zero_to_forty_two, every_day_count_gives_exactly_one_answer, empty_profile_names_the_first_key_of_each_query, file_access_grid_every_profile_has_exactly_one_answer]).
cp_test_fail_names([no_subject_is_met_with_unmet_items, no_subject_is_not_met_without_unmet_items, file_access_grid_without_national_rules_never_has_a_basis]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
