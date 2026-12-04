% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [decide_nis2_incident_report_content/2, report_content_requirement/4, report_content_items/3, report_recipient/3, onward_transmission_duties/3]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_subject/1, nis2_incident_report_content_profile_for/2]).

report_step_list([early_warning, incident_notification, intermediate_report, final_report, progress_report, final_report_after_handling]).

content_item_list([suspected_unlawful_or_malicious_acts, possible_cross_border_impact, update_of_early_warning_information, initial_assessment_including_severity_and_impact, indicators_of_compromise, relevant_status_updates, detailed_description_including_severity_and_impact, type_of_threat_or_root_cause, applied_and_ongoing_mitigation_measures, cross_border_impact, information_enabling_determination_of_cross_border_impact, contact_person]).

status_compound(indeterminate(_)).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems(_)).

subject_classifies(Subject) :-
    nis2_incident_report_content_subject(Subject),
    nis2_incident_report_content_profile_for(Subject, Profile),
    decide_nis2_incident_report_content(Profile, _Verdict).

subject_verdict_count(Subject, VerdictCount) :-
    nis2_incident_report_content_subject(Subject),
    nis2_incident_report_content_profile_for(Subject, Profile),
    findall(Verdict, decide_nis2_incident_report_content(Profile, Verdict), Verdicts),
    length(Verdicts, VerdictCount).

subject_recipient_count(Subject, RecipientCount) :-
    nis2_incident_report_content_subject(Subject),
    nis2_incident_report_content_profile_for(Subject, Profile),
    findall(Result, report_recipient(Profile, Result, _), Results),
    length(Results, RecipientCount).

test(totality_every_subject_classifies) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    findall(Subject, subject_verdict_count(Subject, 1), DeterministicSubjects),
    DeterministicSubjects == Subjects.
test(determinism_every_subject_has_exactly_one_recipient) :-
    findall(Subject, nis2_incident_report_content_subject(Subject), Subjects),
    findall(Subject, subject_recipient_count(Subject, 1), DeterministicSubjects),
    DeterministicSubjects == Subjects.
test(items_are_the_named_cells_in_item_order) :-
    report_step_list(ReportSteps),
    findall(ReportStep, (member(ReportStep, ReportSteps), step_items_consistent(ReportStep)), ConsistentSteps),
    ConsistentSteps == ReportSteps.
test(items_citations_are_the_union_of_the_cells) :-
    report_step_list(ReportSteps),
    findall(ReportStep, (member(ReportStep, ReportSteps), step_citations_consistent(ReportStep)), ConsistentSteps),
    ConsistentSteps == ReportSteps.
test(final_onward_answers_cite_article_23_1_whatever_the_keys) :-
    findall(Citations, (member(FactValue, [true, false]), member(JudgementValue, [true, false]), onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, FactValue), attribute(significant_incident_cross_border_or_cross_sectoral, JudgementValue)], _, Citations)), CitationLists),
    CitationLists == [[cite(eu_dir_2022_2555_art_23_1)], [cite(eu_dir_2022_2555_art_23_1)], [cite(eu_dir_2022_2555_art_23_1)], [cite(eu_dir_2022_2555_art_23_1)]].
test(every_status_carries_no_citation) :-
    findall(Citations, (nis2_incident_report_content_subject(Subject), nis2_incident_report_content_profile_for(Subject, Profile), onward_transmission_duties(Profile, Result, Citations), status_compound(Result)), CitationLists),
    CitationLists = [_|_],
    sort(CitationLists, [[]]).
test(the_judgement_changes_no_recipient) :-
    findall(Result, (member(JudgementValue, [true, false, unsure]), report_recipient([attribute(member_state_provides_notification_to_competent_authority, true), attribute(significant_incident_cross_border_or_cross_sectoral, JudgementValue)], Result, _)), Results),
    Results == [competent_authority, competent_authority, competent_authority].
test(each_key_adds_its_own_duty) :-
    findall(FactValue - JudgementValue - Result, (member(FactValue, [true, false]), member(JudgementValue, [true, false]), onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, FactValue), attribute(significant_incident_cross_border_or_cross_sectoral, JudgementValue)], Result, _)), Answers),
    Answers == [true - true - duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]), true - false - duties([competent_authority_forwards_notification_to_csirt]), false - true - duties([single_point_of_contact_provided_with_relevant_information]), false - false - no_onward_transmission_duty].

named_items(ReportStep, NamedItems) :-
    content_item_list(ContentItems),
    findall(item(ContentItem, Qualifier), (member(ContentItem, ContentItems), report_content_requirement(ReportStep, ContentItem, Qualifier, _), dif(Qualifier, not_named_for_this_step)), NamedItems).

step_items_consistent(ReportStep) :-
    named_items(ReportStep, NamedItems),
    report_content_items(ReportStep, items(Items), _),
    Items == NamedItems.

requirement_citation_union(ReportStep, CitationSet) :-
    content_item_list(ContentItems),
    findall(Citation, (member(ContentItem, ContentItems), report_content_requirement(ReportStep, ContentItem, _, Citations), member(Citation, Citations)), AllCitations),
    sort(AllCitations, CitationSet).

step_citations_consistent(ReportStep) :-
    requirement_citation_union(ReportStep, CitationSet),
    report_content_items(ReportStep, _, ItemsCitations),
    sort(ItemsCitations, CitationSet),
    length(ItemsCitations, CitationCount),
    length(CitationSet, CitationCount).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_subject_has_exactly_one_recipient, items_are_the_named_cells_in_item_order, items_citations_are_the_union_of_the_cells, final_onward_answers_cite_article_23_1_whatever_the_keys, every_status_carries_no_citation, the_judgement_changes_no_recipient, each_key_adds_its_own_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
