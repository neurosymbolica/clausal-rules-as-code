% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(uk_gdpr_art_33_1, [label - 'UK GDPR Art 33(1) (notification of a personal data breach to the Commission; the 72 hours; reasons for the delay)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-1', verbatim - 'In the case of a personal data breach, the controller shall without undue delay and, where feasible, not later than 72 hours after having become aware of it, notify the personal data breach to the Commission, unless the personal data breach is unlikely to result in a risk to the rights and freedoms of natural persons. Where the notification under this paragraph is not made within 72 hours, it shall be accompanied by reasons for the delay.']).
citation(uk_gdpr_art_33_2, [label - 'UK GDPR Art 33(2) (notification of the controller by the processor)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-2', verbatim - 'The processor shall notify the controller without undue delay after becoming aware of a personal data breach.']).
citation(uk_gdpr_art_33_3, [label - 'UK GDPR Art 33(3) (minimum content of the notification, chapeau)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-3', verbatim - 'The notification referred to in paragraph 1 shall at least:']).
citation(uk_gdpr_art_33_3_a, [label - 'UK GDPR Art 33(3)(a) (nature of the breach; where possible, categories and approximate numbers)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-3-a', verbatim - 'describe the nature of the personal data breach including where possible, the categories and approximate number of data subjects concerned and the categories and approximate number of personal data records concerned;']).
citation(uk_gdpr_art_33_3_b, [label - 'UK GDPR Art 33(3)(b) (data protection officer or other contact point)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-3-b', verbatim - 'communicate the name and contact details of the data protection officer or other contact point where more information can be obtained;']).
citation(uk_gdpr_art_33_3_c, [label - 'UK GDPR Art 33(3)(c) (likely consequences of the breach)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-3-c', verbatim - 'describe the likely consequences of the personal data breach;']).
citation(uk_gdpr_art_33_3_d, [label - 'UK GDPR Art 33(3)(d) (measures taken or proposed; where appropriate, mitigation measures)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-3-d', verbatim - 'describe the measures taken or proposed to be taken by the controller to address the personal data breach, including, where appropriate, measures to mitigate its possible adverse effects.']).
citation(uk_gdpr_art_33_4, [label - 'UK GDPR Art 33(4) (information provided in phases)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-4', verbatim - 'Where, and in so far as, it is not possible to provide the information at the same time, the information may be provided in phases without undue further delay.']).
citation(uk_gdpr_art_33_5, [label - 'UK GDPR Art 33(5) (documentation of any personal data breach)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-33-5', verbatim - 'The controller shall document any personal data breaches, comprising the facts relating to the personal data breach, its effects and the remedial action taken. That documentation shall enable the Commission to verify compliance with this Article.']).
citation(uk_gdpr_art_34_1, [label - 'UK GDPR Art 34(1) (communication to the data subject where a high risk is likely)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-1', verbatim - 'When the personal data breach is likely to result in a high risk to the rights and freedoms of natural persons, the controller shall communicate the personal data breach to the data subject without undue delay.']).
citation(uk_gdpr_art_34_2, [label - 'UK GDPR Art 34(2) (content of the communication to the data subject; clear and plain language)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-2', verbatim - 'The communication to the data subject referred to in paragraph 1 of this Article shall describe in clear and plain language the nature of the personal data breach and contain at least the information and measures referred to in points (b), (c) and (d) of Article 33(3).']).
citation(uk_gdpr_art_34_3, [label - 'UK GDPR Art 34(3) (communication not required if any condition is met, chapeau)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-3', verbatim - 'The communication to the data subject referred to in paragraph 1 shall not be required if any of the following conditions are met:']).
citation(uk_gdpr_art_34_3_a, [label - 'UK GDPR Art 34(3)(a) (appropriate protection measures applied to the affected data, such as encryption)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-3-a', verbatim - 'the controller has implemented appropriate technical and organisational protection measures, and those measures were applied to the personal data affected by the personal data breach, in particular those that render the personal data unintelligible to any person who is not authorised to access it, such as encryption;']).
citation(uk_gdpr_art_34_3_b, [label - 'UK GDPR Art 34(3)(b) (subsequent measures ensure the high risk is no longer likely to materialise)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-3-b', verbatim - 'the controller has taken subsequent measures which ensure that the high risk to the rights and freedoms of data subjects referred to in paragraph 1 is no longer likely to materialise;']).
citation(uk_gdpr_art_34_3_c, [label - 'UK GDPR Art 34(3)(c) (disproportionate effort; public communication or similar measure instead)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-3-c', verbatim - 'it would involve disproportionate effort. In such a case, there shall instead be a public communication or similar measure whereby the data subjects are informed in an equally effective manner.']).
citation(uk_gdpr_art_34_4, [label - 'UK GDPR Art 34(4) (the Commission may require the communication or decide that a condition of paragraph 3 is met)', ref - 'uk-eur-2016-679-revised-2026-09-30#article-34-4', verbatim - 'If the controller has not already communicated the personal data breach to the data subject, the Commission, having considered the likelihood of the personal data breach resulting in a high risk, may require it to do so or may decide that any of the conditions referred to in paragraph 3 are met.']).
citation(uk_gdpr_art_4_1_a2a, [label - 'UK GDPR Art 4(1)(A2A) definition of the Commission', ref - 'uk-eur-2016-679-revised-2026-09-30#article-4-1-A2A', verbatim - '\x2018\the Commission\x2019\ means the Information Commission (see section 114A of the 2018 Act);']).

test(every_vocabulary_key_is_recorded) :-
    implements(uk_gdpr_art_33_1),
    implements(uk_gdpr_art_33_2),
    implements(uk_gdpr_art_33_3),
    implements(uk_gdpr_art_33_3_a),
    implements(uk_gdpr_art_33_3_b),
    implements(uk_gdpr_art_33_3_c),
    implements(uk_gdpr_art_33_3_d),
    implements(uk_gdpr_art_33_4),
    implements(uk_gdpr_art_33_5),
    implements(uk_gdpr_art_34_1),
    implements(uk_gdpr_art_34_2),
    implements(uk_gdpr_art_34_3),
    implements(uk_gdpr_art_34_3_a),
    implements(uk_gdpr_art_34_3_b),
    implements(uk_gdpr_art_34_3_c),
    implements(uk_gdpr_art_34_4),
    implements(uk_gdpr_art_4_1_a2a).

test(an_unrecorded_key_does_not_implement, fail) :-
    implements(uk_gdpr_art_33).
