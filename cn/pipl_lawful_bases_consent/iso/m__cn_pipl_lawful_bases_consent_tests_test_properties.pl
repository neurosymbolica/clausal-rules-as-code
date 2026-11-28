% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [decide_pipl_lawful_bases_consent/2, lawful_basis/4, consent_validity/4, withdrawal_method/4, refusal_of_service/3, notice_duty/3, sensitive_processing_conditions/3, separate_consent/4, sensitive_information_notice/3, guardian_consent/4, minor_processing_rules/3]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_subject/1, pipl_lawful_bases_consent_profile_for/2]).

item_atom(consent).
item_atom(contract_or_human_resources).
item_atom(statutory_duty_or_obligation).
item_atom(public_health_or_emergency_protection).
item_atom(public_interest_news_reporting).
item_atom(disclosed_information).
item_atom(other_law_or_administrative_regulation).

allowed_citation_keys([cn_pipl_art_13_p1, cn_pipl_art_13_p1_i1, cn_pipl_art_13_p1_i2, cn_pipl_art_13_p1_i3, cn_pipl_art_13_p1_i4, cn_pipl_art_13_p1_i5, cn_pipl_art_13_p1_i6, cn_pipl_art_13_p1_i7, cn_pipl_art_13_p2, cn_pipl_art_14_p1, cn_pipl_art_14_p2, cn_pipl_art_15_p1, cn_pipl_art_16_p1, cn_pipl_art_17_p1, cn_pipl_art_17_p1_i1, cn_pipl_art_17_p1_i2, cn_pipl_art_17_p1_i3, cn_pipl_art_17_p1_i4, cn_pipl_art_17_p2, cn_pipl_art_17_p3, cn_pipl_art_18_p1, cn_pipl_art_18_p2, cn_pipl_art_28_p1, cn_pipl_art_28_p2, cn_pipl_art_29_p1, cn_pipl_art_30_p1, cn_pipl_art_31_p1, cn_pipl_art_31_p2]).

subject_profile(Subject, Profile) :-
    pipl_lawful_bases_consent_subject(Subject),
    pipl_lawful_bases_consent_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_pipl_lawful_bases_consent(Profile, _Verdict).

subject_has_one_verdict(Subject) :-
    subject_profile(Subject, Profile),
    findall(Verdict, decide_pipl_lawful_bases_consent(Profile, Verdict), [_]).

single_item_answers(Profile, ReliedItem) :-
    findall(BasisResult - BasisCitations, lawful_basis(Profile, ReliedItem, BasisResult, BasisCitations), [_]),
    findall(ValidityResult - ValidityCitations, consent_validity(Profile, ReliedItem, ValidityResult, ValidityCitations), [_]),
    findall(WithdrawalResult - WithdrawalCitations, withdrawal_method(Profile, ReliedItem, WithdrawalResult, WithdrawalCitations), [_]),
    findall(SeparateResult - SeparateCitations, separate_consent(Profile, ReliedItem, SeparateResult, SeparateCitations), [_]),
    findall(GuardianResult - GuardianCitations, guardian_consent(Profile, ReliedItem, GuardianResult, GuardianCitations), [_]).

single_plain_answers(Profile) :-
    findall(RefusalResult - RefusalCitations, refusal_of_service(Profile, RefusalResult, RefusalCitations), [_]),
    findall(NoticeResult - NoticeCitations, notice_duty(Profile, NoticeResult, NoticeCitations), [_]),
    findall(ConditionsResult - ConditionsCitations, sensitive_processing_conditions(Profile, ConditionsResult, ConditionsCitations), [_]),
    findall(AddedResult - AddedCitations, sensitive_information_notice(Profile, AddedResult, AddedCitations), [_]),
    findall(MinorResult - MinorCitations, minor_processing_rules(Profile, MinorResult, MinorCitations), [_]).

any_answer(Profile, Result, Citations) :-
    item_atom(ReliedItem),
    lawful_basis(Profile, ReliedItem, Result, Citations).
any_answer(Profile, Result, Citations) :-
    item_atom(ReliedItem),
    consent_validity(Profile, ReliedItem, Result, Citations).
any_answer(Profile, Result, Citations) :-
    item_atom(ReliedItem),
    withdrawal_method(Profile, ReliedItem, Result, Citations).
any_answer(Profile, Result, Citations) :-
    item_atom(ReliedItem),
    separate_consent(Profile, ReliedItem, Result, Citations).
any_answer(Profile, Result, Citations) :-
    item_atom(ReliedItem),
    guardian_consent(Profile, ReliedItem, Result, Citations).
any_answer(Profile, Result, Citations) :-
    refusal_of_service(Profile, Result, Citations).
any_answer(Profile, Result, Citations) :-
    notice_duty(Profile, Result, Citations).
any_answer(Profile, Result, Citations) :-
    sensitive_processing_conditions(Profile, Result, Citations).
any_answer(Profile, Result, Citations) :-
    sensitive_information_notice(Profile, Result, Citations).
any_answer(Profile, Result, Citations) :-
    minor_processing_rules(Profile, Result, Citations).

citations_shape_ok(indeterminate(_), []).
citations_shape_ok(needs_legal_review(_, _), []).
citations_shape_ok(input_problems(_), []).
citations_shape_ok(pinned_text_not_applicable, []).
citations_shape_ok(Result, [_|_]) :-
    atom(Result),
    dif(Result, pinned_text_not_applicable).

test(totality_every_subject_classifies) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Subjects),
    findall(Subject, subject_has_one_verdict(Subject), SingleSubjects),
    SingleSubjects == Subjects.
test(determinism_every_item_query_yields_one_answer) :-
    findall(Subject - ReliedItem, (pipl_lawful_bases_consent_subject(Subject), item_atom(ReliedItem)), Pairs),
    findall(Subject - ReliedItem, (subject_profile(Subject, Profile), item_atom(ReliedItem), single_item_answers(Profile, ReliedItem)), SinglePairs),
    SinglePairs == Pairs.
test(determinism_every_plain_query_yields_one_answer) :-
    findall(Subject, pipl_lawful_bases_consent_subject(Subject), Subjects),
    findall(Subject, (subject_profile(Subject, Profile), single_plain_answers(Profile)), SingleSubjects),
    SingleSubjects == Subjects.
test(determinism_on_an_empty_profile) :-
    single_item_answers([], consent),
    single_plain_answers([]).
test(every_answer_follows_the_citation_shape_rule) :-
    findall(Result - Citations, (subject_profile(_, Profile), any_answer(Profile, Result, Citations)), Answers),
    findall(Result - Citations, (member(Result - Citations, Answers), citations_shape_ok(Result, Citations)), ShapedAnswers),
    ShapedAnswers == Answers.
test(every_citation_is_in_the_vocabulary) :-
    findall(CitationKey, (subject_profile(_, Profile), any_answer(Profile, _, Citations), member(cite(CitationKey), Citations)), CitationKeys),
    sort(CitationKeys, CitationKeySet),
    allowed_citation_keys(AllowedKeys),
    subtract(CitationKeySet, AllowedKeys, ExtraKeys),
    ExtraKeys == [].
test(the_facade_citations_are_in_the_vocabulary) :-
    findall(CitationKey, (subject_profile(_, Profile), decide_pipl_lawful_bases_consent(Profile, pipl_lawful_bases_consent_verdict(_, Citations)), member(cite(CitationKey), Citations)), CitationKeys),
    sort(CitationKeys, CitationKeySet),
    allowed_citation_keys(AllowedKeys),
    subtract(CitationKeySet, AllowedKeys, ExtraKeys),
    ExtraKeys == [].
test(consent_validity_does_not_read_consent_obtained) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, ConsentProfile),
    pipl_lawful_bases_consent_profile_for(consent_not_obtained, NoConsentProfile),
    findall(ReliedItem - Result - Citations, (item_atom(ReliedItem), consent_validity(ConsentProfile, ReliedItem, Result, Citations)), WithConsent),
    findall(ReliedItem - Result - Citations, (item_atom(ReliedItem), consent_validity(NoConsentProfile, ReliedItem, Result, Citations)), WithoutConsent),
    WithConsent == WithoutConsent.
test(guardian_consent_does_not_read_sensitivity) :-
    guardian_consent([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(guardian_consent_obtained, true)], consent, PlainResult, PlainCitations),
    guardian_consent([attribute(pinned_text_in_force_at_processing, true), attribute(individual_under_fourteen, true), attribute(guardian_consent_obtained, true), attribute(sensitive_personal_information, false)], consent, AddedResult, AddedCitations),
    PlainResult - PlainCitations == AddedResult - AddedCitations.
test(the_pinned_gate_settles_every_query) :-
    pipl_lawful_bases_consent_profile_for(pinned_text_not_in_force, Profile),
    findall(Result - Citations, any_answer(Profile, Result, Citations), Answers),
    sort(Answers, AnswerSet),
    AnswerSet == [pinned_text_not_applicable - []].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_every_item_query_yields_one_answer, determinism_every_plain_query_yields_one_answer, determinism_on_an_empty_profile, every_answer_follows_the_citation_shape_rule, every_citation_is_in_the_vocabulary, the_facade_citations_are_in_the_vocabulary, consent_validity_does_not_read_consent_obtained, guardian_consent_does_not_read_sensitivity, the_pinned_gate_settles_every_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
