% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [services_concerned_status/3, communication_confidentiality_status/3, article_15_1_restriction_status/3, decide_eprivacy_scope_confidentiality_restrictions/2, eprivacy_scope_confidentiality_restrictions_status/2, eprivacy_scope_confidentiality_restrictions_checklist/2, eprivacy_scope_confidentiality_restrictions_decision_resolvable/1, eprivacy_scope_confidentiality_restrictions_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_citations, [implements/1]).

eprivacy_scope_confidentiality_restrictions_status_values([prohibited, not_prohibited, not_applicable]).

confidentiality_act_kind_row(listening, cite(eu_dir_2002_58_art_5_1)).
confidentiality_act_kind_row(tapping, cite(eu_dir_2002_58_art_5_1)).
confidentiality_act_kind_row(recording, cite(eu_dir_2002_58_art_5_2)).
confidentiality_act_kind_row(other_storage, cite(eu_dir_2002_58_art_5_1)).
confidentiality_act_kind_row(other_interception_or_surveillance, cite(eu_dir_2002_58_art_5_1)).

restricted_provision_row(article_5, named, cite(eu_dir_2002_58_art_15_1)).
restricted_provision_row(article_6, named, cite(eu_dir_2002_58_art_15_1)).
restricted_provision_row(article_8_1_to_4, named, cite(eu_dir_2002_58_art_15_1)).
restricted_provision_row(article_9, named, cite(eu_dir_2002_58_art_15_1)).
restricted_provision_row(other_provision, not_named, cite(eu_dir_2002_58_art_15_1)).

restriction_objective_row(national_security, named, cite(eu_dir_2002_58_art_15_1)).
restriction_objective_row(defence, named, cite(eu_dir_2002_58_art_15_1)).
restriction_objective_row(public_security, named, cite(eu_dir_2002_58_art_15_1)).
restriction_objective_row(criminal_offences, named, cite(eu_dir_2002_58_art_15_1)).
restriction_objective_row(unauthorised_use_of_electronic_communication_system, named, cite(eu_dir_2002_58_art_15_1)).
restriction_objective_row(other_objective, not_named, cite(eu_dir_2002_58_art_15_1)).

result_citations(in_scope, [cite(eu_dir_2002_58_art_3)]).
result_citations(out_of_scope, [cite(eu_dir_2002_58_art_3)]).
result_citations(not_applicable, [cite(eu_dir_2002_58_art_5_1)]).
result_citations(prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
result_citations(not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
result_citations(restriction_within_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
result_citations(restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).

referral_citation(services_concerned, scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)).
referral_citation(services_concerned, scope_in_connection_with_publicly_available_electronic_communications_service, cite(eu_dir_2002_58_art_3)).
referral_citation(services_concerned, scope_in_public_communications_network, cite(eu_dir_2002_58_art_3)).
referral_citation(communication_confidentiality, confidentiality_communication_over_public_network_and_service, cite(eu_dir_2002_58_art_5_1)).
referral_citation(communication_confidentiality, confidentiality_act_by_user_concerned, cite(eu_dir_2002_58_art_5_1)).
referral_citation(communication_confidentiality, confidentiality_measure_within_article_15_1, cite(eu_dir_2002_58_art_15_1)).
referral_citation(communication_confidentiality, confidentiality_technical_storage_necessary_for_conveyance, cite(eu_dir_2002_58_art_5_1)).
referral_citation(communication_confidentiality, recording_legally_authorised, cite(eu_dir_2002_58_art_5_2)).
referral_citation(communication_confidentiality, recording_in_lawful_business_practice_for_evidence, cite(eu_dir_2002_58_art_5_2)).
referral_citation(article_15_1_restriction, restriction_necessary_appropriate_proportionate_in_democratic_society, cite(eu_dir_2002_58_art_15_1)).
referral_citation(article_15_1_restriction, restriction_in_accordance_with_general_principles_of_community_law, cite(eu_dir_2002_58_art_15_1)).
referral_citation(article_15_1_restriction, retention_for_limited_period_justified_on_these_grounds, cite(eu_dir_2002_58_art_15_1)).

query_key(services_concerned, scope_processing_of_personal_data, judgement).
query_key(services_concerned, scope_in_connection_with_publicly_available_electronic_communications_service, judgement).
query_key(services_concerned, scope_in_public_communications_network, judgement).
query_key(services_concerned, scope_network_in_the_community, boolean).
query_key(communication_confidentiality, confidentiality_communication_over_public_network_and_service, judgement).
query_key(communication_confidentiality, confidentiality_act_by_user_concerned, judgement).
query_key(communication_confidentiality, confidentiality_consent_of_all_users_concerned, boolean).
query_key(communication_confidentiality, confidentiality_authorised_by_national_legislative_measure, boolean).
query_key(communication_confidentiality, confidentiality_measure_within_article_15_1, judgement).
query_key(communication_confidentiality, confidentiality_act_kind, confidentiality_act_kind).
query_key(communication_confidentiality, confidentiality_technical_storage_necessary_for_conveyance, judgement).
query_key(communication_confidentiality, recording_legally_authorised, judgement).
query_key(communication_confidentiality, recording_in_lawful_business_practice_for_evidence, judgement).
query_key(article_15_1_restriction, restriction_by_legislative_measure, boolean).
query_key(article_15_1_restriction, restricted_provision, restricted_provision).
query_key(article_15_1_restriction, restriction_objective, restriction_objective).
query_key(article_15_1_restriction, restriction_necessary_appropriate_proportionate_in_democratic_society, judgement).
query_key(article_15_1_restriction, restriction_in_accordance_with_general_principles_of_community_law, judgement).
query_key(article_15_1_restriction, restriction_provides_for_data_retention, boolean).
query_key(article_15_1_restriction, retention_for_limited_period_justified_on_these_grounds, judgement).

type_domain(judgement, [true, false]).
type_domain(boolean, [true, false]).
type_domain(confidentiality_act_kind, Kinds) :-
    implements(eu_dir_2002_58_art_5_1),
    findall(Kind, confidentiality_act_kind_row(Kind, _), Kinds).
type_domain(restricted_provision, Provisions) :-
    implements(eu_dir_2002_58_art_15_1),
    findall(Provision, restricted_provision_row(Provision, _, _), Provisions).
type_domain(restriction_objective, Objectives) :-
    implements(eu_dir_2002_58_art_15_1),
    findall(Objective, restriction_objective_row(Objective, _, _), Objectives).

services_concerned_status(Profile, Result, Citations) :-
    implements(eu_dir_2002_58_art_3),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, Problems),
    query_answer(Problems, services_concerned, Profile, Result, Citations).

communication_confidentiality_status(Profile, Result, Citations) :-
    implements(eu_dir_2002_58_art_5_1),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, Problems),
    query_answer(Problems, communication_confidentiality, Profile, Result, Citations).

article_15_1_restriction_status(Profile, Result, Citations) :-
    implements(eu_dir_2002_58_art_15_1),
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, Problems),
    query_answer(Problems, article_15_1_restriction, Profile, Result, Citations).

query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
query_answer([], Query, Profile, Result, Citations) :-
    query_slots(Query, Profile, Slots),
    slots_answer(Query, Slots, Result, Citations).

outcome(services_concerned, Values, Result) :-
    services_outcome(Values, Result).
outcome(communication_confidentiality, Values, Result) :-
    confidentiality_outcome(Values, Result).
outcome(article_15_1_restriction, Values, Result) :-
    restriction_outcome(Values, Result).

services_outcome(Values, Result) :-
    implements(eu_dir_2002_58_art_3),
    memberd_t(false, Values, SomeConditionFails),
    services_result(SomeConditionFails, Result).

services_result(true, out_of_scope) :-
    implements(eu_dir_2002_58_art_3).
services_result(false, in_scope) :-
    implements(eu_dir_2002_58_art_3).

confidentiality_outcome([Communication, UserConcerned, Consent, Authorised, MeasureWithin, ActKind, TechnicalStorage, LegallyAuthorised, BusinessPractice], Result) :-
    implements(eu_dir_2002_58_art_5_1),
    protected_communication(Communication, ProtectedCommunication),
    related_traffic_data(ProtectedCommunication, Protected),
    confidentiality_route(Protected, [UserConcerned, Consent, Authorised, MeasureWithin, ActKind, TechnicalStorage, LegallyAuthorised, BusinessPractice], Result).

protected_communication(Communication, Communication) :-
    implements(eu_dir_2002_58_art_2_d).

related_traffic_data(Protected, Protected) :-
    implements(eu_dir_2002_58_art_2_b).

confidentiality_route(false, _, not_applicable) :-
    implements(eu_dir_2002_58_art_5_1).
confidentiality_route(true, Facts, Result) :-
    implements(eu_dir_2002_58_art_5_1),
    prohibition_defeaters(Facts, Defeaters),
    memberd_t(true, Defeaters, Defeated),
    prohibition_result(Defeated, Result).

prohibition_result(true, not_prohibited) :-
    implements(eu_dir_2002_58_art_5_1).
prohibition_result(false, prohibited) :-
    implements(eu_dir_2002_58_art_5_1).

prohibition_defeaters([UserConcerned, Consent, Authorised, MeasureWithin, ActKind, TechnicalStorage, LegallyAuthorised, BusinessPractice], [UserDefeater, ConsentDefeater, MeasureDefeater, StorageDefeater, RecordingDefeater]) :-
    implements(eu_dir_2002_58_art_5_1),
    user_concerned_defeater(UserConcerned, UserDefeater),
    consent_defeater(Consent, ConsentDefeater),
    article_15_1_defeater(Authorised, MeasureWithin, MeasureDefeater),
    technical_storage_defeater(ActKind, TechnicalStorage, StorageDefeater),
    business_recording_defeater(ActKind, LegallyAuthorised, BusinessPractice, RecordingDefeater).

user_concerned_defeater(UserConcerned, UserConcerned) :-
    implements(eu_dir_2002_58_art_2_a).

consent_defeater(Consent, Consent) :-
    implements(eu_dir_2002_58_art_2_f).

article_15_1_defeater(Authorised, MeasureWithin, Defeats) :-
    implements(eu_dir_2002_58_art_15_1),
    truth_and(Authorised, MeasureWithin, Defeats).

technical_storage_defeater(other_storage, TechnicalStorage, TechnicalStorage) :-
    implements(eu_dir_2002_58_art_5_1).
technical_storage_defeater(ActKind, _, false) :-
    implements(eu_dir_2002_58_art_5_1),
    dif(ActKind, other_storage).

business_recording_defeater(recording, LegallyAuthorised, BusinessPractice, Defeats) :-
    implements(eu_dir_2002_58_art_5_2),
    truth_and(LegallyAuthorised, BusinessPractice, Defeats).
business_recording_defeater(ActKind, _, _, false) :-
    implements(eu_dir_2002_58_art_5_2),
    dif(ActKind, recording).

restriction_outcome([Legislative, Provision, Objective, Necessary, GeneralPrinciples, Retention, LimitedPeriod], Result) :-
    implements(eu_dir_2002_58_art_15_1),
    truth_not(Legislative, NotLegislative),
    provision_named_t(Provision, ProvisionNamed),
    truth_not(ProvisionNamed, ProvisionNotNamed),
    objective_named_t(Objective, ObjectiveNamed),
    truth_not(ObjectiveNamed, ObjectiveNotNamed),
    truth_not(Necessary, NotNecessary),
    truth_not(GeneralPrinciples, NotInAccordance),
    retention_defect(Retention, LimitedPeriod, RetentionDefect),
    memberd_t(true, [NotLegislative, ProvisionNotNamed, ObjectiveNotNamed, NotNecessary, NotInAccordance, RetentionDefect], SomeDefect),
    restriction_result(SomeDefect, Result).

restriction_result(true, restriction_outside_article_15_1) :-
    implements(eu_dir_2002_58_art_15_1).
restriction_result(false, restriction_within_article_15_1) :-
    implements(eu_dir_2002_58_art_15_1).

provision_named_t(Provision, Named) :-
    implements(eu_dir_2002_58_art_15_1),
    restricted_provision_row(Provision, Standing, _),
    standing_truth(Standing, Named).

objective_named_t(Objective, Named) :-
    implements(eu_dir_2002_58_art_15_1),
    restriction_objective_row(Objective, Standing, _),
    standing_truth(Standing, Named).

standing_truth(named, true).
standing_truth(not_named, false).

retention_defect(true, LimitedPeriod, Defect) :-
    implements(eu_dir_2002_58_art_15_1),
    truth_not(LimitedPeriod, Defect).
retention_defect(false, _, false) :-
    implements(eu_dir_2002_58_art_15_1).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_not(true, false).
truth_not(false, true).

query_slots(Query, Profile, Slots) :-
    findall(Key - Type, query_key(Query, Key, Type), KeyTypes),
    maplist(key_slot(Profile), KeyTypes, Slots).

key_slot(Profile, Key - Type, slot(Key, absent, Domain)) :-
    profile_lacks(Profile, Key),
    type_domain(Type, Domain).
key_slot(Profile, Key - _, Slot) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    value_slot(Value, Key, Slot).

value_slot(unsure, Key, slot(Key, unsure, [true, false])).
value_slot(Value, Key, slot(Key, given, [Value])) :-
    dif(Value, unsure).

completion(Slots, Values) :-
    maplist(slot_value, Slots, Values).

slot_value(slot(_, _, Domain), Value) :-
    member(Value, Domain).

slots_answer(Query, Slots, Result, Citations) :-
    findall(Answer, completion_answer(Query, Slots, Answer), Answers),
    sort(Answers, DistinctAnswers),
    distinct_answer(DistinctAnswers, Query, Slots, Result, Citations).

completion_answer(Query, Slots, Answer) :-
    completion(Slots, Values),
    outcome(Query, Values, Answer).

distinct_answer([Final], _, _, Final, Citations) :-
    result_citations(Final, Citations).
distinct_answer([_, _|_], Query, Slots, Result, []) :-
    absent_matters_t(Query, Slots, Slots, SomeAbsentMatters),
    open_answer(SomeAbsentMatters, Query, Slots, Result).

open_answer(true, Query, Slots, indeterminate([Key])) :-
    first_nameable_key(Slots, Query, Slots, Key).
open_answer(false, Query, Slots, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    first_mattering_unsure(Slots, Query, Slots, Key),
    referral_citation(Query, Key, Citation),
    slot_pairs(Slots, Pairs).

matters_t(Query, Slots, Key, Truth) :-
    findall(Key, key_varies(Query, Slots, Key), Witnesses),
    nonempty_t(Witnesses, Truth).

key_varies(Query, Slots, Key) :-
    hole_slots(Slots, Key, Hole, Domain, HoledSlots),
    completion(HoledSlots, Values),
    findall(Answer, hole_answer(Query, Values, Hole, Domain, Answer), Answers),
    sort(Answers, [_, _|_]).

hole_answer(Query, Values, Hole, Domain, Answer) :-
    member(Hole, Domain),
    outcome(Query, Values, Answer).

hole_slots([], _, _, _, []).
hole_slots([slot(SlotKey, Kind, SlotDomain)|Slots], Key, Hole, SlotDomain, [slot(SlotKey, Kind, [Hole])|HoledSlots]) :-
    SlotKey == Key,
    hole_slots(Slots, Key, Hole, _, HoledSlots).
hole_slots([slot(SlotKey, Kind, SlotDomain)|Slots], Key, Hole, Domain, [slot(SlotKey, Kind, SlotDomain)|HoledSlots]) :-
    SlotKey \== Key,
    hole_slots(Slots, Key, Hole, Domain, HoledSlots).

set_slot([], _, _, []).
set_slot([slot(SlotKey, _, _)|Slots], Key, Value, [slot(SlotKey, given, [Value])|NewSlots]) :-
    SlotKey == Key,
    set_slot(Slots, Key, Value, NewSlots).
set_slot([slot(SlotKey, Kind, SlotDomain)|Slots], Key, Value, [slot(SlotKey, Kind, SlotDomain)|NewSlots]) :-
    SlotKey \== Key,
    set_slot(Slots, Key, Value, NewSlots).

slot_domain(Slots, Key, Domain) :-
    member(slot(Key, _, Domain), Slots).

nonempty_t([], false).
nonempty_t([_|_], true).

absent_matters_t(_, _, [], false).
absent_matters_t(Query, Slots, [slot(Key, absent, _)|Remaining], Truth) :-
    matters_t(Query, Slots, Key, Matters),
    absent_matters_continue(Matters, Query, Slots, Remaining, Truth).
absent_matters_t(Query, Slots, [slot(_, Kind, _)|Remaining], Truth) :-
    dif(Kind, absent),
    absent_matters_t(Query, Slots, Remaining, Truth).

absent_matters_continue(true, _, _, _, true).
absent_matters_continue(false, Query, Slots, Remaining, Truth) :-
    absent_matters_t(Query, Slots, Remaining, Truth).

first_nameable_key([slot(Key, absent, _)|Remaining], Query, Slots, Named) :-
    nameable_t(Query, Slots, Key, Nameable),
    pick_nameable(Nameable, Key, Remaining, Query, Slots, Named).
first_nameable_key([slot(_, Kind, _)|Remaining], Query, Slots, Named) :-
    dif(Kind, absent),
    first_nameable_key(Remaining, Query, Slots, Named).

pick_nameable(true, Key, _, _, _, Key).
pick_nameable(false, _, Remaining, Query, Slots, Named) :-
    first_nameable_key(Remaining, Query, Slots, Named).

nameable_t(Query, Slots, Key, Truth) :-
    matters_t(Query, Slots, Key, Matters),
    nameable_from(Matters, Query, Slots, Key, Truth).

nameable_from(false, _, _, _, false).
nameable_from(true, Query, Slots, Key, Truth) :-
    behind_any_t(Query, Slots, Key, Slots, Behind),
    truth_not(Behind, Truth).

behind_any_t(_, _, _, [], false).
behind_any_t(Query, Slots, Key, [slot(Other, absent, _)|Remaining], Truth) :-
    Other \== Key,
    behind_t(Query, Slots, Key, Other, Behind),
    behind_continue(Behind, Query, Slots, Key, Remaining, Truth).
behind_any_t(Query, Slots, Key, [slot(Other, absent, _)|Remaining], Truth) :-
    Other == Key,
    behind_any_t(Query, Slots, Key, Remaining, Truth).
behind_any_t(Query, Slots, Key, [slot(_, Kind, _)|Remaining], Truth) :-
    dif(Kind, absent),
    behind_any_t(Query, Slots, Key, Remaining, Truth).

behind_continue(true, _, _, _, _, true).
behind_continue(false, Query, Slots, Key, Remaining, Truth) :-
    behind_any_t(Query, Slots, Key, Remaining, Truth).

behind_t(Query, Slots, Key, Other, Truth) :-
    findall(Value, silenced_by(Query, Slots, Other, Value, Key), OtherSilences),
    behind_second(OtherSilences, Query, Slots, Key, Other, Truth).

behind_second([], _, _, _, _, false).
behind_second([_|_], Query, Slots, Key, Other, Truth) :-
    findall(Value, silenced_by(Query, Slots, Key, Value, Other), KeySilences),
    nonempty_t(KeySilences, KeySilencesOther),
    truth_not(KeySilencesOther, Truth).

silenced_by(Query, Slots, Setter, Value, Target) :-
    slot_domain(Slots, Setter, Domain),
    member(Value, Domain),
    set_slot(Slots, Setter, Value, NewSlots),
    matters_t(Query, NewSlots, Target, false).

first_mattering_unsure([slot(Key, unsure, _)|Remaining], Query, Slots, Named) :-
    matters_t(Query, Slots, Key, Matters),
    pick_unsure(Matters, Key, Remaining, Query, Slots, Named).
first_mattering_unsure([slot(_, Kind, _)|Remaining], Query, Slots, Named) :-
    dif(Kind, unsure),
    first_mattering_unsure(Remaining, Query, Slots, Named).

pick_unsure(true, Key, _, _, _, Key).
pick_unsure(false, _, Remaining, Query, Slots, Named) :-
    first_mattering_unsure(Remaining, Query, Slots, Named).

slot_pairs([], []).
slot_pairs([slot(Key, given, [Value])|Slots], [Key - Value|Pairs]) :-
    slot_pairs(Slots, Pairs).
slot_pairs([slot(Key, unsure, _)|Slots], [Key - unsure|Pairs]) :-
    slot_pairs(Slots, Pairs).
slot_pairs([slot(_, absent, _)|Slots], Pairs) :-
    slot_pairs(Slots, Pairs).

decide_eprivacy_scope_confidentiality_restrictions(Profile, eprivacy_scope_confidentiality_restrictions_verdict(Status, Citations)) :-
    implements(eu_dir_2002_58_art_5_1),
    communication_confidentiality_status(Profile, Status, Citations).

eprivacy_scope_confidentiality_restrictions_status(Profile, Status) :-
    decide_eprivacy_scope_confidentiality_restrictions(Profile, eprivacy_scope_confidentiality_restrictions_verdict(Status, _Citations)).

eprivacy_scope_confidentiality_restrictions_decision_resolvable(Profile) :-
    decide_eprivacy_scope_confidentiality_restrictions(Profile, _Verdict).

eprivacy_scope_confidentiality_restrictions_checklist(Profile, Items) :-
    eprivacy_scope_confidentiality_restrictions_input_problems(Profile, []),
    maplist(checklist_item(Profile), [communication_protected, act_by_person_other_than_user, consent_not_given_by_all_users_concerned, not_authorised_under_article_15_1, not_technical_storage_for_conveyance, not_business_recording_under_article_5_2], Items).

checklist_item(Profile, Identifier, item(Identifier, Status, Citation)) :-
    requirement(Identifier, Profile, Status, Citation).

requirement(communication_protected, Profile, Status, cite(eu_dir_2002_58_art_5_1)) :-
    implements(eu_dir_2002_58_art_2_d),
    tri_state(Profile, confidentiality_communication_over_public_network_and_service, State),
    positive_status(State, confidentiality_communication_over_public_network_and_service, not_a_protected_communication, Status).
requirement(act_by_person_other_than_user, Profile, Status, cite(eu_dir_2002_58_art_5_1)) :-
    implements(eu_dir_2002_58_art_2_a),
    tri_state(Profile, confidentiality_act_by_user_concerned, State),
    negative_status(State, confidentiality_act_by_user_concerned, act_by_user_concerned, Status).
requirement(consent_not_given_by_all_users_concerned, Profile, Status, cite(eu_dir_2002_58_art_5_1)) :-
    implements(eu_dir_2002_58_art_2_f),
    tri_state(Profile, confidentiality_consent_of_all_users_concerned, State),
    negative_status(State, confidentiality_consent_of_all_users_concerned, consent_of_all_users_concerned, Status).
requirement(not_authorised_under_article_15_1, Profile, Status, cite(eu_dir_2002_58_art_15_1)) :-
    implements(eu_dir_2002_58_art_15_1),
    tri_state(Profile, confidentiality_authorised_by_national_legislative_measure, AuthorisedState),
    tri_state(Profile, confidentiality_measure_within_article_15_1, MeasureState),
    authorisation_status(AuthorisedState, MeasureState, Status).
requirement(not_technical_storage_for_conveyance, Profile, Status, cite(eu_dir_2002_58_art_5_1)) :-
    implements(eu_dir_2002_58_art_5_1),
    kind_state(Profile, KindState),
    tri_state(Profile, confidentiality_technical_storage_necessary_for_conveyance, StorageState),
    storage_status(KindState, StorageState, Status).
requirement(not_business_recording_under_article_5_2, Profile, Status, cite(eu_dir_2002_58_art_5_2)) :-
    implements(eu_dir_2002_58_art_5_2),
    kind_state(Profile, KindState),
    tri_state(Profile, recording_legally_authorised, LegalState),
    tri_state(Profile, recording_in_lawful_business_practice_for_evidence, BusinessState),
    recording_status(KindState, LegalState, BusinessState, Status).

tri_state(Profile, Key, unknown) :-
    profile_lacks(Profile, Key).
tri_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    value_state(Value, State).

value_state(true, true).
value_state(false, false).
value_state(unsure, unknown).

kind_state(Profile, unknown) :-
    profile_lacks(Profile, confidentiality_act_kind).
kind_state(Profile, ActKind) :-
    profile_has(Profile, confidentiality_act_kind),
    profile_get(Profile, confidentiality_act_kind, ActKind).

positive_status(true, _, _, met).
positive_status(false, _, Reason, unmet(Reason)).
positive_status(unknown, Key, _, unknown([Key])).

negative_status(false, _, _, met).
negative_status(true, _, Reason, unmet(Reason)).
negative_status(unknown, Key, _, unknown([Key])).

authorisation_status(false, _, met).
authorisation_status(true, false, met).
authorisation_status(true, true, unmet(authorised_under_article_15_1)).
authorisation_status(true, unknown, unknown([confidentiality_measure_within_article_15_1])).
authorisation_status(unknown, _, unknown([confidentiality_authorised_by_national_legislative_measure])).

storage_status(unknown, _, unknown([confidentiality_act_kind])).
storage_status(other_storage, StorageState, Status) :-
    negative_status(StorageState, confidentiality_technical_storage_necessary_for_conveyance, technical_storage_necessary_for_conveyance, Status).
storage_status(ActKind, _, met) :-
    dif(ActKind, unknown),
    dif(ActKind, other_storage).

recording_status(unknown, _, _, unknown([confidentiality_act_kind])).
recording_status(recording, LegalState, BusinessState, Status) :-
    recording_pair_status(LegalState, BusinessState, Status).
recording_status(ActKind, _, _, met) :-
    dif(ActKind, unknown),
    dif(ActKind, recording).

recording_pair_status(false, _, met).
recording_pair_status(true, false, met).
recording_pair_status(true, true, unmet(legally_authorised_business_recording)).
recording_pair_status(true, unknown, unknown([recording_in_lawful_business_practice_for_evidence])).
recording_pair_status(unknown, false, met).
recording_pair_status(unknown, true, unknown([recording_legally_authorised])).
recording_pair_status(unknown, unknown, unknown([recording_legally_authorised])).

checklist_eligibility(Items, Label) :-
    maplist(item_class, Items, Classes),
    memberd_t(unmet, Classes, SomeUnmet),
    memberd_t(unknown, Classes, SomeUnknown),
    eligibility_label(SomeUnmet, SomeUnknown, Label).

item_class(item(_, met, _), met).
item_class(item(_, unmet(_), _), unmet).
item_class(item(_, unknown(_), _), unknown).

eligibility_label(true, _, ineligible).
eligibility_label(false, true, undetermined).
eligibility_label(false, false, eligible).

test(services_empty_profile_asks_first_key) :-
    services_concerned_status([], indeterminate([scope_processing_of_personal_data]), []).
test(services_empty_profile_one_solution) :-
    findall(Result - Citations, services_concerned_status([], Result, Citations), Answers),
    length(Answers, 1).
test(services_all_true_in_scope) :-
    services_concerned_status([attribute(scope_processing_of_personal_data, true), attribute(scope_in_connection_with_publicly_available_electronic_communications_service, true), attribute(scope_in_public_communications_network, true), attribute(scope_network_in_the_community, true)], in_scope, [cite(eu_dir_2002_58_art_3)]).
test(services_network_outside_community_settles_out_of_scope) :-
    services_concerned_status([attribute(scope_network_in_the_community, false)], out_of_scope, [cite(eu_dir_2002_58_art_3)]).
test(services_unsure_with_absent_asks_next_key) :-
    services_concerned_status([attribute(scope_processing_of_personal_data, unsure)], indeterminate([scope_in_connection_with_publicly_available_electronic_communications_service]), []).
test(services_unsure_complete_refers) :-
    services_concerned_status([attribute(scope_processing_of_personal_data, unsure), attribute(scope_in_connection_with_publicly_available_electronic_communications_service, true), attribute(scope_in_public_communications_network, true), attribute(scope_network_in_the_community, true)], needs_legal_review(open_textured(scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)), [inputs_relied_on([scope_processing_of_personal_data - unsure, scope_in_connection_with_publicly_available_electronic_communications_service - true, scope_in_public_communications_network - true, scope_network_in_the_community - true])]), []).
test(services_ignores_other_query_keys) :-
    services_concerned_status([attribute(scope_processing_of_personal_data, true), attribute(scope_in_connection_with_publicly_available_electronic_communications_service, true), attribute(scope_in_public_communications_network, true), attribute(scope_network_in_the_community, true), attribute(restricted_provision, article_9)], in_scope, _).
test(not_a_list_is_wrong_type_profile) :-
    services_concerned_status(profile, input_problems([wrong_type(profile)]), []).
test(unsure_boolean_is_wrong_type) :-
    services_concerned_status([attribute(scope_network_in_the_community, unsure)], input_problems([wrong_type(scope_network_in_the_community)]), []).
test(confidentiality_empty_asks_communication) :-
    communication_confidentiality_status([], indeterminate([confidentiality_communication_over_public_network_and_service]), []).
test(confidentiality_not_a_protected_communication) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, false)], not_applicable, [cite(eu_dir_2002_58_art_5_1)]).
test(confidentiality_listening_prohibited) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, listening)], prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
test(confidentiality_user_concerned_settles_not_prohibited) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, true)], not_prohibited, _).
test(confidentiality_consent_settles_despite_unsure_user) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, unsure), attribute(confidentiality_consent_of_all_users_concerned, true)], not_prohibited, _).
test(confidentiality_asks_authorisation) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false)], indeterminate([confidentiality_authorised_by_national_legislative_measure]), []).
test(confidentiality_asks_act_kind) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false)], indeterminate([confidentiality_act_kind]), []).
test(confidentiality_business_recording_not_prohibited) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, recording), attribute(recording_legally_authorised, true), attribute(recording_in_lawful_business_practice_for_evidence, true)], not_prohibited, _).
test(confidentiality_unsure_technical_storage_refers) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, other_storage), attribute(confidentiality_technical_storage_necessary_for_conveyance, unsure)], needs_legal_review(open_textured(confidentiality_technical_storage_necessary_for_conveyance, cite(eu_dir_2002_58_art_5_1)), [inputs_relied_on([confidentiality_communication_over_public_network_and_service - true, confidentiality_act_by_user_concerned - false, confidentiality_consent_of_all_users_concerned - false, confidentiality_authorised_by_national_legislative_measure - false, confidentiality_act_kind - other_storage, confidentiality_technical_storage_necessary_for_conveyance - unsure])]), []).
test(restriction_empty_asks_legislative_measure) :-
    article_15_1_restriction_status([], indeterminate([restriction_by_legislative_measure]), []).
test(restriction_within_article_15_1) :-
    article_15_1_restriction_status([attribute(restriction_by_legislative_measure, true), attribute(restricted_provision, article_5), attribute(restriction_objective, national_security), attribute(restriction_necessary_appropriate_proportionate_in_democratic_society, true), attribute(restriction_in_accordance_with_general_principles_of_community_law, true), attribute(restriction_provides_for_data_retention, false)], restriction_within_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_other_provision_settles_outside) :-
    article_15_1_restriction_status([attribute(restricted_provision, other_provision)], restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(restriction_missing_retention_named_before_unsure) :-
    article_15_1_restriction_status([attribute(restriction_by_legislative_measure, true), attribute(restricted_provision, article_5), attribute(restriction_objective, defence), attribute(restriction_necessary_appropriate_proportionate_in_democratic_society, true), attribute(restriction_in_accordance_with_general_principles_of_community_law, true), attribute(retention_for_limited_period_justified_on_these_grounds, unsure)], indeterminate([restriction_provides_for_data_retention]), []).
test(restriction_unsure_retention_period_refers) :-
    article_15_1_restriction_status([attribute(restriction_by_legislative_measure, true), attribute(restricted_provision, article_5), attribute(restriction_objective, national_security), attribute(restriction_necessary_appropriate_proportionate_in_democratic_society, true), attribute(restriction_in_accordance_with_general_principles_of_community_law, true), attribute(restriction_provides_for_data_retention, true), attribute(retention_for_limited_period_justified_on_these_grounds, unsure)], needs_legal_review(open_textured(retention_for_limited_period_justified_on_these_grounds, cite(eu_dir_2002_58_art_15_1)), [inputs_relied_on([restriction_by_legislative_measure - true, restricted_provision - article_5, restriction_objective - national_security, restriction_necessary_appropriate_proportionate_in_democratic_society - true, restriction_in_accordance_with_general_principles_of_community_law - true, restriction_provides_for_data_retention - true, retention_for_limited_period_justified_on_these_grounds - unsure])]), []).
test(verdict_projects_confidentiality) :-
    eprivacy_scope_confidentiality_restrictions_status([attribute(confidentiality_communication_over_public_network_and_service, false)], not_applicable).
test(checklist_prohibited_profile_is_eligible) :-
    eprivacy_scope_confidentiality_restrictions_checklist([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, listening)], Items),
    checklist_eligibility(Items, eligible).
test(checklist_user_concerned_is_ineligible) :-
    eprivacy_scope_confidentiality_restrictions_checklist([attribute(confidentiality_act_by_user_concerned, true)], Items),
    checklist_eligibility(Items, ineligible).

test(services_network_outside_community_not_in_scope, fail) :-
    services_concerned_status([attribute(scope_network_in_the_community, false)], in_scope, _).
test(confidentiality_listening_not_not_prohibited, fail) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, listening)], not_prohibited, _).
test(restriction_other_provision_not_within, fail) :-
    article_15_1_restriction_status([attribute(restricted_provision, other_provision)], restriction_within_article_15_1, _).
test(checklist_user_concerned_not_eligible, fail) :-
    eprivacy_scope_confidentiality_restrictions_checklist([attribute(confidentiality_act_by_user_concerned, true)], Items),
    checklist_eligibility(Items, eligible).
