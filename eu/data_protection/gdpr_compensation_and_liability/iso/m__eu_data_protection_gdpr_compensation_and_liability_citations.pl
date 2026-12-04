% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2016_679_art_82_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 82(1), right to compensation for material or non-material damage (02016R0679-20160504#parag_082.001)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504', verbatim - 'Any person who has suffered material or non-material damage as a result of an infringement of this Regulation shall have the right to receive compensation from the controller or processor for the damage suffered.']).
citation(eu_reg_2016_679_art_82_2, [label - 'Regulation (EU) 2016/679 (GDPR) Art 82(2), liability of the controller (first sentence) and of the processor (second sentence) (02016R0679-20160504#parag_082.002)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504', verbatim - 'Any controller involved in processing shall be liable for the damage caused by processing which infringes this Regulation. A processor shall be liable for the damage caused by processing only where it has not complied with obligations of this Regulation specifically directed to processors or where it has acted outside or contrary to lawful instructions of the controller.']).
citation(eu_reg_2016_679_art_82_3, [label - 'Regulation (EU) 2016/679 (GDPR) Art 82(3), exemption from liability on proof of being not in any way responsible for the event (02016R0679-20160504#parag_082.003)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504', verbatim - 'A controller or processor shall be exempt from liability under paragraph 2 if it proves that it is not in any way responsible for the event giving rise to the damage.']).
citation(non_responsibility_statement, [label - 'Attested statement under Regulation (EU) 2016/679 (GDPR) Art 82(3) that the party has proved it is not in any way responsible for the event giving rise to the damage (outside fact not_in_any_way_responsible_for_the_event; cross-reference target, not a provision)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504']).

implements(Key) :-
    citation(Key, _).
