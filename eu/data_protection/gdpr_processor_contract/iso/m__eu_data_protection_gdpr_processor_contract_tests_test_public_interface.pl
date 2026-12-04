% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2, processor_contract_status/2, contract_missing_stipulations/2, contract_checklist/2, processor_contract_outside_facts/2, decide_processor_contract_status/2, processor_contract_status_status/2, processor_contract_status_checklist/2, processor_contract_status_decision_resolvable/1, processor_contract_status_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_kernel, [gdpr_processor_contract_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_queries, [gdpr_processor_contract_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_subject/1, gdpr_processor_contract_profile_for/2, gdpr_processor_contract_assess/2]).

base_citations([cite(eu_reg_2016_679_art_28_3), cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_1), cite(eu_reg_2016_679_art_28_3_f), cite(eu_reg_2016_679_art_28_3_e), cite(eu_reg_2016_679_art_28_3_d), cite(eu_reg_2016_679_art_28_3_b), cite(eu_reg_2016_679_art_28_3_g), cite(eu_reg_2016_679_art_28_3_h), cite(eu_reg_2016_679_art_28_3_second_subpara), cite(eu_reg_2016_679_art_28_3_a), cite(eu_reg_2016_679_art_28_3_c), cite(eu_reg_2016_679_art_28_2)]).

general_written_citations([cite(eu_reg_2016_679_art_28_3), cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_2), cite(eu_reg_2016_679_art_28_1), cite(eu_reg_2016_679_art_28_3_f), cite(eu_reg_2016_679_art_28_3_e), cite(eu_reg_2016_679_art_28_3_d), cite(eu_reg_2016_679_art_28_3_b), cite(eu_reg_2016_679_art_28_3_g), cite(eu_reg_2016_679_art_28_3_h), cite(eu_reg_2016_679_art_28_3_second_subpara), cite(eu_reg_2016_679_art_28_3_a), cite(eu_reg_2016_679_art_28_3_c), cite(eu_reg_2016_679_art_28_4)]).

expected_verdict(eligible_no_subprocessor, processor_contract_verdict(eligible, [], Citations)) :-
    base_citations(Citations).
expected_verdict(ineligible_missing_audit_rights, processor_contract_verdict(ineligible, [stipulates_information_and_audit_rights], [cite(eu_reg_2016_679_art_28_3_h)])).
expected_verdict(ineligible_missing_audit_and_writing, processor_contract_verdict(ineligible, [contract_in_writing, stipulates_information_and_audit_rights], [cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_3_h)])).
expected_verdict(ineligible_governed_by_third_country_law, processor_contract_verdict(ineligible, [contract_governed_by_union_or_member_state_law], [cite(eu_reg_2016_679_art_28_3)])).
expected_verdict(eligible_specific_written, processor_contract_verdict(eligible, [], Citations)) :-
    base_citations(BaseCitations),
    append(BaseCitations, [cite(eu_reg_2016_679_art_28_4)], Citations).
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

subject_resolves(Subject) :-
    expected_verdict(Subject, Expected),
    findall(Verdict, gdpr_processor_contract_assess(Subject, Verdict), Verdicts),
    Verdicts == [Expected].

subject_status(Subject, Status) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    processor_contract_status(Profile, Status).

cited_item(checklist_item(_, cite(_), _)).

checklist_is_cited(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    contract_checklist(Profile, [Item|Items]),
    maplist(cited_item, [Item|Items]).

test(every_registered_subject_has_its_expected_verdict) :-
    findall(Subject, gdpr_processor_contract_subject(Subject), Subjects),
    length(Subjects, 21),
    maplist(subject_resolves, Subjects).
test(eligible_no_subprocessor_resolves) :-
    subject_resolves(eligible_no_subprocessor).
test(ineligible_missing_audit_rights_resolves) :-
    subject_resolves(ineligible_missing_audit_rights).
test(ineligible_missing_audit_and_writing_resolves) :-
    subject_resolves(ineligible_missing_audit_and_writing).
test(ineligible_governed_by_third_country_law_resolves) :-
    subject_resolves(ineligible_governed_by_third_country_law).
test(eligible_specific_written_resolves) :-
    subject_resolves(eligible_specific_written).
test(ineligible_authorisation_after_engagement_resolves) :-
    subject_resolves(ineligible_authorisation_after_engagement).
test(eligible_general_written_resolves) :-
    subject_resolves(eligible_general_written).
test(ineligible_no_opportunity_to_object_resolves) :-
    subject_resolves(ineligible_no_opportunity_to_object).
test(ineligible_no_authorisation_resolves) :-
    subject_resolves(ineligible_no_authorisation).
test(not_applicable_not_on_behalf_resolves) :-
    subject_resolves(not_applicable_not_on_behalf).
test(indeterminate_absent_role_gate_resolves) :-
    subject_resolves(indeterminate_absent_role_gate).
test(referred_role_unsure_resolves) :-
    subject_resolves(referred_role_unsure).
test(referred_processor_became_controller_resolves) :-
    subject_resolves(referred_processor_became_controller).
test(indeterminate_missing_duration_resolves) :-
    subject_resolves(indeterminate_missing_duration).
test(referred_unsure_binding_resolves) :-
    subject_resolves(referred_unsure_binding).
test(eligible_article_29_true_resolves) :-
    subject_resolves(eligible_article_29_true).
test(eligible_article_29_law_requires_resolves) :-
    subject_resolves(eligible_article_29_law_requires).
test(ineligible_article_29_law_does_not_require_resolves) :-
    subject_resolves(ineligible_article_29_law_does_not_require).
test(referred_article_29_law_absent_resolves) :-
    subject_resolves(referred_article_29_law_absent).
test(eligible_with_standard_clauses_resolves) :-
    subject_resolves(eligible_with_standard_clauses).
test(input_problems_duplicate_and_unknown_resolves) :-
    subject_resolves(input_problems_duplicate_and_unknown).
test(complete_contract_status_is_eligible) :-
    subject_status(eligible_no_subprocessor, eligible).
test(missing_audit_rights_status_is_ineligible) :-
    subject_status(ineligible_missing_audit_rights, ineligible).
test(third_country_law_status_is_ineligible) :-
    subject_status(ineligible_governed_by_third_country_law, ineligible).
test(specific_written_status_is_eligible) :-
    subject_status(eligible_specific_written, eligible).
test(authorisation_after_engagement_status_is_ineligible) :-
    subject_status(ineligible_authorisation_after_engagement, ineligible).
test(general_written_status_is_eligible) :-
    subject_status(eligible_general_written, eligible).
test(no_opportunity_to_object_status_is_ineligible) :-
    subject_status(ineligible_no_opportunity_to_object, ineligible).
test(no_authorisation_status_is_ineligible) :-
    subject_status(ineligible_no_authorisation, ineligible).
test(not_on_behalf_status_is_not_applicable) :-
    subject_status(not_applicable_not_on_behalf, not_applicable).
test(article_29_law_requires_status_is_eligible) :-
    subject_status(eligible_article_29_law_requires, eligible).
test(article_29_law_does_not_require_status_is_ineligible) :-
    subject_status(ineligible_article_29_law_does_not_require, ineligible).
test(status_has_exactly_one_solution) :-
    gdpr_processor_contract_profile_for(eligible_general_written, Profile),
    findall(Status, processor_contract_status(Profile, Status), Statuses),
    Statuses == [eligible].
test(decide_has_exactly_one_solution) :-
    gdpr_processor_contract_profile_for(referred_article_29_law_absent, Profile),
    findall(Verdict, decide_processor_contract(Profile, Verdict), Verdicts),
    length(Verdicts, 1).
test(missing_stipulations_list_every_unmet_limb) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_and_writing, Profile),
    contract_missing_stipulations(Profile, [contract_in_writing, stipulates_information_and_audit_rights]).
test(complete_contract_misses_nothing) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    contract_missing_stipulations(Profile, []).
test(input_problems_miss_nothing) :-
    gdpr_processor_contract_profile_for(input_problems_duplicate_and_unknown, Profile),
    contract_missing_stipulations(Profile, []).
test(checklist_is_non_empty_and_cited_for_every_judged_subject) :-
    maplist(checklist_is_cited, [eligible_no_subprocessor, ineligible_missing_audit_rights, ineligible_missing_audit_and_writing, ineligible_governed_by_third_country_law, eligible_specific_written, ineligible_authorisation_after_engagement, eligible_general_written, ineligible_no_opportunity_to_object, ineligible_no_authorisation, not_applicable_not_on_behalf, indeterminate_absent_role_gate, referred_role_unsure, referred_processor_became_controller, indeterminate_missing_duration, referred_unsure_binding, eligible_article_29_true, eligible_article_29_law_requires, ineligible_article_29_law_does_not_require, referred_article_29_law_absent, eligible_with_standard_clauses]).
test(checklist_marks_the_missing_point) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_rights, Profile),
    contract_checklist(Profile, Items),
    member(checklist_item(stipulates_information_and_audit_rights, cite(eu_reg_2016_679_art_28_3_h), unmet), Items).
test(checklist_marks_an_absent_key) :-
    gdpr_processor_contract_profile_for(indeterminate_missing_duration, Profile),
    contract_checklist(Profile, Items),
    member(checklist_item(contract_sets_out_duration, cite(eu_reg_2016_679_art_28_3), open_by_absence), Items).
test(checklist_marks_an_unsure_judgement) :-
    gdpr_processor_contract_profile_for(referred_unsure_binding, Profile),
    contract_checklist(Profile, Items),
    member(checklist_item(contract_binding_on_processor, cite(eu_reg_2016_679_art_28_3), open_by_judgement), Items).
test(checklist_never_lists_article_29) :-
    gdpr_processor_contract_profile_for(ineligible_article_29_law_does_not_require, Profile),
    contract_checklist(Profile, Items),
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, BaseProfile),
    contract_checklist(BaseProfile, BaseItems),
    Items == BaseItems.
test(input_problems_give_an_empty_checklist) :-
    gdpr_processor_contract_profile_for(input_problems_duplicate_and_unknown, Profile),
    contract_checklist(Profile, []).
test(facade_checklist_agrees_with_the_spec_relation) :-
    gdpr_processor_contract_profile_for(eligible_general_written, Profile),
    processor_contract_status_checklist(Profile, FacadeItems),
    contract_checklist(Profile, Items),
    FacadeItems == Items.
test(absent_standard_clauses_are_recorded_as_absent) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, absent)]).
test(attested_standard_clauses_are_recorded_as_given) :-
    gdpr_processor_contract_profile_for(eligible_with_standard_clauses, Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, attested(true, attestation(host, moment, reason, none)))]).
test(the_article_29_law_fact_is_never_an_outside_fact_item) :-
    gdpr_processor_contract_profile_for(ineligible_article_29_law_does_not_require, Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, absent)]).
test(outside_facts_with_input_problems) :-
    gdpr_processor_contract_profile_for(input_problems_duplicate_and_unknown, Profile),
    processor_contract_outside_facts(Profile, input_problems([duplicate_key(contract_in_writing), unknown_key(colour)])).
test(url_term_destructures) :-
    Evidence = url('https://eur-lex.europa.eu/', retrieved_moment),
    Evidence = url(Address, RetrievedAt),
    Address == 'https://eur-lex.europa.eu/',
    RetrievedAt == retrieved_moment.
test(url_evidence_is_recorded_as_given_and_keeps_eligible) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, BaseProfile),
    Attested = attested(true, attestation(host, moment, reason, url('https://eur-lex.europa.eu/', retrieved_moment))),
    Profile = [attribute(standard_clauses_adopted, Attested)|BaseProfile],
    gdpr_processor_contract_input_problems(Profile, []),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, Attested)]),
    processor_contract_status(Profile, eligible).
test(document_term_destructures) :-
    Evidence = document(upload_identifier, digest),
    Evidence = document(UploadIdentifier, Digest),
    UploadIdentifier == upload_identifier,
    Digest == digest.
test(document_evidence_is_recorded_as_given_and_keeps_eligible) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, BaseProfile),
    Attested = attested(false, attestation(host, moment, reason, document(upload_identifier, digest))),
    Profile = [attribute(standard_clauses_adopted, Attested)|BaseProfile],
    gdpr_processor_contract_input_problems(Profile, []),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, Attested)]),
    processor_contract_status(Profile, eligible).
test(provenance_term_destructures) :-
    Item = provenance(checklist_outcome, [cite(eu_reg_2016_679_art_28_3)]),
    Item = provenance(Clause, Citations),
    Clause == checklist_outcome,
    Citations == [cite(eu_reg_2016_679_art_28_3)].
test(provenance_is_not_in_the_scored_context) :-
    gdpr_processor_contract_profile_for(referred_processor_became_controller, Profile),
    processor_contract_status(Profile, needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), [inputs_relied_on(_)])).
test(a_complete_profile_has_no_input_problem) :-
    gdpr_processor_contract_profile_for(eligible_general_written, Profile),
    gdpr_processor_contract_input_problems(Profile, []).
test(a_non_list_profile_is_wrong_type) :-
    gdpr_processor_contract_input_problems(not_a_list, [wrong_type(profile)]).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(contract_in_writing, unsure)], [wrong_type(contract_in_writing)]).
test(what_if_restoring_the_audit_clause_makes_it_eligible) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_rights, Profile),
    gdpr_processor_contract_what_if(Profile, stipulates_information_and_audit_rights, true, eligible).
test(what_if_dropping_security_measures_makes_it_ineligible) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    gdpr_processor_contract_what_if(Profile, stipulates_security_measures, false, ineligible).
test(facade_verdict_carries_status_and_citations) :-
    gdpr_processor_contract_profile_for(not_applicable_not_on_behalf, Profile),
    decide_processor_contract_status(Profile, processor_contract_status_verdict(not_applicable, [cite(eu_reg_2016_679_art_4_8)])).
test(facade_status_agrees_with_the_spec_relation) :-
    gdpr_processor_contract_profile_for(ineligible_no_authorisation, Profile),
    processor_contract_status_status(Profile, ineligible).
test(every_subject_is_resolvable) :-
    findall(Subject, gdpr_processor_contract_subject(Subject), Subjects),
    maplist(subject_is_resolvable, Subjects).
test(the_bare_status_vocabulary) :-
    processor_contract_status_status_values([eligible, ineligible, not_applicable]).

test(complete_contract_is_not_ineligible, fail) :-
    subject_status(eligible_no_subprocessor, ineligible).
test(missing_audit_rights_is_not_eligible, fail) :-
    subject_status(ineligible_missing_audit_rights, eligible).
test(third_country_law_is_not_eligible, fail) :-
    subject_status(ineligible_governed_by_third_country_law, eligible).
test(authorisation_after_engagement_is_not_eligible, fail) :-
    subject_status(ineligible_authorisation_after_engagement, eligible).
test(no_opportunity_to_object_is_not_eligible, fail) :-
    subject_status(ineligible_no_opportunity_to_object, eligible).
test(no_authorisation_is_not_eligible, fail) :-
    subject_status(ineligible_no_authorisation, eligible).
test(not_on_behalf_is_not_eligible, fail) :-
    subject_status(not_applicable_not_on_behalf, eligible).
test(on_behalf_is_not_not_applicable, fail) :-
    subject_status(eligible_no_subprocessor, not_applicable).
test(absent_role_gate_is_not_eligible, fail) :-
    subject_status(indeterminate_absent_role_gate, eligible).
test(missing_duration_is_not_eligible, fail) :-
    subject_status(indeterminate_missing_duration, eligible).
test(unsure_binding_is_not_eligible, fail) :-
    subject_status(referred_unsure_binding, eligible).
test(became_controller_is_not_eligible, fail) :-
    subject_status(referred_processor_became_controller, eligible).
test(article_29_law_does_not_require_is_not_eligible, fail) :-
    subject_status(ineligible_article_29_law_does_not_require, eligible).
test(article_29_law_absent_is_not_eligible, fail) :-
    subject_status(referred_article_29_law_absent, eligible).
test(the_bare_atom_indeterminate_is_never_returned, fail) :-
    subject_status(indeterminate_missing_duration, indeterminate).
test(checklist_lists_article_29_never, fail) :-
    gdpr_processor_contract_profile_for(ineligible_article_29_law_does_not_require, Profile),
    contract_checklist(Profile, Items),
    member(checklist_item(processing_only_on_controller_instructions, _, _), Items).
test(document_evidence_does_not_make_it_ineligible, fail) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, BaseProfile),
    Attested = attested(false, attestation(host, moment, reason, document(upload_identifier, digest))),
    processor_contract_status([attribute(standard_clauses_adopted, Attested)|BaseProfile], ineligible).
test(what_if_dropping_security_measures_is_not_eligible, fail) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    gdpr_processor_contract_what_if(Profile, stipulates_security_measures, false, eligible).

subject_is_resolvable(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    processor_contract_status_decision_resolvable(Profile).

cp_test_names([every_registered_subject_has_its_expected_verdict, eligible_no_subprocessor_resolves, ineligible_missing_audit_rights_resolves, ineligible_missing_audit_and_writing_resolves, ineligible_governed_by_third_country_law_resolves, eligible_specific_written_resolves, ineligible_authorisation_after_engagement_resolves, eligible_general_written_resolves, ineligible_no_opportunity_to_object_resolves, ineligible_no_authorisation_resolves, not_applicable_not_on_behalf_resolves, indeterminate_absent_role_gate_resolves, referred_role_unsure_resolves, referred_processor_became_controller_resolves, indeterminate_missing_duration_resolves, referred_unsure_binding_resolves, eligible_article_29_true_resolves, eligible_article_29_law_requires_resolves, ineligible_article_29_law_does_not_require_resolves, referred_article_29_law_absent_resolves, eligible_with_standard_clauses_resolves, input_problems_duplicate_and_unknown_resolves, complete_contract_status_is_eligible, missing_audit_rights_status_is_ineligible, third_country_law_status_is_ineligible, specific_written_status_is_eligible, authorisation_after_engagement_status_is_ineligible, general_written_status_is_eligible, no_opportunity_to_object_status_is_ineligible, no_authorisation_status_is_ineligible, not_on_behalf_status_is_not_applicable, article_29_law_requires_status_is_eligible, article_29_law_does_not_require_status_is_ineligible, status_has_exactly_one_solution, decide_has_exactly_one_solution, missing_stipulations_list_every_unmet_limb, complete_contract_misses_nothing, input_problems_miss_nothing, checklist_is_non_empty_and_cited_for_every_judged_subject, checklist_marks_the_missing_point, checklist_marks_an_absent_key, checklist_marks_an_unsure_judgement, checklist_never_lists_article_29, input_problems_give_an_empty_checklist, facade_checklist_agrees_with_the_spec_relation, absent_standard_clauses_are_recorded_as_absent, attested_standard_clauses_are_recorded_as_given, the_article_29_law_fact_is_never_an_outside_fact_item, outside_facts_with_input_problems, url_term_destructures, url_evidence_is_recorded_as_given_and_keeps_eligible, document_term_destructures, document_evidence_is_recorded_as_given_and_keeps_eligible, provenance_term_destructures, provenance_is_not_in_the_scored_context, a_complete_profile_has_no_input_problem, a_non_list_profile_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, what_if_restoring_the_audit_clause_makes_it_eligible, what_if_dropping_security_measures_makes_it_ineligible, facade_verdict_carries_status_and_citations, facade_status_agrees_with_the_spec_relation, every_subject_is_resolvable, the_bare_status_vocabulary]).
cp_test_fail_names([complete_contract_is_not_ineligible, missing_audit_rights_is_not_eligible, third_country_law_is_not_eligible, authorisation_after_engagement_is_not_eligible, no_opportunity_to_object_is_not_eligible, no_authorisation_is_not_eligible, not_on_behalf_is_not_eligible, on_behalf_is_not_not_applicable, absent_role_gate_is_not_eligible, missing_duration_is_not_eligible, unsure_binding_is_not_eligible, became_controller_is_not_eligible, article_29_law_does_not_require_is_not_eligible, article_29_law_absent_is_not_eligible, the_bare_atom_indeterminate_is_never_returned, checklist_lists_article_29_never, document_evidence_does_not_make_it_ineligible, what_if_dropping_security_measures_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
