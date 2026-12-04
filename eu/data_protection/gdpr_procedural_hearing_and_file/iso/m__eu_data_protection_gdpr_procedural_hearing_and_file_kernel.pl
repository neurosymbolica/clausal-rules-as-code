% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_kernel, [gdpr_procedural_hearing_and_file_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_procedural_hearing_and_file_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [preliminary_findings_include_findings_of_the_investigation, preliminary_findings_set_out_all_the_facts, preliminary_findings_include_list_of_evidence_relied_upon, preliminary_findings_set_out_entire_legal_assessment, preliminary_findings_indicate_corrective_measures_considered, administrative_fine_considered, preliminary_findings_list_main_elements_for_the_fine, reply_time_limit_set_on_notification, file_access_provided_on_notification, allegations_presented_exhaustively_and_sufficiently_clearly, preliminary_findings_reply_time_limit_days, complainant_views_time_limit_days, new_elements_views_time_limit_days, confidentiality_substantiation_time_limit_days, complaint_received_on_matter_of_preliminary_findings, complaint_handled_jointly_with_other_complaints, part_of_complaint_handled_separately, investigation_scope_modified_in_preliminary_findings, revised_draft_decision_finds_infringement, lead_authority_determined_new_elements_in_revised_draft, document_kind, document_contains_confidential_information_under_article_25_1, access_to_objection_necessary_to_make_views_known, access_requester, decision_liable_to_affect_complainant_adversely, national_law_grants_more_favourable_access_to_the_file, confidential_information_clearly_identified, reasons_for_confidentiality_given, full_version_provided, proposed_non_confidential_version_provided_where_possible, identification_required_by_the_authority, required_identification_provided, substantiation_time_limit_set, claims_substantiated_for_each_document_or_part_within_the_time_limit, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, concise_description_of_each_redaction_provided_within_the_time_limit],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(preliminary_findings_include_findings_of_the_investigation, boolean).
key_type(preliminary_findings_set_out_all_the_facts, boolean).
key_type(preliminary_findings_include_list_of_evidence_relied_upon, boolean).
key_type(preliminary_findings_set_out_entire_legal_assessment, boolean).
key_type(preliminary_findings_indicate_corrective_measures_considered, boolean).
key_type(administrative_fine_considered, boolean).
key_type(preliminary_findings_list_main_elements_for_the_fine, boolean).
key_type(reply_time_limit_set_on_notification, boolean).
key_type(file_access_provided_on_notification, boolean).
key_type(allegations_presented_exhaustively_and_sufficiently_clearly, judgement).
key_type(preliminary_findings_reply_time_limit_days, non_negative_integer).
key_type(complainant_views_time_limit_days, non_negative_integer).
key_type(new_elements_views_time_limit_days, non_negative_integer).
key_type(confidentiality_substantiation_time_limit_days, non_negative_integer).
key_type(complaint_received_on_matter_of_preliminary_findings, boolean).
key_type(complaint_handled_jointly_with_other_complaints, boolean).
key_type(part_of_complaint_handled_separately, boolean).
key_type(investigation_scope_modified_in_preliminary_findings, boolean).
key_type(revised_draft_decision_finds_infringement, boolean).
key_type(lead_authority_determined_new_elements_in_revised_draft, boolean).
key_type(document_kind, document_kind_atom).
key_type(document_contains_confidential_information_under_article_25_1, judgement).
key_type(access_to_objection_necessary_to_make_views_known, judgement).
key_type(access_requester, access_requester_atom).
key_type(decision_liable_to_affect_complainant_adversely, judgement).
key_type(national_law_grants_more_favourable_access_to_the_file, outside_fact).
key_type(confidential_information_clearly_identified, boolean).
key_type(reasons_for_confidentiality_given, boolean).
key_type(full_version_provided, boolean).
key_type(proposed_non_confidential_version_provided_where_possible, judgement).
key_type(identification_required_by_the_authority, boolean).
key_type(required_identification_provided, boolean).
key_type(substantiation_time_limit_set, boolean).
key_type(claims_substantiated_for_each_document_or_part_within_the_time_limit, boolean).
key_type(redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, judgement).
key_type(concise_description_of_each_redaction_provided_within_the_time_limit, boolean).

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
attribute_t(Element, T) :-
    nonvar(Element),
    Element = attribute(Key, _),
    key_shape_t(Key, T).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

key_shape_t(Key, true) :-
    var(Key).
key_shape_t(Key, true) :-
    nonvar(Key),
    term_variables(Key, []).
key_shape_t(Key, false) :-
    nonvar(Key),
    term_variables(Key, [_|_]).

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

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(document_kind_atom, Value, T) :-
    in_type_t(enum([internal_communication_within_a_supervisory_authority, document_outside_the_administrative_file, correspondence_or_deliberations_between_supervisory_authorities, relevant_and_reasoned_objection_relied_on_for_revised_draft, other_document_in_the_administrative_file]), Value, T).
in_type_t(access_requester_atom, Value, T) :-
    in_type_t(enum([party_under_investigation, complainant]), Value, T).
in_type_t(outside_fact, Value, T) :-
    in_type_t(attested(boolean), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).
in_type_t(attested(Type), Value, T) :-
    attested_t(Value, Type, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

attested_t(attested(AttestedValue, Attestation), Type, T) :-
    attestation_t(Attestation, IsAttestation),
    attested_value_t(IsAttestation, Type, AttestedValue, T).
attested_t(Value, _, false) :-
    Value \= attested(_, _).

attestation_t(attestation(_, _, _, _), true).
attestation_t(Value, false) :-
    Value \= attestation(_, _, _, _).

attested_value_t(false, _, _, false).
attested_value_t(true, Type, AttestedValue, T) :-
    in_type_t(Type, AttestedValue, T).

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.
