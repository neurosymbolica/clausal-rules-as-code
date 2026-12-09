% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    dora_incident_report_content_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    dora_incident_report_content_input_problems([attribute(time_limits_met, true), attribute(geographical_spread_threshold_met, unsure)], []).
test(an_unknown_key_is_named) :-
    dora_incident_report_content_input_problems([attribute(unlisted_key, true)], [unknown_key(unlisted_key)]).
test(a_non_list_profile_is_wrong_type) :-
    dora_incident_report_content_input_problems(profile_term, [wrong_type(profile)]).
test(the_field_requirement_atoms_are_distinct) :-
    dif(required, may_complete_where_information_held),
    dif(required, not_required),
    dif(not_required, not_named_for_reclassification),
    dif(may_complete_where_information_held, not_named_for_reclassification).
test(the_status_atoms_are_distinct) :-
    dif(may_combine, may_not_combine),
    dif(provide_in_aggregated_form, no_aggregation_duty),
    dif(may_aggregate, may_not_aggregate),
    dif(use_secure_electronic_channel, inform_through_other_agreed_secure_means),
    dif(inform_through_other_agreed_secure_means, resubmit_through_secure_electronic_channel),
    dif(inform_of_end_of_outsourcing, no_outsourcing_notification).
test(the_information_qualifiers_are_distinct) :-
    dif(required, required_where_applicable),
    dif(required_where_applicable, required_where_available),
    dif(required_where_available, not_named_for_this_document).
test(the_duties_term_carries_its_list) :-
    Result = duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary]),
    Result = duties(Duties),
    Duties == [use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary].
test(the_reclassification_term_carries_its_fields) :-
    Result = notify_reclassification([incident_field_1_1, incident_field_2_10]),
    Result = notify_reclassification(Fields),
    Fields == [incident_field_1_1, incident_field_2_10].
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(data_losses_threshold_met, cite(eu_reg_2025_302_annex_ii_3_20)), [inputs_relied_on([data_losses_threshold_met - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == data_losses_threshold_met,
    CitationKey == eu_reg_2025_302_annex_ii_3_20,
    Pairs == [data_losses_threshold_met - unsure].
test(the_items_term_carries_item_pairs) :-
    Result = items([item(general_information_about_notifying_financial_entity, required)]),
    Result = items([item(InformationItem, Qualifier)]),
    InformationItem == general_information_about_notifying_financial_entity,
    Qualifier == required.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([time_limits_met]),
    Result = indeterminate([Key]),
    Key == time_limits_met.
test(the_reclassification_citation_is_recorded) :-
    citation(eu_reg_2025_302_art_5, _Record).
test(a_glossary_row_citation_is_recorded) :-
    citation(eu_reg_2025_302_annex_ii_3_20, _Record).
test(a_delegated_regulation_citation_is_recorded) :-
    citation(eu_reg_2025_301_art_6_j, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2025_301_art_1).

test(an_unknown_key_is_not_a_clean_profile, fail) :-
    dora_incident_report_content_input_problems([attribute(unlisted_key, true)], []).
test(an_unrecorded_key_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, an_unknown_key_is_named, a_non_list_profile_is_wrong_type, the_field_requirement_atoms_are_distinct, the_status_atoms_are_distinct, the_information_qualifiers_are_distinct, the_duties_term_carries_its_list, the_reclassification_term_carries_its_fields, the_referral_term_destructures, the_items_term_carries_item_pairs, the_indeterminate_term_names_one_key, the_reclassification_citation_is_recorded, a_glossary_row_citation_is_recorded, a_delegated_regulation_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([an_unknown_key_is_not_a_clean_profile, an_unrecorded_key_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
