% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(uk_gdpr_art_3_1, [label - 'UK GDPR Art 3(1) territorial scope: processing in the context of the activities of an establishment in the United Kingdom', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/3', verbatim - 'This Regulation applies to the processing of personal data in the context of the activities of an establishment of a controller or a processor in the United Kingdom, regardless of whether the processing takes place in the United Kingdom or not.']).
citation(uk_gdpr_art_3_2, [label - 'UK GDPR Art 3(2) territorial scope: relevant processing by a controller or processor not established in the United Kingdom', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/3', verbatim - 'This Regulation applies to the relevant processing of personal data of data subjects who are in the United Kingdom by a controller or processor not established in the United Kingdom, where the processing activities are related to:']).
citation(uk_gdpr_art_3_2_a, [label - 'UK GDPR Art 3(2)(a) offering of goods or services to data subjects in the United Kingdom', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/3', verbatim - 'the offering of goods or services, irrespective of whether a payment of the data subject is required, to such data subjects in the United Kingdom; or']).
citation(uk_gdpr_art_3_2_b, [label - 'UK GDPR Art 3(2)(b) monitoring of behaviour within the United Kingdom', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/3', verbatim - 'the monitoring of their behaviour as far as their behaviour takes place within the United Kingdom.']).
citation(uk_gdpr_art_3_2a, [label - 'UK GDPR Art 3(2A) definition of relevant processing of personal data', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/3', verbatim - 'means processing to which this Regulation applies, other than processing described in Article 2(1)(a) or (b) or (1A).']).
citation(uk_gdpr_art_3_3, [label - 'UK GDPR Art 3(3) territorial scope: controller in a place where domestic law applies by virtue of public international law', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/3', verbatim - 'This Regulation applies to the processing of personal data by a controller not established in the United Kingdom, but in a place where domestic law applies by virtue of public international law.']).
citation(uk_gdpr_art_27_1, [label - 'UK GDPR Art 27(1) duty to designate in writing a representative in the United Kingdom', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/27', verbatim - 'Where Article 3(2) applies, the controller or the processor shall designate in writing a representative in the United Kingdom.']).
citation(uk_gdpr_art_27_2, [label - 'UK GDPR Art 27(2) exemptions from the duty to designate a representative', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/27', verbatim - 'The obligation laid down in paragraph 1 of this Article shall not apply to:']).
citation(uk_gdpr_art_27_2_a, [label - 'UK GDPR Art 27(2)(a) exemption for occasional processing unlikely to result in a risk', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/27', verbatim - 'processing which is occasional, does not include, on a large scale, processing of special categories of data as referred to in Article 9(1) or processing of personal data relating to criminal convictions and offences referred to in Article 10, and is unlikely to result in a risk to the rights and freedoms of natural persons, taking into account the nature, context, scope and purposes of the processing; or']).
citation(uk_gdpr_art_27_2_b, [label - 'UK GDPR Art 27(2)(b) exemption for a public authority or body', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/27', verbatim - 'a public authority or body.']).
citation(uk_gdpr_art_27_4, [label - 'UK GDPR Art 27(4) mandate of the representative to be addressed on all issues related to processing', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/27', verbatim - 'The representative shall be mandated by the controller or processor to be addressed in addition to or instead of the controller or the processor by, in particular, the Commission and data subjects, on all issues related to processing, for the purposes of ensuring compliance with this Regulation.']).
citation(uk_gdpr_art_27_5, [label - 'UK GDPR Art 27(5) designation without prejudice to legal actions against the controller or processor', ref - 'https://www.legislation.gov.uk/eur/2016/679/article/27', verbatim - 'The designation of a representative by the controller or processor shall be without prejudice to legal actions which could be initiated against the controller or the processor themselves.']).

implements(Key) :-
    citation(Key, _).

test(every_answer_key_is_recorded) :-
    implements(uk_gdpr_art_3_1),
    implements(uk_gdpr_art_3_2),
    implements(uk_gdpr_art_3_3),
    implements(uk_gdpr_art_27_1),
    implements(uk_gdpr_art_27_2),
    implements(uk_gdpr_art_27_2_a),
    implements(uk_gdpr_art_27_2_b),
    implements(uk_gdpr_art_27_4).
test(every_referral_key_is_recorded) :-
    implements(uk_gdpr_art_3_2a),
    implements(uk_gdpr_art_3_2_a),
    implements(uk_gdpr_art_3_2_b),
    implements(uk_gdpr_art_27_5).

test(a_misspelt_key_is_not_recorded, fail) :-
    implements(uk_gdpr_art_27_3).
