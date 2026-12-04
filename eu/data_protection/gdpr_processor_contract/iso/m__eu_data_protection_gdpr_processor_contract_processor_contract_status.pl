% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2, processor_contract_status/2, contract_missing_stipulations/2, contract_checklist/2, processor_contract_outside_facts/2, decide_processor_contract_status/2, processor_contract_status_status/2, processor_contract_status_checklist/2, processor_contract_status_decision_resolvable/1, processor_contract_status_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_kernel, [gdpr_processor_contract_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [if_/3, memberd_t/3]).

processor_contract_status_status_values([eligible, ineligible, not_applicable]).

checklist_limb_keys([contract_binding_on_processor, contract_governed_by_union_or_member_state_law, contract_in_writing, contract_sets_out_categories_of_data_subjects, contract_sets_out_controller_obligations_and_rights, contract_sets_out_duration, contract_sets_out_nature_of_processing, contract_sets_out_purpose_of_processing, contract_sets_out_subject_matter, contract_sets_out_type_of_personal_data, controller_given_opportunity_to_object, processor_informed_controller_of_intended_changes, processor_provides_sufficient_guarantees, stipulates_assistance_with_articles_32_to_36_obligations, stipulates_assistance_with_data_subject_requests, stipulates_conditions_for_engaging_another_processor, stipulates_confidentiality_commitment, stipulates_deletion_or_return_of_personal_data, stipulates_information_and_audit_rights, stipulates_notice_of_infringing_instruction, stipulates_processing_only_on_documented_instructions, stipulates_security_measures, subprocessor_authorisation, subprocessor_authorisation_given_before_engagement, subprocessor_contract_governed_by_union_or_member_state_law, subprocessor_contract_in_writing, subprocessor_engaged, subprocessor_obligations_same, subprocessor_provides_sufficient_guarantees]).

limb(contract_binding_on_processor, judgement, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_governed_by_union_or_member_state_law, judgement, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_in_writing, crisp, always, cite(eu_reg_2016_679_art_28_9)).
limb(contract_sets_out_categories_of_data_subjects, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_sets_out_controller_obligations_and_rights, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_sets_out_duration, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_sets_out_nature_of_processing, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_sets_out_purpose_of_processing, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_sets_out_subject_matter, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(contract_sets_out_type_of_personal_data, crisp, always, cite(eu_reg_2016_679_art_28_3)).
limb(controller_given_opportunity_to_object, crisp, general_authorisation, cite(eu_reg_2016_679_art_28_2)).
limb(processor_informed_controller_of_intended_changes, crisp, general_authorisation, cite(eu_reg_2016_679_art_28_2)).
limb(processor_provides_sufficient_guarantees, judgement, always, cite(eu_reg_2016_679_art_28_1)).
limb(stipulates_assistance_with_articles_32_to_36_obligations, crisp, always, cite(eu_reg_2016_679_art_28_3_f)).
limb(stipulates_assistance_with_data_subject_requests, crisp, always, cite(eu_reg_2016_679_art_28_3_e)).
limb(stipulates_conditions_for_engaging_another_processor, crisp, always, cite(eu_reg_2016_679_art_28_3_d)).
limb(stipulates_confidentiality_commitment, crisp, always, cite(eu_reg_2016_679_art_28_3_b)).
limb(stipulates_deletion_or_return_of_personal_data, crisp, always, cite(eu_reg_2016_679_art_28_3_g)).
limb(stipulates_information_and_audit_rights, crisp, always, cite(eu_reg_2016_679_art_28_3_h)).
limb(stipulates_notice_of_infringing_instruction, crisp, always, cite(eu_reg_2016_679_art_28_3_second_subpara)).
limb(stipulates_processing_only_on_documented_instructions, crisp, always, cite(eu_reg_2016_679_art_28_3_a)).
limb(stipulates_security_measures, crisp, always, cite(eu_reg_2016_679_art_28_3_c)).
limb(subprocessor_authorisation, authorisation, engaged, cite(eu_reg_2016_679_art_28_2)).
limb(subprocessor_authorisation_given_before_engagement, crisp, written_authorisation, cite(eu_reg_2016_679_art_28_2)).
limb(subprocessor_contract_governed_by_union_or_member_state_law, judgement, engaged, cite(eu_reg_2016_679_art_28_4)).
limb(subprocessor_contract_in_writing, crisp, engaged, cite(eu_reg_2016_679_art_28_9)).
limb(subprocessor_engaged, engagement, always, cite(eu_reg_2016_679_art_28_2)).
limb(subprocessor_obligations_same, judgement, engaged, cite(eu_reg_2016_679_art_28_4)).
limb(subprocessor_provides_sufficient_guarantees, judgement, engaged, cite(eu_reg_2016_679_art_28_4)).

key_reading(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_reading(Profile, ProfileKey, present(Value)) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

limb_state(crisp, present(true), met).
limb_state(crisp, present(false), unmet).
limb_state(crisp, absent, open_by_absence).
limb_state(judgement, present(true), met).
limb_state(judgement, present(false), unmet).
limb_state(judgement, present(unsure), open_by_judgement).
limb_state(judgement, absent, open_by_absence).
limb_state(engagement, present(true), met) :-
    implements(eu_reg_2016_679_art_28_2).
limb_state(engagement, present(false), met) :-
    implements(eu_reg_2016_679_art_28_2).
limb_state(engagement, absent, open_by_absence) :-
    implements(eu_reg_2016_679_art_28_2).
limb_state(authorisation, present(specific_written), met) :-
    implements(eu_reg_2016_679_art_28_2).
limb_state(authorisation, present(general_written), met) :-
    implements(eu_reg_2016_679_art_28_2).
limb_state(authorisation, present(none), unmet) :-
    implements(eu_reg_2016_679_art_28_2).
limb_state(authorisation, absent, open_by_absence) :-
    implements(eu_reg_2016_679_art_28_2).

reading_condition_t(always, _, true).
reading_condition_t(engaged, Profile, Truth) :-
    implements(eu_reg_2016_679_art_28_4),
    key_reading(Profile, subprocessor_engaged, Reading),
    engagement_truth(Reading, Truth).
reading_condition_t(written_authorisation, Profile, Truth) :-
    implements(eu_reg_2016_679_art_28_2),
    reading_condition_t(engaged, Profile, Engaged),
    key_reading(Profile, subprocessor_authorisation, Reading),
    written_authorisation_truth(Engaged, Reading, Truth).
reading_condition_t(general_authorisation, Profile, Truth) :-
    implements(eu_reg_2016_679_art_28_2),
    reading_condition_t(engaged, Profile, Engaged),
    key_reading(Profile, subprocessor_authorisation, Reading),
    general_authorisation_truth(Engaged, Reading, Truth).

engagement_truth(present(true), true).
engagement_truth(present(false), false).
engagement_truth(absent, false).

written_authorisation_truth(false, _, false).
written_authorisation_truth(true, present(specific_written), true).
written_authorisation_truth(true, present(general_written), true).
written_authorisation_truth(true, present(none), false).
written_authorisation_truth(true, absent, false).

general_authorisation_truth(false, _, false).
general_authorisation_truth(true, present(general_written), true).
general_authorisation_truth(true, present(specific_written), false).
general_authorisation_truth(true, present(none), false).
general_authorisation_truth(true, absent, false).

checklist_items(Profile, Items) :-
    checklist_limb_keys(LimbKeys),
    limb_items(LimbKeys, Profile, Items).

limb_items([], _, []).
limb_items([LimbKey|LimbKeys], Profile, Items) :-
    limb(LimbKey, LimbKind, Condition, CitationTerm),
    reading_condition_t(Condition, Profile, IsRead),
    read_limb(IsRead, Profile, LimbKey, LimbKind, CitationTerm, Items, Remainder),
    limb_items(LimbKeys, Profile, Remainder).

read_limb(false, _, _, _, _, Items, Items).
read_limb(true, Profile, LimbKey, LimbKind, cite(CitationKey), [checklist_item(LimbKey, cite(CitationKey), State)|Remainder], Remainder) :-
    key_reading(Profile, LimbKey, Reading),
    limb_state(LimbKind, Reading, State).

article_29_items(Profile, Items) :-
    implements(eu_reg_2016_679_art_29),
    key_reading(Profile, processing_only_on_controller_instructions, Reading),
    article_29_conduct(Reading, Profile, Items).

article_29_conduct(absent, _, []) :-
    implements(eu_reg_2016_679_art_29).
article_29_conduct(present(true), _, [checklist_item(processing_only_on_controller_instructions, cite(eu_reg_2016_679_art_29), met)]) :-
    implements(eu_reg_2016_679_art_29).
article_29_conduct(present(false), Profile, [checklist_item(processing_only_on_controller_instructions, cite(eu_reg_2016_679_art_29), State)]) :-
    implements(eu_reg_2016_679_art_29),
    key_reading(Profile, processing_required_by_union_or_member_state_law, LawReading),
    article_29_exception_state(LawReading, State).

article_29_exception_state(present(attested(true, _)), met) :-
    implements(eu_reg_2016_679_art_29).
article_29_exception_state(present(attested(false, _)), unmet) :-
    implements(eu_reg_2016_679_art_29).
article_29_exception_state(absent, open_by_absent_outside_fact) :-
    implements(eu_reg_2016_679_art_29).

standard_clauses_pairs(Profile, Recorded) :-
    implements(eu_reg_2016_679_art_28_6),
    key_reading(Profile, standard_clauses_adopted, Reading),
    standard_clauses_pair(Reading, Recorded).

standard_clauses_pair(absent, [standard_clauses_adopted - absent]).
standard_clauses_pair(present(_), []).

relied_pairs(Profile, JudgementPairs, Pairs) :-
    standard_clauses_pairs(Profile, Recorded),
    append(JudgementPairs, Recorded, Unordered),
    clausal_msort(Unordered, Pairs).

checklist_judgement_pairs(Profile, Items, Pairs) :-
    findall(LimbKey - Value, (member(checklist_item(LimbKey, _, _), Items), limb(LimbKey, judgement, _, _), key_reading(Profile, LimbKey, present(Value))), ChecklistPairs),
    append([processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - false], ChecklistPairs, Pairs).

distinct_in_order([], _, []).
distinct_in_order([Candidate|Candidates], SeenTerms, Output) :-
    memberd_t(Candidate, SeenTerms, Seen),
    keep_first(Seen, Candidate, Candidates, SeenTerms, Output).

keep_first(true, _, Candidates, SeenTerms, Output) :-
    distinct_in_order(Candidates, SeenTerms, Output).
keep_first(false, Candidate, Candidates, SeenTerms, [Candidate|Output]) :-
    distinct_in_order(Candidates, [Candidate|SeenTerms], Output).

first_open_judgement([checklist_item(LimbKey, CitationTerm, open_by_judgement)|_], LimbKey, CitationTerm).
first_open_judgement([checklist_item(_, _, State)|Items], LimbKey, CitationTerm) :-
    dif(State, open_by_judgement),
    first_open_judgement(Items, LimbKey, CitationTerm).

stage_flags(Items, HasUnmet, HasAbsence, HasOutsideAbsence, HasJudgement) :-
    findall(State, member(checklist_item(_, _, State), Items), States),
    memberd_t(unmet, States, HasUnmet),
    memberd_t(open_by_absence, States, HasAbsence),
    memberd_t(open_by_absent_outside_fact, States, HasOutsideAbsence),
    memberd_t(open_by_judgement, States, HasJudgement).

decide_processor_contract(Profile, Verdict) :-
    gdpr_processor_contract_input_problems(Profile, Problems),
    verdict_for_problems(Problems, Profile, Verdict).

verdict_for_problems([Problem|Problems], _, processor_contract_verdict(input_problems([Problem|Problems]), [], [])).
verdict_for_problems([], Profile, Verdict) :-
    key_reading(Profile, processing_on_behalf_of_controller, Reading),
    role_on_behalf(Reading, Profile, Verdict).

role_on_behalf(present(false), _, processor_contract_verdict(not_applicable, [], [cite(eu_reg_2016_679_art_4_8)])) :-
    implements(eu_reg_2016_679_art_4_8).
role_on_behalf(absent, _, processor_contract_verdict(indeterminate([processing_on_behalf_of_controller]), [], [])) :-
    implements(eu_reg_2016_679_art_4_8).
role_on_behalf(present(unsure), Profile, processor_contract_verdict(needs_legal_review(open_textured(processing_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), [inputs_relied_on(Pairs)]), [], [])) :-
    implements(eu_reg_2016_679_art_4_8),
    relied_pairs(Profile, [processing_on_behalf_of_controller - unsure], Pairs).
role_on_behalf(present(true), Profile, Verdict) :-
    implements(eu_reg_2016_679_art_4_8),
    key_reading(Profile, processor_determines_purposes_and_means, Reading),
    role_purposes_and_means(Reading, Profile, Verdict).

role_purposes_and_means(present(true), Profile, processor_contract_verdict(needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), [inputs_relied_on(Pairs)]), [], [])) :-
    implements(eu_reg_2016_679_art_28_10),
    relied_pairs(Profile, [processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - true], Pairs).
role_purposes_and_means(absent, _, processor_contract_verdict(indeterminate([processor_determines_purposes_and_means]), [], [])) :-
    implements(eu_reg_2016_679_art_28_10).
role_purposes_and_means(present(unsure), Profile, processor_contract_verdict(needs_legal_review(open_textured(processor_determines_purposes_and_means, cite(eu_reg_2016_679_art_28_10)), [inputs_relied_on(Pairs)]), [], [])) :-
    implements(eu_reg_2016_679_art_28_10),
    relied_pairs(Profile, [processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - unsure], Pairs).
role_purposes_and_means(present(false), Profile, Verdict) :-
    implements(eu_reg_2016_679_art_28_10),
    checklist_verdict(Profile, Verdict).

checklist_verdict(Profile, Verdict) :-
    checklist_items(Profile, ChecklistItems),
    article_29_items(Profile, ConductItems),
    append(ChecklistItems, ConductItems, Unordered),
    clausal_msort(Unordered, Items),
    stage_flags(Items, HasUnmet, HasAbsence, HasOutsideAbsence, HasJudgement),
    checklist_outcome(HasUnmet, HasAbsence, HasOutsideAbsence, HasJudgement, Profile, Items, ChecklistItems, Verdict).

checklist_outcome(true, _, _, _, _, Items, _, processor_contract_verdict(ineligible, Missing, Citations)) :-
    implements(eu_reg_2016_679_art_28_3),
    findall(LimbKey, member(checklist_item(LimbKey, _, unmet), Items), Missing),
    findall(CitationTerm, member(checklist_item(_, CitationTerm, unmet), Items), Citations).
checklist_outcome(false, true, _, _, _, Items, _, processor_contract_verdict(indeterminate(MissingKeys), [], [])) :-
    implements(eu_reg_2016_679_art_28_3),
    findall(LimbKey, member(checklist_item(LimbKey, _, open_by_absence), Items), MissingKeys).
checklist_outcome(false, false, true, _, Profile, Items, _, processor_contract_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), [resolution(cite(eu_reg_2016_679_art_29), not_attempted), inputs_relied_on(Pairs)]), [], [])) :-
    implements(eu_reg_2016_679_art_29),
    checklist_judgement_pairs(Profile, Items, JudgementPairs),
    relied_pairs(Profile, [processing_required_by_union_or_member_state_law - absent|JudgementPairs], Pairs).
checklist_outcome(false, false, false, true, Profile, Items, _, processor_contract_verdict(needs_legal_review(open_textured(Input, CitationTerm), [inputs_relied_on(Pairs)]), [], [])) :-
    implements(eu_reg_2016_679_art_28_3),
    first_open_judgement(Items, Input, CitationTerm),
    checklist_judgement_pairs(Profile, Items, JudgementPairs),
    relied_pairs(Profile, JudgementPairs, Pairs).
checklist_outcome(false, false, false, false, _, _, ChecklistItems, processor_contract_verdict(eligible, [], Citations)) :-
    implements(eu_reg_2016_679_art_28_3),
    findall(CitationTerm, member(checklist_item(_, CitationTerm, _), ChecklistItems), AllCitations),
    distinct_in_order(AllCitations, [], Citations).

processor_contract_status(Profile, Status) :-
    decide_processor_contract(Profile, processor_contract_verdict(Status, _, _)).

contract_missing_stipulations(Profile, Missing) :-
    decide_processor_contract(Profile, processor_contract_verdict(_, Missing, _)).

contract_checklist(Profile, Items) :-
    gdpr_processor_contract_input_problems(Profile, Problems),
    checklist_for_problems(Problems, Profile, Items).

checklist_for_problems([_|_], _, []).
checklist_for_problems([], Profile, Items) :-
    checklist_items(Profile, Items).

processor_contract_outside_facts(Profile, OutsideFacts) :-
    gdpr_processor_contract_input_problems(Profile, Problems),
    outside_facts_for_problems(Problems, Profile, OutsideFacts).

outside_facts_for_problems([Problem|Problems], _, input_problems([Problem|Problems])).
outside_facts_for_problems([], Profile, [outside_fact(standard_clauses_adopted, Recorded)]) :-
    implements(eu_reg_2016_679_art_28_7),
    implements(eu_reg_2016_679_art_28_6),
    key_reading(Profile, standard_clauses_adopted, Reading),
    recorded_outside_fact(Reading, Recorded).

recorded_outside_fact(present(Attested), Attested).
recorded_outside_fact(absent, absent).

decide_processor_contract_status(Profile, processor_contract_status_verdict(Status, Citations)) :-
    decide_processor_contract(Profile, processor_contract_verdict(Status, _, Citations)).

processor_contract_status_status(Profile, Status) :-
    processor_contract_status(Profile, Status).

processor_contract_status_checklist(Profile, Items) :-
    contract_checklist(Profile, Items).

processor_contract_status_decision_resolvable(Profile) :-
    decide_processor_contract(Profile, _).

base_profile([attribute(processing_on_behalf_of_controller, true), attribute(processor_determines_purposes_and_means, false), attribute(processor_provides_sufficient_guarantees, true), attribute(contract_binding_on_processor, true), attribute(contract_governed_by_union_or_member_state_law, true), attribute(contract_in_writing, true), attribute(contract_sets_out_subject_matter, true), attribute(contract_sets_out_duration, true), attribute(contract_sets_out_nature_of_processing, true), attribute(contract_sets_out_purpose_of_processing, true), attribute(contract_sets_out_type_of_personal_data, true), attribute(contract_sets_out_categories_of_data_subjects, true), attribute(contract_sets_out_controller_obligations_and_rights, true), attribute(stipulates_processing_only_on_documented_instructions, true), attribute(stipulates_confidentiality_commitment, true), attribute(stipulates_security_measures, true), attribute(stipulates_conditions_for_engaging_another_processor, true), attribute(stipulates_assistance_with_data_subject_requests, true), attribute(stipulates_assistance_with_articles_32_to_36_obligations, true), attribute(stipulates_deletion_or_return_of_personal_data, true), attribute(stipulates_information_and_audit_rights, true), attribute(stipulates_notice_of_infringing_instruction, true), attribute(subprocessor_engaged, false)]).

without_attribute(_, [], []).
without_attribute(Removed, [attribute(AttributeKey, Value)|Attributes], Output) :-
    if_(AttributeKey = Removed, Output = Remainder, Output = [attribute(AttributeKey, Value)|Remainder]),
    without_attribute(Removed, Attributes, Remainder).

with_value(Changed, Value, Attributes, [attribute(Changed, Value)|Remainder]) :-
    without_attribute(Changed, Attributes, Remainder).

base_eligible_citations([cite(eu_reg_2016_679_art_28_3), cite(eu_reg_2016_679_art_28_9), cite(eu_reg_2016_679_art_28_1), cite(eu_reg_2016_679_art_28_3_f), cite(eu_reg_2016_679_art_28_3_e), cite(eu_reg_2016_679_art_28_3_d), cite(eu_reg_2016_679_art_28_3_b), cite(eu_reg_2016_679_art_28_3_g), cite(eu_reg_2016_679_art_28_3_h), cite(eu_reg_2016_679_art_28_3_second_subpara), cite(eu_reg_2016_679_art_28_3_a), cite(eu_reg_2016_679_art_28_3_c), cite(eu_reg_2016_679_art_28_2)]).

test(complete_contract_is_eligible_once) :-
    base_profile(Profile),
    base_eligible_citations(Citations),
    findall(Verdict, decide_processor_contract(Profile, Verdict), Verdicts),
    Verdicts == [processor_contract_verdict(eligible, [], Citations)].
test(not_on_behalf_is_not_applicable) :-
    base_profile(Base),
    with_value(processing_on_behalf_of_controller, false, Base, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(not_applicable, [], [cite(eu_reg_2016_679_art_4_8)])).
test(absent_role_gate_names_only_itself) :-
    base_profile(Base),
    without_attribute(processing_on_behalf_of_controller, Base, Profile),
    processor_contract_status(Profile, indeterminate([processing_on_behalf_of_controller])).
test(unsure_role_gate_refers_at_once) :-
    base_profile(Base),
    with_value(processing_on_behalf_of_controller, unsure, Base, Profile),
    processor_contract_status(Profile, needs_legal_review(open_textured(processing_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), [inputs_relied_on([processing_on_behalf_of_controller - unsure, standard_clauses_adopted - absent])])).
test(processor_as_controller_is_deferred) :-
    base_profile(Base),
    with_value(processor_determines_purposes_and_means, true, Base, Profile),
    processor_contract_status(Profile, needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), [inputs_relied_on([processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - true, standard_clauses_adopted - absent])])).
test(missing_audit_clause_is_ineligible_with_its_point) :-
    base_profile(Base),
    with_value(stipulates_information_and_audit_rights, false, Base, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(ineligible, [stipulates_information_and_audit_rights], [cite(eu_reg_2016_679_art_28_3_h)])).
test(absent_writing_flag_is_indeterminate) :-
    base_profile(Base),
    without_attribute(contract_in_writing, Base, Profile),
    processor_contract_status(Profile, indeterminate([contract_in_writing])).
test(unsure_guarantees_refer_with_pairs) :-
    base_profile(Base),
    with_value(processor_provides_sufficient_guarantees, unsure, Base, Profile),
    processor_contract_status(Profile, needs_legal_review(open_textured(processor_provides_sufficient_guarantees, cite(eu_reg_2016_679_art_28_1)), [inputs_relied_on([contract_binding_on_processor - true, contract_governed_by_union_or_member_state_law - true, processing_on_behalf_of_controller - true, processor_determines_purposes_and_means - false, processor_provides_sufficient_guarantees - unsure, standard_clauses_adopted - absent])])).
test(general_authorisation_reads_every_subprocessor_limb) :-
    base_profile(Base),
    with_value(subprocessor_engaged, true, Base, Engaged),
    with_value(subprocessor_authorisation, general_written, Engaged, Profile),
    processor_contract_status(Profile, indeterminate([controller_given_opportunity_to_object, processor_informed_controller_of_intended_changes, subprocessor_authorisation_given_before_engagement, subprocessor_contract_governed_by_union_or_member_state_law, subprocessor_contract_in_writing, subprocessor_obligations_same, subprocessor_provides_sufficient_guarantees])).
test(no_authorisation_is_ineligible) :-
    base_profile(Base),
    with_value(subprocessor_engaged, true, Base, Engaged),
    with_value(subprocessor_authorisation, none, Engaged, Profile),
    contract_missing_stipulations(Profile, [subprocessor_authorisation]).
test(article_29_true_is_as_absent) :-
    base_profile(Base),
    with_value(processing_only_on_controller_instructions, true, Base, Profile),
    decide_processor_contract(Base, Expected),
    decide_processor_contract(Profile, Verdict),
    Verdict == Expected.
test(article_29_false_law_absent_refers) :-
    base_profile(Base),
    with_value(processing_only_on_controller_instructions, false, Base, Profile),
    processor_contract_status(Profile, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), [resolution(cite(eu_reg_2016_679_art_29), not_attempted), inputs_relied_on([contract_binding_on_processor - true, contract_governed_by_union_or_member_state_law - true, processing_on_behalf_of_controller - true, processing_required_by_union_or_member_state_law - absent, processor_determines_purposes_and_means - false, processor_provides_sufficient_guarantees - true, standard_clauses_adopted - absent])])).
test(article_29_false_law_false_is_ineligible) :-
    base_profile(Base),
    with_value(processing_only_on_controller_instructions, false, Base, Conduct),
    with_value(processing_required_by_union_or_member_state_law, attested(false, attestation(host, moment, reason, none)), Conduct, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(ineligible, [processing_only_on_controller_instructions], [cite(eu_reg_2016_679_art_29)])).
test(article_29_false_law_true_is_eligible) :-
    base_profile(Base),
    with_value(processing_only_on_controller_instructions, false, Base, Conduct),
    with_value(processing_required_by_union_or_member_state_law, attested(true, attestation(host, moment, reason, none)), Conduct, Profile),
    processor_contract_status(Profile, eligible).
test(checklist_never_lists_article_29) :-
    base_profile(Base),
    with_value(processing_only_on_controller_instructions, false, Base, Profile),
    contract_checklist(Base, Expected),
    contract_checklist(Profile, Items),
    Items == Expected.
test(checklist_item_carries_its_citation) :-
    base_profile(Profile),
    contract_checklist(Profile, Items),
    member(checklist_item(stipulates_security_measures, cite(eu_reg_2016_679_art_28_3_c), met), Items).
test(unknown_key_is_an_input_problem) :-
    base_profile(Base),
    decide_processor_contract([attribute(colour, red)|Base], processor_contract_verdict(input_problems([unknown_key(colour)]), [], [])).
test(input_problem_checklist_is_empty) :-
    base_profile(Base),
    contract_checklist([attribute(colour, red)|Base], []).
test(absent_standard_clauses_are_recorded) :-
    base_profile(Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, absent)]).
test(attested_standard_clauses_are_recorded_as_given) :-
    base_profile(Base),
    with_value(standard_clauses_adopted, attested(true, attestation(host, moment, reason, none)), Base, Profile),
    processor_contract_outside_facts(Profile, [outside_fact(standard_clauses_adopted, attested(true, attestation(host, moment, reason, none)))]),
    processor_contract_status(Profile, eligible).

test(complete_contract_is_not_ineligible, fail) :-
    base_profile(Profile),
    processor_contract_status(Profile, ineligible).
test(not_on_behalf_is_not_eligible, fail) :-
    base_profile(Base),
    with_value(processing_on_behalf_of_controller, false, Base, Profile),
    processor_contract_status(Profile, eligible).
test(missing_audit_clause_is_not_eligible, fail) :-
    base_profile(Base),
    with_value(stipulates_information_and_audit_rights, false, Base, Profile),
    processor_contract_status(Profile, eligible).
