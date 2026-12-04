% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(formalize_lib, [profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_permitted/2, transfer_verdict/3, transfer_requirement/4, transfer_checklist/2, transfer_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [transfer_basis/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_subject/1, gdpr_chapter_v_transfers_profile_for/2]).

all_subjects(SubjectSet) :-
    findall(Subject, gdpr_chapter_v_transfers_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    gdpr_chapter_v_transfers_subject(Subject),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, _Verdict).

single_answer_everywhere(Profile) :-
    findall(Verdict, decide_transfer(Profile, Verdict), Verdicts),
    length(Verdicts, 1),
    findall(Permitted, transfer_permitted(Profile, Permitted), PermittedAnswers),
    length(PermittedAnswers, 1),
    findall(Basis, transfer_basis(Profile, Basis), Bases),
    length(Bases, 1),
    findall(Verdict - Basis, transfer_verdict(Profile, Verdict, Basis), VerdictAnswers),
    length(VerdictAnswers, 1),
    findall(Requirement - Verdict - Basis, transfer_requirement(Profile, Requirement, Verdict, Basis), RequirementAnswers),
    length(RequirementAnswers, 1),
    findall(Items, transfer_checklist(Profile, Items), ChecklistAnswers),
    length(ChecklistAnswers, 1),
    findall(OutsideFacts, transfer_outside_facts(Profile, OutsideFacts), OutsideAnswers),
    length(OutsideAnswers, 1).

subject_is_deterministic(Subject) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    single_answer_everywhere(Profile).

permitted_projection(eligible, true).
permitted_projection(ineligible, false).
permitted_projection(indeterminate(MissingKeys), indeterminate(MissingKeys)).
permitted_projection(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
permitted_projection(input_problems(Problems), input_problems(Problems)).

checklist_projection(eligible, Basis, [Basis]).
checklist_projection(ineligible, _, []).
checklist_projection(indeterminate(_), _, []).
checklist_projection(needs_legal_review(_, _), _, []).
checklist_projection(input_problems(_), _, []).

basis_projection(eligible, Basis) :-
    member(Basis, [art45_adequacy, art46_safeguards, art49_derogation]).
basis_projection(ineligible, none).
basis_projection(indeterminate(_), none).
basis_projection(needs_legal_review(_, _), none).
basis_projection(input_problems(_), none).

answers_agree(Subject) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, Verdict),
    transfer_basis(Profile, Basis),
    basis_projection(Verdict, Basis),
    transfer_verdict(Profile, Verdict, Basis),
    transfer_requirement(Profile, _Requirement, Verdict, Basis),
    transfer_permitted(Profile, Permitted),
    permitted_projection(Verdict, Permitted),
    transfer_checklist(Profile, Items),
    checklist_projection(Verdict, Basis, Items).

allowed_citation(eu_reg_2016_679_art_45).
allowed_citation(eu_reg_2016_679_art_45_3).
allowed_citation(eu_reg_2016_679_art_46).
allowed_citation(eu_reg_2016_679_art_49_1_b).
allowed_citation(eu_reg_2016_679_art_49_1_c).
allowed_citation(eu_reg_2016_679_art_49_1_d).
allowed_citation(eu_reg_2016_679_art_49_1_e).
allowed_citation(eu_reg_2016_679_art_49_1_f).
allowed_citation(eu_reg_2016_679_art_49_1_second_subpara).

verdict_in_vocabulary(eligible).
verdict_in_vocabulary(ineligible).
verdict_in_vocabulary(indeterminate([Key|Keys])) :-
    atom(Key),
    maplist(atom, Keys).
verdict_in_vocabulary(needs_legal_review(open_textured(Input, cite(Citation)), [inputs_relied_on(Pairs)])) :-
    atom(Input),
    allowed_citation(Citation),
    clausal_is_list(Pairs).
verdict_in_vocabulary(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on(Pairs)])) :-
    clausal_is_list(Pairs).
verdict_in_vocabulary(input_problems([Problem|Problems])) :-
    nonvar(Problem),
    clausal_is_list(Problems).

subject_in_vocabulary(Subject) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, Verdict),
    verdict_in_vocabulary(Verdict).

inert_record(transfer_is_onward_transfer, attested(true, attestation(property_host, property_time, property_reason, none))).
inert_record(third_country_judgment_or_decision_requires_transfer, attested(true, attestation(property_host, property_time, property_reason, none))).
inert_record(international_agreement_basis_for_judgment_or_decision, attested(true, attestation(property_host, property_time, property_reason, none))).
inert_record(binding_corporate_rules_approved, attested(false, attestation(property_host, property_time, property_reason, none))).

subject_lacks(Key, Subject) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    profile_lacks(Profile, Key).

record_is_inert(Key, Subject) :-
    inert_record(Key, Value),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    profile_lacks(Profile, Key),
    decide_transfer(Profile, Verdict),
    append(Profile, [attribute(Key, Value)], Recorded),
    decide_transfer(Recorded, Verdict).

inert_for_every_lacking_subject(Key) :-
    findall(Subject, subject_lacks(Key, Subject), Lacking),
    sort(Lacking, LackingSet),
    findall(Subject, record_is_inert(Key, Subject), Inert),
    sort(Inert, LackingSet).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_answers_once_on_every_query) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_is_deterministic(Subject), Deterministic),
    sort(Deterministic, SubjectSet).
test(determinism_on_malformed_inputs) :-
    single_answer_everywhere(_),
    single_answer_everywhere([foo]),
    single_answer_everywhere([attribute(safeguard_in_place, true)|_]),
    single_answer_everywhere([attribute(colour, red)]),
    single_answer_everywhere([attribute(safeguard_in_place, true), attribute(safeguard_in_place, false)]),
    single_answer_everywhere([]).
test(projections_agree_with_the_main_verdict) :-
    all_subjects(SubjectSet),
    findall(Subject, answers_agree(Subject), Agreeing),
    sort(Agreeing, SubjectSet).
test(every_verdict_is_in_the_order_vocabulary) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_in_vocabulary(Subject), InVocabulary),
    sort(InVocabulary, SubjectSet).
test(the_onward_transfer_record_changes_no_answer) :-
    inert_for_every_lacking_subject(transfer_is_onward_transfer).
test(the_third_country_judgment_record_changes_no_answer) :-
    inert_for_every_lacking_subject(third_country_judgment_or_decision_requires_transfer).
test(the_international_agreement_record_changes_no_answer) :-
    inert_for_every_lacking_subject(international_agreement_basis_for_judgment_or_decision).
test(an_attested_false_approval_changes_no_answer) :-
    inert_for_every_lacking_subject(binding_corporate_rules_approved).
test(keys_stage_one_does_not_read_change_nothing) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    append(Profile, [attribute(contract_necessity, unsure), attribute(register_public_by_law, false), attribute(derogation_claimed, art49_1_g)], Extended),
    findall(Verdict - Basis, transfer_verdict(Extended, Verdict, Basis), Answers),
    Answers == [eligible - art45_adequacy].
test(the_recorded_fixture_matches_its_unrecorded_twin) :-
    gdpr_chapter_v_transfers_profile_for(recorded_facts_change_nothing, Recorded),
    gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_false_no_claim, Plain),
    decide_transfer(Recorded, Verdict),
    decide_transfer(Plain, PlainVerdict),
    Verdict == PlainVerdict.

test(the_bare_atom_indeterminate_is_never_given, fail) :-
    gdpr_chapter_v_transfers_subject(Subject),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, indeterminate).
test(an_empty_missing_key_list_is_never_given, fail) :-
    gdpr_chapter_v_transfers_subject(Subject),
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, indeterminate([])).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_answers_once_on_every_query, determinism_on_malformed_inputs, projections_agree_with_the_main_verdict, every_verdict_is_in_the_order_vocabulary, the_onward_transfer_record_changes_no_answer, the_third_country_judgment_record_changes_no_answer, the_international_agreement_record_changes_no_answer, an_attested_false_approval_changes_no_answer, keys_stage_one_does_not_read_change_nothing, the_recorded_fixture_matches_its_unrecorded_twin]).
cp_test_fail_names([the_bare_atom_indeterminate_is_never_given, an_empty_missing_key_list_is_never_given]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
