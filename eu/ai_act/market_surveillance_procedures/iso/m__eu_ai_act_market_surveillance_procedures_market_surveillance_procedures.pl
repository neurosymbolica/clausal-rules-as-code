% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [decide_market_surveillance_procedures/2, market_surveillance_procedures_status/2, market_surveillance_procedures_checklist/2, market_surveillance_procedures_decision_resolvable/1, market_surveillance_procedures_status_values/1, risk_procedure_status/5, classification_procedure_status/5, classification_fine_status/5, compliant_risk_procedure_status/5, formal_non_compliance_status/5, provisional_measure_status/6, safeguard_time_limit/5]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(deadline_lib, [month_last_day/3]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_kernel, [market_surveillance_procedures_input_problems/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_citations, [implements/1]).

application_date(general_application, date(2026, 8, 2), cite(eu_reg_2024_1689_art_113)).
application_date(annex_iii_high_risk, date(2027, 12, 2), cite(eu_reg_2024_1689_art_113_c_i)).
application_date(annex_i_high_risk, date(2028, 8, 2), cite(eu_reg_2024_1689_art_113_c_ii)).

safeguard_period(objection_period, true, thirty_days_from_receipt_of_the_notification, cite(eu_reg_2024_1689_art_79_8)).
safeguard_period(objection_period, false, three_months_from_receipt_of_the_notification, cite(eu_reg_2024_1689_art_79_8)).
safeguard_period(commission_decision_period, true, sixty_days_from_the_notification, cite(eu_reg_2024_1689_art_81_1)).
safeguard_period(commission_decision_period, false, six_months_from_the_notification, cite(eu_reg_2024_1689_art_81_1)).

outside_fact_row(authority_has_sufficient_reason_to_consider_a_risk, cite(eu_reg_2024_1689_art_79_2), cite(market_surveillance_authority_consideration_of_a_risk)).
outside_fact_row(authority_found_non_compliance, cite(eu_reg_2024_1689_art_79_2), cite(market_surveillance_authority_finding_of_non_compliance)).
outside_fact_row(authority_has_sufficient_reason_to_consider_the_system_high_risk, cite(eu_reg_2024_1689_art_80_1), cite(market_surveillance_authority_consideration_of_a_high_risk_classification)).
outside_fact_row(authority_found_the_system_high_risk, cite(eu_reg_2024_1689_art_80_2), cite(market_surveillance_authority_finding_of_a_high_risk_classification)).
outside_fact_row(authority_established_misclassification_to_circumvent, cite(eu_reg_2024_1689_art_80_7), cite(market_surveillance_authority_finding_of_a_misclassification_to_circumvent)).
outside_fact_row(authority_found_that_the_compliant_system_presents_a_risk, cite(eu_reg_2024_1689_art_82_1), cite(market_surveillance_authority_finding_of_a_risk_from_a_compliant_system)).
outside_fact_row(objection_raised_within_the_period, cite(eu_reg_2024_1689_art_79_8), cite(objection_to_a_provisional_measure)).

referral_row(risk_procedure_status, corrective_action_under_article_79_adequate_and_in_time, cite(eu_reg_2024_1689_art_79_5)).
referral_row(classification_procedure_status, corrective_action_under_article_80_adequate_and_in_time, cite(eu_reg_2024_1689_art_80_6)).
referral_row(classification_fine_status, brought_into_compliance_within_the_article_80_period, cite(eu_reg_2024_1689_art_80_4)).

key_kind(authority_has_sufficient_reason_to_consider_a_risk, outside_fact).
key_kind(authority_found_non_compliance, outside_fact).
key_kind(corrective_action_under_article_79_adequate_and_in_time, judgement).
key_kind(classified_by_the_provider_as_non_high_risk_under_article_6_3, crisp).
key_kind(authority_has_sufficient_reason_to_consider_the_system_high_risk, outside_fact).
key_kind(authority_found_the_system_high_risk, outside_fact).
key_kind(corrective_action_under_article_80_adequate_and_in_time, judgement).
key_kind(brought_into_compliance_within_the_article_80_period, judgement).
key_kind(authority_established_misclassification_to_circumvent, outside_fact).
key_kind(high_risk_classification, enumeration).
key_kind(authority_found_that_the_compliant_system_presents_a_risk, outside_fact).
key_kind(ce_marking_state, enumeration).
key_kind(eu_declaration_of_conformity_state, enumeration).
key_kind(registration_in_the_eu_database_carried_out, crisp).
key_kind(authorised_representative_required, crisp).
key_kind(authorised_representative_appointed, crisp).
key_kind(technical_documentation_available, crisp).
key_kind(non_compliance_persists_after_the_period, crisp).
key_kind(objection_raised_within_the_period, outside_fact).
key_kind(non_compliance_with_the_article_5_prohibition, crisp).

enumeration_atoms(high_risk_classification, [classified_under_annex_iii, classified_under_annex_i_only]).
enumeration_atoms(ce_marking_state, [affixed_in_accordance_with_article_48, affixed_in_violation_of_article_48, not_affixed]).
enumeration_atoms(eu_declaration_of_conformity_state, [drawn_up_correctly, drawn_up_incorrectly, not_drawn_up]).

kind_domain(outside_fact, _, [true, false]).
kind_domain(judgement, _, [true, false]).
kind_domain(crisp, _, [true, false]).
kind_domain(enumeration, Key, Atoms) :-
    enumeration_atoms(Key, Atoms).

key_domain(Key, Domain) :-
    key_kind(Key, Kind),
    kind_domain(Kind, Key, Domain).

query_keys(risk_procedure_status, [authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance, corrective_action_under_article_79_adequate_and_in_time]).
query_keys(classification_procedure_status, [classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk, corrective_action_under_article_80_adequate_and_in_time]).
query_keys(classification_fine_status, [classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_found_the_system_high_risk, brought_into_compliance_within_the_article_80_period, authority_established_misclassification_to_circumvent]).
query_keys(compliant_risk_procedure_status, [high_risk_classification, authority_found_that_the_compliant_system_presents_a_risk]).
query_keys(formal_non_compliance_status, [high_risk_classification, ce_marking_state, eu_declaration_of_conformity_state, registration_in_the_eu_database_carried_out, authorised_representative_required, authorised_representative_appointed, technical_documentation_available, non_compliance_persists_after_the_period]).
query_keys(provisional_measure_status, [objection_raised_within_the_period]).
query_keys(safeguard_time_limit, [non_compliance_with_the_article_5_prohibition]).

market_surveillance_procedures_status_values([not_applicable_on_date, no_duty_under_article_79, evaluation_required, relevant_operator_must_take_corrective_action, provisional_measures_required, no_duty_under_article_80, classification_evaluation_required, provider_must_bring_the_system_into_compliance, article_79_5_to_9_apply, not_subject_to_fines_under_article_80, subject_to_fines_under_article_80_4_and_article_80_7, subject_to_fines_under_article_80_7, subject_to_fines_under_article_80_4, no_duty_under_article_82, relevant_operator_must_remove_the_risk, no_formal_non_compliance, provider_must_end_the_non_compliance, restrictive_measures_required, union_safeguard_procedure, measure_deemed_justified, objection_period_running, thirty_days_from_receipt_of_the_notification, three_months_from_receipt_of_the_notification, sixty_days_from_the_notification, six_months_from_the_notification]).

risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, risk_procedure_status, arguments(AssessmentDate), Profile, Result, Basis, Citations).

classification_procedure_status(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, classification_procedure_status, arguments(AssessmentDate), Profile, Result, Basis, Citations).

classification_fine_status(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, classification_fine_status, arguments(AssessmentDate), Profile, Result, Basis, Citations).

compliant_risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, compliant_risk_procedure_status, arguments(AssessmentDate), Profile, Result, Basis, Citations).

formal_non_compliance_status(Profile, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, formal_non_compliance_status, arguments(AssessmentDate), Profile, Result, Basis, Citations).

provisional_measure_status(Profile, PeriodEnd, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, [date_argument(period_end, PeriodEnd), date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, provisional_measure_status, period_end_arguments(PeriodEnd, AssessmentDate), Profile, Result, Basis, Citations).

safeguard_time_limit(Profile, Period, AssessmentDate, Result, Citations) :-
    query_problems(Profile, [period_argument(Period), date_argument(assessment_date, AssessmentDate)], Problems),
    respond(Problems, safeguard_time_limit, period_arguments(Period, AssessmentDate), Profile, Result, _UnusedBasis, Citations).

respond([Problem|Problems], _, _, _, input_problems([Problem|Problems]), [], []).
respond([], Query, Arguments, Profile, Result, Basis, Citations) :-
    determine(Query, Arguments, Profile, Result, Basis, Citations).

query_problems(Profile, Checks, Problems) :-
    market_surveillance_procedures_input_problems(Profile, ProfileProblems),
    argument_problems(Checks, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

argument_problems([], []).
argument_problems([Check|Checks], Problems) :-
    argument_check(Check, Outcome),
    argument_problems(Checks, LaterProblems),
    add_problem(Outcome, LaterProblems, Problems).

add_problem(ok, Problems, Problems).
add_problem(problem(Problem), Problems, [Problem|Problems]).

argument_check(date_argument(Name, Term), Outcome) :-
    valid_date_t(Term, Truth),
    argument_outcome(Truth, Name, Outcome).
argument_check(period_argument(Term), Outcome) :-
    valid_period_t(Term, Truth),
    argument_outcome(Truth, period, Outcome).

argument_outcome(true, _, ok).
argument_outcome(false, Name, problem(wrong_type(Name))).

valid_period_t(Term, Truth) :-
    term_variables(Term, Variables),
    ground_period_t(Variables, Term, Truth).

ground_period_t([_|_], _, false).
ground_period_t([], Term, Truth) :-
    memberd_t(Term, [objection_period, commission_decision_period], Truth).

valid_date_t(Term, Truth) :-
    term_variables(Term, Variables),
    ground_date_t(Variables, Term, Truth).

ground_date_t([_|_], _, false).
ground_date_t([], Term, Truth) :-
    date_shape_t(Term, Truth).

date_shape_t(date(Year, Month, Day), Truth) :-
    numlist(1, 9999, Years),
    memberd_t(Year, Years, YearTruth),
    date_year_t(YearTruth, Year, Month, Day, Truth).
date_shape_t(Term, false) :-
    Term \= date(_, _, _).

date_year_t(false, _, _, _, false).
date_year_t(true, Year, Month, Day, Truth) :-
    memberd_t(Month, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], MonthTruth),
    date_month_t(MonthTruth, Year, Month, Day, Truth).

date_month_t(false, _, _, _, false).
date_month_t(true, Year, Month, Day, Truth) :-
    month_last_day(Year, Month, LastDay),
    numlist(1, LastDay, Days),
    memberd_t(Day, Days, Truth).

before_t(date(FirstYear, FirstMonth, FirstDay), date(SecondYear, SecondMonth, SecondDay), Truth) :-
    FirstIndex #= FirstYear * 10000 + FirstMonth * 100 + FirstDay,
    SecondIndex #= SecondYear * 10000 + SecondMonth * 100 + SecondDay,
    index_before(FirstIndex, SecondIndex, Truth).

index_before(FirstIndex, SecondIndex, true) :-
    FirstIndex #< SecondIndex.
index_before(FirstIndex, SecondIndex, false) :-
    FirstIndex #>= SecondIndex.

determine(Query, Arguments, Profile, Result, Basis, Citations) :-
    query_keys(Query, Keys),
    key_states(Keys, Profile, States),
    state_choices(States, ChoiceRows),
    findall(Completion - Outcome, (completion(ChoiceRows, Completion), completion_answer(Query, Arguments, Completion, Outcome)), Answered),
    findall(Outcome, member(_ - Outcome, Answered), Outcomes),
    sort(Outcomes, Distinct),
    settle(Distinct, Query, Arguments, Profile, States, Answered, Result, Basis, Citations).

key_states([], _, []).
key_states([Key|Keys], Profile, [Key - State|States]) :-
    key_state(Profile, Key, State),
    key_states(Keys, Profile, States).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    value_state(Value, State).

value_state(attested(Value, _), known(Value)).
value_state(Value, known(Value)) :-
    atom(Value),
    dif(Value, unsure).
value_state(unsure, unsure).

key_choices(_, known(Value), [Value]).
key_choices(_, unsure, [true, false]).
key_choices(Key, absent, Domain) :-
    key_domain(Key, Domain).

state_choices([], []).
state_choices([Key - State|States], [Key - Choices|Rows]) :-
    key_choices(Key, State, Choices),
    state_choices(States, Rows).

completion([], []).
completion([Key - Choices|Rows], [Key - Value|Values]) :-
    member(Value, Choices),
    completion(Rows, Values).

completion_value(Completion, Key, Value) :-
    member(Key - Value, Completion).

completion_answer(Query, Arguments, Completion, outcome(Result, CitationSet, BasisKeys)) :-
    query_ladder(Query, Arguments, Completion, ladder(Result, BasisKeys, Citations)),
    sort(Citations, CitationSet).

settle([outcome(Result, Citations, BasisKeys)], _, _, Profile, _, _, Result, Basis, Citations) :-
    basis_terms(BasisKeys, Profile, Basis).
settle([_, _|_], Query, Arguments, _, States, Answered, Result, [], []) :-
    unsettled(Query, Arguments, States, Answered, Result).

basis_terms([], _, []).
basis_terms([Key|Keys], Profile, [outside_fact(Key, Attested)|Terms]) :-
    profile_get(Profile, Key, Attested),
    basis_terms(Keys, Profile, Terms).

unsettled(Query, Arguments, States, Answered, Result) :-
    absent_split(States, OutsideKeys, OtherKeys),
    mattering(OtherKeys, Query, Arguments, States, Answered, MatteringOther),
    eligible(MatteringOther, MatteringOther, States, Eligible),
    missing_choice(MatteringOther, Eligible, Query, Arguments, States, Answered, OutsideKeys, Result).

missing_choice([_|_], [Key|_], _, _, _, _, _, indeterminate([Key])).
missing_choice([Key - _|_], [], _, _, _, _, _, indeterminate([Key])).
missing_choice([], _, Query, Arguments, States, Answered, OutsideKeys, Result) :-
    mattering(OutsideKeys, Query, Arguments, States, Answered, MatteringOutside),
    outside_choice(MatteringOutside, Query, Arguments, States, Answered, Result).

outside_choice([Key - _|_], _, _, States, _, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)])) :-
    outside_fact_row(Key, Citation, Target),
    referral_pairs(States, Key, Pairs).
outside_choice([], Query, Arguments, States, Answered, needs_legal_review(open_textured(Judgement, Citation), [inputs_relied_on(Pairs)])) :-
    findall(Key, member(Key - unsure, States), UnsureKeys),
    mattering(UnsureKeys, Query, Arguments, States, Answered, [Judgement - _|_]),
    referral_row(Query, Judgement, Citation),
    referral_pairs(States, no_outside_fact, Pairs).

absent_split([], [], []).
absent_split([Key - absent|States], OutsideKeys, OtherKeys) :-
    key_kind(Key, Kind),
    absent_by_kind(Kind, Key, States, OutsideKeys, OtherKeys).
absent_split([_ - known(_)|States], OutsideKeys, OtherKeys) :-
    absent_split(States, OutsideKeys, OtherKeys).
absent_split([_ - unsure|States], OutsideKeys, OtherKeys) :-
    absent_split(States, OutsideKeys, OtherKeys).

absent_by_kind(outside_fact, Key, States, [Key|OutsideKeys], OtherKeys) :-
    absent_split(States, OutsideKeys, OtherKeys).
absent_by_kind(Kind, Key, States, OutsideKeys, [Key|OtherKeys]) :-
    dif(Kind, outside_fact),
    absent_split(States, OutsideKeys, OtherKeys).

mattering([], _, _, _, _, []).
mattering([Key|Keys], Query, Arguments, States, Answered, Mattering) :-
    key_witnesses(Key, Query, Arguments, States, Answered, Witnesses),
    mattering(Keys, Query, Arguments, States, Answered, LaterMattering),
    keep_mattering(Witnesses, Key, LaterMattering, Mattering).

keep_mattering([], _, LaterMattering, LaterMattering).
keep_mattering([Witness|Witnesses], Key, LaterMattering, [Key - [Witness|Witnesses]|LaterMattering]).

key_witnesses(Key, Query, Arguments, States, Answered, Witnesses) :-
    member(Key - State, States),
    key_choices(Key, State, Choices),
    findall(First, witness(Key, Choices, Query, Arguments, Answered, First), Witnesses).

witness(Key, Choices, Query, Arguments, Answered, First) :-
    member(First - FirstOutcome, Answered),
    completion_value(First, Key, FirstValue),
    member(OtherValue, Choices),
    dif(FirstValue, OtherValue),
    replace_value(First, Key, OtherValue, Other),
    completion_answer(Query, Arguments, Other, OtherOutcome),
    dif(FirstOutcome, OtherOutcome).

replace_value([Key - _|Rest], Key, Value, [Key - Value|Rest]).
replace_value([OtherKey - OtherValue|Rest], Key, Value, [OtherKey - OtherValue|NewRest]) :-
    dif(OtherKey, Key),
    replace_value(Rest, Key, Value, NewRest).

eligible([], _, _, []).
eligible([Key - Witnesses|Rest], All, States, Eligible) :-
    findall(Other, (member(Other - OtherWitnesses, All), dif(Other, Key), behind(Key, Witnesses, Other, OtherWitnesses, States)), Fronts),
    eligible(Rest, All, States, LaterEligible),
    keep_unblocked(Fronts, Key, LaterEligible, Eligible).

keep_unblocked([], Key, LaterEligible, [Key|LaterEligible]).
keep_unblocked([_|_], _, LaterEligible, LaterEligible).

behind(Key, Witnesses, Other, OtherWitnesses, States) :-
    values_of(Other, Witnesses, OtherValues),
    state_domain(Other, States, OtherDomain),
    dif(OtherValues, OtherDomain),
    values_of(Key, OtherWitnesses, KeyValues),
    state_domain(Key, States, KeyDomain),
    KeyValues == KeyDomain.

values_of(Key, Completions, Sorted) :-
    findall(Value, (member(Completion, Completions), completion_value(Completion, Key, Value)), Values),
    sort(Values, Sorted).

state_domain(Key, States, Sorted) :-
    member(Key - State, States),
    key_choices(Key, State, Choices),
    sort(Choices, Sorted).

referral_pairs([], _, []).
referral_pairs([Key - State|States], Referred, Pairs) :-
    key_kind(Key, Kind),
    pair_item(Kind, Key, State, Referred, Item),
    referral_pairs(States, Referred, LaterPairs),
    add_pair(Item, LaterPairs, Pairs).

add_pair(none, LaterPairs, LaterPairs).
add_pair(pair(Pair), LaterPairs, [Pair|LaterPairs]).

pair_item(judgement, Key, known(Value), _, pair(Key - Value)).
pair_item(judgement, Key, unsure, _, pair(Key - unsure)).
pair_item(judgement, _, absent, _, none).
pair_item(outside_fact, Key, absent, Referred, pair(Key - absent)) :-
    Key == Referred.
pair_item(outside_fact, Key, absent, Referred, none) :-
    Key \== Referred.
pair_item(outside_fact, _, known(_), _, none).
pair_item(crisp, _, _, _, none).
pair_item(enumeration, _, _, _, none).

query_ladder(risk_procedure_status, Arguments, Completion, Ladder) :-
    risk_ladder(Arguments, Completion, Ladder).
query_ladder(classification_procedure_status, Arguments, Completion, Ladder) :-
    classification_ladder(Arguments, Completion, Ladder).
query_ladder(classification_fine_status, Arguments, Completion, Ladder) :-
    fine_ladder(Arguments, Completion, Ladder).
query_ladder(compliant_risk_procedure_status, Arguments, Completion, Ladder) :-
    compliant_ladder(Arguments, Completion, Ladder).
query_ladder(formal_non_compliance_status, Arguments, Completion, Ladder) :-
    formal_ladder(Arguments, Completion, Ladder).
query_ladder(provisional_measure_status, Arguments, Completion, Ladder) :-
    provisional_ladder(Arguments, Completion, Ladder).
query_ladder(safeguard_time_limit, Arguments, Completion, Ladder) :-
    safeguard_ladder(Arguments, Completion, Ladder).

risk_ladder(arguments(AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113),
    application_date(general_application, Start, _),
    before_t(AssessmentDate, Start, Before),
    risk_dated(Before, Completion, Ladder).

risk_dated(true, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)])) :-
    implements(eu_reg_2024_1689_art_113).
risk_dated(false, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_79_1),
    completion_value(Completion, authority_has_sufficient_reason_to_consider_a_risk, Reason),
    risk_reason(Reason, Completion, Ladder).

risk_reason(false, _, ladder(no_duty_under_article_79, [], [cite(eu_reg_2024_1689_art_79_1), cite(eu_reg_2024_1689_art_79_2)])) :-
    implements(eu_reg_2024_1689_art_79_1).
risk_reason(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_79_2),
    completion_value(Completion, authority_found_non_compliance, Finding),
    risk_finding(Finding, Completion, Ladder).

risk_finding(false, _, ladder(evaluation_required, [authority_has_sufficient_reason_to_consider_a_risk], [cite(eu_reg_2024_1689_art_79_1), cite(eu_reg_2024_1689_art_79_2)])) :-
    implements(eu_reg_2024_1689_art_79_2).
risk_finding(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_79_2),
    completion_value(Completion, corrective_action_under_article_79_adequate_and_in_time, Corrective),
    risk_corrective(Corrective, Ladder).

risk_corrective(true, ladder(relevant_operator_must_take_corrective_action, [authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance], [cite(eu_reg_2024_1689_art_79_2), cite(eu_reg_2024_1689_art_79_4)])) :-
    implements(eu_reg_2024_1689_art_79_4).
risk_corrective(false, ladder(provisional_measures_required, [authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance], [cite(eu_reg_2024_1689_art_79_2), cite(eu_reg_2024_1689_art_79_5)])) :-
    implements(eu_reg_2024_1689_art_79_5).

classification_ladder(arguments(AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    application_date(annex_iii_high_risk, Start, _),
    before_t(AssessmentDate, Start, Before),
    classification_dated(Before, Completion, Ladder).

classification_dated(true, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)])) :-
    implements(eu_reg_2024_1689_art_113_c_i).
classification_dated(false, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_1),
    completion_value(Completion, classified_by_the_provider_as_non_high_risk_under_article_6_3, Classified),
    classification_by_provider(Classified, Completion, Ladder).

classification_by_provider(false, _, ladder(no_duty_under_article_80, [], [cite(eu_reg_2024_1689_art_80_1)])) :-
    implements(eu_reg_2024_1689_art_80_1).
classification_by_provider(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_1),
    completion_value(Completion, authority_has_sufficient_reason_to_consider_the_system_high_risk, Reason),
    classification_reason(Reason, Completion, Ladder).

classification_reason(false, _, ladder(no_duty_under_article_80, [], [cite(eu_reg_2024_1689_art_80_1)])) :-
    implements(eu_reg_2024_1689_art_80_1).
classification_reason(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_2),
    completion_value(Completion, authority_found_the_system_high_risk, Finding),
    classification_finding(Finding, Completion, Ladder).

classification_finding(false, _, ladder(classification_evaluation_required, [authority_has_sufficient_reason_to_consider_the_system_high_risk], [cite(eu_reg_2024_1689_art_80_1)])) :-
    implements(eu_reg_2024_1689_art_80_1).
classification_finding(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_2),
    completion_value(Completion, corrective_action_under_article_80_adequate_and_in_time, Corrective),
    classification_corrective(Corrective, Ladder).

classification_corrective(true, ladder(provider_must_bring_the_system_into_compliance, [authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk], [cite(eu_reg_2024_1689_art_80_2), cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_5)])) :-
    implements(eu_reg_2024_1689_art_80_5).
classification_corrective(false, ladder(article_79_5_to_9_apply, [authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk], [cite(eu_reg_2024_1689_art_80_2), cite(eu_reg_2024_1689_art_80_6), cite(eu_reg_2024_1689_art_79_5)])) :-
    implements(eu_reg_2024_1689_art_80_6).

fine_ladder(arguments(AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    application_date(annex_iii_high_risk, Start, _),
    before_t(AssessmentDate, Start, Before),
    fine_dated(Before, Completion, Ladder).

fine_dated(true, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)])) :-
    implements(eu_reg_2024_1689_art_113_c_i).
fine_dated(false, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_4),
    completion_value(Completion, classified_by_the_provider_as_non_high_risk_under_article_6_3, Classified),
    fine_by_provider(Classified, Completion, Ladder).

fine_by_provider(false, _, ladder(not_subject_to_fines_under_article_80, [], [cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_7)])) :-
    implements(eu_reg_2024_1689_art_80_4).
fine_by_provider(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_4),
    completion_value(Completion, authority_found_the_system_high_risk, Finding),
    fine_finding(Finding, Completion, Ladder).

fine_finding(false, _, ladder(not_subject_to_fines_under_article_80, [], [cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_7)])) :-
    implements(eu_reg_2024_1689_art_80_7).
fine_finding(true, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_80_7),
    completion_value(Completion, authority_established_misclassification_to_circumvent, Misclassification),
    completion_value(Completion, brought_into_compliance_within_the_article_80_period, Brought),
    fine_grounds(Misclassification, Brought, Ladder).

fine_grounds(true, false, ladder(subject_to_fines_under_article_80_4_and_article_80_7, [authority_found_the_system_high_risk, authority_established_misclassification_to_circumvent], [cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_7)])) :-
    implements(eu_reg_2024_1689_art_80_7).
fine_grounds(true, true, ladder(subject_to_fines_under_article_80_7, [authority_found_the_system_high_risk, authority_established_misclassification_to_circumvent], [cite(eu_reg_2024_1689_art_80_7)])) :-
    implements(eu_reg_2024_1689_art_80_7).
fine_grounds(false, false, ladder(subject_to_fines_under_article_80_4, [authority_found_the_system_high_risk], [cite(eu_reg_2024_1689_art_80_4)])) :-
    implements(eu_reg_2024_1689_art_80_4).
fine_grounds(false, true, ladder(not_subject_to_fines_under_article_80, [], [cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_7)])) :-
    implements(eu_reg_2024_1689_art_80_4).

compliant_ladder(arguments(AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    application_date(annex_iii_high_risk, Start, _),
    before_t(AssessmentDate, Start, Before),
    compliant_dated(Before, AssessmentDate, Completion, Ladder).

compliant_dated(true, _, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)])) :-
    implements(eu_reg_2024_1689_art_113_c_i).
compliant_dated(false, AssessmentDate, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    completion_value(Completion, high_risk_classification, Classification),
    application_date(annex_i_high_risk, LaterStart, _),
    before_t(AssessmentDate, LaterStart, BeforeLater),
    classification_window(Classification, BeforeLater, Window),
    compliant_window(Window, Completion, Ladder).

classification_window(classified_under_annex_i_only, true, closed) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
classification_window(classified_under_annex_i_only, false, open) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
classification_window(classified_under_annex_iii, _, open) :-
    implements(eu_reg_2024_1689_art_113_c_i).

compliant_window(closed, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)])) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
compliant_window(open, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_82_1),
    completion_value(Completion, authority_found_that_the_compliant_system_presents_a_risk, Finding),
    compliant_finding(Finding, Ladder).

compliant_finding(false, ladder(no_duty_under_article_82, [], [cite(eu_reg_2024_1689_art_82_1)])) :-
    implements(eu_reg_2024_1689_art_82_1).
compliant_finding(true, ladder(relevant_operator_must_remove_the_risk, [authority_found_that_the_compliant_system_presents_a_risk], [cite(eu_reg_2024_1689_art_82_1), cite(eu_reg_2024_1689_art_82_2)])) :-
    implements(eu_reg_2024_1689_art_82_2).

formal_ladder(arguments(AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    application_date(annex_iii_high_risk, Start, _),
    before_t(AssessmentDate, Start, Before),
    formal_dated(Before, AssessmentDate, Completion, Ladder).

formal_dated(true, _, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)])) :-
    implements(eu_reg_2024_1689_art_113_c_i).
formal_dated(false, AssessmentDate, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    completion_value(Completion, high_risk_classification, Classification),
    application_date(annex_i_high_risk, LaterStart, _),
    before_t(AssessmentDate, LaterStart, BeforeLater),
    classification_window(Classification, BeforeLater, Window),
    formal_window(Window, Completion, Ladder).

formal_window(closed, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)])) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
formal_window(open, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_83_1),
    formal_conformity(Completion, Conforms),
    formal_finding(Conforms, Completion, Ladder).

formal_conformity(Completion, Conforms) :-
    implements(eu_reg_2024_1689_art_83_1),
    completion_value(Completion, ce_marking_state, Marking),
    completion_value(Completion, eu_declaration_of_conformity_state, Declaration),
    completion_value(Completion, registration_in_the_eu_database_carried_out, Registration),
    completion_value(Completion, authorised_representative_required, Required),
    completion_value(Completion, authorised_representative_appointed, Appointed),
    completion_value(Completion, technical_documentation_available, Documentation),
    ce_marking_conforms(Marking, MarkingConforms),
    declaration_conforms(Declaration, DeclarationConforms),
    registration_conforms(Registration, RegistrationConforms),
    representative_conforms(Required, Appointed, RepresentativeConforms),
    documentation_conforms(Documentation, DocumentationConforms),
    all_true([MarkingConforms, DeclarationConforms, RegistrationConforms, RepresentativeConforms, DocumentationConforms], Conforms).

all_true([], true).
all_true([true|Truths], Truth) :-
    all_true(Truths, Truth).
all_true([false|_], false).

ce_marking_conforms(affixed_in_accordance_with_article_48, true) :-
    implements(eu_reg_2024_1689_art_83_1_a).
ce_marking_conforms(affixed_in_violation_of_article_48, false) :-
    implements(eu_reg_2024_1689_art_83_1_a).
ce_marking_conforms(not_affixed, false) :-
    implements(eu_reg_2024_1689_art_83_1_b).

declaration_conforms(drawn_up_correctly, true) :-
    implements(eu_reg_2024_1689_art_83_1_d).
declaration_conforms(drawn_up_incorrectly, false) :-
    implements(eu_reg_2024_1689_art_83_1_d).
declaration_conforms(not_drawn_up, false) :-
    implements(eu_reg_2024_1689_art_83_1_c).

registration_conforms(true, true) :-
    implements(eu_reg_2024_1689_art_83_1_e).
registration_conforms(false, false) :-
    implements(eu_reg_2024_1689_art_83_1_e).

representative_conforms(true, false, false) :-
    implements(eu_reg_2024_1689_art_83_1_f).
representative_conforms(true, true, true) :-
    implements(eu_reg_2024_1689_art_83_1_f).
representative_conforms(false, _, true) :-
    implements(eu_reg_2024_1689_art_83_1_f).

documentation_conforms(true, true) :-
    implements(eu_reg_2024_1689_art_83_1_g).
documentation_conforms(false, false) :-
    implements(eu_reg_2024_1689_art_83_1_g).

formal_finding(true, _, ladder(no_formal_non_compliance, [], [cite(eu_reg_2024_1689_art_83_1), cite(eu_reg_2024_1689_art_83_1_a), cite(eu_reg_2024_1689_art_83_1_b), cite(eu_reg_2024_1689_art_83_1_c), cite(eu_reg_2024_1689_art_83_1_d), cite(eu_reg_2024_1689_art_83_1_e), cite(eu_reg_2024_1689_art_83_1_f), cite(eu_reg_2024_1689_art_83_1_g)])) :-
    implements(eu_reg_2024_1689_art_83_1).
formal_finding(false, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_83_1),
    completion_value(Completion, non_compliance_persists_after_the_period, Persists),
    formal_persistence(Persists, Ladder).

formal_persistence(false, ladder(provider_must_end_the_non_compliance, [], [cite(eu_reg_2024_1689_art_83_1), cite(eu_reg_2024_1689_art_83_1_a), cite(eu_reg_2024_1689_art_83_1_b), cite(eu_reg_2024_1689_art_83_1_c), cite(eu_reg_2024_1689_art_83_1_d), cite(eu_reg_2024_1689_art_83_1_e), cite(eu_reg_2024_1689_art_83_1_f), cite(eu_reg_2024_1689_art_83_1_g)])) :-
    implements(eu_reg_2024_1689_art_83_1).
formal_persistence(true, ladder(restrictive_measures_required, [], [cite(eu_reg_2024_1689_art_83_1), cite(eu_reg_2024_1689_art_83_1_a), cite(eu_reg_2024_1689_art_83_1_b), cite(eu_reg_2024_1689_art_83_1_c), cite(eu_reg_2024_1689_art_83_1_d), cite(eu_reg_2024_1689_art_83_1_e), cite(eu_reg_2024_1689_art_83_1_f), cite(eu_reg_2024_1689_art_83_1_g), cite(eu_reg_2024_1689_art_83_2)])) :-
    implements(eu_reg_2024_1689_art_83_2).

provisional_ladder(period_end_arguments(PeriodEnd, AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113),
    application_date(general_application, Start, _),
    before_t(AssessmentDate, Start, Before),
    provisional_dated(Before, PeriodEnd, AssessmentDate, Completion, Ladder).

provisional_dated(true, _, _, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)])) :-
    implements(eu_reg_2024_1689_art_113).
provisional_dated(false, PeriodEnd, AssessmentDate, Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_79_8),
    completion_value(Completion, objection_raised_within_the_period, Objection),
    provisional_objection(Objection, PeriodEnd, AssessmentDate, Ladder).

provisional_objection(true, _, _, ladder(union_safeguard_procedure, [objection_raised_within_the_period], [cite(eu_reg_2024_1689_art_79_8), cite(eu_reg_2024_1689_art_81_1)])) :-
    implements(eu_reg_2024_1689_art_81_1).
provisional_objection(false, PeriodEnd, AssessmentDate, Ladder) :-
    implements(eu_reg_2024_1689_art_79_8),
    before_t(PeriodEnd, AssessmentDate, After),
    provisional_period(After, Ladder).

provisional_period(true, ladder(measure_deemed_justified, [objection_raised_within_the_period], [cite(eu_reg_2024_1689_art_79_8)])) :-
    implements(eu_reg_2024_1689_art_79_8).
provisional_period(false, ladder(objection_period_running, [objection_raised_within_the_period], [cite(eu_reg_2024_1689_art_79_8)])) :-
    implements(eu_reg_2024_1689_art_79_8).

safeguard_ladder(period_arguments(Period, AssessmentDate), Completion, Ladder) :-
    implements(eu_reg_2024_1689_art_113),
    application_date(general_application, Start, _),
    before_t(AssessmentDate, Start, Before),
    safeguard_dated(Before, Period, Completion, Ladder).

safeguard_dated(true, _, _, ladder(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)])) :-
    implements(eu_reg_2024_1689_art_113).
safeguard_dated(false, Period, Completion, ladder(Result, [], [Citation])) :-
    implements(eu_reg_2024_1689_art_79_8),
    completion_value(Completion, non_compliance_with_the_article_5_prohibition, ArticleFiveGround),
    safeguard_period(Period, ArticleFiveGround, Result, Citation).

decide_market_surveillance_procedures(request(Query, Profile, Arguments), market_surveillance_procedures_verdict(Result, Basis, Citations)) :-
    request_answer(Query, Profile, Arguments, Result, Basis, Citations).

request_answer(risk_procedure_status, Profile, [AssessmentDate], Result, Basis, Citations) :-
    risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(classification_procedure_status, Profile, [AssessmentDate], Result, Basis, Citations) :-
    classification_procedure_status(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(classification_fine_status, Profile, [AssessmentDate], Result, Basis, Citations) :-
    classification_fine_status(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(compliant_risk_procedure_status, Profile, [AssessmentDate], Result, Basis, Citations) :-
    compliant_risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(formal_non_compliance_status, Profile, [AssessmentDate], Result, Basis, Citations) :-
    formal_non_compliance_status(Profile, AssessmentDate, Result, Basis, Citations).
request_answer(provisional_measure_status, Profile, [PeriodEnd, AssessmentDate], Result, Basis, Citations) :-
    provisional_measure_status(Profile, PeriodEnd, AssessmentDate, Result, Basis, Citations).
request_answer(safeguard_time_limit, Profile, [Period, AssessmentDate], Result, [], Citations) :-
    safeguard_time_limit(Profile, Period, AssessmentDate, Result, Citations).

market_surveillance_procedures_status(Request, Status) :-
    decide_market_surveillance_procedures(Request, market_surveillance_procedures_verdict(Status, _Basis, _Citations)).

market_surveillance_procedures_checklist(request(Query, Profile, Arguments), [item(determination(Query), Result, Citations)|PointItems]) :-
    decide_market_surveillance_procedures(request(Query, Profile, Arguments), market_surveillance_procedures_verdict(Result, _Basis, Citations)),
    point_items(Query, Profile, PointItems).

point_items(formal_non_compliance_status, Profile, Items) :-
    market_surveillance_procedures_input_problems(Profile, Problems),
    formal_point_items(Problems, Profile, Items).
point_items(Query, _, []) :-
    dif(Query, formal_non_compliance_status).

formal_point_items([_|_], _, []).
formal_point_items([], Profile, [MarkingItem, DeclarationItem, RegistrationItem, RepresentativeItem, DocumentationItem]) :-
    single_key_item(Profile, ce_marking_state, ce_marking, cite(eu_reg_2024_1689_art_83_1_a), MarkingItem),
    single_key_item(Profile, eu_declaration_of_conformity_state, eu_declaration_of_conformity, cite(eu_reg_2024_1689_art_83_1_c), DeclarationItem),
    single_key_item(Profile, registration_in_the_eu_database_carried_out, registration_in_the_eu_database, cite(eu_reg_2024_1689_art_83_1_e), RegistrationItem),
    representative_item(Profile, RepresentativeItem),
    single_key_item(Profile, technical_documentation_available, technical_documentation, cite(eu_reg_2024_1689_art_83_1_g), DocumentationItem).

single_key_item(Profile, Key, Identifier, Citation, item(Identifier, Status, Citation)) :-
    key_state(Profile, Key, State),
    single_key_status(State, Key, Status).

single_key_status(absent, Key, unknown([Key])).
single_key_status(known(Value), Key, Status) :-
    point_conforms(Key, Value, Conforms),
    conformity_status(Conforms, Key, Value, Status).

point_conforms(ce_marking_state, Value, Conforms) :-
    ce_marking_conforms(Value, Conforms).
point_conforms(eu_declaration_of_conformity_state, Value, Conforms) :-
    declaration_conforms(Value, Conforms).
point_conforms(registration_in_the_eu_database_carried_out, Value, Conforms) :-
    registration_conforms(Value, Conforms).
point_conforms(technical_documentation_available, Value, Conforms) :-
    documentation_conforms(Value, Conforms).

conformity_status(true, _, _, met).
conformity_status(false, Key, Value, unmet(finding(Key, Value))).

representative_item(Profile, item(authorised_representative, Status, cite(eu_reg_2024_1689_art_83_1_f))) :-
    key_state(Profile, authorised_representative_required, RequiredState),
    key_state(Profile, authorised_representative_appointed, AppointedState),
    representative_status(RequiredState, AppointedState, Status).

representative_status(known(false), _, met).
representative_status(known(true), known(Appointed), Status) :-
    representative_conforms(true, Appointed, Conforms),
    conformity_status(Conforms, authorised_representative_appointed, Appointed, Status).
representative_status(known(true), absent, unknown([authorised_representative_appointed])).
representative_status(absent, _, unknown([authorised_representative_required])).

market_surveillance_procedures_decision_resolvable(Request) :-
    decide_market_surveillance_procedures(Request, _Verdict).

test(risk_without_adequate_action_requires_provisional_measures) :-
    Profile = [attribute(authority_has_sufficient_reason_to_consider_a_risk, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(authority_found_non_compliance, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(corrective_action_under_article_79_adequate_and_in_time, false)],
    risk_procedure_status(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == provisional_measures_required,
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, attested(true, attestation(host, recorded_at, stated_reason, none))), outside_fact(authority_found_non_compliance, attested(true, attestation(host, recorded_at, stated_reason, none)))],
    sort(Citations, [cite(eu_reg_2024_1689_art_79_2), cite(eu_reg_2024_1689_art_79_5)]).
test(risk_before_the_general_date_is_not_applicable) :-
    risk_procedure_status([], date(2026, 8, 1), Result, Basis, Citations),
    Result == not_applicable_on_date,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(risk_on_an_empty_profile_names_the_judgement) :-
    risk_procedure_status([], date(2026, 8, 2), Result, Basis, Citations),
    Result == indeterminate([corrective_action_under_article_79_adequate_and_in_time]),
    Basis == [],
    Citations == [].
test(risk_with_an_absent_outside_fact_is_referred_on) :-
    risk_procedure_status([attribute(corrective_action_under_article_79_adequate_and_in_time, true)], date(2027, 1, 1), Result, _, _),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_79_2), cite(market_surveillance_authority_consideration_of_a_risk)), [resolution(cite(market_surveillance_authority_consideration_of_a_risk), not_attempted), inputs_relied_on([authority_has_sufficient_reason_to_consider_a_risk - absent, corrective_action_under_article_79_adequate_and_in_time - true])]).
test(risk_with_an_unsure_judgement_goes_to_a_lawyer) :-
    Profile = [attribute(authority_has_sufficient_reason_to_consider_a_risk, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(authority_found_non_compliance, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(corrective_action_under_article_79_adequate_and_in_time, unsure)],
    risk_procedure_status(Profile, date(2027, 1, 1), Result, _, _),
    Result == needs_legal_review(open_textured(corrective_action_under_article_79_adequate_and_in_time, cite(eu_reg_2024_1689_art_79_5)), [inputs_relied_on([corrective_action_under_article_79_adequate_and_in_time - unsure])]).
test(an_impossible_date_is_an_input_problem) :-
    risk_procedure_status([], date(2027, 2, 29), Result, Basis, Citations),
    Result == input_problems([wrong_type(assessment_date)]),
    Basis == [],
    Citations == [].
test(an_unknown_key_is_an_input_problem) :-
    risk_procedure_status([attribute(colour, red)], date(2027, 1, 1), Result, _, _),
    Result == input_problems([unknown_key(colour)]).
test(both_fine_grounds_are_named) :-
    Profile = [attribute(classified_by_the_provider_as_non_high_risk_under_article_6_3, true), attribute(authority_found_the_system_high_risk, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(brought_into_compliance_within_the_article_80_period, false), attribute(authority_established_misclassification_to_circumvent, attested(true, attestation(host, recorded_at, stated_reason, none)))],
    classification_fine_status(Profile, date(2028, 1, 1), Result, Basis, Citations),
    Result == subject_to_fines_under_article_80_4_and_article_80_7,
    Basis == [outside_fact(authority_found_the_system_high_risk, attested(true, attestation(host, recorded_at, stated_reason, none))), outside_fact(authority_established_misclassification_to_circumvent, attested(true, attestation(host, recorded_at, stated_reason, none)))],
    sort(Citations, [cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_7)]).
test(a_conforming_system_has_no_formal_non_compliance) :-
    Profile = [attribute(high_risk_classification, classified_under_annex_iii), attribute(ce_marking_state, affixed_in_accordance_with_article_48), attribute(eu_declaration_of_conformity_state, drawn_up_correctly), attribute(registration_in_the_eu_database_carried_out, true), attribute(authorised_representative_required, false), attribute(technical_documentation_available, true)],
    formal_non_compliance_status(Profile, date(2028, 1, 1), Result, Basis, _),
    Result == no_formal_non_compliance,
    Basis == [].
test(an_annex_i_only_system_is_judged_from_august_2028) :-
    formal_non_compliance_status([attribute(high_risk_classification, classified_under_annex_i_only)], date(2028, 1, 1), Result, _, Citations),
    Result == not_applicable_on_date,
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(an_annex_i_only_system_is_bound_from_august_2028) :-
    compliant_risk_procedure_status([attribute(high_risk_classification, classified_under_annex_i_only), attribute(authority_found_that_the_compliant_system_presents_a_risk, attested(true, attestation(host, recorded_at, stated_reason, none)))], date(2028, 8, 2), relevant_operator_must_remove_the_risk, _, _).
test(no_objection_after_the_period_end_is_deemed_justified) :-
    provisional_measure_status([attribute(objection_raised_within_the_period, attested(false, attestation(host, recorded_at, stated_reason, none)))], date(2026, 11, 30), date(2026, 12, 1), Result, _, _),
    Result == measure_deemed_justified.
test(on_the_period_end_the_period_is_running) :-
    provisional_measure_status([attribute(objection_raised_within_the_period, attested(false, attestation(host, recorded_at, stated_reason, none)))], date(2026, 11, 30), date(2026, 11, 30), Result, _, _),
    Result == objection_period_running.
test(an_article_5_objection_period_is_thirty_days) :-
    safeguard_time_limit([attribute(non_compliance_with_the_article_5_prohibition, true)], objection_period, date(2026, 9, 1), Result, Citations),
    Result == thirty_days_from_receipt_of_the_notification,
    Citations == [cite(eu_reg_2024_1689_art_79_8)].
test(an_unknown_period_is_an_input_problem) :-
    safeguard_time_limit([], weekly, date(2026, 9, 1), Result, Citations),
    Result == input_problems([wrong_type(period)]),
    Citations == [].

test(risk_without_adequate_action_is_not_corrective_only, fail) :-
    Profile = [attribute(authority_has_sufficient_reason_to_consider_a_risk, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(authority_found_non_compliance, attested(true, attestation(host, recorded_at, stated_reason, none))), attribute(corrective_action_under_article_79_adequate_and_in_time, false)],
    risk_procedure_status(Profile, date(2026, 9, 1), relevant_operator_must_take_corrective_action, _, _).
test(an_annex_i_only_system_is_not_bound_before_august_2028, fail) :-
    compliant_risk_procedure_status([attribute(high_risk_classification, classified_under_annex_i_only), attribute(authority_found_that_the_compliant_system_presents_a_risk, attested(true, attestation(host, recorded_at, stated_reason, none)))], date(2028, 1, 1), relevant_operator_must_remove_the_risk, _, _).
