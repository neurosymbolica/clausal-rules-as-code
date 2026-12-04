% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(eu_reg_2022_2554_art_19_4, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4), the time limits of the three reports', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj (unit 32022R2554#parag_019.004)', verbatim - 'within the time limits to be laid down in accordance with Article 20, first paragraph, point (a), point (ii), submit the following to the relevant competent authority']).
citation(eu_reg_2022_2554_art_19_4_a, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(a), the initial notification', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj (unit 32022R2554#point_019.004_a)', verbatim - 'an initial notification']).
citation(eu_reg_2022_2554_art_19_4_b, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(b), the intermediate report', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj (unit 32022R2554#point_019.004_b)', verbatim - 'an intermediate report after the initial notification referred to in point (a)']).
citation(eu_reg_2022_2554_art_19_4_c, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(c), the final report', ref - 'https://eur-lex.europa.eu/eli/reg/2022/2554/oj (unit 32022R2554#point_019.004_c)', verbatim - 'a final report, when the root cause analysis has been completed']).
citation(eu_reg_2025_301_art_5_1_a, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(a), time limit of the initial notification (four hours from classification, 24 hours from awareness)', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#point_005.001_a)', verbatim - 'within four hours from the classification of the ICT-related incident as a major ICT-related incident and no later than 24 hours from the moment the financial entity has become aware of the ICT-related incident']).
citation(eu_reg_2025_301_art_5_1_b, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(b), time limit of the intermediate report (72 hours from the initial notification)', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#point_005.001_b)', verbatim - 'at the latest within 72 hours from the submission of the initial notification']).
citation(eu_reg_2025_301_art_5_1_c, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(c), time limit of the final report (one month after the latest intermediate report)', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#point_005.001_c)', verbatim - 'no later than one month after either the submission of the intermediate report, or, where applicable, after the latest updated intermediate report']).
citation(eu_reg_2025_301_art_5_2, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(2), classification as major later than 24 hours after awareness', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#parag_005.002)', verbatim - 'the financial entity shall submit the initial notification within four hours from the classification of the ICT-related incident as a major incident']).
citation(eu_reg_2025_301_art_5_3, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(3), notice of a delay to the competent authority', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#parag_005.003)', verbatim - 'shall inform the competent authority thereof without undue delay, but no later than the respective time limits for the submission of the notification or report, and shall explain the reasons for the delay']).
citation(eu_reg_2025_301_art_5_4, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(4), weekend day or bank holiday: noon of the next working day', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#parag_005.004)', verbatim - 'the financial entity may submit the initial notification, intermediate or final reports by noon of the next working day']).
citation(eu_reg_2025_301_art_5_5, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(5), entities excluded from the weekend and bank holiday rule', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#parag_005.005)', verbatim - 'Paragraph 4 shall not apply for the submission of an initial notification or an intermediate report by credit institutions, central counterparties, operators of trading venues']).
citation(eu_reg_2025_301_art_5_6, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(6), decision of the competent authority disapplying the weekend and bank holiday rule', ref - 'https://eur-lex.europa.eu/eli/reg_del/2025/301/oj (unit 32025R0301#parag_005.006)', verbatim - 'Competent authorities may decide that paragraph 4 shall not apply for the submission of an initial notification or an intermediate report by financial entities']).
citation(eu_reg_1971_1182_art_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 1, reach of the Regulation (save as otherwise provided)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#art_001)', verbatim - 'Save as otherwise provided, this Regulation shall apply to acts of the Council or Commission']).
citation(eu_reg_1971_1182_art_2_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 2(2), definition of working days', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_002.002)', verbatim - 'working days means all days other than public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(1), second sentence, the day of the event not counted in a period in months', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.001)', verbatim - 'the day during which that event occurs or that action takes place shall not be considered as falling within the period in question']).
citation(eu_reg_1971_1182_art_3_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2), lead words, start and end of periods', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.002)', verbatim - 'Subject to the provisions of paragraphs 1 and 4']).
citation(eu_reg_1971_1182_art_3_2_c, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2)(c), end of a period expressed in months', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#point_003.002_c)', verbatim - 'shall end with the expiry of the last hour of whichever day in the last week, month or year is the same day of the week, or falls on the same date, as the day from which the period runs']).
citation(eu_reg_1971_1182_art_3_3, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(3), periods include public holidays, Sundays and Saturdays', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.003)', verbatim - 'The periods concerned shall include public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_4, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(4), last day of a period expressed otherwise than in hours (not applied: displaced by Art 5(4) of Delegated Regulation 2025/301)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.004)', verbatim - 'Where the last day of a period expressed otherwise than in hours is a public holiday, Sunday or Saturday']).

test(every_answer_key_is_recorded) :-
    implements(eu_reg_2025_301_art_5_1_a),
    implements(eu_reg_2025_301_art_5_1_b),
    implements(eu_reg_2025_301_art_5_1_c),
    implements(eu_reg_2025_301_art_5_2),
    implements(eu_reg_2025_301_art_5_3),
    implements(eu_reg_2025_301_art_5_4),
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2_c).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2025_301_art_5).
