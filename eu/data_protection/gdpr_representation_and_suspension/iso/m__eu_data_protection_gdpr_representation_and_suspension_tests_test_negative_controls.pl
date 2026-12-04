% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [gdpr_representation_and_suspension_status_values/1, court_contact_duty/3]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_profile_for/2, gdpr_representation_and_suspension_assess/2]).

is_status_atom(Status) :-
    gdpr_representation_and_suspension_status_values(StatusValues),
    memberd_t(Status, StatusValues, true).

test(every_near_miss_atom_is_a_status_atom) :-
    maplist(is_status_atom, [may_act_on_mandate, may_not_act_on_mandate, may_act_without_mandate, may_not_act_without_mandate, contact_duty_applies, contact_duty_does_not_apply, may_suspend_proceedings, suspension_not_available, may_decline_jurisdiction, declining_jurisdiction_not_available]).
test(mandate_route_positive) :-
    gdpr_representation_and_suspension_assess(mandate_complaint_full, gdpr_representation_and_suspension_verdict(may_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])).
test(mandate_route_near_miss_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(mandate_complaint_no_mandate, gdpr_representation_and_suspension_verdict(may_not_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])).
test(compensation_route_positive) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_attested_true, gdpr_representation_and_suspension_verdict(may_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])).
test(compensation_route_near_miss_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_attested_false, gdpr_representation_and_suspension_verdict(may_not_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])).
test(refer_first_route_positive) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_absent, gdpr_representation_and_suspension_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_1), cite(member_state_law_on_mandated_compensation_claims_statement)), [resolution(cite(member_state_law_on_mandated_compensation_claims_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_mandated_compensation_claims - absent])]), [])).
test(missing_key_route_positive) :-
    gdpr_representation_and_suspension_assess(mandate_not_for_profit_missing, gdpr_representation_and_suspension_verdict(indeterminate([body_is_not_for_profit]), [])).
test(open_textured_route_positive) :-
    gdpr_representation_and_suspension_assess(mandate_public_interest_unsure, gdpr_representation_and_suspension_verdict(needs_legal_review(open_textured(body_statutory_objectives_in_public_interest, cite(eu_reg_2016_679_art_80_1)), [inputs_relied_on([body_properly_constituted_under_member_state_law - true, body_statutory_objectives_in_public_interest - unsure, body_active_in_protection_of_data_subjects_rights_and_freedoms - true])]), [])).
test(without_mandate_route_positive) :-
    gdpr_representation_and_suspension_assess(without_mandate_complaint_full, gdpr_representation_and_suspension_verdict(may_act_without_mandate, [cite(eu_reg_2016_679_art_80_2)])).
test(without_mandate_near_miss_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(without_mandate_law_attested_false, gdpr_representation_and_suspension_verdict(may_not_act_without_mandate, [cite(eu_reg_2016_679_art_80_2)])).
test(without_mandate_compensation_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(without_mandate_compensation, gdpr_representation_and_suspension_verdict(may_not_act_without_mandate, [cite(eu_reg_2016_679_art_80_2)])).
test(without_mandate_missing_view_is_named) :-
    gdpr_representation_and_suspension_assess(without_mandate_view_missing, gdpr_representation_and_suspension_verdict(indeterminate([body_considers_data_subject_rights_infringed_by_processing]), [])).
test(without_mandate_absent_law_is_referred) :-
    gdpr_representation_and_suspension_assess(without_mandate_law_absent, gdpr_representation_and_suspension_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_2), cite(member_state_law_on_action_without_mandate_statement)), _), [])).
test(contact_route_positive) :-
    gdpr_representation_and_suspension_assess(contact_information_only, gdpr_representation_and_suspension_verdict(contact_duty_applies, [cite(eu_reg_2016_679_art_81_1)])).
test(contact_route_near_miss_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(contact_other_controller, gdpr_representation_and_suspension_verdict(contact_duty_does_not_apply, [cite(eu_reg_2016_679_art_81_1)])).
test(contact_route_without_information_has_no_duty) :-
    gdpr_representation_and_suspension_profile_for(contact_information_only, Profile),
    Profile = [Competence, _|Rest],
    court_contact_duty([Competence, attribute(court_has_information_on_proceedings_pending_in_another_member_state, false)|Rest], contact_duty_does_not_apply, [cite(eu_reg_2016_679_art_81_1)]).
test(contact_route_unsure_subject_matter_is_referred) :-
    gdpr_representation_and_suspension_assess(contact_subject_matter_unsure, gdpr_representation_and_suspension_verdict(needs_legal_review(open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_1)), [inputs_relied_on([other_proceedings_concern_same_subject_matter - unsure])]), [])).
test(suspension_route_positive) :-
    gdpr_representation_and_suspension_assess(suspension_later_court, gdpr_representation_and_suspension_verdict(may_suspend_proceedings, [cite(eu_reg_2016_679_art_81_2)])).
test(suspension_route_near_miss_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(suspension_court_first_seized, gdpr_representation_and_suspension_verdict(suspension_not_available, [cite(eu_reg_2016_679_art_81_2)])).
test(suspension_route_names_missing_competence) :-
    gdpr_representation_and_suspension_assess(suspension_competence_missing, gdpr_representation_and_suspension_verdict(indeterminate([court_is_competent_court]), [])).
test(declining_route_positive) :-
    gdpr_representation_and_suspension_assess(declining_full_competence_not_read, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, [cite(eu_reg_2016_679_art_81_3)])).
test(declining_route_near_miss_gets_its_refusal) :-
    gdpr_representation_and_suspension_assess(declining_no_application, gdpr_representation_and_suspension_verdict(declining_jurisdiction_not_available, [cite(eu_reg_2016_679_art_81_3)])).
test(declining_route_absent_consolidation_is_referred) :-
    gdpr_representation_and_suspension_assess(declining_consolidation_absent, gdpr_representation_and_suspension_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(consolidation_under_law_of_court_first_seized_statement)), _), [])).
test(input_route_bare_outside_fact) :-
    gdpr_representation_and_suspension_assess(input_bare_outside_fact, gdpr_representation_and_suspension_verdict(input_problems([wrong_type(law_of_court_first_seized_permits_consolidation)]), [])).
test(input_route_duplicate_key) :-
    gdpr_representation_and_suspension_assess(input_duplicate_key, gdpr_representation_and_suspension_verdict(input_problems([duplicate_key(court_is_competent_court)]), [])).
test(input_route_unknown_action) :-
    gdpr_representation_and_suspension_assess(input_unknown_action, gdpr_representation_and_suspension_verdict(input_problems([wrong_type(action)]), [])).

test(mandate_route_near_miss_may_not_act, fail) :-
    gdpr_representation_and_suspension_assess(mandate_complaint_no_mandate, gdpr_representation_and_suspension_verdict(may_act_on_mandate, _)).
test(compensation_route_near_miss_may_not_act, fail) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_attested_false, gdpr_representation_and_suspension_verdict(may_act_on_mandate, _)).
test(refer_first_route_never_names_the_missing_key, fail) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_absent, gdpr_representation_and_suspension_verdict(indeterminate(_), _)).
test(missing_key_route_is_not_referred, fail) :-
    gdpr_representation_and_suspension_assess(mandate_not_for_profit_missing, gdpr_representation_and_suspension_verdict(needs_legal_review(_, _), _)).
test(open_textured_route_is_never_decided_crisply, fail) :-
    gdpr_representation_and_suspension_assess(mandate_public_interest_unsure, gdpr_representation_and_suspension_verdict(may_act_on_mandate, _)).
test(without_mandate_near_miss_may_not_act, fail) :-
    gdpr_representation_and_suspension_assess(without_mandate_law_attested_false, gdpr_representation_and_suspension_verdict(may_act_without_mandate, _)).
test(without_mandate_compensation_may_not_act, fail) :-
    gdpr_representation_and_suspension_assess(without_mandate_compensation, gdpr_representation_and_suspension_verdict(may_act_without_mandate, _)).
test(contact_route_near_miss_has_no_duty, fail) :-
    gdpr_representation_and_suspension_assess(contact_other_controller, gdpr_representation_and_suspension_verdict(contact_duty_applies, _)).
test(suspension_route_near_miss_may_not_suspend, fail) :-
    gdpr_representation_and_suspension_assess(suspension_court_first_seized, gdpr_representation_and_suspension_verdict(may_suspend_proceedings, _)).
test(declining_route_near_miss_may_not_decline, fail) :-
    gdpr_representation_and_suspension_assess(declining_no_application, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, _)).
test(declining_route_absent_consolidation_is_not_decided, fail) :-
    gdpr_representation_and_suspension_assess(declining_consolidation_absent, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, _)).
test(input_route_bare_outside_fact_gets_no_final_answer, fail) :-
    gdpr_representation_and_suspension_assess(input_bare_outside_fact, gdpr_representation_and_suspension_verdict(declining_jurisdiction_not_available, _)).
test(input_route_unknown_action_gets_no_final_answer, fail) :-
    gdpr_representation_and_suspension_assess(input_unknown_action, gdpr_representation_and_suspension_verdict(may_act_on_mandate, _)).

cp_test_names([every_near_miss_atom_is_a_status_atom, mandate_route_positive, mandate_route_near_miss_gets_its_refusal, compensation_route_positive, compensation_route_near_miss_gets_its_refusal, refer_first_route_positive, missing_key_route_positive, open_textured_route_positive, without_mandate_route_positive, without_mandate_near_miss_gets_its_refusal, without_mandate_compensation_gets_its_refusal, without_mandate_missing_view_is_named, without_mandate_absent_law_is_referred, contact_route_positive, contact_route_near_miss_gets_its_refusal, contact_route_without_information_has_no_duty, contact_route_unsure_subject_matter_is_referred, suspension_route_positive, suspension_route_near_miss_gets_its_refusal, suspension_route_names_missing_competence, declining_route_positive, declining_route_near_miss_gets_its_refusal, declining_route_absent_consolidation_is_referred, input_route_bare_outside_fact, input_route_duplicate_key, input_route_unknown_action]).
cp_test_fail_names([mandate_route_near_miss_may_not_act, compensation_route_near_miss_may_not_act, refer_first_route_never_names_the_missing_key, missing_key_route_is_not_referred, open_textured_route_is_never_decided_crisply, without_mandate_near_miss_may_not_act, without_mandate_compensation_may_not_act, contact_route_near_miss_has_no_duty, suspension_route_near_miss_may_not_suspend, declining_route_near_miss_may_not_decline, declining_route_absent_consolidation_is_not_decided, input_route_bare_outside_fact_gets_no_final_answer, input_route_unknown_action_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
