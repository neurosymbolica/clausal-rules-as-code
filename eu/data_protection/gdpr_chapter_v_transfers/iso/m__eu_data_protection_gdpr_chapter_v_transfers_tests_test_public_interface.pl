% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_permitted/2, transfer_verdict/3, transfer_checklist/2, transfer_requirement/4, transfer_requirement_ids/1, transfer_outside_facts/2, transfer_status/2, transfer_decision_resolvable/1, transfer_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [transfer_basis/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_subject/1, gdpr_chapter_v_transfers_profile_for/2, gdpr_chapter_v_transfers_assess/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_queries, [provenance/2, url/2]).

expected(adequacy_attested_true, art45_adequacy, eligible, art45_adequacy).
expected(adequacy_false_safeguard_false_no_claim, art49_derogation, ineligible, none).
expected(binding_corporate_rules_over_false_safeguard, art46_safeguards, eligible, art46_safeguards).
expected(binding_corporate_rules_false_inert, art49_derogation, ineligible, none).
expected(binding_corporate_rules_adequacy_absent_safeguard_unsure, art46_safeguards, eligible, art46_safeguards).
expected(adequacy_absent_safeguard_absent, art46_safeguards, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([adequacy_decision_in_force - absent])]), none).
expected(safeguard_true_adequacy_absent, art46_safeguards, eligible, art46_safeguards).
expected(adequacy_absent_safeguard_false_claim_a, art46_safeguards, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([derogation_claimed - art49_1_a, adequacy_decision_in_force - absent, safeguard_in_place - false])]), none).
expected(adequacy_false_safeguard_true, art46_safeguards, eligible, art46_safeguards).
expected(adequacy_false_safeguard_absent, art46_safeguards, indeterminate([safeguard_in_place]), none).
expected(safeguard_unsure_claim_b_contract_absent, art46_safeguards, indeterminate([contract_necessity]), none).
expected(safeguard_unsure_claim_b_contract_true, art46_safeguards, needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), [inputs_relied_on([derogation_claimed - art49_1_b, safeguard_in_place - unsure])]), none).
expected(consent_made_out, art49_derogation, eligible, art49_derogation).
expected(consent_public_powers, art49_derogation, ineligible, none).
expected(consent_not_obtained, art49_derogation, ineligible, none).
expected(contract_made_out, art49_derogation, eligible, art49_derogation).
expected(contract_public_powers, art49_derogation, ineligible, none).
expected(data_subject_interest_contract_made_out, art49_derogation, eligible, art49_derogation).
expected(data_subject_interest_contract_public_powers, art49_derogation, ineligible, none).
expected(public_interest_public_powers, art49_derogation, eligible, art49_derogation).
expected(public_interest_not_important, art49_derogation, ineligible, none).
expected(legal_claims_necessary, art49_derogation, eligible, art49_derogation).
expected(legal_claims_unsure, art49_derogation, needs_legal_review(open_textured(legal_claims_necessity, cite(eu_reg_2016_679_art_49_1_e)), [inputs_relied_on([derogation_claimed - art49_1_e, legal_claims_necessity - unsure])]), none).
expected(vital_interests_made_out, art49_derogation, eligible, art49_derogation).
expected(vital_interests_absent, art49_derogation, indeterminate([vital_interests_necessity]), none).
expected(register_requester_absent, art49_derogation, eligible, art49_derogation).
expected(register_requester_false, art49_derogation, ineligible, none).
expected(register_flags_absent, art49_derogation, indeterminate([register_public_by_law, register_not_entire]), none).
expected(second_subparagraph_made_out, art49_derogation, eligible, art49_derogation).
expected(second_subparagraph_point_met, art49_derogation, ineligible, none).
expected(second_subparagraph_contract_unsure, art49_derogation, needs_legal_review(open_textured(contract_necessity, cite(eu_reg_2016_679_art_49_1_b)), [inputs_relied_on([derogation_claimed - art49_1_second_subpara, contract_necessity - unsure, data_subject_interest_contract_necessity - false, important_public_interest - false, legal_claims_necessity - false, vital_interests_necessity - false, legitimate_interests_derogation - true])]), none).
expected(well_formed_counterpart, art46_safeguards, eligible, art46_safeguards).
expected(malformed_profile, none, input_problems([duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)]), none).
expected(onward_and_article_48_recorded, art45_adequacy, eligible, art45_adequacy).
expected(recorded_facts_change_nothing, art49_derogation, ineligible, none).

near_miss(adequacy_attested_true, adequacy_false_safeguard_false_no_claim).
near_miss(binding_corporate_rules_over_false_safeguard, binding_corporate_rules_false_inert).
near_miss(binding_corporate_rules_adequacy_absent_safeguard_unsure, adequacy_absent_safeguard_absent).
near_miss(safeguard_true_adequacy_absent, adequacy_absent_safeguard_false_claim_a).
near_miss(adequacy_false_safeguard_true, adequacy_false_safeguard_absent).
near_miss(contract_made_out, safeguard_unsure_claim_b_contract_true).
near_miss(consent_made_out, consent_public_powers).
near_miss(consent_made_out, consent_not_obtained).
near_miss(contract_made_out, contract_public_powers).
near_miss(data_subject_interest_contract_made_out, data_subject_interest_contract_public_powers).
near_miss(public_interest_public_powers, public_interest_not_important).
near_miss(legal_claims_necessary, legal_claims_unsure).
near_miss(vital_interests_made_out, vital_interests_absent).
near_miss(register_requester_absent, register_requester_false).
near_miss(register_requester_absent, register_flags_absent).
near_miss(second_subparagraph_made_out, second_subparagraph_point_met).
near_miss(second_subparagraph_made_out, second_subparagraph_contract_unsure).
near_miss(well_formed_counterpart, malformed_profile).
near_miss(onward_and_article_48_recorded, recorded_facts_change_nothing).

expected_permitted(eligible, true).
expected_permitted(ineligible, false).
expected_permitted(indeterminate(MissingKeys), indeterminate(MissingKeys)).
expected_permitted(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
expected_permitted(input_problems(Problems), input_problems(Problems)).

expected_checklist(eligible, Basis, [Basis]).
expected_checklist(ineligible, _, []).
expected_checklist(indeterminate(_), _, []).
expected_checklist(needs_legal_review(_, _), _, []).
expected_checklist(input_problems(_), _, []).

all_subjects(Subjects) :-
    findall(Subject, gdpr_chapter_v_transfers_subject(Subject), Subjects).

subject_answers_as_expected(Subject) :-
    expected(Subject, Requirement, Verdict, Basis),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    findall(Found, decide_transfer(Profile, Found), Verdicts),
    Verdicts == [Verdict],
    findall(FoundStatus, transfer_status(Profile, FoundStatus), Statuses),
    Statuses == [Verdict],
    findall(FoundVerdict - FoundBasis, transfer_verdict(Profile, FoundVerdict, FoundBasis), VerdictBases),
    VerdictBases == [Verdict - Basis],
    findall(FoundBasis, transfer_basis(Profile, FoundBasis), Bases),
    Bases == [Basis],
    findall(FoundRequirement - FoundVerdict - FoundBasis, transfer_requirement(Profile, FoundRequirement, FoundVerdict, FoundBasis), Requirements),
    Requirements == [Requirement - Verdict - Basis],
    expected_permitted(Verdict, Permitted),
    findall(FoundPermitted, transfer_permitted(Profile, FoundPermitted), Permissions),
    Permissions == [Permitted],
    expected_checklist(Verdict, Basis, Items),
    findall(FoundItems, transfer_checklist(Profile, FoundItems), Checklists),
    Checklists == [Items],
    findall(FoundAssessment, gdpr_chapter_v_transfers_assess(Subject, FoundAssessment), Assessments),
    Assessments == [Verdict],
    findall(FoundFacts, transfer_outside_facts(Profile, FoundFacts), OutsideFactLists),
    length(OutsideFactLists, 1),
    transfer_decision_resolvable(Profile).

near_miss_holds(Positive - Control) :-
    gdpr_chapter_v_transfers_profile_for(Positive, PositiveProfile),
    findall(Found, decide_transfer(PositiveProfile, Found), PositiveVerdicts),
    PositiveVerdicts == [eligible],
    expected(Control, _, ControlVerdict, none),
    dif(ControlVerdict, eligible),
    gdpr_chapter_v_transfers_profile_for(Control, ControlProfile),
    findall(Found, decide_transfer(ControlProfile, Found), ControlVerdicts),
    ControlVerdicts == [ControlVerdict].

eligible_subject_has_a_checklist(Subject) :-
    expected(Subject, _, eligible, Basis),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    transfer_checklist(Profile, [Basis]),
    transfer_status_values(StatusValues),
    member(eligible, StatusValues).

test(every_subject_is_registered_once_with_one_profile_and_one_expectation) :-
    all_subjects(Subjects),
    sort(Subjects, Distinct),
    length(Subjects, Count),
    length(Distinct, Count),
    findall(Subject - Profile, (member(Subject, Subjects), gdpr_chapter_v_transfers_profile_for(Subject, Profile)), Profiles),
    length(Profiles, Count),
    findall(Subject, (member(Subject, Subjects), expected(Subject, _, _, _)), Expectations),
    length(Expectations, Count).
test(every_fixture_subject_resolves_to_its_expected_answers) :-
    all_subjects(Subjects),
    Subjects = [_|_],
    maplist(subject_answers_as_expected, Subjects).
test(every_near_miss_control_gets_a_non_eligible_answer) :-
    findall(Positive - Control, near_miss(Positive, Control), Pairs),
    Pairs = [_|_],
    maplist(near_miss_holds, Pairs).
test(every_eligible_subject_has_a_non_empty_checklist) :-
    findall(Subject, expected(Subject, _, eligible, _), Subjects),
    Subjects = [_|_],
    maplist(eligible_subject_has_a_checklist, Subjects).
test(adequacy_attested_true_is_eligible_on_article_45) :-
    gdpr_chapter_v_transfers_assess(adequacy_attested_true, eligible),
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    transfer_basis(Profile, art45_adequacy),
    transfer_permitted(Profile, true).
test(no_claim_is_ineligible) :-
    gdpr_chapter_v_transfers_assess(adequacy_false_safeguard_false_no_claim, ineligible),
    gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_false_no_claim, Profile),
    transfer_permitted(Profile, false),
    transfer_checklist(Profile, []).
test(binding_corporate_rules_win_over_a_false_safeguard) :-
    gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_over_false_safeguard, Profile),
    transfer_verdict(Profile, eligible, art46_safeguards).
test(absent_adequacy_refers_before_naming_the_safeguard) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_absent_safeguard_absent, Profile),
    transfer_requirement(Profile, art46_safeguards, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([adequacy_decision_in_force - absent])]), none).
test(unsure_safeguard_names_the_missing_derogation_key_first) :-
    gdpr_chapter_v_transfers_assess(safeguard_unsure_claim_b_contract_absent, indeterminate([contract_necessity])).
test(unsure_safeguard_with_a_complete_derogation_is_referred) :-
    gdpr_chapter_v_transfers_assess(safeguard_unsure_claim_b_contract_true, needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), [inputs_relied_on([derogation_claimed - art49_1_b, safeguard_in_place - unsure])])).
test(public_powers_carve_out_points_a_b_c) :-
    gdpr_chapter_v_transfers_assess(consent_public_powers, ineligible),
    gdpr_chapter_v_transfers_assess(contract_public_powers, ineligible),
    gdpr_chapter_v_transfers_assess(data_subject_interest_contract_public_powers, ineligible).
test(public_powers_leave_point_d_available) :-
    gdpr_chapter_v_transfers_assess(public_interest_public_powers, eligible).
test(register_requester_absent_is_not_open) :-
    gdpr_chapter_v_transfers_assess(register_requester_absent, eligible).
test(register_requester_false_defeats_point_g) :-
    gdpr_chapter_v_transfers_assess(register_requester_false, ineligible).
test(second_subparagraph_is_subsidiary_to_a_met_point) :-
    gdpr_chapter_v_transfers_assess(second_subparagraph_point_met, ineligible).
test(second_subparagraph_made_out_is_eligible) :-
    gdpr_chapter_v_transfers_profile_for(second_subparagraph_made_out, Profile),
    transfer_verdict(Profile, eligible, art49_derogation).
test(malformed_profile_lists_its_problems_in_contract_order) :-
    gdpr_chapter_v_transfers_profile_for(malformed_profile, Profile),
    findall(Problems, gdpr_chapter_v_transfers_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)]].
test(malformed_profile_answers_every_query_with_its_problems) :-
    gdpr_chapter_v_transfers_profile_for(malformed_profile, Profile),
    Problems = [duplicate_key(safeguard_in_place), wrong_type(explicit_consent_obtained), unknown_key(transfer_destination)],
    transfer_outside_facts(Profile, input_problems(Problems)),
    transfer_checklist(Profile, []),
    transfer_basis(Profile, none),
    transfer_requirement(Profile, none, input_problems(Problems), none).
test(well_formed_counterpart_has_no_problem) :-
    gdpr_chapter_v_transfers_profile_for(well_formed_counterpart, Profile),
    gdpr_chapter_v_transfers_input_problems(Profile, []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Verdict, decide_transfer(_, Verdict), Verdicts),
    Verdicts == [input_problems([wrong_type(profile)])].
test(a_partial_list_is_not_an_attribute_list) :-
    findall(Verdict, decide_transfer([attribute(safeguard_in_place, true)|_], Verdict), Verdicts),
    Verdicts == [input_problems([wrong_type(profile)])].
test(an_unbound_value_is_a_wrong_type) :-
    findall(Verdict, decide_transfer([attribute(safeguard_in_place, _)], Verdict), Verdicts),
    Verdicts == [input_problems([wrong_type(safeguard_in_place)])].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    findall(Key - Verdict, decide_transfer([attribute(Key, true)], Verdict), Answers),
    Answers = [FoundKey - input_problems([unknown_key(Named)])],
    Named == FoundKey.
test(an_outside_fact_without_its_attestation_is_a_wrong_type) :-
    findall(Verdict, decide_transfer([attribute(adequacy_decision_in_force, true)], Verdict), Verdicts),
    Verdicts == [input_problems([wrong_type(adequacy_decision_in_force)])].
test(outside_facts_copy_the_attested_adequacy) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    findall(Facts, transfer_outside_facts(Profile, Facts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none)))]].
test(outside_facts_record_an_absent_adequacy_on_the_safeguards_basis) :-
    gdpr_chapter_v_transfers_profile_for(safeguard_true_adequacy_absent, Profile),
    findall(Facts, transfer_outside_facts(Profile, Facts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, absent)]].
test(outside_facts_copy_the_binding_corporate_rules_evidence) :-
    gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_over_false_safeguard, Profile),
    findall(Facts, transfer_outside_facts(Profile, Facts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), outside_fact(binding_corporate_rules_approved, attested(true, attestation(fixture_host, fixture_time, fixture_reason, document(fixture_upload, fixture_content_hash))))]].
test(outside_facts_list_present_recorded_facts_in_root_order) :-
    gdpr_chapter_v_transfers_profile_for(onward_and_article_48_recorded, Profile),
    findall(Facts, transfer_outside_facts(Profile, Facts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), outside_fact(transfer_is_onward_transfer, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), outside_fact(third_country_judgment_or_decision_requires_transfer, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), outside_fact(international_agreement_basis_for_judgment_or_decision, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none)))]].
test(recorded_facts_change_no_verdict) :-
    gdpr_chapter_v_transfers_assess(recorded_facts_change_nothing, ineligible),
    gdpr_chapter_v_transfers_assess(adequacy_false_safeguard_false_no_claim, ineligible).
test(url_evidence_is_a_result_constructor) :-
    url('https://commission.europa.eu/adequacy', fixture_time).
test(url_evidence_is_copied_into_the_outside_facts) :-
    Attested = attested(true, attestation(fixture_host, fixture_time, fixture_reason, url('https://commission.europa.eu/adequacy', fixture_time))),
    findall(Facts, transfer_outside_facts([attribute(adequacy_decision_in_force, Attested)], Facts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, Attested)]],
    decide_transfer([attribute(adequacy_decision_in_force, Attested)], eligible).
test(provenance_is_a_result_constructor) :-
    provenance(stage_one, [cite(eu_reg_2016_679_art_45)]).
test(requirement_ids_are_the_cascade_in_order) :-
    findall(Ids, transfer_requirement_ids(Ids), Answers),
    Answers == [[art45_adequacy, art46_safeguards, art49_derogation]].

test(adequacy_attested_true_is_not_ineligible, fail) :-
    gdpr_chapter_v_transfers_assess(adequacy_attested_true, ineligible).
test(no_claim_is_not_eligible, fail) :-
    gdpr_chapter_v_transfers_assess(adequacy_false_safeguard_false_no_claim, eligible).
test(binding_corporate_rules_attested_false_change_nothing, fail) :-
    gdpr_chapter_v_transfers_assess(binding_corporate_rules_false_inert, eligible).
test(absent_adequacy_never_names_the_safeguard_as_missing, fail) :-
    gdpr_chapter_v_transfers_assess(adequacy_absent_safeguard_absent, indeterminate(_)).
test(unsure_safeguard_is_never_eligible, fail) :-
    gdpr_chapter_v_transfers_assess(safeguard_unsure_claim_b_contract_true, eligible).
test(public_powers_do_not_defeat_point_d, fail) :-
    gdpr_chapter_v_transfers_assess(public_interest_public_powers, ineligible).
test(register_requester_false_is_not_eligible, fail) :-
    gdpr_chapter_v_transfers_assess(register_requester_false, eligible).
test(second_subparagraph_with_a_met_point_is_not_eligible, fail) :-
    gdpr_chapter_v_transfers_assess(second_subparagraph_point_met, eligible).
test(malformed_profile_is_never_eligible, fail) :-
    gdpr_chapter_v_transfers_assess(malformed_profile, eligible).
test(recorded_facts_do_not_make_a_transfer_eligible, fail) :-
    gdpr_chapter_v_transfers_assess(recorded_facts_change_nothing, eligible).
test(url_with_an_unbound_address_is_not_supplied, fail) :-
    url(_, fixture_time).
test(provenance_without_a_clause_is_not_a_provenance_item, fail) :-
    provenance(_, [cite(eu_reg_2016_679_art_45)]).

cp_test_names([every_subject_is_registered_once_with_one_profile_and_one_expectation, every_fixture_subject_resolves_to_its_expected_answers, every_near_miss_control_gets_a_non_eligible_answer, every_eligible_subject_has_a_non_empty_checklist, adequacy_attested_true_is_eligible_on_article_45, no_claim_is_ineligible, binding_corporate_rules_win_over_a_false_safeguard, absent_adequacy_refers_before_naming_the_safeguard, unsure_safeguard_names_the_missing_derogation_key_first, unsure_safeguard_with_a_complete_derogation_is_referred, public_powers_carve_out_points_a_b_c, public_powers_leave_point_d_available, register_requester_absent_is_not_open, register_requester_false_defeats_point_g, second_subparagraph_is_subsidiary_to_a_met_point, second_subparagraph_made_out_is_eligible, malformed_profile_lists_its_problems_in_contract_order, malformed_profile_answers_every_query_with_its_problems, well_formed_counterpart_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_value_is_a_wrong_type, an_unbound_key_is_an_unknown_key_as_given, an_outside_fact_without_its_attestation_is_a_wrong_type, outside_facts_copy_the_attested_adequacy, outside_facts_record_an_absent_adequacy_on_the_safeguards_basis, outside_facts_copy_the_binding_corporate_rules_evidence, outside_facts_list_present_recorded_facts_in_root_order, recorded_facts_change_no_verdict, url_evidence_is_a_result_constructor, url_evidence_is_copied_into_the_outside_facts, provenance_is_a_result_constructor, requirement_ids_are_the_cascade_in_order]).
cp_test_fail_names([adequacy_attested_true_is_not_ineligible, no_claim_is_not_eligible, binding_corporate_rules_attested_false_change_nothing, absent_adequacy_never_names_the_safeguard_as_missing, unsure_safeguard_is_never_eligible, public_powers_do_not_defeat_point_d, register_requester_false_is_not_eligible, second_subparagraph_with_a_met_point_is_not_eligible, malformed_profile_is_never_eligible, recorded_facts_do_not_make_a_transfer_eligible, url_with_an_unbound_address_is_not_supplied, provenance_without_a_clause_is_not_a_provenance_item]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
