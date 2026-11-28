% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_dir_2002_58_art_2_a, [label - 'Directive 2002/58/EC Art 2, second paragraph, point (a) definition of user', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art2_a)', verbatim - 'means any natural person using a publicly available electronic communications service, for private or business purposes, without necessarily having subscribed to this service']).
citation(eu_dir_2002_58_art_2_b, [label - 'Directive 2002/58/EC Art 2, second paragraph, point (b) definition of traffic data', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art2_b)', verbatim - 'means any data processed for the purpose of the conveyance of a communication on an electronic communications network or for the billing thereof']).
citation(eu_dir_2002_58_art_2_d, [label - 'Directive 2002/58/EC Art 2, second paragraph, point (d) definition of communication', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art2_d)', verbatim - 'means any information exchanged or conveyed between a finite number of parties by means of a publicly available electronic communications service']).
citation(eu_dir_2002_58_art_2_f, [label - 'Directive 2002/58/EC Art 2, second paragraph, point (f) definition of consent', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art2_f)', verbatim - 'by a user or subscriber corresponds to the data subject']).
citation(eu_dir_2002_58_art_3, [label - 'Directive 2002/58/EC Art 3 (services concerned)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art3_t1)', verbatim - 'This Directive shall apply to the processing of personal data in connection with the provision of publicly available electronic communications services in public communications networks in the Community, including public communications networks supporting data collection and identification devices.']).
citation(eu_dir_2002_58_art_5_1, [label - 'Directive 2002/58/EC Art 5(1) (confidentiality of the communications)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art5_p1)', verbatim - 'In particular, they shall prohibit listening, tapping, storage or other kinds of interception or surveillance of communications and the related traffic data by persons other than users, without the consent of the users concerned, except when legally authorised to do so in accordance with Article 15(1).']).
citation(eu_dir_2002_58_art_5_2, [label - 'Directive 2002/58/EC Art 5(2) (legally authorised business recording)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art5_p2)', verbatim - 'Paragraph 1 shall not affect any legally authorised recording of communications and the related traffic data when carried out in the course of lawful business practice for the purpose of providing evidence of a commercial transaction or of any other business communication.']).
citation(eu_dir_2002_58_art_15_1, [label - 'Directive 2002/58/EC Art 15(1) (restrictions by national legislative measures)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219 (unit 02002L0058-20091219#art15_p1)', verbatim - 'Member States may adopt legislative measures to restrict the scope of the rights and obligations provided for in Article 5, Article 6, Article 8(1), (2), (3) and (4), and Article 9 of this Directive when such restriction constitutes a necessary, appropriate and proportionate measure within a democratic society']).

implements(Key) :-
    citation(Key, _).

test(every_load_bearing_key_is_recorded) :-
    implements(eu_dir_2002_58_art_3),
    implements(eu_dir_2002_58_art_5_1),
    implements(eu_dir_2002_58_art_5_2),
    implements(eu_dir_2002_58_art_15_1).
test(every_definition_key_is_recorded) :-
    implements(eu_dir_2002_58_art_2_a),
    implements(eu_dir_2002_58_art_2_b),
    implements(eu_dir_2002_58_art_2_d),
    implements(eu_dir_2002_58_art_2_f).
test(eight_records) :-
    findall(Key, citation(Key, _), Keys),
    length(Keys, 8).

test(an_unrecorded_key_does_not_implement, fail) :-
    implements(eu_dir_2002_58_art_5_3).
