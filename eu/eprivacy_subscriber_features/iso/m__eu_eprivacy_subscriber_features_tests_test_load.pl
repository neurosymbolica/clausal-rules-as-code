% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_citations, [citation/2, implements/1]).

test(the_non_itemised_bills_citation_is_recorded) :-
    citation(eu_dir_2002_58_art_7_1, _Record).
test(the_calling_line_citation_is_recorded) :-
    citation(eu_dir_2002_58_art_8_1, _Record).
test(the_override_citation_is_recorded) :-
    citation(eu_dir_2002_58_art_10_b, _Record).
test(the_directory_citation_is_recorded) :-
    citation(eu_dir_2002_58_art_12_4, _Record).
test(the_citation_record_has_label_ref_and_verbatim) :-
    citation(eu_dir_2002_58_art_11, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(the_marker_succeeds_for_a_recorded_key) :-
    implements(eu_dir_2002_58_art_2_a).
test(the_billing_atoms_are_distinct) :-
    dif(non_itemised_bills_right, not_applicable).
test(the_calling_line_atoms_are_distinct) :-
    dif(offer_required_free_of_charge, offer_required_free_for_reasonable_use),
    dif(offer_required_free_of_charge, offer_required),
    dif(offer_required, public_information_required),
    dif(public_information_required, not_required),
    dif(not_required, not_applicable).
test(the_override_atoms_are_distinct) :-
    dif(override_allowed, override_not_allowed),
    dif(override_not_allowed, not_applicable).
test(the_directory_atoms_are_distinct) :-
    dif(inclusion_permitted, inclusion_not_permitted),
    dif(inclusion_not_permitted, national_law_decides),
    dif(free_of_charge_required, charge_not_regulated),
    dif(charge_not_regulated, national_law_decides).
test(the_facade_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, indeterminate),
    dif(ineligible, rejected_input).
test(the_facade_verdict_term_carries_status_and_citations) :-
    Verdict = eprivacy_subscriber_features_verdict(eligible, [cite(eu_dir_2002_58_art_7_1)]),
    Verdict = eprivacy_subscriber_features_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(eu_dir_2002_58_art_7_1)].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([subscriber_of_publicly_available_service]),
    Result = indeterminate([MissingKey]),
    MissingKey == subscriber_of_publicly_available_service.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_7_1)), [inputs_relied_on([subscriber_of_publicly_available_service - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    JudgementKey == subscriber_of_publicly_available_service,
    CitationKey == eu_dir_2002_58_art_7_1,
    Pairs == [subscriber_of_publicly_available_service - unsure],
    citation(CitationKey, _Record).
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(profile)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(an_empty_profile_has_no_problem) :-
    eprivacy_subscriber_features_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    eprivacy_subscriber_features_input_problems([attribute(subscriber_of_publicly_available_service, unsure), attribute(call_route, outgoing_to_third_country), attribute(directory_item, inclusion)], Problems),
    Problems == [].
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, eprivacy_subscriber_features_input_problems([attribute(subscriber_of_publicly_available_service, true)], Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    eprivacy_subscriber_features_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    eprivacy_subscriber_features_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_foreign_element_is_not_a_profile) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, nowhere), call_route - within_community], Problems),
    Problems == [wrong_type(profile)].
test(a_boolean_given_unsure_is_a_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(directory_subscriber_is_natural_person, unsure)], Problems),
    Problems == [wrong_type(directory_subscriber_is_natural_person)].
test(an_attested_value_is_a_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(subscriber_of_publicly_available_service, attested(true))], Problems),
    Problems == [wrong_type(subscriber_of_publicly_available_service)].
test(an_unbound_value_is_a_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, _Route)], Problems),
    Problems == [wrong_type(call_route)].
test(a_repeated_key_is_a_duplicate_and_never_a_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, nowhere), attribute(call_route, within_community)], Problems),
    Problems == [duplicate_key(call_route)].
test(contract_problems_come_before_unknown_keys) :-
    eprivacy_subscriber_features_input_problems([attribute(colour, blue), attribute(call_route, nowhere), attribute(colour, red), attribute(subscriber_of_publicly_available_service, maybe)], Problems),
    Problems == [wrong_type(subscriber_of_publicly_available_service), wrong_type(call_route), unknown_key(colour)].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    eprivacy_subscriber_features_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == UnboundKey.
test(a_number_key_is_an_unknown_key) :-
    eprivacy_subscriber_features_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].

test(the_marker_fails_for_an_invented_key, fail) :-
    implements(eu_dir_2002_58_art_99).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_bad_profile_is_not_reported_clean, fail) :-
    eprivacy_subscriber_features_input_problems(profile, []).

cp_test_names([the_non_itemised_bills_citation_is_recorded, the_calling_line_citation_is_recorded, the_override_citation_is_recorded, the_directory_citation_is_recorded, the_citation_record_has_label_ref_and_verbatim, the_marker_succeeds_for_a_recorded_key, the_billing_atoms_are_distinct, the_calling_line_atoms_are_distinct, the_override_atoms_are_distinct, the_directory_atoms_are_distinct, the_facade_verdict_atoms_are_distinct, the_facade_verdict_term_carries_status_and_citations, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, the_input_check_gives_exactly_one_answer, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_list_with_a_foreign_element_is_not_a_profile, a_boolean_given_unsure_is_a_wrong_type, an_attested_value_is_a_wrong_type, an_unbound_value_is_a_wrong_type, a_repeated_key_is_a_duplicate_and_never_a_wrong_type, contract_problems_come_before_unknown_keys, an_unbound_key_is_an_unknown_key_as_given, a_number_key_is_an_unknown_key]).
cp_test_fail_names([the_marker_fails_for_an_invented_key, the_placeholder_citation_is_gone, a_bad_profile_is_not_reported_clean]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
