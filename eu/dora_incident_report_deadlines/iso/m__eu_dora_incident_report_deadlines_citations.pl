% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2022_2554_art_19_4, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4), lead words (the reports and the time limits laid down under Article 20)', ref - '32022R2554#parag_019.004, OJ L 333, 27.12.2022, https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'within the time limits to be laid down in accordance with Article 20']).
citation(eu_reg_2022_2554_art_19_4_a, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(a) (the initial notification)', ref - '32022R2554#point_019.004_a, OJ L 333, 27.12.2022, https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'an initial notification']).
citation(eu_reg_2022_2554_art_19_4_b, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(b) (the intermediate report)', ref - '32022R2554#point_019.004_b, OJ L 333, 27.12.2022, https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'an intermediate report after the initial notification referred to in point (a)']).
citation(eu_reg_2022_2554_art_19_4_c, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(c) (the final report)', ref - '32022R2554#point_019.004_c, OJ L 333, 27.12.2022, https://eur-lex.europa.eu/eli/reg/2022/2554/oj', verbatim - 'a final report, when the root cause analysis has been completed']).
citation(eu_reg_2025_301_art_5_1_lead_words, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1), lead words (the three reports are submitted within the time limits of points (a) to (c))', ref - '32025R0301#parag_005.001, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'Financial entities shall submit the initial notification and the intermediate and final reports as referred to in Article 19(4), points (a), (b) and (c), of Regulation (EU) 2022/2554 within the following time limits']).
citation(eu_reg_2025_301_art_5_1_a, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(a) (time limit of the initial notification: four hours from classification, no later than 24 hours from awareness)', ref - '32025R0301#point_005.001_a, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'within four hours from the classification of the ICT-related incident as a major ICT-related incident and no later than 24 hours from the moment the financial entity has become aware of the ICT-related incident']).
citation(eu_reg_2025_301_art_5_1_b, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(b), first sentence (time limit of the intermediate report: 72 hours from the submission of the initial notification)', ref - '32025R0301#point_005.001_b, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'at the latest within 72 hours from the submission of the initial notification']).
citation(eu_reg_2025_301_art_5_1_c, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(c) (time limit of the final report: one month after the latest intermediate report)', ref - '32025R0301#point_005.001_c, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'no later than one month after either the submission of the intermediate report, or, where applicable, after the latest updated intermediate report']).
citation(eu_reg_2025_301_art_5_2, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(2) (classification as major later than 24 hours after awareness: four hours from the classification)', ref - '32025R0301#parag_005.002, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'the financial entity shall submit the initial notification within four hours from the classification of the ICT-related incident as a major incident']).
citation(eu_reg_2025_301_art_5_4, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(4) (a time limit falling on a weekend day or a bank holiday: noon of the next working day)', ref - '32025R0301#parag_005.004, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'may submit the initial notification, intermediate or final reports by noon of the next working day']).
citation(eu_reg_2025_301_art_5_5, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(5) (entities excluded from Art 5(4) for the initial notification and the intermediate report)', ref - '32025R0301#parag_005.005, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'Paragraph 4 shall not apply for the submission of an initial notification or an intermediate report by credit institutions, central counterparties, operators of trading venues']).
citation(eu_reg_2025_301_art_5_6, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(6) (decision of the competent authority taking a significant or systemic entity out of Art 5(4))', ref - '32025R0301#parag_005.006, https://eur-lex.europa.eu/eli/reg_del/2025/301/oj', verbatim - 'Competent authorities may decide that paragraph 4 shall not apply for the submission of an initial notification or an intermediate report']).
citation(eu_reg_1971_1182_art_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 1 (reach of the Regulation, save as otherwise provided)', ref - '31971R1182#art_001, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'Save as otherwise provided, this Regulation shall apply to acts of the Council or Commission']).
citation(eu_reg_1971_1182_art_2_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 2(2) (definition of working days)', ref - '31971R1182#parag_002.002, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'working days means all days other than public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(1), second sentence (the day of the event is not counted in a period of months)', ref - '31971R1182#parag_003.001, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'the day during which that event occurs or that action takes place shall not be considered as falling within the period in question']).
citation(eu_reg_1971_1182_art_3_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2), lead words (start and end of periods)', ref - '31971R1182#parag_003.002, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'Subject to the provisions of paragraphs 1 and 4']).
citation(eu_reg_1971_1182_art_3_2_c, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2)(c) (end of a period expressed in months, with the month-end rule)', ref - '31971R1182#point_003.002_c, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'shall end with the expiry of the last hour of whichever day in the last week, month or year is the same day of the week, or falls on the same date, as the day from which the period runs']).
citation(eu_reg_1971_1182_art_3_3, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(3) (periods include public holidays, Sundays and Saturdays)', ref - '31971R1182#parag_003.003, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'The periods concerned shall include public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_4, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(4) (a period expressed otherwise than in hours ending on a holiday; read, not applied)', ref - '31971R1182#parag_003.004, OJ L 124, 8.6.1971, https://eur-lex.europa.eu/eli/reg/1971/1182/oj', verbatim - 'Where the last day of a period expressed otherwise than in hours is a public holiday, Sunday or Saturday']).

implements(Key) :-
    citation(Key, _).

test(an_answer_key_is_recorded) :-
    implements(eu_reg_2025_301_art_5_4).
test(a_marker_key_is_recorded) :-
    implements(eu_reg_1971_1182_art_3_3).
test(the_lead_words_marker_is_recorded) :-
    implements(eu_reg_2025_301_art_5_1_lead_words).
test(each_key_is_recorded_once) :-
    findall(Key, citation(Key, _), Keys),
    sort(Keys, Distinct),
    length(Keys, Count),
    length(Distinct, Count).

test(a_shortened_key_is_not_recorded, fail) :-
    implements(eu_reg_2025_301_art_5).
