% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [decide_gdpr_corrective_powers_named/2, gdpr_corrective_powers_named_status/2, gdpr_corrective_powers_named_checklist/2, gdpr_corrective_powers_named_decision_resolvable/1, gdpr_corrective_powers_named_status_values/1, corrective_powers_named/3, corrective_power_named/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_citations, [implements/1]).

gdpr_corrective_powers_named_status_values([powers_named, indeterminate, needs_legal_review, input_problems]).

corrective_point(warning, single_key, [intended_processing_likely_to_infringe], [controller, processor], cite(eu_reg_2016_679_art_58_2_a)).
corrective_point(reprimand, single_key, [processing_has_infringed], [controller, processor], cite(eu_reg_2016_679_art_58_2_b)).
corrective_point(order_to_comply_with_data_subject_requests, single_key, [data_subject_request_to_exercise_rights_made], [controller, processor], cite(eu_reg_2016_679_art_58_2_c)).
corrective_point(order_to_bring_processing_into_compliance, single_key, [processing_not_in_compliance], [controller, processor], cite(eu_reg_2016_679_art_58_2_d)).
corrective_point(order_to_communicate_personal_data_breach, single_key, [personal_data_breach_occurred], [controller], cite(eu_reg_2016_679_art_58_2_e)).
corrective_point(limitation_or_ban_on_processing, any_of, [intended_processing_likely_to_infringe, processing_has_infringed, processing_not_in_compliance], [], cite(eu_reg_2016_679_art_58_2_f)).
corrective_point(order_of_rectification_erasure_or_restriction, single_key, [rectification_erasure_or_restriction_ground_met], [], cite(eu_reg_2016_679_art_58_2_g)).
corrective_point(withdrawal_or_refusal_of_certification, all_of, [certification_issued_or_applied_for, certification_requirements_not_met], [certification_body], cite(eu_reg_2016_679_art_58_2_h)).
corrective_point(administrative_fine, single_key, [processing_has_infringed], [], cite(eu_reg_2016_679_art_58_2_i)).
corrective_point(suspension_of_data_flows, single_key, [data_flows_to_third_country_or_international_organisation], [], cite(eu_reg_2016_679_art_58_2_j)).

referral_citation(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)).
referral_citation(processing_has_infringed, cite(eu_reg_2016_679_art_58_2_b)).
referral_citation(processing_not_in_compliance, cite(eu_reg_2016_679_art_58_2_d)).
referral_citation(rectification_erasure_or_restriction_ground_met, cite(eu_reg_2016_679_art_58_2_g)).
referral_citation(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)).

contract_keys([intended_processing_likely_to_infringe, processing_has_infringed, data_subject_request_to_exercise_rights_made, processing_not_in_compliance, personal_data_breach_occurred, rectification_erasure_or_restriction_ground_met, certification_issued_or_applied_for, certification_requirements_not_met, data_flows_to_third_country_or_international_organisation]).

corrective_measures(Measures) :-
    findall(Measure, corrective_point(Measure, _, _, _, _), Measures).

point_citations(Citations) :-
    findall(Citation, corrective_point(_, _, _, _, Citation), Citations).

key_state(Profile, ProfileKey, not_stated) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

key_states(_, [], []).
key_states(Profile, [ProfileKey|ProfileKeys], [ProfileKey - KeyState|KeyStates]) :-
    key_state(Profile, ProfileKey, KeyState),
    key_states(Profile, ProfileKeys, KeyStates).

first_key_with(KeyState, [ProfileKey - KeyState|_], ProfileKey).
first_key_with(KeyState, [_ - OtherState|KeyStates], ProfileKey) :-
    dif(OtherState, KeyState),
    first_key_with(KeyState, KeyStates, ProfileKey).

relied_on_pairs(_, [], []).
relied_on_pairs(Profile, [ProfileKey|ProfileKeys], Pairs) :-
    key_state(Profile, ProfileKey, KeyState),
    relied_on_pairs(Profile, ProfileKeys, LaterPairs),
    add_pair(KeyState, ProfileKey, LaterPairs, Pairs).

add_pair(not_stated, _, Pairs, Pairs).
add_pair(true, ProfileKey, Pairs, [ProfileKey - true|Pairs]).
add_pair(false, ProfileKey, Pairs, [ProfileKey - false|Pairs]).
add_pair(unsure, ProfileKey, Pairs, [ProfileKey - unsure|Pairs]).

point_status(Profile, Measure, PointStatus) :-
    implements(eu_reg_2016_679_art_58_2),
    corrective_point(Measure, Combination, ProfileKeys, _, _),
    key_states(Profile, ProfileKeys, KeyStates),
    combined_status(Combination, KeyStates, PointStatus).

combined_status(single_key, [ProfileKey - KeyState], PointStatus) :-
    implements(eu_reg_2016_679_art_58_2),
    single_key_status(KeyState, ProfileKey, PointStatus).
combined_status(any_of, KeyStates, PointStatus) :-
    implements(eu_reg_2016_679_art_58_2_f),
    pairs_values(KeyStates, States),
    memberd_t(true, States, HasTrue),
    any_of_status(HasTrue, KeyStates, States, PointStatus).
combined_status(all_of, KeyStates, PointStatus) :-
    implements(eu_reg_2016_679_art_58_2_h),
    pairs_values(KeyStates, States),
    memberd_t(false, States, HasFalse),
    all_of_status(HasFalse, KeyStates, States, PointStatus).

single_key_status(true, _, named).
single_key_status(false, _, not_named).
single_key_status(not_stated, ProfileKey, open_by_absence(ProfileKey)).
single_key_status(unsure, ProfileKey, open_by_judgement(ProfileKey)).

any_of_status(true, _, _, named).
any_of_status(false, KeyStates, States, PointStatus) :-
    unsettled_status(KeyStates, States, not_named, PointStatus).

all_of_status(true, _, _, not_named).
all_of_status(false, KeyStates, States, PointStatus) :-
    unsettled_status(KeyStates, States, named, PointStatus).

unsettled_status(KeyStates, States, Settled, PointStatus) :-
    memberd_t(not_stated, States, HasAbsent),
    unsettled_after_absence(HasAbsent, KeyStates, States, Settled, PointStatus).

unsettled_after_absence(true, KeyStates, _, _, open_by_absence(ProfileKey)) :-
    first_key_with(not_stated, KeyStates, ProfileKey).
unsettled_after_absence(false, KeyStates, States, Settled, PointStatus) :-
    memberd_t(unsure, States, HasUnsure),
    unsettled_after_judgement(HasUnsure, KeyStates, Settled, PointStatus).

unsettled_after_judgement(true, KeyStates, _, open_by_judgement(ProfileKey)) :-
    first_key_with(unsure, KeyStates, ProfileKey).
unsettled_after_judgement(false, _, Settled, Settled).

measure_problems(Measure, Problems) :-
    measure_t(Measure, IsMeasure),
    measure_problem(IsMeasure, Problems).

measure_t(Measure, false) :-
    var(Measure).
measure_t(Measure, IsMeasure) :-
    nonvar(Measure),
    corrective_measures(Measures),
    memberd_t(Measure, Measures, IsMeasure).

measure_problem(true, []).
measure_problem(false, [wrong_type(measure)]).

corrective_power_named(Profile, Measure, Result, Citations) :-
    gdpr_corrective_powers_named_input_problems(Profile, ProfileProblems),
    measure_problems(Measure, MeasureProblems),
    append(ProfileProblems, MeasureProblems, Problems),
    power_named_answer(Problems, Profile, Measure, Result, Citations).

power_named_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
power_named_answer([], Profile, Measure, Result, Citations) :-
    point_status(Profile, Measure, PointStatus),
    single_answer(PointStatus, Profile, Measure, Result, Citations).

single_answer(named, _, Measure, named(Addressees, authority_discretion), [cite(eu_reg_2016_679_art_58_2), PointCitation]) :-
    implements(eu_reg_2016_679_art_58_2),
    corrective_point(Measure, _, _, Addressees, PointCitation).
single_answer(not_named, _, Measure, not_named, [cite(eu_reg_2016_679_art_58_2), PointCitation]) :-
    implements(eu_reg_2016_679_art_58_2),
    corrective_point(Measure, _, _, _, PointCitation).
single_answer(open_by_absence(ProfileKey), _, _, indeterminate([ProfileKey]), []).
single_answer(open_by_judgement(ProfileKey), Profile, Measure, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    referral_citation(ProfileKey, Citation),
    corrective_point(Measure, _, ProfileKeys, _, _),
    relied_on_pairs(Profile, ProfileKeys, Pairs).

corrective_powers_named(Profile, Result, Citations) :-
    gdpr_corrective_powers_named_input_problems(Profile, Problems),
    powers_list_answer(Problems, Profile, Result, Citations).

powers_list_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
powers_list_answer([], Profile, Result, Citations) :-
    corrective_measures(Measures),
    maplist(point_status(Profile), Measures, PointStatuses),
    maplist(status_kind, PointStatuses, StatusKinds),
    memberd_t(by_absence, StatusKinds, HasAbsence),
    list_after_absence(HasAbsence, Profile, Measures, PointStatuses, StatusKinds, Result, Citations).

status_kind(named, settled).
status_kind(not_named, settled).
status_kind(open_by_absence(_), by_absence).
status_kind(open_by_judgement(_), by_judgement).

status_key(open_by_absence(ProfileKey), ProfileKey).
status_key(open_by_judgement(ProfileKey), ProfileKey).

first_open(StatusKind, [PointStatus|_], ProfileKey) :-
    status_kind(PointStatus, StatusKind),
    status_key(PointStatus, ProfileKey).
first_open(StatusKind, [PointStatus|PointStatuses], ProfileKey) :-
    status_kind(PointStatus, OtherKind),
    dif(OtherKind, StatusKind),
    first_open(StatusKind, PointStatuses, ProfileKey).

list_after_absence(true, _, _, PointStatuses, _, indeterminate([ProfileKey]), []) :-
    first_open(by_absence, PointStatuses, ProfileKey).
list_after_absence(false, Profile, Measures, PointStatuses, StatusKinds, Result, Citations) :-
    memberd_t(by_judgement, StatusKinds, HasJudgement),
    list_after_judgement(HasJudgement, Profile, Measures, PointStatuses, Result, Citations).

list_after_judgement(true, Profile, _, PointStatuses, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    first_open(by_judgement, PointStatuses, ProfileKey),
    referral_citation(ProfileKey, Citation),
    contract_keys(ContractKeys),
    relied_on_pairs(Profile, ContractKeys, Pairs).
list_after_judgement(false, _, Measures, PointStatuses, powers_named(Powers, authority_discretion), [cite(eu_reg_2016_679_art_58_2)|PointCitations]) :-
    implements(eu_reg_2016_679_art_58_2),
    named_powers(Measures, PointStatuses, Powers),
    point_citations(PointCitations).

named_powers([], [], []).
named_powers([Measure|Measures], [named|PointStatuses], [power(Measure, Addressees)|Powers]) :-
    implements(eu_reg_2016_679_art_58_2),
    corrective_point(Measure, _, _, Addressees, _),
    named_powers(Measures, PointStatuses, Powers).
named_powers([_|Measures], [not_named|PointStatuses], Powers) :-
    named_powers(Measures, PointStatuses, Powers).

decide_gdpr_corrective_powers_named(Profile, gdpr_corrective_powers_named_verdict(Status, Citations)) :-
    corrective_powers_named(Profile, Status, Citations).

gdpr_corrective_powers_named_status(Profile, Status) :-
    decide_gdpr_corrective_powers_named(Profile, gdpr_corrective_powers_named_verdict(Status, _Citations)).

gdpr_corrective_powers_named_checklist(Profile, Items) :-
    gdpr_corrective_powers_named_input_problems(Profile, Problems),
    checklist_items(Problems, Profile, Items).

checklist_items([Problem|Problems], _, [item(input_check, input_problems([Problem|Problems]), cite(eu_reg_2016_679_art_58_2))]).
checklist_items([], Profile, Items) :-
    corrective_measures(Measures),
    maplist(point_item(Profile), Measures, Items).

point_item(Profile, Measure, item(Measure, PointStatus, Citation)) :-
    point_status(Profile, Measure, PointStatus),
    corrective_point(Measure, _, _, _, Citation).

gdpr_corrective_powers_named_decision_resolvable(Profile) :-
    decide_gdpr_corrective_powers_named(Profile, _Verdict).

every_key_false([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, false), attribute(data_subject_request_to_exercise_rights_made, false), attribute(processing_not_in_compliance, false), attribute(personal_data_breach_occurred, false), attribute(rectification_erasure_or_restriction_ground_met, false), attribute(certification_issued_or_applied_for, false), attribute(certification_requirements_not_met, false), attribute(data_flows_to_third_country_or_international_organisation, false)]).

infringement_only([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, true), attribute(data_subject_request_to_exercise_rights_made, false), attribute(processing_not_in_compliance, false), attribute(personal_data_breach_occurred, false), attribute(rectification_erasure_or_restriction_ground_met, false), attribute(certification_issued_or_applied_for, false), attribute(data_flows_to_third_country_or_international_organisation, false)]).

intended_unsure([attribute(intended_processing_likely_to_infringe, unsure), attribute(processing_has_infringed, false), attribute(data_subject_request_to_exercise_rights_made, false), attribute(processing_not_in_compliance, false), attribute(personal_data_breach_occurred, false), attribute(rectification_erasure_or_restriction_ground_met, false), attribute(certification_issued_or_applied_for, false), attribute(data_flows_to_third_country_or_international_organisation, false)]).

test(every_key_false_names_no_power) :-
    every_key_false(Profile),
    corrective_powers_named(Profile, Result, Citations),
    Result == powers_named([], authority_discretion),
    length(Citations, 11).
test(an_infringement_names_reprimand_limitation_and_fine) :-
    infringement_only(Profile),
    findall(Result, corrective_powers_named(Profile, Result, _), Results),
    Results == [powers_named([power(reprimand, [controller, processor]), power(limitation_or_ban_on_processing, []), power(administrative_fine, [])], authority_discretion)].
test(the_list_cites_the_chapeau_and_ten_points) :-
    infringement_only(Profile),
    corrective_powers_named(Profile, _, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a), cite(eu_reg_2016_679_art_58_2_b), cite(eu_reg_2016_679_art_58_2_c), cite(eu_reg_2016_679_art_58_2_d), cite(eu_reg_2016_679_art_58_2_e), cite(eu_reg_2016_679_art_58_2_f), cite(eu_reg_2016_679_art_58_2_g), cite(eu_reg_2016_679_art_58_2_h), cite(eu_reg_2016_679_art_58_2_i), cite(eu_reg_2016_679_art_58_2_j)], Expected),
    Sorted == Expected.
test(an_empty_profile_asks_for_the_first_key) :-
    findall(Result - Citations, corrective_powers_named([], Result, Citations), Answers),
    Answers == [indeterminate([intended_processing_likely_to_infringe]) - []].
test(an_unsure_judgement_goes_to_a_lawyer) :-
    intended_unsure(Profile),
    findall(Result - Citations, corrective_powers_named(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on([intended_processing_likely_to_infringe - unsure, processing_has_infringed - false, data_subject_request_to_exercise_rights_made - false, processing_not_in_compliance - false, personal_data_breach_occurred - false, rectification_erasure_or_restriction_ground_met - false, certification_issued_or_applied_for - false, data_flows_to_third_country_or_international_organisation - false])]) - []].
test(a_missing_key_comes_before_an_unsure_one) :-
    corrective_powers_named([attribute(intended_processing_likely_to_infringe, unsure), attribute(processing_has_infringed, false), attribute(data_subject_request_to_exercise_rights_made, false), attribute(processing_not_in_compliance, false), attribute(personal_data_breach_occurred, false), attribute(rectification_erasure_or_restriction_ground_met, false), attribute(certification_issued_or_applied_for, false)], Result, []),
    Result == indeterminate([data_flows_to_third_country_or_international_organisation]).
test(certification_keys_both_absent_name_the_first) :-
    corrective_powers_named([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, false), attribute(data_subject_request_to_exercise_rights_made, false), attribute(processing_not_in_compliance, false), attribute(personal_data_breach_occurred, false), attribute(rectification_erasure_or_restriction_ground_met, false), attribute(data_flows_to_third_country_or_international_organisation, false)], Result, _),
    Result == indeterminate([certification_issued_or_applied_for]).
test(a_bad_profile_gets_only_its_problems) :-
    findall(Result - Citations, corrective_powers_named([attribute(stranger, true)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(stranger)]) - []].
test(a_likely_infringement_names_a_warning) :-
    findall(Result - Citations, corrective_power_named([attribute(intended_processing_likely_to_infringe, true)], warning, Result, Citations), Answers),
    Answers == [named([controller, processor], authority_discretion) - [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a)]].
test(no_likely_infringement_names_no_warning) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false)], warning, Result, Citations),
    Result == not_named,
    Citations == [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a)].
test(a_key_the_point_does_not_read_does_not_matter) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, true), attribute(personal_data_breach_occurred, true)], warning, Result, _),
    Result == named([controller, processor], authority_discretion).
test(a_breach_order_addresses_the_controller_only) :-
    corrective_power_named([attribute(personal_data_breach_occurred, true)], order_to_communicate_personal_data_breach, Result, _),
    Result == named([controller], authority_discretion).
test(one_true_key_names_the_limitation_whatever_the_others) :-
    corrective_power_named([attribute(processing_not_in_compliance, true)], limitation_or_ban_on_processing, Result, _),
    Result == named([], authority_discretion).
test(the_limitation_asks_for_its_first_absent_key) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, unsure), attribute(processing_not_in_compliance, false)], limitation_or_ban_on_processing, Result, Citations),
    Result == indeterminate([processing_has_infringed]),
    Citations == [].
test(the_limitation_refers_its_first_unsure_key) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, unsure), attribute(processing_not_in_compliance, unsure)], limitation_or_ban_on_processing, Result, []),
    Result == needs_legal_review(open_textured(processing_has_infringed, cite(eu_reg_2016_679_art_58_2_b)), [inputs_relied_on([intended_processing_likely_to_infringe - false, processing_has_infringed - unsure, processing_not_in_compliance - unsure])]).
test(three_false_keys_do_not_name_the_limitation) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, false), attribute(processing_not_in_compliance, false)], limitation_or_ban_on_processing, Result, _),
    Result == not_named.
test(a_false_requirement_key_settles_the_certification) :-
    corrective_power_named([attribute(certification_requirements_not_met, false)], withdrawal_or_refusal_of_certification, Result, Citations),
    Result == not_named,
    Citations == [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_h)].
test(an_absent_certification_is_asked_before_an_unsure_requirement) :-
    corrective_power_named([attribute(certification_requirements_not_met, unsure)], withdrawal_or_refusal_of_certification, Result, _),
    Result == indeterminate([certification_issued_or_applied_for]).
test(an_unsure_requirement_of_an_issued_certification_is_referred) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, true), attribute(certification_requirements_not_met, unsure)], withdrawal_or_refusal_of_certification, Result, []),
    Result == needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on([certification_issued_or_applied_for - true, certification_requirements_not_met - unsure])]).
test(a_failed_certification_names_the_certification_body) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, true), attribute(certification_requirements_not_met, true)], withdrawal_or_refusal_of_certification, Result, _),
    Result == named([certification_body], authority_discretion).
test(an_unknown_measure_is_wrong_type) :-
    findall(Result - Citations, corrective_power_named([], caution, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(measure)]) - []].
test(an_unbound_measure_is_never_enumerated) :-
    findall(Result, corrective_power_named([], _, Result, _), Results),
    Results == [input_problems([wrong_type(measure)])].
test(the_measure_problem_comes_after_the_profile_problems) :-
    corrective_power_named([attribute(processing_has_infringed, maybe)], caution, Result, []),
    Result == input_problems([wrong_type(processing_has_infringed), wrong_type(measure)]).
test(the_facade_verdict_carries_the_list_answer) :-
    infringement_only(Profile),
    gdpr_corrective_powers_named_status(Profile, Status),
    Status = powers_named(Powers, authority_discretion),
    length(Powers, 3).
test(the_checklist_has_one_cited_row_per_point) :-
    every_key_false(Profile),
    gdpr_corrective_powers_named_checklist(Profile, Items),
    length(Items, 10),
    member(item(withdrawal_or_refusal_of_certification, not_named, cite(eu_reg_2016_679_art_58_2_h)), Items).
test(the_checklist_of_a_bad_profile_is_the_input_row) :-
    gdpr_corrective_powers_named_checklist(_, Items),
    Items == [item(input_check, input_problems([wrong_type(profile)]), cite(eu_reg_2016_679_art_58_2))].

test(every_key_false_is_not_indeterminate, fail) :-
    every_key_false(Profile),
    corrective_powers_named(Profile, indeterminate(_), _).
test(an_unknown_measure_is_not_named, fail) :-
    corrective_power_named([], caution, not_named, _).
