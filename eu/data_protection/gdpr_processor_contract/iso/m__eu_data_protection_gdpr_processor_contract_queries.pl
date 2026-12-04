% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_queries, [gdpr_processor_contract_profile_keys/1, gdpr_processor_contract_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_kernel, [gdpr_processor_contract_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [processor_contract_status/2]).

gdpr_processor_contract_profile_keys([contract_binding_on_processor, contract_governed_by_union_or_member_state_law, contract_in_writing, contract_sets_out_categories_of_data_subjects, contract_sets_out_controller_obligations_and_rights, contract_sets_out_duration, contract_sets_out_nature_of_processing, contract_sets_out_purpose_of_processing, contract_sets_out_subject_matter, contract_sets_out_type_of_personal_data, controller_given_opportunity_to_object, processing_on_behalf_of_controller, processing_only_on_controller_instructions, processing_required_by_union_or_member_state_law, processor_determines_purposes_and_means, processor_informed_controller_of_intended_changes, processor_provides_sufficient_guarantees, standard_clauses_adopted, stipulates_assistance_with_articles_32_to_36_obligations, stipulates_assistance_with_data_subject_requests, stipulates_conditions_for_engaging_another_processor, stipulates_confidentiality_commitment, stipulates_deletion_or_return_of_personal_data, stipulates_information_and_audit_rights, stipulates_notice_of_infringing_instruction, stipulates_processing_only_on_documented_instructions, stipulates_security_measures, subprocessor_authorisation, subprocessor_authorisation_given_before_engagement, subprocessor_contract_governed_by_union_or_member_state_law, subprocessor_contract_in_writing, subprocessor_engaged, subprocessor_obligations_same, subprocessor_provides_sufficient_guarantees]).

gdpr_processor_contract_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    gdpr_processor_contract_input_problems(Profile, Problems),
    what_if_for_problems(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_for_problems([Problem|Problems], _, _, _, input_problems([Problem|Problems])).
what_if_for_problems([], Profile, OverriddenKey, NewValue, NewStatus) :-
    hypothetical_profile(Profile, OverriddenKey, NewValue, Hypothesis),
    processor_contract_status(Hypothesis, NewStatus).

hypothetical_profile(Profile, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|Remainder]) :-
    without_attribute(OverriddenKey, Profile, Remainder).

without_attribute(_, [], []).
without_attribute(RemovedKey, [attribute(AttributeKey, _)|Attributes], Remainder) :-
    AttributeKey == RemovedKey,
    without_attribute(RemovedKey, Attributes, Remainder).
without_attribute(RemovedKey, [attribute(AttributeKey, Value)|Attributes], [attribute(AttributeKey, Value)|Remainder]) :-
    AttributeKey \== RemovedKey,
    without_attribute(RemovedKey, Attributes, Remainder).

test(what_if_turns_a_gate_on) :-
    findall(Status, gdpr_processor_contract_what_if([attribute(processing_on_behalf_of_controller, false)], processing_on_behalf_of_controller, true, Status), Statuses),
    Statuses == [indeterminate([processor_determines_purposes_and_means])].
test(what_if_keeps_the_original_answer_when_unchanged) :-
    gdpr_processor_contract_what_if([attribute(processing_on_behalf_of_controller, false)], processing_on_behalf_of_controller, false, not_applicable).
test(what_if_on_a_bad_profile_gives_its_problems) :-
    gdpr_processor_contract_what_if([attribute(colour, red)], processing_on_behalf_of_controller, true, input_problems([unknown_key(colour)])).
test(what_if_with_a_bad_new_value_gives_its_problem) :-
    gdpr_processor_contract_what_if([attribute(processing_on_behalf_of_controller, false)], processing_on_behalf_of_controller, maybe, input_problems([wrong_type(processing_on_behalf_of_controller)])).
test(the_schema_has_thirty_four_keys) :-
    gdpr_processor_contract_profile_keys(ProfileKeys),
    length(ProfileKeys, 34).

test(what_if_on_a_bad_profile_gives_no_status, fail) :-
    gdpr_processor_contract_what_if([attribute(colour, red)], processing_on_behalf_of_controller, true, not_applicable).
