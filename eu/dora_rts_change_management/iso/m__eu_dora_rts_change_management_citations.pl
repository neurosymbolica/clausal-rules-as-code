% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2024_1774_art_17_1, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 17(1), lead words and points (a) to (h), including points (c)(i) to (iv) and (d)(i) to (iii) (elements of the ICT change management procedures)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1774 (original OJ text; pinned units 32024R1774#parag_017.001 and 32024R1774#point_017.001_a to 32024R1774#point_017.001_h)', verbatim - 'financial entities shall include in the ICT change management procedures referred to in Article 9(4), point (e), of Regulation (EU) 2022/2554, in respect of all changes to software, hardware, firmware components, systems, or security parameters, all of the following elements']).
citation(eu_reg_2024_1774_art_17_2, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 17(2), first to third subparagraphs and their points (stringent testing after significant changes by central counterparties and central securities depositories; involvement of parties)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1774 (original OJ text; pinned units 32024R1774#parag_017.002 and its points (a) to (c) and (a) to (e))', verbatim - 'After having made significant changes to their ICT systems, central counterparties and central securities depositories shall submit their ICT systems to stringent testing by simulating stressed conditions.']).
citation(eu_reg_2022_2554_art_16_1, [label - 'Regulation (EU) 2022/2554 (DORA) Art 16(1), first subparagraph (entities to which Articles 5 to 15 do not apply)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022R2554 (original OJ text, OJ L 333, 27.12.2022, p. 1; pinned unit 32022R2554#parag_016.001)', verbatim - 'Articles 5 to 15 of this Regulation shall not apply to small and non-interconnected investment firms']).
citation(eu_reg_2024_1774_art_28_1, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 28(1) (the financial entities referred to in DORA Art 16(1) named as subjects of the simplified framework; quoted for reading (2) only, duty deferred)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1774 (original OJ text; pinned unit 32024R1774#parag_028.001)', verbatim - 'The financial entities referred to in Article 16(1) of Regulation (EU) 2022/2554 shall have in place an internal governance and control framework']).

implements(Key) :-
    citation(Key, _).

test(every_result_key_is_recorded) :-
    implements(eu_reg_2024_1774_art_17_1),
    implements(eu_reg_2024_1774_art_17_2),
    implements(eu_reg_2022_2554_art_16_1).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1774_art_16_1).
