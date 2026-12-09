% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, clausal_msort/2]).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [decide_dora_oversight_followup_fees_and_cooperation/2, dora_oversight_followup_fees_and_cooperation_status/2, dora_oversight_followup_fees_and_cooperation_status_values/1, dora_oversight_followup_fees_and_cooperation_checklist/2, ctpp_recommendation_response_status/3, recommendation_follow_up_duties_required/3, suspension_or_termination_decision_status/3, ctpp_annual_oversight_fee/3, ict_provider_opt_in_fee/3, ctpp_applicable_turnover_basis/3, ctpp_turnover_in_euro/3, ctpp_oversight_fee_payment_status/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_subject/1, dora_oversight_followup_fees_and_cooperation_profile_for/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [kernel_reduced_amount/3]).
:- use_module(library(reif), [memberd_t/3]).

query_name(response).
query_name(duties).
query_name(decision).
query_name(fee).
query_name(opt_in).
query_name(basis).
query_name(euro).
query_name(payment).

run_query(response, Profile, Result, Citations) :-
    ctpp_recommendation_response_status(Profile, Result, Citations).
run_query(duties, Profile, Result, Citations) :-
    recommendation_follow_up_duties_required(Profile, Result, Citations).
run_query(decision, Profile, Result, Citations) :-
    suspension_or_termination_decision_status(Profile, Result, Citations).
run_query(fee, Profile, Result, Citations) :-
    ctpp_annual_oversight_fee(Profile, Result, Citations).
run_query(opt_in, Profile, Result, Citations) :-
    ict_provider_opt_in_fee(Profile, Result, Citations).
run_query(basis, Profile, Result, Citations) :-
    ctpp_applicable_turnover_basis(Profile, Result, Citations).
run_query(euro, Profile, Result, Citations) :-
    ctpp_turnover_in_euro(Profile, Result, Citations).
run_query(payment, Profile, Result, Citations) :-
    ctpp_oversight_fee_payment_status(Profile, Result, Citations).

allowed_citations(response, [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)]).
allowed_citations(duties, [cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3), cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6), cite(eu_reg_2022_2554_art_42_8), cite(eu_reg_2022_2554_art_42_9)]).
allowed_citations(decision, [cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6)]).
allowed_citations(fee, [cite(eu_reg_2022_2554_art_43_1), cite(eu_reg_2024_1505_art_3_1), cite(eu_reg_2024_1505_art_3_2), cite(eu_reg_2024_1505_art_3_3), cite(eu_reg_2024_1505_art_4_1), cite(eu_reg_2024_1505_art_4_2)]).
allowed_citations(opt_in, [cite(eu_reg_2024_1505_art_4_3)]).
allowed_citations(basis, [cite(eu_reg_2024_1505_art_2_1), cite(eu_reg_2024_1505_art_2_2), cite(eu_reg_2024_1505_art_2_3)]).
allowed_citations(euro, [cite(eu_reg_2024_1505_art_2_4)]).
allowed_citations(payment, [cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)]).

canonical_duties([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account, competent_authority_notify_possibility_of_decision, financial_entity_suspend_use_of_service, financial_entity_terminate_contractual_arrangements, competent_authority_grant_period_to_adjust_arrangements, provider_cooperate_fully_with_impacted_financial_entities]).

all_subjects(SubjectSet) :-
    findall(Subject, dora_oversight_followup_fees_and_cooperation_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_query_pair(Subject - QueryName) :-
    dora_oversight_followup_fees_and_cooperation_subject(Subject),
    query_name(QueryName).

all_pairs(PairSet) :-
    findall(Pair, subject_query_pair(Pair), Pairs),
    sort(Pairs, PairSet).

subject_decides_once(Subject) :-
    dora_oversight_followup_fees_and_cooperation_subject(Subject),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    findall(Verdict, decide_dora_oversight_followup_fees_and_cooperation(Profile, Verdict), [_]).

test(totality_and_determinism_of_the_verdict) :-
    all_subjects(SubjectSet),
    SubjectSet = [_|_],
    findall(Subject, subject_decides_once(Subject), Decided),
    sort(Decided, SubjectSet).
test(every_query_answers_exactly_once_on_every_subject) :-
    all_pairs(PairSet),
    findall(Pair, query_answers_once(Pair), Answered),
    sort(Answered, PairSet).
test(every_answer_is_cited_by_its_shape) :-
    all_pairs(PairSet),
    findall(Pair, well_cited(Pair), Cited),
    sort(Cited, PairSet).
test(every_amount_is_in_lowest_terms) :-
    findall(Amount, subject_amount(Amount), Amounts),
    Amounts = [_|_],
    include(amount_in_lowest_terms, Amounts, Reduced),
    Reduced == Amounts.
test(duties_keep_the_printed_order_of_article_42) :-
    findall(Duties, subject_duties(Duties), AllDuties),
    AllDuties = [_|_],
    canonical_duties(Canonical),
    include(ordered_within(Canonical), AllDuties, Ordered),
    Ordered == AllDuties.
test(every_status_is_in_the_vocabulary) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_status_in_vocabulary(Subject), InVocabulary),
    sort(InVocabulary, SubjectSet).
test(every_met_checklist_item_is_cited) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_met_items_cited(Subject), Cited),
    sort(Cited, SubjectSet).

query_answers_once(Subject - QueryName) :-
    subject_query_pair(Subject - QueryName),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    findall(Result - Citations, run_query(QueryName, Profile, Result, Citations), [_]).

well_cited(Subject - QueryName) :-
    subject_query_pair(Subject - QueryName),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    run_query(QueryName, Profile, Result, Citations),
    functor(Result, Name, Arity),
    memberd_t(Name/Arity, [indeterminate/1, input_problems/1], IsStatus),
    citations_fit(IsStatus, QueryName, Citations).

citations_fit(true, _, []).
citations_fit(false, QueryName, [FirstCitation|LaterCitations]) :-
    allowed_citations(QueryName, Allowed),
    subtract([FirstCitation|LaterCitations], Allowed, Extra),
    Extra == [],
    clausal_msort([FirstCitation|LaterCitations], Kept),
    sort([FirstCitation|LaterCitations], Kept).

result_amount(annual_oversight_fee(Amount), Amount).
result_amount(first_published_list_fee(Amount), Amount).
result_amount(first_year_of_designation_fee(Amount), Amount).
result_amount(opt_in_fee(Amount), Amount).
result_amount(turnover_in_euro(Amount), Amount).

subject_amount(Amount) :-
    subject_query_pair(Subject - QueryName),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    run_query(QueryName, Profile, Result, _),
    result_amount(Result, Amount).

amount_in_lowest_terms(amount(Numerator, Denominator)) :-
    integer(Numerator),
    integer(Denominator),
    Denominator >= 1,
    kernel_reduced_amount(Numerator, Denominator, Again),
    Again == amount(Numerator, Denominator).

subject_duties(Duties) :-
    dora_oversight_followup_fees_and_cooperation_subject(Subject),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _).

ordered_subset([], _).
ordered_subset([Duty|Duties], [Duty|Canonical]) :-
    ordered_subset(Duties, Canonical).
ordered_subset([Duty|Duties], [Other|Canonical]) :-
    dif(Duty, Other),
    ordered_subset([Duty|Duties], Canonical).

ordered_within(Canonical, Duties) :-
    Duties = [provider_notify_intention_or_explain_non_compliance|_],
    ordered_subset(Duties, Canonical).

subject_status_in_vocabulary(Subject) :-
    dora_oversight_followup_fees_and_cooperation_subject(Subject),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, Status),
    dora_oversight_followup_fees_and_cooperation_status_values(StatusValues),
    memberd_t(Status, StatusValues, true).

uncited_met_item(item(_, met, [])).

subject_met_items_cited(Subject) :-
    dora_oversight_followup_fees_and_cooperation_subject(Subject),
    dora_oversight_followup_fees_and_cooperation_profile_for(Subject, Profile),
    dora_oversight_followup_fees_and_cooperation_checklist(Profile, Items),
    include(uncited_met_item, Items, Uncited),
    Uncited == [].

cp_test_names([totality_and_determinism_of_the_verdict, every_query_answers_exactly_once_on_every_subject, every_answer_is_cited_by_its_shape, every_amount_is_in_lowest_terms, duties_keep_the_printed_order_of_article_42, every_status_is_in_the_vocabulary, every_met_checklist_item_is_cited]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
