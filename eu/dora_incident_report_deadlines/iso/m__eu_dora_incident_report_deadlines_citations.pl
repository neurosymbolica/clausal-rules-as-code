% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1, citation_vocabulary/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2022_2554_art_19_4, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)', ref - 'CELEX 32022R2554, unit parag_019.004 (OJ L 333, 27.12.2022)', verbatim - 'within the time limits to be laid down in accordance with Article 20, first paragraph, point (a), point (ii)']).
citation(eu_reg_2022_2554_art_19_4_a, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(a), initial notification', ref - 'CELEX 32022R2554, unit point_019.004_a (OJ L 333, 27.12.2022)', verbatim - 'an initial notification']).
citation(eu_reg_2022_2554_art_19_4_b, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(b), intermediate report', ref - 'CELEX 32022R2554, unit point_019.004_b (OJ L 333, 27.12.2022)', verbatim - 'an intermediate report after the initial notification referred to in point (a)']).
citation(eu_reg_2022_2554_art_19_4_c, [label - 'Regulation (EU) 2022/2554 (DORA) Art 19(4)(c), final report', ref - 'CELEX 32022R2554, unit point_019.004_c (OJ L 333, 27.12.2022)', verbatim - 'a final report, when the root cause analysis has been completed']).
citation(eu_reg_2025_301_art_5_1, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1), lead words (the time limits)', ref - 'CELEX 32025R0301, unit parag_005.001', verbatim - 'within the following time limits']).
citation(eu_reg_2025_301_art_5_1_a, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(a), initial notification: four hours from classification and 24 hours from awareness', ref - 'CELEX 32025R0301, unit point_005.001_a', verbatim - 'no later than 24 hours from the moment the financial entity has become aware of the']).
citation(eu_reg_2025_301_art_5_1_b, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(b), intermediate report: 72 hours from the initial notification', ref - 'CELEX 32025R0301, unit point_005.001_b', verbatim - 'at the latest within 72 hours from the submission of the initial notification']).
citation(eu_reg_2025_301_art_5_1_c, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(1)(c), final report: one month after the latest intermediate report', ref - 'CELEX 32025R0301, unit point_005.001_c', verbatim - 'no later than one month after either the submission of the intermediate report']).
citation(eu_reg_2025_301_art_5_2, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(2), classification as major later than 24 hours after awareness', ref - 'CELEX 32025R0301, unit parag_005.002', verbatim - 'the financial entity shall submit the initial notification within four hours from the classification of the']).
citation(eu_reg_2025_301_art_5_3, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(3), notice of a delay to the competent authority', ref - 'CELEX 32025R0301, unit parag_005.003', verbatim - 'shall inform the competent authority thereof without undue delay, but no later than the respective time limits for the submission of the notification or report, and shall explain the reasons for the delay']).
citation(eu_reg_2025_301_art_5_4, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(4), weekend day or bank holiday: noon of the next working day', ref - 'CELEX 32025R0301, unit parag_005.004', verbatim - 'the financial entity may submit the initial notification, intermediate or final reports by noon of the next working day']).
citation(eu_reg_2025_301_art_5_5, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(5), entities excluded from the weekend and bank holiday rule', ref - 'CELEX 32025R0301, unit parag_005.005', verbatim - 'Paragraph 4 shall not apply for the submission of an initial notification or an intermediate report by credit institutions']).
citation(eu_reg_2025_301_art_5_6, [label - 'Commission Delegated Regulation (EU) 2025/301 Art 5(6), decision of the competent authority excluding the weekend and bank holiday rule', ref - 'CELEX 32025R0301, unit parag_005.006', verbatim - 'Competent authorities may decide that paragraph 4 shall not apply for the submission of an initial notification or an intermediate report by financial entities']).
citation(eu_reg_1971_1182_art_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 1, reach of the Regulation (save as otherwise provided)', ref - 'CELEX 31971R1182, unit art_001 (OJ L 124, 8.6.1971)', verbatim - 'Save as otherwise provided, this Regulation shall apply to acts of the Council or Commission']).
citation(eu_reg_1971_1182_art_2_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 2(2), definition of working days', ref - 'CELEX 31971R1182, unit parag_002.002 (OJ L 124, 8.6.1971)', verbatim - 'working days means all days other than public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(1), second sentence: the day of the event is not counted', ref - 'CELEX 31971R1182, unit parag_003.001 (OJ L 124, 8.6.1971)', verbatim - 'the day during which that event occurs or that action takes place shall not be considered as falling within the period in question']).
citation(eu_reg_1971_1182_art_3_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2), lead words', ref - 'CELEX 31971R1182, unit parag_003.002 (OJ L 124, 8.6.1971)', verbatim - 'Subject to the provisions of paragraphs 1 and 4']).
citation(eu_reg_1971_1182_art_3_2_c, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2)(c), end of a period expressed in months', ref - 'CELEX 31971R1182, unit point_003.002_c (OJ L 124, 8.6.1971)', verbatim - 'If, in a period expressed in months or in years, the day on which it should expire does not occur in the last month, the period shall end with the expiry of the last hour of the last day of that month']).
citation(eu_reg_1971_1182_art_3_3, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(3), periods include public holidays, Sundays and Saturdays', ref - 'CELEX 31971R1182, unit parag_003.003 (OJ L 124, 8.6.1971)', verbatim - 'The periods concerned shall include public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_4, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(4), a period expressed otherwise than in hours', ref - 'CELEX 31971R1182, unit parag_003.004 (OJ L 124, 8.6.1971)', verbatim - 'Where the last day of a period expressed otherwise than in hours is a public holiday, Sunday or Saturday']).

implements(Key) :-
    citation(Key, _).

citation_vocabulary(eu_reg_2025_301_art_5_1_a).
citation_vocabulary(eu_reg_2025_301_art_5_1_b).
citation_vocabulary(eu_reg_2025_301_art_5_1_c).
citation_vocabulary(eu_reg_2025_301_art_5_2).
citation_vocabulary(eu_reg_2025_301_art_5_3).
citation_vocabulary(eu_reg_2025_301_art_5_4).
citation_vocabulary(eu_reg_1971_1182_art_3_1).
citation_vocabulary(eu_reg_1971_1182_art_3_2_c).

test(every_answer_key_is_recorded) :-
    findall(Key, citation_vocabulary(Key), Keys),
    maplist(implements, Keys).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2025_301_art_5_1_d).
