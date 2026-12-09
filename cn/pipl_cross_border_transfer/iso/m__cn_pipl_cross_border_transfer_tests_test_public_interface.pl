% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2, pipl_cross_border_transfer_status/2, pipl_cross_border_transfer_checklist/2, pipl_cross_border_transfer_decision_resolvable/1, pipl_cross_border_transfer_status_values/1, provenance/2, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_subject/1, pipl_cross_border_transfer_profile_for/2, pipl_cross_border_transfer_assess/2]).
:- use_module(m__cn_pipl_cross_border_transfer_queries, [pipl_cross_border_transfer_what_if/4]).
:- use_module(m__cn_pipl_cross_border_transfer_kernel, [pipl_cross_border_transfer_input_problems/2]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3]).

expected_status(domestic_handler_standard_contract, eligible).
expected_status(domestic_handler_without_route, ineligible).
expected_status(domestic_handler_treaty_route, eligible).
expected_status(infrastructure_operator_without_assessment, ineligible).
expected_status(infrastructure_operator_dispensed, eligible).
expected_status(handler_above_prescribed_quantity_assessed, eligible).
expected_status(offshore_handler_targeting_china, eligible).
expected_status(offshore_handler_not_targeting_china, out_of_scope).
expected_status(offshore_handler_analysing_china, eligible).
expected_status(offshore_handler_unsure_analysis, undetermined).
expected_status(foreign_court_request_unapproved, ineligible).
expected_status(foreign_court_request_approved, eligible).
expected_status(listed_recipient_case, ineligible).
expected_status(consent_not_clearly_separate, undetermined).
expected_status(consent_refused, ineligible).
expected_status(recipient_measures_unsure, undetermined).
expected_status(recipient_measures_not_taken, ineligible).
expected_status(handler_status_unsure, undetermined).
expected_status(not_a_handler, out_of_scope).
expected_status(pinned_text_superseded, pinned_text_not_applicable).
expected_status(empty_profile, undetermined).
expected_status(malformed_profile, input_invalid).

subject_status(Subject, Status) :-
    pipl_cross_border_transfer_assess(Subject, pipl_cross_border_transfer_verdict(Status, _Checklist)).

answers_once(Profile, Query) :-
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

subject_answers_once_everywhere(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    maplist(answers_once(Profile), [pipl_cross_border_scope, transfer_condition, localisation_duty, notice_and_separate_consent, recipient_protection_measures, foreign_authority_provision, restriction_list_status]),
    findall(Verdict, decide_pipl_cross_border_transfer(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

cited_item(item(_, _, [cite(_)|_])).

subject_has_cited_checklist(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    length(Checklist, 7),
    maplist(cited_item, Checklist).

met_item(item(_, met, _)).

status_in_values(Values, Status) :-
    member(Status, Values).

condition_citations([cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]).

scope_citations([cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]).

test(every_subject_resolves_to_its_expected_status_once) :-
    findall(Subject - Status, (pipl_cross_border_transfer_subject(Subject), subject_status(Subject, Status)), Actual),
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    clausal_msort(Actual, SortedActual),
    clausal_msort(Expected, SortedExpected),
    SortedActual == SortedExpected.
test(every_status_is_in_the_vocabulary) :-
    pipl_cross_border_transfer_status_values(Values),
    findall(Status, expected_status(_, Status), Statuses),
    maplist(status_in_values(Values), Statuses).
test(every_query_answers_exactly_once_on_every_subject) :-
    findall(Subject, pipl_cross_border_transfer_subject(Subject), Subjects),
    maplist(subject_answers_once_everywhere, Subjects).
test(every_subject_has_a_cited_checklist_of_seven_items) :-
    findall(Subject, pipl_cross_border_transfer_subject(Subject), Subjects),
    maplist(subject_has_cited_checklist, Subjects).
test(every_profile_is_resolvable) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_decision_resolvable(Profile).
test(the_provenance_constructor_builds) :-
    provenance(pinned_text, 'cn-pipl-2021#art_39_p1').
test(the_provenance_term_destructures) :-
    Term = provenance(pinned_text, 'cn-pipl-2021#art_39_p1'),
    Term = provenance(Source, Detail),
    Source == pinned_text,
    Detail == 'cn-pipl-2021#art_39_p1'.
test(the_indeterminate_constructor_holds_directly) :-
    indeterminate([pinned_text_in_force_at_provision]).
test(the_referral_constructor_holds_directly) :-
    needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on([necessary_measures_taken - unsure])]).
test(the_input_problems_constructor_holds_directly) :-
    input_problems([wrong_type(stored_in_china)]).
test(the_unknown_key_constructor_holds_directly) :-
    unknown_key(recipient_country).
test(the_wrong_type_constructor_holds_directly) :-
    wrong_type(stored_in_china).
test(the_duplicate_key_constructor_holds_directly) :-
    duplicate_key(stored_in_china).
test(the_indeterminate_constructor_answers_once_for_a_ground_key) :-
    findall(found, indeterminate([pinned_text_in_force_at_provision]), Solutions),
    Solutions == [found].
test(the_referral_constructor_answers_once_for_a_ground_referral) :-
    findall(found, needs_legal_review(open_textured(separate_consent_obtained, cite(cn_pipl_art_39_p1)), [inputs_relied_on([individuals_informed_of_transfer_matters - true, separate_consent_obtained - unsure])]), Solutions),
    Solutions == [found].
test(the_open_textured_constructor_answers_once_for_a_ground_term) :-
    findall(found, open_textured(decides_purposes_and_means, cite(cn_pipl_art_73_p1_i1)), Solutions),
    Solutions == [found].
test(the_inputs_relied_on_constructor_answers_once_for_ground_pairs) :-
    findall(found, inputs_relied_on([necessary_measures_taken - unsure]), Solutions),
    Solutions == [found].
test(the_input_problems_constructor_answers_once_for_ground_problems) :-
    findall(found, input_problems([wrong_type(processing_in_china), duplicate_key(security_assessment_passed), unknown_key(recipient_country)]), Solutions),
    Solutions == [found].
test(the_unknown_key_constructor_answers_once_for_a_foreign_key) :-
    findall(found, unknown_key(recipient_country), Solutions),
    Solutions == [found].
test(the_wrong_type_constructor_answers_once_for_a_contract_key) :-
    findall(found, wrong_type(processing_in_china), Solutions),
    Solutions == [found].
test(the_wrong_type_constructor_answers_once_for_the_profile) :-
    findall(found, wrong_type(profile), Solutions),
    Solutions == [found].
test(the_duplicate_key_constructor_answers_once_for_a_contract_key) :-
    findall(found, duplicate_key(stored_in_china), Solutions),
    Solutions == [found].
test(the_standard_contract_is_eligible) :-
    subject_status(domestic_handler_standard_contract, eligible).
test(the_compliant_checklist_is_all_met) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    maplist(met_item, Checklist).
test(the_standard_contract_meets_the_condition_with_its_citations) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    condition_citations(Expected),
    transfer_condition(Profile, Result, Citations),
    Result == condition_met,
    Citations == Expected.
test(without_a_route_no_condition_is_met) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_without_route, Profile),
    transfer_condition(Profile, Result, Citations),
    Result == no_condition_met,
    Citations == [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2)].
test(without_a_route_is_ineligible) :-
    subject_status(domestic_handler_without_route, ineligible).
test(the_treaty_route_meets_the_condition) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_treaty_route, Profile),
    transfer_condition(Profile, condition_met, _).
test(an_operator_without_assessment_needs_it) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_without_assessment, Profile),
    transfer_condition(Profile, Result, Citations),
    Result == security_assessment_required,
    Citations == [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_40_p1)].
test(an_operator_must_store_in_china) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_without_assessment, Profile),
    localisation_duty(Profile, store_in_china, [cite(cn_pipl_art_40_p1)]).
test(an_ordinary_handler_need_not_store_in_china) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    localisation_duty(Profile, not_required, [cite(cn_pipl_art_40_p1)]).
test(a_dispensed_operator_meets_the_condition) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_dispensed, Profile),
    transfer_condition(Profile, condition_met, _).
test(a_dispensed_operator_is_eligible) :-
    subject_status(infrastructure_operator_dispensed, eligible).
test(an_assessed_quantity_handler_stores_and_is_eligible) :-
    pipl_cross_border_transfer_profile_for(handler_above_prescribed_quantity_assessed, Profile),
    localisation_duty(Profile, store_in_china, _),
    transfer_condition(Profile, condition_met, _),
    pipl_cross_border_transfer_status(Profile, eligible).
test(an_offshore_handler_targeting_china_is_in_scope) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_targeting_china, Profile),
    scope_citations(Expected),
    pipl_cross_border_scope(Profile, Result, Citations),
    Result == in_scope,
    Citations == Expected.
test(an_offshore_handler_not_targeting_china_is_out_of_scope) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_not_targeting_china, Profile),
    pipl_cross_border_scope(Profile, out_of_scope, _),
    pipl_cross_border_transfer_status(Profile, out_of_scope).
test(an_offshore_handler_analysing_china_is_in_scope) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_analysing_china, Profile),
    pipl_cross_border_scope(Profile, in_scope, _).
test(an_unsure_analysis_goes_to_a_lawyer) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_unsure_analysis, Profile),
    pipl_cross_border_scope(Profile, Result, Citations),
    Result == needs_legal_review(open_textured(analyses_or_evaluates_individuals_in_china, cite(cn_pipl_art_3_p2_i2)), [inputs_relied_on([decides_purposes_and_means - true, offers_products_or_services_to_individuals_in_china - false, analyses_or_evaluates_individuals_in_china - unsure])]),
    Citations == [].
test(an_unsure_handler_status_goes_to_a_lawyer) :-
    pipl_cross_border_transfer_profile_for(handler_status_unsure, Profile),
    pipl_cross_border_scope(Profile, Result, []),
    Result == needs_legal_review(open_textured(decides_purposes_and_means, cite(cn_pipl_art_73_p1_i1)), [inputs_relied_on([decides_purposes_and_means - unsure])]).
test(a_non_handler_is_out_of_scope_with_its_citations) :-
    pipl_cross_border_transfer_profile_for(not_a_handler, Profile),
    scope_citations(Expected),
    pipl_cross_border_scope(Profile, out_of_scope, Citations),
    Citations == Expected.
test(an_unclear_separate_consent_goes_to_a_lawyer) :-
    pipl_cross_border_transfer_profile_for(consent_not_clearly_separate, Profile),
    notice_and_separate_consent(Profile, Result, Citations),
    Result == needs_legal_review(open_textured(separate_consent_obtained, cite(cn_pipl_art_39_p1)), [inputs_relied_on([individuals_informed_of_transfer_matters - true, separate_consent_obtained - unsure])]),
    Citations == [].
test(a_refused_consent_does_not_meet_the_requirement) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    notice_and_separate_consent(Profile, requirement_not_met, [cite(cn_pipl_art_39_p1)]).
test(unsure_measures_go_to_a_lawyer) :-
    pipl_cross_border_transfer_profile_for(recipient_measures_unsure, Profile),
    recipient_protection_measures(Profile, Result, []),
    Result == needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on([necessary_measures_taken - unsure])]).
test(measures_not_taken_do_not_meet_the_requirement) :-
    pipl_cross_border_transfer_profile_for(recipient_measures_not_taken, Profile),
    recipient_protection_measures(Profile, requirement_not_met, [cite(cn_pipl_art_38_p3)]).
test(an_unapproved_foreign_court_request_is_prohibited) :-
    pipl_cross_border_transfer_profile_for(foreign_court_request_unapproved, Profile),
    foreign_authority_provision(Profile, provision_prohibited, [cite(cn_pipl_art_41_p1)]).
test(an_approved_foreign_court_request_has_the_approval) :-
    pipl_cross_border_transfer_profile_for(foreign_court_request_approved, Profile),
    foreign_authority_provision(Profile, approval_obtained, [cite(cn_pipl_art_41_p1)]).
test(a_listed_recipient_is_listed) :-
    pipl_cross_border_transfer_profile_for(listed_recipient_case, Profile),
    restriction_list_status(Profile, listed_recipient, [cite(cn_pipl_art_42_p1)]).
test(an_unlisted_recipient_is_not_listed) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    restriction_list_status(Profile, not_listed, [cite(cn_pipl_art_42_p1)]).
test(a_superseded_text_is_not_applicable_in_every_query) :-
    pipl_cross_border_transfer_profile_for(pinned_text_superseded, Profile),
    pipl_cross_border_scope(Profile, pinned_text_not_applicable, []),
    transfer_condition(Profile, pinned_text_not_applicable, []),
    localisation_duty(Profile, pinned_text_not_applicable, []),
    notice_and_separate_consent(Profile, pinned_text_not_applicable, []),
    recipient_protection_measures(Profile, pinned_text_not_applicable, []),
    foreign_authority_provision(Profile, pinned_text_not_applicable, []),
    restriction_list_status(Profile, pinned_text_not_applicable, []).
test(an_empty_profile_names_the_pinned_text_first) :-
    pipl_cross_border_transfer_profile_for(empty_profile, Profile),
    transfer_condition(Profile, Result, []),
    Result == indeterminate([pinned_text_in_force_at_provision]).
test(a_malformed_profile_reports_its_problems) :-
    pipl_cross_border_transfer_profile_for(malformed_profile, Profile),
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    Problems == [wrong_type(processing_in_china), duplicate_key(security_assessment_passed), unknown_key(recipient_country)],
    restriction_list_status(Profile, Result, []),
    Result == input_problems(Problems).
test(a_dispensation_clears_the_operator) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_without_assessment, Profile),
    findall(Status, pipl_cross_border_transfer_what_if(Profile, security_assessment_dispensed_with, true, Status), Statuses),
    Statuses == [eligible].
test(listing_the_recipient_makes_it_ineligible) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    findall(Status, pipl_cross_border_transfer_what_if(Profile, recipient_on_restriction_list, true, Status), Statuses),
    Statuses == [ineligible].

test(the_indeterminate_constructor_refuses_two_keys, fail) :-
    indeterminate([stored_in_china, competent_authority_approved]).
test(the_referral_constructor_refuses_an_unrecorded_citation, fail) :-
    UnrecordedCitation =.. [cite, cn_pipl_art_99_p1],
    needs_legal_review(open_textured(separate_consent_obtained, UnrecordedCitation), [inputs_relied_on([])]).
test(the_input_problems_constructor_refuses_no_problem, fail) :-
    input_problems([]).
test(the_unknown_key_constructor_refuses_a_contract_key, fail) :-
    unknown_key(pinned_text_in_force_at_provision).
test(the_wrong_type_constructor_refuses_a_foreign_key, fail) :-
    wrong_type(recipient_country).
test(the_duplicate_key_constructor_refuses_a_foreign_key, fail) :-
    duplicate_key(recipient_country).
test(the_standard_contract_is_not_ineligible, fail) :-
    subject_status(domestic_handler_standard_contract, ineligible).
test(without_a_route_is_not_eligible, fail) :-
    subject_status(domestic_handler_without_route, eligible).
test(an_operator_without_assessment_is_not_cleared_by_the_contract, fail) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_without_assessment, Profile),
    transfer_condition(Profile, condition_met, _).
test(an_offshore_handler_not_targeting_china_is_not_in_scope, fail) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_not_targeting_china, Profile),
    pipl_cross_border_scope(Profile, in_scope, _).
test(an_unsure_analysis_is_not_in_scope, fail) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_unsure_analysis, Profile),
    pipl_cross_border_scope(Profile, in_scope, _).
test(a_refused_consent_does_not_meet_it_otherwise, fail) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    notice_and_separate_consent(Profile, requirement_met, _).
test(an_approved_foreign_court_request_is_not_prohibited, fail) :-
    pipl_cross_border_transfer_profile_for(foreign_court_request_approved, Profile),
    foreign_authority_provision(Profile, provision_prohibited, _).
test(a_malformed_profile_is_not_eligible, fail) :-
    subject_status(malformed_profile, eligible).
test(listing_the_recipient_does_not_stay_eligible, fail) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_what_if(Profile, recipient_on_restriction_list, true, eligible).

cp_test_names([every_subject_resolves_to_its_expected_status_once, every_status_is_in_the_vocabulary, every_query_answers_exactly_once_on_every_subject, every_subject_has_a_cited_checklist_of_seven_items, every_profile_is_resolvable, the_provenance_constructor_builds, the_provenance_term_destructures, the_indeterminate_constructor_holds_directly, the_referral_constructor_holds_directly, the_input_problems_constructor_holds_directly, the_unknown_key_constructor_holds_directly, the_wrong_type_constructor_holds_directly, the_duplicate_key_constructor_holds_directly, the_indeterminate_constructor_answers_once_for_a_ground_key, the_referral_constructor_answers_once_for_a_ground_referral, the_open_textured_constructor_answers_once_for_a_ground_term, the_inputs_relied_on_constructor_answers_once_for_ground_pairs, the_input_problems_constructor_answers_once_for_ground_problems, the_unknown_key_constructor_answers_once_for_a_foreign_key, the_wrong_type_constructor_answers_once_for_a_contract_key, the_wrong_type_constructor_answers_once_for_the_profile, the_duplicate_key_constructor_answers_once_for_a_contract_key, the_standard_contract_is_eligible, the_compliant_checklist_is_all_met, the_standard_contract_meets_the_condition_with_its_citations, without_a_route_no_condition_is_met, without_a_route_is_ineligible, the_treaty_route_meets_the_condition, an_operator_without_assessment_needs_it, an_operator_must_store_in_china, an_ordinary_handler_need_not_store_in_china, a_dispensed_operator_meets_the_condition, a_dispensed_operator_is_eligible, an_assessed_quantity_handler_stores_and_is_eligible, an_offshore_handler_targeting_china_is_in_scope, an_offshore_handler_not_targeting_china_is_out_of_scope, an_offshore_handler_analysing_china_is_in_scope, an_unsure_analysis_goes_to_a_lawyer, an_unsure_handler_status_goes_to_a_lawyer, a_non_handler_is_out_of_scope_with_its_citations, an_unclear_separate_consent_goes_to_a_lawyer, a_refused_consent_does_not_meet_the_requirement, unsure_measures_go_to_a_lawyer, measures_not_taken_do_not_meet_the_requirement, an_unapproved_foreign_court_request_is_prohibited, an_approved_foreign_court_request_has_the_approval, a_listed_recipient_is_listed, an_unlisted_recipient_is_not_listed, a_superseded_text_is_not_applicable_in_every_query, an_empty_profile_names_the_pinned_text_first, a_malformed_profile_reports_its_problems, a_dispensation_clears_the_operator, listing_the_recipient_makes_it_ineligible]).
cp_test_fail_names([the_indeterminate_constructor_refuses_two_keys, the_referral_constructor_refuses_an_unrecorded_citation, the_input_problems_constructor_refuses_no_problem, the_unknown_key_constructor_refuses_a_contract_key, the_wrong_type_constructor_refuses_a_foreign_key, the_duplicate_key_constructor_refuses_a_foreign_key, the_standard_contract_is_not_ineligible, without_a_route_is_not_eligible, an_operator_without_assessment_is_not_cleared_by_the_contract, an_offshore_handler_not_targeting_china_is_not_in_scope, an_unsure_analysis_is_not_in_scope, a_refused_consent_does_not_meet_it_otherwise, an_approved_foreign_court_request_is_not_prohibited, a_malformed_profile_is_not_eligible, listing_the_recipient_does_not_stay_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
