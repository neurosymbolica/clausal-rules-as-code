% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_kernel, [high_risk_requirements_input_problems/2, real_calendar_day_t/2, real_calendar_day/1, day_key/2, day_before/2, day_on_or_after/2, day_before_t/3, status_rule/6]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3]).
:- use_module(deadline_lib, [month_last_day/3]).

high_risk_requirements_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [system_is_a_high_risk_ai_system_listed_in_annex_iii, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, system_listed_under_point_1_a_of_annex_iii, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, union_or_national_law_considers_the_separate_verification_disproportionate, uses_techniques_involving_the_training_of_ai_models_with_data, provider_is_an_sme_including_a_start_up_or_an_smc, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, significant_changes_in_design_as_from_the_chapter_iii_date, intended_to_be_used_by_public_authorities, system_is_a_component_of_products, pre_determined_changes_to_the_system_and_its_performance, related_to_a_product_covered_by_annex_i_section_a],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(system_is_a_high_risk_ai_system_listed_in_annex_iii, boolean).
key_type(system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, boolean).
key_type(system_listed_under_point_1_a_of_annex_iii, boolean).
key_type(used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, boolean).
key_type(union_or_national_law_considers_the_separate_verification_disproportionate, boolean).
key_type(uses_techniques_involving_the_training_of_ai_models_with_data, boolean).
key_type(provider_is_an_sme_including_a_start_up_or_an_smc, boolean).
key_type(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, boolean).
key_type(placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, boolean).
key_type(significant_changes_in_design_as_from_the_chapter_iii_date, judgement).
key_type(intended_to_be_used_by_public_authorities, judgement).
key_type(system_is_a_component_of_products, boolean).
key_type(pre_determined_changes_to_the_system_and_its_performance, boolean).
key_type(related_to_a_product_covered_by_annex_i_section_a, boolean).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

truth_not(true, false).
truth_not(false, true).

bit_truth(1, true).
bit_truth(0, false).

real_calendar_day(Term) :-
    real_calendar_day_t(Term, true).

real_calendar_day_t(Term, Truth) :-
    term_variables(Term, Variables),
    instantiated_day_t(Variables, Term, Truth).

instantiated_day_t([_|_], _, false).
instantiated_day_t([], Term, Truth) :-
    date_shape_t(Term, IsShaped),
    shaped_day_t(IsShaped, Term, Truth).

date_shape_t(Term, false) :-
    Term \= date(_, _, _).
date_shape_t(date(Year, Month, Day), Truth) :-
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(Day, DayIsInteger),
    truth_and(YearIsInteger, MonthIsInteger, PartTruth),
    truth_and(PartTruth, DayIsInteger, Truth).

integer_t(Term, Truth) :-
    findall(Term, integer(Term), Integers),
    integer_found(Integers, Truth).

integer_found([], false).
integer_found([_], true).

shaped_day_t(false, _, false).
shaped_day_t(true, date(Year, Month, Day), Truth) :-
    year_and_month_t(Year, Month, InRange),
    day_of_month_t(InRange, Year, Month, Day, Truth).

year_and_month_t(Year, Month, Truth) :-
    InRangeBit #<==> Year #>= 1 #/\ Year #=< 9999 #/\ Month #>= 1 #/\ Month #=< 12,
    bit_truth(InRangeBit, Truth).

day_of_month_t(false, _, _, _, false).
day_of_month_t(true, Year, Month, Day, Truth) :-
    month_last_day(Year, Month, LastDay),
    DayBit #<==> Day #>= 1 #/\ Day #=< LastDay,
    bit_truth(DayBit, Truth).

day_key(date(Year, Month, Day), Key) :-
    Key #= Year * 10000 + Month * 100 + Day.

day_before(Day, Bound) :-
    day_key(Day, DayKey),
    day_key(Bound, BoundKey),
    DayKey #< BoundKey.

day_on_or_after(Day, Bound) :-
    day_key(Day, DayKey),
    day_key(Bound, BoundKey),
    DayKey #>= BoundKey.

day_before_t(Day, Bound, Truth) :-
    day_key(Day, DayKey),
    day_key(Bound, BoundKey),
    BeforeBit #<==> DayKey #< BoundKey,
    bit_truth(BeforeBit, Truth).

status_rule(Profile, QueryKeys, Referrals, Ladder, Result, Citations) :-
    free_keys(QueryKeys, Profile, FreeKeys, AbsentKeys, UnsureKeys),
    completion_answers(Profile, FreeKeys, Ladder, Leaves),
    pairs_values(Leaves, Answers),
    sort(Answers, DistinctAnswers),
    rule_answer(DistinctAnswers, completion_state(Profile, QueryKeys, Referrals, FreeKeys, AbsentKeys, UnsureKeys, Leaves), Result, Citations).

rule_answer([Result - Citations], _, Result, Citations).
rule_answer([_, _|_], State, Result, []) :-
    State = completion_state(_, _, _, FreeKeys, AbsentKeys, _, Leaves),
    length(FreeKeys, Count),
    witness_table(FreeKeys, 0, Count, Leaves, Table),
    missing_key_choice(AbsentKeys, AbsentKeys, Table, Choice),
    unsettled_answer(Choice, State, Table, Result).

unsettled_answer(found(Key), _, _, indeterminate([Key])).
unsettled_answer(none, completion_state(Profile, QueryKeys, Referrals, _, _, UnsureKeys, _), Table, needs_legal_review(open_textured(Judgement, cite(CitationKey)), [inputs_relied_on(Pairs)])) :-
    referral_choice(UnsureKeys, Table, found(Judgement)),
    member(referral(Judgement, CitationKey), Referrals),
    judgement_pairs(QueryKeys, Profile, Pairs).

key_state(Profile, Key, State) :-
    findall(Value, profile_get(Profile, Key, Value), Values),
    values_state(Values, State).

values_state([], absent).
values_state([unsure], unsure).
values_state([true], given).
values_state([false], given).

free_keys([], _, [], [], []).
free_keys([Key|Keys], Profile, FreeKeys, AbsentKeys, UnsureKeys) :-
    key_state(Profile, Key, State),
    free_keys(Keys, Profile, LaterFree, LaterAbsent, LaterUnsure),
    add_free_key(State, Key, LaterFree, LaterAbsent, LaterUnsure, FreeKeys, AbsentKeys, UnsureKeys).

add_free_key(given, _, FreeKeys, AbsentKeys, UnsureKeys, FreeKeys, AbsentKeys, UnsureKeys).
add_free_key(absent, Key, FreeKeys, AbsentKeys, UnsureKeys, [Key|FreeKeys], [Key|AbsentKeys], UnsureKeys).
add_free_key(unsure, Key, FreeKeys, AbsentKeys, UnsureKeys, [Key|FreeKeys], AbsentKeys, [Key|UnsureKeys]).

completion_answers(Profile, FreeKeys, Ladder, Leaves) :-
    keys_removed(Profile, FreeKeys, Kept),
    findall(Assignment - Answer, completion_answer(Kept, FreeKeys, Ladder, Assignment, Answer), Leaves).

completion_answer(Kept, FreeKeys, Ladder, Assignment, Result - SortedCitations) :-
    key_assignment(FreeKeys, Assignment),
    assignment_attributes(Assignment, Added),
    append(Kept, Added, Completed),
    call(Ladder, Completed, Result, Citations),
    sort(Citations, SortedCitations).

key_assignment([], []).
key_assignment([Key|Keys], [Key - Value|Values]) :-
    member(Value, [false, true]),
    key_assignment(Keys, Values).

assignment_attributes([], []).
assignment_attributes([Key - Value|Values], [attribute(Key, Value)|Attributes]) :-
    assignment_attributes(Values, Attributes).

keys_removed([], _, []).
keys_removed([attribute(Key, Value)|Elements], FreeKeys, Kept) :-
    memberd_t(Key, FreeKeys, IsFree),
    keys_removed(Elements, FreeKeys, LaterKept),
    keep_attribute(IsFree, attribute(Key, Value), LaterKept, Kept).

keep_attribute(true, _, Kept, Kept).
keep_attribute(false, Attribute, Kept, [Attribute|Kept]).

witness_table([], _, _, _, []).
witness_table([Key|Keys], Position, Count, Leaves, [Key - Witnesses|Table]) :-
    key_witnesses(Leaves, Position, Count, Witnesses),
    NextPosition #= Position + 1,
    witness_table(Keys, NextPosition, Count, Leaves, Table).

key_witnesses(Leaves, Position, Count, Witnesses) :-
    Exponent #= Count - Position - 1,
    HalfSize #= 2 ^ Exponent,
    block_witnesses(Leaves, HalfSize, Witnesses).

block_witnesses([], _, []).
block_witnesses([Leaf|Leaves], HalfSize, Witnesses) :-
    length(FalseHalf, HalfSize),
    append(FalseHalf, AfterFalse, [Leaf|Leaves]),
    length(TrueHalf, HalfSize),
    append(TrueHalf, LaterBlocks, AfterFalse),
    half_witnesses(FalseHalf, TrueHalf, BlockWitnesses),
    block_witnesses(LaterBlocks, HalfSize, LaterWitnesses),
    append(BlockWitnesses, LaterWitnesses, Witnesses).

half_witnesses([], [], []).
half_witnesses([_ - FalseAnswer|FalseLeaves], [_ - TrueAnswer|TrueLeaves], Witnesses) :-
    FalseAnswer == TrueAnswer,
    half_witnesses(FalseLeaves, TrueLeaves, Witnesses).
half_witnesses([Assignment - FalseAnswer|FalseLeaves], [_ - TrueAnswer|TrueLeaves], [Assignment|Witnesses]) :-
    FalseAnswer \== TrueAnswer,
    half_witnesses(FalseLeaves, TrueLeaves, Witnesses).

table_witnesses(Table, Key, Witnesses) :-
    member(Key - Witnesses, Table).

matters_t([], false).
matters_t([_|_], true).

missing_key_choice([], _, _, none).
missing_key_choice([Key|Keys], AbsentKeys, Table, Choice) :-
    table_witnesses(Table, Key, Witnesses),
    matters_t(Witnesses, Matters),
    behind_some_t(Key, Witnesses, AbsentKeys, Table, Behind),
    truth_not(Behind, NotBehind),
    truth_and(Matters, NotBehind, IsChoice),
    next_missing_key(IsChoice, Key, Keys, AbsentKeys, Table, Choice).

next_missing_key(true, Key, _, _, _, found(Key)).
next_missing_key(false, _, Keys, AbsentKeys, Table, Choice) :-
    missing_key_choice(Keys, AbsentKeys, Table, Choice).

behind_some_t(_, _, [], _, false).
behind_some_t(Key, Witnesses, [Other|Others], Table, Truth) :-
    Other == Key,
    behind_some_t(Key, Witnesses, Others, Table, Truth).
behind_some_t(Key, Witnesses, [Other|Others], Table, Truth) :-
    Other \== Key,
    table_witnesses(Table, Other, OtherWitnesses),
    behind_t(Key, Witnesses, Other, OtherWitnesses, IsBehind),
    behind_some_t(Key, Witnesses, Others, Table, LaterBehind),
    truth_or(IsBehind, LaterBehind, Truth).

behind_t(Key, Witnesses, Other, OtherWitnesses, Truth) :-
    witness_values(Witnesses, Other, OtherValues),
    witness_values(OtherWitnesses, Key, KeyValues),
    one_value_t(OtherValues, OneValue),
    every_value_t(KeyValues, EveryValue),
    truth_and(OneValue, EveryValue, Truth).

witness_values(Witnesses, Key, Values) :-
    findall(Value, (member(Assignment, Witnesses), member(Key - Value, Assignment)), AllValues),
    sort(AllValues, Values).

one_value_t(Values, Truth) :-
    length(Values, Count),
    SingleBit #<==> Count #= 1,
    bit_truth(SingleBit, Truth).

every_value_t([false, true], true).
every_value_t(Values, false) :-
    dif(Values, [false, true]).

referral_choice([], _, none).
referral_choice([Key|Keys], Table, Choice) :-
    table_witnesses(Table, Key, Witnesses),
    matters_t(Witnesses, Matters),
    next_referral(Matters, Key, Keys, Table, Choice).

next_referral(true, Key, _, _, found(Key)).
next_referral(false, _, Keys, Table, Choice) :-
    referral_choice(Keys, Table, Choice).

judgement_pairs([], _, []).
judgement_pairs([Key|Keys], Profile, Pairs) :-
    key_type(Key, Type),
    key_state(Profile, Key, State),
    judgement_pairs(Keys, Profile, LaterPairs),
    add_judgement_pair(Type, State, Key, Profile, LaterPairs, Pairs).

add_judgement_pair(boolean, _, _, _, Pairs, Pairs).
add_judgement_pair(judgement, absent, _, _, Pairs, Pairs).
add_judgement_pair(judgement, unsure, Key, _, Pairs, [Key - unsure|Pairs]).
add_judgement_pair(judgement, given, Key, Profile, Pairs, [Key - Value|Pairs]) :-
    profile_get(Profile, Key, Value).
