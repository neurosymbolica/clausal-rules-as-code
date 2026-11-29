% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [information_request_content/4, inspection_information/4, inspection_power/4, investigation_step/4, commitments_decision/4, commitment_proceedings_reopening/4, non_compliance_procedure/4, measures_description_duty/4, fine_tier/4, periodic_penalty_payment/4, limitation_period_start/4, file_access/4, decision_publication/4, decide_ai_office_enforcement/2, ai_office_enforcement_status/2, ai_office_enforcement_checklist/2, ai_office_enforcement_decision_resolvable/1, ai_office_enforcement_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_citations, [implements/1]).

application_date_row(date(2026, 8, 2), cite(eu_reg_2024_1689_art_113)).

fined_conduct(infringement_of_an_applicable_provision_other_than_article_5, article_99_4, cite(eu_reg_2024_1689_art_75c_4_a)).
fined_conduct(failure_to_comply_with_a_decision_or_measure_of_the_ai_office, article_99_4, cite(eu_reg_2024_1689_art_75c_4_b)).
fined_conduct(failure_to_comply_with_a_binding_commitment, article_99_4, cite(eu_reg_2024_1689_art_75c_4_c)).
fined_conduct(supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request, article_99_5, cite(eu_reg_2024_1689_art_75c_4)).

compellable_conduct(submission_to_an_investigation, cite(eu_reg_2024_1689_art_75c_5_a)).
compellable_conduct(compliance_with_an_information_request_ordered_by_decision, cite(eu_reg_2024_1689_art_75c_5_b)).
compellable_conduct(submission_to_an_inspection_ordered_by_decision, cite(eu_reg_2024_1689_art_75c_5_c)).
compellable_conduct(correct_or_complete_answers_or_explanations_in_an_inspection_ordered_by_decision, cite(eu_reg_2024_1689_art_75c_5_d)).
compellable_conduct(compliance_with_corrective_actions_under_article_16_of_regulation_2019_1020, cite(eu_reg_2024_1689_art_75c_5_e)).
compellable_conduct(compliance_with_binding_commitments, cite(eu_reg_2024_1689_art_75c_5_f)).
compellable_conduct(compliance_with_a_non_compliance_decision, cite(eu_reg_2024_1689_art_75c_5_g)).

excluded_file_item(confidential_information, cite(eu_reg_2024_1689_art_75d_2)).
excluded_file_item(internal_document_of_the_ai_office_the_board_or_another_authority, cite(eu_reg_2024_1689_art_75d_2)).
excluded_file_item(correspondence_between_the_ai_office_and_those_authorities, cite(eu_reg_2024_1689_art_75d_2)).

published_decision_provision(decision_under_article_75b, cite(eu_reg_2024_1689_art_75d_4)).
published_decision_provision(decision_under_article_75c, cite(eu_reg_2024_1689_art_75d_4)).

referral_row(inspection_power, material_relevant_to_the_execution_of_the_officials_tasks, cite(eu_reg_2024_1689_art_75a_4_b)).
referral_row(inspection_power, explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, cite(eu_reg_2024_1689_art_75a_4_d)).
referral_row(inspection_power, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, cite(eu_reg_2024_1689_art_75a_4_e)).
referral_row(investigation_step, reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)).
referral_row(commitment_proceedings_reopening, material_change_in_the_facts_on_which_the_decision_was_based, cite(eu_reg_2024_1689_art_75b_a)).

key_row(information_request_form, information_request_form, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_states_the_legal_basis, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_states_the_purpose, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_specifies_the_information_required, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_sets_the_period_for_providing_the_information, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_indicates_the_fines_of_article_99_5, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(request_indicates_the_right_of_review_by_the_court_of_justice, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(copy_of_the_request_sent_to_the_market_surveillance_authority, crisp, cite(eu_reg_2024_1689_art_75a_3)).
key_row(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, crisp, cite(eu_reg_2024_1689_art_75a_4)).
key_row(provider_informed_of_the_relevant_fines_of_article_99_5, crisp, cite(eu_reg_2024_1689_art_75a_4)).
key_row(provider_informed_of_the_right_of_review_by_the_court_of_justice, crisp, cite(eu_reg_2024_1689_art_75a_4)).
key_row(market_surveillance_authority_informed_before_the_inspection, crisp, cite(eu_reg_2024_1689_art_75a_4)).
key_row(inspection_act, inspection_act, cite(eu_reg_2024_1689_art_75a_4)).
key_row(premises_land_or_property_of_the_operator_concerned_located_in_the_union, crisp, cite(eu_reg_2024_1689_art_75a_4_a)).
key_row(material_relevant_to_the_execution_of_the_officials_tasks, judgement, cite(eu_reg_2024_1689_art_75a_4_b)).
key_row(person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, crisp, cite(eu_reg_2024_1689_art_75a_4_d)).
key_row(explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, judgement, cite(eu_reg_2024_1689_art_75a_4_d)).
key_row(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, judgement, cite(eu_reg_2024_1689_art_75a_4_e)).
key_row(investigation_started, crisp, cite(eu_reg_2024_1689_art_75a_2)).
key_row(operator_notified_of_the_investigation, crisp, cite(eu_reg_2024_1689_art_75a_2)).
key_row(reasonable_grounds_to_suspect_non_compliance, judgement, cite(eu_reg_2024_1689_art_75a_2)).
key_row(commitments_offered_during_proceedings_under_article_75a_2, crisp, cite(eu_reg_2024_1689_art_75b)).
key_row(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, crisp, cite(eu_reg_2024_1689_art_75b)).
key_row(commitments_made_binding_by_decision, crisp, cite(eu_reg_2024_1689_art_75b)).
key_row(material_change_in_the_facts_on_which_the_decision_was_based, judgement, cite(eu_reg_2024_1689_art_75b_a)).
key_row(operator_acts_contrary_to_its_commitments, crisp, cite(eu_reg_2024_1689_art_75b_b)).
key_row(decision_based_on_incomplete_incorrect_or_misleading_information, crisp, cite(eu_reg_2024_1689_art_75b_c)).
key_row(ai_office_finding, ai_office_finding, cite(eu_reg_2024_1689_art_75c_1)).
key_row(preliminary_findings_communicated_to_the_operator, crisp, cite(eu_reg_2024_1689_art_75c_2)).
key_row(preliminary_findings_explain_the_measures, crisp, cite(eu_reg_2024_1689_art_75c_2)).
key_row(non_compliance_decision_orders_measures, crisp, cite(eu_reg_2024_1689_art_75c_3)).
key_row(measures_implemented, crisp, cite(eu_reg_2024_1689_art_75c_3)).
key_row(conduct_to_be_fined, conduct_to_be_fined, cite(eu_reg_2024_1689_art_75c_4)).
key_row(conduct_to_be_compelled, conduct_to_be_compelled, cite(eu_reg_2024_1689_art_75c_5)).
key_row(limitation_subject, limitation_subject, cite(eu_reg_2024_1689_art_75c_8)).
key_row(file_item, file_item, cite(eu_reg_2024_1689_art_75d_2)).
key_row(decision_adopted_under, decision_adopted_under, cite(eu_reg_2024_1689_art_75d_4)).
key_row(publication_states_the_names_of_the_parties, crisp, cite(eu_reg_2024_1689_art_75d_4)).
key_row(publication_states_the_main_content_including_any_penalties, crisp, cite(eu_reg_2024_1689_art_75d_4)).

kind_domain(crisp, [true, false]).
kind_domain(judgement, [true, false]).
kind_domain(information_request_form, [simple_request, request_by_decision]).
kind_domain(inspection_act, [enter_premises_land_or_property, examine_books_data_and_other_material, take_or_obtain_copies_or_extracts, ask_for_explanations_and_record_the_answers, seal_premises_books_or_records]).
kind_domain(ai_office_finding, [non_compliance_found, no_grounds_for_a_non_compliance_decision]).
kind_domain(conduct_to_be_fined, [infringement_of_an_applicable_provision_other_than_article_5, failure_to_comply_with_a_decision_or_measure_of_the_ai_office, failure_to_comply_with_a_binding_commitment, supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request]).
kind_domain(conduct_to_be_compelled, [submission_to_an_investigation, compliance_with_an_information_request_ordered_by_decision, submission_to_an_inspection_ordered_by_decision, correct_or_complete_answers_or_explanations_in_an_inspection_ordered_by_decision, compliance_with_corrective_actions_under_article_16_of_regulation_2019_1020, compliance_with_binding_commitments, compliance_with_a_non_compliance_decision, other_conduct]).
kind_domain(limitation_subject, [power_to_act_on_a_single_infringement, power_to_act_on_a_continuing_or_repeated_infringement, power_to_enforce_a_decision]).
kind_domain(file_item, [confidential_information, internal_document_of_the_ai_office_the_board_or_another_authority, correspondence_between_the_ai_office_and_those_authorities, other_item_of_the_file]).
kind_domain(decision_adopted_under, [decision_under_article_75b, decision_under_article_75c, decision_under_another_provision]).

key_domain(Key, Domain) :-
    key_row(Key, Kind, _),
    kind_domain(Kind, Domain).

query_keys(information_request_content, [information_request_form, request_states_the_legal_basis, request_states_the_purpose, request_specifies_the_information_required, request_sets_the_period_for_providing_the_information, request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, request_indicates_the_fines_of_article_99_5, request_indicates_the_right_of_review_by_the_court_of_justice, copy_of_the_request_sent_to_the_market_surveillance_authority]).
query_keys(inspection_information, [provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, provider_informed_of_the_relevant_fines_of_article_99_5, provider_informed_of_the_right_of_review_by_the_court_of_justice, market_surveillance_authority_informed_before_the_inspection]).
query_keys(inspection_power, [inspection_act, premises_land_or_property_of_the_operator_concerned_located_in_the_union, material_relevant_to_the_execution_of_the_officials_tasks, person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection]).
query_keys(investigation_step, [investigation_started, operator_notified_of_the_investigation, reasonable_grounds_to_suspect_non_compliance]).
query_keys(commitments_decision, [commitments_offered_during_proceedings_under_article_75a_2, ai_office_considers_the_commitments_unable_to_ensure_effective_compliance]).
query_keys(commitment_proceedings_reopening, [commitments_made_binding_by_decision, material_change_in_the_facts_on_which_the_decision_was_based, operator_acts_contrary_to_its_commitments, decision_based_on_incomplete_incorrect_or_misleading_information]).
query_keys(non_compliance_procedure, [ai_office_finding, preliminary_findings_communicated_to_the_operator, preliminary_findings_explain_the_measures]).
query_keys(measures_description_duty, [non_compliance_decision_orders_measures, measures_implemented]).
query_keys(fine_tier, [conduct_to_be_fined]).
query_keys(periodic_penalty_payment, [conduct_to_be_compelled]).
query_keys(limitation_period_start, [limitation_subject]).
query_keys(file_access, [file_item]).
query_keys(decision_publication, [decision_adopted_under, publication_states_the_names_of_the_parties, publication_states_the_main_content_including_any_penalties]).

query_name(information_request_content).
query_name(inspection_information).
query_name(inspection_power).
query_name(investigation_step).
query_name(commitments_decision).
query_name(commitment_proceedings_reopening).
query_name(non_compliance_procedure).
query_name(measures_description_duty).
query_name(fine_tier).
query_name(periodic_penalty_payment).
query_name(limitation_period_start).
query_name(file_access).
query_name(decision_publication).

information_request_content(Profile, AssessmentDate, Result, Citations) :-
    query_answer(information_request_content, Profile, AssessmentDate, Result, Citations).

inspection_information(Profile, AssessmentDate, Result, Citations) :-
    query_answer(inspection_information, Profile, AssessmentDate, Result, Citations).

inspection_power(Profile, AssessmentDate, Result, Citations) :-
    query_answer(inspection_power, Profile, AssessmentDate, Result, Citations).

investigation_step(Profile, AssessmentDate, Result, Citations) :-
    query_answer(investigation_step, Profile, AssessmentDate, Result, Citations).

commitments_decision(Profile, AssessmentDate, Result, Citations) :-
    query_answer(commitments_decision, Profile, AssessmentDate, Result, Citations).

commitment_proceedings_reopening(Profile, AssessmentDate, Result, Citations) :-
    query_answer(commitment_proceedings_reopening, Profile, AssessmentDate, Result, Citations).

non_compliance_procedure(Profile, AssessmentDate, Result, Citations) :-
    query_answer(non_compliance_procedure, Profile, AssessmentDate, Result, Citations).

measures_description_duty(Profile, AssessmentDate, Result, Citations) :-
    query_answer(measures_description_duty, Profile, AssessmentDate, Result, Citations).

fine_tier(Profile, AssessmentDate, Result, Citations) :-
    query_answer(fine_tier, Profile, AssessmentDate, Result, Citations).

periodic_penalty_payment(Profile, AssessmentDate, Result, Citations) :-
    query_answer(periodic_penalty_payment, Profile, AssessmentDate, Result, Citations).

limitation_period_start(Profile, AssessmentDate, Result, Citations) :-
    query_answer(limitation_period_start, Profile, AssessmentDate, Result, Citations).

file_access(Profile, AssessmentDate, Result, Citations) :-
    query_answer(file_access, Profile, AssessmentDate, Result, Citations).

decision_publication(Profile, AssessmentDate, Result, Citations) :-
    query_answer(decision_publication, Profile, AssessmentDate, Result, Citations).

query_answer(Query, Profile, AssessmentDate, Result, Citations) :-
    ai_office_enforcement_input_problems(Profile, ProfileProblems),
    date_valid_truth(AssessmentDate, DateValid),
    with_date_problem(DateValid, ProfileProblems, Problems),
    problems_answer(Problems, Query, Profile, AssessmentDate, Result, Citations).

with_date_problem(true, Problems, Problems).
with_date_problem(false, ProfileProblems, Problems) :-
    append(ProfileProblems, [wrong_type(assessment_date)], Problems).

problems_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
problems_answer([], Query, Profile, AssessmentDate, Result, Citations) :-
    application_date_row(StartDate, _),
    date_before_truth(AssessmentDate, StartDate, Before),
    dated_answer(Before, Query, Profile, Result, Citations).

dated_answer(true, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]) :-
    implements(eu_reg_2024_1689_art_113).
dated_answer(false, Query, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_113),
    status_rule(Query, Profile, Result, Citations).

date_valid_truth(Date, false) :-
    var(Date).
date_valid_truth(Date, Truth) :-
    nonvar(Date),
    functor(Date, Name, Arity),
    date_form_truth(Name, Arity, Date, Truth).

date_form_truth(date, 3, date(Year, Month, Day), Truth) :-
    integer_truth(Year, YearInteger),
    integer_truth(Month, MonthInteger),
    integer_truth(Day, DayInteger),
    truth_all([YearInteger, MonthInteger, DayInteger], Integers),
    calendar_day_truth(Integers, Year, Month, Day, Truth).
date_form_truth(Name, Arity, _, false) :-
    dif(Name - Arity, date - 3).

integer_truth(Term, Truth) :-
    catch(integer_check(Term, Truth), _, failed_check(Truth)).

integer_check(Term, true) :-
    must_be(integer, Term).

failed_check(false).

calendar_day_truth(false, _, _, _, false).
calendar_day_truth(true, Year, Month, Day, Truth) :-
    range_truth(Year, 1, 9999, YearInRange),
    range_truth(Month, 1, 12, MonthInRange),
    truth_and(YearInRange, MonthInRange, YearMonthValid),
    day_in_month_truth(YearMonthValid, Year, Month, Day, Truth).

range_truth(Number, Lowest, Highest, true) :-
    Number #>= Lowest,
    Number #=< Highest.
range_truth(Number, Lowest, _, false) :-
    Number #< Lowest.
range_truth(Number, _, Highest, false) :-
    Number #> Highest.

day_in_month_truth(false, _, _, _, false).
day_in_month_truth(true, Year, Month, Day, Truth) :-
    month_days(Year, Month, LastDay),
    range_truth(Day, 1, LastDay, Truth).

month_days(Year, 2, LastDay) :-
    leap_year_truth(Year, Leap),
    february_days(Leap, LastDay).
month_days(_, Month, LastDay) :-
    month_length(Month, LastDay).

month_length(1, 31).
month_length(3, 31).
month_length(4, 30).
month_length(5, 31).
month_length(6, 30).
month_length(7, 31).
month_length(8, 31).
month_length(9, 30).
month_length(10, 31).
month_length(11, 30).
month_length(12, 31).

february_days(true, 29).
february_days(false, 28).

leap_year_truth(Year, Truth) :-
    RemainderFour #= Year mod 4,
    RemainderHundred #= Year mod 100,
    RemainderFourHundred #= Year mod 400,
    leap_from_remainders(RemainderFour, RemainderHundred, RemainderFourHundred, Truth).

leap_from_remainders(RemainderFour, _, _, false) :-
    RemainderFour #> 0.
leap_from_remainders(0, RemainderHundred, _, true) :-
    RemainderHundred #> 0.
leap_from_remainders(0, 0, RemainderFourHundred, true) :-
    RemainderFourHundred #= 0.
leap_from_remainders(0, 0, RemainderFourHundred, false) :-
    RemainderFourHundred #> 0.

date_before_truth(date(FirstYear, FirstMonth, FirstDay), date(SecondYear, SecondMonth, SecondDay), Truth) :-
    FirstOrdinal #= FirstYear * 10000 + FirstMonth * 100 + FirstDay,
    SecondOrdinal #= SecondYear * 10000 + SecondMonth * 100 + SecondDay,
    ordered_truth(FirstOrdinal, SecondOrdinal, Truth).

ordered_truth(First, Second, true) :-
    First #< Second.
ordered_truth(First, Second, false) :-
    First #>= Second.

status_rule(Query, Profile, Result, Citations) :-
    query_keys(Query, Keys),
    key_states(Keys, Profile, States),
    findall(Assignment - Answer, completion_row(Query, States, Assignment, Answer), Rows),
    pairs_values(Rows, Answers),
    sort(Answers, DistinctAnswers),
    settled_or_open(DistinctAnswers, Query, States, Rows, Result, Citations).

completion_row(Query, States, Assignment, Answer) :-
    completion(States, Assignment),
    completion_answer(Query, Assignment, Answer).

key_states([], _, []).
key_states([Key|Keys], Profile, [State|States]) :-
    key_state(Profile, Key, State),
    key_states(Keys, Profile, States).

key_state(Profile, Key, state(Key, absent, Domain)) :-
    profile_lacks(Profile, Key),
    key_domain(Key, Domain).
key_state(Profile, Key, state(Key, unsure, [true, false])) :-
    profile_get(Profile, Key, unsure).
key_state(Profile, Key, state(Key, given(Value), [Value])) :-
    profile_get(Profile, Key, Value),
    dif(Value, unsure).

completion([], []).
completion([state(Key, _, Candidates)|States], [Key - Value|Assignment]) :-
    member(Value, Candidates),
    completion(States, Assignment).

completion_answer(Query, Assignment, answer(Result, SortedCitations)) :-
    ladder(Query, Assignment, Result, Citations),
    sort(Citations, SortedCitations).

settled_or_open([answer(Result, Citations)], _, _, _, Result, Citations).
settled_or_open([_, _|_], Query, States, Rows, Result, Citations) :-
    witness_table(Query, States, Rows, Table),
    findall(Key, named_missing_key(States, Table, Key), Named),
    missing_or_referral(Named, Query, States, Table, Result, Citations).

missing_or_referral([Key|_], _, _, _, indeterminate([Key]), []).
missing_or_referral([], Query, States, Table, needs_legal_review(open_textured(Judgement, Citation), [inputs_relied_on(Pairs)]), []) :-
    findall(Key, mattering_unsure_judgement(States, Table, Key), Judgements),
    first_judgement(Judgements, Judgement),
    referral_row(Query, Judgement, Citation),
    findall(Key - Value, relied_pair(States, Key, Value), Pairs).

first_judgement([Judgement|_], Judgement).

relied_pair(States, Key, Value) :-
    member(state(Key, Kind, _), States),
    key_row(Key, judgement, _),
    present_value(Kind, Value).

present_value(given(Value), Value).
present_value(unsure, unsure).

mattering_unsure_judgement(States, Table, Key) :-
    member(state(Key, unsure, _), States),
    key_witnesses(Table, Key, [_|_]).

named_missing_key(States, Table, Key) :-
    member(state(Key, absent, _), States),
    key_witnesses(Table, Key, [_|_]),
    findall(Other, key_behind(States, Table, Key, Other), Behind),
    no_keys(Behind).

no_keys([]).

witness_table(Query, States, Rows, Table) :-
    findall(witnesses(Key, Witnesses), open_key_witnesses(Query, States, Rows, Key, Witnesses), Table).

open_key_witnesses(Query, States, Rows, Key, Witnesses) :-
    member(state(Key, Kind, Candidates), States),
    open_kind(Kind),
    findall(Assignment, flipped_witness(Query, Rows, Key, Candidates, Assignment), AllWitnesses),
    sort(AllWitnesses, Witnesses).

open_kind(absent).
open_kind(unsure).

flipped_witness(Query, Rows, Key, Candidates, Assignment) :-
    member(Assignment - Answer, Rows),
    assigned(Assignment, Key, Value),
    member(Other, Candidates),
    dif(Other, Value),
    replaced(Assignment, Key, Other, Flipped),
    completion_answer(Query, Flipped, FlippedAnswer),
    dif(Answer, FlippedAnswer).

key_witnesses(Table, Key, Witnesses) :-
    member(witnesses(Key, Witnesses), Table).

key_behind(States, Table, Key, Other) :-
    member(state(Other, absent, OtherDomain), States),
    dif(Other, Key),
    key_witnesses(Table, Key, KeyWitnesses),
    assigned_values(KeyWitnesses, Other, OtherValues),
    length(OtherValues, OtherCount),
    length(OtherDomain, OtherDomainCount),
    OtherCount #< OtherDomainCount,
    key_witnesses(Table, Other, OtherWitnesses),
    assigned_values(OtherWitnesses, Key, KeyValues),
    member(state(Key, _, KeyDomain), States),
    sort(KeyDomain, KeyValues).

assigned_values(Witnesses, Key, Values) :-
    findall(Value, witness_value(Witnesses, Key, Value), AllValues),
    sort(AllValues, Values).

witness_value(Witnesses, Key, Value) :-
    member(Assignment, Witnesses),
    assigned(Assignment, Key, Value).

assigned(Assignment, Key, Value) :-
    member(Key - Value, Assignment).

replaced([], _, _, []).
replaced([Name - Value|Pairs], Key, New, [Name - Replacement|Rest]) :-
    replacement(Name, Key, Value, New, Replacement),
    replaced(Pairs, Key, New, Rest).

replacement(Key, Key, _, New, New).
replacement(Name, Key, Value, _, Value) :-
    dif(Name, Key).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

truth_all([], true).
truth_all([Value|Values], Truth) :-
    truth_all(Values, Rest),
    truth_and(Value, Rest, Truth).

truth_any([], false).
truth_any([Value|Values], Truth) :-
    truth_any(Values, Rest),
    truth_or(Value, Rest, Truth).

ladder(information_request_content, Assignment, request_does_not_state_what_article_75a_3_requires, [cite(eu_reg_2024_1689_art_75a_3)]) :-
    implements(eu_reg_2024_1689_art_75a_3),
    request_content_complete(Assignment, false).
ladder(information_request_content, Assignment, request_content_complete_and_copy_still_to_be_sent, [cite(eu_reg_2024_1689_art_75a_3)]) :-
    implements(eu_reg_2024_1689_art_75a_3),
    request_content_complete(Assignment, true),
    assigned(Assignment, copy_of_the_request_sent_to_the_market_surveillance_authority, false).
ladder(information_request_content, Assignment, request_meets_article_75a_3, [cite(eu_reg_2024_1689_art_75a_3)]) :-
    implements(eu_reg_2024_1689_art_75a_3),
    request_content_complete(Assignment, true),
    assigned(Assignment, copy_of_the_request_sent_to_the_market_surveillance_authority, true).
ladder(inspection_information, Assignment, provider_not_informed_as_article_75a_4_requires, [cite(eu_reg_2024_1689_art_75a_4)]) :-
    implements(eu_reg_2024_1689_art_75a_4),
    provider_informed(Assignment, false).
ladder(inspection_information, Assignment, prior_information_of_the_market_surveillance_authority_missing, [cite(eu_reg_2024_1689_art_75a_4)]) :-
    implements(eu_reg_2024_1689_art_75a_4),
    provider_informed(Assignment, true),
    assigned(Assignment, market_surveillance_authority_informed_before_the_inspection, false).
ladder(inspection_information, Assignment, inspection_information_duties_met, [cite(eu_reg_2024_1689_art_75a_4)]) :-
    implements(eu_reg_2024_1689_art_75a_4),
    provider_informed(Assignment, true),
    assigned(Assignment, market_surveillance_authority_informed_before_the_inspection, true).
ladder(inspection_power, Assignment, officials_may_enter, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_a)]) :-
    implements(eu_reg_2024_1689_art_75a_4_a),
    assigned(Assignment, inspection_act, enter_premises_land_or_property),
    assigned(Assignment, premises_land_or_property_of_the_operator_concerned_located_in_the_union, true).
ladder(inspection_power, Assignment, no_power_to_enter_under_article_75a_4_a, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_a)]) :-
    implements(eu_reg_2024_1689_art_75a_4_a),
    assigned(Assignment, inspection_act, enter_premises_land_or_property),
    assigned(Assignment, premises_land_or_property_of_the_operator_concerned_located_in_the_union, false).
ladder(inspection_power, Assignment, officials_may_examine, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_b)]) :-
    implements(eu_reg_2024_1689_art_75a_4_b),
    assigned(Assignment, inspection_act, examine_books_data_and_other_material),
    assigned(Assignment, material_relevant_to_the_execution_of_the_officials_tasks, true).
ladder(inspection_power, Assignment, no_power_to_examine_under_article_75a_4_b, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_b)]) :-
    implements(eu_reg_2024_1689_art_75a_4_b),
    assigned(Assignment, inspection_act, examine_books_data_and_other_material),
    assigned(Assignment, material_relevant_to_the_execution_of_the_officials_tasks, false).
ladder(inspection_power, Assignment, officials_may_take_or_obtain_copies_or_extracts, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_c)]) :-
    implements(eu_reg_2024_1689_art_75a_4_c),
    assigned(Assignment, inspection_act, take_or_obtain_copies_or_extracts).
ladder(inspection_power, Assignment, officials_may_ask_for_explanations_and_record_the_answers, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_d)]) :-
    implements(eu_reg_2024_1689_art_75a_4_d),
    assigned(Assignment, inspection_act, ask_for_explanations_and_record_the_answers),
    explanations_admissible(Assignment, true).
ladder(inspection_power, Assignment, no_power_to_ask_under_article_75a_4_d, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_d)]) :-
    implements(eu_reg_2024_1689_art_75a_4_d),
    assigned(Assignment, inspection_act, ask_for_explanations_and_record_the_answers),
    explanations_admissible(Assignment, false).
ladder(inspection_power, Assignment, officials_may_seal, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_e)]) :-
    implements(eu_reg_2024_1689_art_75a_4_e),
    assigned(Assignment, inspection_act, seal_premises_books_or_records),
    assigned(Assignment, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, true).
ladder(inspection_power, Assignment, no_power_to_seal_under_article_75a_4_e, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_e)]) :-
    implements(eu_reg_2024_1689_art_75a_4_e),
    assigned(Assignment, inspection_act, seal_premises_books_or_records),
    assigned(Assignment, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, false).
ladder(investigation_step, Assignment, operator_to_be_notified_of_the_investigation, [cite(eu_reg_2024_1689_art_75a_2)]) :-
    implements(eu_reg_2024_1689_art_75a_2),
    assigned(Assignment, investigation_started, true),
    assigned(Assignment, operator_notified_of_the_investigation, false).
ladder(investigation_step, Assignment, notification_duty_under_article_75a_2_met, [cite(eu_reg_2024_1689_art_75a_2)]) :-
    implements(eu_reg_2024_1689_art_75a_2),
    assigned(Assignment, investigation_started, true),
    assigned(Assignment, operator_notified_of_the_investigation, true).
ladder(investigation_step, Assignment, may_adopt_a_decision_to_start_an_investigation, [cite(eu_reg_2024_1689_art_75a_2)]) :-
    implements(eu_reg_2024_1689_art_75a_2),
    assigned(Assignment, investigation_started, false),
    assigned(Assignment, reasonable_grounds_to_suspect_non_compliance, true).
ladder(investigation_step, Assignment, no_investigation_decision_under_article_75a_2, [cite(eu_reg_2024_1689_art_75a_2)]) :-
    implements(eu_reg_2024_1689_art_75a_2),
    assigned(Assignment, investigation_started, false),
    assigned(Assignment, reasonable_grounds_to_suspect_non_compliance, false).
ladder(commitments_decision, Assignment, no_commitments_to_decide_on, [cite(eu_reg_2024_1689_art_75b)]) :-
    implements(eu_reg_2024_1689_art_75b),
    assigned(Assignment, commitments_offered_during_proceedings_under_article_75a_2, false).
ladder(commitments_decision, Assignment, commitments_to_be_rejected_in_a_reasoned_decision, [cite(eu_reg_2024_1689_art_75b)]) :-
    implements(eu_reg_2024_1689_art_75b),
    assigned(Assignment, commitments_offered_during_proceedings_under_article_75a_2, true),
    assigned(Assignment, ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, true).
ladder(commitments_decision, Assignment, commitments_may_be_made_binding_by_decision, [cite(eu_reg_2024_1689_art_75b)]) :-
    implements(eu_reg_2024_1689_art_75b),
    assigned(Assignment, commitments_offered_during_proceedings_under_article_75a_2, true),
    assigned(Assignment, ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, false).
ladder(commitment_proceedings_reopening, Assignment, no_commitment_decision_to_reopen, [cite(eu_reg_2024_1689_art_75b)]) :-
    implements(eu_reg_2024_1689_art_75b),
    assigned(Assignment, commitments_made_binding_by_decision, false).
ladder(commitment_proceedings_reopening, Assignment, may_reopen_the_proceedings, [cite(eu_reg_2024_1689_art_75b), cite(eu_reg_2024_1689_art_75b_a), cite(eu_reg_2024_1689_art_75b_b), cite(eu_reg_2024_1689_art_75b_c)]) :-
    implements(eu_reg_2024_1689_art_75b),
    assigned(Assignment, commitments_made_binding_by_decision, true),
    reopening_ground(Assignment, true).
ladder(commitment_proceedings_reopening, Assignment, no_ground_to_reopen_under_article_75b, [cite(eu_reg_2024_1689_art_75b), cite(eu_reg_2024_1689_art_75b_a), cite(eu_reg_2024_1689_art_75b_b), cite(eu_reg_2024_1689_art_75b_c)]) :-
    implements(eu_reg_2024_1689_art_75b),
    assigned(Assignment, commitments_made_binding_by_decision, true),
    reopening_ground(Assignment, false).
ladder(non_compliance_procedure, Assignment, proceeding_to_be_closed_by_decision, [cite(eu_reg_2024_1689_art_75c_9)]) :-
    implements(eu_reg_2024_1689_art_75c_9),
    assigned(Assignment, ai_office_finding, no_grounds_for_a_non_compliance_decision).
ladder(non_compliance_procedure, Assignment, preliminary_findings_to_be_communicated_first, [cite(eu_reg_2024_1689_art_75c_2)]) :-
    implements(eu_reg_2024_1689_art_75c_2),
    assigned(Assignment, ai_office_finding, non_compliance_found),
    assigned(Assignment, preliminary_findings_communicated_to_the_operator, false).
ladder(non_compliance_procedure, Assignment, preliminary_findings_to_explain_the_measures, [cite(eu_reg_2024_1689_art_75c_2)]) :-
    implements(eu_reg_2024_1689_art_75c_2),
    assigned(Assignment, ai_office_finding, non_compliance_found),
    assigned(Assignment, preliminary_findings_communicated_to_the_operator, true),
    assigned(Assignment, preliminary_findings_explain_the_measures, false).
ladder(non_compliance_procedure, Assignment, non_compliance_decision_to_be_adopted, [cite(eu_reg_2024_1689_art_75c_1), cite(eu_reg_2024_1689_art_75c_2)]) :-
    implements(eu_reg_2024_1689_art_75c_1),
    assigned(Assignment, ai_office_finding, non_compliance_found),
    assigned(Assignment, preliminary_findings_communicated_to_the_operator, true),
    assigned(Assignment, preliminary_findings_explain_the_measures, true).
ladder(measures_description_duty, Assignment, no_measures_ordered_in_the_decision, [cite(eu_reg_2024_1689_art_75c_3)]) :-
    implements(eu_reg_2024_1689_art_75c_3),
    assigned(Assignment, non_compliance_decision_orders_measures, false).
ladder(measures_description_duty, Assignment, description_of_the_measures_taken_now_due, [cite(eu_reg_2024_1689_art_75c_3)]) :-
    implements(eu_reg_2024_1689_art_75c_3),
    assigned(Assignment, non_compliance_decision_orders_measures, true),
    assigned(Assignment, measures_implemented, true).
ladder(measures_description_duty, Assignment, description_due_upon_implementation_of_the_measures, [cite(eu_reg_2024_1689_art_75c_3)]) :-
    implements(eu_reg_2024_1689_art_75c_3),
    assigned(Assignment, non_compliance_decision_orders_measures, true),
    assigned(Assignment, measures_implemented, false).
ladder(fine_tier, Assignment, subject_to_administrative_fines_as_referred_to_in_article_99_5, [cite(eu_reg_2024_1689_art_75c_4)]) :-
    implements(eu_reg_2024_1689_art_75c_4),
    assigned(Assignment, conduct_to_be_fined, Conduct),
    fined_conduct(Conduct, article_99_5, _).
ladder(fine_tier, Assignment, subject_to_administrative_fines_as_referred_to_in_article_99_4, [cite(eu_reg_2024_1689_art_75c_4), cite(eu_reg_2024_1689_art_75c_4_a), cite(eu_reg_2024_1689_art_75c_4_b), cite(eu_reg_2024_1689_art_75c_4_c)]) :-
    implements(eu_reg_2024_1689_art_75c_4),
    assigned(Assignment, conduct_to_be_fined, Conduct),
    fined_conduct(Conduct, article_99_4, _).
ladder(periodic_penalty_payment, Assignment, no_periodic_penalty_payment_under_article_75c_5, [cite(eu_reg_2024_1689_art_75c_5), cite(eu_reg_2024_1689_art_75c_5_a), cite(eu_reg_2024_1689_art_75c_5_b), cite(eu_reg_2024_1689_art_75c_5_c), cite(eu_reg_2024_1689_art_75c_5_d), cite(eu_reg_2024_1689_art_75c_5_e), cite(eu_reg_2024_1689_art_75c_5_f), cite(eu_reg_2024_1689_art_75c_5_g)]) :-
    implements(eu_reg_2024_1689_art_75c_5),
    assigned(Assignment, conduct_to_be_compelled, other_conduct).
ladder(periodic_penalty_payment, Assignment, periodic_penalty_payment_may_be_imposed, [cite(eu_reg_2024_1689_art_75c_5), cite(eu_reg_2024_1689_art_75c_5_a), cite(eu_reg_2024_1689_art_75c_5_b), cite(eu_reg_2024_1689_art_75c_5_c), cite(eu_reg_2024_1689_art_75c_5_d), cite(eu_reg_2024_1689_art_75c_5_e), cite(eu_reg_2024_1689_art_75c_5_f), cite(eu_reg_2024_1689_art_75c_5_g)]) :-
    implements(eu_reg_2024_1689_art_75c_5),
    assigned(Assignment, conduct_to_be_compelled, Conduct),
    compellable_conduct(Conduct, _).
ladder(limitation_period_start, Assignment, five_years_from_the_day_the_infringement_is_committed, [cite(eu_reg_2024_1689_art_75c_8)]) :-
    implements(eu_reg_2024_1689_art_75c_8),
    assigned(Assignment, limitation_subject, power_to_act_on_a_single_infringement).
ladder(limitation_period_start, Assignment, five_years_from_the_day_the_infringement_ceases, [cite(eu_reg_2024_1689_art_75c_8)]) :-
    implements(eu_reg_2024_1689_art_75c_8),
    assigned(Assignment, limitation_subject, power_to_act_on_a_continuing_or_repeated_infringement).
ladder(limitation_period_start, Assignment, five_years_from_the_day_the_decision_becomes_final, [cite(eu_reg_2024_1689_art_75c_8)]) :-
    implements(eu_reg_2024_1689_art_75c_8),
    assigned(Assignment, limitation_subject, power_to_enforce_a_decision).
ladder(file_access, Assignment, access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_75d_2)]) :-
    implements(eu_reg_2024_1689_art_75d_2),
    assigned(Assignment, file_item, other_item_of_the_file).
ladder(file_access, Assignment, not_covered_by_the_right_of_access_to_the_file, [cite(eu_reg_2024_1689_art_75d_2)]) :-
    implements(eu_reg_2024_1689_art_75d_2),
    assigned(Assignment, file_item, Item),
    excluded_file_item(Item, _).
ladder(decision_publication, Assignment, no_publication_duty_under_article_75d_4, [cite(eu_reg_2024_1689_art_75d_4)]) :-
    implements(eu_reg_2024_1689_art_75d_4),
    assigned(Assignment, decision_adopted_under, decision_under_another_provision).
ladder(decision_publication, Assignment, publication_states_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]) :-
    implements(eu_reg_2024_1689_art_75d_4),
    assigned(Assignment, decision_adopted_under, Provision),
    published_decision_provision(Provision, _),
    publication_content_complete(Assignment, true).
ladder(decision_publication, Assignment, publication_does_not_state_what_article_75d_4_requires, [cite(eu_reg_2024_1689_art_75d_4)]) :-
    implements(eu_reg_2024_1689_art_75d_4),
    assigned(Assignment, decision_adopted_under, Provision),
    published_decision_provision(Provision, _),
    publication_content_complete(Assignment, false).

request_content_complete(Assignment, Complete) :-
    implements(eu_reg_2024_1689_art_75a_3),
    assigned(Assignment, information_request_form, Form),
    form_specific_item(Form, Assignment, FormItem),
    assigned(Assignment, request_states_the_legal_basis, LegalBasis),
    assigned(Assignment, request_states_the_purpose, Purpose),
    assigned(Assignment, request_specifies_the_information_required, Specification),
    assigned(Assignment, request_sets_the_period_for_providing_the_information, Period),
    assigned(Assignment, request_indicates_the_fines_of_article_99_5, Fines),
    truth_all([LegalBasis, Purpose, Specification, Period, Fines, FormItem], Complete).

form_specific_item(simple_request, Assignment, Notice) :-
    implements(eu_reg_2024_1689_art_75a_3),
    assigned(Assignment, request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, Notice).
form_specific_item(request_by_decision, Assignment, Review) :-
    implements(eu_reg_2024_1689_art_75a_3),
    assigned(Assignment, request_indicates_the_right_of_review_by_the_court_of_justice, Review).

provider_informed(Assignment, Informed) :-
    implements(eu_reg_2024_1689_art_75a_4),
    assigned(Assignment, provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, SubjectMatter),
    assigned(Assignment, provider_informed_of_the_relevant_fines_of_article_99_5, Fines),
    assigned(Assignment, provider_informed_of_the_right_of_review_by_the_court_of_justice, Review),
    truth_all([SubjectMatter, Fines, Review], Informed).

explanations_admissible(Assignment, Admissible) :-
    implements(eu_reg_2024_1689_art_75a_4_d),
    assigned(Assignment, person_asked_is_subject_to_the_inspection_or_its_representative_or_staff, Person),
    assigned(Assignment, explanations_relate_to_the_subject_matter_and_purpose_of_the_inspection, Relation),
    truth_and(Person, Relation, Admissible).

reopening_ground(Assignment, Ground) :-
    implements(eu_reg_2024_1689_art_75b_a),
    implements(eu_reg_2024_1689_art_75b_b),
    implements(eu_reg_2024_1689_art_75b_c),
    assigned(Assignment, material_change_in_the_facts_on_which_the_decision_was_based, MaterialChange),
    assigned(Assignment, operator_acts_contrary_to_its_commitments, Contrary),
    assigned(Assignment, decision_based_on_incomplete_incorrect_or_misleading_information, Misleading),
    truth_any([MaterialChange, Contrary, Misleading], Ground).

publication_content_complete(Assignment, Complete) :-
    implements(eu_reg_2024_1689_art_75d_4),
    assigned(Assignment, publication_states_the_names_of_the_parties, Names),
    assigned(Assignment, publication_states_the_main_content_including_any_penalties, MainContent),
    truth_and(Names, MainContent, Complete).

decide_ai_office_enforcement(ai_office_enforcement_request(Query, Profile, AssessmentDate), ai_office_enforcement_verdict(Query, Result, Citations)) :-
    query_name(Query),
    query_answer(Query, Profile, AssessmentDate, Result, Citations).

ai_office_enforcement_status(Request, Result) :-
    decide_ai_office_enforcement(Request, ai_office_enforcement_verdict(_, Result, _)).

ai_office_enforcement_checklist(ai_office_enforcement_request(Query, Profile, AssessmentDate), [item(verdict, Result, Citations)|KeyItems]) :-
    decide_ai_office_enforcement(ai_office_enforcement_request(Query, Profile, AssessmentDate), ai_office_enforcement_verdict(Query, Result, Citations)),
    ai_office_enforcement_input_problems(Profile, Problems),
    checklist_key_items(Problems, Query, Profile, KeyItems).

checklist_key_items([_|_], _, _, []).
checklist_key_items([], Query, Profile, KeyItems) :-
    query_keys(Query, Keys),
    maplist(key_item(Profile), Keys, KeyItems).

key_item(Profile, Key, item(Key, value(Value), Citation)) :-
    key_row(Key, _, Citation),
    profile_get(Profile, Key, Value).
key_item(Profile, Key, item(Key, unknown([Key]), Citation)) :-
    key_row(Key, _, Citation),
    profile_lacks(Profile, Key).

ai_office_enforcement_decision_resolvable(Request) :-
    decide_ai_office_enforcement(Request, _).

ai_office_enforcement_status_values([not_applicable_on_date, request_does_not_state_what_article_75a_3_requires, request_content_complete_and_copy_still_to_be_sent, request_meets_article_75a_3, provider_not_informed_as_article_75a_4_requires, prior_information_of_the_market_surveillance_authority_missing, inspection_information_duties_met, officials_may_enter, no_power_to_enter_under_article_75a_4_a, officials_may_examine, no_power_to_examine_under_article_75a_4_b, officials_may_take_or_obtain_copies_or_extracts, officials_may_ask_for_explanations_and_record_the_answers, no_power_to_ask_under_article_75a_4_d, officials_may_seal, no_power_to_seal_under_article_75a_4_e, operator_to_be_notified_of_the_investigation, notification_duty_under_article_75a_2_met, may_adopt_a_decision_to_start_an_investigation, no_investigation_decision_under_article_75a_2, no_commitments_to_decide_on, commitments_to_be_rejected_in_a_reasoned_decision, commitments_may_be_made_binding_by_decision, no_commitment_decision_to_reopen, may_reopen_the_proceedings, no_ground_to_reopen_under_article_75b, proceeding_to_be_closed_by_decision, preliminary_findings_to_be_communicated_first, preliminary_findings_to_explain_the_measures, non_compliance_decision_to_be_adopted, no_measures_ordered_in_the_decision, description_of_the_measures_taken_now_due, description_due_upon_implementation_of_the_measures, subject_to_administrative_fines_as_referred_to_in_article_99_5, subject_to_administrative_fines_as_referred_to_in_article_99_4, no_periodic_penalty_payment_under_article_75c_5, periodic_penalty_payment_may_be_imposed, five_years_from_the_day_the_infringement_is_committed, five_years_from_the_day_the_infringement_ceases, five_years_from_the_day_the_decision_becomes_final, access_under_the_terms_of_a_negotiated_disclosure, not_covered_by_the_right_of_access_to_the_file, no_publication_duty_under_article_75d_4, publication_states_what_article_75d_4_requires, publication_does_not_state_what_article_75d_4_requires]).

same_citations(Actual, Expected) :-
    sort(Actual, Sorted),
    sort(Expected, Sorted).

test(before_the_date_not_applicable) :-
    information_request_content([], date(2026, 8, 1), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(on_the_date_the_provisions_apply) :-
    file_access([attribute(file_item, other_item_of_the_file)], date(2026, 8, 2), access_under_the_terms_of_a_negotiated_disclosure, [cite(eu_reg_2024_1689_art_75d_2)]).
test(a_wrong_date_is_an_input_problem) :-
    fine_tier([], not_a_date, input_problems([wrong_type(assessment_date)]), []).
test(profile_problems_come_before_the_date_problem) :-
    fine_tier([attribute(foo, 1)], not_a_date, input_problems([unknown_key(foo), wrong_type(assessment_date)]), []).
test(unsure_in_a_crisp_key_is_wrong_type) :-
    investigation_step([attribute(investigation_started, unsure)], date(2026, 9, 1), input_problems([wrong_type(investigation_started)]), []).
test(a_leap_day_is_a_valid_date) :-
    limitation_period_start([attribute(limitation_subject, power_to_enforce_a_decision)], date(2028, 2, 29), five_years_from_the_day_the_decision_becomes_final, [cite(eu_reg_2024_1689_art_75c_8)]).
test(supply_of_misleading_information_is_article_99_5) :-
    fine_tier([attribute(conduct_to_be_fined, supply_of_incorrect_incomplete_or_misleading_information_in_reply_to_a_request)], date(2026, 9, 1), subject_to_administrative_fines_as_referred_to_in_article_99_5, [cite(eu_reg_2024_1689_art_75c_4)]).
test(a_binding_commitment_failure_is_article_99_4) :-
    fine_tier([attribute(conduct_to_be_fined, failure_to_comply_with_a_binding_commitment)], date(2026, 9, 1), subject_to_administrative_fines_as_referred_to_in_article_99_4, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75c_4), cite(eu_reg_2024_1689_art_75c_4_a), cite(eu_reg_2024_1689_art_75c_4_b), cite(eu_reg_2024_1689_art_75c_4_c)]).
test(empty_fine_profile_asks_for_the_conduct) :-
    fine_tier([], date(2026, 9, 1), indeterminate([conduct_to_be_fined]), []).
test(empty_investigation_profile_asks_whether_started) :-
    investigation_step([], date(2026, 9, 1), indeterminate([investigation_started]), []).
test(unsure_grounds_go_to_a_lawyer) :-
    investigation_step([attribute(investigation_started, false), attribute(reasonable_grounds_to_suspect_non_compliance, unsure)], date(2026, 9, 1), needs_legal_review(open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)), [inputs_relied_on([reasonable_grounds_to_suspect_non_compliance - unsure])]), []).
test(started_investigation_does_not_read_the_grounds) :-
    investigation_step([attribute(investigation_started, true), attribute(operator_notified_of_the_investigation, true), attribute(reasonable_grounds_to_suspect_non_compliance, unsure)], date(2026, 9, 1), notification_duty_under_article_75a_2_met, [cite(eu_reg_2024_1689_art_75a_2)]).
test(copies_need_no_further_key) :-
    inspection_power([attribute(inspection_act, take_or_obtain_copies_or_extracts)], date(2026, 9, 1), officials_may_take_or_obtain_copies_or_extracts, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75a_4), cite(eu_reg_2024_1689_art_75a_4_c)]).
test(unsure_relevance_refers_with_present_judgements) :-
    inspection_power([attribute(inspection_act, examine_books_data_and_other_material), attribute(material_relevant_to_the_execution_of_the_officials_tasks, unsure), attribute(sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection, true)], date(2026, 9, 1), needs_legal_review(open_textured(material_relevant_to_the_execution_of_the_officials_tasks, cite(eu_reg_2024_1689_art_75a_4_b)), [inputs_relied_on([material_relevant_to_the_execution_of_the_officials_tasks - unsure, sealing_limited_to_the_duration_and_extent_necessary_for_the_inspection - true])]), []).
test(empty_inspection_power_asks_for_the_act) :-
    inspection_power([], date(2026, 9, 1), indeterminate([inspection_act]), []).
test(inspection_power_has_one_solution) :-
    findall(Result - Citations, inspection_power([], date(2026, 9, 1), Result, Citations), Answers),
    length(Answers, 1).
test(non_compliance_decision_after_preliminary_findings) :-
    non_compliance_procedure([attribute(ai_office_finding, non_compliance_found), attribute(preliminary_findings_communicated_to_the_operator, true), attribute(preliminary_findings_explain_the_measures, true)], date(2026, 9, 1), non_compliance_decision_to_be_adopted, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_75c_1), cite(eu_reg_2024_1689_art_75c_2)]).
test(no_grounds_closes_the_proceeding) :-
    non_compliance_procedure([attribute(ai_office_finding, no_grounds_for_a_non_compliance_decision)], date(2026, 9, 1), proceeding_to_be_closed_by_decision, [cite(eu_reg_2024_1689_art_75c_9)]).
test(another_provision_has_no_publication_duty) :-
    decision_publication([attribute(decision_adopted_under, decision_under_another_provision)], date(2026, 9, 1), no_publication_duty_under_article_75d_4, [cite(eu_reg_2024_1689_art_75d_4)]).
test(publication_asks_for_the_main_content) :-
    decision_publication([attribute(decision_adopted_under, decision_under_article_75b), attribute(publication_states_the_names_of_the_parties, true)], date(2026, 9, 1), indeterminate([publication_states_the_main_content_including_any_penalties]), []).
test(one_ground_is_enough_to_reopen) :-
    commitment_proceedings_reopening([attribute(commitments_made_binding_by_decision, true), attribute(operator_acts_contrary_to_its_commitments, true)], date(2026, 9, 1), may_reopen_the_proceedings, _).
test(unsure_material_change_refers) :-
    commitment_proceedings_reopening([attribute(commitments_made_binding_by_decision, true), attribute(material_change_in_the_facts_on_which_the_decision_was_based, unsure), attribute(operator_acts_contrary_to_its_commitments, false), attribute(decision_based_on_incomplete_incorrect_or_misleading_information, false)], date(2026, 9, 1), needs_legal_review(open_textured(material_change_in_the_facts_on_which_the_decision_was_based, cite(eu_reg_2024_1689_art_75b_a)), [inputs_relied_on([material_change_in_the_facts_on_which_the_decision_was_based - unsure])]), []).
test(no_commitments_offered) :-
    commitments_decision([attribute(commitments_offered_during_proceedings_under_article_75a_2, false)], date(2026, 9, 1), no_commitments_to_decide_on, [cite(eu_reg_2024_1689_art_75b)]).
test(commitments_may_be_made_binding) :-
    commitments_decision([attribute(commitments_offered_during_proceedings_under_article_75a_2, true), attribute(ai_office_considers_the_commitments_unable_to_ensure_effective_compliance, false)], date(2026, 9, 1), commitments_may_be_made_binding_by_decision, [cite(eu_reg_2024_1689_art_75b)]).
test(description_due_upon_implementation) :-
    measures_description_duty([attribute(non_compliance_decision_orders_measures, true), attribute(measures_implemented, false)], date(2026, 9, 1), description_due_upon_implementation_of_the_measures, [cite(eu_reg_2024_1689_art_75c_3)]).
test(other_conduct_has_no_periodic_penalty) :-
    periodic_penalty_payment([attribute(conduct_to_be_compelled, other_conduct)], date(2026, 9, 1), no_periodic_penalty_payment_under_article_75c_5, _).
test(submission_to_an_investigation_may_be_compelled) :-
    periodic_penalty_payment([attribute(conduct_to_be_compelled, submission_to_an_investigation)], date(2026, 9, 1), periodic_penalty_payment_may_be_imposed, _).
test(continuing_infringement_runs_from_cessation) :-
    limitation_period_start([attribute(limitation_subject, power_to_act_on_a_continuing_or_repeated_infringement)], date(2026, 9, 1), five_years_from_the_day_the_infringement_ceases, [cite(eu_reg_2024_1689_art_75c_8)]).
test(confidential_information_is_not_covered) :-
    file_access([attribute(file_item, confidential_information)], date(2026, 9, 1), not_covered_by_the_right_of_access_to_the_file, [cite(eu_reg_2024_1689_art_75d_2)]).
test(complete_simple_request_awaits_its_copy) :-
    information_request_content([attribute(information_request_form, simple_request), attribute(request_states_the_legal_basis, true), attribute(request_states_the_purpose, true), attribute(request_specifies_the_information_required, true), attribute(request_sets_the_period_for_providing_the_information, true), attribute(request_indicates_that_a_reply_is_voluntary_but_must_be_correct_and_not_misleading, true), attribute(request_indicates_the_fines_of_article_99_5, true), attribute(copy_of_the_request_sent_to_the_market_surveillance_authority, false)], date(2026, 9, 1), request_content_complete_and_copy_still_to_be_sent, [cite(eu_reg_2024_1689_art_75a_3)]).
test(a_missing_legal_basis_settles_the_request) :-
    information_request_content([attribute(request_states_the_legal_basis, false)], date(2026, 9, 1), request_does_not_state_what_article_75a_3_requires, [cite(eu_reg_2024_1689_art_75a_3)]).
test(empty_request_profile_names_the_legal_basis) :-
    information_request_content([], date(2026, 9, 1), indeterminate([request_states_the_legal_basis]), []).
test(provider_not_informed) :-
    inspection_information([attribute(provider_informed_of_the_subject_matter_and_purpose_of_the_investigation, false)], date(2026, 9, 1), provider_not_informed_as_article_75a_4_requires, [cite(eu_reg_2024_1689_art_75a_4)]).
test(checklist_carries_citations) :-
    ai_office_enforcement_checklist(ai_office_enforcement_request(fine_tier, [attribute(conduct_to_be_fined, failure_to_comply_with_a_binding_commitment)], date(2026, 9, 1)), [item(verdict, subject_to_administrative_fines_as_referred_to_in_article_99_4, _), item(conduct_to_be_fined, value(failure_to_comply_with_a_binding_commitment), cite(eu_reg_2024_1689_art_75c_4))]).
test(status_projection) :-
    ai_office_enforcement_status(ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file)], date(2026, 9, 1)), access_under_the_terms_of_a_negotiated_disclosure).

test(on_the_date_not_inapplicable, fail) :-
    file_access([attribute(file_item, other_item_of_the_file)], date(2026, 8, 2), not_applicable_on_date, _).
test(a_binding_commitment_failure_is_not_article_99_5, fail) :-
    fine_tier([attribute(conduct_to_be_fined, failure_to_comply_with_a_binding_commitment)], date(2026, 9, 1), subject_to_administrative_fines_as_referred_to_in_article_99_5, _).
