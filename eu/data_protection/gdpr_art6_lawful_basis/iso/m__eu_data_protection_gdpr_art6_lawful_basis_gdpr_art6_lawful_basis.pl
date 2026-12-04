% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, purpose_compatibility/4, decide_gdpr_art6_lawful_basis/2, gdpr_art6_lawful_basis_status/2, gdpr_art6_lawful_basis_checklist/2, gdpr_art6_lawful_basis_decision_resolvable/1, gdpr_art6_lawful_basis_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(library(reif), [if_/3, memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_kernel, [gdpr_art6_lawful_basis_input_problems/2, contract_key_order/1, key_kind/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_citations, [implements/1, outside_fact_entry/3]).

gdpr_art6_lawful_basis_status_values([eligible, ineligible, indeterminate, needs_legal_review, input_problems]).

all_ways([way_a, way_b, way_c, way_d, way_e, way_f]).

way_basis(way_a, consent).
way_basis(way_b, contract).
way_basis(way_c, legal_obligation).
way_basis(way_d, vital_interests).
way_basis(way_e, public_interest_task).
way_basis(way_f, legitimate_interests).

way_point_citation(way_a, cite(eu_reg_2016_679_art_6_1_a)).
way_point_citation(way_b, cite(eu_reg_2016_679_art_6_1_b)).
way_point_citation(way_c, cite(eu_reg_2016_679_art_6_1_c)).
way_point_citation(way_d, cite(eu_reg_2016_679_art_6_1_d)).
way_point_citation(way_e, cite(eu_reg_2016_679_art_6_1_e)).
way_point_citation(way_f, cite(eu_reg_2016_679_art_6_1_f)).

way_holds_citation(way_a, cite(eu_reg_2016_679_art_6_1_a)).
way_holds_citation(way_b, cite(eu_reg_2016_679_art_6_1_b)).
way_holds_citation(way_c, cite(eu_reg_2016_679_art_6_1_c)).
way_holds_citation(way_c, cite(eu_reg_2016_679_art_6_3)).
way_holds_citation(way_d, cite(eu_reg_2016_679_art_6_1_d)).
way_holds_citation(way_e, cite(eu_reg_2016_679_art_6_1_e)).
way_holds_citation(way_e, cite(eu_reg_2016_679_art_6_3)).
way_holds_citation(way_f, cite(eu_reg_2016_679_art_6_1_f)).
way_holds_citation(way_f, cite(eu_reg_2016_679_art_6_1_second_subpara)).

way_fail_extra(way_c, legal_obligation_laid_down_by_law, cite(eu_reg_2016_679_art_6_3)).
way_fail_extra(way_e, public_interest_task_laid_down_by_law, cite(eu_reg_2016_679_art_6_3)).
way_fail_extra(way_f, processing_by_public_authority_in_its_tasks, cite(eu_reg_2016_679_art_6_1_second_subpara)).

open_textured_citation(contract_necessary, cite(eu_reg_2016_679_art_6_1_b)).
open_textured_citation(legal_obligation_necessary, cite(eu_reg_2016_679_art_6_1_c)).
open_textured_citation(vital_interests_necessary, cite(eu_reg_2016_679_art_6_1_d)).
open_textured_citation(public_interest_task_necessary, cite(eu_reg_2016_679_art_6_1_e)).
open_textured_citation(legitimate_interests_pursued, cite(eu_reg_2016_679_art_6_1_f)).
open_textured_citation(interests_overridden, cite(eu_reg_2016_679_art_6_1_f)).

factor_keys([link_between_purposes_taken_into_account, collection_context_taken_into_account, nature_of_data_taken_into_account, possible_consequences_taken_into_account, appropriate_safeguards_taken_into_account]).

way_requirements(way_a, [consent_given_and_conditions_met - need_attested_true]) :-
    implements(eu_reg_2016_679_art_6_1_a).
way_requirements(way_b, [contract_necessary - need_true]) :-
    implements(eu_reg_2016_679_art_6_1_b).
way_requirements(way_c, [legal_obligation_necessary - need_true, legal_obligation_laid_down_by_law - need_attested_true]) :-
    implements(eu_reg_2016_679_art_6_1_c),
    implements(eu_reg_2016_679_art_6_3).
way_requirements(way_d, [vital_interests_necessary - need_true]) :-
    implements(eu_reg_2016_679_art_6_1_d).
way_requirements(way_e, [public_interest_task_necessary - need_true, public_interest_task_laid_down_by_law - need_attested_true]) :-
    implements(eu_reg_2016_679_art_6_1_e),
    implements(eu_reg_2016_679_art_6_3).
way_requirements(way_f, [processing_by_public_authority_in_its_tasks - need_false, legitimate_interests_pursued - need_true, interests_overridden - need_false]) :-
    implements(eu_reg_2016_679_art_6_1_f),
    implements(eu_reg_2016_679_art_6_1_second_subpara).

key_condition(need_true, true, satisfied).
key_condition(need_true, false, opposite).
key_condition(need_true, unsure, unsure).
key_condition(need_true, absent, absent).
key_condition(need_false, false, satisfied).
key_condition(need_false, true, opposite).
key_condition(need_false, unsure, unsure).
key_condition(need_false, absent, absent).
key_condition(need_attested_true, attested(true, _), satisfied).
key_condition(need_attested_true, attested(false, _), opposite).
key_condition(need_attested_true, absent, absent).

key_reading(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_reading(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

first_in_order([Key|Keys], Candidates, First) :-
    if_(memberd_t(Key, Candidates), First = Key, first_in_order(Keys, Candidates, First)).

asked_key(Key) :-
    key_kind(Key, judgement).
asked_key(Key) :-
    key_kind(Key, crisp).

way_key(Way, Key) :-
    way_requirements(Way, Requirements),
    member(Key - _, Requirements).

considered_ways(Profile, Ways) :-
    key_reading(Profile, basis_claimed, Claimed),
    ways_for_claim(Claimed, Ways).

ways_for_claim(absent, Ways) :-
    implements(eu_reg_2016_679_art_6_1),
    all_ways(Ways).
ways_for_claim(Claimed, [Way]) :-
    implements(eu_reg_2016_679_art_6_1),
    way_basis(Way, Claimed).

evaluate_way(Profile, Way, evaluated(Way, State, KeyStates)) :-
    implements(eu_reg_2016_679_art_6_1),
    way_requirements(Way, Requirements),
    maplist(requirement_state(Profile), Requirements, KeyStates),
    way_state(KeyStates, State).

requirement_state(Profile, Key - Need, key_state(Key, Need, Reading, Condition)) :-
    key_reading(Profile, Key, Reading),
    key_condition(Need, Reading, Condition).

way_state(KeyStates, State) :-
    opposite_keys(KeyStates, Opposites),
    unresolved_pairs(KeyStates, Unresolved),
    state_of(Opposites, Unresolved, State).

state_of([_|_], _, fails) :-
    implements(eu_reg_2016_679_art_6_1).
state_of([], [], holds) :-
    implements(eu_reg_2016_679_art_6_1).
state_of([], [Pair|Pairs], open([Pair|Pairs])) :-
    implements(eu_reg_2016_679_art_6_1).

opposite_keys([], []).
opposite_keys([key_state(Key, _, _, opposite)|KeyStates], [Key|Opposites]) :-
    opposite_keys(KeyStates, Opposites).
opposite_keys([key_state(_, _, _, Condition)|KeyStates], Opposites) :-
    not_opposite_condition(Condition),
    opposite_keys(KeyStates, Opposites).

not_opposite_condition(satisfied).
not_opposite_condition(unsure).
not_opposite_condition(absent).

unresolved_pairs([], []).
unresolved_pairs([key_state(_, _, _, satisfied)|KeyStates], Pairs) :-
    unresolved_pairs(KeyStates, Pairs).
unresolved_pairs([key_state(_, _, _, opposite)|KeyStates], Pairs) :-
    unresolved_pairs(KeyStates, Pairs).
unresolved_pairs([key_state(Key, _, _, absent)|KeyStates], [Key - absent|Pairs]) :-
    unresolved_pairs(KeyStates, Pairs).
unresolved_pairs([key_state(Key, _, _, unsure)|KeyStates], [Key - unsure|Pairs]) :-
    unresolved_pairs(KeyStates, Pairs).

partition_ways([], [], [], []).
partition_ways([evaluated(Way, holds, KeyStates)|Evaluated], [held(Way, KeyStates)|Held], Failed, Open) :-
    partition_ways(Evaluated, Held, Failed, Open).
partition_ways([evaluated(Way, fails, KeyStates)|Evaluated], Held, [failed(Way, KeyStates)|Failed], Open) :-
    partition_ways(Evaluated, Held, Failed, Open).
partition_ways([evaluated(Way, open(Unresolved), _)|Evaluated], Held, Failed, [open_way(Way, Unresolved)|Open]) :-
    partition_ways(Evaluated, Held, Failed, Open).

lawful_basis_status(Profile, Result, Basis, Citations) :-
    gdpr_art6_lawful_basis_input_problems(Profile, Problems),
    lawful_basis_by_problems(Problems, Profile, Result, Basis, Citations).

lawful_basis_by_problems([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
lawful_basis_by_problems([], Profile, Result, Basis, Citations) :-
    lawful_basis_answer(Profile, Result, Basis, Citations).

lawful_basis_answer(Profile, Result, Basis, Citations) :-
    considered_ways(Profile, Ways),
    maplist(evaluate_way(Profile), Ways, Evaluated),
    partition_ways(Evaluated, Held, Failed, Open),
    lawful_basis_step(Held, Failed, Open, Profile, Ways, Result, Basis, Citations).

lawful_basis_step([Hold|Holds], _, _, Profile, _, eligible, Basis, Citations) :-
    implements(eu_reg_2016_679_art_6_1),
    eligible_citations([Hold|Holds], Citations),
    eligible_basis([Hold|Holds], Profile, Basis).
lawful_basis_step([], Failed, [], _, _, ineligible, Basis, Citations) :-
    implements(eu_reg_2016_679_art_6_1),
    ineligible_citations(Failed, Citations),
    ineligible_basis(Failed, Basis).
lawful_basis_step([], _, [Opening|Openings], Profile, Ways, Result, [], []) :-
    implements(eu_reg_2016_679_art_6_1),
    not_final_answer([Opening|Openings], Profile, Ways, Result).

eligible_citations(Held, Citations) :-
    implements(eu_reg_2016_679_art_6_1),
    findall(Citation, (member(held(Way, _), Held), way_holds_citation(Way, Citation)), WayCitations),
    sort([cite(eu_reg_2016_679_art_6_1)|WayCitations], Citations).

eligible_basis(Held, Profile, Basis) :-
    findall(outside_fact(Key, Reading), (member(held(_, KeyStates), Held), member(key_state(Key, need_attested_true, Reading, satisfied), KeyStates)), Facts),
    findall(Way, member(held(Way, _), Held), HeldWays),
    child_flag(HeldWays, Profile, ChildFlags),
    special_category_flag(Profile, SpecialFlags),
    append([Facts, ChildFlags, SpecialFlags], Basis).

child_flag(HeldWays, Profile, Flags) :-
    implements(eu_reg_2016_679_art_6_1_f),
    if_(memberd_t(way_f, HeldWays), attested_true_flag(Profile, child_data_subject, Flags), Flags = []).

special_category_flag(Profile, Flags) :-
    implements(eu_reg_2016_679_art_9_1),
    attested_true_flag(Profile, special_category, Flags).

attested_true_flag(Profile, Key, Flags) :-
    key_reading(Profile, Key, Reading),
    flag_for_reading(Reading, Key, Flags).

flag_for_reading(absent, _, []).
flag_for_reading(attested(true, Attestation), Key, [flagged(Key, attested(true, Attestation))]).
flag_for_reading(attested(false, _), _, []).

ineligible_citations(Failed, Citations) :-
    implements(eu_reg_2016_679_art_6_1),
    findall(Citation, (member(failed(Way, KeyStates), Failed), way_fail_citation(Way, KeyStates, Citation)), WayCitations),
    sort([cite(eu_reg_2016_679_art_6_1)|WayCitations], Citations).

way_fail_citation(Way, _, Citation) :-
    implements(eu_reg_2016_679_art_6_1),
    way_point_citation(Way, Citation).
way_fail_citation(Way, KeyStates, Citation) :-
    implements(eu_reg_2016_679_art_6_1),
    way_fail_extra(Way, Key, Citation),
    member(key_state(Key, _, _, opposite), KeyStates).

ineligible_basis(Failed, Basis) :-
    findall(outside_fact(Key, Reading), (member(failed(_, KeyStates), Failed), member(key_state(Key, need_attested_true, Reading, opposite), KeyStates)), Basis).

not_final_answer(Open, Profile, Ways, Result) :-
    findall(Key, (member(open_way(_, [Key - absent]), Open), asked_key(Key)), OneStepAsked),
    findall(Key, (member(open_way(_, [Key - absent]), Open), key_kind(Key, outside_fact)), OneStepStatements),
    findall(Key, (member(open_way(_, Unresolved), Open), member(Key - absent, Unresolved), asked_key(Key)), AbsentAsked),
    findall(Key, (member(open_way(_, Unresolved), Open), member(Key - absent, Unresolved), key_kind(Key, outside_fact)), AbsentStatements),
    findall(Key, (member(open_way(_, Unresolved), Open), member(Key - unsure, Unresolved)), UnsureKeys),
    contract_key_order(Order),
    not_final_step(candidates(OneStepAsked, OneStepStatements, AbsentAsked, AbsentStatements, UnsureKeys), Order, Profile, Ways, Result).

not_final_step(candidates([Key|Keys], _, _, _, _), Order, _, _, indeterminate([First])) :-
    implements(eu_reg_2016_679_art_6_1),
    first_in_order(Order, [Key|Keys], First).
not_final_step(candidates([], [Key|Keys], _, _, _), Order, _, _, Result) :-
    implements(eu_reg_2016_679_art_6_1),
    first_in_order(Order, [Key|Keys], First),
    absent_referral(First, Result).
not_final_step(candidates([], [], [Key|Keys], _, _), Order, _, _, indeterminate([First])) :-
    implements(eu_reg_2016_679_art_6_1),
    first_in_order(Order, [Key|Keys], First).
not_final_step(candidates([], [], [], [Key|Keys], _), Order, _, _, Result) :-
    implements(eu_reg_2016_679_art_6_1),
    first_in_order(Order, [Key|Keys], First),
    absent_referral(First, Result).
not_final_step(candidates([], [], [], [], [Key|Keys]), Order, Profile, Ways, needs_legal_review(open_textured(First, Citation), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_6_1),
    first_in_order(Order, [Key|Keys], First),
    open_textured_citation(First, Citation),
    relied_pairs(Profile, Ways, Order, Pairs).

absent_referral(Key, needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on([Key - absent])])) :-
    implements(eu_reg_2016_679_art_6_1),
    outside_fact_entry(Key, Citation, Target).

relied_pairs(Profile, Ways, Order, Pairs) :-
    findall(Key, (member(Way, Ways), way_key(Way, Key)), WayKeys),
    if_(memberd_t(way_f, Ways), ChildKeys = [child_data_subject], ChildKeys = []),
    append([[basis_claimed], WayKeys, ChildKeys], Candidates),
    findall(Key - Value, (member(Key, Order), member(Key, Candidates), profile_has(Profile, Key), profile_get(Profile, Key, Value)), Pairs).

purpose_compatibility(Profile, Result, Basis, Citations) :-
    gdpr_art6_lawful_basis_input_problems(Profile, Problems),
    purpose_by_problems(Problems, Profile, Result, Basis, Citations).

purpose_by_problems([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
purpose_by_problems([], Profile, Result, Basis, Citations) :-
    key_reading(Profile, new_purpose_processing, NewPurpose),
    purpose_by_new_purpose(NewPurpose, Profile, Result, Basis, Citations).

purpose_by_new_purpose(false, _, compatibility_test_not_engaged, [], [cite(eu_reg_2016_679_art_6_4)]) :-
    implements(eu_reg_2016_679_art_6_4).
purpose_by_new_purpose(absent, _, indeterminate([new_purpose_processing]), [], []) :-
    implements(eu_reg_2016_679_art_6_4).
purpose_by_new_purpose(true, Profile, Result, Basis, Citations) :-
    implements(eu_reg_2016_679_art_6_4),
    factor_keys(Keys),
    maplist(key_reading(Profile), Keys, Readings),
    memberd_t(false, Readings, FactorLeftOut),
    purpose_by_factors(FactorLeftOut, Profile, Result, Basis, Citations).

purpose_by_factors(true, _, compatibility_not_ascertained, [], [cite(eu_reg_2016_679_art_6_4), cite(eu_reg_2016_679_art_6_4_a), cite(eu_reg_2016_679_art_6_4_b), cite(eu_reg_2016_679_art_6_4_c), cite(eu_reg_2016_679_art_6_4_d), cite(eu_reg_2016_679_art_6_4_e)]) :-
    implements(eu_reg_2016_679_art_6_4),
    implements(eu_reg_2016_679_art_6_4_a),
    implements(eu_reg_2016_679_art_6_4_b),
    implements(eu_reg_2016_679_art_6_4_c),
    implements(eu_reg_2016_679_art_6_4_d),
    implements(eu_reg_2016_679_art_6_4_e).
purpose_by_factors(false, Profile, Result, Basis, Citations) :-
    key_reading(Profile, compatible_purpose, Compatible),
    purpose_by_judgement(Compatible, Result, Basis, Citations).

purpose_by_judgement(true, purpose_compatible, [], [cite(eu_reg_2016_679_art_6_4)]) :-
    implements(eu_reg_2016_679_art_6_4).
purpose_by_judgement(false, purpose_not_compatible, [], [cite(eu_reg_2016_679_art_6_4)]) :-
    implements(eu_reg_2016_679_art_6_4).
purpose_by_judgement(absent, indeterminate([compatible_purpose]), [], []) :-
    implements(eu_reg_2016_679_art_6_4).
purpose_by_judgement(unsure, needs_legal_review(open_textured(compatible_purpose, cite(eu_reg_2016_679_art_6_4)), [inputs_relied_on([new_purpose_processing - true, compatible_purpose - unsure])]), [], []) :-
    implements(eu_reg_2016_679_art_6_4).

decide_gdpr_art6_lawful_basis(Profile, gdpr_art6_lawful_basis_verdict(Result, Citations)) :-
    lawful_basis_status(Profile, Result, _Basis, Citations).

gdpr_art6_lawful_basis_status(Profile, Status) :-
    decide_gdpr_art6_lawful_basis(Profile, gdpr_art6_lawful_basis_verdict(Result, _Citations)),
    functor(Result, Status, _).

gdpr_art6_lawful_basis_checklist(Profile, Items) :-
    gdpr_art6_lawful_basis_input_problems(Profile, Problems),
    checklist_by_problems(Problems, Profile, Items).

checklist_by_problems([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2016_679_art_6_1))]).
checklist_by_problems([], Profile, Items) :-
    considered_ways(Profile, Ways),
    maplist(evaluate_way(Profile), Ways, Evaluated),
    maplist(checklist_item, Evaluated, Items).

checklist_item(evaluated(Way, holds, _), item(Way, met, Citation)) :-
    way_point_citation(Way, Citation).
checklist_item(evaluated(Way, fails, _), item(Way, unmet(way_fails), Citation)) :-
    way_point_citation(Way, Citation).
checklist_item(evaluated(Way, open(Unresolved), _), item(Way, unknown(Keys), Citation)) :-
    way_point_citation(Way, Citation),
    pairs_keys(Unresolved, Keys).

gdpr_art6_lawful_basis_decision_resolvable(Profile) :-
    decide_gdpr_art6_lawful_basis(Profile, _Verdict).

test(an_empty_profile_names_contract_necessary_first) :-
    findall(Result - Basis - Citations, lawful_basis_status([], Result, Basis, Citations), Answers),
    Answers == [indeterminate([contract_necessary]) - [] - []].
test(contract_necessary_true_is_eligible) :-
    findall(Result - Basis - Citations, lawful_basis_status([attribute(contract_necessary, true)], Result, Basis, Citations), Answers),
    Answers = [eligible - [] - Citations],
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)].
test(a_claimed_consent_with_no_statement_is_referred) :-
    outside_fact_entry(consent_given_and_conditions_met, Citation, Target),
    Citation == eu_reg_2016_679_art_6_1_a,
    lawful_basis_status([attribute(basis_claimed, consent)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on([consent_given_and_conditions_met - absent])]).
test(a_claimed_legal_obligation_without_its_law_is_ineligible) :-
    Statement = attested(false, attestation(host_system, at_time, stated_reason, none)),
    lawful_basis_status([attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, true), attribute(legal_obligation_laid_down_by_law, Statement)], Result, Basis, Citations),
    Result == ineligible,
    Basis == [outside_fact(legal_obligation_laid_down_by_law, Statement)],
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_3)].
test(an_unsure_balance_is_referred_with_its_pairs) :-
    Child = attested(true, attestation(host_system, at_time, stated_reason, none)),
    lawful_basis_status([attribute(basis_claimed, legitimate_interests), attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, unsure), attribute(child_data_subject, Child)], Result, [], []),
    Result == needs_legal_review(open_textured(interests_overridden, cite(eu_reg_2016_679_art_6_1_f)), [inputs_relied_on([basis_claimed - legitimate_interests, processing_by_public_authority_in_its_tasks - false, legitimate_interests_pursued - true, interests_overridden - unsure, child_data_subject - Child])]).
test(point_f_holding_flags_the_child_and_the_special_category) :-
    Child = attested(true, attestation(host_system, at_time, stated_reason, none)),
    Special = attested(true, attestation(host_system, at_time, stated_reason, none)),
    lawful_basis_status([attribute(processing_by_public_authority_in_its_tasks, false), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, false), attribute(child_data_subject, Child), attribute(special_category, Special)], Result, Basis, Citations),
    Result == eligible,
    Basis == [flagged(child_data_subject, Child), flagged(special_category, Special)],
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)].
test(a_one_step_statement_is_referred_before_a_missing_key) :-
    outside_fact_entry(consent_given_and_conditions_met, Citation, Target),
    lawful_basis_status([attribute(contract_necessary, false), attribute(vital_interests_necessary, false), attribute(legal_obligation_necessary, true), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)], Result, [], []),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), _).
test(a_way_with_two_absent_keys_names_its_judgement) :-
    lawful_basis_status([attribute(consent_given_and_conditions_met, attested(false, attestation(host_system, at_time, stated_reason, none))), attribute(contract_necessary, false), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)], Result, [], []),
    Result == indeterminate([legal_obligation_necessary]).
test(an_unknown_key_is_an_input_problem) :-
    lawful_basis_status([attribute(colour, red)], Result, [], []),
    Result == input_problems([unknown_key(colour)]).
test(no_new_purpose_does_not_engage_the_test) :-
    findall(Result - Basis - Citations, purpose_compatibility([attribute(new_purpose_processing, false)], Result, Basis, Citations), Answers),
    Answers == [compatibility_test_not_engaged - [] - [cite(eu_reg_2016_679_art_6_4)]].
test(an_absent_new_purpose_is_named) :-
    purpose_compatibility([], indeterminate([new_purpose_processing]), [], []).
test(a_factor_left_out_is_not_ascertained) :-
    purpose_compatibility([attribute(new_purpose_processing, true), attribute(compatible_purpose, true), attribute(nature_of_data_taken_into_account, false)], Result, [], Citations),
    Result == compatibility_not_ascertained,
    length(Citations, 6).
test(an_absent_factor_changes_nothing) :-
    purpose_compatibility([attribute(new_purpose_processing, true), attribute(compatible_purpose, true)], purpose_compatible, [], [cite(eu_reg_2016_679_art_6_4)]).
test(an_unsure_compatibility_is_referred) :-
    purpose_compatibility([attribute(new_purpose_processing, true), attribute(compatible_purpose, unsure), attribute(link_between_purposes_taken_into_account, true)], Result, [], []),
    Result == needs_legal_review(open_textured(compatible_purpose, cite(eu_reg_2016_679_art_6_4)), [inputs_relied_on([new_purpose_processing - true, compatible_purpose - unsure])]).
test(the_checklist_has_one_row_per_considered_way) :-
    gdpr_art6_lawful_basis_checklist([attribute(basis_claimed, contract), attribute(contract_necessary, true)], Items),
    Items == [item(way_b, met, cite(eu_reg_2016_679_art_6_1_b))].
test(the_status_projection_names_the_functor) :-
    gdpr_art6_lawful_basis_status([], indeterminate).

test(an_empty_profile_is_not_eligible, fail) :-
    lawful_basis_status([], eligible, _, _).
test(a_claimed_legal_obligation_without_its_law_is_not_eligible, fail) :-
    lawful_basis_status([attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, true), attribute(legal_obligation_laid_down_by_law, attested(false, attestation(host_system, at_time, stated_reason, none)))], eligible, _, _).
test(a_factor_left_out_is_not_compatible, fail) :-
    purpose_compatibility([attribute(new_purpose_processing, true), attribute(compatible_purpose, true), attribute(nature_of_data_taken_into_account, false)], purpose_compatible, _, _).
