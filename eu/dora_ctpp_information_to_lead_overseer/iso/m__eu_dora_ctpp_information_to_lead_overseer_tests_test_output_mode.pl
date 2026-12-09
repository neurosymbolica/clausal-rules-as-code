% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [decide_dora_ctpp_information_to_lead_overseer/2, dora_ctpp_information_to_lead_overseer_status/2, dora_ctpp_information_to_lead_overseer_checklist/2, document_content_requirement/4, document_content_items/3, template_information_category/3, submission_duties/3, submission_compliance/4]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_fixtures, [dora_ctpp_information_to_lead_overseer_subject/1, dora_ctpp_information_to_lead_overseer_profile_for/2]).

qualifier_count(Qualifier, Count) :-
    document_content_items(designation_application, items(QualifiedItems), _),
    findall(ContentItem, member(item(ContentItem, Qualifier), QualifiedItems), Matching),
    length(Matching, Count).

test(the_application_list_starts_and_ends_in_item_order) :-
    document_content_items(designation_application, items(QualifiedItems), _),
    QualifiedItems = [item(name_of_the_legal_entity, required), item(legal_entity_identification_code, required), item(contact_person_name_and_contact_details, required)|_],
    last(QualifiedItems, item(other_reasons_relevant_for_the_application, required)).
test(the_application_qualifiers_are_counted) :-
    qualifier_count(required, 15),
    qualifier_count(required_where_applicable, 3),
    qualifier_count(required_where_available, 7).
test(the_application_citations) :-
    document_content_items(designation_application, _, Citations),
    length(Citations, 26),
    sort(Citations, Set),
    length(Set, 26).
test(the_information_on_request_list_is_all_on_request) :-
    document_content_items(information_on_request, minimum_items(QualifiedItems), Citations),
    QualifiedItems = [item(arrangements_and_contractual_documents, required_on_request)|_],
    last(QualifiedItems, item(activities_and_financial_statements, required_on_request)),
    findall(Qualifier, member(item(_, Qualifier), QualifiedItems), Qualifiers),
    sort(Qualifiers, [required_on_request]),
    length(Citations, 31).
test(the_remediation_plan_report_reads_out) :-
    document_content_items(remediation_plan_report, Result, Citations),
    Result == items([item(remediation_plan, required)]),
    Citations == [cite(eu_reg_2025_295_art_3_1)].
test(the_final_report_reads_out) :-
    document_content_items(final_report, Result, Citations),
    Result == items([item(actions_taken_or_remedies_implemented, required_on_request), item(related_supporting_documents, required_on_request)]),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_295_art_3_2), cite(eu_reg_2025_295_art_3_2_b)], Sorted).
test(the_template_list_starts_in_annex_order) :-
    document_content_items(subcontracting_template, items(QualifiedItems), _),
    QualifiedItems = [item(template_provider_name, required), item(template_provider_identification_code, required)|_],
    last(QualifiedItems, item(date_and_frequency_of_provider_audits_of_subcontractors, required)).
test(the_template_categories_read_out) :-
    document_content_items(subcontracting_template, items(QualifiedItems), _),
    findall(Category, (member(item(ContentItem, _), QualifiedItems), template_information_category(ContentItem, category(Category), _)), Categories),
    length(Categories, 26),
    sort(Categories, CategorySet),
    length(CategorySet, 10),
    findall(general_information, member(general_information, Categories), General),
    length(General, 4),
    findall(certifications_and_audits, member(certifications_and_audits, Categories), Certifications),
    length(Certifications, 2).
test(a_not_named_answer_cites_the_lead_keys_alone) :-
    document_content_requirement(information_on_request, remediation_plan, Result, Citations),
    Result == not_named_for_this_document,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_295_art_2_1), cite(eu_reg_2025_295_art_2_2)], Sorted).
test(the_duties_of_every_document_read_out) :-
    findall(Document - Result, (member(Document, [designation_application, information_on_request, remediation_plan_report, interim_progress_report, final_report, subcontracting_template]), submission_duties(Document, Result, _)), Answers),
    Answers == [designation_application - no_submission_duty_in_this_regulation, information_on_request - duties([use_dedicated_secure_electronic_channel_indicated_in_request, use_form_set_out_by_lead_overseer, follow_structure_indicated_in_information_request, clearly_locate_relevant_information, use_language_customary_in_international_finance]), remediation_plan_report - duties([clearly_locate_relevant_information, use_language_customary_in_international_finance, be_consistent_with_timeline_set_by_lead_overseer]), interim_progress_report - duties([use_dedicated_secure_electronic_channel_indicated_in_request, use_form_set_out_by_lead_overseer, follow_structure_indicated_in_information_request, clearly_locate_relevant_information, use_language_customary_in_international_finance]), final_report - duties([use_dedicated_secure_electronic_channel_indicated_in_request, use_form_set_out_by_lead_overseer, follow_structure_indicated_in_information_request, clearly_locate_relevant_information, use_language_customary_in_international_finance]), subcontracting_template - duties([use_dedicated_secure_electronic_channel_indicated_in_request, use_form_set_out_by_lead_overseer, follow_structure_indicated_in_information_request, clearly_locate_relevant_information, use_language_customary_in_international_finance, use_annex_template])].
test(the_template_duty_citations_read_out) :-
    submission_duties(subcontracting_template, _, Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_295_art_4_1), cite(eu_reg_2025_295_art_4_2), cite(eu_reg_2025_295_art_4_2_a), cite(eu_reg_2025_295_art_4_2_b), cite(eu_reg_2025_295_art_4_3), cite(eu_reg_2025_295_art_5)], Sorted).
test(every_subject_yields_exactly_one_status) :-
    findall(Subject, dora_ctpp_information_to_lead_overseer_subject(Subject), Subjects),
    findall(Count, (member(Subject, Subjects), dora_ctpp_information_to_lead_overseer_profile_for(Subject, Request), findall(Status, dora_ctpp_information_to_lead_overseer_status(Request, Status), Statuses), length(Statuses, Count)), Counts),
    sort(Counts, [1]).
test(a_final_verdict_carries_citations) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_all_met, Request),
    decide_dora_ctpp_information_to_lead_overseer(Request, dora_ctpp_information_to_lead_overseer_verdict(compliant, [_FirstCitation|_OtherCitations])).
test(an_indeterminate_reads_out_its_one_key) :-
    submission_compliance(remediation_plan_report, [attribute(relevant_information_clearly_located, unsure)], Result, Citations),
    Result == indeterminate([in_language_customary_in_international_finance]),
    Citations == [].
test(the_checklist_names_the_unmet_template_duty) :-
    dora_ctpp_information_to_lead_overseer_profile_for(template_off_annex, Request),
    dora_ctpp_information_to_lead_overseer_checklist(Request, Checklist),
    length(Checklist, 6),
    last(Checklist, item(use_annex_template, unmet(provided_according_to_annex_template), [cite(eu_reg_2025_295_art_5)])).
test(every_checklist_row_carries_a_cite) :-
    dora_ctpp_information_to_lead_overseer_profile_for(interim_absent_before_unsure, Request),
    dora_ctpp_information_to_lead_overseer_checklist(Request, Checklist),
    findall(Duty, member(item(Duty, _, [cite(_)|_]), Checklist), Duties),
    length(Checklist, 5),
    length(Duties, 5).

cp_test_names([the_application_list_starts_and_ends_in_item_order, the_application_qualifiers_are_counted, the_application_citations, the_information_on_request_list_is_all_on_request, the_remediation_plan_report_reads_out, the_final_report_reads_out, the_template_list_starts_in_annex_order, the_template_categories_read_out, a_not_named_answer_cites_the_lead_keys_alone, the_duties_of_every_document_read_out, the_template_duty_citations_read_out, every_subject_yields_exactly_one_status, a_final_verdict_carries_citations, an_indeterminate_reads_out_its_one_key, the_checklist_names_the_unmet_template_duty, every_checklist_row_carries_a_cite]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
