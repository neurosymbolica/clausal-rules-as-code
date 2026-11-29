% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

ai_office_enforcement_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [information_request_form, request_states_the_legal_basis, request_states_the_purpose, request_specifies_the_information_required, request_sets_the_period_for_providing_the_information, request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, request_indicates_the_fines_of_article_99_5, request_indicates_the_right_of_review_by_the_court_of_justice, copy_of_the_request_sent_to_the_market_surveillance_authority, provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, provider_informed_of_the_relevant_fines_of_article_99_5, provider_informed_of_the_right_of_review_by_the_court_of_justice, market_surveillance_authority_informed_before_the_inspection, inspection_act, premises_land_or_property_of_the_operator_concerned_located_in_the_union, material_relevant_to_the_execution_of_the_officials_tasks, person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, investigation_started, operator_notified_of_the_investigation, reasonable_grounds_to_suspect_non_compliance, commitments_offered_during_proceedings_under_article_75a_2, ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, commitments_made_binding_by_decision, material_change_in_the_facts_on_which_the_decision_was_based, operator_acts_contrary_to_its_commitments, decision_based_on_incomplete_incorrect_or_misleading_information, ai_office_finding, preliminary_findings_communicated_to_the_operator, preliminary_findings_explain_the_measures, non_compliance_decision_orders_measures, measures_implemented, conduct_to_be_fined, conduct_to_be_compelled, limitation_subject, file_item, decision_adopted_under, publication_states_the_names_of_the_parties, publication_states_the_main_content_including_any_penalties],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(information_request_form, information_request_form).
key_type(request_states_the_legal_basis, boolean).
key_type(request_states_the_purpose, boolean).
key_type(request_specifies_the_information_required, boolean).
key_type(request_sets_the_period_for_providing_the_information, boolean).
key_type(request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, boolean).
key_type(request_indicates_the_fines_of_article_99_5, boolean).
key_type(request_indicates_the_right_of_review_by_the_court_of_justice, boolean).
key_type(copy_of_the_request_sent_to_the_market_surveillance_authority, boolean).
key_type(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, boolean).
key_type(provider_informed_of_the_relevant_fines_of_article_99_5, boolean).
key_type(provider_informed_of_the_right_of_review_by_the_court_of_justice, boolean).
key_type(market_surveillance_authority_informed_before_the_inspection, boolean).
key_type(inspection_act, inspection_act).
key_type(premises_land_or_property_of_the_operator_concerned_located_in_the_union, boolean).
key_type(material_relevant_to_the_execution_of_the_officials_tasks, judgement).
key_type(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, boolean).
key_type(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, judgement).
key_type(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, judgement).
key_type(investigation_started, boolean).
key_type(operator_notified_of_the_investigation, boolean).
key_type(reasonable_grounds_to_suspect_non_compliance, judgement).
key_type(commitments_offered_during_proceedings_under_article_75a_2, boolean).
key_type(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, boolean).
key_type(commitments_made_binding_by_decision, boolean).
key_type(material_change_in_the_facts_on_which_the_decision_was_based, judgement).
key_type(operator_acts_contrary_to_its_commitments, boolean).
key_type(decision_based_on_incomplete_incorrect_or_misleading_information, boolean).
key_type(ai_office_finding, ai_office_finding).
key_type(preliminary_findings_communicated_to_the_operator, boolean).
key_type(preliminary_findings_explain_the_measures, boolean).
key_type(non_compliance_decision_orders_measures, boolean).
key_type(measures_implemented, boolean).
key_type(conduct_to_be_fined, conduct_to_be_fined).
key_type(conduct_to_be_compelled, conduct_to_be_compelled).
key_type(limitation_subject, limitation_subject).
key_type(file_item, file_item).
key_type(decision_adopted_under, decision_adopted_under).
key_type(publication_states_the_names_of_the_parties, boolean).
key_type(publication_states_the_main_content_including_any_penalties, boolean).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(information_request_form, Value, T) :-
    in_type_t(enum([simple_request, request_by_decision]), Value, T).
in_type_t(inspection_act, Value, T) :-
    in_type_t(enum([enter_premises_land_or_property, examine_books_data_and_other_material, take_or_obtain_copies_or_extracts, ask_for_explanations_and_record_the_answers, seal_premises_books_or_records]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(ai_office_finding, Value, T) :-
    in_type_t(enum([non_compliance_found, no_grounds_for_a_non_compliance_decision]), Value, T).
in_type_t(conduct_to_be_fined, Value, T) :-
    in_type_t(enum([infringement_of_an_applicable_provision_other_than_article_5, failure_to_comply_with_a_decision_or_measure_of_the_ai_office, failure_to_comply_with_a_binding_commitment, supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request]), Value, T).
in_type_t(conduct_to_be_compelled, Value, T) :-
    in_type_t(enum([submission_to_an_investigation, compliance_with_an_information_request_ordered_by_decision, submission_to_an_inspection_ordered_by_decision, correct_or_complete_answers_or_explanations_in_an_inspection_ordered_by_decision, compliance_with_corrective_actions_under_article_16_of_regulation_2019_1020, compliance_with_binding_commitments, compliance_with_a_non_compliance_decision, other_conduct]), Value, T).
in_type_t(limitation_subject, Value, T) :-
    in_type_t(enum([power_to_act_on_a_single_infringement, power_to_act_on_a_continuing_or_repeated_infringement, power_to_enforce_a_decision]), Value, T).
in_type_t(file_item, Value, T) :-
    in_type_t(enum([confidential_information, internal_document_of_the_ai_office_the_board_or_another_authority, correspondence_between_the_ai_office_and_those_authorities, other_item_of_the_file]), Value, T).
in_type_t(decision_adopted_under, Value, T) :-
    in_type_t(enum([decision_under_article_75b, decision_under_article_75c, decision_under_another_provision]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).
