% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_dir_2014_24_art_58_1, [label - 'Directive 2014/24/EU Art 58(1), first and second subparagraphs (selection criteria; only criteria of paragraphs 2, 3 and 4; appropriate, related and proportionate)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'Contracting authorities may only impose criteria referred to in paragraphs 2, 3 and 4 on economic operators as requirements for participation. They shall limit any requirements to those that are appropriate to ensure that a candidate or tenderer has the legal and financial capacities and the technical and professional abilities to perform the contract to be awarded. All requirements shall be related and proportionate to the subject-matter of the contract.']).
citation(eu_dir_2014_24_art_58_1_a, [label - 'Directive 2014/24/EU Art 58(1)(a) (suitability to pursue the professional activity)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'suitability to pursue the professional activity']).
citation(eu_dir_2014_24_art_58_1_b, [label - 'Directive 2014/24/EU Art 58(1)(b) (economic and financial standing)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'economic and financial standing']).
citation(eu_dir_2014_24_art_58_1_c, [label - 'Directive 2014/24/EU Art 58(1)(c) (technical and professional ability)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'technical and professional ability']).
citation(eu_dir_2014_24_art_58_2, [label - 'Directive 2014/24/EU Art 58(2), first and second sentences (professional or trade registers under Annex XI; services authorisation or membership in the country of origin)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'In procurement procedures for services, in so far as economic operators have to possess a particular authorisation or to be members of a particular organisation in order to be able to perform in their country of origin the service concerned, the contracting authority may require them to prove that they hold such authorisation or membership.']).
citation(eu_dir_2014_24_art_58_3, [label - 'Directive 2014/24/EU Art 58(3), first to sixth subparagraphs (economic and financial standing; turnover ceiling of two times the estimated contract value; main reasons; ratios; lots; framework agreements; dynamic purchasing systems)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'The minimum yearly turnover that economic operators are required to have shall not exceed two times the estimated contract value, except in duly justified cases such as relating to the special risks attached to the nature of the works, services or supplies. The contracting authority shall indicate the main reasons for such a requirement in the procurement documents or the individual report referred to in Article 84. The ratio, for instance, between assets and liabilities may be taken into consideration where the contracting authority specifies the methods and criteria for such consideration in the procurement documents. Such methods and criteria shall be transparent, objective and non-discriminatory.']).
citation(eu_dir_2014_24_art_58_4, [label - 'Directive 2014/24/EU Art 58(4), first to fourth sentences (human and technical resources; experience by references; conflicting interests; skills, efficiency, experience and reliability)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'Contracting authorities may require, in particular, that economic operators have a sufficient level of experience demonstrated by suitable references from contracts performed in the past. A contracting authority may assume that an economic operator does not possess the required professional abilities where the contracting authority has established that the economic operator has conflicting interests which may negatively affect the performance of the contract.']).
citation(eu_dir_2014_24_art_58_5, [label - 'Directive 2014/24/EU Art 58(5) (conditions of participation and means of proof indicated in the contract notice or the invitation to confirm interest)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014L0024-20260101', verbatim - 'Contracting authorities shall indicate the required conditions of participation which may be expressed as minimum levels of ability, together with the appropriate means of proof, in the contract notice or in the invitation to confirm interest.']).

implements(Key) :-
    citation(Key, _).

test(every_lexicon_key_is_recorded) :-
    implements(eu_dir_2014_24_art_58_1),
    implements(eu_dir_2014_24_art_58_1_a),
    implements(eu_dir_2014_24_art_58_1_b),
    implements(eu_dir_2014_24_art_58_1_c),
    implements(eu_dir_2014_24_art_58_2),
    implements(eu_dir_2014_24_art_58_3),
    implements(eu_dir_2014_24_art_58_4),
    implements(eu_dir_2014_24_art_58_5).
test(eight_keys_are_recorded) :-
    findall(Key, citation(Key, _), Keys),
    length(Keys, 8).

test(an_unrecorded_key_does_not_implement, fail) :-
    implements(eu_dir_2014_24_art_58_6).
