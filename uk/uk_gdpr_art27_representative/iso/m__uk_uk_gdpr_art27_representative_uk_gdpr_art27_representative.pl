% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [decide_uk_gdpr_art27_representative/2, uk_gdpr_art27_representative_status/2, uk_gdpr_art27_representative_checklist/2, uk_gdpr_art27_representative_decision_resolvable/1, uk_gdpr_art27_representative_status_values/1, uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3, applies_by_establishment/0, applies_by_targeting/0, applies_by_public_international_law/0, territorial_scope_not_met/0, required/0, exempt_art27_2_b/0, exempt_art27_2_a/0, not_applicable/0, no_representative_designated/0, all_requirements_met/0, designation_in_writing/0, representative_in_united_kingdom/0, mandate_to_be_addressed_by_commission_and_data_subjects/0, mandate_on_all_issues_related_to_processing/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).

applies_by_establishment.

applies_by_targeting.

applies_by_public_international_law.

territorial_scope_not_met.

required.

exempt_art27_2_b.

exempt_art27_2_a.

not_applicable.

no_representative_designated.

all_requirements_met.

designation_in_writing.

representative_in_united_kingdom.

mandate_to_be_addressed_by_commission_and_data_subjects.

mandate_on_all_issues_related_to_processing.

uk_gdpr_art27_representative_status_values([required, exempt_art27_2_b, exempt_art27_2_a, not_applicable]).

query_keys(territorial_scope, [established_in_united_kingdom, processing_in_context_of_establishment_activities, relevant_processing_of_personal_data, data_subjects_in_united_kingdom, offering_goods_or_services_to_data_subjects_in_united_kingdom, monitoring_behaviour_of_data_subjects_in_united_kingdom, party_role, domestic_law_applies_by_public_international_law]).
query_keys(designation_duty, [established_in_united_kingdom, relevant_processing_of_personal_data, data_subjects_in_united_kingdom, offering_goods_or_services_to_data_subjects_in_united_kingdom, monitoring_behaviour_of_data_subjects_in_united_kingdom, public_authority_or_body, occasional_processing, special_or_criminal_data_on_large_scale, unlikely_to_result_in_risk]).
query_keys(designation_check, [representative_designated, representative_designated_in_writing, representative_in_united_kingdom, representative_mandated_to_be_addressed_by_commission_and_data_subjects, mandate_covers_all_issues_related_to_processing]).

key_domain(established_in_united_kingdom, [true, false]).
key_domain(processing_in_context_of_establishment_activities, [true, false]).
key_domain(relevant_processing_of_personal_data, [true, false]).
key_domain(data_subjects_in_united_kingdom, [true, false]).
key_domain(offering_goods_or_services_to_data_subjects_in_united_kingdom, [true, false]).
key_domain(monitoring_behaviour_of_data_subjects_in_united_kingdom, [true, false]).
key_domain(party_role, [controller, processor]).
key_domain(domestic_law_applies_by_public_international_law, [true, false]).
key_domain(public_authority_or_body, [true, false]).
key_domain(occasional_processing, [true, false]).
key_domain(special_or_criminal_data_on_large_scale, [true, false]).
key_domain(unlikely_to_result_in_risk, [true, false]).
key_domain(representative_designated, [true, false]).
key_domain(representative_designated_in_writing, [true, false]).
key_domain(representative_in_united_kingdom, [true, false]).
key_domain(representative_mandated_to_be_addressed_by_commission_and_data_subjects, [true, false]).
key_domain(mandate_covers_all_issues_related_to_processing, [true, false]).

referral_row(processing_in_context_of_establishment_activities, cite(uk_gdpr_art_3_1)).
referral_row(relevant_processing_of_personal_data, cite(uk_gdpr_art_3_2a)).
referral_row(offering_goods_or_services_to_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_a)).
referral_row(monitoring_behaviour_of_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_b)).
referral_row(domestic_law_applies_by_public_international_law, cite(uk_gdpr_art_3_3)).
referral_row(occasional_processing, cite(uk_gdpr_art_27_2_a)).
referral_row(special_or_criminal_data_on_large_scale, cite(uk_gdpr_art_27_2_a)).
referral_row(unlikely_to_result_in_risk, cite(uk_gdpr_art_27_2_a)).

designation_requirement(designation_in_writing, representative_designated_in_writing, cite(uk_gdpr_art_27_1)).
designation_requirement(representative_in_united_kingdom, representative_in_united_kingdom, cite(uk_gdpr_art_27_1)).
designation_requirement(mandate_to_be_addressed_by_commission_and_data_subjects, representative_mandated_to_be_addressed_by_commission_and_data_subjects, cite(uk_gdpr_art_27_4)).
designation_requirement(mandate_on_all_issues_related_to_processing, mandate_covers_all_issues_related_to_processing, cite(uk_gdpr_art_27_4)).

uk_gdpr_territorial_scope(Profile, Result, Citations) :-
    query_answer(territorial_scope, Profile, Result, Citations).

representative_designation_duty(Profile, Result, Citations) :-
    query_answer(designation_duty, Profile, Result, Citations).

representative_designation_check(Profile, Result, Citations) :-
    query_answer(designation_check, Profile, Result, Citations).

query_answer(Query, Profile, Result, Citations) :-
    uk_gdpr_art27_representative_input_problems(Profile, Problems),
    problems_answer(Problems, Query, Profile, answer(Result, Citations)).

problems_answer([Problem|Problems], _, _, answer(input_problems([Problem|Problems]), [])).
problems_answer([], Query, Profile, Answer) :-
    query_keys(Query, Keys),
    maplist(key_slot(Profile), Keys, Slots),
    findall(Outcome, completion_outcome(Query, Slots, Outcome), Outcomes),
    sort(Outcomes, DistinctOutcomes),
    settled_answer(DistinctOutcomes, Query, Slots, Answer).

completion_outcome(Query, Slots, Outcome) :-
    completion(Slots, Pairs),
    query_outcome(Query, Pairs, Outcome).

settled_answer([Outcome], _, _, Outcome).
settled_answer([_, _|_], Query, Slots, Answer) :-
    findall(Key, mattering_key(Query, Slots, absent, Key), AbsentKeys),
    absent_answer(AbsentKeys, Query, Slots, Answer).

absent_answer([Key|_], _, _, answer(indeterminate([Key]), [])).
absent_answer([], Query, Slots, Answer) :-
    findall(Key, mattering_key(Query, Slots, unsure, Key), UnsureKeys),
    referral_answer(UnsureKeys, Slots, Answer).

referral_answer([Key|_], Slots, answer(needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Relied)]), [])) :-
    referral_row(Key, Citation),
    relied_pairs(Slots, Relied).

mattering_key(Query, Slots, State, Key) :-
    member(slot(Key, State), Slots),
    key_matters_t(Query, Slots, Key, true).

key_matters_t(Query, Slots, Key, Truth) :-
    findall(Key, matters_witness(Query, Slots, Key), Witnesses),
    nonempty_t(Witnesses, Truth).

nonempty_t([], false).
nonempty_t([_|_], true).

matters_witness(Query, Slots, Key) :-
    key_domain(Key, Domain),
    member(First, Domain),
    member(Second, Domain),
    First @< Second,
    completion(Slots, Pairs),
    member(Key - First, Pairs),
    replace_pair(Pairs, Key, Second, OtherPairs),
    query_outcome(Query, Pairs, FirstOutcome),
    query_outcome(Query, OtherPairs, SecondOutcome),
    dif(FirstOutcome, SecondOutcome).

replace_pair([], _, _, []).
replace_pair([Key - _|Pairs], Key, Value, [Key - Value|Rest]) :-
    replace_pair(Pairs, Key, Value, Rest).
replace_pair([OtherKey - OtherValue|Pairs], Key, Value, [OtherKey - OtherValue|Rest]) :-
    dif(OtherKey, Key),
    replace_pair(Pairs, Key, Value, Rest).

key_slot(Profile, Key, slot(Key, State)) :-
    key_state(Profile, Key, State).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    value_state(Value, State).

value_state(unsure, unsure).
value_state(Value, given(Value)) :-
    dif(Value, unsure).

completion([], []).
completion([slot(Key, State)|Slots], [Key - Value|Pairs]) :-
    slot_values(State, Key, Values),
    member(Value, Values),
    completion(Slots, Pairs).

slot_values(given(Value), _, [Value]).
slot_values(unsure, Key, Values) :-
    key_domain(Key, Values).
slot_values(absent, Key, Values) :-
    key_domain(Key, Values).

pair_value(Pairs, Key, Value) :-
    member(Key - Value, Pairs).

relied_pairs([], []).
relied_pairs([slot(_, absent)|Slots], Pairs) :-
    relied_pairs(Slots, Pairs).
relied_pairs([slot(Key, unsure)|Slots], [Key - unsure|Pairs]) :-
    relied_pairs(Slots, Pairs).
relied_pairs([slot(Key, given(Value))|Slots], [Key - Value|Pairs]) :-
    relied_pairs(Slots, Pairs).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

query_outcome(territorial_scope, Pairs, answer(Result, Citations)) :-
    implements(uk_gdpr_art_3_1),
    pair_value(Pairs, established_in_united_kingdom, Established),
    pair_value(Pairs, processing_in_context_of_establishment_activities, InContext),
    pair_value(Pairs, relevant_processing_of_personal_data, RelevantProcessing),
    pair_value(Pairs, data_subjects_in_united_kingdom, DataSubjects),
    pair_value(Pairs, offering_goods_or_services_to_data_subjects_in_united_kingdom, Offering),
    pair_value(Pairs, monitoring_behaviour_of_data_subjects_in_united_kingdom, Monitoring),
    pair_value(Pairs, party_role, PartyRole),
    pair_value(Pairs, domestic_law_applies_by_public_international_law, InternationalLaw),
    establishment_ground(Established, InContext, EstablishmentGround),
    article_3_2_met(Established, RelevantProcessing, DataSubjects, Offering, Monitoring, TargetingGround),
    article_3_3_met(PartyRole, Established, InternationalLaw, InternationalLawGround),
    territorial_result(EstablishmentGround, TargetingGround, InternationalLawGround, Result, Citations).
query_outcome(designation_duty, Pairs, answer(Result, Citations)) :-
    implements(uk_gdpr_art_27_1),
    pair_value(Pairs, established_in_united_kingdom, Established),
    pair_value(Pairs, relevant_processing_of_personal_data, RelevantProcessing),
    pair_value(Pairs, data_subjects_in_united_kingdom, DataSubjects),
    pair_value(Pairs, offering_goods_or_services_to_data_subjects_in_united_kingdom, Offering),
    pair_value(Pairs, monitoring_behaviour_of_data_subjects_in_united_kingdom, Monitoring),
    pair_value(Pairs, public_authority_or_body, PublicAuthority),
    pair_value(Pairs, occasional_processing, Occasional),
    pair_value(Pairs, special_or_criminal_data_on_large_scale, SpecialData),
    pair_value(Pairs, unlikely_to_result_in_risk, UnlikelyRisk),
    article_3_2_met(Established, RelevantProcessing, DataSubjects, Offering, Monitoring, TargetingGround),
    exemption_a_met(Occasional, SpecialData, UnlikelyRisk, ExemptionA),
    duty_result(TargetingGround, PublicAuthority, ExemptionA, Result, Citations).
query_outcome(designation_check, Pairs, answer(Result, Citations)) :-
    implements(uk_gdpr_art_27_1),
    pair_value(Pairs, representative_designated, Designated),
    designation_result(Designated, Pairs, Result, Citations).

establishment_ground(true, true, true) :-
    implements(uk_gdpr_art_3_1).
establishment_ground(true, false, false) :-
    implements(uk_gdpr_art_3_1).
establishment_ground(false, _, false) :-
    implements(uk_gdpr_art_3_1).

article_3_2_met(Established, RelevantProcessing, DataSubjects, Offering, Monitoring, Truth) :-
    implements(uk_gdpr_art_3_2),
    relevant_processing(RelevantProcessing, Relevant),
    offering_or_monitoring(Offering, Monitoring, Point),
    article_3_2_elements(Established, Relevant, DataSubjects, Point, Truth).

relevant_processing(Judgement, Judgement) :-
    implements(uk_gdpr_art_3_2a).

offering_or_monitoring(Offering, Monitoring, Truth) :-
    implements(uk_gdpr_art_3_2),
    offering_point(Offering, PointA),
    monitoring_point(Monitoring, PointB),
    truth_or(PointA, PointB, Truth).

offering_point(Judgement, Judgement) :-
    implements(uk_gdpr_art_3_2_a).

monitoring_point(Judgement, Judgement) :-
    implements(uk_gdpr_art_3_2_b).

article_3_2_elements(false, true, true, true, true) :-
    implements(uk_gdpr_art_3_2).
article_3_2_elements(true, _, _, _, false) :-
    implements(uk_gdpr_art_3_2).
article_3_2_elements(false, false, _, _, false) :-
    implements(uk_gdpr_art_3_2).
article_3_2_elements(false, true, false, _, false) :-
    implements(uk_gdpr_art_3_2).
article_3_2_elements(false, true, true, false, false) :-
    implements(uk_gdpr_art_3_2).

article_3_3_met(controller, false, true, true) :-
    implements(uk_gdpr_art_3_3).
article_3_3_met(controller, false, false, false) :-
    implements(uk_gdpr_art_3_3).
article_3_3_met(controller, true, _, false) :-
    implements(uk_gdpr_art_3_3).
article_3_3_met(processor, _, _, false) :-
    implements(uk_gdpr_art_3_3).

territorial_result(true, _, _, applies_by_establishment, [cite(uk_gdpr_art_3_1)]) :-
    implements(uk_gdpr_art_3_1).
territorial_result(false, true, _, applies_by_targeting, [cite(uk_gdpr_art_3_2)]) :-
    implements(uk_gdpr_art_3_2).
territorial_result(false, false, true, applies_by_public_international_law, [cite(uk_gdpr_art_3_3)]) :-
    implements(uk_gdpr_art_3_3).
territorial_result(false, false, false, territorial_scope_not_met, [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]) :-
    implements(uk_gdpr_art_3_1).

exemption_a_met(true, false, true, true) :-
    implements(uk_gdpr_art_27_2_a).
exemption_a_met(true, false, false, false) :-
    implements(uk_gdpr_art_27_2_a).
exemption_a_met(true, true, _, false) :-
    implements(uk_gdpr_art_27_2_a).
exemption_a_met(false, _, _, false) :-
    implements(uk_gdpr_art_27_2_a).

duty_result(false, _, _, not_applicable, [cite(uk_gdpr_art_27_1)]) :-
    implements(uk_gdpr_art_27_1).
duty_result(true, true, _, exempt_art27_2_b, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_b)]) :-
    implements(uk_gdpr_art_27_2_b).
duty_result(true, false, true, exempt_art27_2_a, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_a)]) :-
    implements(uk_gdpr_art_27_2_a).
duty_result(true, false, false, required, [cite(uk_gdpr_art_27_1)]) :-
    implements(uk_gdpr_art_27_1).

designation_result(false, _, no_representative_designated, [cite(uk_gdpr_art_27_1)]) :-
    implements(uk_gdpr_art_27_1).
designation_result(true, Pairs, Result, [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]) :-
    implements(uk_gdpr_art_27_1),
    unmet_requirements(Pairs, Items),
    items_result(Items, Result).

unmet_requirements(Pairs, Items) :-
    implements(uk_gdpr_art_27_4),
    findall(Item, unmet_requirement(Pairs, Item), Items).

unmet_requirement(Pairs, Item) :-
    designation_requirement(Item, Key, _),
    pair_value(Pairs, Key, false).

items_result([], all_requirements_met) :-
    implements(uk_gdpr_art_27_4),
    implements(uk_gdpr_art_27_5).
items_result([Item|Items], requirements_not_met([Item|Items])) :-
    implements(uk_gdpr_art_27_4).

decide_uk_gdpr_art27_representative(Profile, uk_gdpr_art27_representative_verdict(Status, Citations)) :-
    representative_designation_duty(Profile, Status, Citations).

uk_gdpr_art27_representative_status(Profile, Status) :-
    decide_uk_gdpr_art27_representative(Profile, uk_gdpr_art27_representative_verdict(Status, _Citations)).

uk_gdpr_art27_representative_decision_resolvable(Profile) :-
    decide_uk_gdpr_art27_representative(Profile, _Verdict).

checklist_row(article_3_2_applies, [established_in_united_kingdom, relevant_processing_of_personal_data, data_subjects_in_united_kingdom, offering_goods_or_services_to_data_subjects_in_united_kingdom, monitoring_behaviour_of_data_subjects_in_united_kingdom], article_3_2_not_met, cite(uk_gdpr_art_3_2)).
checklist_row(public_authority_or_body_exemption, [public_authority_or_body], not_a_public_authority_or_body, cite(uk_gdpr_art_27_2_b)).
checklist_row(occasional_processing_exemption, [occasional_processing, special_or_criminal_data_on_large_scale, unlikely_to_result_in_risk], occasional_processing_exemption_not_met, cite(uk_gdpr_art_27_2_a)).

row_truth(article_3_2_applies, Pairs, Truth) :-
    implements(uk_gdpr_art_3_2),
    pair_value(Pairs, established_in_united_kingdom, Established),
    pair_value(Pairs, relevant_processing_of_personal_data, RelevantProcessing),
    pair_value(Pairs, data_subjects_in_united_kingdom, DataSubjects),
    pair_value(Pairs, offering_goods_or_services_to_data_subjects_in_united_kingdom, Offering),
    pair_value(Pairs, monitoring_behaviour_of_data_subjects_in_united_kingdom, Monitoring),
    article_3_2_met(Established, RelevantProcessing, DataSubjects, Offering, Monitoring, Truth).
row_truth(public_authority_or_body_exemption, Pairs, Truth) :-
    implements(uk_gdpr_art_27_2_b),
    pair_value(Pairs, public_authority_or_body, Truth).
row_truth(occasional_processing_exemption, Pairs, Truth) :-
    implements(uk_gdpr_art_27_2_a),
    pair_value(Pairs, occasional_processing, Occasional),
    pair_value(Pairs, special_or_criminal_data_on_large_scale, SpecialData),
    pair_value(Pairs, unlikely_to_result_in_risk, UnlikelyRisk),
    exemption_a_met(Occasional, SpecialData, UnlikelyRisk, Truth).

uk_gdpr_art27_representative_checklist(Profile, Items) :-
    uk_gdpr_art27_representative_input_problems(Profile, []),
    query_keys(designation_duty, Keys),
    maplist(key_slot(Profile), Keys, Slots),
    findall(item(Id, Status, Citation), checklist_item(Slots, Id, Status, Citation), Items).

checklist_item(Slots, Id, Status, Citation) :-
    checklist_row(Id, RowKeys, Reason, Citation),
    findall(Truth, row_completion_truth(Id, Slots, Truth), Truths),
    sort(Truths, DistinctTruths),
    findall(Key, open_row_key(RowKeys, Slots, Key), OpenKeys),
    row_status(DistinctTruths, Reason, OpenKeys, Status).

row_completion_truth(Id, Slots, Truth) :-
    completion(Slots, Pairs),
    row_truth(Id, Pairs, Truth).

open_row_key(RowKeys, Slots, Key) :-
    member(Key, RowKeys),
    member(slot(Key, State), Slots),
    open_state(State).

open_state(absent).
open_state(unsure).

row_status([true], _, _, met).
row_status([false], Reason, _, unmet(Reason)).
row_status([false, true], _, OpenKeys, unknown(OpenKeys)).

test(an_empty_profile_asks_for_establishment) :-
    uk_gdpr_territorial_scope([], indeterminate([established_in_united_kingdom]), []).
test(establishment_ground) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, true), attribute(processing_in_context_of_establishment_activities, true)], applies_by_establishment, [cite(uk_gdpr_art_3_1)]).
test(targeting_ground) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true)], applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(targeting_named_before_public_international_law) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(monitoring_behaviour_of_data_subjects_in_united_kingdom, true), attribute(party_role, controller), attribute(domestic_law_applies_by_public_international_law, true)], applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(public_international_law_ground) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, false), attribute(party_role, controller), attribute(domestic_law_applies_by_public_international_law, true)], applies_by_public_international_law, [cite(uk_gdpr_art_3_3)]).
test(a_processor_is_never_within_article_3_3) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, false), attribute(party_role, processor), attribute(domestic_law_applies_by_public_international_law, true)], territorial_scope_not_met, [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]).
test(an_unsure_relevant_processing_is_referred) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, unsure), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(party_role, processor), attribute(domestic_law_applies_by_public_international_law, false)], Result, Citations),
    Result == needs_legal_review(open_textured(relevant_processing_of_personal_data, cite(uk_gdpr_art_3_2a)), [inputs_relied_on([established_in_united_kingdom - false, relevant_processing_of_personal_data - unsure, data_subjects_in_united_kingdom - true, offering_goods_or_services_to_data_subjects_in_united_kingdom - true, party_role - processor, domestic_law_applies_by_public_international_law - false])]),
    Citations == [].
test(territorial_query_answers_once) :-
    findall(Result - Citations, uk_gdpr_territorial_scope([], Result, Citations), Answers),
    length(Answers, 1).
test(an_establishment_is_not_applicable_for_the_duty) :-
    representative_designation_duty([attribute(established_in_united_kingdom, true)], not_applicable, [cite(uk_gdpr_art_27_1)]).
test(a_public_authority_is_exempt) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(monitoring_behaviour_of_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, true)], exempt_art27_2_b, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_b)]).
test(occasional_processing_is_exempt) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false), attribute(occasional_processing, true), attribute(special_or_criminal_data_on_large_scale, false), attribute(unlikely_to_result_in_risk, true)], exempt_art27_2_a, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_a)]).
test(an_absent_public_authority_is_asked_for_while_exemption_a_holds) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(occasional_processing, true), attribute(special_or_criminal_data_on_large_scale, false), attribute(unlikely_to_result_in_risk, true)], indeterminate([public_authority_or_body]), []).
test(the_duty_is_required) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false), attribute(occasional_processing, false)], required, [cite(uk_gdpr_art_27_1)]).
test(an_absent_key_comes_before_an_unsure_judgement) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, unsure), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false), attribute(occasional_processing, false)], indeterminate([data_subjects_in_united_kingdom]), []).
test(an_unsure_occasional_processing_is_referred) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false), attribute(occasional_processing, unsure), attribute(special_or_criminal_data_on_large_scale, false), attribute(unlikely_to_result_in_risk, true)], Result, []),
    Result == needs_legal_review(open_textured(occasional_processing, cite(uk_gdpr_art_27_2_a)), [inputs_relied_on([established_in_united_kingdom - false, relevant_processing_of_personal_data - true, data_subjects_in_united_kingdom - true, offering_goods_or_services_to_data_subjects_in_united_kingdom - true, public_authority_or_body - false, occasional_processing - unsure, special_or_criminal_data_on_large_scale - false, unlikely_to_result_in_risk - true])]).
test(no_representative_designated) :-
    representative_designation_check([attribute(representative_designated, false)], no_representative_designated, [cite(uk_gdpr_art_27_1)]).
test(an_empty_profile_asks_whether_designated) :-
    representative_designation_check([], indeterminate([representative_designated]), []).
test(a_designation_asks_for_writing_first) :-
    representative_designation_check([attribute(representative_designated, true)], indeterminate([representative_designated_in_writing]), []).
test(all_requirements_met) :-
    representative_designation_check([attribute(representative_designated, true), attribute(representative_designated_in_writing, true), attribute(representative_in_united_kingdom, true), attribute(representative_mandated_to_be_addressed_by_commission_and_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true)], all_requirements_met, [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(requirements_not_met_in_order) :-
    representative_designation_check([attribute(representative_designated, true), attribute(representative_designated_in_writing, false), attribute(representative_in_united_kingdom, true), attribute(representative_mandated_to_be_addressed_by_commission_and_data_subjects, false), attribute(mandate_covers_all_issues_related_to_processing, true)], requirements_not_met([designation_in_writing, mandate_to_be_addressed_by_commission_and_data_subjects]), [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(an_input_problem_comes_first) :-
    representative_designation_check([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(the_facade_verdict_is_the_duty) :-
    decide_uk_gdpr_art27_representative([attribute(established_in_united_kingdom, true)], uk_gdpr_art27_representative_verdict(not_applicable, [cite(uk_gdpr_art_27_1)])).
test(the_checklist_has_three_rows) :-
    uk_gdpr_art27_representative_checklist([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(offering_goods_or_services_to_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false)], Items),
    Items == [item(article_3_2_applies, met, cite(uk_gdpr_art_3_2)), item(public_authority_or_body_exemption, unmet(not_a_public_authority_or_body), cite(uk_gdpr_art_27_2_b)), item(occasional_processing_exemption, unknown([occasional_processing, special_or_criminal_data_on_large_scale, unlikely_to_result_in_risk]), cite(uk_gdpr_art_27_2_a))].

test(establishment_ground_is_not_targeting, fail) :-
    uk_gdpr_territorial_scope([attribute(established_in_united_kingdom, true), attribute(processing_in_context_of_establishment_activities, true)], applies_by_targeting, _).
test(a_public_authority_is_not_required, fail) :-
    representative_designation_duty([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(monitoring_behaviour_of_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, true)], required, _).
test(unmet_requirements_are_not_all_met, fail) :-
    representative_designation_check([attribute(representative_designated, true), attribute(representative_designated_in_writing, false), attribute(representative_in_united_kingdom, true), attribute(representative_mandated_to_be_addressed_by_commission_and_data_subjects, false), attribute(mandate_covers_all_issues_related_to_processing, true)], all_requirements_met, _).
