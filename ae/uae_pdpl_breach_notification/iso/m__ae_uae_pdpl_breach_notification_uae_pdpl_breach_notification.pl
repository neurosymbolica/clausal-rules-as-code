% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3, decide_uae_pdpl_breach_notification/2, uae_pdpl_breach_notification_status/2, uae_pdpl_breach_notification_checklist/2, uae_pdpl_breach_notification_decision_resolvable/1, uae_pdpl_breach_notification_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3]).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_citations, [implements/1]).

uae_pdpl_breach_notification_status_values([notification_required, no_notification_required, indeterminate, needs_legal_review, input_problems]).

notice_row(processor_notifies_controller, cite(uae_pdpl_art_9_3)).
notice_row(controller_notifies_bureau, cite(uae_pdpl_art_9_1)).
notice_row(controller_notifies_data_subject, cite(uae_pdpl_art_9_2)).

notice_item(item_a_nature_of_breach, cite(uae_pdpl_art_9_1_a)).
notice_item(item_b_data_protection_officer_details, cite(uae_pdpl_art_9_1_b)).
notice_item(item_c_effects_of_breach, cite(uae_pdpl_art_9_1_c)).
notice_item(item_d_corrective_measures, cite(uae_pdpl_art_9_1_d)).
notice_item(item_e_documents_of_violation_and_corrective_actions, cite(uae_pdpl_art_9_1_e)).
notice_item(item_f_other_bureau_requirements, cite(uae_pdpl_art_9_1_f)).

notice_item_order([item_a_nature_of_breach, item_b_data_protection_officer_details, item_c_effects_of_breach, item_d_corrective_measures, item_e_documents_of_violation_and_corrective_actions, item_f_other_bureau_requirements]).

key_value(Profile, Key, Value) :-
    findall(Given, profile_get(Profile, Key, Given), Values),
    values_value(Values, Value).

values_value([], absent).
values_value([Value], Value).

present_pairs([], []).
present_pairs([_ - absent|Rest], Pairs) :-
    present_pairs(Rest, Pairs).
present_pairs([Key - Value|Rest], [Key - Value|Pairs]) :-
    dif(Value, absent),
    present_pairs(Rest, Pairs).

pdpl_breach_notifications_due(Profile, Result, Citations) :-
    uae_pdpl_breach_notification_input_problems(Profile, Problems),
    notifications_answer(Problems, Profile, Result, Citations).

notifications_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
notifications_answer([], Profile, Result, Citations) :-
    implements(uae_pdpl_art_1),
    implements(uae_pdpl_art_9),
    implements(uae_pdpl_art_31),
    key_value(Profile, actor_aware_of_breach, Aware),
    key_value(Profile, breach_or_violation_of_personal_data, Breach),
    key_value(Profile, actor_role, Role),
    key_value(Profile, breach_would_prejudice_privacy_confidentiality_and_security_of_data, BureauPrejudice),
    key_value(Profile, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, SubjectPrejudice),
    notifications_step(Aware, Breach, Role, BureauPrejudice, SubjectPrejudice, Result, Citations).

notifications_step(false, _, _, _, _, none_required, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]) :-
    implements(uae_pdpl_art_9_1).
notifications_step(Aware, false, _, _, _, none_required, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]) :-
    implements(uae_pdpl_art_1_data_breach),
    implements(uae_pdpl_art_1_personal_data),
    member(Aware, [absent, true]).
notifications_step(Aware, Breach, controller, false, false, none_required, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]) :-
    implements(uae_pdpl_art_9_1),
    member(Aware, [absent, true]),
    member(Breach, [absent, true, unsure]).
notifications_step(absent, Breach, Role, BureauPrejudice, SubjectPrejudice, indeterminate([actor_aware_of_breach]), []) :-
    implements(uae_pdpl_art_9_1),
    member(Breach, [absent, true, unsure]),
    not_settled_quiet(Role, BureauPrejudice, SubjectPrejudice).
notifications_step(true, absent, Role, BureauPrejudice, SubjectPrejudice, indeterminate([breach_or_violation_of_personal_data]), []) :-
    implements(uae_pdpl_art_1_data_breach),
    not_settled_quiet(Role, BureauPrejudice, SubjectPrejudice).
notifications_step(true, Breach, absent, _, _, indeterminate([actor_role]), []) :-
    implements(uae_pdpl_art_1_controller),
    member(Breach, [true, unsure]).
notifications_step(true, unsure, processor, BureauPrejudice, SubjectPrejudice, needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_1_data_breach),
    referral_pairs(true, unsure, processor, BureauPrejudice, SubjectPrejudice, Pairs).
notifications_step(true, true, processor, _, _, notices_due([processor_notifies_controller]), [cite(uae_pdpl_art_9_3)]) :-
    implements(uae_pdpl_art_9_3),
    implements(uae_pdpl_art_1_processor).
notifications_step(true, Breach, controller, absent, _, indeterminate([breach_would_prejudice_privacy_confidentiality_and_security_of_data]), []) :-
    implements(uae_pdpl_art_9_1),
    member(Breach, [true, unsure]).
notifications_step(true, Breach, controller, BureauPrejudice, absent, indeterminate([breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data]), []) :-
    implements(uae_pdpl_art_9_2),
    member(Breach, [true, unsure]),
    member(BureauPrejudice, [true, false, unsure]).
notifications_step(true, unsure, controller, BureauPrejudice, SubjectPrejudice, needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_1_data_breach),
    member(BureauPrejudice, [true, false, unsure]),
    member(SubjectPrejudice, [true, false, unsure]),
    not_both_false(BureauPrejudice, SubjectPrejudice),
    referral_pairs(true, unsure, controller, BureauPrejudice, SubjectPrejudice, Pairs).
notifications_step(true, true, controller, unsure, SubjectPrejudice, needs_legal_review(open_textured(breach_would_prejudice_privacy_confidentiality_and_security_of_data, cite(uae_pdpl_art_9_1)), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_9_1),
    member(SubjectPrejudice, [true, false, unsure]),
    referral_pairs(true, true, controller, unsure, SubjectPrejudice, Pairs).
notifications_step(true, true, controller, BureauPrejudice, unsure, needs_legal_review(open_textured(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, cite(uae_pdpl_art_9_2)), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_9_2),
    member(BureauPrejudice, [true, false]),
    referral_pairs(true, true, controller, BureauPrejudice, unsure, Pairs).
notifications_step(true, true, controller, BureauPrejudice, SubjectPrejudice, notices_due(Notices), Citations) :-
    implements(uae_pdpl_art_9_1),
    controller_notices(BureauPrejudice, SubjectPrejudice, Notices, Citations).

controller_notices(true, false, [controller_notifies_bureau], [cite(uae_pdpl_art_9_1)]) :-
    implements(uae_pdpl_art_9_1),
    implements(uae_pdpl_art_1_office),
    implements(uae_pdpl_art_9_4),
    implements(uae_pdpl_art_26),
    implements(uae_pdpl_art_28).
controller_notices(false, true, [controller_notifies_data_subject], [cite(uae_pdpl_art_9_2)]) :-
    implements(uae_pdpl_art_9_2),
    implements(uae_pdpl_art_1_data_subject),
    implements(uae_pdpl_art_28).
controller_notices(true, true, [controller_notifies_bureau, controller_notifies_data_subject], [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2)]) :-
    implements(uae_pdpl_art_9_1),
    implements(uae_pdpl_art_1_office),
    implements(uae_pdpl_art_1_data_subject),
    implements(uae_pdpl_art_9_4),
    implements(uae_pdpl_art_26),
    implements(uae_pdpl_art_28).

not_settled_quiet(absent, _, _) :-
    implements(uae_pdpl_art_9_1).
not_settled_quiet(processor, _, _) :-
    implements(uae_pdpl_art_9_3).
not_settled_quiet(controller, BureauPrejudice, SubjectPrejudice) :-
    implements(uae_pdpl_art_9_1),
    not_both_false(BureauPrejudice, SubjectPrejudice).

not_both_false(BureauPrejudice, _) :-
    implements(uae_pdpl_art_9_1),
    member(BureauPrejudice, [absent, true, unsure]).
not_both_false(false, SubjectPrejudice) :-
    implements(uae_pdpl_art_9_2),
    member(SubjectPrejudice, [absent, true, unsure]).

referral_pairs(Aware, Breach, Role, BureauPrejudice, SubjectPrejudice, Pairs) :-
    present_pairs([actor_aware_of_breach - Aware, breach_or_violation_of_personal_data - Breach, actor_role - Role, breach_would_prejudice_privacy_confidentiality_and_security_of_data - BureauPrejudice, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - SubjectPrejudice], Pairs).

pdpl_breach_notice_content(Profile, Result, Citations) :-
    uae_pdpl_breach_notification_input_problems(Profile, Problems),
    content_answer(Problems, Profile, Result, Citations).

content_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
content_answer([], Profile, Result, Citations) :-
    notice_item_order(Items),
    item_entries(Items, Profile, Entries),
    content_walk(Entries, Result, Citations).

item_entries([], _, []).
item_entries([Item|Items], Profile, [entry(Item, Citation, Status)|Entries]) :-
    notice_item(Item, Citation),
    item_status(Item, Profile, Status),
    item_entries(Items, Profile, Entries).

item_status(item_a_nature_of_breach, Profile, Status) :-
    implements(uae_pdpl_art_9_1_a),
    key_value(Profile, notice_describes_nature_form_causes_approximate_number_and_records, Value),
    stated_item_status(Value, notice_describes_nature_form_causes_approximate_number_and_records, Status).
item_status(item_b_data_protection_officer_details, Profile, Status) :-
    implements(uae_pdpl_art_9_1_b),
    key_value(Profile, data_protection_officer_appointed, Appointed),
    key_value(Profile, notice_gives_data_protection_officer_details, Details),
    officer_item_status(Appointed, Details, Status).
item_status(item_c_effects_of_breach, Profile, Status) :-
    implements(uae_pdpl_art_9_1_c),
    key_value(Profile, notice_gives_potential_and_expected_effects, Value),
    stated_item_status(Value, notice_gives_potential_and_expected_effects, Status).
item_status(item_d_corrective_measures, Profile, Status) :-
    implements(uae_pdpl_art_9_1_d),
    key_value(Profile, notice_gives_corrective_measures_taken_or_suggested, Value),
    stated_item_status(Value, notice_gives_corrective_measures_taken_or_suggested, Status).
item_status(item_e_documents_of_violation_and_corrective_actions, Profile, Status) :-
    implements(uae_pdpl_art_9_1_e),
    key_value(Profile, notice_attaches_documents_of_violation_and_corrective_actions, Value),
    stated_item_status(Value, notice_attaches_documents_of_violation_and_corrective_actions, Status).
item_status(item_f_other_bureau_requirements, Profile, Status) :-
    implements(uae_pdpl_art_9_1_f),
    key_value(Profile, notice_meets_other_bureau_requirements, Value),
    stated_item_status(Value, notice_meets_other_bureau_requirements, Status).

stated_item_status(true, _, met) :-
    implements(uae_pdpl_art_9_1).
stated_item_status(false, _, failing) :-
    implements(uae_pdpl_art_9_1).
stated_item_status(absent, Key, open(Key)) :-
    implements(uae_pdpl_art_9_1).

officer_item_status(false, _, met) :-
    implements(uae_pdpl_art_9_1_b).
officer_item_status(Appointed, true, met) :-
    implements(uae_pdpl_art_9_1_b),
    member(Appointed, [true, absent]).
officer_item_status(true, false, failing) :-
    implements(uae_pdpl_art_9_1_b).
officer_item_status(absent, Details, open(data_protection_officer_appointed)) :-
    implements(uae_pdpl_art_1_data_protection_officer),
    member(Details, [false, absent]).
officer_item_status(true, absent, open(notice_gives_data_protection_officer_details)) :-
    implements(uae_pdpl_art_9_1_b).

content_walk([], complete, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a), cite(uae_pdpl_art_9_1_b), cite(uae_pdpl_art_9_1_c), cite(uae_pdpl_art_9_1_d), cite(uae_pdpl_art_9_1_e), cite(uae_pdpl_art_9_1_f)]) :-
    implements(uae_pdpl_art_9_1).
content_walk([entry(_, _, met)|Entries], Result, Citations) :-
    content_walk(Entries, Result, Citations).
content_walk([entry(Item, Citation, failing)|_], missing_item(Item), [cite(uae_pdpl_art_9_1), Citation]) :-
    implements(uae_pdpl_art_9_1).
content_walk([entry(_, _, open(Key))|_], indeterminate([Key]), []) :-
    implements(uae_pdpl_art_9_1).

decide_uae_pdpl_breach_notification(Profile, uae_pdpl_breach_notification_verdict(Status, Citations)) :-
    pdpl_breach_notifications_due(Profile, Result, Citations),
    result_status(Result, Status).

result_status(none_required, no_notification_required).
result_status(notices_due(_), notification_required).
result_status(indeterminate(_), indeterminate).
result_status(needs_legal_review(_, _), needs_legal_review).
result_status(input_problems(_), input_problems).

uae_pdpl_breach_notification_status(Profile, Status) :-
    decide_uae_pdpl_breach_notification(Profile, uae_pdpl_breach_notification_verdict(Status, _Citations)).

uae_pdpl_breach_notification_checklist(Profile, Items) :-
    pdpl_breach_notifications_due(Profile, Result, _Citations),
    findall(item(Notice, Status, Citation), (notice_row(Notice, Citation), notice_row_status(Notice, Result, Status)), Items).

notice_row_status(Notice, notices_due(Notices), Status) :-
    memberd_t(Notice, Notices, Listed),
    listed_status(Listed, Status).
notice_row_status(_, none_required, unmet(not_due)).
notice_row_status(_, indeterminate(Keys), unknown(Keys)).
notice_row_status(_, needs_legal_review(open_textured(Key, _), _), unknown([Key])).
notice_row_status(_, input_problems(_), unknown([profile])).

listed_status(true, met).
listed_status(false, unmet(not_due)).

uae_pdpl_breach_notification_decision_resolvable(Profile) :-
    decide_uae_pdpl_breach_notification(Profile, _Verdict).

test(unaware_actor_needs_no_notice) :-
    findall(Result - Citations, pdpl_breach_notifications_due([attribute(actor_aware_of_breach, false), attribute(actor_role, controller)], Result, Citations), Answers),
    Answers == [none_required - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]].
test(no_breach_needs_no_notice) :-
    pdpl_breach_notifications_due([attribute(breach_or_violation_of_personal_data, false)], none_required, _).
test(controller_with_no_prejudice_settles_before_awareness) :-
    pdpl_breach_notifications_due([attribute(actor_role, controller), attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, false), attribute(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, false)], none_required, _).
test(empty_profile_asks_for_awareness) :-
    findall(Result - Citations, pdpl_breach_notifications_due([], Result, Citations), Answers),
    Answers == [indeterminate([actor_aware_of_breach]) - []].
test(aware_actor_asks_for_breach) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true)], indeterminate([breach_or_violation_of_personal_data]), []).
test(aware_breach_asks_for_role) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, unsure)], indeterminate([actor_role]), []).
test(processor_notifies_controller) :-
    findall(Result - Citations, pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, processor), attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, false)], Result, Citations), Answers),
    Answers == [notices_due([processor_notifies_controller]) - [cite(uae_pdpl_art_9_3)]].
test(processor_unsure_breach_lists_given_prejudice) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, unsure), attribute(actor_role, processor), attribute(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, true)], Result, Citations),
    Result == needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - processor, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - true])]),
    Citations == [].
test(controller_unsure_breach_asks_for_bureau_prejudice_first) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, unsure), attribute(actor_role, controller)], indeterminate([breach_would_prejudice_privacy_confidentiality_and_security_of_data]), []).
test(controller_asks_for_subject_prejudice) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, controller), attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, false)], indeterminate([breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data]), []).
test(controller_bureau_prejudice_unsure_is_referred) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, controller), attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, unsure), attribute(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, false)], needs_legal_review(open_textured(breach_would_prejudice_privacy_confidentiality_and_security_of_data, cite(uae_pdpl_art_9_1)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - true, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - unsure, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - false])]), []).
test(controller_notifies_both) :-
    findall(Result - Citations, pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, controller), attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, true), attribute(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, true)], Result, Citations), Answers),
    Answers == [notices_due([controller_notifies_bureau, controller_notifies_data_subject]) - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2)]].
test(controller_notifies_data_subject_only) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, controller), attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, false), attribute(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, true)], notices_due([controller_notifies_data_subject]), [cite(uae_pdpl_art_9_2)]).
test(unknown_key_is_an_input_problem) :-
    findall(Result - Citations, pdpl_breach_notifications_due([attribute(colour, blue)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(colour)]) - []].
test(unbound_profile_is_wrong_type) :-
    pdpl_breach_notice_content(_, input_problems([wrong_type(profile)]), []).
test(full_notice_is_complete) :-
    findall(Result, pdpl_breach_notice_content([attribute(notice_describes_nature_form_causes_approximate_number_and_records, true), attribute(data_protection_officer_appointed, false), attribute(notice_gives_potential_and_expected_effects, true), attribute(notice_gives_corrective_measures_taken_or_suggested, true), attribute(notice_attaches_documents_of_violation_and_corrective_actions, true), attribute(notice_meets_other_bureau_requirements, true)], Result, _), Results),
    Results == [complete].
test(first_missing_item_is_named) :-
    pdpl_breach_notice_content([attribute(notice_describes_nature_form_causes_approximate_number_and_records, true), attribute(data_protection_officer_appointed, true), attribute(notice_gives_data_protection_officer_details, false), attribute(notice_gives_potential_and_expected_effects, false)], missing_item(item_b_data_protection_officer_details), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_b)]).
test(open_officer_question_names_appointment) :-
    pdpl_breach_notice_content([attribute(notice_describes_nature_form_causes_approximate_number_and_records, true), attribute(notice_gives_data_protection_officer_details, false), attribute(notice_gives_potential_and_expected_effects, false)], indeterminate([data_protection_officer_appointed]), []).
test(open_item_a_is_named_first) :-
    pdpl_breach_notice_content([attribute(notice_gives_potential_and_expected_effects, false)], indeterminate([notice_describes_nature_form_causes_approximate_number_and_records]), []).
test(checklist_marks_due_notice) :-
    uae_pdpl_breach_notification_checklist([attribute(actor_aware_of_breach, true), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, processor)], Items),
    Items == [item(processor_notifies_controller, met, cite(uae_pdpl_art_9_3)), item(controller_notifies_bureau, unmet(not_due), cite(uae_pdpl_art_9_1)), item(controller_notifies_data_subject, unmet(not_due), cite(uae_pdpl_art_9_2))].
test(verdict_projects_status) :-
    uae_pdpl_breach_notification_status([attribute(actor_aware_of_breach, false)], no_notification_required).

test(unaware_actor_is_not_owed_a_notice, fail) :-
    pdpl_breach_notifications_due([attribute(actor_aware_of_breach, false), attribute(actor_role, controller)], notices_due(_), _).
test(failing_item_b_is_not_complete, fail) :-
    pdpl_breach_notice_content([attribute(notice_describes_nature_form_causes_approximate_number_and_records, true), attribute(data_protection_officer_appointed, true), attribute(notice_gives_data_protection_officer_details, false)], complete, _).
