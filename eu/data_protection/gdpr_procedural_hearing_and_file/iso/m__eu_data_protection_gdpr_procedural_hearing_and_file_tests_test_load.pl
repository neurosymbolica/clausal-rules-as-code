% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_kernel, [gdpr_procedural_hearing_and_file_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_citations, [citation/2, implements/1]).

test(the_preliminary_findings_citation_is_recorded) :-
    citation(eu_reg_2025_2518_art_19_2, _Record).
test(the_file_access_citation_is_recorded) :-
    citation(eu_reg_2025_2518_art_24_2, _Record).
test(the_article_25_6_citation_is_recorded) :-
    citation(eu_reg_2025_2518_art_25_6, _Record).
test(the_referral_target_is_recorded) :-
    citation(more_favourable_national_access_rules_statement, _Record).
test(the_citation_record_has_label_ref_and_verbatim) :-
    citation(eu_reg_2025_2518_art_22_1, Record),
    Record = [label - Label, ref - Reference, verbatim - Verbatim],
    atom(Label),
    atom(Reference),
    atom(Verbatim).
test(the_provenance_marker_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2025_2518_art_19_5).
test(the_checklist_result_carries_outcome_and_unmet) :-
    Result = checklist_result(requirements_not_met, [all_the_facts, reply_time_limit]),
    Result = checklist_result(Outcome, Unmet),
    Outcome == requirements_not_met,
    Unmet == [all_the_facts, reply_time_limit].
test(the_access_result_carries_outcome_and_basis) :-
    Attested = attested(true, attestation(host, moment, reason, none)),
    Result = access_result(access_to_be_granted, [outside_fact(national_law_grants_more_favourable_access_to_the_file, Attested)]),
    Result = access_result(Outcome, [outside_fact(Key, Copied)]),
    Outcome == access_to_be_granted,
    Key == national_law_grants_more_favourable_access_to_the_file,
    Copied == Attested.
test(the_indeterminate_status_names_one_key) :-
    Result = indeterminate([document_kind]),
    Result = indeterminate([Key]),
    Key == document_kind.
test(the_open_textured_referral_destructures) :-
    Result = needs_legal_review(open_textured(allegations_presented_exhaustively_and_sufficiently_clearly, cite(eu_reg_2025_2518_art_19_2)), [inputs_relied_on([allegations_presented_exhaustively_and_sufficiently_clearly - unsure])]),
    Result = needs_legal_review(open_textured(Input, cite(Citation)), [inputs_relied_on(Pairs)]),
    Input == allegations_presented_exhaustively_and_sufficiently_clearly,
    Pairs == [allegations_presented_exhaustively_and_sufficiently_clearly - unsure],
    citation(Citation, _Record).
test(the_absent_referral_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Status), inputs_relied_on([Key - Value])]),
    Status == not_attempted,
    Key == national_law_grants_more_favourable_access_to_the_file,
    Value == absent,
    citation(Citation, _CitationRecord),
    citation(Target, _TargetRecord).
test(the_checklist_outcomes_are_distinct) :-
    dif(requirements_met, requirements_not_met),
    dif(requirements_met, requirements_not_met_authority_may_assume_not_confidential),
    dif(requirements_not_met, requirements_not_met_authority_may_assume_not_confidential).
test(the_time_limit_outcomes_are_distinct) :-
    dif(time_limit_within_the_bounds, time_limit_shorter_than_three_weeks),
    dif(time_limit_within_the_bounds, time_limit_longer_than_six_weeks),
    dif(time_limit_shorter_than_three_weeks, time_limit_longer_than_six_weeks).
test(the_complainant_and_hearing_outcomes_are_distinct) :-
    dif(findings_to_be_provided_to_the_complainant, no_provision_under_article_20),
    dif(views_to_be_heard_before_submission, no_duty_under_article_22_1).
test(the_access_outcomes_are_distinct) :-
    Outcomes = [not_in_the_administrative_file, excluded_correspondence_or_deliberations, excluded_confidential_information, objection_access_not_necessary, access_to_be_granted, access_to_objection_to_be_granted, no_access_right_for_the_complainant],
    sort(Outcomes, Sorted),
    length(Outcomes, Count),
    length(Sorted, Count).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_typed_profile_has_no_problem) :-
    Profile = [attribute(preliminary_findings_include_findings_of_the_investigation, true), attribute(allegations_presented_exhaustively_and_sufficiently_clearly, unsure), attribute(preliminary_findings_reply_time_limit_days, 28), attribute(document_kind, other_document_in_the_administrative_file), attribute(access_requester, complainant), attribute(national_law_grants_more_favourable_access_to_the_file, attested(false, attestation(host, moment, reason, url(address, retrieved))))],
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems(profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems(_Unbound, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_key_outside_the_contract_is_unknown) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([attribute(colour, blue)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(unsure_on_a_crisp_key_is_wrong_type) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([attribute(administrative_fine_considered, unsure)], Problems), Answers),
    Answers == [[wrong_type(administrative_fine_considered)]].
test(a_negative_day_count_is_wrong_type) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([attribute(complainant_views_time_limit_days, -1)], Problems), Answers),
    Answers == [[wrong_type(complainant_views_time_limit_days)]].
test(a_bare_value_for_the_outside_fact_is_wrong_type) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([attribute(national_law_grants_more_favourable_access_to_the_file, true)], Problems), Answers),
    Answers == [[wrong_type(national_law_grants_more_favourable_access_to_the_file)]].
test(a_repeated_contract_key_is_duplicate_only) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, true), attribute(full_version_provided, unsure)], Problems), Answers),
    Answers == [[duplicate_key(full_version_provided)]].
test(a_compound_key_holding_a_variable_is_wrong_type_profile) :-
    findall(Problems, gdpr_procedural_hearing_and_file_input_problems([attribute(name(_Inner), true), attribute(colour, blue)], Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_well_typed_profile_is_not_wrong_type_profile, fail) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, true)], [wrong_type(profile)]).

cp_test_names([the_preliminary_findings_citation_is_recorded, the_file_access_citation_is_recorded, the_article_25_6_citation_is_recorded, the_referral_target_is_recorded, the_citation_record_has_label_ref_and_verbatim, the_provenance_marker_succeeds_for_a_recorded_key, the_checklist_result_carries_outcome_and_unmet, the_access_result_carries_outcome_and_basis, the_indeterminate_status_names_one_key, the_open_textured_referral_destructures, the_absent_referral_destructures, the_checklist_outcomes_are_distinct, the_time_limit_outcomes_are_distinct, the_complainant_and_hearing_outcomes_are_distinct, the_access_outcomes_are_distinct, an_empty_profile_has_no_problem, a_well_typed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_key_outside_the_contract_is_unknown, unsure_on_a_crisp_key_is_wrong_type, a_negative_day_count_is_wrong_type, a_bare_value_for_the_outside_fact_is_wrong_type, a_repeated_contract_key_is_duplicate_only, a_compound_key_holding_a_variable_is_wrong_type_profile]).
cp_test_fail_names([the_provenance_marker_fails_for_an_unrecorded_key, the_placeholder_citation_is_not_recorded, a_well_typed_profile_is_not_wrong_type_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
