% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [decide_gdpr_representation_and_suspension/2, gdpr_representation_and_suspension_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_subject/1, gdpr_representation_and_suspension_profile_for/2, gdpr_representation_and_suspension_assess/2]).

subject_classifies(Subject) :-
    gdpr_representation_and_suspension_subject(Subject),
    gdpr_representation_and_suspension_assess(Subject, _Verdict).

answers_once(Subject) :-
    gdpr_representation_and_suspension_subject(Subject),
    findall(Verdict, gdpr_representation_and_suspension_assess(Subject, Verdict), [_]).

action_atom(lodge_complaint_under_article_77).
action_atom(exercise_rights_under_article_78).
action_atom(exercise_right_under_article_79).
action_atom(receive_compensation_under_article_82).

fixture_request(Profile, mandated_representation(Profile, Action)) :-
    action_atom(Action).
fixture_request(Profile, representation_without_mandate(Profile, Action)) :-
    action_atom(Action).
fixture_request(Profile, court_contact_duty(Profile)).
fixture_request(Profile, court_suspension_option(Profile)).
fixture_request(Profile, court_declining_jurisdiction_option(Profile)).

request_citation(mandated_representation(_, _), cite(eu_reg_2016_679_art_80_1)).
request_citation(representation_without_mandate(_, _), cite(eu_reg_2016_679_art_80_2)).
request_citation(court_contact_duty(_), cite(eu_reg_2016_679_art_81_1)).
request_citation(court_suspension_option(_), cite(eu_reg_2016_679_art_81_2)).
request_citation(court_declining_jurisdiction_option(_), cite(eu_reg_2016_679_art_81_3)).

status_compound(indeterminate([_])).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems([_|_])).

well_shaped(Request - gdpr_representation_and_suspension_verdict(Status, Citations)) :-
    gdpr_representation_and_suspension_status_values(StatusValues),
    memberd_t(Status, StatusValues, IsFinal),
    request_citation(Request, Citation),
    citations_for(IsFinal, Status, Citation, Citations).

citations_for(true, _, Citation, [Citation]).
citations_for(false, Status, _, []) :-
    status_compound(Status).

answer_count(Count) :-
    gdpr_representation_and_suspension_subject(Subject),
    gdpr_representation_and_suspension_profile_for(Subject, Profile),
    fixture_request(Profile, Request),
    findall(Verdict, decide_gdpr_representation_and_suspension(Request, Verdict), Verdicts),
    length(Verdicts, Count).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_representation_and_suspension_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_answers_exactly_once) :-
    findall(Subject, gdpr_representation_and_suspension_subject(Subject), Subjects),
    findall(Subject, answers_once(Subject), OnceSubjects),
    length(Subjects, SubjectCount),
    length(OnceSubjects, SubjectCount).
test(every_query_answers_once_on_every_fixture_profile) :-
    findall(Count, answer_count(Count), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(every_answer_is_well_shaped_and_cited) :-
    findall(Request - Verdict, (gdpr_representation_and_suspension_subject(Subject), gdpr_representation_and_suspension_profile_for(Subject, Profile), fixture_request(Profile, Request), decide_gdpr_representation_and_suspension(Request, Verdict)), Answers),
    Answers = [_|_],
    maplist(well_shaped, Answers).
test(an_unread_key_does_not_change_the_contact_duty) :-
    gdpr_representation_and_suspension_profile_for(contact_information_only, Profile),
    append(Profile, [attribute(other_proceedings_pending_in_court_of_another_member_state, false), attribute(court_is_court_first_seized, true)], Extended),
    decide_gdpr_representation_and_suspension(court_contact_duty(Extended), gdpr_representation_and_suspension_verdict(contact_duty_applies, [cite(eu_reg_2016_679_art_81_1)])).
test(an_unread_key_does_not_change_the_suspension_option) :-
    gdpr_representation_and_suspension_profile_for(suspension_later_court, Profile),
    append(Profile, [attribute(party_applied_for_court_to_decline_jurisdiction, false), attribute(other_proceedings_pending_at_first_instance, false), attribute(court_has_information_on_proceedings_pending_in_another_member_state, false)], Extended),
    decide_gdpr_representation_and_suspension(court_suspension_option(Extended), gdpr_representation_and_suspension_verdict(may_suspend_proceedings, [cite(eu_reg_2016_679_art_81_2)])).
test(competence_is_not_read_when_declining) :-
    gdpr_representation_and_suspension_assess(declining_full_competence_not_read, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, [cite(eu_reg_2016_679_art_81_3)])).
test(unread_keys_do_not_change_the_mandated_answer) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile),
    append(Profile, [attribute(body_considers_data_subject_rights_infringed_by_processing, false), attribute(member_state_law_provides_for_mandated_compensation_claims, attested(false, attestation(host, moment, reason, none))), attribute(member_state_law_provides_for_the_action_without_mandate, attested(false, attestation(host, moment, reason, none)))], Extended),
    decide_gdpr_representation_and_suspension(mandated_representation(Extended, lodge_complaint_under_article_77), gdpr_representation_and_suspension_verdict(may_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])).
test(the_mandate_is_not_read_without_a_mandate) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_complaint_full, Profile),
    append(Profile, [attribute(data_subject_mandated_the_body, false), attribute(member_state_law_provides_for_mandated_compensation_claims, attested(false, attestation(host, moment, reason, none)))], Extended),
    decide_gdpr_representation_and_suspension(representation_without_mandate(Extended, lodge_complaint_under_article_77), gdpr_representation_and_suspension_verdict(may_act_without_mandate, [cite(eu_reg_2016_679_art_80_2)])).
test(absent_is_not_false) :-
    Known = [attribute(court_is_competent_court, true), attribute(court_has_information_on_proceedings_pending_in_another_member_state, true), attribute(other_proceedings_concern_same_subject_matter, true)],
    decide_gdpr_representation_and_suspension(court_contact_duty(Known), gdpr_representation_and_suspension_verdict(indeterminate([other_proceedings_concern_same_controller_or_processor]), [])),
    append(Known, [attribute(other_proceedings_concern_same_controller_or_processor, false)], Refused),
    decide_gdpr_representation_and_suspension(court_contact_duty(Refused), gdpr_representation_and_suspension_verdict(contact_duty_does_not_apply, [cite(eu_reg_2016_679_art_81_1)])).
test(a_settled_refusal_ignores_absent_and_unsure_keys) :-
    decide_gdpr_representation_and_suspension(mandated_representation([attribute(body_statutory_objectives_in_public_interest, unsure), attribute(data_subject_mandated_the_body, false)], exercise_rights_under_article_78), gdpr_representation_and_suspension_verdict(may_not_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_answers_exactly_once, every_query_answers_once_on_every_fixture_profile, every_answer_is_well_shaped_and_cited, an_unread_key_does_not_change_the_contact_duty, an_unread_key_does_not_change_the_suspension_option, competence_is_not_read_when_declining, unread_keys_do_not_change_the_mandated_answer, the_mandate_is_not_read_without_a_mandate, absent_is_not_false, a_settled_refusal_ignores_absent_and_unsure_keys]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
