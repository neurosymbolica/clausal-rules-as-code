% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2, valid_calendar_date/1, calendar_date_before/2, calendar_date_on_or_after/2, decision_rule/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).

uae_pdpl_data_subject_rights_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [request_date, processing_start_date, request_unrelated_to_listed_information, request_excessively_repetitive, request_conflicts_with_judicial_procedures_or_investigations, request_may_harm_information_security_efforts, request_affects_privacy_of_third_parties, purposes_information_given_before_processing, sharing_information_given_before_processing, cross_border_protection_information_given_before_processing, data_provided_to_controller_by_data_subject, processing_based_on_consent, processing_necessary_for_contractual_obligation, processing_by_automated_means, transfer_technically_feasible, personal_data_held_by_controller, personal_data_inaccurate_or_incomplete, erasure_prejudices_legislation_or_public_interest, personal_data_no_longer_necessary_for_purposes, consent_for_processing_withdrawn, data_subject_objected_to_processing, no_legitimate_reasons_to_continue_processing, processed_in_violation_and_erasure_necessary, erasure_request_concerns_public_health_data_in_private_facilities, erasure_request_affects_investigation_or_rights_claims, erasure_request_contradicts_legislation_controller_subject_to, data_subject_contests_accuracy, objection_to_processing_against_agreed_purposes, processing_in_violation_of_decree_law_or_legislation, processing_limited_to_storage, processing_necessary_for_claims_or_judicial_proceedings, processing_necessary_to_protect_third_party_rights, processing_necessary_to_protect_public_interest, processing_purposes_completed, data_necessary_for_claims_or_defence_of_rights, processing_for_direct_marketing, processing_in_violation_of_article_5, processing_for_statistical_surveys, statistical_processing_necessary_for_public_interest, decision_results_from_automated_processing, automated_processing_agreed_in_contract, automated_processing_required_by_other_legislation, prior_consent_to_automated_processing],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(request_date, date).
key_type(processing_start_date, date).
key_type(request_unrelated_to_listed_information, judgement).
key_type(request_excessively_repetitive, judgement).
key_type(request_conflicts_with_judicial_procedures_or_investigations, judgement).
key_type(request_may_harm_information_security_efforts, judgement).
key_type(request_affects_privacy_of_third_parties, judgement).
key_type(purposes_information_given_before_processing, judgement).
key_type(sharing_information_given_before_processing, judgement).
key_type(cross_border_protection_information_given_before_processing, judgement).
key_type(data_provided_to_controller_by_data_subject, boolean).
key_type(processing_based_on_consent, boolean).
key_type(processing_necessary_for_contractual_obligation, judgement).
key_type(processing_by_automated_means, boolean).
key_type(transfer_technically_feasible, judgement).
key_type(personal_data_held_by_controller, boolean).
key_type(personal_data_inaccurate_or_incomplete, judgement).
key_type(erasure_prejudices_legislation_or_public_interest, judgement).
key_type(personal_data_no_longer_necessary_for_purposes, judgement).
key_type(consent_for_processing_withdrawn, boolean).
key_type(data_subject_objected_to_processing, boolean).
key_type(no_legitimate_reasons_to_continue_processing, judgement).
key_type(processed_in_violation_and_erasure_necessary, judgement).
key_type(erasure_request_concerns_public_health_data_in_private_facilities, judgement).
key_type(erasure_request_affects_investigation_or_rights_claims, judgement).
key_type(erasure_request_contradicts_legislation_controller_subject_to, judgement).
key_type(data_subject_contests_accuracy, boolean).
key_type(objection_to_processing_against_agreed_purposes, judgement).
key_type(processing_in_violation_of_decree_law_or_legislation, judgement).
key_type(processing_limited_to_storage, boolean).
key_type(processing_necessary_for_claims_or_judicial_proceedings, judgement).
key_type(processing_necessary_to_protect_third_party_rights, judgement).
key_type(processing_necessary_to_protect_public_interest, judgement).
key_type(processing_purposes_completed, boolean).
key_type(data_necessary_for_claims_or_defence_of_rights, judgement).
key_type(processing_for_direct_marketing, boolean).
key_type(processing_in_violation_of_article_5, judgement).
key_type(processing_for_statistical_surveys, boolean).
key_type(statistical_processing_necessary_for_public_interest, judgement).
key_type(decision_results_from_automated_processing, boolean).
key_type(automated_processing_agreed_in_contract, boolean).
key_type(automated_processing_required_by_other_legislation, judgement).
key_type(prior_consent_to_automated_processing, boolean).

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
in_type_t(date, Value, T) :-
    calendar_date_t(Value, T).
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

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

calendar_date_t(date(Year, Month, DayNumber), T) :-
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(DayNumber, DayNumberIsInteger),
    truth_and(YearIsInteger, MonthIsInteger, YearAndMonthAreIntegers),
    truth_and(YearAndMonthAreIntegers, DayNumberIsInteger, AllAreIntegers),
    calendar_day_t(AllAreIntegers, Year, Month, DayNumber, T).
calendar_date_t(Value, false) :-
    Value \= date(_, _, _).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, Month, DayNumber, T) :-
    between_t(1, 9999, Year, IsYear),
    calendar_month_t(IsYear, Year, Month, DayNumber, T).

calendar_month_t(false, _, _, _, false).
calendar_month_t(true, Year, Month, DayNumber, T) :-
    between_t(1, 12, Month, IsMonth),
    day_of_month_t(IsMonth, Year, Month, DayNumber, T).

day_of_month_t(false, _, _, _, false).
day_of_month_t(true, Year, Month, DayNumber, T) :-
    month_length(Year, Month, Length),
    between_t(1, Length, DayNumber, T).

between_t(Lowest, Highest, Number, true) :-
    Number >= Lowest,
    Number =< Highest.
between_t(Lowest, _, Number, false) :-
    Number < Lowest.
between_t(_, Highest, Number, false) :-
    Number > Highest.

month_length(_, 1, 31).
month_length(Year, 2, Length) :-
    leap_year_t(Year, IsLeapYear),
    february_length(IsLeapYear, Length).
month_length(_, 3, 31).
month_length(_, 4, 30).
month_length(_, 5, 31).
month_length(_, 6, 30).
month_length(_, 7, 31).
month_length(_, 8, 31).
month_length(_, 9, 30).
month_length(_, 10, 31).
month_length(_, 11, 30).
month_length(_, 12, 31).

february_length(true, 29).
february_length(false, 28).

leap_year_t(Year, IsLeapYear) :-
    FourYearRemainder is Year mod 4,
    CenturyRemainder is Year mod 100,
    FourCenturyRemainder is Year mod 400,
    gregorian_leap_year_t(FourYearRemainder, CenturyRemainder, FourCenturyRemainder, IsLeapYear).

gregorian_leap_year_t(_, _, 0, true).
gregorian_leap_year_t(0, CenturyRemainder, _, true) :-
    CenturyRemainder =\= 0.
gregorian_leap_year_t(_, 0, FourCenturyRemainder, false) :-
    FourCenturyRemainder =\= 0.
gregorian_leap_year_t(FourYearRemainder, _, _, false) :-
    FourYearRemainder =\= 0.

valid_calendar_date(Date) :-
    value_in_type_t(date, Date, true).

calendar_date_before(date(EarlierYear, _, _), date(LaterYear, _, _)) :-
    EarlierYear < LaterYear.
calendar_date_before(date(EarlierYear, EarlierMonth, _), date(LaterYear, LaterMonth, _)) :-
    EarlierYear =:= LaterYear,
    EarlierMonth < LaterMonth.
calendar_date_before(date(EarlierYear, EarlierMonth, EarlierDay), date(LaterYear, LaterMonth, LaterDay)) :-
    EarlierYear =:= LaterYear,
    EarlierMonth =:= LaterMonth,
    EarlierDay < LaterDay.

calendar_date_on_or_after(date(LaterYear, _, _), date(EarlierYear, _, _)) :-
    LaterYear > EarlierYear.
calendar_date_on_or_after(date(LaterYear, LaterMonth, _), date(EarlierYear, EarlierMonth, _)) :-
    LaterYear =:= EarlierYear,
    LaterMonth > EarlierMonth.
calendar_date_on_or_after(date(LaterYear, LaterMonth, LaterDay), date(EarlierYear, EarlierMonth, EarlierDay)) :-
    LaterYear =:= EarlierYear,
    LaterMonth =:= EarlierMonth,
    LaterDay >= EarlierDay.

decision_rule(Profile, Keys, Table, Outcome) :-
    key_specification(Keys, Profile, Specification),
    completion_results(Specification, Table, Results),
    decided_outcome(Results, Specification, Table, Outcome).

completion_results(Specification, Table, Results) :-
    findall(Result, (completion(Specification, Assignment), call(Table, Assignment, Result)), AllResults),
    sort(AllResults, Results).

decided_outcome([Result], _, _, settled(Result)).
decided_outcome([_, _|_], Specification, Table, Outcome) :-
    first_open_key_that_matters(Specification, absent, Specification, Table, AbsentFound),
    unsettled_outcome(AbsentFound, Specification, Table, Outcome).

unsettled_outcome(found(Key), _, _, missing(Key)).
unsettled_outcome(none, Specification, Table, referred(Key)) :-
    first_open_key_that_matters(Specification, unsure, Specification, Table, found(Key)).

key_specification([], _, []).
key_specification([Key|Keys], Profile, [Key - State|States]) :-
    key_state(Profile, Key, State),
    key_specification(Keys, Profile, States).

key_state(Profile, Key, open(absent)) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    present_key_state(Value, State).

present_key_state(true, fixed(true)).
present_key_state(false, fixed(false)).
present_key_state(unsure, open(unsure)).

completion([], []).
completion([Key - fixed(Value)|States], [Key - Value|Assignment]) :-
    completion(States, Assignment).
completion([Key - open(_)|States], [Key - Value|Assignment]) :-
    member(Value, [true, false]),
    completion(States, Assignment).

first_open_key_that_matters([], _, _, _, none).
first_open_key_that_matters([Key - State|States], Kind, Specification, Table, Found) :-
    open_of_kind_t(State, Kind, IsOfKind),
    candidate_key(IsOfKind, Key, States, Kind, Specification, Table, Found).

open_of_kind_t(fixed(_), _, false).
open_of_kind_t(open(Openness), Kind, true) :-
    Openness == Kind.
open_of_kind_t(open(Openness), Kind, false) :-
    Openness \== Kind.

candidate_key(false, _, States, Kind, Specification, Table, Found) :-
    first_open_key_that_matters(States, Kind, Specification, Table, Found).
candidate_key(true, Key, States, Kind, Specification, Table, Found) :-
    key_matters_t(Specification, Table, Key, Matters),
    mattering_key(Matters, Key, States, Kind, Specification, Table, Found).

mattering_key(true, Key, _, _, _, _, found(Key)).
mattering_key(false, _, States, Kind, Specification, Table, Found) :-
    first_open_key_that_matters(States, Kind, Specification, Table, Found).

key_matters_t(Specification, Table, Key, Matters) :-
    fixed_specification(Specification, Key, true, TrueSpecification),
    findall(Differs, (completion(TrueSpecification, TrueAssignment), flipped_assignment(TrueAssignment, Key, FalseAssignment), call(Table, TrueAssignment, TrueResult), call(Table, FalseAssignment, FalseResult), results_differ_t(TrueResult, FalseResult, Differs)), DiffersList),
    memberd_t(true, DiffersList, Matters).

fixed_specification([], _, _, []).
fixed_specification([Key - _|States], Wanted, Value, [Key - fixed(Value)|Rest]) :-
    Key == Wanted,
    fixed_specification(States, Wanted, Value, Rest).
fixed_specification([Key - State|States], Wanted, Value, [Key - State|Rest]) :-
    Key \== Wanted,
    fixed_specification(States, Wanted, Value, Rest).

flipped_assignment([], _, []).
flipped_assignment([Key - true|Pairs], Wanted, [Key - false|Rest]) :-
    Key == Wanted,
    flipped_assignment(Pairs, Wanted, Rest).
flipped_assignment([Key - Value|Pairs], Wanted, [Key - Value|Rest]) :-
    Key \== Wanted,
    flipped_assignment(Pairs, Wanted, Rest).

results_differ_t(First, Second, true) :-
    First \== Second.
results_differ_t(First, Second, false) :-
    First == Second.

test(a_leap_day_is_a_valid_date) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2024, 2, 29))], []).
test(a_false_leap_day_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 2, 29))], [wrong_type(request_date)]).
test(year_zero_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(processing_start_date, date(0, 1, 1))], [wrong_type(processing_start_date)]).
test(a_negative_year_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(-5, 1, 1))], [wrong_type(request_date)]).
test(year_ten_thousand_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(10000, 1, 1))], [wrong_type(request_date)]).
test(year_nine_thousand_nine_hundred_ninety_nine_is_valid) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(9999, 12, 31))], []).
test(the_last_day_before_commencement_is_before) :-
    calendar_date_before(date(2022, 1, 1), date(2022, 1, 2)).
test(the_commencement_day_is_on_or_after) :-
    calendar_date_on_or_after(date(2022, 1, 2), date(2022, 1, 2)).
test(a_valid_calendar_date) :-
    valid_calendar_date(date(2022, 1, 2)).

test(the_commencement_day_is_not_before, fail) :-
    calendar_date_before(date(2022, 1, 2), date(2022, 1, 2)).
test(the_last_day_before_commencement_is_not_on_or_after, fail) :-
    calendar_date_on_or_after(date(2022, 1, 1), date(2022, 1, 2)).
test(an_unbound_date_is_not_valid, fail) :-
    valid_calendar_date(date(2022, _, 2)).
