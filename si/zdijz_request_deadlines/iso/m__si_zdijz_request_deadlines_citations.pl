% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_citations, [citation/2, implements/1, zdijz_request_deadlines_class_citations/2, zdijz_request_deadlines_period_citation/2, zdijz_request_deadlines_working_day_citations/1, zdijz_request_deadlines_day_citations/1, zdijz_request_deadlines_extension_citations/1, zdijz_request_deadlines_supplement_citation/1, zdijz_request_deadlines_refusal_citations/2, zdijz_request_deadlines_appeal_citations/1, zdijz_request_deadlines_transition_citations/1, zdijz_request_deadlines_silence_citations/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(si_zdijz_npb14_art_1_1, [label - 'Zakon o dostopu do informacij javnega zna\x10D\aja (ZDIJZ) NPB 14 Art 1(1), the authorities (organi)', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art1-p1, PISRS (not the official version)', verbatim - 'Ta zakon ureja postopek, ki vsakomur omogo\x10D\a prost dostop in ponovno uporabo informacij javnega zna\x10D\aja, s katerimi razpolagajo dr\x17E\avni organi, organi lokalnih skupnosti, javne agencije, javni skladi in druge osebe javnega prava, nosilci javnih pooblastil in izvajalci javnih slu\x17E\b']).
citation(si_zdijz_npb14_art_1a_1, [label - 'ZDIJZ NPB 14 Art 1.a(1), companies under the dominant influence of public-law persons', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art1a-p1, PISRS (not the official version)', verbatim - 'gospodarske dru\x17E\be in druge pravne osebe zasebnega prava pod neposrednim ali posrednim prevladujo\x10D\im vplivom']).
citation(si_zdijz_npb14_art_1a_7, [label - 'ZDIJZ NPB 14 Art 1.a(7), provisions on authorities apply to the companies', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art1a-p7, PISRS (not the official version)', verbatim - 'Vse dolo\x10D\be tega zakona, ki se nana\x161\ajo na organe, se uporabljajo tudi za poslovne subjekte pod prevladujo\x10D\im vplivom oseb javnega prava, \x10D\e ni s tem zakonom druga\x10D\e dolo\x10D\eno.']).
citation(si_zdijz_npb14_art_1a_8, [label - 'ZDIJZ NPB 14 Art 1.a(8), the body bound under both Art 1 and Art 1.a', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art1a-p8, PISRS (not the official version)', verbatim - '\x10C\e je nosilec javnega pooblastila ali izvajalec javne slu\x17E\be zavezan tako po 1. \x10D\lenu tega zakona kot tudi po drugem odstavku tega \x10D\lena']).
citation(si_zdijz_npb14_art_15_2, [label - 'ZDIJZ NPB 14 Art 15(2), the general administrative procedure applies to questions ZDIJZ does not govern', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art15-p2, PISRS (not the official version)', verbatim - 'Za vpra\x161\anja postopka s pisno zahtevo, ki niso urejena s tem zakonom, se uporabljajo dolo\x10D\be zakona, ki ureja splo\x161\ni upravni postopek.']).
citation(si_zdijz_npb14_art_18_1, [label - 'ZDIJZ NPB 14 Art 18(1), the call to supplement an incomplete request and its minimum of 3 working days', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art18-p1, PISRS (not the official version)', verbatim - '\x10C\e je zahteva nepopolna in je organ zaradi tega ne more obravnavati, mora organ pozvati prosilca, da jo v roku, ki ga dolo\x10D\i organ, dopolni. Rok ne sme biti kraj\x161\i od 3 delovnih dni.']).
citation(si_zdijz_npb14_art_22_2, [label - 'ZDIJZ NPB 14 Art 22(2), the written decision of refusal', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art22-p2, PISRS (not the official version)', verbatim - '\x10C\e organ zahtevo za dostop delno ali v celoti zavrne, o tem izda pisno odlo\x10D\bo.']).
citation(si_zdijz_npb14_art_22_8, [label - 'ZDIJZ NPB 14 Art 22(8), the deemed refusal of an authority', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art22-p8, PISRS (not the official version)', verbatim - '\x10C\e organ v roku iz 23. \x10D\lena tega zakona ne omogo\x10D\i prosilcu dostopa do informacije ali njene ponovne uporabe in \x10D\e tudi ne izda in ne vro\x10D\i prosilcu pisne odlo\x10D\be po drugem ali tretjem odstavku tega \x10D\lena, se \x161\teje, da je zahtevo zavrnil.']).
citation(si_zdijz_npb14_art_23, [label - 'ZDIJZ NPB 14 Art 23, the response period of 20 working days', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art23-a1, PISRS (not the official version)', verbatim - 'Organ je dol\x17E\an odlo\x10D\iti o zahtevi prosilca nemudoma, najkasneje pa v roku 20 delovnih dni od dneva prejema popolne zahteve.']).
citation(si_zdijz_npb14_art_24_1, [label - 'ZDIJZ NPB 14 Art 24(1), the extension of the period by at most 30 working days', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art24-p1, PISRS (not the official version)', verbatim - 'V primeru, da organ potrebuje ve\x10D\ \x10D\asa za posredovanje zahtevane informacije zaradi izvedbe delnega dostopa do informacije javnega zna\x10D\aja, skladno z dolo\x10D\bami 7. \x10D\lena tega zakona ali zaradi obse\x17E\nosti zahtevanega dokumenta, lahko podalj\x161\a rok iz prej\x161\njega \x10D\lena za najve\x10D\ 30 delovnih dni.']).
citation(si_zdijz_npb14_art_24_2, [label - 'ZDIJZ NPB 14 Art 24(2), the extension resolution, served, adopted within 15 working days', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art24-p2, PISRS (not the official version)', verbatim - 'O podalj\x161\anju roka, vklju\x10D\no z obrazlo\x17E\itvijo razloga za podalj\x161\anje, je organ dol\x17E\an odlo\x10D\iti s sklepom, ki ga vro\x10D\i prosilcu. Sklep je organ dol\x17E\an sprejeti najkasneje v roku 15 delovnih dni po prejemu zahteve.']).
citation(si_zdijz_npb14_art_26a_1, [label - 'ZDIJZ NPB 14 Art 26.a(1) (unit art26a, not arta26a), the companies\' procedure applies Arts 18, 23, 24 and ZUP', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art26a-p1, PISRS (not the official version)', verbatim - 'Poslovni subjekt pod prevladujo\x10D\im vplivom oseb javnega prava v postopku z zahtevo za dostop do informacij javnega zna\x10D\aja smiselno postopa po 12., 13., 14., 16., 17., 18., 19., 23., 24., 25. in 26. \x10D\lenu tega zakona in po dolo\x10D\bah zakona, ki ureja splo\x161\ni upravni postopek, \x10D\e s tem zakonom ni dolo\x10D\eno druga\x10D\e.']).
citation(si_zdijz_npb14_art_26a_2, [label - 'ZDIJZ NPB 14 Art 26.a(2) (unit art26a), the company\'s written answer and the 15-day appeal period', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art26a-p2, PISRS (not the official version)', verbatim - 'V odgovoru se prosilca opozori, da lahko vlo\x17E\i prito\x17E\bo na Informacijskega poobla\x161\\x10D\enca v roku 15 dni od prejema pisnega odgovora.']).
citation(si_zdijz_npb14_art_26a_3, [label - 'ZDIJZ NPB 14 Art 26.a(3) (unit art26a), the company\'s period of 20 working days and its deemed refusal', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art26a-p3, PISRS (not the official version)', verbatim - 'Poslovni subjekt v roku 20 delovnih dni od prejema zahteve omogo\x10D\i dostop do informacij javnega zna\x10D\aja ali prosilcu po\x161\lje pisni odgovor iz prej\x161\njega odstavka, sicer se \x161\teje, da je bil dostop zavrnjen.']).
citation(si_zdijz_npb14_art_26a_4, [label - 'ZDIJZ NPB 14 Art 26.a(4) (unit art26a), the company\'s answer and silence count as a refusal decision', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art26a-p4, PISRS (not the official version)', verbatim - 'Pisni odgovor poslovnega subjekta iz drugega odstavka tega \x10D\lena in molk poslovnega subjekta iz prej\x161\njega odstavka se \x161\tejeta kot zavrnilna odlo\x10D\ba.']).
citation(si_zdijz_npb14_art_27_1, [label - 'ZDIJZ NPB 14 Art 27(1), the right of appeal against a decision on the request', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art27-p1, PISRS (not the official version)', verbatim - 'Zoper odlo\x10D\bo, s katero je organ odlo\x10D\il o zahtevi za dostop ali ponovno uporabo, ter zoper sklep, s katerim je organ zahtevo zavrgel, ima prosilec pravico do prito\x17E\be.']).
citation(si_zdijz_npb14_art_27_4, [label - 'ZDIJZ NPB 14 Art 27(4), the appeal procedure follows the general administrative procedure', ref - 'ZDIJZ NPB 14, unit si-zdijz-npb14#art27-p4, PISRS (not the official version)', verbatim - 'Postopek s prito\x17E\bo se izvaja po dolo\x10D\bah zakona, ki ureja splo\x161\ni upravni postopek.']).
citation(si_zup_npb14_art_100_2, [label - 'Zakon o splo\x161\nem upravnem postopku (ZUP) NPB 14 Art 100(2), counting a period in days and in months', ref - 'ZUP NPB 14, unit si-zup-npb14#art100-p2, PISRS (not the official version)', verbatim - '\x10C\e je rok dolo\x10D\en po dnevih, se ne v\x161\teje dan vro\x10D\itve ali sporo\x10D\itve oziroma dan dogodka, od katerega je treba \x161\teti rok, temve\x10D\ se vzame za za\x10D\etek roka prvi naslednji dan.']).
citation(si_zup_npb14_art_101_1, [label - 'ZUP NPB 14 Art 101(1), Sundays, holidays and work-free days do not stop a period', ref - 'ZUP NPB 14, unit si-zup-npb14#art101-p1, PISRS (not the official version)', verbatim - 'Za\x10D\etka in teka rokov ne ovirajo nedelje in prazniki Republike Slovenije ali dela prosti dnevi v Republiki Sloveniji.']).
citation(si_zup_npb14_art_101_2, [label - 'ZUP NPB 14 Art 101(2), the last day on a day the authority does not work', ref - 'ZUP NPB 14, unit si-zup-npb14#art101-p2, PISRS (not the official version)', verbatim - '\x10C\e je zadnji dan roka nedelja ali praznik Republike Slovenije ali dela prost dan v Republiki Sloveniji ali kak\x161\en drug dan, ko se pri organu, pri katerem je treba opraviti dejanje postopka, ne dela, se izte\x10D\e rok s pretekom prvega naslednjega delavnika.']).
citation(si_zup_npb14_art_222_5, [label - 'ZUP NPB 14 Art 222(5), the appeal against silence', ref - 'ZUP NPB 14, unit si-zup-npb14#art222-p5, PISRS (not the official version)', verbatim - '\x10C\e organ, zoper odlo\x10D\bo katerega je dovoljena prito\x17E\ba, ne izda odlo\x10D\be v roku iz prvega ali drugega odstavka ali v podalj\x161\anem roku iz tretjega odstavka tega \x10D\lena, ima stranka pravico do prito\x17E\be, kakor da bi bila izdana neugodna odlo\x10D\ba zanjo.']).
citation(si_zup_npb14_art_235_1, [label - 'ZUP NPB 14 Art 235(1), the appeal period of 21 days', ref - 'ZUP NPB 14, unit si-zup-npb14#art235-p1, PISRS (not the official version)', verbatim - 'Prito\x17E\ba se vlo\x17E\i v 21 dneh, \x10D\e ni z zakonom druga\x10D\e dolo\x10D\eno.']).
citation(si_zup_npb14_art_235_2, [label - 'ZUP NPB 14 Art 235(2), the appeal period runs from service of the decision', ref - 'ZUP NPB 14, unit si-zup-npb14#art235-p2, PISRS (not the official version)', verbatim - 'Prito\x17E\beni rok se \x161\teje za vsako osebo in vsak organ, ki se mu odlo\x10D\ba vro\x10D\i, od dneva vro\x10D\itve odlo\x10D\be.']).
citation(si_zup_i_art_64_1, [label - 'ZUP-I (Uradni list RS, st. 85/25) Art 64, first paragraph, the appeal period of ZUP Art 235(1) changed from 15 to 21 days', ref - 'ZUP-I, unit si-zup-i#art64-a1, text of the amending act as served by PISRS (not the authentic gazette edition)', verbatim - 'V 235. \x10D\lenu se v prvem odstavku \x161\tevilo \xBB\15\xAB\ nadomesti s \x161\tevilom \xBB\21\xAB\.']).
citation(si_zup_i_art_80_2, [label - 'ZUP-I Art 80(2), the transition for a decision served before ZUP-I', ref - 'ZUP-I, unit si-zup-i#art80-p2, text of the amending act as served by PISRS (not the authentic gazette edition)', verbatim - '\x10C\e je bila stranki pred uveljavitvijo tega zakona vro\x10D\ena odlo\x10D\ba ali sklep, zoper katerega je dovoljena prito\x17E\ba, rok za prito\x17E\bo pa se do uveljavitve tega zakona \x161\e ni iztekel, lahko prito\x17E\bo vlo\x17E\i v 21 dneh od vro\x10D\itve.']).
citation(si_zup_i_art_87, [label - 'ZUP-I Art 87, entry into force three months after publication', ref - 'ZUP-I, unit si-zup-i#art87-a1, text of the amending act as served by PISRS (not the authentic gazette edition)', verbatim - 'Ta zakon za\x10D\ne veljati tri mesece po objavi v Uradnem listu Republike Slovenije.']).

zdijz_request_deadlines_class_citations(public_body, [cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2)]).
zdijz_request_deadlines_class_citations(controlled_company, [cite(si_zdijz_npb14_art_1a_1), cite(si_zdijz_npb14_art_1a_7), cite(si_zdijz_npb14_art_26a_1)]).

zdijz_request_deadlines_period_citation(public_body, cite(si_zdijz_npb14_art_23)).
zdijz_request_deadlines_period_citation(controlled_company, cite(si_zdijz_npb14_art_26a_3)).

zdijz_request_deadlines_working_day_citations([cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2)]).

zdijz_request_deadlines_day_citations([cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_1), cite(si_zup_npb14_art_101_2)]).

zdijz_request_deadlines_extension_citations([cite(si_zdijz_npb14_art_24_1), cite(si_zdijz_npb14_art_24_2)]).

zdijz_request_deadlines_supplement_citation(cite(si_zdijz_npb14_art_18_1)).

zdijz_request_deadlines_refusal_citations(public_body, [cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_22_2), cite(si_zdijz_npb14_art_22_8), cite(si_zdijz_npb14_art_23), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)]).
zdijz_request_deadlines_refusal_citations(controlled_company, [cite(si_zdijz_npb14_art_1a_1), cite(si_zdijz_npb14_art_1a_7), cite(si_zdijz_npb14_art_26a_1), cite(si_zdijz_npb14_art_26a_3), cite(si_zdijz_npb14_art_26a_4), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)]).

zdijz_request_deadlines_appeal_citations([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_27_1), cite(si_zdijz_npb14_art_27_4), cite(si_zup_npb14_art_235_1), cite(si_zup_npb14_art_235_2), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_1), cite(si_zup_npb14_art_101_2), cite(si_zup_i_art_87)]).

zdijz_request_deadlines_transition_citations([cite(si_zup_i_art_80_2), cite(si_zup_i_art_64_1)]).

zdijz_request_deadlines_silence_citations(public_body, [cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_22_8), cite(si_zdijz_npb14_art_23), cite(si_zdijz_npb14_art_27_1), cite(si_zdijz_npb14_art_27_4), cite(si_zup_npb14_art_222_5), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)]).
zdijz_request_deadlines_silence_citations(controlled_company, [cite(si_zdijz_npb14_art_1a_1), cite(si_zdijz_npb14_art_1a_7), cite(si_zdijz_npb14_art_26a_1), cite(si_zdijz_npb14_art_26a_3), cite(si_zdijz_npb14_art_26a_4), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)]).

recorded_key(Key) :-
    citation(Key, _).

test(every_vocabulary_key_is_recorded) :-
    maplist(recorded_key, [si_zdijz_npb14_art_1_1, si_zdijz_npb14_art_1a_1, si_zdijz_npb14_art_1a_7, si_zdijz_npb14_art_1a_8, si_zdijz_npb14_art_15_2, si_zdijz_npb14_art_18_1, si_zdijz_npb14_art_22_2, si_zdijz_npb14_art_22_8, si_zdijz_npb14_art_23, si_zdijz_npb14_art_24_1, si_zdijz_npb14_art_24_2, si_zdijz_npb14_art_26a_1, si_zdijz_npb14_art_26a_2, si_zdijz_npb14_art_26a_3, si_zdijz_npb14_art_26a_4, si_zdijz_npb14_art_27_1, si_zdijz_npb14_art_27_4, si_zup_npb14_art_100_2, si_zup_npb14_art_101_1, si_zup_npb14_art_101_2, si_zup_npb14_art_222_5, si_zup_npb14_art_235_1, si_zup_npb14_art_235_2, si_zup_i_art_64_1, si_zup_i_art_80_2, si_zup_i_art_87]).
test(exactly_twenty_six_keys_are_recorded) :-
    findall(Key, citation(Key, _), Keys),
    sort(Keys, Distinct),
    length(Distinct, 26),
    length(Keys, 26).
test(implements_holds_for_a_recorded_key) :-
    implements(si_zdijz_npb14_art_23).
test(every_grouped_citation_is_recorded) :-
    findall(Cites, (zdijz_request_deadlines_class_citations(_, Cites) ; zdijz_request_deadlines_refusal_citations(_, Cites) ; zdijz_request_deadlines_silence_citations(_, Cites) ; zdijz_request_deadlines_appeal_citations(Cites) ; zdijz_request_deadlines_transition_citations(Cites) ; zdijz_request_deadlines_extension_citations(Cites) ; zdijz_request_deadlines_day_citations(Cites) ; zdijz_request_deadlines_working_day_citations(Cites)), Groups),
    append(Groups, AllCites),
    findall(Key, member(cite(Key), AllCites), Keys),
    maplist(recorded_key, Keys).

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(si_todo_primary_source).
