% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [decide_gdpr_representation_and_suspension/2, gdpr_representation_and_suspension_status/2, gdpr_representation_and_suspension_checklist/2, gdpr_representation_and_suspension_decision_resolvable/1, gdpr_representation_and_suspension_status_values/1, mandated_representation/5, representation_without_mandate/5, court_contact_duty/3, court_suspension_option/3, court_declining_jurisdiction_option/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_kernel, [gdpr_representation_and_suspension_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_citations, [implements/1]).

gdpr_representation_and_suspension_status_values([may_act_on_mandate, may_not_act_on_mandate, may_act_without_mandate, may_not_act_without_mandate, contact_duty_applies, contact_duty_does_not_apply, may_suspend_proceedings, suspension_not_available, may_decline_jurisdiction, declining_jurisdiction_not_available]).

condition_row(mandate, body_is_not_for_profit, crisp, true, cite(eu_reg_2016_679_art_80_1)).
condition_row(mandate, body_properly_constituted_under_member_state_law, judgement, true, cite(eu_reg_2016_679_art_80_1)).
condition_row(mandate, body_statutory_objectives_in_public_interest, judgement, true, cite(eu_reg_2016_679_art_80_1)).
condition_row(mandate, body_active_in_protection_of_data_subjects_rights_and_freedoms, judgement, true, cite(eu_reg_2016_679_art_80_1)).
condition_row(mandate, data_subject_mandated_the_body, crisp, true, cite(eu_reg_2016_679_art_80_1)).
condition_row(mandate_compensation, member_state_law_provides_for_mandated_compensation_claims, outside, true, cite(eu_reg_2016_679_art_80_1)).
condition_row(without_mandate, body_is_not_for_profit, crisp, true, cite(eu_reg_2016_679_art_80_2)).
condition_row(without_mandate, body_properly_constituted_under_member_state_law, judgement, true, cite(eu_reg_2016_679_art_80_2)).
condition_row(without_mandate, body_statutory_objectives_in_public_interest, judgement, true, cite(eu_reg_2016_679_art_80_2)).
condition_row(without_mandate, body_active_in_protection_of_data_subjects_rights_and_freedoms, judgement, true, cite(eu_reg_2016_679_art_80_2)).
condition_row(without_mandate, member_state_law_provides_for_the_action_without_mandate, outside, true, cite(eu_reg_2016_679_art_80_2)).
condition_row(without_mandate, body_considers_data_subject_rights_infringed_by_processing, crisp, true, cite(eu_reg_2016_679_art_80_2)).
condition_row(contact, court_is_competent_court, crisp, true, cite(eu_reg_2016_679_art_81_1)).
condition_row(contact, court_has_information_on_proceedings_pending_in_another_member_state, crisp, true, cite(eu_reg_2016_679_art_81_1)).
condition_row(contact, other_proceedings_concern_same_controller_or_processor, crisp, true, cite(eu_reg_2016_679_art_81_1)).
condition_row(contact, other_proceedings_concern_same_subject_matter, judgement, true, cite(eu_reg_2016_679_art_81_1)).
condition_row(suspension, court_is_competent_court, crisp, true, cite(eu_reg_2016_679_art_81_2)).
condition_row(suspension, other_proceedings_pending_in_court_of_another_member_state, crisp, true, cite(eu_reg_2016_679_art_81_2)).
condition_row(suspension, other_proceedings_concern_same_controller_or_processor, crisp, true, cite(eu_reg_2016_679_art_81_2)).
condition_row(suspension, other_proceedings_concern_same_subject_matter, judgement, true, cite(eu_reg_2016_679_art_81_2)).
condition_row(suspension, court_is_court_first_seized, crisp, false, cite(eu_reg_2016_679_art_81_2)).
condition_row(declining, other_proceedings_pending_in_court_of_another_member_state, crisp, true, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, other_proceedings_concern_same_controller_or_processor, crisp, true, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, other_proceedings_concern_same_subject_matter, judgement, true, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, court_is_court_first_seized, crisp, false, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, other_proceedings_pending_at_first_instance, crisp, true, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, party_applied_for_court_to_decline_jurisdiction, crisp, true, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, court_first_seized_has_jurisdiction_over_the_actions, outside, true, cite(eu_reg_2016_679_art_81_3)).
condition_row(declining, law_of_court_first_seized_permits_consolidation, outside, true, cite(eu_reg_2016_679_art_81_3)).

action_row(lodge_complaint_under_article_77, other_action, cite(eu_reg_2016_679_art_80_1)).
action_row(exercise_rights_under_article_78, other_action, cite(eu_reg_2016_679_art_80_1)).
action_row(exercise_right_under_article_79, other_action, cite(eu_reg_2016_679_art_80_1)).
action_row(receive_compensation_under_article_82, compensation_action, cite(eu_reg_2016_679_art_80_1)).

mandate_scopes(other_action, [mandate], standard).
mandate_scopes(compensation_action, [mandate, mandate_compensation], refer_first).

outside_fact_row(member_state_law_provides_for_mandated_compensation_claims, cite(eu_reg_2016_679_art_80_1), cite(member_state_law_on_mandated_compensation_claims_statement)).
outside_fact_row(member_state_law_provides_for_the_action_without_mandate, cite(eu_reg_2016_679_art_80_2), cite(member_state_law_on_action_without_mandate_statement)).
outside_fact_row(court_first_seized_has_jurisdiction_over_the_actions, cite(eu_reg_2016_679_art_81_3), cite(court_first_seized_jurisdiction_statement)).
outside_fact_row(law_of_court_first_seized_permits_consolidation, cite(eu_reg_2016_679_art_81_3), cite(consolidation_under_law_of_court_first_seized_statement)).

query_citation(mandated_representation, cite(eu_reg_2016_679_art_80_1)).
query_citation(representation_without_mandate, cite(eu_reg_2016_679_art_80_2)).
query_citation(court_contact_duty, cite(eu_reg_2016_679_art_81_1)).
query_citation(court_suspension_option, cite(eu_reg_2016_679_art_81_2)).
query_citation(court_declining_jurisdiction_option, cite(eu_reg_2016_679_art_81_3)).

final_result(mandated_representation, positive, may_act_on_mandate).
final_result(mandated_representation, negative, may_not_act_on_mandate).
final_result(representation_without_mandate, positive, may_act_without_mandate).
final_result(representation_without_mandate, negative, may_not_act_without_mandate).
final_result(court_contact_duty, positive, contact_duty_applies).
final_result(court_contact_duty, negative, contact_duty_does_not_apply).
final_result(court_suspension_option, positive, may_suspend_proceedings).
final_result(court_suspension_option, negative, suspension_not_available).
final_result(court_declining_jurisdiction_option, positive, may_decline_jurisdiction).
final_result(court_declining_jurisdiction_option, negative, declining_jurisdiction_not_available).

action_known_t(Action, false) :-
    var(Action).
action_known_t(Action, Truth) :-
    nonvar(Action),
    memberd_t(Action, [lodge_complaint_under_article_77, exercise_rights_under_article_78, exercise_right_under_article_79, receive_compensation_under_article_82], Truth).

action_problems(true, []).
action_problems(false, [wrong_type(action)]).

profile_and_action_problems(Profile, Action, Problems) :-
    gdpr_representation_and_suspension_input_problems(Profile, ProfileProblems),
    action_known_t(Action, Known),
    action_problems(Known, ActionProblems),
    append(ProfileProblems, ActionProblems, Problems).

mandated_representation(Profile, Action, Result, Basis, Citations) :-
    profile_and_action_problems(Profile, Action, Problems),
    mandated_after_check(Problems, Profile, Action, Result, Basis, Citations).

mandated_after_check([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
mandated_after_check([], Profile, Action, Result, Basis, Citations) :-
    implements(eu_reg_2016_679_art_80_1),
    action_row(Action, ActionClass, _),
    mandate_scopes(ActionClass, Scopes, Policy),
    scope_rows(Scopes, Rows),
    settle(Profile, mandated_representation, Rows, Policy, Result, Basis, Citations).

representation_without_mandate(Profile, Action, Result, Basis, Citations) :-
    profile_and_action_problems(Profile, Action, Problems),
    without_mandate_after_check(Problems, Profile, Action, Result, Basis, Citations).

without_mandate_after_check([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
without_mandate_after_check([], Profile, Action, Result, Basis, Citations) :-
    implements(eu_reg_2016_679_art_80_2),
    action_row(Action, ActionClass, _),
    without_mandate_by_action(ActionClass, Profile, Result, Basis, Citations).

without_mandate_by_action(compensation_action, _, may_not_act_without_mandate, [], [cite(eu_reg_2016_679_art_80_2)]) :-
    implements(eu_reg_2016_679_art_80_2).
without_mandate_by_action(other_action, Profile, Result, Basis, Citations) :-
    implements(eu_reg_2016_679_art_80_2),
    scope_rows([without_mandate], Rows),
    settle(Profile, representation_without_mandate, Rows, standard, Result, Basis, Citations).

court_contact_duty(Profile, Result, Citations) :-
    gdpr_representation_and_suspension_input_problems(Profile, Problems),
    contact_after_check(Problems, Profile, Result, Citations).

contact_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
contact_after_check([], Profile, Result, Citations) :-
    implements(eu_reg_2016_679_art_81_1),
    scope_rows([contact], Rows),
    settle(Profile, court_contact_duty, Rows, standard, Result, _, Citations).

court_suspension_option(Profile, Result, Citations) :-
    gdpr_representation_and_suspension_input_problems(Profile, Problems),
    suspension_after_check(Problems, Profile, Result, Citations).

suspension_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
suspension_after_check([], Profile, Result, Citations) :-
    implements(eu_reg_2016_679_art_81_2),
    scope_rows([suspension], Rows),
    settle(Profile, court_suspension_option, Rows, standard, Result, _, Citations).

court_declining_jurisdiction_option(Profile, Result, Basis, Citations) :-
    gdpr_representation_and_suspension_input_problems(Profile, Problems),
    declining_after_check(Problems, Profile, Result, Basis, Citations).

declining_after_check([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
declining_after_check([], Profile, Result, Basis, Citations) :-
    implements(eu_reg_2016_679_art_81_3),
    scope_rows([declining], Rows),
    settle(Profile, court_declining_jurisdiction_option, Rows, standard, Result, Basis, Citations).

scope_rows(Scopes, Rows) :-
    findall(condition(Key, Kind, Wanted, Citation), (member(Scope, Scopes), condition_row(Scope, Key, Kind, Wanted, Citation)), Rows).

kind_class(crisp, fact).
kind_class(judgement, fact).
kind_class(outside, outside).

key_state(Profile, _, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, outside, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, attested(Value, _)).
key_state(Profile, crisp, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).
key_state(Profile, judgement, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

condition_outcome(absent, _, absent).
condition_outcome(unsure, _, unsure).
condition_outcome(true, true, satisfied).
condition_outcome(false, false, satisfied).
condition_outcome(true, false, failed).
condition_outcome(false, true, failed).

row_entry(Profile, condition(Key, Kind, Wanted, _), entry(Key, Kind, Outcome)) :-
    key_state(Profile, Kind, Key, State),
    condition_outcome(State, Wanted, Outcome).

row_entries(Profile, Rows, Entries) :-
    maplist(row_entry(Profile), Rows, Entries).

same_t(Left, Right, true) :-
    Left == Right.
same_t(Left, Right, false) :-
    Left \== Right.

failed_t([], false).
failed_t([entry(_, _, Outcome)|Entries], Failed) :-
    same_t(Outcome, failed, Here),
    failed_rest(Here, Entries, Failed).

failed_rest(true, _, true).
failed_rest(false, Entries, Failed) :-
    failed_t(Entries, Failed).

first_with([], _, _, none).
first_with([entry(Key, Kind, Outcome)|Entries], Class, Wanted, Found) :-
    kind_class(Kind, EntryClass),
    same_t(EntryClass - Outcome, Class - Wanted, Matches),
    first_found(Matches, Key, Entries, Class, Wanted, Found).

first_found(true, Key, _, _, _, found(Key)).
first_found(false, _, Entries, Class, Wanted, Found) :-
    first_with(Entries, Class, Wanted, Found).

ladder(Entries, Policy, Step) :-
    failed_t(Entries, Failed),
    open_ladder(Failed, Entries, Policy, Step).

open_ladder(true, _, _, negative).
open_ladder(false, Entries, standard, Step) :-
    first_with(Entries, fact, absent, Missing),
    missing_step(Missing, Entries, Step).
open_ladder(false, Entries, refer_first, Step) :-
    first_with(Entries, outside, absent, Outside),
    refer_first_step(Outside, Entries, Step).

refer_first_step(found(Key), _, referral(Key)).
refer_first_step(none, Entries, Step) :-
    open_ladder(false, Entries, standard, Step).

missing_step(found(Key), _, missing(Key)).
missing_step(none, Entries, Step) :-
    first_with(Entries, outside, absent, Outside),
    outside_step(Outside, Entries, Step).

outside_step(found(Key), _, referral(Key)).
outside_step(none, Entries, Step) :-
    first_with(Entries, fact, unsure, Unsure),
    unsure_step(Unsure, Step).

unsure_step(found(Key), unsure(Key)).
unsure_step(none, positive).

settle(Profile, Query, Rows, Policy, Result, Basis, Citations) :-
    row_entries(Profile, Rows, Entries),
    ladder(Entries, Policy, Step),
    step_answer(Step, Profile, Query, Rows, Result, Basis, Citations).

step_answer(positive, Profile, Query, Rows, Result, Basis, [Citation]) :-
    final_result(Query, positive, Result),
    query_citation(Query, Citation),
    outside_keys(Rows, Keys),
    basis(Profile, Keys, Basis).
step_answer(negative, Profile, Query, Rows, Result, Basis, [Citation]) :-
    final_result(Query, negative, Result),
    query_citation(Query, Citation),
    outside_keys(Rows, Keys),
    basis(Profile, Keys, Basis).
step_answer(missing(Key), _, _, _, indeterminate([Key]), [], []).
step_answer(referral(Key), _, _, _, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on([Key - absent])]), [], []) :-
    outside_fact_row(Key, Citation, Target).
step_answer(unsure(Key), Profile, Query, Rows, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), [], []) :-
    query_citation(Query, Citation),
    judgement_pairs(Profile, Rows, Pairs).

outside_keys(Rows, Keys) :-
    findall(Key, member(condition(Key, outside, _, _), Rows), Keys).

basis(_, [], []).
basis(Profile, [Key|Keys], Basis) :-
    profile_lacks(Profile, Key),
    basis(Profile, Keys, Basis).
basis(Profile, [Key|Keys], [outside_fact(Key, Attested)|Basis]) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Attested),
    basis(Profile, Keys, Basis).

judgement_pairs(_, [], []).
judgement_pairs(Profile, [condition(_, crisp, _, _)|Rows], Pairs) :-
    judgement_pairs(Profile, Rows, Pairs).
judgement_pairs(Profile, [condition(_, outside, _, _)|Rows], Pairs) :-
    judgement_pairs(Profile, Rows, Pairs).
judgement_pairs(Profile, [condition(Key, judgement, _, _)|Rows], Pairs) :-
    key_state(Profile, judgement, Key, State),
    judgement_pairs(Profile, Rows, Rest),
    judgement_pair(State, Key, Rest, Pairs).

judgement_pair(absent, _, Rest, Rest).
judgement_pair(true, Key, Rest, [Key - true|Rest]).
judgement_pair(false, Key, Rest, [Key - false|Rest]).
judgement_pair(unsure, Key, Rest, [Key - unsure|Rest]).

decide_gdpr_representation_and_suspension(mandated_representation(Profile, Action), gdpr_representation_and_suspension_verdict(Result, Citations)) :-
    mandated_representation(Profile, Action, Result, _, Citations).
decide_gdpr_representation_and_suspension(representation_without_mandate(Profile, Action), gdpr_representation_and_suspension_verdict(Result, Citations)) :-
    representation_without_mandate(Profile, Action, Result, _, Citations).
decide_gdpr_representation_and_suspension(court_contact_duty(Profile), gdpr_representation_and_suspension_verdict(Result, Citations)) :-
    court_contact_duty(Profile, Result, Citations).
decide_gdpr_representation_and_suspension(court_suspension_option(Profile), gdpr_representation_and_suspension_verdict(Result, Citations)) :-
    court_suspension_option(Profile, Result, Citations).
decide_gdpr_representation_and_suspension(court_declining_jurisdiction_option(Profile), gdpr_representation_and_suspension_verdict(Result, Citations)) :-
    court_declining_jurisdiction_option(Profile, Result, _, Citations).

gdpr_representation_and_suspension_status(Request, Status) :-
    decide_gdpr_representation_and_suspension(Request, gdpr_representation_and_suspension_verdict(Status, _Citations)).

gdpr_representation_and_suspension_decision_resolvable(Request) :-
    decide_gdpr_representation_and_suspension(Request, _Verdict).

gdpr_representation_and_suspension_checklist(Request, Items) :-
    request_parts(Request, Profile, LeadItems, Rows),
    gdpr_representation_and_suspension_input_problems(Profile, []),
    row_entries(Profile, Rows, Entries),
    maplist(checklist_item, Rows, Entries, RowItems),
    append(LeadItems, RowItems, Items).

request_parts(mandated_representation(Profile, Action), Profile, [item(action, met, Citation)], Rows) :-
    implements(eu_reg_2016_679_art_80_1),
    action_row(Action, ActionClass, Citation),
    mandate_scopes(ActionClass, Scopes, _),
    scope_rows(Scopes, Rows).
request_parts(representation_without_mandate(Profile, Action), Profile, [item(action, met, cite(eu_reg_2016_679_art_80_2))], Rows) :-
    implements(eu_reg_2016_679_art_80_2),
    action_row(Action, other_action, _),
    scope_rows([without_mandate], Rows).
request_parts(representation_without_mandate(Profile, Action), Profile, [item(action, unmet(not_named_in_article_80_2), cite(eu_reg_2016_679_art_80_2))], []) :-
    implements(eu_reg_2016_679_art_80_2),
    action_row(Action, compensation_action, _).
request_parts(court_contact_duty(Profile), Profile, [], Rows) :-
    scope_rows([contact], Rows).
request_parts(court_suspension_option(Profile), Profile, [], Rows) :-
    scope_rows([suspension], Rows).
request_parts(court_declining_jurisdiction_option(Profile), Profile, [], Rows) :-
    scope_rows([declining], Rows).

checklist_item(condition(Key, _, _, Citation), entry(Key, _, Outcome), item(Key, Status, Citation)) :-
    checklist_status(Outcome, Key, Status).

checklist_status(satisfied, _, met).
checklist_status(failed, Key, unmet(Key)).
checklist_status(absent, Key, unknown([Key])).
checklist_status(unsure, Key, unknown([Key])).

sample_true(attested(true, attestation(host, moment, reason, none))).

sample_false(attested(false, attestation(host, moment, reason, none))).

body_profile([attribute(body_is_not_for_profit, true), attribute(body_properly_constituted_under_member_state_law, true), attribute(body_statutory_objectives_in_public_interest, true), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, true)]).

test(mandate_for_a_complaint_may_act) :-
    body_profile(Body),
    append(Body, [attribute(data_subject_mandated_the_body, true)], Profile),
    findall(Result - Basis - Citations, mandated_representation(Profile, lodge_complaint_under_article_77, Result, Basis, Citations), Answers),
    Answers == [may_act_on_mandate - [] - [cite(eu_reg_2016_679_art_80_1)]].
test(mandate_without_mandate_may_not_act) :-
    body_profile(Body),
    append(Body, [attribute(data_subject_mandated_the_body, false)], Profile),
    mandated_representation(Profile, exercise_rights_under_article_78, may_not_act_on_mandate, [], [cite(eu_reg_2016_679_art_80_1)]).
test(mandate_for_compensation_shows_the_basis) :-
    sample_true(Attested),
    body_profile(Body),
    append(Body, [attribute(data_subject_mandated_the_body, true), attribute(member_state_law_provides_for_mandated_compensation_claims, Attested)], Profile),
    mandated_representation(Profile, receive_compensation_under_article_82, may_act_on_mandate, [outside_fact(member_state_law_provides_for_mandated_compensation_claims, Attested)], [cite(eu_reg_2016_679_art_80_1)]).
test(mandate_for_compensation_attested_false_is_refused) :-
    sample_false(Attested),
    body_profile(Body),
    append(Body, [attribute(data_subject_mandated_the_body, true), attribute(member_state_law_provides_for_mandated_compensation_claims, Attested)], Profile),
    mandated_representation(Profile, receive_compensation_under_article_82, may_not_act_on_mandate, [outside_fact(member_state_law_provides_for_mandated_compensation_claims, Attested)], [cite(eu_reg_2016_679_art_80_1)]).
test(compensation_law_absent_is_referred_before_a_missing_key) :-
    findall(Result, mandated_representation([], receive_compensation_under_article_82, Result, _, _), Results),
    Results == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_1), cite(member_state_law_on_mandated_compensation_claims_statement)), [resolution(cite(member_state_law_on_mandated_compensation_claims_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_mandated_compensation_claims - absent])])].
test(compensation_refused_on_a_false_mandate_despite_absent_law) :-
    mandated_representation([attribute(data_subject_mandated_the_body, false)], receive_compensation_under_article_82, may_not_act_on_mandate, [], [cite(eu_reg_2016_679_art_80_1)]).
test(the_first_missing_key_is_named) :-
    mandated_representation([attribute(data_subject_mandated_the_body, true)], exercise_right_under_article_79, indeterminate([body_is_not_for_profit]), [], []).
test(an_unsure_judgement_goes_to_a_lawyer) :-
    Profile = [attribute(body_is_not_for_profit, true), attribute(body_properly_constituted_under_member_state_law, true), attribute(body_statutory_objectives_in_public_interest, unsure), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, unsure), attribute(data_subject_mandated_the_body, true)],
    mandated_representation(Profile, lodge_complaint_under_article_77, needs_legal_review(open_textured(body_statutory_objectives_in_public_interest, cite(eu_reg_2016_679_art_80_1)), [inputs_relied_on([body_properly_constituted_under_member_state_law - true, body_statutory_objectives_in_public_interest - unsure, body_active_in_protection_of_data_subjects_rights_and_freedoms - unsure])]), [], []).
test(an_unknown_action_is_an_input_problem) :-
    findall(Result, mandated_representation([], appeal, Result, _, _), Results),
    Results == [input_problems([wrong_type(action)])].
test(an_unbound_action_is_an_input_problem_once) :-
    findall(Result, mandated_representation([], _, Result, _, _), Results),
    Results == [input_problems([wrong_type(action)])].
test(profile_problems_come_before_the_action_problem) :-
    representation_without_mandate(not_a_list, appeal, input_problems([wrong_type(profile), wrong_type(action)]), [], []).
test(compensation_without_mandate_is_never_open) :-
    findall(Result - Basis - Citations, representation_without_mandate([], receive_compensation_under_article_82, Result, Basis, Citations), Answers),
    Answers == [may_not_act_without_mandate - [] - [cite(eu_reg_2016_679_art_80_2)]].
test(without_mandate_all_met_may_act) :-
    sample_true(Attested),
    body_profile(Body),
    append(Body, [attribute(member_state_law_provides_for_the_action_without_mandate, Attested), attribute(body_considers_data_subject_rights_infringed_by_processing, true)], Profile),
    representation_without_mandate(Profile, lodge_complaint_under_article_77, may_act_without_mandate, [outside_fact(member_state_law_provides_for_the_action_without_mandate, Attested)], [cite(eu_reg_2016_679_art_80_2)]).
test(without_mandate_names_a_missing_key_before_referring) :-
    body_profile(Body),
    representation_without_mandate(Body, exercise_rights_under_article_78, indeterminate([body_considers_data_subject_rights_infringed_by_processing]), [], []).
test(without_mandate_refers_an_absent_law_before_an_unsure_judgement) :-
    Profile = [attribute(body_is_not_for_profit, true), attribute(body_properly_constituted_under_member_state_law, unsure), attribute(body_statutory_objectives_in_public_interest, true), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, true), attribute(body_considers_data_subject_rights_infringed_by_processing, true)],
    representation_without_mandate(Profile, exercise_right_under_article_79, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_2), cite(member_state_law_on_action_without_mandate_statement)), [resolution(cite(member_state_law_on_action_without_mandate_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_the_action_without_mandate - absent])]), [], []).
test(contact_duty_applies) :-
    Profile = [attribute(body_is_not_for_profit, false), attribute(court_is_competent_court, true), attribute(court_has_information_on_proceedings_pending_in_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true)],
    findall(Result - Citations, court_contact_duty(Profile, Result, Citations), Answers),
    Answers == [contact_duty_applies - [cite(eu_reg_2016_679_art_81_1)]].
test(contact_duty_names_missing_information) :-
    court_contact_duty([attribute(court_is_competent_court, true)], indeterminate([court_has_information_on_proceedings_pending_in_another_member_state]), []).
test(contact_duty_does_not_apply_for_another_controller) :-
    court_contact_duty([attribute(other_proceedings_concern_same_controller_or_processor, false)], contact_duty_does_not_apply, [cite(eu_reg_2016_679_art_81_1)]).
test(contact_duty_unsure_subject_matter) :-
    Profile = [attribute(court_is_competent_court, true), attribute(court_has_information_on_proceedings_pending_in_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, unsure)],
    court_contact_duty(Profile, needs_legal_review(open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_1)), [inputs_relied_on([other_proceedings_concern_same_subject_matter - unsure])]), []).
test(the_court_first_seized_cannot_suspend) :-
    court_suspension_option([attribute(court_is_court_first_seized, true)], suspension_not_available, [cite(eu_reg_2016_679_art_81_2)]).
test(a_later_court_may_suspend) :-
    Profile = [attribute(court_is_competent_court, true), attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true), attribute(court_is_court_first_seized, false)],
    court_suspension_option(Profile, may_suspend_proceedings, [cite(eu_reg_2016_679_art_81_2)]).
test(a_court_may_decline_jurisdiction) :-
    sample_true(Attested),
    Profile = [attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true), attribute(court_is_court_first_seized, false), attribute(other_proceedings_pending_at_first_instance, true), attribute(party_applied_for_court_to_decline_jurisdiction, true), attribute(court_first_seized_has_jurisdiction_over_the_actions, Attested), attribute(law_of_court_first_seized_permits_consolidation, Attested)],
    findall(Result - Basis - Citations, court_declining_jurisdiction_option(Profile, Result, Basis, Citations), Answers),
    Answers == [may_decline_jurisdiction - [outside_fact(court_first_seized_has_jurisdiction_over_the_actions, Attested), outside_fact(law_of_court_first_seized_permits_consolidation, Attested)] - [cite(eu_reg_2016_679_art_81_3)]].
test(declining_refers_the_jurisdiction_statement_first) :-
    Profile = [attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, unsure), attribute(court_is_court_first_seized, false), attribute(other_proceedings_pending_at_first_instance, true), attribute(party_applied_for_court_to_decline_jurisdiction, true)],
    court_declining_jurisdiction_option(Profile, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(court_first_seized_jurisdiction_statement)), [resolution(cite(court_first_seized_jurisdiction_statement), not_attempted), inputs_relied_on([court_first_seized_has_jurisdiction_over_the_actions - absent])]), [], []).
test(declining_with_consolidation_attested_false_shows_the_basis) :-
    sample_false(Attested),
    court_declining_jurisdiction_option([attribute(law_of_court_first_seized_permits_consolidation, Attested)], declining_jurisdiction_not_available, [outside_fact(law_of_court_first_seized_permits_consolidation, Attested)], [cite(eu_reg_2016_679_art_81_3)]).
test(a_bare_value_for_an_outside_fact_is_an_input_problem) :-
    court_declining_jurisdiction_option([attribute(law_of_court_first_seized_permits_consolidation, true)], input_problems([wrong_type(law_of_court_first_seized_permits_consolidation)]), [], []).
test(the_checklist_cites_each_item) :-
    gdpr_representation_and_suspension_checklist(court_contact_duty([attribute(court_is_competent_court, true)]), Items),
    Items == [item(court_is_competent_court, met, cite(eu_reg_2016_679_art_81_1)), item(court_has_information_on_proceedings_pending_in_another_member_state, unknown([court_has_information_on_proceedings_pending_in_another_member_state]), cite(eu_reg_2016_679_art_81_1)), item(other_proceedings_concern_same_controller_or_processor, unknown([other_proceedings_concern_same_controller_or_processor]), cite(eu_reg_2016_679_art_81_1)), item(other_proceedings_concern_same_subject_matter, unknown([other_proceedings_concern_same_subject_matter]), cite(eu_reg_2016_679_art_81_1))].
test(the_facade_verdict) :-
    decide_gdpr_representation_and_suspension(court_suspension_option([attribute(court_is_court_first_seized, true)]), gdpr_representation_and_suspension_verdict(suspension_not_available, [cite(eu_reg_2016_679_art_81_2)])).

test(mandate_for_a_complaint_is_not_refused, fail) :-
    body_profile(Body),
    append(Body, [attribute(data_subject_mandated_the_body, true)], Profile),
    mandated_representation(Profile, lodge_complaint_under_article_77, may_not_act_on_mandate, _, _).
test(compensation_law_absent_is_not_named_missing, fail) :-
    mandated_representation([], receive_compensation_under_article_82, indeterminate(_), _, _).
test(the_court_first_seized_is_not_offered_suspension, fail) :-
    court_suspension_option([attribute(court_is_court_first_seized, true)], may_suspend_proceedings, _).
