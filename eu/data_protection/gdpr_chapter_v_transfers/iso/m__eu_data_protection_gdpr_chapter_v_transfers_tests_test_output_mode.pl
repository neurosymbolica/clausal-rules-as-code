% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_status/2, transfer_permitted/2, transfer_verdict/3, transfer_requirement/4, transfer_checklist/2, transfer_requirement_ids/1, transfer_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [transfer_basis/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_subject/1, gdpr_chapter_v_transfers_profile_for/2]).

cross_reference_verdict(Pairs, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on(Pairs)])).

expected_answer(adequacy_attested_true, art45_adequacy, eligible, art45_adequacy).
expected_answer(adequacy_false_safeguard_false_no_claim, art49_derogation, ineligible, none).
expected_answer(binding_corporate_rules_over_false_safeguard, art46_safeguards, eligible, art46_safeguards).
expected_answer(binding_corporate_rules_false_inert, art49_derogation, ineligible, none).
expected_answer(binding_corporate_rules_adequacy_absent_safeguard_unsure, art46_safeguards, eligible, art46_safeguards).
expected_answer(adequacy_absent_safeguard_absent, art46_safeguards, Verdict, none) :-
    cross_reference_verdict([adequacy_decision_in_force - absent], Verdict).
expected_answer(safeguard_true_adequacy_absent, art46_safeguards, eligible, art46_safeguards).
expected_answer(adequacy_absent_safeguard_false_claim_a, art46_safeguards, Verdict, none) :-
    cross_reference_verdict([derogation_claimed - art49_1_a, adequacy_decision_in_force - absent, safeguard_in_place - false], Verdict).
expected_answer(adequacy_false_safeguard_true, art46_safeguards, eligible, art46_safeguards).
expected_answer(adequacy_false_safeguard_absent, art46_safeguards, indeterminate([safeguard_in_place]), none).
expected_answer(safeguard_unsure_claim_b_contract_absent, art46_safeguards, indeterminate([contract_necessity]), none).
expected_answer(safeguard_unsure_claim_b_contract_true, art46_safeguards, needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), [inputs_relied_on([derogation_claimed - art49_1_b, safeguard_in_place - unsure])]), none).
expected_answer(consent_made_out, art49_derogation, eligible, art49_derogation).
expected_answer(consent_public_powers, art49_derogation, ineligible, none).
expected_answer(consent_not_obtained, art49_derogation, ineligible, none).
expected_answer(contract_made_out, art49_derogation, eligible, art49_derogation).
expected_answer(contract_public_powers, art49_derogation, ineligible, none).
expected_answer(data_subject_interest_contract_made_out, art49_derogation, eligible, art49_derogation).
expected_answer(data_subject_interest_contract_public_powers, art49_derogation, ineligible, none).
expected_answer(public_interest_public_powers, art49_derogation, eligible, art49_derogation).
expected_answer(public_interest_not_important, art49_derogation, ineligible, none).
expected_answer(legal_claims_necessary, art49_derogation, eligible, art49_derogation).
expected_answer(legal_claims_unsure, art49_derogation, needs_legal_review(open_textured(legal_claims_necessity, cite(eu_reg_2016_679_art_49_1_e)), [inputs_relied_on([derogation_claimed - art49_1_e, legal_claims_necessity - unsure])]), none).
expected_answer(vital_interests_made_out, art49_derogation, eligible, art49_derogation).
expected_answer(vital_interests_absent, art49_derogation, indeterminate([vital_interests_necessity]), none).
expected_answer(register_requester_absent, art49_derogation, eligible, art49_derogation).
expected_answer(register_requester_false, art49_derogation, ineligible, none).
expected_answer(register_flags_absent, art49_derogation, indeterminate([register_public_by_law, register_not_entire]), none).
expected_answer(second_subparagraph_made_out, art49_derogation, eligible, art49_derogation).
expected_answer(second_subparagraph_point_met, art49_derogation, ineligible, none).
expected_answer(second_subparagraph_contract_unsure, art49_derogation, needs_legal_review(open_textured(contract_necessity, cite(eu_reg_2016_679_art_49_1_b)), [inputs_relied_on([derogation_claimed - art49_1_second_subpara, contract_necessity - unsure, data_subject_interest_contract_necessity - false, important_public_interest - false, legal_claims_necessity - false, vital_interests_necessity - false, legitimate_interests_derogation - true])]), none).
expected_answer(well_formed_counterpart, art46_safeguards, eligible, art46_safeguards).
expected_answer(malformed_profile, none, input_problems([duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)]), none).
expected_answer(onward_and_article_48_recorded, art45_adequacy, eligible, art45_adequacy).
expected_answer(recorded_facts_change_nothing, art49_derogation, ineligible, none).

expected_permitted(eligible, true).
expected_permitted(ineligible, false).
expected_permitted(indeterminate(MissingKeys), indeterminate(MissingKeys)).
expected_permitted(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
expected_permitted(input_problems(Problems), input_problems(Problems)).

expected_items(eligible, Basis, [Basis]).
expected_items(ineligible, _, []).
expected_items(indeterminate(_), _, []).
expected_items(needs_legal_review(_, _), _, []).
expected_items(input_problems(_), _, []).

all_subjects(SubjectSet) :-
    findall(Subject, gdpr_chapter_v_transfers_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

decide_reads_out(Subject) :-
    expected_answer(Subject, _, Verdict, _),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(Answer, decide_transfer(Profile, Answer), Answers),
    Answers == [Verdict].

status_reads_out(Subject) :-
    expected_answer(Subject, _, Verdict, _),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(Answer, transfer_status(Profile, Answer), Answers),
    Answers == [Verdict].

basis_reads_out(Subject) :-
    expected_answer(Subject, _, _, Basis),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(Answer, transfer_basis(Profile, Answer), Answers),
    Answers == [Basis].

verdict_reads_out(Subject) :-
    expected_answer(Subject, _, Verdict, Basis),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(AnswerVerdict - AnswerBasis, transfer_verdict(Profile, AnswerVerdict, AnswerBasis), Answers),
    Answers == [Verdict - Basis].

requirement_reads_out(Subject) :-
    expected_answer(Subject, Requirement, Verdict, Basis),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(AnswerRequirement - AnswerVerdict - AnswerBasis, transfer_requirement(Profile, AnswerRequirement, AnswerVerdict, AnswerBasis), Answers),
    Answers == [Requirement - Verdict - Basis].

permitted_reads_out(Subject) :-
    expected_answer(Subject, _, Verdict, _),
    expected_permitted(Verdict, Permitted),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(Answer, transfer_permitted(Profile, Answer), Answers),
    Answers == [Permitted].

checklist_reads_out(Subject) :-
    expected_answer(Subject, _, Verdict, Basis),
    expected_items(Verdict, Basis, Items),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(Answer, transfer_checklist(Profile, Answer), Answers),
    Answers == [Items].

test(every_subject_has_one_expected_row) :-
    all_subjects(SubjectSet),
    findall(Subject, expected_answer(Subject, _, _, _), Expected),
    clausal_msort(Expected, ExpectedSorted),
    ExpectedSorted == SubjectSet.
test(decide_transfer_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, decide_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(transfer_status_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, status_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(transfer_basis_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, basis_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(transfer_verdict_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, verdict_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(transfer_requirement_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, requirement_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(transfer_permitted_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, permitted_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(transfer_checklist_reads_out_once_per_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, checklist_reads_out(Subject), Matched),
    sort(Matched, SubjectSet).
test(requirement_ids_read_out_in_cascade_order) :-
    findall(RequirementIds, transfer_requirement_ids(RequirementIds), Answers),
    Answers == [[art45_adequacy, art46_safeguards, art49_derogation]].
test(outside_facts_list_present_further_facts_in_root_order) :-
    gdpr_chapter_v_transfers_profile_for(onward_and_article_48_recorded, Profile),
    findall(OutsideFacts, transfer_outside_facts(Profile, OutsideFacts), Answers),
    Answers = [[outside_fact(adequacy_decision_in_force, attested(true, _)), outside_fact(transfer_is_onward_transfer, attested(true, _)), outside_fact(third_country_judgment_or_decision_requires_transfer, attested(true, _)), outside_fact(international_agreement_basis_for_judgment_or_decision, attested(false, _))]].
test(outside_facts_record_an_absent_adequacy_alone) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_absent_safeguard_absent, Profile),
    findall(OutsideFacts, transfer_outside_facts(Profile, OutsideFacts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, absent)]].
test(outside_facts_record_the_binding_corporate_rules_approval) :-
    gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_adequacy_absent_safeguard_unsure, Profile),
    findall(OutsideFacts, transfer_outside_facts(Profile, OutsideFacts), Answers),
    Answers = [[outside_fact(adequacy_decision_in_force, absent), outside_fact(binding_corporate_rules_approved, attested(true, _))]].
test(outside_facts_of_a_malformed_profile_are_its_problems) :-
    gdpr_chapter_v_transfers_profile_for(malformed_profile, Profile),
    findall(OutsideFacts, transfer_outside_facts(Profile, OutsideFacts), Answers),
    Answers == [input_problems([duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)])].

cp_test_names([every_subject_has_one_expected_row, decide_transfer_reads_out_once_per_subject, transfer_status_reads_out_once_per_subject, transfer_basis_reads_out_once_per_subject, transfer_verdict_reads_out_once_per_subject, transfer_requirement_reads_out_once_per_subject, transfer_permitted_reads_out_once_per_subject, transfer_checklist_reads_out_once_per_subject, requirement_ids_read_out_in_cascade_order, outside_facts_list_present_further_facts_in_root_order, outside_facts_record_an_absent_adequacy_alone, outside_facts_record_the_binding_corporate_rules_approval, outside_facts_of_a_malformed_profile_are_its_problems]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
