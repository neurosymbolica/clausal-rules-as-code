% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_queries, [zdijz_request_deadlines_profile_keys/1, zdijz_request_deadlines_what_if/4, zdijz_request_deadlines_lookup/3, zdijz_request_deadlines_compliance/3, zdijz_request_deadlines_supplement_period_lawful/3, zdijz_request_deadlines_deadline/3, authority_class/0, received_date/0, supplement_requested/0, supplement_requested_date/0, supplemented_date/0, extension_adopted/0, extension_resolution_date/0, extension_served_date/0, extension_working_days/0, answer/0, answer_date/0, work_free_days/0, work_free_days_years/0, authority_closed_days/0, offset_from/0, offset_working_days/0, not_in_scope/0, no_extension/0, exceeds_limit/0, resolution_late/0, not_served/0, within_limit/0, not_deemed_refused/0, no_refusal/0, no_supplement_requested/0, public_body/0, controlled_company/0, mixed_body/0, access_given/0, written_refusal/0, none/0, served_before_zup_i/0, letter_sending_date_not_in_profile/0, silence_appeal_end/0, outside_date_range/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(formalize_lib, [not_member/2]).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2, zdijz_request_deadlines_date_order/3]).
:- use_module(m__si_zdijz_request_deadlines_citations, [implements/1]).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [request_period_end/3, extension_resolution_deadline/3, extension_limit_end/3, extension_check/3, deemed_refusal_date/3, appeal_window/3, supplement_period_minimum/3, working_day_offset/3, zdijz_request_deadlines_status/2]).

zdijz_request_deadlines_profile_keys([authority_class, received_date, supplement_requested, supplement_requested_date, supplemented_date, extension_adopted, extension_resolution_date, extension_served_date, extension_working_days, answer, answer_date, work_free_days, work_free_days_years, authority_closed_days, offset_from, offset_working_days]).

query_name(request_period_end).
query_name(extension_resolution_deadline).
query_name(extension_limit_end).
query_name(extension_check).
query_name(deemed_refusal_date).
query_name(appeal_window).
query_name(supplement_period_minimum).
query_name(working_day_offset).

named_query(request_period_end, Profile, Result, Citations) :-
    request_period_end(Profile, Result, Citations).
named_query(extension_resolution_deadline, Profile, Result, Citations) :-
    extension_resolution_deadline(Profile, Result, Citations).
named_query(extension_limit_end, Profile, Result, Citations) :-
    extension_limit_end(Profile, Result, Citations).
named_query(extension_check, Profile, Result, Citations) :-
    extension_check(Profile, Result, Citations).
named_query(deemed_refusal_date, Profile, Result, Citations) :-
    deemed_refusal_date(Profile, Result, Citations).
named_query(appeal_window, Profile, Result, Citations) :-
    appeal_window(Profile, Result, Citations).
named_query(supplement_period_minimum, Profile, Result, Citations) :-
    supplement_period_minimum(Profile, Result, Citations).
named_query(working_day_offset, Profile, Result, Citations) :-
    working_day_offset(Profile, Result, Citations).

zdijz_request_deadlines_lookup(Profile, QueryName, answer(Result, Citations)) :-
    named_query(QueryName, Profile, Result, Citations).
zdijz_request_deadlines_lookup(_, QueryName, answer(input_problems([unknown_query(QueryName)]), [])) :-
    findall(KnownName, query_name(KnownName), KnownNames),
    not_member(QueryName, KnownNames).

zdijz_request_deadlines_compliance(Profile, Result, Citations) :-
    extension_check(Profile, Result, Citations).

zdijz_request_deadlines_supplement_period_lawful(Profile, ProposedEnd, Verdict) :-
    supplement_period_minimum(Profile, Result, Citations),
    zdijz_request_deadlines_input_problems([attribute(offset_from, ProposedEnd)], ProposedProblems),
    proposed_period_verdict(ProposedProblems, Result, ProposedEnd, Citations, Verdict).

proposed_period_verdict([_|_], _, _, _, verdict(input_problems([wrong_type(proposed_end)]), [])).
proposed_period_verdict([], ends(MinimumEnd), ProposedEnd, Citations, verdict(Status, Citations)) :-
    implements(si_zdijz_npb14_art_18_1),
    zdijz_request_deadlines_date_order(ProposedEnd, MinimumEnd, Order),
    proposed_order_status(Order, Status).
proposed_period_verdict([], Result, _, Citations, verdict(Result, Citations)) :-
    Result \= ends(_).

proposed_order_status(before, too_short).
proposed_order_status(same, lawful).
proposed_order_status(after, lawful).

deadline_consequence(request_period_end, request_counts_as_refused, [cite(si_zdijz_npb14_art_22_8), cite(si_zdijz_npb14_art_26a_3)]).
deadline_consequence(extension_resolution_deadline, extension_resolution_late, [cite(si_zdijz_npb14_art_24_2)]).
deadline_consequence(extension_limit_end, extension_exceeds_limit, [cite(si_zdijz_npb14_art_24_1)]).
deadline_consequence(deemed_refusal_date, appeal_against_silence_opens, [cite(si_zup_npb14_art_222_5), cite(si_zdijz_npb14_art_26a_4)]).
deadline_consequence(appeal_window, appeal_period_runs_out, [cite(si_zup_npb14_art_235_1), cite(si_zdijz_npb14_art_26a_2)]).
deadline_consequence(supplement_period_minimum, supplement_period_too_short, [cite(si_zdijz_npb14_art_18_1)]).

zdijz_request_deadlines_deadline(Profile, QueryName, deadline(Result, Citations, consequence(Consequence, ConsequenceCitations))) :-
    deadline_consequence(QueryName, Consequence, ConsequenceCitations),
    named_query(QueryName, Profile, Result, Citations).
zdijz_request_deadlines_deadline(_, QueryName, deadline(input_problems([unknown_deadline(QueryName)]), [], no_consequence)) :-
    findall(KnownName, deadline_consequence(KnownName, _, _), KnownNames),
    not_member(QueryName, KnownNames).

zdijz_request_deadlines_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    replace_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    zdijz_request_deadlines_status(Hypothesis, NewStatus).

replace_attribute(Profile, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|Others]) :-
    without_key(Profile, OverriddenKey, Others).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], OverriddenKey, Others) :-
    ElementKey == OverriddenKey,
    without_key(Elements, OverriddenKey, Others).
without_key([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, [attribute(ElementKey, ElementValue)|Others]) :-
    ElementKey \== OverriddenKey,
    without_key(Elements, OverriddenKey, Others).

authority_class.

received_date.

supplement_requested.

supplement_requested_date.

supplemented_date.

extension_adopted.

extension_resolution_date.

extension_served_date.

extension_working_days.

answer.

answer_date.

work_free_days.

work_free_days_years.

authority_closed_days.

offset_from.

offset_working_days.

not_in_scope.

no_extension.

exceeds_limit.

resolution_late.

not_served.

within_limit.

not_deemed_refused.

no_refusal.

no_supplement_requested.

public_body.

controlled_company.

mixed_body.

access_given.

written_refusal.

none.

served_before_zup_i.

letter_sending_date_not_in_profile.

silence_appeal_end.

outside_date_range.

local_profile([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 2)), attribute(supplement_requested, true), attribute(supplement_requested_date, date(2026, 3, 6)), attribute(supplemented_date, date(2026, 3, 2)), attribute(work_free_days, []), attribute(work_free_days_years, [2026]), attribute(authority_closed_days, [])]).

test(the_lookup_answers_a_named_query) :-
    zdijz_request_deadlines_lookup([attribute(authority_class, mixed_body)], request_period_end, answer(not_in_scope, [cite(si_zdijz_npb14_art_1a_8)])).
test(an_unknown_query_name_is_a_problem) :-
    zdijz_request_deadlines_lookup([], colour, answer(input_problems([unknown_query(colour)]), [])).
test(the_lookup_has_exactly_one_answer) :-
    findall(Answer, zdijz_request_deadlines_lookup([], appeal_window, Answer), Answers),
    length(Answers, 1).
test(a_proposed_supplement_end_on_the_minimum_is_lawful) :-
    local_profile(Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 11), verdict(lawful, _)).
test(a_proposed_supplement_end_a_day_early_is_too_short) :-
    local_profile(Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 10), verdict(too_short, _)).
test(a_proposed_supplement_end_that_is_not_a_date_is_a_problem) :-
    local_profile(Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, tomorrow, verdict(input_problems([wrong_type(proposed_end)]), [])).
test(the_deadline_carries_its_consequence) :-
    local_profile(Profile),
    zdijz_request_deadlines_deadline(Profile, supplement_period_minimum, deadline(ends(date(2026, 3, 11)), _, consequence(supplement_period_too_short, _))).
test(what_if_a_mixed_body) :-
    local_profile(Profile),
    zdijz_request_deadlines_what_if(Profile, authority_class, mixed_body, not_in_scope).
test(what_if_keeps_the_class_gives_a_date) :-
    local_profile(Profile),
    zdijz_request_deadlines_what_if(Profile, authority_class, public_body, ends(date(2026, 3, 30))).

test(an_unknown_query_name_gets_no_answer_of_a_query, fail) :-
    zdijz_request_deadlines_lookup([], colour, answer(not_in_scope, _)).
test(a_proposed_supplement_end_a_day_early_is_not_lawful, fail) :-
    local_profile(Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 10), verdict(lawful, _)).
