% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2, uae_pdpl_data_subject_rights_status/2, uae_pdpl_data_subject_rights_checklist/2, uae_pdpl_data_subject_rights_decision_resolvable/1, uae_pdpl_data_subject_rights_status_values/1, excessively_repetitive_request/0, judicial_procedures_or_investigations/0, information_security_efforts/0, purposes_of_processing/0, sectors_or_establishments_shared_with/0, data_not_provided_by_data_subject/0, no_consent_or_contract_basis/0, portability_right_available/0, correction_right_available/0, claims_or_judicial_proceedings/0, third_party_rights/0, public_interest/0, processing_purposes_not_completed/0, retention_right_available/0, not_automated_processing_decision/0, agreed_in_contract/0, required_by_other_legislation/0, automated_decision_objection_available/0, provenance/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_subject/1, uae_pdpl_data_subject_rights_profile_for/2, uae_pdpl_data_subject_rights_assess/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3]).

expected_status(todo_baseline_subject, ineligible).
expected_status(all_rights_refused_on_commencement_day, ineligible).
expected_status(information_right_on_commencement_day, eligible).
expected_status(information_right_day_before_commencement, ineligible).
expected_status(information_rejected_for_third_party_privacy, ineligible).
expected_status(portability_right_by_automated_means, eligible).
expected_status(portability_not_by_automated_means, ineligible).
expected_status(transfer_technically_feasible_request, eligible).
expected_status(transfer_feasibility_unsure, indeterminate).
expected_status(transfer_feasibility_missing, indeterminate).
expected_status(correction_inaccurate_data_held, eligible).
expected_status(correction_data_accurate_and_complete, ineligible).
expected_status(erasure_after_consent_withdrawn, eligible).
expected_status(erasure_contradicts_legislation, ineligible).
expected_status(restriction_while_accuracy_contested, eligible).
expected_status(restriction_overridden_by_storage_only, ineligible).
expected_status(retention_needed_for_claims, eligible).
expected_status(retention_not_necessary_for_claims, ineligible).
expected_status(objection_to_direct_marketing, eligible).
expected_status(objection_to_statistical_surveys, eligible).
expected_status(objection_statistics_necessary_for_public_interest, ineligible).
expected_status(automated_decision_without_bar, eligible).
expected_status(automated_decision_with_prior_consent, ineligible).
expected_status(prior_information_all_given, indeterminate).
expected_status(prior_information_cross_border_not_given, indeterminate).

subject_status(Subject, Status) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    uae_pdpl_data_subject_rights_status(Profile, Status).

subject_profile(Subject, Profile) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile).

cited(cite(Key)) :-
    atom(Key).

test(every_subject_has_its_expected_status) :-
    findall(Subject - Status, (uae_pdpl_data_subject_rights_subject(Subject), subject_status(Subject, Status)), Actual),
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    clausal_msort(Actual, SortedActual),
    clausal_msort(Expected, SortedExpected),
    SortedActual == SortedExpected.
test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, uae_pdpl_data_subject_rights_subject(Subject), Subjects),
    length(Subjects, 25),
    findall(Subject - Verdict, (member(Subject, Subjects), uae_pdpl_data_subject_rights_assess(Subject, Verdict)), Verdicts),
    length(Verdicts, 25).
test(every_status_is_in_the_vocabulary) :-
    uae_pdpl_data_subject_rights_status_values(Values),
    findall(Status, (uae_pdpl_data_subject_rights_subject(Subject), uae_pdpl_data_subject_rights_assess(Subject, uae_pdpl_data_subject_rights_verdict(Status, _))), Statuses),
    sort(Statuses, Distinct),
    Distinct == [eligible, indeterminate, ineligible],
    sort(Values, SortedValues),
    SortedValues == [eligible, indeterminate, ineligible].
test(the_baseline_subject_is_ineligible) :-
    subject_status(todo_baseline_subject, ineligible).
test(commencement_day_is_eligible) :-
    subject_status(information_right_on_commencement_day, eligible).
test(day_before_commencement_is_ineligible) :-
    subject_status(information_right_day_before_commencement, ineligible).
test(all_rights_refused_is_ineligible) :-
    subject_status(all_rights_refused_on_commencement_day, ineligible).
test(third_party_privacy_ground_is_ineligible) :-
    subject_status(information_rejected_for_third_party_privacy, ineligible).
test(portability_by_automated_means_is_eligible) :-
    subject_status(portability_right_by_automated_means, eligible).
test(portability_not_automated_is_ineligible) :-
    subject_status(portability_not_by_automated_means, ineligible).
test(feasible_transfer_is_eligible) :-
    subject_status(transfer_technically_feasible_request, eligible).
test(unsure_transfer_is_indeterminate) :-
    subject_status(transfer_feasibility_unsure, indeterminate).
test(missing_transfer_is_indeterminate) :-
    subject_status(transfer_feasibility_missing, indeterminate).
test(correction_of_inaccurate_data_is_eligible) :-
    subject_status(correction_inaccurate_data_held, eligible).
test(correction_of_accurate_data_is_ineligible) :-
    subject_status(correction_data_accurate_and_complete, ineligible).
test(erasure_after_withdrawal_is_eligible) :-
    subject_status(erasure_after_consent_withdrawn, eligible).
test(erasure_with_exception_is_ineligible) :-
    subject_status(erasure_contradicts_legislation, ineligible).
test(restriction_while_contested_is_eligible) :-
    subject_status(restriction_while_accuracy_contested, eligible).
test(restriction_overridden_is_ineligible) :-
    subject_status(restriction_overridden_by_storage_only, ineligible).
test(retention_needed_is_eligible) :-
    subject_status(retention_needed_for_claims, eligible).
test(retention_not_needed_is_ineligible) :-
    subject_status(retention_not_necessary_for_claims, ineligible).
test(direct_marketing_objection_is_eligible) :-
    subject_status(objection_to_direct_marketing, eligible).
test(statistical_objection_is_eligible) :-
    subject_status(objection_to_statistical_surveys, eligible).
test(statistics_for_public_interest_is_ineligible) :-
    subject_status(objection_statistics_necessary_for_public_interest, ineligible).
test(automated_decision_without_bar_is_eligible) :-
    subject_status(automated_decision_without_bar, eligible).
test(automated_decision_with_consent_is_ineligible) :-
    subject_status(automated_decision_with_prior_consent, ineligible).
test(prior_information_subjects_are_indeterminate_for_the_rights) :-
    subject_status(prior_information_all_given, indeterminate),
    subject_status(prior_information_cross_border_not_given, indeterminate).
test(day_before_commencement_is_not_in_force) :-
    subject_profile(information_right_day_before_commencement, Profile),
    findall(Result - Citations, pdpl_right_to_information(Profile, Result, Citations), Answers),
    Answers == [not_in_force - [cite(uae_pdpl_art_31)]].
test(commencement_day_gives_the_information_right) :-
    subject_profile(information_right_on_commencement_day, Profile),
    pdpl_right_to_information(Profile, information_right_available, Citations),
    length(Citations, 11).
test(third_party_privacy_is_named) :-
    subject_profile(information_rejected_for_third_party_privacy, Profile),
    pdpl_right_to_information(Profile, controller_may_reject(third_party_privacy_and_confidentiality), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_d)]).
test(portability_near_miss_names_automated_means) :-
    subject_profile(portability_not_by_automated_means, Profile),
    pdpl_right_portability_available(Profile, portability_right_not_available(not_by_automated_means), [cite(uae_pdpl_art_14_1)]).
test(unsure_feasibility_is_referred) :-
    subject_profile(transfer_feasibility_unsure, Profile),
    findall(Result - Citations, pdpl_right_transfer_to_controller(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(transfer_technically_feasible, cite(uae_pdpl_art_14_2)), [inputs_relied_on([transfer_technically_feasible - unsure])]) - []].
test(missing_feasibility_is_named) :-
    subject_profile(transfer_feasibility_missing, Profile),
    pdpl_right_transfer_to_controller(Profile, indeterminate([transfer_technically_feasible]), []).
test(correction_near_miss_is_accurate_and_complete) :-
    subject_profile(correction_data_accurate_and_complete, Profile),
    pdpl_right_correction_available(Profile, correction_right_not_available(data_accurate_and_complete), [cite(uae_pdpl_art_15_1)]).
test(erasure_is_available_after_withdrawal) :-
    subject_profile(erasure_after_consent_withdrawn, Profile),
    pdpl_right_erasure_available(Profile, erasure_right_available, Citations),
    length(Citations, 9).
test(erasure_names_the_contradiction_exception) :-
    subject_profile(erasure_contradicts_legislation, Profile),
    pdpl_right_erasure_available(Profile, erasure_right_not_available(contradicts_legislation_controller_subject_to), [cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_c)]).
test(restriction_names_storage_only) :-
    subject_profile(restriction_overridden_by_storage_only, Profile),
    pdpl_right_restriction_available(Profile, controller_may_continue_processing(storage_only), [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_a)]).
test(retention_near_miss_is_not_necessary) :-
    subject_profile(retention_not_necessary_for_claims, Profile),
    pdpl_right_retention_for_claims(Profile, retention_right_not_available(not_necessary_for_claims_or_defence_of_rights), [cite(uae_pdpl_art_16_2)]).
test(statistical_pair_flips_the_objection) :-
    subject_profile(objection_to_statistical_surveys, Available),
    pdpl_right_to_object(Available, objection_right_available, _),
    subject_profile(objection_statistics_necessary_for_public_interest, NotAvailable),
    pdpl_right_to_object(NotAvailable, objection_right_not_available, _).
test(automated_decision_names_prior_consent) :-
    subject_profile(automated_decision_with_prior_consent, Profile),
    pdpl_right_automated_decision_objection(Profile, automated_decision_objection_not_available(prior_consent_given), [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_c)]).
test(prior_information_given_before_processing) :-
    subject_profile(prior_information_all_given, Profile),
    pdpl_prior_information_duty(Profile, prior_information_given, Citations),
    length(Citations, 4).
test(prior_information_names_the_cross_border_item) :-
    subject_profile(prior_information_cross_border_not_given, Profile),
    pdpl_prior_information_duty(Profile, prior_information_not_given(cross_border_protection_measures), [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_g)]).
test(the_pinned_result_atoms_are_defined) :-
    excessively_repetitive_request,
    judicial_procedures_or_investigations,
    information_security_efforts,
    purposes_of_processing,
    sectors_or_establishments_shared_with,
    data_not_provided_by_data_subject,
    no_consent_or_contract_basis,
    portability_right_available,
    correction_right_available,
    claims_or_judicial_proceedings,
    third_party_rights,
    public_interest,
    processing_purposes_not_completed,
    retention_right_available,
    not_automated_processing_decision,
    agreed_in_contract,
    required_by_other_legislation,
    automated_decision_objection_available.
test(excessively_repetitive_request_is_named) :-
    findall(Result - Citations, pdpl_right_to_information([attribute(request_date, date(2023, 5, 1)), attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, true)], Result, Citations), Answers),
    Answers == [controller_may_reject(excessively_repetitive_request) - [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_a)]].
test(judicial_procedures_or_investigations_is_named) :-
    findall(Result - Citations, pdpl_right_to_information([attribute(request_date, date(2023, 5, 1)), attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, false), attribute(request_conflicts_with_judicial_procedures_or_investigations, true)], Result, Citations), Answers),
    Answers == [controller_may_reject(judicial_procedures_or_investigations) - [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_b)]].
test(information_security_efforts_is_named) :-
    findall(Result - Citations, pdpl_right_to_information([attribute(request_date, date(2023, 5, 1)), attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, false), attribute(request_conflicts_with_judicial_procedures_or_investigations, false), attribute(request_may_harm_information_security_efforts, true)], Result, Citations), Answers),
    Answers == [controller_may_reject(information_security_efforts) - [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_c)]].
test(purposes_of_processing_is_named) :-
    findall(Result - Citations, pdpl_prior_information_duty([attribute(processing_start_date, date(2023, 3, 1)), attribute(purposes_information_given_before_processing, false)], Result, Citations), Answers),
    Answers == [prior_information_not_given(purposes_of_processing) - [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_b)]].
test(sectors_or_establishments_shared_with_is_named) :-
    findall(Result - Citations, pdpl_prior_information_duty([attribute(processing_start_date, date(2023, 3, 1)), attribute(purposes_information_given_before_processing, true), attribute(sharing_information_given_before_processing, false)], Result, Citations), Answers),
    Answers == [prior_information_not_given(sectors_or_establishments_shared_with) - [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_d)]].
test(data_not_provided_by_data_subject_is_named) :-
    findall(Result - Citations, pdpl_right_portability_available([attribute(request_date, date(2023, 5, 1)), attribute(data_provided_to_controller_by_data_subject, false)], Result, Citations), Answers),
    Answers == [portability_right_not_available(data_not_provided_by_data_subject) - [cite(uae_pdpl_art_14_1)]].
test(no_consent_or_contract_basis_is_named) :-
    findall(Result - Citations, pdpl_right_portability_available([attribute(request_date, date(2023, 5, 1)), attribute(data_provided_to_controller_by_data_subject, true), attribute(processing_based_on_consent, false), attribute(processing_necessary_for_contractual_obligation, false)], Result, Citations), Answers),
    Answers == [portability_right_not_available(no_consent_or_contract_basis) - [cite(uae_pdpl_art_14_1)]].
test(portability_right_available_on_a_contract_basis) :-
    findall(Result - Citations, pdpl_right_portability_available([attribute(request_date, date(2023, 5, 1)), attribute(data_provided_to_controller_by_data_subject, true), attribute(processing_based_on_consent, false), attribute(processing_necessary_for_contractual_obligation, true), attribute(processing_by_automated_means, true)], Result, Citations), Answers),
    Answers == [portability_right_available - [cite(uae_pdpl_art_14_1)]].
test(correction_right_available_for_inaccurate_data) :-
    findall(Result - Citations, pdpl_right_correction_available([attribute(request_date, date(2023, 5, 1)), attribute(personal_data_held_by_controller, true), attribute(personal_data_inaccurate_or_incomplete, true)], Result, Citations), Answers),
    Answers == [correction_right_available - [cite(uae_pdpl_art_15_1)]].
test(claims_or_judicial_proceedings_is_named) :-
    findall(Result - Citations, pdpl_right_restriction_available([attribute(request_date, date(2023, 5, 1)), attribute(data_subject_contests_accuracy, true), attribute(processing_limited_to_storage, false), attribute(processing_necessary_for_claims_or_judicial_proceedings, true)], Result, Citations), Answers),
    Answers == [controller_may_continue_processing(claims_or_judicial_proceedings) - [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_b)]].
test(third_party_rights_is_named) :-
    findall(Result - Citations, pdpl_right_restriction_available([attribute(request_date, date(2023, 5, 1)), attribute(data_subject_contests_accuracy, true), attribute(processing_limited_to_storage, false), attribute(processing_necessary_for_claims_or_judicial_proceedings, false), attribute(processing_necessary_to_protect_third_party_rights, true)], Result, Citations), Answers),
    Answers == [controller_may_continue_processing(third_party_rights) - [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_c)]].
test(public_interest_is_named) :-
    findall(Result - Citations, pdpl_right_restriction_available([attribute(request_date, date(2023, 5, 1)), attribute(data_subject_contests_accuracy, true), attribute(processing_limited_to_storage, false), attribute(processing_necessary_for_claims_or_judicial_proceedings, false), attribute(processing_necessary_to_protect_third_party_rights, false), attribute(processing_necessary_to_protect_public_interest, true)], Result, Citations), Answers),
    Answers == [controller_may_continue_processing(public_interest) - [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_d)]].
test(processing_purposes_not_completed_is_named) :-
    findall(Result - Citations, pdpl_right_retention_for_claims([attribute(request_date, date(2023, 5, 1)), attribute(processing_purposes_completed, false)], Result, Citations), Answers),
    Answers == [retention_right_not_available(processing_purposes_not_completed) - [cite(uae_pdpl_art_16_2)]].
test(retention_right_available_for_claims) :-
    findall(Result - Citations, pdpl_right_retention_for_claims([attribute(request_date, date(2023, 5, 1)), attribute(processing_purposes_completed, true), attribute(data_necessary_for_claims_or_defence_of_rights, true)], Result, Citations), Answers),
    Answers == [retention_right_available - [cite(uae_pdpl_art_16_2)]].
test(not_automated_processing_decision_is_named) :-
    findall(Result - Citations, pdpl_right_automated_decision_objection([attribute(request_date, date(2023, 5, 1)), attribute(decision_results_from_automated_processing, false)], Result, Citations), Answers),
    Answers == [automated_decision_objection_not_available(not_automated_processing_decision) - [cite(uae_pdpl_art_18_1), cite(uae_pdpl_art_1_automated_processing), cite(uae_pdpl_art_1_profiling)]].
test(agreed_in_contract_is_named) :-
    findall(Result - Citations, pdpl_right_automated_decision_objection([attribute(request_date, date(2023, 5, 1)), attribute(decision_results_from_automated_processing, true), attribute(automated_processing_agreed_in_contract, true)], Result, Citations), Answers),
    Answers == [automated_decision_objection_not_available(agreed_in_contract) - [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_a)]].
test(required_by_other_legislation_is_named) :-
    findall(Result - Citations, pdpl_right_automated_decision_objection([attribute(request_date, date(2023, 5, 1)), attribute(decision_results_from_automated_processing, true), attribute(automated_processing_agreed_in_contract, false), attribute(automated_processing_required_by_other_legislation, true)], Result, Citations), Answers),
    Answers == [automated_decision_objection_not_available(required_by_other_legislation) - [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_b)]].
test(automated_decision_objection_available_without_bar) :-
    findall(Result, pdpl_right_automated_decision_objection([attribute(request_date, date(2023, 5, 1)), attribute(decision_results_from_automated_processing, true), attribute(automated_processing_agreed_in_contract, false), attribute(automated_processing_required_by_other_legislation, false), attribute(prior_consent_to_automated_processing, false)], Result, _), Results),
    Results == [automated_decision_objection_available].
test(provenance_lists_the_transfer_citations) :-
    findall(Citations, provenance(pdpl_right_transfer_to_controller, Citations), AllCitations),
    sort(AllCitations, Distinct),
    Distinct == [[cite(uae_pdpl_art_14_2)], [cite(uae_pdpl_art_31)]].
test(every_query_yields_one_solution_per_fixture) :-
    Queries = [pdpl_right_to_information, pdpl_prior_information_duty, pdpl_right_portability_available, pdpl_right_transfer_to_controller, pdpl_right_correction_available, pdpl_right_erasure_available, pdpl_right_restriction_available, pdpl_right_retention_for_claims, pdpl_right_to_object, pdpl_right_automated_decision_objection],
    findall(Count, (uae_pdpl_data_subject_rights_subject(Subject), subject_profile(Subject, Profile), member(Query, Queries), findall(Result, call(Query, Profile, Result, _), Results), length(Results, Count)), Counts),
    length(Counts, 250),
    sort(Counts, [1]).
test(every_checklist_is_non_empty_and_cited) :-
    findall(Citation, (uae_pdpl_data_subject_rights_subject(Subject), subject_profile(Subject, Profile), uae_pdpl_data_subject_rights_checklist(Profile, [FirstItem|OtherItems]), member(item(_, _, Citation), [FirstItem|OtherItems])), Citations),
    length(Citations, 225),
    maplist(cited, Citations).
test(an_eligible_subject_has_a_met_item) :-
    subject_profile(erasure_after_consent_withdrawn, Profile),
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    member(item(right_to_erasure, met, cite(uae_pdpl_art_15_2)), Items).
test(the_erasure_near_miss_item_is_unmet) :-
    subject_profile(erasure_contradicts_legislation, Profile),
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    member(item(right_to_erasure, unmet(erasure_right_not_available(contradicts_legislation_controller_subject_to)), cite(uae_pdpl_art_15_2)), Items).
test(the_unsure_transfer_item_is_unknown) :-
    subject_profile(transfer_feasibility_unsure, Profile),
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    member(item(right_to_request_transfer, unknown([transfer_technically_feasible]), cite(uae_pdpl_art_14_2)), Items).
test(every_fixture_is_resolvable) :-
    findall(Subject, (uae_pdpl_data_subject_rights_subject(Subject), subject_profile(Subject, Profile), uae_pdpl_data_subject_rights_decision_resolvable(Profile)), Subjects),
    length(Subjects, 25).
test(the_verdict_carries_cited_citations) :-
    subject_profile(objection_to_direct_marketing, Profile),
    decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(eligible, [First|Rest])),
    maplist(cited, [First|Rest]).
test(every_fixture_is_well_formed) :-
    findall(Problems, (uae_pdpl_data_subject_rights_subject(Subject), subject_profile(Subject, Profile), uae_pdpl_data_subject_rights_input_problems(Profile, Problems)), AllProblems),
    sort(AllProblems, [[]]).
test(a_duplicate_then_an_unknown_key) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 1, 1)), attribute(request_date, date(2023, 1, 1)), attribute(surplus_key, 1)], [duplicate_key(request_date), unknown_key(surplus_key)]).
test(a_non_list_profile_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems(not_a_profile, [wrong_type(profile)]).
test(an_ill_typed_profile_gives_input_problems_to_a_query) :-
    findall(Result - Citations, pdpl_right_to_object([attribute(request_date, date(2023, 2, 29))], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(request_date)]) - []].

test(day_before_commencement_is_not_eligible, fail) :-
    subject_status(information_right_day_before_commencement, eligible).
test(portability_not_automated_is_not_eligible, fail) :-
    subject_status(portability_not_by_automated_means, eligible).
test(erasure_with_exception_is_not_eligible, fail) :-
    subject_status(erasure_contradicts_legislation, eligible).
test(statistics_for_public_interest_is_not_eligible, fail) :-
    subject_status(objection_statistics_necessary_for_public_interest, eligible).
test(prior_information_near_miss_is_not_given_alike, fail) :-
    subject_profile(prior_information_cross_border_not_given, Profile),
    pdpl_prior_information_duty(Profile, prior_information_given, _).
test(provenance_of_an_unknown_query_fails, fail) :-
    provenance(no_such_query, _).
test(an_ill_typed_profile_gets_no_verdict, fail) :-
    decide_uae_pdpl_data_subject_rights([attribute(request_date, date(2023, 2, 29))], _).

cp_test_names([every_subject_has_its_expected_status, every_subject_has_exactly_one_verdict, every_status_is_in_the_vocabulary, the_baseline_subject_is_ineligible, commencement_day_is_eligible, day_before_commencement_is_ineligible, all_rights_refused_is_ineligible, third_party_privacy_ground_is_ineligible, portability_by_automated_means_is_eligible, portability_not_automated_is_ineligible, feasible_transfer_is_eligible, unsure_transfer_is_indeterminate, missing_transfer_is_indeterminate, correction_of_inaccurate_data_is_eligible, correction_of_accurate_data_is_ineligible, erasure_after_withdrawal_is_eligible, erasure_with_exception_is_ineligible, restriction_while_contested_is_eligible, restriction_overridden_is_ineligible, retention_needed_is_eligible, retention_not_needed_is_ineligible, direct_marketing_objection_is_eligible, statistical_objection_is_eligible, statistics_for_public_interest_is_ineligible, automated_decision_without_bar_is_eligible, automated_decision_with_consent_is_ineligible, prior_information_subjects_are_indeterminate_for_the_rights, day_before_commencement_is_not_in_force, commencement_day_gives_the_information_right, third_party_privacy_is_named, portability_near_miss_names_automated_means, unsure_feasibility_is_referred, missing_feasibility_is_named, correction_near_miss_is_accurate_and_complete, erasure_is_available_after_withdrawal, erasure_names_the_contradiction_exception, restriction_names_storage_only, retention_near_miss_is_not_necessary, statistical_pair_flips_the_objection, automated_decision_names_prior_consent, prior_information_given_before_processing, prior_information_names_the_cross_border_item, the_pinned_result_atoms_are_defined, excessively_repetitive_request_is_named, judicial_procedures_or_investigations_is_named, information_security_efforts_is_named, purposes_of_processing_is_named, sectors_or_establishments_shared_with_is_named, data_not_provided_by_data_subject_is_named, no_consent_or_contract_basis_is_named, portability_right_available_on_a_contract_basis, correction_right_available_for_inaccurate_data, claims_or_judicial_proceedings_is_named, third_party_rights_is_named, public_interest_is_named, processing_purposes_not_completed_is_named, retention_right_available_for_claims, not_automated_processing_decision_is_named, agreed_in_contract_is_named, required_by_other_legislation_is_named, automated_decision_objection_available_without_bar, provenance_lists_the_transfer_citations, every_query_yields_one_solution_per_fixture, every_checklist_is_non_empty_and_cited, an_eligible_subject_has_a_met_item, the_erasure_near_miss_item_is_unmet, the_unsure_transfer_item_is_unknown, every_fixture_is_resolvable, the_verdict_carries_cited_citations, every_fixture_is_well_formed, a_duplicate_then_an_unknown_key, a_non_list_profile_is_wrong_type, an_ill_typed_profile_gives_input_problems_to_a_query]).
cp_test_fail_names([day_before_commencement_is_not_eligible, portability_not_automated_is_not_eligible, erasure_with_exception_is_not_eligible, statistics_for_public_interest_is_not_eligible, prior_information_near_miss_is_not_given_alike, provenance_of_an_unknown_query_fails, an_ill_typed_profile_gets_no_verdict]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
