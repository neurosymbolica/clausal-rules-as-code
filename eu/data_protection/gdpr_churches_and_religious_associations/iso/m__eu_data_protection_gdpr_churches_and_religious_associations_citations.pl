% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2016_679_art_91_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 91(1)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504', verbatim - 'Where in a Member State, churches and religious associations or communities apply, at the time of entry into force of this Regulation, comprehensive rules relating to the protection of natural persons with regard to processing, such rules may continue to apply, provided that they are brought into line with this Regulation.']).
citation(eu_reg_2016_679_art_91_2, [label - 'Regulation (EU) 2016/679 (GDPR) Art 91(2)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504', verbatim - 'Churches and religious associations which apply comprehensive rules in accordance with paragraph 1 of this Article shall be subject to the supervision of an independent supervisory authority, which may be specific, provided that it fulfils the conditions laid down in Chapter VI of this Regulation.']).
citation(rules_applied_at_entry_into_force_statement, [label - 'Attested statement that the body applied the rules at the time of entry into force of Regulation (EU) 2016/679 (outside fact under Art 91(1))', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504']).
citation(chapter_vi_conditions_statement, [label - 'Attested statement that the specific supervisory authority fulfils the conditions laid down in Chapter VI of Regulation (EU) 2016/679 (outside fact under Art 91(2))', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504']).

implements(Key) :-
    citation(Key, _).
