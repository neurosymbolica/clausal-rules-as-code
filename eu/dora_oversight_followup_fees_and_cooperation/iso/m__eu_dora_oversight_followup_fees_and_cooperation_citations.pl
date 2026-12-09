% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(eu_reg_2022_2554_art_42_1, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(1), first sentence: notification of intention to follow, or reasoned explanation, within 60 calendar days', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'Within 60 calendar days of the receipt of the recommendations issued by the Lead Overseer']).
citation(eu_reg_2022_2554_art_42_2, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(2), first sentence: ground for public disclosure by the Lead Overseer', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'The Lead Overseer shall publicly disclose where a critical ICT third-party service provider fails to notify the Lead Overseer in accordance with paragraph 1']).
citation(eu_reg_2022_2554_art_42_3, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(3), first and second subparagraphs: competent authority informs; financial entity takes the identified risks into account', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'When managing ICT third-party risk, financial entities shall take into account the risks referred to in the first subparagraph.']).
citation(eu_reg_2022_2554_art_42_4, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(4): notification of the possibility of a decision, 60 calendar days', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'it shall notify the financial entity of the possibility of a decision being taken, within 60 calendar days of the receipt of such notification']).
citation(eu_reg_2022_2554_art_42_6, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(6), first and second sentences: decision requiring suspension or termination', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'take a decision requiring financial entities to temporarily suspend, either in part or completely, the use or deployment of a service provided by the critical ICT third-party service provider']).
citation(eu_reg_2022_2554_art_42_8, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(8), closing words: necessary period of time to adjust contractual arrangements', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'Competent authorities shall grant financial entities the necessary period of time to enable them to adjust the contractual arrangements with critical ICT third-party service providers']).
citation(eu_reg_2022_2554_art_42_9, [label - 'Regulation (EU) 2022/2554 (DORA) Art 42(9), second sentence: full cooperation of the provider with the financial entities impacted', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'shall fully cooperate with the financial entities impacted, in particular in the context of the process of suspension or termination of their contractual arrangements']).
citation(eu_reg_2022_2554_art_43_1, [label - 'Regulation (EU) 2022/2554 (DORA) Art 43(1): oversight fees charged to critical ICT third-party service providers', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'shall cover all costs derived from the execution of the duties set out in this Section and shall be proportionate to its turnover']).
citation(eu_reg_2024_1505_art_2_1, [label - 'Delegated Regulation (EU) 2024/1505 Art 2(1): applicable turnover, Union revenues from listed ICT services to financial entities', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'the turnover of a critical ICT third-party service provider shall be its revenues generated in the Union']).
citation(eu_reg_2024_1505_art_2_2, [label - 'Delegated Regulation (EU) 2024/1505 Art 2(2): audited figures for year n-2 due by 31 December of year n-1', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'Critical ICT third-party service providers shall provide those figures to the Lead Overseer by 31 December each year.']).
citation(eu_reg_2024_1505_art_2_3, [label - 'Delegated Regulation (EU) 2024/1505 Art 2(3), first to third sentences: wider turnover where audited figures are not provided', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'the Lead Overseer shall consider the worldwide turnover irrespective of the type of clients of the critical ICT third-party service provider']).
citation(eu_reg_2024_1505_art_2_4, [label - 'Delegated Regulation (EU) 2024/1505 Art 2(4): conversion of revenues into euro', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'using the average euro foreign exchange rate applicable to the period during which the revenues were recorded, as published by the European Central Bank']).
citation(eu_reg_2024_1505_art_3_1, [label - 'Delegated Regulation (EU) 2024/1505 Art 3(1): annual oversight fee, overall annual costs estimated adjusted by the turnover coefficient', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'shall be the overall annual costs estimated referred to in Article 1 adjusted by the turnover coefficient referred to in paragraph 2']).
citation(eu_reg_2024_1505_art_3_2, [label - 'Delegated Regulation (EU) 2024/1505 Art 3(2): the turnover coefficient', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'the turnover coefficient shall be based on the applicable turnover referred to in Article 2']).
citation(eu_reg_2024_1505_art_3_3, [label - 'Delegated Regulation (EU) 2024/1505 Art 3(3): minimum annual oversight fee of EUR 50 000', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'In no case shall the critical ICT third-party service provider pay an annual oversight fee that is less than']).
citation(eu_reg_2024_1505_art_4_1, [label - 'Delegated Regulation (EU) 2024/1505 Art 4(1): fees for the first published list split equally', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'the oversight fees shall be equally split among the designated critical ICT third-party service providers']).
citation(eu_reg_2024_1505_art_4_2, [label - 'Delegated Regulation (EU) 2024/1505 Art 4(2): fixed oversight fee in the first year of designation, pro rata to the days', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'multiplied by the number of calendar days from the designation of the ICT third-party service provider as critical until the end of that year and divided by the total number of days in that year']).
citation(eu_reg_2024_1505_art_4_3, [label - 'Delegated Regulation (EU) 2024/1505 Art 4(3): fixed opt-in fee, not reimbursed', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'The recipient ESA shall not reimburse that fixed opt-in fee where the request to be designated as critical is rejected or withdrawn']).
citation(eu_reg_2024_1505_art_5_1, [label - 'Delegated Regulation (EU) 2024/1505 Art 5(1): payment of the oversight fees to the Lead Overseer on an annual basis', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'to the Lead Overseer on an annual basis']).
citation(eu_reg_2024_1505_art_5_3, [label - 'Delegated Regulation (EU) 2024/1505 Art 5(3): single instalment, by 30 April or by 31 December', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'shall pay the debit note by 30 April of that year']).
citation(eu_reg_2024_1505_art_5_4, [label - 'Delegated Regulation (EU) 2024/1505 Art 5(4): default interest on late payment', ref - 'https://eur-lex.europa.eu/eli/reg_del/2024/1505/oj', verbatim - 'Any late payment shall incur the default interest laid down in Article 99']).

test(every_query_citation_is_recorded) :-
    implements(eu_reg_2022_2554_art_42_1),
    implements(eu_reg_2022_2554_art_42_9),
    implements(eu_reg_2022_2554_art_43_1),
    implements(eu_reg_2024_1505_art_2_4),
    implements(eu_reg_2024_1505_art_4_3),
    implements(eu_reg_2024_1505_art_5_4).

test(an_unrecorded_key_does_not_implement, fail) :-
    implements(eu_reg_2022_2554_art_42_5).
