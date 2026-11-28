% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3, pairs_keys/2, pairs_values/2]).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(library(clpz)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_queries, [dora_rts_physical_hr_identity_and_access_profile_keys/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_subject/1, dora_rts_physical_hr_identity_and_access_profile_for/2]).

subject_classifies(Subject) :-
    dora_rts_physical_hr_identity_and_access_subject(Subject),
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, _Verdict).

query_answers(required, Profile, Answers) :-
    findall(Result - Citations, physical_hr_identity_and_access_duties_required(Profile, Result, Citations), Answers).
query_answers(complete, Profile, Answers) :-
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Answers).
query_answers(outstanding, Profile, Answers) :-
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), Answers).

subject_answer_count(QueryName, Subject, Count) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    query_answers(QueryName, Profile, Answers),
    length(Answers, Count).

result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).
result_kind(required(_), final).
result_kind(outstanding(_), final).
result_kind(complete, final).
result_kind(incomplete, final).
result_kind(none_outstanding, final).
result_kind(simplified_framework_entity, final).

citations_fit(status, []).
citations_fit(final, [_|_]).

answer_shape_fits(Result - Citations) :-
    result_kind(Result, Kind),
    citations_fit(Kind, Citations).

with_value([], _, _, []).
with_value([attribute(ProfileKey, _)|Remaining], ProfileKey, Value, [attribute(ProfileKey, Value)|Replaced]) :-
    with_value(Remaining, ProfileKey, Value, Replaced).
with_value([attribute(OtherKey, OtherValue)|Remaining], ProfileKey, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, ProfileKey),
    with_value(Remaining, ProfileKey, Value, Replaced).

without_key([], _, []).
without_key([attribute(ProfileKey, _)|Remaining], ProfileKey, Kept) :-
    without_key(Remaining, ProfileKey, Kept).
without_key([attribute(OtherKey, OtherValue)|Remaining], ProfileKey, [attribute(OtherKey, OtherValue)|Kept]) :-
    dif(OtherKey, ProfileKey),
    without_key(Remaining, ProfileKey, Kept).

failed_attribute(ProfileKey, attribute(ProfileKey, false)).

duty_key_pairs(Pairs) :-
    dora_rts_physical_hr_identity_and_access_profile_keys([_GateKey|DutyKeys]),
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(DutyNames), _),
    pairs_keys_values(Pairs, DutyNames, DutyKeys).

duty_fails_alone(DutyName, ProfileKey) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Performed),
    with_value(Performed, ProfileKey, false, Failed),
    physical_hr_identity_and_access_duties_outstanding(Failed, outstanding([DutyName]), [_|_]),
    physical_hr_identity_and_access_duties_complete(Failed, incomplete, _).

duty_unsure_alone(ProfileKey) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Performed),
    with_value(Performed, ProfileKey, unsure, Unsure),
    physical_hr_identity_and_access_duties_complete(Unsure, needs_legal_review(open_textured(ProfileKey, cite(_)), [inputs_relied_on(_)]), []),
    physical_hr_identity_and_access_duties_outstanding(Unsure, needs_legal_review(open_textured(ProfileKey, cite(_)), [inputs_relied_on(_)]), []).

duty_absent_alone(ProfileKey) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Performed),
    without_key(Performed, ProfileKey, Absent),
    physical_hr_identity_and_access_duties_complete(Absent, indeterminate([ProfileKey]), []),
    physical_hr_identity_and_access_duties_outstanding(Absent, indeterminate([ProfileKey]), []).

gate_dominates(Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    with_value(Profile, financial_entity_is_article_16_1_entity, true, GateProfile),
    physical_hr_identity_and_access_duties_required(GateProfile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    physical_hr_identity_and_access_duties_complete(GateProfile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    physical_hr_identity_and_access_duties_outstanding(GateProfile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).

allowed_citations([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21), cite(eu_reg_2024_1774_art_18_2_a), cite(eu_reg_2024_1774_art_18_2_b), cite(eu_reg_2024_1774_art_18_2_c), cite(eu_reg_2024_1774_art_18_2_d), cite(eu_reg_2024_1774_art_18_2_e_i), cite(eu_reg_2024_1774_art_18_2_e_ii), cite(eu_reg_2024_1774_art_19_a), cite(eu_reg_2024_1774_art_19_b_i), cite(eu_reg_2024_1774_art_19_b_ii), cite(eu_reg_2024_1774_art_19_b_iii), cite(eu_reg_2024_1774_art_20_2_a), cite(eu_reg_2024_1774_art_20_2_b), cite(eu_reg_2024_1774_art_21_a), cite(eu_reg_2024_1774_art_21_b), cite(eu_reg_2024_1774_art_21_c), cite(eu_reg_2024_1774_art_21_d), cite(eu_reg_2024_1774_art_21_e_i), cite(eu_reg_2024_1774_art_21_e_ii), cite(eu_reg_2024_1774_art_21_e_iii), cite(eu_reg_2024_1774_art_21_e_iv), cite(eu_reg_2024_1774_art_21_f_i), cite(eu_reg_2024_1774_art_21_f_ii), cite(eu_reg_2024_1774_art_21_g_i), cite(eu_reg_2024_1774_art_21_g_ii), cite(eu_reg_2024_1774_art_21_g_iii), cite(eu_reg_2024_1774_art_21_g_iv), cite(eu_reg_2022_2554_art_16_1)]).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_physical_hr_identity_and_access_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_gives_exactly_one_answer) :-
    findall(Subject, dora_rts_physical_hr_identity_and_access_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    findall(Count, (member(Subject, Subjects), member(QueryName, [required, complete, outstanding]), subject_answer_count(QueryName, Subject, Count)), Counts),
    TotalCount #= SubjectCount * 3,
    length(Counts, TotalCount),
    maplist(=(1), Counts).
test(status_compounds_carry_no_citations_and_final_answers_do) :-
    findall(Answer, (dora_rts_physical_hr_identity_and_access_subject(Subject), dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile), member(QueryName, [required, complete, outstanding]), query_answers(QueryName, Profile, Answers), member(Answer, Answers)), AllAnswers),
    findall(Answer, (member(Answer, AllAnswers), answer_shape_fits(Answer)), FittingAnswers),
    length(AllAnswers, Total),
    length(FittingAnswers, Total).
test(every_returned_citation_is_in_the_vocabulary) :-
    findall(Citation, (dora_rts_physical_hr_identity_and_access_subject(Subject), dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile), member(QueryName, [required, complete, outstanding]), query_answers(QueryName, Profile, Answers), member(_ - Citations, Answers), member(Citation, Citations)), AllCitations),
    sort(AllCitations, CitationSet),
    allowed_citations(Allowed),
    subtract(CitationSet, Allowed, Extra),
    Extra == [],
    CitationSet = [_|_].
test(no_citation_is_written_twice) :-
    findall(Citations, (dora_rts_physical_hr_identity_and_access_subject(Subject), dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile), member(QueryName, [required, complete, outstanding]), query_answers(QueryName, Profile, Answers), member(_ - Citations, Answers)), CitationLists),
    findall(Citations, (member(Citations, CitationLists), sort(Citations, Sorted), length(Sorted, SortedLength), length(Citations, SortedLength)), OnceLists),
    length(CitationLists, ListCount),
    length(OnceLists, ListCount).
test(the_gate_true_decides_every_query) :-
    Subjects = [all_duties_performed, one_point_duty_failed, article_21_closing_duties_failed, failed_and_unsure, unsure_without_failure, absent_before_unsure],
    findall(Subject, (member(Subject, Subjects), gate_dominates(Subject)), Dominated),
    Dominated == Subjects.
test(each_failing_duty_is_outstanding_alone) :-
    duty_key_pairs(Pairs),
    length(Pairs, 36),
    findall(DutyName, (member(DutyName - ProfileKey, Pairs), duty_fails_alone(DutyName, ProfileKey)), Confirmed),
    pairs_keys(Pairs, DutyNames),
    Confirmed == DutyNames.
test(each_unsure_duty_is_referred_alone) :-
    duty_key_pairs(Pairs),
    pairs_values(Pairs, DutyKeys),
    findall(ProfileKey, (member(ProfileKey, DutyKeys), duty_unsure_alone(ProfileKey)), Confirmed),
    Confirmed == DutyKeys.
test(each_absent_duty_key_is_asked_alone) :-
    duty_key_pairs(Pairs),
    pairs_values(Pairs, DutyKeys),
    findall(ProfileKey, (member(ProfileKey, DutyKeys), duty_absent_alone(ProfileKey)), Confirmed),
    Confirmed == DutyKeys.
test(every_duty_failed_lists_the_required_duties_in_order) :-
    dora_rts_physical_hr_identity_and_access_profile_keys([GateKey|DutyKeys]),
    maplist(failed_attribute, DutyKeys, FailedAttributes),
    physical_hr_identity_and_access_duties_outstanding([attribute(GateKey, false)|FailedAttributes], outstanding(OutstandingDuties), Citations),
    physical_hr_identity_and_access_duties_required([attribute(GateKey, false)], required(RequiredDuties), _),
    OutstandingDuties == RequiredDuties,
    length(Citations, 31).

cp_test_names([totality_every_subject_classifies, determinism_every_query_gives_exactly_one_answer, status_compounds_carry_no_citations_and_final_answers_do, every_returned_citation_is_in_the_vocabulary, no_citation_is_written_twice, the_gate_true_decides_every_query, each_failing_duty_is_outstanding_alone, each_unsure_duty_is_referred_alone, each_absent_duty_key_is_asked_alone, every_duty_failed_lists_the_required_duties_in_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
