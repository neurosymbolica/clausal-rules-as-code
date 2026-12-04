% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    dora_incident_report_content_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, true), attribute(geographical_spread_threshold_met, unsure), attribute(regular_activities_recovered, false)], Problems),
    Problems == [].
test(unsure_is_wrong_type_for_a_fact_key) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, unsure)], Problems),
    Problems == [wrong_type(time_limits_met)].
test(a_key_outside_the_contract_is_unknown) :-
    dora_incident_report_content_input_problems([attribute(invented_key, 7)], Problems),
    Problems == [unknown_key(invented_key)].
test(a_repeated_contract_key_is_a_duplicate_only) :-
    dora_incident_report_content_input_problems([attribute(outsourcing_ended, true), attribute(outsourcing_ended, banana)], Problems),
    Problems == [duplicate_key(outsourcing_ended)].
test(contract_problems_come_before_unknown_keys) :-
    dora_incident_report_content_input_problems([attribute(invented_key, true), attribute(transactions_affected, maybe)], Problems),
    Problems == [wrong_type(transactions_affected), unknown_key(invented_key)].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    dora_incident_report_content_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_incident_report_content_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(the_duties_term_carries_its_list) :-
    Result = duties([use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary]),
    Result = duties(Duties),
    Duties == [use_annex_i_template, complete_required_fields, ensure_complete_and_accurate, follow_annex_ii_glossary].
test(the_reclassification_term_carries_its_two_fields) :-
    Result = notify_reclassification([incident_field_1_1, incident_field_2_10]),
    Result = notify_reclassification(Fields),
    Fields == [incident_field_1_1, incident_field_2_10].
test(the_outsourcing_term_carries_its_three_items) :-
    Result = inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code]),
    Result = inform_of_outsourcing(Items),
    Items == [third_party_name, third_party_contact_details, third_party_identification_code].
test(the_indeterminate_status_names_one_key) :-
    Result = indeterminate([time_limits_met]),
    Result = indeterminate([MissingKey]),
    MissingKey == time_limits_met.
test(the_referral_status_destructures) :-
    Result = needs_legal_review(open_textured(geographical_spread_threshold_met, cite(eu_reg_2025_302_annex_ii_2_6)), [inputs_relied_on([geographical_spread_threshold_met - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == geographical_spread_threshold_met,
    CitationKey == eu_reg_2025_302_annex_ii_2_6,
    Pairs == [geographical_spread_threshold_met - unsure].
test(the_input_problems_status_destructures) :-
    Result = input_problems([wrong_type(profile), wrong_type(report_type)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile), wrong_type(report_type)].
test(the_field_requirement_atoms_are_distinct) :-
    dif(required, may_complete_where_information_held),
    dif(required, not_required),
    dif(required, not_named_for_reclassification),
    dif(may_complete_where_information_held, not_required),
    dif(not_required, not_named_for_reclassification).
test(the_status_atoms_are_distinct) :-
    dif(may_combine, may_not_combine),
    dif(provide_in_aggregated_form, no_aggregation_duty),
    dif(use_secure_electronic_channel, inform_through_other_agreed_secure_means),
    dif(inform_through_other_agreed_secure_means, resubmit_through_secure_electronic_channel),
    dif(inform_of_end_of_outsourcing, no_outsourcing_notification),
    dif(may_aggregate, may_not_aggregate).
test(the_field_type_atoms_are_distinct) :-
    dif(choice_single, choice_multiple),
    dif(choice_multiple, choice_multiple_iso_3166_country_codes),
    dif(alphanumeric, lei_code),
    dif(numerical_integer, percentage),
    dif(monetary, duration_days_hours_minutes).
test(the_reclassification_citation_is_recorded) :-
    citation(eu_reg_2025_302_art_5, Record),
    Record = [label - _, ref - _].
test(an_annex_ii_row_citation_is_recorded) :-
    citation(eu_reg_2025_302_annex_ii_3_26, _Record).
test(a_cyber_threat_glossary_citation_is_recorded) :-
    citation(eu_reg_2025_302_annex_iv_20, _Record).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2025_302_art_1_1).

test(a_well_formed_profile_is_not_refused, fail) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, true)], [_|_]).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2025_302_art_99).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, unsure_is_wrong_type_for_a_fact_key, a_key_outside_the_contract_is_unknown, a_repeated_contract_key_is_a_duplicate_only, contract_problems_come_before_unknown_keys, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, the_duties_term_carries_its_list, the_reclassification_term_carries_its_two_fields, the_outsourcing_term_carries_its_three_items, the_indeterminate_status_names_one_key, the_referral_status_destructures, the_input_problems_status_destructures, the_field_requirement_atoms_are_distinct, the_status_atoms_are_distinct, the_field_type_atoms_are_distinct, the_reclassification_citation_is_recorded, an_annex_ii_row_citation_is_recorded, a_cyber_threat_glossary_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([a_well_formed_profile_is_not_refused, the_provenance_marker_fails_for_an_unrecorded_key, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
