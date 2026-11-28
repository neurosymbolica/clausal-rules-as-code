% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3, uk_gdpr_art27_representative_status/2, uk_gdpr_art27_representative_status_values/1]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_profile_for/2]).

test(establishment_bound) :-
    uk_gdpr_art27_representative_profile_for(uk_established_controller, Profile),
    uk_gdpr_territorial_scope(Profile, applies_by_establishment, [cite(uk_gdpr_art_3_1)]).
test(targeting_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    uk_gdpr_territorial_scope(Profile, applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(public_international_law_bound) :-
    uk_gdpr_art27_representative_profile_for(embassy_controller_public_international_law, Profile),
    uk_gdpr_territorial_scope(Profile, applies_by_public_international_law, [cite(uk_gdpr_art_3_3)]).
test(territorial_scope_not_met_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_processor_no_ground, Profile),
    uk_gdpr_territorial_scope(Profile, territorial_scope_not_met, [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]).
test(not_applicable_bound) :-
    uk_gdpr_art27_representative_profile_for(uk_established_controller, Profile),
    representative_designation_duty(Profile, not_applicable, [cite(uk_gdpr_art_27_1)]).
test(exempt_art27_2_b_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_public_body_targeting, Profile),
    representative_designation_duty(Profile, exempt_art27_2_b, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_b)]).
test(exempt_art27_2_a_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_occasional_low_risk_processor, Profile),
    representative_designation_duty(Profile, exempt_art27_2_a, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_a)]).
test(required_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    representative_designation_duty(Profile, required, [cite(uk_gdpr_art_27_1)]).
test(no_representative_designated_bound) :-
    uk_gdpr_art27_representative_profile_for(no_designation_made, Profile),
    representative_designation_check(Profile, no_representative_designated, [cite(uk_gdpr_art_27_1)]).
test(all_requirements_met_bound) :-
    uk_gdpr_art27_representative_profile_for(designation_fully_compliant, Profile),
    representative_designation_check(Profile, all_requirements_met, [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(requirements_not_met_bound) :-
    uk_gdpr_art27_representative_profile_for(designation_oral_offshore_partial_mandate, Profile),
    representative_designation_check(Profile, requirements_not_met([designation_in_writing, representative_in_united_kingdom, mandate_on_all_issues_related_to_processing]), [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(indeterminate_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_processor_public_authority_unstated, Profile),
    representative_designation_duty(Profile, indeterminate([public_authority_or_body]), []).
test(status_holds_with_the_verdict_bound) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    uk_gdpr_art27_representative_status(Profile, required).
test(the_order_of_the_attribute_list_does_not_matter) :-
    uk_gdpr_art27_representative_profile_for(non_uk_occasional_low_risk_processor, Profile),
    reverse(Profile, ReversedProfile),
    representative_designation_duty(ReversedProfile, exempt_art27_2_a, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_a)]).
test(an_unsure_judgement_the_query_does_not_read_is_ignored) :-
    representative_designation_check([attribute(representative_designated, false), attribute(occasional_processing, unsure)], no_representative_designated, [cite(uk_gdpr_art_27_1)]).
test(a_settled_value_decides_before_absent_keys) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, true), attribute(processing_in_context_of_establishment_activities, true)], applies_by_establishment, [cite(uk_gdpr_art_3_1)]).
test(a_key_the_query_does_not_read_is_still_checked) :-
    representative_designation_check([attribute(representative_designated, false), attribute(public_authority_or_body, unsure)], input_problems([wrong_type(public_authority_or_body)]), []).
test(a_string_value_is_a_wrong_type) :-
    representative_designation_check([attribute(representative_designated, "false")], input_problems([wrong_type(representative_designated)]), []).
test(an_unbound_profile_is_refused) :-
    uk_gdpr_territorial_scope(_, input_problems([wrong_type(profile)]), []).
test(a_non_attribute_element_is_refused) :-
    representative_designation_duty([established_in_united_kingdom - false], input_problems([wrong_type(profile)]), []).
test(an_unbound_key_is_named_as_given) :-
    representative_designation_check([attribute(Key, true), attribute(representative_designated, false)], Result, []),
    Result = input_problems([unknown_key(Named)]),
    Named == Key.

test(every_other_bound_status_is_rejected, fail) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    uk_gdpr_art27_representative_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    uk_gdpr_art27_representative_status(Profile, Other).
test(a_refused_profile_gets_no_final_answer, fail) :-
    representative_designation_check([attribute(representative_designated, false), attribute(colour, blue)], no_representative_designated, _).

cp_test_names([establishment_bound, targeting_bound, public_international_law_bound, territorial_scope_not_met_bound, not_applicable_bound, exempt_art27_2_b_bound, exempt_art27_2_a_bound, required_bound, no_representative_designated_bound, all_requirements_met_bound, requirements_not_met_bound, indeterminate_bound, status_holds_with_the_verdict_bound, the_order_of_the_attribute_list_does_not_matter, an_unsure_judgement_the_query_does_not_read_is_ignored, a_settled_value_decides_before_absent_keys, a_key_the_query_does_not_read_is_still_checked, a_string_value_is_a_wrong_type, an_unbound_profile_is_refused, a_non_attribute_element_is_refused, an_unbound_key_is_named_as_given]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_refused_profile_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
