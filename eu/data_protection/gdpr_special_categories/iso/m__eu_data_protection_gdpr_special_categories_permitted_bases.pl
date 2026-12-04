% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [decide_permitted_bases/2, permitted_bases_status/2, permitted_bases_checklist/2, permitted_bases_decision_resolvable/1, permitted_bases_status_values/1, permitted_bases/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_citations, [implements/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_special_category_processing/2]).
:- use_module(library(reif), [memberd_t/3]).

permitted_bases_status_values([art9_2_a, art9_2_b, art9_2_c, art9_2_d, art9_2_e, art9_2_f, art9_2_g, art9_2_h, art9_2_i, art9_2_j, art10_official_authority, art10_authorised_by_law, not_special_category_data]).

base_row(art9_2_a, cite(eu_reg_2016_679_art_9_2_a)).
base_row(art9_2_b, cite(eu_reg_2016_679_art_9_2_b)).
base_row(art9_2_c, cite(eu_reg_2016_679_art_9_2_c)).
base_row(art9_2_d, cite(eu_reg_2016_679_art_9_2_d)).
base_row(art9_2_e, cite(eu_reg_2016_679_art_9_2_e)).
base_row(art9_2_f, cite(eu_reg_2016_679_art_9_2_f)).
base_row(art9_2_g, cite(eu_reg_2016_679_art_9_2_g)).
base_row(art9_2_h, cite(eu_reg_2016_679_art_9_2_h)).
base_row(art9_2_i, cite(eu_reg_2016_679_art_9_2_i)).
base_row(art9_2_j, cite(eu_reg_2016_679_art_9_2_j)).
base_row(art10_official_authority, cite(eu_reg_2016_679_art_10)).
base_row(art10_authorised_by_law, cite(eu_reg_2016_679_art_10)).
base_row(not_special_category_data, cite(eu_reg_2016_679_art_9_1)).

bases_for_status(eligible, VerdictBases, VerdictBases) :-
    implements(eu_reg_2016_679_art_9_2).
bases_for_status(Status, _, []) :-
    implements(eu_reg_2016_679_art_9_1),
    dif(Status, eligible).

decide_permitted_bases(Profile, permitted_bases_verdict(Status, Bases, Citations)) :-
    implements(eu_reg_2016_679_art_9_1),
    decide_special_category_processing(Profile, special_category_verdict(Status, VerdictBases, _Conditions, Citations)),
    bases_for_status(Status, VerdictBases, Bases).

permitted_bases(Profile, Bases) :-
    decide_permitted_bases(Profile, permitted_bases_verdict(_Status, Bases, _Citations)).

permitted_bases_status(Profile, Status) :-
    decide_permitted_bases(Profile, permitted_bases_verdict(Status, _Bases, _Citations)).

permitted_bases_checklist(Profile, Items) :-
    decide_permitted_bases(Profile, permitted_bases_verdict(_Status, Bases, _Citations)),
    permitted_bases_status_values(Roster),
    maplist(base_item(Bases), Roster, Items).

base_item(Bases, Base, item(Base, Status, Citation)) :-
    implements(eu_reg_2016_679_art_9_1),
    base_row(Base, Citation),
    memberd_t(Base, Bases, ReliedOn),
    base_item_status(ReliedOn, Status).

base_item_status(true, met).
base_item_status(false, unmet(not_relied_on)).

permitted_bases_decision_resolvable(Profile) :-
    decide_permitted_bases(Profile, _Verdict).

neutral_items([attribute(reveals_racial_or_ethnic_origin, false), attribute(reveals_political_opinions, false), attribute(reveals_religious_or_philosophical_beliefs, false), attribute(reveals_trade_union_membership, false), attribute(concerns_sex_life_or_sexual_orientation, false), attribute(genetic_data_present, false), attribute(biometric_data_present, false)]).

consent_profile(Extra, Profile) :-
    neutral_items(Neutral),
    append(Extra, [attribute(concerns_health, true), attribute(exception_claimed, art9_2_a), attribute(explicit_consent_given, true), attribute(consent_purposes_specified, true), attribute(consent_satisfies_definition, true)|Neutral], Profile).

test(explicit_consent_permits_point_a) :-
    consent_profile([attribute(criminal_offence_data_present, false)], Profile),
    permitted_bases(Profile, [art9_2_a]).
test(explicit_consent_has_exactly_one_answer) :-
    consent_profile([attribute(criminal_offence_data_present, false)], Profile),
    findall(Bases, permitted_bases(Profile, Bases), Answers),
    Answers == [[art9_2_a]].
test(both_articles_give_the_article_9_base_first) :-
    consent_profile([attribute(criminal_offence_data_present, true), attribute(processing_under_official_authority_control, true)], Profile),
    permitted_bases(Profile, [art9_2_a, art10_official_authority]).
test(no_special_category_data_is_its_own_base) :-
    neutral_items(Neutral),
    permitted_bases([attribute(concerns_health, false), attribute(criminal_offence_data_present, false)|Neutral], [not_special_category_data]).
test(health_data_without_a_claim_permits_no_base) :-
    neutral_items(Neutral),
    permitted_bases([attribute(concerns_health, true), attribute(criminal_offence_data_present, false)|Neutral], []).
test(health_data_without_a_claim_is_ineligible) :-
    neutral_items(Neutral),
    permitted_bases_status([attribute(concerns_health, true), attribute(criminal_offence_data_present, false)|Neutral], ineligible).
test(an_open_profile_permits_no_base) :-
    permitted_bases([], []).
test(input_problems_permit_no_base) :-
    permitted_bases([attribute(colour, red)], []).
test(input_problems_status) :-
    permitted_bases_status([attribute(colour, red)], input_problems([unknown_key(colour)])).
test(the_checklist_marks_the_base_relied_on) :-
    consent_profile([attribute(criminal_offence_data_present, false)], Profile),
    permitted_bases_checklist(Profile, Items),
    member(item(art9_2_a, met, cite(eu_reg_2016_679_art_9_2_a)), Items),
    member(item(art9_2_b, unmet(not_relied_on), cite(eu_reg_2016_679_art_9_2_b)), Items),
    length(Items, 13).
test(every_base_has_a_row) :-
    permitted_bases_status_values(Roster),
    maplist(base_row, Roster, _).

test(explicit_consent_does_not_permit_nothing, fail) :-
    consent_profile([attribute(criminal_offence_data_present, false)], Profile),
    permitted_bases(Profile, []).
test(an_open_profile_is_not_eligible, fail) :-
    permitted_bases_status([], eligible).
test(the_checklist_does_not_mark_an_unclaimed_base, fail) :-
    consent_profile([attribute(criminal_offence_data_present, false)], Profile),
    permitted_bases_checklist(Profile, Items),
    member(item(art9_2_b, met, _), Items).
