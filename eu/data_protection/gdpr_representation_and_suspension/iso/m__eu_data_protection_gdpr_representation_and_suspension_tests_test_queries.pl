% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_queries, [gdpr_representation_and_suspension_profile_keys/1, gdpr_representation_and_suspension_what_if/4, may_act_on_mandate/0, may_not_act_on_mandate/0, may_act_without_mandate/0, may_not_act_without_mandate/0, contact_duty_applies/0, contact_duty_does_not_apply/0, may_suspend_proceedings/0, suspension_not_available/0, may_decline_jurisdiction/0, declining_jurisdiction_not_available/0]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_kernel, [gdpr_representation_and_suspension_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_representation_and_suspension_profile_keys(ProfileKeys),
    ProfileKeys == [body_is_not_for_profit, body_properly_constituted_under_member_state_law, body_statutory_objectives_in_public_interest, body_active_in_protection_of_data_subjects_rights_and_freedoms, data_subject_mandated_the_body, member_state_law_provides_for_mandated_compensation_claims, member_state_law_provides_for_the_action_without_mandate, body_considers_data_subject_rights_infringed_by_processing, court_is_competent_court, court_has_information_on_proceedings_pending_in_another_member_state, other_proceedings_pending_in_court_of_another_member_state, other_proceedings_concern_same_controller_or_processor, other_proceedings_concern_same_subject_matter, court_is_court_first_seized, other_proceedings_pending_at_first_instance, party_applied_for_court_to_decline_jurisdiction, court_first_seized_has_jurisdiction_over_the_actions, law_of_court_first_seized_permits_consolidation].
test(the_reexported_input_check_answers_once) :-
    findall(Problems, gdpr_representation_and_suspension_input_problems([attribute(gamma, true)], Problems), Answers),
    Answers == [[unknown_key(gamma)]].
test(what_if_the_body_was_mandated) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_no_mandate, Profile),
    findall(Status, gdpr_representation_and_suspension_what_if(mandated_representation(Profile, lodge_complaint_under_article_77), data_subject_mandated_the_body, true, Status), Statuses),
    Statuses == [may_act_on_mandate].
test(what_if_the_same_controller) :-
    gdpr_representation_and_suspension_profile_for(contact_other_controller, Profile),
    gdpr_representation_and_suspension_what_if(court_contact_duty(Profile), other_proceedings_concern_same_controller_or_processor, true, contact_duty_applies).
test(what_if_the_subject_matter_is_judged_the_same) :-
    gdpr_representation_and_suspension_profile_for(contact_subject_matter_unsure, Profile),
    gdpr_representation_and_suspension_what_if(court_contact_duty(Profile), other_proceedings_concern_same_subject_matter, true, contact_duty_applies).
test(what_if_replaces_a_duplicated_key_once) :-
    gdpr_representation_and_suspension_profile_for(input_duplicate_key, Profile),
    gdpr_representation_and_suspension_what_if(court_contact_duty(Profile), court_is_competent_court, true, indeterminate([court_has_information_on_proceedings_pending_in_another_member_state])).
test(what_if_the_compensation_law_is_attested_names_the_missing_key) :-
    gdpr_representation_and_suspension_profile_for(mandate_compensation_law_absent, Profile),
    gdpr_representation_and_suspension_what_if(mandated_representation(Profile, receive_compensation_under_article_82), member_state_law_provides_for_mandated_compensation_claims, attested(true, attestation(host, moment, reason, none)), indeterminate([body_is_not_for_profit])).
test(what_if_the_court_was_seized_first) :-
    gdpr_representation_and_suspension_profile_for(suspension_later_court, Profile),
    gdpr_representation_and_suspension_what_if(court_suspension_option(Profile), court_is_court_first_seized, true, suspension_not_available).
test(what_if_a_party_applied) :-
    gdpr_representation_and_suspension_profile_for(declining_no_application, Profile),
    gdpr_representation_and_suspension_what_if(court_declining_jurisdiction_option(Profile), party_applied_for_court_to_decline_jurisdiction, true, may_decline_jurisdiction).
test(what_if_compensation_without_mandate_stays_closed) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_compensation, Profile),
    gdpr_representation_and_suspension_what_if(representation_without_mandate(Profile, receive_compensation_under_article_82), body_is_not_for_profit, true, may_not_act_without_mandate).
test(what_if_a_wrong_value_is_an_input_problem) :-
    gdpr_representation_and_suspension_profile_for(contact_information_only, Profile),
    gdpr_representation_and_suspension_what_if(court_contact_duty(Profile), court_is_competent_court, unsure, input_problems([wrong_type(court_is_competent_court)])).
test(the_result_atoms_are_served) :-
    may_act_on_mandate,
    may_not_act_on_mandate,
    may_act_without_mandate,
    may_not_act_without_mandate,
    contact_duty_applies,
    contact_duty_does_not_apply,
    may_suspend_proceedings,
    suspension_not_available,
    may_decline_jurisdiction,
    declining_jurisdiction_not_available.
test(the_result_constructors_build_terms) :-
    Review = needs_legal_review(open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_2)), [inputs_relied_on([other_proceedings_concern_same_subject_matter - unsure])]),
    Review = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == other_proceedings_concern_same_subject_matter,
    Citation == cite(eu_reg_2016_679_art_81_2),
    Pairs == [other_proceedings_concern_same_subject_matter - unsure],
    Referral = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(court_first_seized_jurisdiction_statement)), [resolution(cite(court_first_seized_jurisdiction_statement), not_attempted), inputs_relied_on([court_first_seized_has_jurisdiction_over_the_actions - absent])]),
    Referral = needs_legal_review(cross_reference_unresolved(_, Target), [resolution(Target, Resolved), _]),
    Resolved == not_attempted,
    Basis = outside_fact(law_of_court_first_seized_permits_consolidation, attested(true, attestation(host, moment, reason, document(upload, digest)))),
    Basis = outside_fact(_, attested(Value, attestation(_, _, _, Evidence))),
    Value == true,
    Evidence == document(upload, digest),
    Problems = input_problems([unknown_key(gamma), wrong_type(profile), duplicate_key(court_is_competent_court)]),
    functor(Problems, input_problems, 1),
    Missing = indeterminate([body_is_not_for_profit]),
    functor(Missing, indeterminate, 1),
    Location = url(location, retrieved),
    functor(Location, url, 2).

test(what_if_keeps_the_answer_negative_when_the_flip_does_not_matter, fail) :-
    gdpr_representation_and_suspension_profile_for(declining_no_application, Profile),
    gdpr_representation_and_suspension_what_if(court_declining_jurisdiction_option(Profile), court_is_competent_court, true, may_decline_jurisdiction).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_answers_once, what_if_the_body_was_mandated, what_if_the_same_controller, what_if_the_subject_matter_is_judged_the_same, what_if_replaces_a_duplicated_key_once, what_if_the_compensation_law_is_attested_names_the_missing_key, what_if_the_court_was_seized_first, what_if_a_party_applied, what_if_compensation_without_mandate_stays_closed, what_if_a_wrong_value_is_an_input_problem, the_result_atoms_are_served, the_result_constructors_build_terms]).
cp_test_fail_names([what_if_keeps_the_answer_negative_when_the_flip_does_not_matter]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
