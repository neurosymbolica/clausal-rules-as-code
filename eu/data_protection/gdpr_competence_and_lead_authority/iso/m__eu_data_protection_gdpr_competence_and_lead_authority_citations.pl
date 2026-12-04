% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2016_679_art_55_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 55(1), competence on the territory of the authority\'s own Member State', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_055.001)', verbatim - 'Each supervisory authority shall be competent for the performance of the tasks assigned to and the exercise of the powers conferred on it in accordance with this Regulation on the territory of its own Member State.']).
citation(eu_reg_2016_679_art_55_2, [label - 'Regulation (EU) 2016/679 (GDPR) Art 55(2), processing by public authorities or private bodies acting on point (c) or (e) of Article 6(1)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_055.002)', verbatim - 'Where processing is carried out by public authorities or private bodies acting on the basis of point (c) or (e) of Article 6(1), the supervisory authority of the Member State concerned shall be competent. In such cases Article 56 does not apply.']).
citation(eu_reg_2016_679_art_56_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 56(1), the lead supervisory authority of the main or single establishment', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_056.001)', verbatim - 'Without prejudice to Article 55, the supervisory authority of the main establishment or of the single establishment of the controller or processor shall be competent to act as lead supervisory authority for the cross-border processing carried out by that controller or processor in accordance with the procedure provided in Article 60.']).
citation(eu_reg_2016_679_art_56_2, [label - 'Regulation (EU) 2016/679 (GDPR) Art 56(2), the local case: complaint or possible infringement relating only to one Member State', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_056.002)', verbatim - 'By derogation from paragraph 1, each supervisory authority shall be competent to handle a complaint lodged with it or a possible infringement of this Regulation, if the subject matter relates only to an establishment in its Member State or substantially affects data subjects only in its Member State.']).
citation(eu_reg_2016_679_art_56_3, [label - 'Regulation (EU) 2016/679 (GDPR) Art 56(3), informing the lead supervisory authority and its decision', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_056.003)', verbatim - 'In the cases referred to in paragraph 2 of this Article, the supervisory authority shall inform the lead supervisory authority without delay on that matter.']).
citation(eu_reg_2016_679_art_56_4, [label - 'Regulation (EU) 2016/679 (GDPR) Art 56(4), the lead supervisory authority decides to handle the case', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_056.004)', verbatim - 'Where the lead supervisory authority decides to handle the case, the procedure provided in Article 60 shall apply.']).
citation(eu_reg_2016_679_art_56_5, [label - 'Regulation (EU) 2016/679 (GDPR) Art 56(5), the lead supervisory authority decides not to handle the case', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_056.005)', verbatim - 'Where the lead supervisory authority decides not to handle the case, the supervisory authority which informed the lead supervisory authority shall handle it according to Articles 61 and 62.']).
citation(eu_reg_2016_679_art_56_6, [label - 'Regulation (EU) 2016/679 (GDPR) Art 56(6), the lead supervisory authority as sole interlocutor', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit 02016R0679-20160504#parag_056.006)', verbatim - 'The lead supervisory authority shall be the sole interlocutor of the controller or processor for the cross-border processing carried out by that controller or processor.']).

implements(Key) :-
    citation(Key, _).

test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2016_679_art_56_2).

test(a_shortened_key_is_not_implemented, fail) :-
    implements(gdpr_art_56_2).
