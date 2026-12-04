% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [pdpl_transfer_route_available/3, decide_uae_pdpl_cross_border_transfer/2, uae_pdpl_cross_border_transfer_status/2, uae_pdpl_cross_border_transfer_checklist/2, uae_pdpl_cross_border_transfer_decision_resolvable/1, uae_pdpl_cross_border_transfer_status_values/1, none_open/0, not_in_force/0, destination_protection_legislation/0, data_protection_agreement/0, contract_with_decree_law_measures/0, explicit_consent/0, judicial_obligations_and_rights/0, contract_with_or_for_data_subject/0, international_judicial_cooperation/0, public_interest/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [if_/3, memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_kernel, [uae_pdpl_cross_border_transfer_input_problems/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_citations, [implements/1]).

transfer_route(destination_protection_legislation, cite(uae_pdpl_art_22_1), [destination_has_personal_data_protection_legislation, destination_has_authority_imposing_appropriate_measures, bureau_approved_destination_legislation_case], [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1)]).
transfer_route(data_protection_agreement, cite(uae_pdpl_art_22_2), [state_party_to_data_protection_agreement_with_destination, bureau_approved_agreement_case], [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_2)]).
transfer_route(contract_with_decree_law_measures, cite(uae_pdpl_art_23_1_a), [destination_has_no_data_protection_laws, contract_obligates_recipient_to_adopt_decree_law_measures, contract_provides_for_authority_imposed_appropriate_measures], [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a)]).
transfer_route(explicit_consent, cite(uae_pdpl_art_23_1_b), [data_subject_gave_explicit_consent_to_transfer, transfer_does_not_contradict_public_or_security_interest], [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)]).
transfer_route(judicial_obligations_and_rights, cite(uae_pdpl_art_23_1_c), [transfer_necessary_for_obligations_and_rights_before_judicial_entities], [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_c)]).
transfer_route(contract_with_or_for_data_subject, cite(uae_pdpl_art_23_1_d), [transfer_necessary_for_contract_with_or_for_data_subject], [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_d)]).
transfer_route(international_judicial_cooperation, cite(uae_pdpl_art_23_1_e), [transfer_necessary_for_international_judicial_cooperation], [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_e)]).
transfer_route(public_interest, cite(uae_pdpl_art_23_1_f), [transfer_necessary_to_protect_public_interest], [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)]).

route_roster([destination_protection_legislation, data_protection_agreement, contract_with_decree_law_measures, explicit_consent, judicial_obligations_and_rights, contract_with_or_for_data_subject, international_judicial_cooperation, public_interest]).

referral_citation(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)).
referral_citation(destination_has_personal_data_protection_legislation, cite(uae_pdpl_art_22_1)).
referral_citation(destination_has_authority_imposing_appropriate_measures, cite(uae_pdpl_art_22_1)).
referral_citation(state_party_to_data_protection_agreement_with_destination, cite(uae_pdpl_art_22_2)).
referral_citation(destination_has_no_data_protection_laws, cite(uae_pdpl_art_23_1_a)).
referral_citation(contract_obligates_recipient_to_adopt_decree_law_measures, cite(uae_pdpl_art_23_1_a)).
referral_citation(contract_provides_for_authority_imposed_appropriate_measures, cite(uae_pdpl_art_23_1_a)).
referral_citation(data_subject_gave_explicit_consent_to_transfer, cite(uae_pdpl_art_23_1_b)).
referral_citation(transfer_does_not_contradict_public_or_security_interest, cite(uae_pdpl_art_23_1_b)).
referral_citation(transfer_necessary_for_obligations_and_rights_before_judicial_entities, cite(uae_pdpl_art_23_1_c)).
referral_citation(transfer_necessary_for_contract_with_or_for_data_subject, cite(uae_pdpl_art_23_1_d)).
referral_citation(transfer_necessary_for_international_judicial_cooperation, cite(uae_pdpl_art_23_1_e)).
referral_citation(transfer_necessary_to_protect_public_interest, cite(uae_pdpl_art_23_1_f)).

uae_pdpl_cross_border_transfer_status_values([routes_open, none_open, not_in_force, indeterminate, needs_legal_review, input_problems]).

none_open.

not_in_force.

destination_protection_legislation.

data_protection_agreement.

contract_with_decree_law_measures.

explicit_consent.

judicial_obligations_and_rights.

contract_with_or_for_data_subject.

international_judicial_cooperation.

public_interest.

pdpl_transfer_route_available(Profile, Result, Citations) :-
    uae_pdpl_cross_border_transfer_input_problems(Profile, Problems),
    answer_for_problems(Problems, Profile, Result, Citations).

answer_for_problems([Problem|Problems], _, input_problems([Problem|Problems]), []).
answer_for_problems([], Profile, Result, Citations) :-
    transfer_answer(Profile, Result, Citations).

transfer_answer(Profile, not_in_force, [cite(uae_pdpl_art_31)]) :-
    implements(uae_pdpl_art_31),
    profile_has(Profile, transfer_date),
    profile_get(Profile, transfer_date, Date),
    commencement_status(Date, not_in_force).
transfer_answer(Profile, indeterminate([transfer_date]), []) :-
    implements(uae_pdpl_art_31),
    profile_lacks(Profile, transfer_date).
transfer_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_31),
    implements(uae_pdpl_art_1_cross_border_processing),
    implements(uae_pdpl_art_1_personal_data),
    implements(uae_pdpl_art_1_data_subject),
    implements(uae_pdpl_art_1_controller),
    implements(uae_pdpl_art_1_processor),
    implements(uae_pdpl_art_28),
    implements(uae_pdpl_art_29),
    profile_has(Profile, transfer_date),
    profile_get(Profile, transfer_date, Date),
    commencement_status(Date, in_force),
    key_pair(Profile, free_zone_company_or_establishment_with_own_data_protection_legislation, _ - FreeZoneToken),
    free_zone_answer(FreeZoneToken, Profile, Result, Citations).

commencement_status(date(Year, _, _), not_in_force) :-
    implements(uae_pdpl_art_31),
    Year #< 2022.
commencement_status(date(Year, Month, _), not_in_force) :-
    implements(uae_pdpl_art_31),
    Year #= 2022,
    Month #< 1.
commencement_status(date(Year, Month, Day), not_in_force) :-
    implements(uae_pdpl_art_31),
    Year #= 2022,
    Month #= 1,
    Day #< 2.
commencement_status(date(Year, _, _), in_force) :-
    implements(uae_pdpl_art_31),
    Year #> 2022.
commencement_status(date(Year, Month, _), in_force) :-
    implements(uae_pdpl_art_31),
    Year #= 2022,
    Month #> 1.
commencement_status(date(Year, Month, Day), in_force) :-
    implements(uae_pdpl_art_31),
    Year #= 2022,
    Month #= 1,
    Day #>= 2.

free_zone_answer(met, _, needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]), []) :-
    implements(uae_pdpl_art_2_2_g).
free_zone_answer(absent, _, indeterminate([free_zone_company_or_establishment_with_own_data_protection_legislation]), []) :-
    implements(uae_pdpl_art_2_2_g).
free_zone_answer(failed, Profile, Result, Citations) :-
    implements(uae_pdpl_art_2_2_g),
    route_answer(failed, Profile, Result, Citations).
free_zone_answer(unsure, Profile, Result, Citations) :-
    implements(uae_pdpl_art_2_2_g),
    route_answer(unsure, Profile, Result, Citations).

route_answer(FreeZoneToken, Profile, Result, Citations) :-
    route_readings(Profile, Readings),
    pending_keys_with_token(Readings, absent, AbsentKeys),
    absent_answer(AbsentKeys, FreeZoneToken, Readings, Result, Citations).

absent_answer([Key|_], _, _, indeterminate([Key]), []).
absent_answer([], unsure, _, needs_legal_review(open_textured(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - unsure])]), []) :-
    implements(uae_pdpl_art_2_2_g).
absent_answer([], failed, Readings, Result, Citations) :-
    pending_keys_with_token(Readings, unsure, UnsureKeys),
    unsure_answer(UnsureKeys, Readings, Result, Citations).

unsure_answer([Key|_], _, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on([Key - unsure])]), []) :-
    referral_citation(Key, Citation).
unsure_answer([], Readings, Result, Citations) :-
    open_routes(Readings, Routes, RouteCitations),
    settled_answer(Routes, RouteCitations, Result, Citations).

settled_answer([Route|Routes], RouteCitations, routes_open([Route|Routes]), Citations) :-
    implements(uae_pdpl_art_22),
    implements(uae_pdpl_art_23_2),
    implements(uae_pdpl_art_7_4),
    implements(uae_pdpl_art_8_7),
    implements(uae_pdpl_art_13_1_g),
    sort(RouteCitations, Citations).
settled_answer([], _, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]) :-
    implements(uae_pdpl_art_23_1).

route_readings(Profile, Readings) :-
    route_roster(Roster),
    maplist(route_reading(Profile), Roster, Readings).

route_reading(Profile, destination_protection_legislation, Reading) :-
    implements(uae_pdpl_art_22_1),
    implements(uae_pdpl_art_1),
    implements(uae_pdpl_art_1_office),
    read_route(Profile, destination_protection_legislation, Reading).
route_reading(Profile, data_protection_agreement, Reading) :-
    implements(uae_pdpl_art_22_2),
    implements(uae_pdpl_art_1_state),
    implements(uae_pdpl_art_1_office),
    read_route(Profile, data_protection_agreement, Reading).
route_reading(Profile, contract_with_decree_law_measures, Reading) :-
    implements(uae_pdpl_art_23_1_a),
    implements(uae_pdpl_art_23),
    read_route(Profile, contract_with_decree_law_measures, Reading).
route_reading(Profile, explicit_consent, Reading) :-
    implements(uae_pdpl_art_23_1_b),
    implements(uae_pdpl_art_1_consent),
    read_route(Profile, explicit_consent, Reading).
route_reading(Profile, judicial_obligations_and_rights, Reading) :-
    implements(uae_pdpl_art_23_1_c),
    read_route(Profile, judicial_obligations_and_rights, Reading).
route_reading(Profile, contract_with_or_for_data_subject, Reading) :-
    implements(uae_pdpl_art_23_1_d),
    read_route(Profile, contract_with_or_for_data_subject, Reading).
route_reading(Profile, international_judicial_cooperation, Reading) :-
    implements(uae_pdpl_art_23_1_e),
    read_route(Profile, international_judicial_cooperation, Reading).
route_reading(Profile, public_interest, Reading) :-
    implements(uae_pdpl_art_23_1_f),
    read_route(Profile, public_interest, Reading).

read_route(Profile, Route, route_reading(Route, State, Pairs)) :-
    transfer_route(Route, _, Keys, _),
    maplist(key_pair(Profile), Keys, Pairs),
    pairs_state(Pairs, State).

key_pair(Profile, Key, Key - absent) :-
    profile_lacks(Profile, Key).
key_pair(Profile, Key, Key - Token) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    condition_token(Value, Token).

condition_token(true, met).
condition_token(false, failed).
condition_token(unsure, unsure).

pairs_state(Pairs, State) :-
    implements(uae_pdpl_art_22),
    pairs_values(Pairs, Tokens),
    memberd_t(failed, Tokens, HasFailed),
    state_for_failure(HasFailed, Tokens, State).

state_for_failure(true, _, closed).
state_for_failure(false, Tokens, State) :-
    memberd_t(absent, Tokens, HasAbsent),
    memberd_t(unsure, Tokens, HasUnsure),
    either_truth(HasAbsent, HasUnsure, Undecided),
    state_for_undecided(Undecided, State).

either_truth(true, _, true).
either_truth(false, Truth, Truth).

state_for_undecided(true, pending).
state_for_undecided(false, open).

pending_keys_with_token([], _, []).
pending_keys_with_token([route_reading(_, pending, Pairs)|Readings], Token, Keys) :-
    keys_with_token(Pairs, Token, HereKeys),
    pending_keys_with_token(Readings, Token, LaterKeys),
    append(HereKeys, LaterKeys, Keys).
pending_keys_with_token([route_reading(_, open, _)|Readings], Token, Keys) :-
    pending_keys_with_token(Readings, Token, Keys).
pending_keys_with_token([route_reading(_, closed, _)|Readings], Token, Keys) :-
    pending_keys_with_token(Readings, Token, Keys).

keys_with_token([], _, []).
keys_with_token([Key - KeyToken|Pairs], Token, Keys) :-
    if_(KeyToken = Token, Keys = [Key|LaterKeys], Keys = LaterKeys),
    keys_with_token(Pairs, Token, LaterKeys).

open_routes([], [], []).
open_routes([route_reading(Route, open, _)|Readings], [Route|Routes], Citations) :-
    transfer_route(Route, _, _, RouteCitations),
    open_routes(Readings, Routes, LaterCitations),
    append(RouteCitations, LaterCitations, Citations).
open_routes([route_reading(_, closed, _)|Readings], Routes, Citations) :-
    open_routes(Readings, Routes, Citations).
open_routes([route_reading(_, pending, _)|Readings], Routes, Citations) :-
    open_routes(Readings, Routes, Citations).

decide_uae_pdpl_cross_border_transfer(Profile, uae_pdpl_cross_border_transfer_verdict(Result, Citations)) :-
    pdpl_transfer_route_available(Profile, Result, Citations).

uae_pdpl_cross_border_transfer_status(Profile, Status) :-
    decide_uae_pdpl_cross_border_transfer(Profile, uae_pdpl_cross_border_transfer_verdict(Status, _Citations)).

uae_pdpl_cross_border_transfer_decision_resolvable(Profile) :-
    decide_uae_pdpl_cross_border_transfer(Profile, _Verdict).

uae_pdpl_cross_border_transfer_checklist(Profile, [CommencementItem, FreeZoneItem|RouteItems]) :-
    uae_pdpl_cross_border_transfer_input_problems(Profile, []),
    commencement_item(Profile, CommencementItem),
    free_zone_item(Profile, FreeZoneItem),
    route_readings(Profile, Readings),
    maplist(route_item, Readings, RouteItems).

commencement_item(Profile, item(entry_into_force, unknown([transfer_date]), cite(uae_pdpl_art_31))) :-
    profile_lacks(Profile, transfer_date).
commencement_item(Profile, item(entry_into_force, Status, cite(uae_pdpl_art_31))) :-
    profile_has(Profile, transfer_date),
    profile_get(Profile, transfer_date, Date),
    commencement_status(Date, Force),
    force_status(Force, Status).

force_status(in_force, met).
force_status(not_in_force, unmet(not_in_force)).

free_zone_item(Profile, item(free_zone_exclusion, Status, cite(uae_pdpl_art_2_2_g))) :-
    key_pair(Profile, free_zone_company_or_establishment_with_own_data_protection_legislation, _ - Token),
    free_zone_status(Token, Status).

free_zone_status(failed, met).
free_zone_status(met, unmet(not_governed_here)).
free_zone_status(unsure, unknown([free_zone_company_or_establishment_with_own_data_protection_legislation])).
free_zone_status(absent, unknown([free_zone_company_or_establishment_with_own_data_protection_legislation])).

route_item(route_reading(Route, open, _), item(Route, met, Citation)) :-
    transfer_route(Route, Citation, _, _).
route_item(route_reading(Route, closed, _), item(Route, unmet(closed), Citation)) :-
    transfer_route(Route, Citation, _, _).
route_item(route_reading(Route, pending, Pairs), item(Route, unknown(Keys), Citation)) :-
    transfer_route(Route, Citation, _, _),
    keys_with_token(Pairs, absent, AbsentKeys),
    keys_with_token(Pairs, unsure, UnsureKeys),
    append(AbsentKeys, UnsureKeys, Keys).

closed_route_attributes([attribute(destination_has_personal_data_protection_legislation, false), attribute(destination_has_authority_imposing_appropriate_measures, false), attribute(bureau_approved_destination_legislation_case, false), attribute(state_party_to_data_protection_agreement_with_destination, false), attribute(bureau_approved_agreement_case, false), attribute(destination_has_no_data_protection_laws, false), attribute(contract_obligates_recipient_to_adopt_decree_law_measures, false), attribute(contract_provides_for_authority_imposed_appropriate_measures, false), attribute(data_subject_gave_explicit_consent_to_transfer, false), attribute(transfer_does_not_contradict_public_or_security_interest, false), attribute(transfer_necessary_for_obligations_and_rights_before_judicial_entities, false), attribute(transfer_necessary_for_contract_with_or_for_data_subject, false), attribute(transfer_necessary_for_international_judicial_cooperation, false), attribute(transfer_necessary_to_protect_public_interest, false)]).

with_value(Key, Value, Attributes, [attribute(Key, Value)|Rest]) :-
    select(attribute(Key, false), Attributes, Rest).

without_key(Key, Attributes, Rest) :-
    select(attribute(Key, false), Attributes, Rest).

in_force_profile(FreeZoneValue, RouteAttributes, [attribute(transfer_date, date(2024, 5, 1)), attribute(free_zone_company_or_establishment_with_own_data_protection_legislation, FreeZoneValue)|RouteAttributes]).

test(an_absent_date_is_asked_for) :-
    pdpl_transfer_route_available([], indeterminate([transfer_date]), []).
test(the_last_day_of_2021_is_not_in_force) :-
    pdpl_transfer_route_available([attribute(transfer_date, date(2021, 12, 31))], not_in_force, [cite(uae_pdpl_art_31)]).
test(the_first_of_january_2022_is_not_in_force) :-
    pdpl_transfer_route_available([attribute(transfer_date, date(2022, 1, 1))], not_in_force, [cite(uae_pdpl_art_31)]).
test(the_commencement_day_asks_for_the_free_zone) :-
    pdpl_transfer_route_available([attribute(transfer_date, date(2022, 1, 2))], indeterminate([free_zone_company_or_establishment_with_own_data_protection_legislation]), []).
test(a_free_zone_with_its_own_law_is_not_governed_here) :-
    closed_route_attributes(Attributes),
    in_force_profile(true, Attributes, Profile),
    pdpl_transfer_route_available(Profile, needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]), []).
test(every_route_closed_is_none_open) :-
    closed_route_attributes(Attributes),
    in_force_profile(false, Attributes, Profile),
    pdpl_transfer_route_available(Profile, none_open, Citations),
    length(Citations, 10).
test(no_route_keys_asks_for_the_first) :-
    in_force_profile(false, [], Profile),
    pdpl_transfer_route_available(Profile, indeterminate([destination_has_personal_data_protection_legislation]), []).
test(explicit_consent_opens_its_route) :-
    closed_route_attributes(Attributes),
    with_value(data_subject_gave_explicit_consent_to_transfer, true, Attributes, First),
    with_value(transfer_does_not_contradict_public_or_security_interest, true, First, Second),
    in_force_profile(false, Second, Profile),
    pdpl_transfer_route_available(Profile, routes_open([explicit_consent]), Citations),
    Citations == [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)].
test(two_open_routes_are_listed_in_text_order) :-
    closed_route_attributes(Attributes),
    with_value(transfer_necessary_to_protect_public_interest, true, Attributes, First),
    with_value(destination_has_personal_data_protection_legislation, true, First, Second),
    with_value(destination_has_authority_imposing_appropriate_measures, true, Second, Third),
    with_value(bureau_approved_destination_legislation_case, true, Third, Fourth),
    in_force_profile(false, Fourth, Profile),
    pdpl_transfer_route_available(Profile, routes_open([destination_protection_legislation, public_interest]), Citations),
    length(Citations, 4).
test(an_absent_key_of_a_closed_route_is_not_named) :-
    closed_route_attributes(Attributes),
    without_key(destination_has_authority_imposing_appropriate_measures, Attributes, First),
    without_key(bureau_approved_destination_legislation_case, First, Second),
    in_force_profile(false, Second, Profile),
    pdpl_transfer_route_available(Profile, none_open, _).
test(an_absent_key_of_a_pending_route_is_named) :-
    closed_route_attributes(Attributes),
    with_value(destination_has_personal_data_protection_legislation, true, Attributes, First),
    with_value(destination_has_authority_imposing_appropriate_measures, true, First, Second),
    without_key(bureau_approved_destination_legislation_case, Second, Third),
    in_force_profile(false, Third, Profile),
    pdpl_transfer_route_available(Profile, indeterminate([bureau_approved_destination_legislation_case]), []).
test(an_unsure_route_key_is_referred) :-
    closed_route_attributes(Attributes),
    with_value(destination_has_personal_data_protection_legislation, unsure, Attributes, First),
    with_value(destination_has_authority_imposing_appropriate_measures, true, First, Second),
    with_value(bureau_approved_destination_legislation_case, true, Second, Third),
    in_force_profile(false, Third, Profile),
    pdpl_transfer_route_available(Profile, needs_legal_review(open_textured(destination_has_personal_data_protection_legislation, cite(uae_pdpl_art_22_1)), [inputs_relied_on([destination_has_personal_data_protection_legislation - unsure])]), []).
test(an_unsure_free_zone_is_referred_when_nothing_is_missing) :-
    closed_route_attributes(Attributes),
    in_force_profile(unsure, Attributes, Profile),
    pdpl_transfer_route_available(Profile, needs_legal_review(open_textured(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - unsure])]), []).
test(an_unsure_free_zone_still_names_a_missing_key) :-
    in_force_profile(unsure, [], Profile),
    pdpl_transfer_route_available(Profile, indeterminate([destination_has_personal_data_protection_legislation]), []).
test(an_unknown_key_is_an_input_problem) :-
    pdpl_transfer_route_available([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(every_call_gives_one_solution) :-
    closed_route_attributes(Attributes),
    in_force_profile(false, Attributes, Profile),
    findall(Result - Citations, pdpl_transfer_route_available(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(the_checklist_carries_one_cited_row_per_ground) :-
    closed_route_attributes(Attributes),
    in_force_profile(false, Attributes, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    length(Items, 10),
    member(item(entry_into_force, met, cite(uae_pdpl_art_31)), Items),
    member(item(explicit_consent, unmet(closed), cite(uae_pdpl_art_23_1_b)), Items).
test(the_status_projection) :-
    closed_route_attributes(Attributes),
    in_force_profile(false, Attributes, Profile),
    uae_pdpl_cross_border_transfer_status(Profile, none_open).

test(the_commencement_day_is_not_not_in_force, fail) :-
    pdpl_transfer_route_available([attribute(transfer_date, date(2022, 1, 2))], not_in_force, _).
