% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [decide_uk_gdpr_art27_representative/2, uk_gdpr_art27_representative_status/2, uk_gdpr_art27_representative_checklist/2, uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3]).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_profile_for/2]).

test(territorial_targeting_read_out) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    findall(Result - Citations, uk_gdpr_territorial_scope(Profile, Result, Citations), Answers),
    Answers == [applies_by_targeting - [cite(uk_gdpr_art_3_2)]].
test(territorial_outside_establishment_context_read_out) :-
    uk_gdpr_art27_representative_profile_for(uk_established_processing_outside_establishment_context, Profile),
    findall(Result - Citations, uk_gdpr_territorial_scope(Profile, Result, Citations), Answers),
    Answers == [territorial_scope_not_met - [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]].
test(territorial_referral_read_out) :-
    uk_gdpr_art27_representative_profile_for(unsure_monitoring_only_ground, Profile),
    findall(Result - Citations, uk_gdpr_territorial_scope(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(monitoring_behaviour_of_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_b)), [inputs_relied_on([established_in_united_kingdom - false, relevant_processing_of_personal_data - true, data_subjects_in_united_kingdom - true, offering_goods_or_services_to_data_subjects_in_united_kingdom - false, monitoring_behaviour_of_data_subjects_in_united_kingdom - unsure, party_role - processor, domestic_law_applies_by_public_international_law - false])]) - []].
test(territorial_empty_profile_read_out) :-
    uk_gdpr_art27_representative_profile_for(empty_profile, Profile),
    findall(Result - Citations, uk_gdpr_territorial_scope(Profile, Result, Citations), Answers),
    Answers == [indeterminate([established_in_united_kingdom]) - []].
test(duty_referral_read_out) :-
    uk_gdpr_art27_representative_profile_for(unsure_monitoring_only_ground, Profile),
    findall(Result - Citations, representative_designation_duty(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(monitoring_behaviour_of_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_b)), [inputs_relied_on([established_in_united_kingdom - false, relevant_processing_of_personal_data - true, data_subjects_in_united_kingdom - true, offering_goods_or_services_to_data_subjects_in_united_kingdom - false, monitoring_behaviour_of_data_subjects_in_united_kingdom - unsure, public_authority_or_body - false, occasional_processing - false, special_or_criminal_data_on_large_scale - false, unlikely_to_result_in_risk - false])]) - []].
test(duty_required_read_out) :-
    uk_gdpr_art27_representative_profile_for(confirmed_monitoring_only_ground, Profile),
    findall(Result - Citations, representative_designation_duty(Profile, Result, Citations), Answers),
    Answers == [required - [cite(uk_gdpr_art_27_1)]].
test(duty_input_problems_read_out) :-
    uk_gdpr_art27_representative_profile_for(malformed_duplicate_and_unknown, Profile),
    findall(Result - Citations, representative_designation_duty(Profile, Result, Citations), Answers),
    Answers == [input_problems([duplicate_key(party_role), unknown_key(colour)]) - []].
test(check_not_in_writing_read_out) :-
    uk_gdpr_art27_representative_profile_for(designation_not_in_writing, Profile),
    findall(Result - Citations, representative_designation_check(Profile, Result, Citations), Answers),
    Answers == [requirements_not_met([designation_in_writing]) - [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]].
test(check_empty_profile_read_out) :-
    uk_gdpr_art27_representative_profile_for(empty_profile, Profile),
    findall(Result - Citations, representative_designation_check(Profile, Result, Citations), Answers),
    Answers == [indeterminate([representative_designated]) - []].
test(input_check_read_out) :-
    uk_gdpr_art27_representative_profile_for(malformed_duplicate_and_unknown, Profile),
    findall(Problems, uk_gdpr_art27_representative_input_problems(Profile, Problems), AllProblems),
    AllProblems == [[duplicate_key(party_role), unknown_key(colour)]].
test(the_facade_status_is_read_out_once) :-
    uk_gdpr_art27_representative_profile_for(non_uk_public_body_targeting, Profile),
    findall(Status, uk_gdpr_art27_representative_status(Profile, Status), Statuses),
    Statuses == [exempt_art27_2_b].
test(the_verdict_carries_a_citation) :-
    uk_gdpr_art27_representative_profile_for(non_uk_private_body_targeting, Profile),
    decide_uk_gdpr_art27_representative(Profile, uk_gdpr_art27_representative_verdict(required, [_FirstCitation|_OtherCitations])).
test(the_checklist_is_read_out) :-
    uk_gdpr_art27_representative_profile_for(designation_fully_compliant, Profile),
    findall(Items, uk_gdpr_art27_representative_checklist(Profile, Items), AllItems),
    AllItems == [[item(article_3_2_applies, met, cite(uk_gdpr_art_3_2)), item(public_authority_or_body_exemption, unmet(not_a_public_authority_or_body), cite(uk_gdpr_art_27_2_b)), item(occasional_processing_exemption, unmet(occasional_processing_exemption_not_met), cite(uk_gdpr_art_27_2_a))]].

cp_test_names([territorial_targeting_read_out, territorial_outside_establishment_context_read_out, territorial_referral_read_out, territorial_empty_profile_read_out, duty_referral_read_out, duty_required_read_out, duty_input_problems_read_out, check_not_in_writing_read_out, check_empty_profile_read_out, input_check_read_out, the_facade_status_is_read_out_once, the_verdict_carries_a_citation, the_checklist_is_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
