% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2, decide_processor_contract_status/2, processor_contract_status_status/2, contract_checklist/2, contract_missing_stipulations/2, processor_contract_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_subject/1, gdpr_processor_contract_profile_for/2]).

base_citations([cite(eu_reg_2016_679_art_28_3), cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_1), cite(eu_reg_2016_679_art_28_3_f), cite(eu_reg_2016_679_art_28_3_e), cite(eu_reg_2016_679_art_28_3_d), cite(eu_reg_2016_679_art_28_3_b), cite(eu_reg_2016_679_art_28_3_g), cite(eu_reg_2016_679_art_28_3_h), cite(eu_reg_2016_679_art_28_3_second_subpara), cite(eu_reg_2016_679_art_28_3_a), cite(eu_reg_2016_679_art_28_3_c), cite(eu_reg_2016_679_art_28_2)]).

engaged_citations(Citations) :-
    base_citations(BaseCitations),
    append(BaseCitations, [cite(eu_reg_2016_679_art_28_4)], Citations).

general_written_citations([cite(eu_reg_2016_679_art_28_3), cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_2), cite(eu_reg_2016_679_art_28_1), cite(eu_reg_2016_679_art_28_3_f), cite(eu_reg_2016_679_art_28_3_e), cite(eu_reg_2016_679_art_28_3_d), cite(eu_reg_2016_679_art_28_3_b), cite(eu_reg_2016_679_art_28_3_g), cite(eu_reg_2016_679_art_28_3_h), cite(eu_reg_2016_679_art_28_3_second_subpara), cite(eu_reg_2016_679_art_28_3_a), cite(eu_reg_2016_679_art_28_3_c), cite(eu_reg_2016_679_art_28_4)]).

expected_verdict(eligible_no_subprocessor, processor_contract_verdict(eligible, [], Citations)) :-
    base_citations(Citations).
expected_verdict(ineligible_missing_audit_rights, processor_contract_verdict(ineligible, [stipulates_information_and_audit_rights], [cite(eu_reg_2016_679_art_28_3_h)])).
expected_verdict(ineligible_missing_audit_and_writing, processor_contract_verdict(ineligible, [contract_in_writing, stipulates_information_and_audit_rights], [cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_3_h)])).
expected_verdict(ineligible_governed_by_third_country_law, processor_contract_verdict(ineligible, [contract_governed_by_union_or_member_state_law], [cite(eu_reg_2016_679_art_28_3)])).
expected_verdict(eligible_specific_written, processor_contract_verdict(eligible, [], Citations)) :-
    engaged_citations(Citations).
expected_verdict(ineligible_authorisation_after_engagement, processor_contract_verdict(ineligible, [subprocessor_authorisation_given_before_engagement], [cite(eu_reg_2016_679_art_28_2)])).
expected_verdict(eligible_general_written, processor_contract_verdict(eligible, [], Citations)) :-
    general_written_citations(Citations).
expected_verdict(ineligible_no_opportunity_to_object, processor_contract_verdict(ineligible, [controller_given_opportunity_to_object], [cite(eu_reg_2016_679_art_28_2)])).
expected_verdict(ineligible_no_authorisation, processor_contract_verdict(ineligible, [subprocessor_authorisation], [cite(eu_reg_2016_679_art_28_2)])).
expected_verdict(not_applicable_not_on_behalf, processor_contract_verdict(not_applicable, [], [cite(eu_reg_2016_679_art_4_8)])).
expected_verdict(indeterminate_absent_role_gate, processor_contract_verdict(indeterminate([processing_on_behalf_of_controller]), [], [])).
expected_verdict(referred_role_unsure, processor_contract_verdict(needs_legal_review(open_textured(processing_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), [inputs_relied_on([processing_on_behalf_of_controller - unsure, standard_clauses_adopted - absent])]), [], [])).
expected_verdict(referred_processor_became_controller, processor_contract_verdict(needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), [inputs_relied_on([processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - true, standard_clauses_adopted - absent])]), [], [])).
expected_verdict(indeterminate_missing_duration, processor_contract_verdict(indeterminate([contract_sets_out_duration]), [], [])).
expected_verdict(referred_unsure_binding, processor_contract_verdict(needs_legal_review(open_textured(contract_binding_on_processor, cite(eu_reg_2016_679_art_28_3)), [inputs_relied_on([contract_binding_on_processor - unsure, contract_governed_by_union_or_member_state_law - true, processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - false, processor_provides_sufficient_guarantees - true, standard_clauses_adopted - absent])]), [], [])).
expected_verdict(eligible_article_29_true, processor_contract_verdict(eligible, [], Citations)) :-
    base_citations(Citations).
expected_verdict(eligible_article_29_law_requires, processor_contract_verdict(eligible, [], Citations)) :-
    base_citations(Citations).
expected_verdict(ineligible_article_29_law_does_not_require, processor_contract_verdict(ineligible, [processing_only_on_controller_instructions], [cite(eu_reg_2016_679_art_29)])).
expected_verdict(referred_article_29_law_absent, processor_contract_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), [resolution(cite(eu_reg_2016_679_art_29), not_attempted), inputs_relied_on([contract_binding_on_processor - true, contract_governed_by_union_or_member_state_law - true, processing_on_behalf_of_controller - true, processing_required_by_union_or_member_state_law - absent, processor_determines_purposes_and_means - false, processor_provides_sufficient_guarantees - true, standard_clauses_adopted - absent])]), [], [])).
expected_verdict(eligible_with_standard_clauses, processor_contract_verdict(eligible, [], Citations)) :-
    base_citations(Citations).
expected_verdict(input_problems_duplicate_and_unknown, processor_contract_verdict(input_problems([duplicate_key(contract_in_writing), unknown_key(colour)]), [], [])).

subject_gives_expected_verdict(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    expected_verdict(Subject, Expected),
    findall(Verdict, decide_processor_contract(Profile, Verdict), Verdicts),
    Verdicts == [Expected].

all_subjects(Subjects) :-
    findall(Subject, gdpr_processor_contract_subject(Subject), Subjects).

subject_items(Subject, Items) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    contract_checklist(Profile, Items).

item_is_met(checklist_item(_, cite(_), met)).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(Status, processor_contract_status_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    decide_processor_contract_status(Profile, processor_contract_status_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(every_subject_gives_its_expected_verdict_once) :-
    all_subjects(Subjects),
    maplist(subject_gives_expected_verdict, Subjects).
test(every_subject_has_an_expected_verdict) :-
    all_subjects(Subjects),
    length(Subjects, SubjectCount),
    findall(Subject, (member(Subject, Subjects), expected_verdict(Subject, _)), Covered),
    length(Covered, SubjectCount).
test(the_complete_contract_checklist_has_twenty_one_met_items) :-
    subject_items(eligible_no_subprocessor, Items),
    length(Items, 21),
    maplist(item_is_met, Items).
test(specific_written_reads_six_more_limbs) :-
    subject_items(eligible_specific_written, Items),
    length(Items, 27).
test(general_written_reads_eight_more_limbs) :-
    subject_items(eligible_general_written, Items),
    length(Items, 29).
test(an_absent_content_key_is_open_by_absence) :-
    subject_items(indeterminate_missing_duration, Items),
    member(checklist_item(contract_sets_out_duration, cite(eu_reg_2016_679_art_28_3), open_by_absence), Items).
test(an_unsure_judgement_is_open_by_judgement) :-
    subject_items(referred_unsure_binding, Items),
    member(checklist_item(contract_binding_on_processor, cite(eu_reg_2016_679_art_28_3), open_by_judgement), Items).
test(the_checklist_is_independent_of_the_role_gates) :-
    subject_items(eligible_no_subprocessor, BaselineItems),
    subject_items(not_applicable_not_on_behalf, OutOfScopeItems),
    subject_items(referred_processor_became_controller, ControllerItems),
    OutOfScopeItems == BaselineItems,
    ControllerItems == BaselineItems.
test(the_checklist_never_lists_article_29) :-
    subject_items(eligible_no_subprocessor, BaselineItems),
    subject_items(ineligible_article_29_law_does_not_require, ConductItems),
    subject_items(referred_article_29_law_absent, AbsentLawItems),
    ConductItems == BaselineItems,
    AbsentLawItems == BaselineItems.
test(absent_standard_clauses_are_recorded_as_absent) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(OutsideFacts, processor_contract_outside_facts(Profile, OutsideFacts), Answers),
    Answers == [[outside_fact(standard_clauses_adopted, absent)]].
test(attested_standard_clauses_are_recorded_as_given) :-
    gdpr_processor_contract_profile_for(eligible_with_standard_clauses, Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, attested(true, attestation(host, moment, reason, none)))]).
test(the_article_29_law_fact_is_never_an_outside_fact_item) :-
    gdpr_processor_contract_profile_for(eligible_article_29_law_requires, Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, absent)]).
test(missing_lists_every_unmet_limb) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_and_writing, Profile),
    findall(Missing, contract_missing_stipulations(Profile, Missing), Answers),
    Answers == [[contract_in_writing, stipulates_information_and_audit_rights]].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, every_subject_gives_its_expected_verdict_once, every_subject_has_an_expected_verdict, the_complete_contract_checklist_has_twenty_one_met_items, specific_written_reads_six_more_limbs, general_written_reads_eight_more_limbs, an_absent_content_key_is_open_by_absence, an_unsure_judgement_is_open_by_judgement, the_checklist_is_independent_of_the_role_gates, the_checklist_never_lists_article_29, absent_standard_clauses_are_recorded_as_absent, attested_standard_clauses_are_recorded_as_given, the_article_29_law_fact_is_never_an_outside_fact_item, missing_lists_every_unmet_limb]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
