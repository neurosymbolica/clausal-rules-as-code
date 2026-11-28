% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_queries, [uk_gdpr_art27_representative_profile_keys/1, uk_gdpr_art27_representative_what_if/4]).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_gdpr_art27_representative_profile_keys(ProfileKeys),
    ProfileKeys == [established_in_united_kingdom, processing_in_context_of_establishment_activities, relevant_processing_of_personal_data, data_subjects_in_united_kingdom, offering_goods_or_services_to_data_subjects_in_united_kingdom, monitoring_behaviour_of_data_subjects_in_united_kingdom, party_role, domestic_law_applies_by_public_international_law, public_authority_or_body, occasional_processing, special_or_criminal_data_on_large_scale, unlikely_to_result_in_risk, representative_designated, representative_designated_in_writing, representative_in_united_kingdom, representative_mandated_to_be_addressed_by_commission_and_data_subjects, mandate_covers_all_issues_related_to_processing].
test(status_determination_names_the_ground) :-
    uk_gdpr_art27_representative_profile_for(embassy_controller_public_international_law, Profile),
    findall(Result - Citations, uk_gdpr_territorial_scope(Profile, Result, Citations), Answers),
    Answers == [applies_by_public_international_law - [cite(uk_gdpr_art_3_3)]].
test(obligation_surfacing_names_the_duty) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    findall(Result - Citations, representative_designation_duty(Profile, Result, Citations), Answers),
    Answers == [required - [cite(uk_gdpr_art_27_1)]].
test(eligibility_lists_the_unmet_requirements) :-
    uk_gdpr_art27_representative_profile_for(designation_oral_offshore_partial_mandate, Profile),
    findall(Result - Citations, representative_designation_check(Profile, Result, Citations), Answers),
    Answers == [requirements_not_met([designation_in_writing, representative_in_united_kingdom, mandate_on_all_issues_related_to_processing]) - [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]].
test(what_if_a_public_body_flips_required_to_exempt) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    uk_gdpr_art27_representative_what_if(Profile, public_authority_or_body, true, exempt_art27_2_b).
test(what_if_a_key_the_duty_does_not_read_changes_nothing) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    uk_gdpr_art27_representative_what_if(Profile, party_role, processor, required).
test(what_if_data_subjects_outside_the_united_kingdom) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    uk_gdpr_art27_representative_what_if(Profile, data_subjects_in_united_kingdom, false, not_applicable).
test(what_if_answers_once) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    findall(Status, uk_gdpr_art27_representative_what_if(Profile, public_authority_or_body, true, Status), Statuses),
    Statuses == [exempt_art27_2_b].
test(the_input_check_reports_problems) :-
    uk_gdpr_art27_representative_profile_for(malformed_duplicate_and_unknown, Profile),
    uk_gdpr_art27_representative_input_problems(Profile, [duplicate_key(party_role), unknown_key(colour)]).
test(the_input_check_accepts_a_fixture) :-
    uk_gdpr_art27_representative_profile_for(designation_fully_compliant, Profile),
    uk_gdpr_art27_representative_input_problems(Profile, []).

test(what_if_a_public_body_is_not_required, fail) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    uk_gdpr_art27_representative_what_if(Profile, public_authority_or_body, true, required).

cp_test_names([profile_keys_are_the_contract_keys, status_determination_names_the_ground, obligation_surfacing_names_the_duty, eligibility_lists_the_unmet_requirements, what_if_a_public_body_flips_required_to_exempt, what_if_a_key_the_duty_does_not_read_changes_nothing, what_if_data_subjects_outside_the_united_kingdom, what_if_answers_once, the_input_check_reports_problems, the_input_check_accepts_a_fixture]).
cp_test_fail_names([what_if_a_public_body_is_not_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
