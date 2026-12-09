% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [decide_dora_ctpp_information_to_lead_overseer/2, document_content_requirement/4, document_content_items/3, template_information_category/3, submission_duties/3, submission_compliance/4]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_fixtures, [dora_ctpp_information_to_lead_overseer_subject/1, dora_ctpp_information_to_lead_overseer_profile_for/2]).

all_documents([designation_application, information_on_request, remediation_plan_report, interim_progress_report, final_report, subcontracting_template]).

result_list(items(QualifiedItems), QualifiedItems).
result_list(minimum_items(QualifiedItems), QualifiedItems).

all_content_items(ContentItems) :-
    all_documents(Documents),
    findall(ContentItem, (member(Document, Documents), document_content_items(Document, Result, _), result_list(Result, QualifiedItems), member(item(ContentItem, _), QualifiedItems)), Listed),
    sort(Listed, ContentItems).

subject_classifies(Subject) :-
    dora_ctpp_information_to_lead_overseer_subject(Subject),
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request),
    decide_dora_ctpp_information_to_lead_overseer(Request, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_ctpp_information_to_lead_overseer_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Subject, dora_ctpp_information_to_lead_overseer_subject(Subject), Subjects),
    findall(Count, (member(Subject, Subjects), dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request), findall(Verdict, decide_dora_ctpp_information_to_lead_overseer(Request, Verdict), Verdicts), length(Verdicts, Count)), Counts),
    sort(Counts, [1]).
test(there_are_eighty_four_content_items) :-
    all_content_items(ContentItems),
    length(ContentItems, 84).
test(every_content_requirement_call_has_one_answer) :-
    all_documents(Documents),
    all_content_items(ContentItems),
    findall(Count, (member(Document, Documents), member(ContentItem, ContentItems), findall(Result, document_content_requirement(Document, ContentItem, Result, _), Results), length(Results, Count)), Counts),
    length(Counts, 504),
    sort(Counts, [1]).
test(every_category_call_has_one_answer) :-
    all_content_items(ContentItems),
    findall(Count, (member(ContentItem, ContentItems), findall(Result, template_information_category(ContentItem, Result, _), Results), length(Results, Count)), Counts),
    sort(Counts, [1]).
test(every_document_query_has_one_answer) :-
    all_documents(Documents),
    findall(ItemsCount - DutiesCount, (member(Document, Documents), findall(Result, document_content_items(Document, Result, _), ItemResults), length(ItemResults, ItemsCount), findall(Result, submission_duties(Document, Result, _), DutyResults), length(DutyResults, DutiesCount)), Counts),
    sort(Counts, [1 - 1]).
test(the_item_lists_agree_with_the_content_cells) :-
    all_documents(Documents),
    findall(Document, (member(Document, Documents), consistent_document(Document)), Consistent),
    Consistent == Documents.
test(a_category_exactly_for_the_template_items) :-
    all_content_items(ContentItems),
    findall(ContentItem, (member(ContentItem, ContentItems), template_information_category(ContentItem, category(_), _)), Categorised),
    document_content_items(subcontracting_template, items(QualifiedItems), _),
    findall(ContentItem, member(item(ContentItem, _), QualifiedItems), TemplateItems),
    clausal_msort(Categorised, Sorted),
    clausal_msort(TemplateItems, Sorted).
test(final_compliance_cites_the_duties_of_the_document) :-
    findall(Subject, citations_match(Subject), Subjects),
    sort(Subjects, SubjectSet),
    SubjectSet == [final_channel_false_language_unsure, remediation_all_met, request_language_true, template_all_met, template_irrelevant_group_key, template_off_annex].
test(every_status_carries_no_citation) :-
    findall(Citations, status_citations(_, Citations), AllCitations),
    length(AllCitations, 7),
    sort(AllCitations, [[]]).
test(a_key_of_no_duty_changes_nothing) :-
    submission_compliance(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, true)], Result, Citations),
    submission_compliance(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, true), attribute(provided_according_to_annex_template, false), attribute(provider_belongs_to_a_group, true)], OtherResult, OtherCitations),
    Result == compliant,
    OtherResult == Result,
    OtherCitations == Citations.

consistent_document(Document) :-
    document_content_items(Document, Result, _),
    result_list(Result, Listed),
    all_content_items(ContentItems),
    findall(item(ContentItem, Qualifier), (member(ContentItem, ContentItems), document_content_requirement(Document, ContentItem, Qualifier, _), dif(Qualifier, not_named_for_this_document)), Named),
    clausal_msort(Listed, Sorted),
    clausal_msort(Named, Sorted).

final_compliance(compliant).
final_compliance(not_compliant).

citations_match(Subject) :-
    dora_ctpp_information_to_lead_overseer_subject(Subject),
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, submission(Document, Profile)),
    submission_compliance(Document, Profile, Result, Citations),
    final_compliance(Result),
    submission_duties(Document, _, DutyCitations),
    clausal_msort(Citations, Sorted),
    clausal_msort(DutyCitations, Sorted).

status_compound(indeterminate(_)).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems(_)).

status_citations(Subject, Citations) :-
    dora_ctpp_information_to_lead_overseer_subject(Subject),
    dora_ctpp_information_to_lead_overseer_profile_for(Subject, submission(Document, Profile)),
    submission_compliance(Document, Profile, Result, Citations),
    status_compound(Result).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, there_are_eighty_four_content_items, every_content_requirement_call_has_one_answer, every_category_call_has_one_answer, every_document_query_has_one_answer, the_item_lists_agree_with_the_content_cells, a_category_exactly_for_the_template_items, final_compliance_cites_the_duties_of_the_document, every_status_carries_no_citation, a_key_of_no_duty_changes_nothing]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
