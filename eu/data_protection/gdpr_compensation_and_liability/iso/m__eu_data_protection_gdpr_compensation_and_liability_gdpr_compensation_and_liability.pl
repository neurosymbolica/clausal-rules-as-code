% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4, decide_gdpr_compensation_and_liability/2, gdpr_compensation_and_liability_status/2, gdpr_compensation_and_liability_checklist/2, gdpr_compensation_and_liability_decision_resolvable/1, gdpr_compensation_and_liability_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_kernel, [gdpr_compensation_and_liability_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_citations, [implements/1]).

gdpr_compensation_and_liability_status_values([right_not_established, not_liable_for_damage, exempt_from_liability, liable_for_damage]).

compensation_liability(Profile, Result, Basis, Citations) :-
    gdpr_compensation_and_liability_input_problems(Profile, Problems),
    checked_answer(Problems, Profile, Result, Basis, Citations).

checked_answer([Problem|Problems], _Profile, input_problems([Problem|Problems]), [], []).
checked_answer([], Profile, Result, Basis, Citations) :-
    profile_facts(Profile, Facts),
    answer(Facts, Result, Basis, Citations).

key_value(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).
key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

profile_facts(Profile, facts(Role, Involved, Breached, Acted, Damage, Infringement, Causation, Statement)) :-
    key_value(Profile, party_role, Role),
    key_value(Profile, involved_in_the_processing, Involved),
    key_value(Profile, processor_breached_obligations_directed_to_processors, Breached),
    key_value(Profile, processor_acted_outside_or_contrary_to_lawful_instructions, Acted),
    key_value(Profile, damage_suffered, Damage),
    key_value(Profile, infringement_of_the_regulation_occurred, Infringement),
    key_value(Profile, damage_resulted_from_the_infringement, Causation),
    key_value(Profile, not_in_any_way_responsible_for_the_event, Statement).

judgement_pairs(facts(_, _, _, _, Damage, Infringement, Causation, _), [damage_suffered - Damage, infringement_of_the_regulation_occurred - Infringement, damage_resulted_from_the_infringement - Causation]).

statement_of(facts(_, _, _, _, _, _, _, Statement), Statement).

present_pairs([], []).
present_pairs([_ - absent|Pairs], Kept) :-
    present_pairs(Pairs, Kept).
present_pairs([Key - Value|Pairs], [Key - Value|Kept]) :-
    dif(Value, absent),
    present_pairs(Pairs, Kept).

first_key_with(Value, [Key - Value|_], Key).
first_key_with(Value, [_ - OtherValue|Pairs], Key) :-
    dif(OtherValue, Value),
    first_key_with(Value, Pairs, Key).

answer(Facts, Result, Basis, Citations) :-
    judgement_pairs(Facts, Pairs),
    pairs_values(Pairs, Values),
    memberd_t(false, Values, SomeFalse),
    after_falsity(SomeFalse, Facts, Result, Basis, Citations).

after_falsity(true, _Facts, right_not_established, [], [cite(eu_reg_2016_679_art_82_1)]) :-
    implements(eu_reg_2016_679_art_82_1).
after_falsity(false, Facts, Result, Basis, Citations) :-
    caller_position(Facts, Position),
    statement_presence(Facts, Presence),
    statement_route(Position, Presence, Route),
    routed_answer(Route, Position, Facts, Result, Basis, Citations).

caller_position(facts(Role, Involved, Breached, Acted, _, _, _, _), Position) :-
    implements(eu_reg_2016_679_art_82_2),
    controller_position(Involved, ControllerPosition),
    processor_position(Breached, Acted, ProcessorPosition),
    role_position(Role, ControllerPosition, ProcessorPosition, Position).

controller_position(true, inside) :-
    implements(eu_reg_2016_679_art_82_2).
controller_position(false, outside) :-
    implements(eu_reg_2016_679_art_82_2).
controller_position(absent, undecided) :-
    implements(eu_reg_2016_679_art_82_2).

processor_position(true, true, inside) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(true, false, inside) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(true, absent, inside) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(false, true, inside) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(absent, true, inside) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(false, false, outside) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(false, absent, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(absent, false, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
processor_position(absent, absent, undecided) :-
    implements(eu_reg_2016_679_art_82_2).

role_position(controller, ControllerPosition, _ProcessorPosition, ControllerPosition) :-
    implements(eu_reg_2016_679_art_82_2).
role_position(processor, _ControllerPosition, ProcessorPosition, ProcessorPosition) :-
    implements(eu_reg_2016_679_art_82_2).
role_position(absent, ControllerPosition, ProcessorPosition, Position) :-
    implements(eu_reg_2016_679_art_82_2),
    combined_position(ControllerPosition, ProcessorPosition, Position).

combined_position(outside, outside, outside) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(inside, inside, inside) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(outside, inside, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(outside, undecided, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(inside, outside, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(inside, undecided, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(undecided, outside, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(undecided, inside, undecided) :-
    implements(eu_reg_2016_679_art_82_2).
combined_position(undecided, undecided, undecided) :-
    implements(eu_reg_2016_679_art_82_2).

limb_key(facts(absent, _, _, _, _, _, _, _), party_role) :-
    implements(eu_reg_2016_679_art_82_2).
limb_key(facts(controller, absent, _, _, _, _, _, _), involved_in_the_processing) :-
    implements(eu_reg_2016_679_art_82_2).
limb_key(facts(processor, _, Breached, Acted, _, _, _, _), Key) :-
    implements(eu_reg_2016_679_art_82_2),
    first_key_with(absent, [processor_breached_obligations_directed_to_processors - Breached, processor_acted_outside_or_contrary_to_lawful_instructions - Acted], Key).

statement_presence(facts(_, _, _, _, _, _, _, absent), absent).
statement_presence(facts(_, _, _, _, _, _, _, attested(_, _)), present).

statement_route(inside, absent, refer) :-
    implements(eu_reg_2016_679_art_82_3).
statement_route(undecided, absent, refer) :-
    implements(eu_reg_2016_679_art_82_3).
statement_route(outside, absent, judge) :-
    implements(eu_reg_2016_679_art_82_2).
statement_route(outside, present, judge) :-
    implements(eu_reg_2016_679_art_82_2).
statement_route(inside, present, judge) :-
    implements(eu_reg_2016_679_art_82_3).
statement_route(undecided, present, judge) :-
    implements(eu_reg_2016_679_art_82_3).

routed_answer(refer, _Position, Facts, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on(Pairs)]), [], []) :-
    implements(eu_reg_2016_679_art_82_3),
    judgement_pairs(Facts, JudgementPairs),
    present_pairs(JudgementPairs, PresentPairs),
    append(PresentPairs, [not_in_any_way_responsible_for_the_event - absent], Pairs).
routed_answer(judge, Position, Facts, Result, Basis, Citations) :-
    judgement_pairs(Facts, Pairs),
    pairs_values(Pairs, Values),
    memberd_t(absent, Values, SomeAbsent),
    judged_answer(SomeAbsent, Position, Facts, Result, Basis, Citations).

judged_answer(true, _Position, Facts, indeterminate([Key]), [], []) :-
    implements(eu_reg_2016_679_art_82_1),
    judgement_pairs(Facts, Pairs),
    first_key_with(absent, Pairs, Key).
judged_answer(false, Position, Facts, Result, Basis, Citations) :-
    position_answer(Position, Facts, Result, Basis, Citations).

position_answer(undecided, Facts, indeterminate([Key]), [], []) :-
    implements(eu_reg_2016_679_art_82_2),
    limb_key(Facts, Key).
position_answer(outside, Facts, Result, Basis, Citations) :-
    judgement_pairs(Facts, Pairs),
    pairs_values(Pairs, Values),
    memberd_t(unsure, Values, SomeUnsure),
    outside_answer(SomeUnsure, Pairs, Result, Basis, Citations).
position_answer(inside, Facts, Result, Basis, Citations) :-
    judgement_pairs(Facts, Pairs),
    pairs_values(Pairs, Values),
    memberd_t(unsure, Values, SomeUnsure),
    statement_of(Facts, Statement),
    inside_answer(SomeUnsure, Pairs, Statement, Result, Basis, Citations).

outside_answer(false, _Pairs, not_liable_for_damage, [], [cite(eu_reg_2016_679_art_82_2)]) :-
    implements(eu_reg_2016_679_art_82_2).
outside_answer(true, Pairs, needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on(Pairs)]), [], []) :-
    implements(eu_reg_2016_679_art_82_1),
    first_key_with(unsure, Pairs, Key).

inside_answer(true, Pairs, _Statement, needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on(Pairs)]), [], []) :-
    implements(eu_reg_2016_679_art_82_1),
    first_key_with(unsure, Pairs, Key).
inside_answer(false, _Pairs, Statement, Result, Basis, Citations) :-
    Statement = attested(Value, _Attestation),
    exemption_answer(Value, Statement, Result, Basis, Citations).

exemption_answer(true, Statement, exempt_from_liability, [outside_fact(not_in_any_way_responsible_for_the_event, Statement)], [cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]) :-
    implements(eu_reg_2016_679_art_82_3).
exemption_answer(false, Statement, liable_for_damage, [outside_fact(not_in_any_way_responsible_for_the_event, Statement)], [cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]) :-
    implements(eu_reg_2016_679_art_82_2).

decide_gdpr_compensation_and_liability(Profile, gdpr_compensation_and_liability_verdict(Result, Citations)) :-
    compensation_liability(Profile, Result, _Basis, Citations).

gdpr_compensation_and_liability_status(Profile, Status) :-
    decide_gdpr_compensation_and_liability(Profile, gdpr_compensation_and_liability_verdict(Status, _Citations)).

gdpr_compensation_and_liability_decision_resolvable(Profile) :-
    decide_gdpr_compensation_and_liability(Profile, _Verdict).

gdpr_compensation_and_liability_checklist(Profile, Items) :-
    gdpr_compensation_and_liability_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([Problem|Problems], _Profile, [item(input_check, input_problems([Problem|Problems]), cite(eu_reg_2016_679_art_82_1))]).
checklist_for([], Profile, [item(damage, DamageStatus, cite(eu_reg_2016_679_art_82_1)), item(infringement, InfringementStatus, cite(eu_reg_2016_679_art_82_1)), item(causal_link, CausationStatus, cite(eu_reg_2016_679_art_82_1)), item(liability_limb, LimbStatus, cite(eu_reg_2016_679_art_82_2)), item(no_exemption, ExemptionStatus, cite(eu_reg_2016_679_art_82_3))]) :-
    profile_facts(Profile, Facts),
    Facts = facts(_, _, _, _, Damage, Infringement, Causation, Statement),
    judgement_status(Damage, damage_suffered, DamageStatus),
    judgement_status(Infringement, infringement_of_the_regulation_occurred, InfringementStatus),
    judgement_status(Causation, damage_resulted_from_the_infringement, CausationStatus),
    caller_position(Facts, Position),
    limb_status(Position, Facts, LimbStatus),
    exemption_status(Statement, ExemptionStatus).

judgement_status(true, _Key, met) :-
    implements(eu_reg_2016_679_art_82_1).
judgement_status(false, Key, unmet(Key)) :-
    implements(eu_reg_2016_679_art_82_1).
judgement_status(unsure, Key, open_textured(Key, cite(eu_reg_2016_679_art_82_1))) :-
    implements(eu_reg_2016_679_art_82_1).
judgement_status(absent, Key, unknown([Key])) :-
    implements(eu_reg_2016_679_art_82_1).

limb_status(inside, _Facts, met) :-
    implements(eu_reg_2016_679_art_82_2).
limb_status(outside, _Facts, unmet(outside_article_82_2)) :-
    implements(eu_reg_2016_679_art_82_2).
limb_status(undecided, Facts, unknown([Key])) :-
    implements(eu_reg_2016_679_art_82_2),
    limb_key(Facts, Key).

exemption_status(absent, cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement))) :-
    implements(eu_reg_2016_679_art_82_3).
exemption_status(attested(false, _Attestation), met) :-
    implements(eu_reg_2016_679_art_82_3).
exemption_status(attested(true, _Attestation), unmet(exempt_from_liability)) :-
    implements(eu_reg_2016_679_art_82_3).

test(controller_involved_attested_false_is_liable) :-
    Statement = attested(false, attestation(host, moment, reason, none)),
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, Statement)], liable_for_damage, Basis, Citations),
    Basis == [outside_fact(not_in_any_way_responsible_for_the_event, Statement)],
    sort(Citations, [cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]).
test(processor_breach_attested_true_is_exempt) :-
    Statement = attested(true, attestation(host, moment, reason, url(address, retrieved))),
    compensation_liability([attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, Statement)], exempt_from_liability, [outside_fact(not_in_any_way_responsible_for_the_event, Statement)], _Citations).
test(a_false_judgement_decides_at_once) :-
    compensation_liability([attribute(infringement_of_the_regulation_occurred, false)], right_not_established, [], [cite(eu_reg_2016_679_art_82_1)]).
test(an_empty_profile_is_referred_on_the_statement) :-
    compensation_liability([], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([not_in_any_way_responsible_for_the_event - absent])]).
test(the_referral_names_only_present_judgements) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, unsure), attribute(damage_resulted_from_the_infringement, true)], needs_legal_review(cross_reference_unresolved(_, _), [_, inputs_relied_on(Pairs)]), [], []),
    Pairs == [damage_suffered - unsure, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - absent].
test(a_controller_not_involved_is_not_liable) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true)], not_liable_for_damage, [], [cite(eu_reg_2016_679_art_82_2)]).
test(outside_with_an_absent_judgement_names_it) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, false), attribute(infringement_of_the_regulation_occurred, true)], indeterminate([damage_suffered]), [], []).
test(outside_with_an_unsure_judgement_is_referred) :-
    compensation_liability([attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, unsure), attribute(damage_resulted_from_the_infringement, unsure)], Result, [], []),
    Result == needs_legal_review(open_textured(infringement_of_the_regulation_occurred, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - unsure, damage_resulted_from_the_infringement - unsure])]).
test(inside_with_the_statement_and_an_absent_judgement_names_it) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))], indeterminate([infringement_of_the_regulation_occurred]), [], []).
test(an_undecided_processor_is_asked_for_its_limb_key) :-
    compensation_liability([attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, none)))], indeterminate([processor_acted_outside_or_contrary_to_lawful_instructions]), [], []).
test(no_role_outside_under_both_roles_is_not_liable) :-
    compensation_liability([attribute(involved_in_the_processing, false), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true)], not_liable_for_damage, [], _).
test(no_role_with_split_positions_names_party_role) :-
    compensation_liability([attribute(involved_in_the_processing, true), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, unsure), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))], indeterminate([party_role]), [], []).
test(an_unknown_key_is_an_input_problem) :-
    compensation_liability([attribute(colour, blue)], input_problems([unknown_key(colour)]), [], []).
test(each_call_gives_exactly_one_answer) :-
    findall(Result, compensation_liability([attribute(party_role, controller)], Result, _, _), Results),
    length(Results, 1).
test(the_checklist_carries_a_cite_per_row) :-
    gdpr_compensation_and_liability_checklist([attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true)], Items),
    Items = [item(damage, met, cite(eu_reg_2016_679_art_82_1))|_],
    length(Items, 5).
test(the_status_projection_reads_the_result) :-
    gdpr_compensation_and_liability_status([attribute(damage_suffered, false)], right_not_established).

test(a_controller_not_involved_is_not_liable_for_damage, fail) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true)], liable_for_damage, _, _).
