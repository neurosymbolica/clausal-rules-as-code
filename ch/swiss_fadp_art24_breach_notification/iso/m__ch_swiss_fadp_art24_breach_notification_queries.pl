% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_queries, [swiss_fadp_art24_breach_notification_profile_keys/1, swiss_fadp_art24_breach_notification_what_if/4, swiss_fadp_art24_breach_notification_obligations/2, breach_of_data_security/0, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights/0, information_necessary_for_protection_of_data_subject/0, commissioner_requested_information_of_data_subject/0, article_26_ground_or_statutory_secrecy_obligation_applies/0, information_impossible_or_requires_disproportionate_effort/0, information_ensured_comparably_by_public_announcement/0, personal_data_breach/0, breach_unlikely_to_result_in_risk/0, report_states_nature_of_breach/0, report_states_time_and_duration_so_far_as_possible/0, report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible/0, report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible/0, report_states_consequences_including_risks/0, report_states_measures_taken_or_planned/0, report_states_contact_person/0, data_subject_information_states_nature_of_breach/0, data_subject_information_states_consequences_including_risks/0, data_subject_information_states_measures_taken_or_planned/0, data_subject_information_states_contact_person/0, data_subject_information_in_simple_and_understandable_language/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_kernel, [swiss_fadp_art24_breach_notification_input_problems/2]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [swiss_fadp_art24_breach_notification_status/2, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, breach_report_content_check/3, data_subject_information_content_check/3]).

swiss_fadp_art24_breach_notification_profile_keys([breach_of_data_security, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, information_necessary_for_protection_of_data_subject, commissioner_requested_information_of_data_subject, article_26_ground_or_statutory_secrecy_obligation_applies, information_impossible_or_requires_disproportionate_effort, information_ensured_comparably_by_public_announcement, personal_data_breach, breach_unlikely_to_result_in_risk, report_states_nature_of_breach, report_states_time_and_duration_so_far_as_possible, report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, report_states_consequences_including_risks, report_states_measures_taken_or_planned, report_states_contact_person, data_subject_information_states_nature_of_breach, data_subject_information_states_consequences_including_risks, data_subject_information_states_measures_taken_or_planned, data_subject_information_states_contact_person, data_subject_information_in_simple_and_understandable_language]).

breach_of_data_security.

breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights.

information_necessary_for_protection_of_data_subject.

commissioner_requested_information_of_data_subject.

article_26_ground_or_statutory_secrecy_obligation_applies.

information_impossible_or_requires_disproportionate_effort.

information_ensured_comparably_by_public_announcement.

personal_data_breach.

breach_unlikely_to_result_in_risk.

report_states_nature_of_breach.

report_states_time_and_duration_so_far_as_possible.

report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible.

report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible.

report_states_consequences_including_risks.

report_states_measures_taken_or_planned.

report_states_contact_person.

data_subject_information_states_nature_of_breach.

data_subject_information_states_consequences_including_risks.

data_subject_information_states_measures_taken_or_planned.

data_subject_information_states_contact_person.

data_subject_information_in_simple_and_understandable_language.

unsure.

swiss_fadp_art24_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    what_if_by_problems(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_by_problems([wrong_type(profile)], _, _, _, input_problems([wrong_type(profile)])).
what_if_by_problems(Problems, Profile, OverriddenKey, NewValue, NewStatus) :-
    dif(Problems, [wrong_type(profile)]),
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    swiss_fadp_art24_breach_notification_status(Hypothesis, NewStatus).

override_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
override_attribute([attribute(ElementKey, _)|Elements], OverriddenKey, NewValue, Hypothesis) :-
    ElementKey == OverriddenKey,
    override_attribute(Elements, OverriddenKey, NewValue, Hypothesis).
override_attribute([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== OverriddenKey,
    override_attribute(Elements, OverriddenKey, NewValue, Hypothesis).

swiss_fadp_art24_breach_notification_obligations(Profile, [obligation(controller_report_to_commissioner, ControllerResult, ControllerCitations), obligation(processor_report_to_controller, ProcessorResult, ProcessorCitations), obligation(controller_information_of_data_subject, InformationResult, InformationCitations), obligation(controller_notification_to_supervisory_authority, UnionResult, UnionCitations)]) :-
    swiss_controller_report_to_commissioner(Profile, ControllerResult, ControllerCitations),
    swiss_processor_report_to_controller(Profile, ProcessorResult, ProcessorCitations),
    swiss_information_of_data_subject(Profile, InformationResult, InformationCitations),
    eu_controller_notification_to_supervisory_authority(Profile, UnionResult, UnionCitations).

content_check_result_vocabulary(all_requirements_met, 'all_requirements_met').
content_check_result_vocabulary(requirements_not_met, 'requirements_not_met(ITEMS) (a compound of arity 1, never written bare; ITEMS as in INTERFACE - THE ANSWER FORM (g))').

content_result_for_items([], all_requirements_met).
content_result_for_items([ItemAtom|LaterItems], requirements_not_met([ItemAtom|LaterItems])).

content_items_listed(all_requirements_met, []).
content_items_listed(requirements_not_met([ItemAtom|LaterItems]), [ItemAtom|LaterItems]).

test(profile_keys_lists_the_twenty_one_contract_keys) :-
    swiss_fadp_art24_breach_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 21).
test(root_export_atoms_are_served) :-
    swiss_fadp_art24_breach_notification_profile_keys(ProfileKeys),
    maplist(call, ProfileKeys),
    unsure.
test(what_if_lowering_the_risk_removes_the_report) :-
    swiss_fadp_art24_breach_notification_what_if([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true)], breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, false, NewStatus),
    NewStatus == authority_notification_not_required.
test(what_if_adds_an_absent_key) :-
    swiss_fadp_art24_breach_notification_what_if([attribute(breach_of_data_security, true)], breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true, authority_notification_required).
test(what_if_gives_exactly_one_solution) :-
    findall(NewStatus, swiss_fadp_art24_breach_notification_what_if([], breach_of_data_security, false, NewStatus), Statuses),
    Statuses == [authority_notification_not_required].
test(what_if_on_a_non_list_keeps_its_problem) :-
    swiss_fadp_art24_breach_notification_what_if(foo, breach_of_data_security, true, NewStatus),
    NewStatus == input_problems([wrong_type(profile)]).
test(what_if_with_a_bad_value_is_an_input_problem) :-
    swiss_fadp_art24_breach_notification_what_if([], breach_of_data_security, maybe, NewStatus),
    NewStatus == input_problems([wrong_type(breach_of_data_security)]).
test(obligations_list_four_duties_once) :-
    findall(Obligations, swiss_fadp_art24_breach_notification_obligations([attribute(breach_of_data_security, false)], Obligations), Answers),
    Answers = [OnlyObligations],
    OnlyObligations == [obligation(controller_report_to_commissioner, authority_notification_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]), obligation(processor_report_to_controller, report_to_controller_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]), obligation(controller_information_of_data_subject, information_of_data_subject_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]), obligation(controller_notification_to_supervisory_authority, indeterminate([personal_data_breach]), [])].
test(content_items_listed_from_a_report_lacking_the_contact_person) :-
    breach_report_content_check([attribute(report_states_nature_of_breach, true), attribute(report_states_time_and_duration_so_far_as_possible, true), attribute(report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, true), attribute(report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, true), attribute(report_states_consequences_including_risks, true), attribute(report_states_measures_taken_or_planned, true), attribute(report_states_contact_person, false)], Result, _),
    content_items_listed(Result, ItemAtoms),
    ItemAtoms == [contact_person].
test(content_items_listed_from_a_complete_information) :-
    data_subject_information_content_check([attribute(data_subject_information_states_nature_of_breach, true), attribute(data_subject_information_states_consequences_including_risks, true), attribute(data_subject_information_states_measures_taken_or_planned, true), attribute(data_subject_information_states_contact_person, true), attribute(data_subject_information_in_simple_and_understandable_language, true)], Result, _),
    content_items_listed(Result, ItemAtoms),
    ItemAtoms == [].
test(content_result_for_items_matches_the_check) :-
    data_subject_information_content_check([attribute(data_subject_information_states_nature_of_breach, true), attribute(data_subject_information_states_consequences_including_risks, true), attribute(data_subject_information_states_measures_taken_or_planned, true), attribute(data_subject_information_states_contact_person, true), attribute(data_subject_information_in_simple_and_understandable_language, false)], Result, _),
    content_result_for_items([simple_and_understandable_language], Expected),
    Result == Expected.
test(content_result_for_no_items_is_all_met) :-
    content_result_for_items([], Result),
    Result == all_requirements_met.
test(content_check_result_vocabulary_has_two_forms) :-
    findall(Form, content_check_result_vocabulary(Form, _), Forms),
    Forms == [all_requirements_met, requirements_not_met].

test(what_if_lowering_the_risk_is_not_required, fail) :-
    swiss_fadp_art24_breach_notification_what_if([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true)], breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, false, authority_notification_required).
test(content_items_listed_never_from_an_empty_compound, fail) :-
    content_items_listed(requirements_not_met([]), _).
