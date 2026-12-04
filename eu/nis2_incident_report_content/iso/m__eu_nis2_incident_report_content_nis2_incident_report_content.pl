% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [report_content_requirement/4, report_content_items/3, report_recipient/3, onward_transmission_duties/3, decide_nis2_incident_report_content/2, nis2_incident_report_content_status/2, nis2_incident_report_content_checklist/2, nis2_incident_report_content_decision_resolvable/1, nis2_incident_report_content_status_values/1, required/0, required_where_applicable/0, required_where_available/0, not_named_for_this_step/0, csirt/0, competent_authority/0, competent_authority_forwards_notification_to_csirt/0, single_point_of_contact_provided_with_relevant_information/0, no_onward_transmission_duty/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, not_member/2]).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_citations, [implements/1]).

required.

required_where_applicable.

required_where_available.

not_named_for_this_step.

csirt.

competent_authority.

competent_authority_forwards_notification_to_csirt.

single_point_of_contact_provided_with_relevant_information.

no_onward_transmission_duty.

nis2_incident_report_content_status_values([duties, no_onward_transmission_duty, indeterminate, needs_legal_review, input_problems]).

step_citations(early_warning, [cite(eu_dir_2022_2555_art_23_4_a)]).
step_citations(incident_notification, [cite(eu_dir_2022_2555_art_23_4_b)]).
step_citations(intermediate_report, [cite(eu_dir_2022_2555_art_23_4_c)]).
step_citations(final_report, [cite(eu_dir_2022_2555_art_23_4_d)]).
step_citations(progress_report, [cite(eu_dir_2022_2555_art_23_4_e)]).
step_citations(final_report_after_handling, [cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e)]).

content_item_order([suspected_unlawful_or_malicious_acts, possible_cross_border_impact, update_of_early_warning_information, initial_assessment_including_severity_and_impact, indicators_of_compromise, relevant_status_updates, detailed_description_including_severity_and_impact, type_of_threat_or_root_cause, applied_and_ongoing_mitigation_measures, cross_border_impact, information_enabling_determination_of_cross_border_impact, contact_person]).

named_content(early_warning, suspected_unlawful_or_malicious_acts, required_where_applicable, cite(eu_dir_2022_2555_art_23_4_a)).
named_content(early_warning, possible_cross_border_impact, required_where_applicable, cite(eu_dir_2022_2555_art_23_4_a)).
named_content(early_warning, information_enabling_determination_of_cross_border_impact, required, cite(eu_dir_2022_2555_art_23_1)).
named_content(incident_notification, update_of_early_warning_information, required_where_applicable, cite(eu_dir_2022_2555_art_23_4_b)).
named_content(incident_notification, initial_assessment_including_severity_and_impact, required_where_applicable, cite(eu_dir_2022_2555_art_23_4_b)).
named_content(incident_notification, indicators_of_compromise, required_where_available, cite(eu_dir_2022_2555_art_23_4_b)).
named_content(incident_notification, information_enabling_determination_of_cross_border_impact, required, cite(eu_dir_2022_2555_art_23_1)).
named_content(intermediate_report, relevant_status_updates, required, cite(eu_dir_2022_2555_art_23_4_c)).
named_content(intermediate_report, information_enabling_determination_of_cross_border_impact, required, cite(eu_dir_2022_2555_art_23_1)).
named_content(final_report, detailed_description_including_severity_and_impact, required, cite(eu_dir_2022_2555_art_23_4_d_i)).
named_content(final_report, type_of_threat_or_root_cause, required, cite(eu_dir_2022_2555_art_23_4_d_ii)).
named_content(final_report, applied_and_ongoing_mitigation_measures, required, cite(eu_dir_2022_2555_art_23_4_d_iii)).
named_content(final_report, cross_border_impact, required_where_applicable, cite(eu_dir_2022_2555_art_23_4_d_iv)).
named_content(final_report, information_enabling_determination_of_cross_border_impact, required, cite(eu_dir_2022_2555_art_23_1)).
named_content(final_report_after_handling, detailed_description_including_severity_and_impact, required, cite(eu_dir_2022_2555_art_23_4_d_i)).
named_content(final_report_after_handling, type_of_threat_or_root_cause, required, cite(eu_dir_2022_2555_art_23_4_d_ii)).
named_content(final_report_after_handling, applied_and_ongoing_mitigation_measures, required, cite(eu_dir_2022_2555_art_23_4_d_iii)).
named_content(final_report_after_handling, cross_border_impact, required_where_applicable, cite(eu_dir_2022_2555_art_23_4_d_iv)).
named_content(final_report_after_handling, information_enabling_determination_of_cross_border_impact, required, cite(eu_dir_2022_2555_art_23_1)).

report_steps(ReportSteps) :-
    findall(ReportStep, step_citations(ReportStep, _), ReportSteps).

step_valid_t(Term, false) :-
    var(Term).
step_valid_t(Term, Truth) :-
    nonvar(Term),
    report_steps(ReportSteps),
    memberd_t(Term, ReportSteps, Truth).

content_item_valid_t(Term, false) :-
    var(Term).
content_item_valid_t(Term, Truth) :-
    nonvar(Term),
    content_item_order(ContentItems),
    memberd_t(Term, ContentItems, Truth).

argument_problem(true, _, []).
argument_problem(false, Argument, [wrong_type(Argument)]).

requirement_argument_problems(ReportStep, ContentItem, Problems) :-
    step_valid_t(ReportStep, StepValid),
    content_item_valid_t(ContentItem, ContentItemValid),
    argument_problem(StepValid, step, StepProblems),
    argument_problem(ContentItemValid, content_item, ContentItemProblems),
    append(StepProblems, ContentItemProblems, Problems).

add_citation_once(Citation, CitationsIn, CitationsOut) :-
    memberd_t(Citation, CitationsIn, Present),
    citation_added(Present, Citation, CitationsIn, CitationsOut).

citation_added(true, _, Citations, Citations).
citation_added(false, Citation, CitationsIn, CitationsOut) :-
    append(CitationsIn, [Citation], CitationsOut).

content_cell(ReportStep, ContentItem, Qualifier, [Citation]) :-
    implements(eu_dir_2022_2555_art_23_4),
    named_content(ReportStep, ContentItem, Qualifier, Citation).
content_cell(ReportStep, ContentItem, not_named_for_this_step, []) :-
    implements(eu_dir_2022_2555_art_23_4),
    findall(NamedItem, named_content(ReportStep, NamedItem, _, _), NamedItems),
    not_member(ContentItem, NamedItems).

report_content_requirement(ReportStep, ContentItem, input_problems([Problem|Problems]), []) :-
    requirement_argument_problems(ReportStep, ContentItem, [Problem|Problems]).
report_content_requirement(ReportStep, ContentItem, Result, Citations) :-
    requirement_argument_problems(ReportStep, ContentItem, []),
    implements(eu_dir_2022_2555_art_23_4),
    content_cell(ReportStep, ContentItem, Result, ItemCitations),
    step_citations(ReportStep, StepCitations),
    foldl(add_citation_once, ItemCitations, [cite(eu_dir_2022_2555_art_23_4)|StepCitations], Citations).

report_content_items(ReportStep, input_problems([wrong_type(step)]), []) :-
    step_valid_t(ReportStep, false).
report_content_items(ReportStep, items(Items), Citations) :-
    step_valid_t(ReportStep, true),
    implements(eu_dir_2022_2555_art_23_4),
    content_item_order(ContentItems),
    findall(item(ContentItem, Qualifier) - Citation, (member(ContentItem, ContentItems), named_content(ReportStep, ContentItem, Qualifier, Citation)), NamedPairs),
    pairs_keys_values(NamedPairs, Items, ItemCitations),
    step_citations(ReportStep, StepCitations),
    foldl(add_citation_once, ItemCitations, [cite(eu_dir_2022_2555_art_23_4)|StepCitations], Citations).

report_recipient(Profile, input_problems([Problem|Problems]), []) :-
    nis2_incident_report_content_input_problems(Profile, [Problem|Problems]).
report_recipient(Profile, indeterminate([member_state_provides_notification_to_competent_authority]), []) :-
    nis2_incident_report_content_input_problems(Profile, []),
    profile_lacks(Profile, member_state_provides_notification_to_competent_authority).
report_recipient(Profile, competent_authority, [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, true).
report_recipient(Profile, csirt, [cite(eu_dir_2022_2555_art_23_1), cite(eu_dir_2022_2555_art_23_4)]) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, false).

onward_transmission_duties(Profile, input_problems([Problem|Problems]), []) :-
    nis2_incident_report_content_input_problems(Profile, [Problem|Problems]).
onward_transmission_duties(Profile, indeterminate([member_state_provides_notification_to_competent_authority]), []) :-
    nis2_incident_report_content_input_problems(Profile, []),
    profile_lacks(Profile, member_state_provides_notification_to_competent_authority).
onward_transmission_duties(Profile, indeterminate([significant_incident_cross_border_or_cross_sectoral]), []) :-
    nis2_incident_report_content_input_problems(Profile, []),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, _),
    profile_lacks(Profile, significant_incident_cross_border_or_cross_sectoral).
onward_transmission_duties(Profile, needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - RecipientChoice, significant_incident_cross_border_or_cross_sectoral - unsure])]), []) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, RecipientChoice),
    profile_get(Profile, significant_incident_cross_border_or_cross_sectoral, unsure).
onward_transmission_duties(Profile, duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)]) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, true),
    profile_get(Profile, significant_incident_cross_border_or_cross_sectoral, true).
onward_transmission_duties(Profile, duties([competent_authority_forwards_notification_to_csirt]), [cite(eu_dir_2022_2555_art_23_1)]) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, true),
    profile_get(Profile, significant_incident_cross_border_or_cross_sectoral, false).
onward_transmission_duties(Profile, duties([single_point_of_contact_provided_with_relevant_information]), [cite(eu_dir_2022_2555_art_23_1)]) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, false),
    profile_get(Profile, significant_incident_cross_border_or_cross_sectoral, true).
onward_transmission_duties(Profile, no_onward_transmission_duty, [cite(eu_dir_2022_2555_art_23_1)]) :-
    nis2_incident_report_content_input_problems(Profile, []),
    implements(eu_dir_2022_2555_art_23_1),
    profile_get(Profile, member_state_provides_notification_to_competent_authority, false),
    profile_get(Profile, significant_incident_cross_border_or_cross_sectoral, false).

decide_nis2_incident_report_content(Profile, nis2_incident_report_content_verdict(Status, Citations)) :-
    onward_transmission_duties(Profile, Status, Citations).

nis2_incident_report_content_status(Profile, Status) :-
    decide_nis2_incident_report_content(Profile, nis2_incident_report_content_verdict(Status, _Citations)).

nis2_incident_report_content_checklist(Profile, [item(report_recipient, RecipientResult, RecipientCitations), item(onward_transmission_duties, DutiesResult, DutiesCitations)]) :-
    report_recipient(Profile, RecipientResult, RecipientCitations),
    onward_transmission_duties(Profile, DutiesResult, DutiesCitations).

nis2_incident_report_content_decision_resolvable(Profile) :-
    decide_nis2_incident_report_content(Profile, _Verdict).

test(early_warning_suspected_acts_where_applicable) :-
    report_content_requirement(early_warning, suspected_unlawful_or_malicious_acts, Result, Citations),
    Result == required_where_applicable,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_a)].
test(incident_notification_indicators_where_available) :-
    report_content_requirement(incident_notification, indicators_of_compromise, required_where_available, _).
test(incident_notification_initial_assessment_where_applicable) :-
    report_content_requirement(incident_notification, initial_assessment_including_severity_and_impact, required_where_applicable, _).
test(cross_border_information_required_with_article_23_1) :-
    report_content_requirement(final_report, information_enabling_determination_of_cross_border_impact, Result, Citations),
    Result == required,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_1)].
test(contact_person_never_named) :-
    report_content_requirement(final_report_after_handling, contact_person, Result, Citations),
    Result == not_named_for_this_step,
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e)].
test(progress_report_names_no_cross_border_information) :-
    report_content_requirement(progress_report, information_enabling_determination_of_cross_border_impact, not_named_for_this_step, _).
test(every_pair_has_exactly_one_answer) :-
    report_steps(ReportSteps),
    content_item_order(ContentItems),
    findall(ReportStep - ContentItem - Result, (member(ReportStep, ReportSteps), member(ContentItem, ContentItems), report_content_requirement(ReportStep, ContentItem, Result, _)), Answers),
    length(Answers, 72).
test(both_arguments_at_fault_in_order) :-
    report_content_requirement(_, "contact_person", Result, Citations),
    Result == input_problems([wrong_type(step), wrong_type(content_item)]),
    Citations == [].
test(content_item_at_fault_alone) :-
    report_content_requirement(early_warning, nonsense, input_problems([wrong_type(content_item)]), []).
test(early_warning_items) :-
    report_content_items(early_warning, Result, Citations),
    Result == items([item(suspected_unlawful_or_malicious_acts, required_where_applicable), item(possible_cross_border_impact, required_where_applicable), item(information_enabling_determination_of_cross_border_impact, required)]),
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_a), cite(eu_dir_2022_2555_art_23_1)].
test(progress_report_items_empty) :-
    findall(Result - Citations, report_content_items(progress_report, Result, Citations), Answers),
    Answers == [items([]) - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_e)]].
test(final_report_after_handling_citations) :-
    report_content_items(final_report_after_handling, _, Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e), cite(eu_dir_2022_2555_art_23_4_d_i), cite(eu_dir_2022_2555_art_23_4_d_ii), cite(eu_dir_2022_2555_art_23_4_d_iii), cite(eu_dir_2022_2555_art_23_4_d_iv), cite(eu_dir_2022_2555_art_23_1)].
test(items_step_at_fault) :-
    report_content_items(trust_notification, input_problems([wrong_type(step)]), []).
test(recipient_competent_authority) :-
    findall(Result, report_recipient([attribute(member_state_provides_notification_to_competent_authority, true)], Result, _), Results),
    Results == [competent_authority].
test(recipient_csirt) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, false), attribute(significant_incident_cross_border_or_cross_sectoral, unsure)], csirt, _).
test(recipient_absent_key) :-
    report_recipient([], indeterminate([member_state_provides_notification_to_competent_authority]), []).
test(recipient_unsure_fact_is_wrong_type) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, unsure)], input_problems([wrong_type(member_state_provides_notification_to_competent_authority)]), []).
test(onward_both_duties) :-
    findall(Result - Citations, onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, true), attribute(significant_incident_cross_border_or_cross_sectoral, true)], Result, Citations), Answers),
    Answers == [duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]) - [cite(eu_dir_2022_2555_art_23_1)]].
test(onward_no_duty) :-
    onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, false), attribute(significant_incident_cross_border_or_cross_sectoral, false)], no_onward_transmission_duty, [cite(eu_dir_2022_2555_art_23_1)]).
test(onward_missing_recipient_named_before_unsure) :-
    onward_transmission_duties([attribute(significant_incident_cross_border_or_cross_sectoral, unsure)], indeterminate([member_state_provides_notification_to_competent_authority]), []).
test(onward_missing_judgement) :-
    onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, true)], indeterminate([significant_incident_cross_border_or_cross_sectoral]), []).
test(onward_unsure_refers) :-
    onward_transmission_duties([attribute(significant_incident_cross_border_or_cross_sectoral, unsure), attribute(member_state_provides_notification_to_competent_authority, false)], Result, Citations),
    Result == needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - false, significant_incident_cross_border_or_cross_sectoral - unsure])]),
    Citations == [].
test(onward_not_a_list_profile) :-
    onward_transmission_duties(not_a_profile, input_problems([wrong_type(profile)]), []).
test(checklist_rows_carry_citations) :-
    nis2_incident_report_content_checklist([attribute(member_state_provides_notification_to_competent_authority, true), attribute(significant_incident_cross_border_or_cross_sectoral, false)], [item(report_recipient, competent_authority, [_|_]), item(onward_transmission_duties, duties([competent_authority_forwards_notification_to_csirt]), [cite(eu_dir_2022_2555_art_23_1)])]).
test(verdict_status_projection) :-
    nis2_incident_report_content_status([attribute(member_state_provides_notification_to_competent_authority, false), attribute(significant_incident_cross_border_or_cross_sectoral, true)], duties([single_point_of_contact_provided_with_relevant_information])).

test(early_warning_suspected_acts_is_not_required, fail) :-
    report_content_requirement(early_warning, suspected_unlawful_or_malicious_acts, required, _).
test(onward_no_duty_is_not_duties, fail) :-
    onward_transmission_duties([attribute(member_state_provides_notification_to_competent_authority, false), attribute(significant_incident_cross_border_or_cross_sectoral, false)], duties(_), _).
