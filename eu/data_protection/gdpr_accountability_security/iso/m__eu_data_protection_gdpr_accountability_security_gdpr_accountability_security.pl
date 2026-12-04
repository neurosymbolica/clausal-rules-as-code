% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [decide_gdpr_accountability_security/2, gdpr_accountability_security_status/2, gdpr_accountability_security_checklist/2, gdpr_accountability_security_decision_resolvable/1, gdpr_accountability_security_status_values/1, duty_status/5, non_binding_items/3, joint_controller_arrangement/3, joint_controller_arrangement_content/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).

gdpr_accountability_security_status_values([all_duties_met, duties_unresolved, a_duty_not_met]).

duty_order([accountability, controller_measures, data_protection_policies, data_protection_by_design, data_protection_by_default, security_of_processing, processing_on_instructions]).

duty_rule(accountability, accountability_demonstrated, [cite(eu_reg_2016_679_art_5_2)], controller_compliance_demonstration) :-
    implements(eu_reg_2016_679_art_5_2).
duty_rule(controller_measures, controller_measures_implemented_and_reviewed, [cite(eu_reg_2016_679_art_24_1)], controller_measures_statement) :-
    implements(eu_reg_2016_679_art_24_1).
duty_rule(data_protection_policies, data_protection_policies_implemented, [cite(eu_reg_2016_679_art_24_2)], data_protection_policies_statement) :-
    implements(eu_reg_2016_679_art_24_2).
duty_rule(data_protection_by_design, by_design_measures_implemented, [cite(eu_reg_2016_679_art_25_1)], by_design_measures_statement) :-
    implements(eu_reg_2016_679_art_25_1).
duty_rule(data_protection_by_default, by_default_only_necessary_data_processed, [cite(eu_reg_2016_679_art_25_2)], by_default_necessity_statement) :-
    implements(eu_reg_2016_679_art_25_2).
duty_rule(security_of_processing, security_level_appropriate_to_risk, [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)], security_level_statement) :-
    implements(eu_reg_2016_679_art_32_1).
duty_rule(processing_on_instructions, authorised_persons_process_only_on_instructions, [cite(eu_reg_2016_679_art_32_4)], processing_instructions_statement) :-
    implements(eu_reg_2016_679_art_32_4).

by_default_cut_keys([by_default_amount_collected_limited_to_necessary - outside_fact, by_default_extent_of_processing_limited_to_necessary - outside_fact, by_default_storage_period_limited_to_necessary - outside_fact, by_default_accessibility_limited_to_necessary - outside_fact, by_default_not_accessible_to_indefinite_number_without_intervention - crisp]).

non_binding_row(accountability_principles, lawfulness_fairness_transparency, cite(eu_reg_2016_679_art_5_1_a)).
non_binding_row(accountability_principles, purpose_limitation, cite(eu_reg_2016_679_art_5_1_b)).
non_binding_row(accountability_principles, data_minimisation, cite(eu_reg_2016_679_art_5_1_c)).
non_binding_row(accountability_principles, accuracy, cite(eu_reg_2016_679_art_5_1_d)).
non_binding_row(accountability_principles, storage_limitation, cite(eu_reg_2016_679_art_5_1_e)).
non_binding_row(accountability_principles, integrity_and_confidentiality, cite(eu_reg_2016_679_art_5_1_f)).
non_binding_row(security_measures, pseudonymisation_and_encryption, cite(eu_reg_2016_679_art_32_1_a)).
non_binding_row(security_measures, confidentiality_integrity_availability_resilience, cite(eu_reg_2016_679_art_32_1_b)).
non_binding_row(security_measures, restore_availability_and_access, cite(eu_reg_2016_679_art_32_1_c)).
non_binding_row(security_measures, regular_testing_assessing_evaluating, cite(eu_reg_2016_679_art_32_1_d)).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, present(Value)) :-
    profile_get(Profile, ProfileKey, Value).

duty_status(Profile, DutyAtom, Result, Basis, Citations) :-
    gdpr_accountability_security_input_problems(Profile, Problems),
    checked_duty_status(Problems, Profile, DutyAtom, Result, Basis, Citations).

checked_duty_status([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
checked_duty_status([], Profile, DutyAtom, Result, Basis, Citations) :-
    duty_rule(DutyAtom, StatementKey, DutyCitations, TargetKey),
    duty_cut(DutyAtom, Profile, ByDefaultCut),
    duty_answer(ByDefaultCut, Profile, StatementKey, DutyCitations, TargetKey, Result, Basis, Citations).

duty_cut(data_protection_by_default, Profile, ByDefaultCut) :-
    implements(eu_reg_2016_679_art_25_2),
    by_default_cut_keys(CutKeys),
    first_by_default_cut(CutKeys, Profile, ByDefaultCut).
duty_cut(DutyAtom, _, no_cut) :-
    dif(DutyAtom, data_protection_by_default).

first_by_default_cut([], _, no_cut).
first_by_default_cut([ProfileKey - KeyKind|RemainingKeys], Profile, ByDefaultCut) :-
    key_state(Profile, ProfileKey, KeyState),
    by_default_key_cut(KeyKind, KeyState, ProfileKey, KeyCut),
    continue_by_default_cut(KeyCut, RemainingKeys, Profile, ByDefaultCut).

continue_by_default_cut(no_cut, RemainingKeys, Profile, ByDefaultCut) :-
    first_by_default_cut(RemainingKeys, Profile, ByDefaultCut).
continue_by_default_cut(cut(ProfileKey, Basis), _, _, cut(ProfileKey, Basis)).

by_default_key_cut(_, absent, _, no_cut) :-
    implements(eu_reg_2016_679_art_25_2).
by_default_key_cut(outside_fact, present(attested(true, _)), _, no_cut) :-
    implements(eu_reg_2016_679_art_25_2).
by_default_key_cut(outside_fact, present(attested(false, Attestation)), ProfileKey, cut(ProfileKey, [outside_fact(ProfileKey, attested(false, Attestation))])) :-
    implements(eu_reg_2016_679_art_25_2).
by_default_key_cut(crisp, present(true), _, no_cut) :-
    implements(eu_reg_2016_679_art_25_2).
by_default_key_cut(crisp, present(false), ProfileKey, cut(ProfileKey, [])) :-
    implements(eu_reg_2016_679_art_25_2).

duty_answer(cut(_, Basis), _, _, _, _, not_met, Basis, [cite(eu_reg_2016_679_art_25_2)]) :-
    implements(eu_reg_2016_679_art_25_2).
duty_answer(no_cut, Profile, StatementKey, DutyCitations, TargetKey, Result, Basis, Citations) :-
    key_state(Profile, StatementKey, StatementState),
    statement_answer(StatementState, StatementKey, DutyCitations, TargetKey, Result, Basis, Citations).

statement_answer(absent, StatementKey, [cite(ReferralCitation)|_], TargetKey, needs_legal_review(cross_reference_unresolved(cite(ReferralCitation), cite(TargetKey)), [resolution(cite(TargetKey), not_attempted), inputs_relied_on([StatementKey - absent])]), [], []).
statement_answer(present(attested(true, Attestation)), StatementKey, DutyCitations, _, met, [outside_fact(StatementKey, attested(true, Attestation))], DutyCitations).
statement_answer(present(attested(false, Attestation)), StatementKey, DutyCitations, _, not_met, [outside_fact(StatementKey, attested(false, Attestation))], DutyCitations).

non_binding_items(Profile, Topic, Items) :-
    gdpr_accountability_security_input_problems(Profile, Problems),
    checked_non_binding_items(Problems, Topic, Items).

checked_non_binding_items([Problem|Problems], _, input_problems([Problem|Problems])).
checked_non_binding_items([], Topic, Items) :-
    topic_items(Topic, Items).

topic_items(accountability_principles, Items) :-
    implements(eu_reg_2016_679_art_5_2),
    findall(non_binding_item(ItemName, CitationTerm), non_binding_row(accountability_principles, ItemName, CitationTerm), Items).
topic_items(security_measures, Items) :-
    implements(eu_reg_2016_679_art_32_1),
    findall(non_binding_item(ItemName, CitationTerm), non_binding_row(security_measures, ItemName, CitationTerm), Items).

joint_controller_arrangement(Profile, Result, Citations) :-
    gdpr_accountability_security_input_problems(Profile, Problems),
    checked_joint_arrangement(Problems, Profile, Result, Citations).

checked_joint_arrangement([Problem|Problems], _, input_problems([Problem|Problems]), []).
checked_joint_arrangement([], Profile, Result, Citations) :-
    key_state(Profile, controllers_jointly_determine_purposes_and_means, JointState),
    joint_answer(JointState, Profile, Result, Citations).

joint_answer(absent, _, indeterminate([controllers_jointly_determine_purposes_and_means]), []) :-
    implements(eu_reg_2016_679_art_26_1).
joint_answer(present(false), _, not_joint_controllers, [cite(eu_reg_2016_679_art_26_1)]) :-
    implements(eu_reg_2016_679_art_26_1).
joint_answer(present(true), Profile, Result, Citations) :-
    law_answer(true, Profile, Result, Citations).
joint_answer(present(unsure), Profile, Result, Citations) :-
    law_answer(unsure, Profile, Result, Citations).

law_answer(JointValue, Profile, Result, Citations) :-
    key_state(Profile, responsibilities_set_by_union_or_member_state_law, LawState),
    law_state_answer(LawState, JointValue, Profile, Result, Citations).

law_state_answer(absent, _, _, indeterminate([responsibilities_set_by_union_or_member_state_law]), []) :-
    implements(eu_reg_2016_679_art_26_1).
law_state_answer(present(true), unsure, _, needs_legal_review(open_textured(controllers_jointly_determine_purposes_and_means, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([controllers_jointly_determine_purposes_and_means - unsure])]), []) :-
    implements(eu_reg_2016_679_art_26_1).
law_state_answer(present(true), true, _, arrangement_not_required, [cite(eu_reg_2016_679_art_26_1)]) :-
    implements(eu_reg_2016_679_art_26_1).
law_state_answer(present(false), JointValue, Profile, Result, Citations) :-
    key_state(Profile, arrangement_between_controllers_exists, ArrangementState),
    arrangement_answer(ArrangementState, JointValue, Result, Citations).

arrangement_answer(absent, _, indeterminate([arrangement_between_controllers_exists]), []) :-
    implements(eu_reg_2016_679_art_26_1).
arrangement_answer(present(_), unsure, needs_legal_review(open_textured(controllers_jointly_determine_purposes_and_means, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([controllers_jointly_determine_purposes_and_means - unsure])]), []) :-
    implements(eu_reg_2016_679_art_26_1).
arrangement_answer(present(true), true, arrangement_in_place, [cite(eu_reg_2016_679_art_26_1)]) :-
    implements(eu_reg_2016_679_art_26_1).
arrangement_answer(present(false), true, arrangement_missing, [cite(eu_reg_2016_679_art_26_1)]) :-
    implements(eu_reg_2016_679_art_26_1).

joint_controller_arrangement_content(Profile, Result, Basis, Citations) :-
    gdpr_accountability_security_input_problems(Profile, Problems),
    checked_arrangement_content(Problems, Profile, Result, Basis, Citations).

checked_arrangement_content([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
checked_arrangement_content([], Profile, Result, Basis, Citations) :-
    key_state(Profile, essence_of_arrangement_made_available, EssenceState),
    content_answer(EssenceState, Profile, Result, Basis, Citations).

content_answer(present(false), _, content_requirements_not_met, [], [cite(eu_reg_2016_679_art_26_2)]) :-
    implements(eu_reg_2016_679_art_26_2).
content_answer(present(true), Profile, Result, Basis, Citations) :-
    key_state(Profile, arrangement_reflects_roles_and_relationships, ReflectsState),
    content_with_essence(ReflectsState, Result, Basis, Citations).
content_answer(absent, Profile, Result, Basis, Citations) :-
    key_state(Profile, arrangement_reflects_roles_and_relationships, ReflectsState),
    content_without_essence(ReflectsState, Result, Basis, Citations).

content_with_essence(present(attested(false, Attestation)), content_requirements_not_met, [outside_fact(arrangement_reflects_roles_and_relationships, attested(false, Attestation))], [cite(eu_reg_2016_679_art_26_2)]) :-
    implements(eu_reg_2016_679_art_26_2).
content_with_essence(absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_26_2), cite(arrangement_roles_statement)), [resolution(cite(arrangement_roles_statement), not_attempted), inputs_relied_on([arrangement_reflects_roles_and_relationships - absent])]), [], []) :-
    implements(eu_reg_2016_679_art_26_2).
content_with_essence(present(attested(true, Attestation)), content_requirements_met, [outside_fact(arrangement_reflects_roles_and_relationships, attested(true, Attestation))], [cite(eu_reg_2016_679_art_26_2)]) :-
    implements(eu_reg_2016_679_art_26_2).

content_without_essence(present(attested(false, Attestation)), content_requirements_not_met, [outside_fact(arrangement_reflects_roles_and_relationships, attested(false, Attestation))], [cite(eu_reg_2016_679_art_26_2)]) :-
    implements(eu_reg_2016_679_art_26_2).
content_without_essence(present(attested(true, _)), indeterminate([essence_of_arrangement_made_available]), [], []) :-
    implements(eu_reg_2016_679_art_26_2).
content_without_essence(absent, indeterminate([essence_of_arrangement_made_available]), [], []) :-
    implements(eu_reg_2016_679_art_26_2).

duty_checklist(Profile, Items) :-
    duty_order(Duties),
    maplist(duty_item(Profile), Duties, Items).

duty_item(Profile, DutyAtom, item(DutyAtom, ItemStatus, DutyCitations)) :-
    duty_rule(DutyAtom, StatementKey, DutyCitations, _),
    duty_status(Profile, DutyAtom, Result, _, _),
    item_status(Result, StatementKey, ItemStatus).

item_status(met, _, met).
item_status(not_met, _, unmet(not_met)).
item_status(needs_legal_review(_, _), StatementKey, unknown([StatementKey])).

gdpr_accountability_security_checklist(Profile, []) :-
    gdpr_accountability_security_input_problems(Profile, [_|_]).
gdpr_accountability_security_checklist(Profile, Items) :-
    gdpr_accountability_security_input_problems(Profile, []),
    duty_checklist(Profile, Items).

checklist_outcome([], all_duties_met).
checklist_outcome([item(_, ItemStatus, _)|Items], Outcome) :-
    checklist_outcome(Items, LaterOutcome),
    combine_outcome(ItemStatus, LaterOutcome, Outcome).

combine_outcome(met, LaterOutcome, LaterOutcome).
combine_outcome(unmet(_), _, a_duty_not_met).
combine_outcome(unknown(_), a_duty_not_met, a_duty_not_met).
combine_outcome(unknown(_), duties_unresolved, duties_unresolved).
combine_outcome(unknown(_), all_duties_met, duties_unresolved).

checklist_citations(Items, Citations) :-
    findall(CitationTerm, (member(item(_, _, ItemCitations), Items), member(CitationTerm, ItemCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_gdpr_accountability_security(Profile, gdpr_accountability_security_verdict(input_problems([Problem|Problems]), [])) :-
    gdpr_accountability_security_input_problems(Profile, [Problem|Problems]).
decide_gdpr_accountability_security(Profile, gdpr_accountability_security_verdict(Outcome, Citations)) :-
    gdpr_accountability_security_input_problems(Profile, []),
    duty_checklist(Profile, Items),
    checklist_outcome(Items, Outcome),
    checklist_citations(Items, Citations).

gdpr_accountability_security_status(Profile, Status) :-
    decide_gdpr_accountability_security(Profile, gdpr_accountability_security_verdict(Status, _Citations)).

gdpr_accountability_security_decision_resolvable(Profile) :-
    decide_gdpr_accountability_security(Profile, _Verdict).

true_statement(attested(true, attestation(host_system, attested_moment, reason_given, none))).

false_statement(attested(false, attestation(host_system, attested_moment, reason_given, none))).

all_true_profile(Profile) :-
    true_statement(Statement),
    Profile = [attribute(accountability_demonstrated, Statement), attribute(controller_measures_implemented_and_reviewed, Statement), attribute(data_protection_policies_implemented, Statement), attribute(by_design_measures_implemented, Statement), attribute(by_default_only_necessary_data_processed, Statement), attribute(security_level_appropriate_to_risk, Statement), attribute(authorised_persons_process_only_on_instructions, Statement)].

test(accountability_true_statement_is_met_once) :-
    true_statement(Statement),
    findall(Result - Basis - Citations, duty_status([attribute(accountability_demonstrated, Statement)], accountability, Result, Basis, Citations), Answers),
    Answers == [met - [outside_fact(accountability_demonstrated, Statement)] - [cite(eu_reg_2016_679_art_5_2)]].
test(absent_accountability_statement_refers) :-
    findall(Result - Basis - Citations, duty_status([], accountability, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_5_2), cite(controller_compliance_demonstration)), [resolution(cite(controller_compliance_demonstration), not_attempted), inputs_relied_on([accountability_demonstrated - absent])]) - [] - []].
test(security_false_statement_is_not_met_with_both_citations) :-
    false_statement(Statement),
    duty_status([attribute(security_level_appropriate_to_risk, Statement)], security_of_processing, not_met, [outside_fact(security_level_appropriate_to_risk, Statement)], [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]).
test(absent_security_statement_cites_the_first_citation) :-
    duty_status([], security_of_processing, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_32_1), cite(security_level_statement)), _), [], []).
test(false_aspect_decides_by_default_before_the_overall_statement) :-
    true_statement(TrueStatement),
    false_statement(FalseStatement),
    findall(Result - Basis - Citations, duty_status([attribute(by_default_only_necessary_data_processed, TrueStatement), attribute(by_default_storage_period_limited_to_necessary, FalseStatement)], data_protection_by_default, Result, Basis, Citations), Answers),
    Answers == [not_met - [outside_fact(by_default_storage_period_limited_to_necessary, FalseStatement)] - [cite(eu_reg_2016_679_art_25_2)]].
test(false_crisp_accessibility_fact_cuts_with_empty_basis) :-
    duty_status([attribute(by_default_not_accessible_to_indefinite_number_without_intervention, false)], data_protection_by_default, not_met, [], [cite(eu_reg_2016_679_art_25_2)]).
test(first_false_key_in_root_order_decides) :-
    false_statement(FalseStatement),
    findall(Basis, duty_status([attribute(by_default_accessibility_limited_to_necessary, FalseStatement), attribute(by_default_extent_of_processing_limited_to_necessary, FalseStatement)], data_protection_by_default, not_met, Basis, _), Bases),
    Bases == [[outside_fact(by_default_extent_of_processing_limited_to_necessary, FalseStatement)]].
test(true_aspects_without_the_overall_statement_still_refer) :-
    true_statement(Statement),
    duty_status([attribute(by_default_amount_collected_limited_to_necessary, Statement), attribute(by_default_extent_of_processing_limited_to_necessary, Statement), attribute(by_default_storage_period_limited_to_necessary, Statement), attribute(by_default_accessibility_limited_to_necessary, Statement), attribute(by_default_not_accessible_to_indefinite_number_without_intervention, true)], data_protection_by_default, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_25_2), cite(by_default_necessity_statement)), [resolution(cite(by_default_necessity_statement), not_attempted), inputs_relied_on([by_default_only_necessary_data_processed - absent])]), [], []).
test(true_aspects_leave_the_overall_statement_to_decide) :-
    false_statement(FalseStatement),
    true_statement(TrueStatement),
    duty_status([attribute(by_default_only_necessary_data_processed, FalseStatement), attribute(by_default_amount_collected_limited_to_necessary, TrueStatement)], data_protection_by_default, not_met, [outside_fact(by_default_only_necessary_data_processed, FalseStatement)], [cite(eu_reg_2016_679_art_25_2)]).
test(a_false_aspect_does_not_reach_another_duty) :-
    false_statement(FalseStatement),
    duty_status([attribute(by_default_storage_period_limited_to_necessary, FalseStatement)], security_of_processing, needs_legal_review(_, _), [], []).
test(a_listed_duty_answers_the_same_profile) :-
    duty_status([], processing_on_instructions, needs_legal_review(_, _), [], []).
test(input_problems_come_before_the_duty_is_read) :-
    duty_status([attribute(accountability_demonstrated, yes)], unknown_duty_name, input_problems([wrong_type(accountability_demonstrated)]), [], []).
test(an_unbound_attestation_part_is_an_input_problem) :-
    duty_status([attribute(accountability_demonstrated, attested(true, attestation(_, _, _, _)))], accountability, input_problems([wrong_type(accountability_demonstrated)]), [], []).
test(security_measures_list_is_one_solution) :-
    findall(Items, non_binding_items([], security_measures, Items), Answers),
    Answers == [[non_binding_item(pseudonymisation_and_encryption, cite(eu_reg_2016_679_art_32_1_a)), non_binding_item(confidentiality_integrity_availability_resilience, cite(eu_reg_2016_679_art_32_1_b)), non_binding_item(restore_availability_and_access, cite(eu_reg_2016_679_art_32_1_c)), non_binding_item(regular_testing_assessing_evaluating, cite(eu_reg_2016_679_art_32_1_d))]].
test(accountability_principles_list_has_six_items) :-
    non_binding_items([], accountability_principles, Items),
    length(Items, 6).
test(non_binding_items_report_input_problems_alone) :-
    non_binding_items([attribute(surprise_entry, true)], security_measures, input_problems([unknown_key(surprise_entry)])).
test(joint_judgement_absent_is_indeterminate) :-
    findall(Result - Citations, joint_controller_arrangement([], Result, Citations), Answers),
    Answers == [indeterminate([controllers_jointly_determine_purposes_and_means]) - []].
test(not_joint_controllers) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, false)], not_joint_controllers, [cite(eu_reg_2016_679_art_26_1)]).
test(unsure_judgement_names_the_missing_law_key) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, unsure)], indeterminate([responsibilities_set_by_union_or_member_state_law]), []).
test(law_sets_responsibilities) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, true)], arrangement_not_required, [cite(eu_reg_2016_679_art_26_1)]).
test(unsure_judgement_with_law_goes_to_a_lawyer) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, unsure), attribute(responsibilities_set_by_union_or_member_state_law, true)], needs_legal_review(open_textured(controllers_jointly_determine_purposes_and_means, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([controllers_jointly_determine_purposes_and_means - unsure])]), []).
test(arrangement_key_missing) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, false)], indeterminate([arrangement_between_controllers_exists]), []).
test(arrangement_in_place) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(arrangement_between_controllers_exists, true)], arrangement_in_place, [cite(eu_reg_2016_679_art_26_1)]).
test(arrangement_missing) :-
    joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(arrangement_between_controllers_exists, false)], arrangement_missing, [cite(eu_reg_2016_679_art_26_1)]).
test(unsure_judgement_with_all_facts_goes_to_a_lawyer) :-
    findall(Result, joint_controller_arrangement([attribute(controllers_jointly_determine_purposes_and_means, unsure), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(arrangement_between_controllers_exists, false)], Result, []), Results),
    Results == [needs_legal_review(open_textured(controllers_jointly_determine_purposes_and_means, cite(eu_reg_2016_679_art_26_1)), [inputs_relied_on([controllers_jointly_determine_purposes_and_means - unsure])])].
test(duplicate_key_is_an_input_problem) :-
    joint_controller_arrangement([attribute(arrangement_between_controllers_exists, true), attribute(arrangement_between_controllers_exists, true)], input_problems([duplicate_key(arrangement_between_controllers_exists)]), []).
test(essence_not_available_is_not_met) :-
    joint_controller_arrangement_content([attribute(essence_of_arrangement_made_available, false)], content_requirements_not_met, [], [cite(eu_reg_2016_679_art_26_2)]).
test(false_reflection_decides_before_absent_essence) :-
    false_statement(Statement),
    joint_controller_arrangement_content([attribute(arrangement_reflects_roles_and_relationships, Statement)], content_requirements_not_met, [outside_fact(arrangement_reflects_roles_and_relationships, Statement)], [cite(eu_reg_2016_679_art_26_2)]).
test(absent_essence_is_indeterminate) :-
    true_statement(Statement),
    joint_controller_arrangement_content([attribute(arrangement_reflects_roles_and_relationships, Statement)], indeterminate([essence_of_arrangement_made_available]), [], []).
test(absent_reflection_refers) :-
    joint_controller_arrangement_content([attribute(essence_of_arrangement_made_available, true)], needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_26_2), cite(arrangement_roles_statement)), [resolution(cite(arrangement_roles_statement), not_attempted), inputs_relied_on([arrangement_reflects_roles_and_relationships - absent])]), [], []).
test(content_requirements_met_once) :-
    true_statement(Statement),
    findall(Result, joint_controller_arrangement_content([attribute(essence_of_arrangement_made_available, true), attribute(arrangement_reflects_roles_and_relationships, Statement)], Result, _, _), Results),
    Results == [content_requirements_met].
test(empty_profile_leaves_duties_unresolved) :-
    gdpr_accountability_security_status([], duties_unresolved).
test(all_true_statements_meet_every_duty) :-
    all_true_profile(Profile),
    gdpr_accountability_security_status(Profile, all_duties_met).
test(one_false_aspect_gives_a_duty_not_met) :-
    all_true_profile(Profile),
    gdpr_accountability_security_status([attribute(by_default_not_accessible_to_indefinite_number_without_intervention, false)|Profile], a_duty_not_met).
test(facade_reports_input_problems) :-
    gdpr_accountability_security_status(not_a_profile, input_problems([wrong_type(profile)])).
test(checklist_has_one_cited_row_per_duty) :-
    gdpr_accountability_security_checklist([], Items),
    length(Items, 7),
    member(item(security_of_processing, unknown([security_level_appropriate_to_risk]), [cite(eu_reg_2016_679_art_32_1), cite(eu_reg_2016_679_art_32_2)]), Items).

test(an_unknown_duty_gives_no_answer, fail) :-
    duty_status([], unknown_duty_name, _, _, _).
test(an_unknown_topic_gives_no_answer, fail) :-
    non_binding_items([], unknown_topic_name, _).
test(all_true_is_not_unresolved, fail) :-
    all_true_profile(Profile),
    gdpr_accountability_security_status(Profile, duties_unresolved).
