% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, decide_dora_rts_continuity_policy_components/2, dora_rts_continuity_policy_components_status/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_subject/1, dora_rts_continuity_policy_components_profile_for/2]).

fixed_citation_set(FixedSet) :-
    clausal_msort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], FixedSet).

replace_attribute(Profile, Key, Value, NewProfile) :-
    exclude(attribute_has_key(Key), Profile, OtherAttributes),
    append(OtherAttributes, [attribute(Key, Value)], NewProfile).

attribute_has_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

subject_status_count(Subject, Count) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    findall(Status, dora_rts_continuity_policy_components_status(Profile, Status), Statuses),
    length(Statuses, Count).

test(every_subject_yields_exactly_one_status) :-
    findall(Subject, dora_rts_continuity_policy_components_subject(Subject), Subjects),
    maplist(subject_status_count, Subjects, Counts),
    sort(Counts, [1]).
test(a_credit_institution_reads_out_its_sixteen_duties_in_duty_order) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, Result, Citations),
    Result == required([description_of_continuity_policy_objectives, description_of_continuity_scope, description_of_continuity_timeframe, description_of_activation_and_deactivation_criteria, provisions_on_governance_and_organisation, provisions_on_alignment_on_failure_scenarios, provisions_on_alignment_on_recovery_objectives, provisions_on_severe_disruption_plans_and_prioritisation, provisions_on_response_and_recovery_plans, provisions_on_review_of_effectiveness, alignment_to_communication_policy, alignment_to_communication_and_crisis_communication_actions, crisis_communication_plans, communication_policies, differentiation_of_staff_in_communication_policies, communication_strategy_and_public_and_media_function]),
    clausal_msort(Citations, CitationSet),
    CitationSet == [cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3), cite(eu_reg_2024_1774_art_24_1)].
test(a_trading_venue_reads_out_its_duties_in_duty_order) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, Result, Citations),
    Result == required([description_of_continuity_policy_objectives, description_of_continuity_scope, description_of_continuity_timeframe, description_of_activation_and_deactivation_criteria, provisions_on_governance_and_organisation, provisions_on_alignment_on_failure_scenarios, provisions_on_alignment_on_recovery_objectives, provisions_on_severe_disruption_plans_and_prioritisation, provisions_on_response_and_recovery_plans, provisions_on_review_of_effectiveness, alignment_to_communication_policy, alignment_to_communication_and_crisis_communication_actions, trading_venue_resumption_of_trading, trading_venue_data_loss, crisis_communication_plans, communication_policies, differentiation_of_staff_in_communication_policies, communication_strategy_and_public_and_media_function]),
    member(cite(eu_reg_2024_1774_art_24_4), Citations).
test(a_central_counterparty_reads_out_twenty_three_duties_ending_with_end_of_day_before_article_14) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(DutyAtoms), _Citations),
    length(DutyAtoms, 23),
    nth1(19, DutyAtoms, central_counterparty_end_of_day_procedures_and_payments),
    nth1(20, DutyAtoms, crisis_communication_plans).
test(a_central_securities_depository_reads_out_eighteen_duties) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(DutyAtoms), Citations),
    length(DutyAtoms, 18),
    member(central_securities_depository_recovery_time_objective, DutyAtoms),
    member(cite(eu_reg_2024_1774_art_24_3), Citations).
test(complete_reads_out_the_fixed_citations) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, Result, Citations),
    Result == complete,
    clausal_msort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(incomplete_reads_out_the_fixed_citations) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_not_close_to_zero, Profile),
    rts_continuity_policy_components_duties_complete(Profile, Result, Citations),
    Result == incomplete,
    clausal_msort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(none_outstanding_reads_out_the_fixed_citations) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations),
    Result == none_outstanding,
    clausal_msort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(outstanding_duties_come_out_in_duty_order_with_their_own_citations) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, BaseProfile),
    replace_attribute(BaseProfile, continuity_policy_describes_objectives, false, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([description_of_continuity_policy_objectives, crisis_communication_plans]),
    clausal_msort(Citations, CitationSet),
    CitationSet == [cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_1_a_i)].
test(the_end_of_day_duty_cites_only_its_paragraph) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_completed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([central_counterparty_end_of_day_procedures_and_payments]),
    Citations == [cite(eu_reg_2024_1774_art_24_2)].
test(a_referral_reads_out_its_inputs_in_root_order) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), Citations),
    Reason == open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)),
    Citations == [],
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - credit_institution, continuity_policy_describes_objectives - unsure|_],
    last(Pairs, person_tasked_with_communication_strategy_and_public_and_media_function - true).
test(a_missing_key_reads_out_one_bare_key) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_always_duties_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations),
    Result == indeterminate([dora_entity_type]),
    Citations == [].
test(the_verdict_carries_a_citation) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(complete, [_FirstCitation|_OtherCitations])).

cp_test_names([every_subject_yields_exactly_one_status, a_credit_institution_reads_out_its_sixteen_duties_in_duty_order, a_trading_venue_reads_out_its_duties_in_duty_order, a_central_counterparty_reads_out_twenty_three_duties_ending_with_end_of_day_before_article_14, a_central_securities_depository_reads_out_eighteen_duties, complete_reads_out_the_fixed_citations, incomplete_reads_out_the_fixed_citations, none_outstanding_reads_out_the_fixed_citations, outstanding_duties_come_out_in_duty_order_with_their_own_citations, the_end_of_day_duty_cites_only_its_paragraph, a_referral_reads_out_its_inputs_in_root_order, a_missing_key_reads_out_one_bare_key, the_verdict_carries_a_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
