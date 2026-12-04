% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(adgm_dpr_2021_s_2, [label - 'ADGM Data Protection Regulations 2021 s 2 (heading, Material scope; deferred, no limb)', ref - 'adgm-dpr-2021#s2 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_2_1, [label - 'ADGM Data Protection Regulations 2021 s 2(1) (material scope: automated processing and Filing Systems)', ref - 'adgm-dpr-2021#s2_1 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_2_2, [label - 'ADGM Data Protection Regulations 2021 s 2(2) (processing to which the Regulations do not apply)', ref - 'adgm-dpr-2021#s2_2 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_2_2_a, [label - 'ADGM Data Protection Regulations 2021 s 2(2)(a) (purely personal or household activity of a natural person)', ref - 'adgm-dpr-2021#s2_2_a (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_2_2_b, [label - 'ADGM Data Protection Regulations 2021 s 2(2)(b) (public authorities for criminal-law purposes and national security)', ref - 'adgm-dpr-2021#s2_2_b (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_3, [label - 'ADGM Data Protection Regulations 2021 s 3 (heading, Territorial scope; deferred, no limb)', ref - 'adgm-dpr-2021#s3 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_3_1, [label - 'ADGM Data Protection Regulations 2021 s 3(1) (processing in the context of an Establishment in ADGM)', ref - 'adgm-dpr-2021#s3_1 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_3_2, [label - 'ADGM Data Protection Regulations 2021 s 3(2) (a Processor for a Controller outside ADGM; deferred, NAMED GAP)', ref - 'adgm-dpr-2021#s3_2 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_3_3, [label - 'ADGM Data Protection Regulations 2021 s 3(3) (natural persons whatever their nationality or residence; deferred)', ref - 'adgm-dpr-2021#s3_3 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_3_4, [label - 'ADGM Data Protection Regulations 2021 s 3(4) (the Al Reem Island period, ended 31 December 2024; deferred)', ref - 'adgm-dpr-2021#s3_4 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32, [label - 'ADGM Data Protection Regulations 2021 s 32 (heading; deferred, no limb)', ref - 'adgm-dpr-2021#s32 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_1, [label - 'ADGM Data Protection Regulations 2021 s 32(1) (the Controller\'s notification to the Commissioner of Data Protection; the risk exception; the 72 hours and reasons for delay)', ref - 'adgm-dpr-2021#s32_1 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_2, [label - 'ADGM Data Protection Regulations 2021 s 32(2) (the Processor\'s notification to the Controller)', ref - 'adgm-dpr-2021#s32_2 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_3, [label - 'ADGM Data Protection Regulations 2021 s 32(3) (the content of a notification under s 32(1) or s 32(2))', ref - 'adgm-dpr-2021#s32_3 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_3_a, [label - 'ADGM Data Protection Regulations 2021 s 32(3)(a) (item a: the nature of the Personal Data Breach)', ref - 'adgm-dpr-2021#s32_3_a (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_3_b, [label - 'ADGM Data Protection Regulations 2021 s 32(3)(b) (item b: [quotation omitted])', ref - 'adgm-dpr-2021#s32_3_b (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_3_c, [label - 'ADGM Data Protection Regulations 2021 s 32(3)(c) (item c: the likely consequences)', ref - 'adgm-dpr-2021#s32_3_c (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_3_d, [label - 'ADGM Data Protection Regulations 2021 s 32(3)(d) (item d: the measures taken or proposed)', ref - 'adgm-dpr-2021#s32_3_d (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_4, [label - 'ADGM Data Protection Regulations 2021 s 32(4) (the information in phases)', ref - 'adgm-dpr-2021#s32_4 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_32_5, [label - 'ADGM Data Protection Regulations 2021 s 32(5) (the Controller\'s documentation of any Personal Data Breach)', ref - 'adgm-dpr-2021#s32_5 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33, [label - 'ADGM Data Protection Regulations 2021 s 33 (heading; deferred, no limb)', ref - 'adgm-dpr-2021#s33 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_1, [label - 'ADGM Data Protection Regulations 2021 s 33(1) (the Controller\'s communication to the Data Subject where a high risk is likely)', ref - 'adgm-dpr-2021#s33_1 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_2, [label - 'ADGM Data Protection Regulations 2021 s 33(2) (the content of the communication to the Data Subject; deferred, reading (16))', ref - 'adgm-dpr-2021#s33_2 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_3, [label - 'ADGM Data Protection Regulations 2021 s 33(3) (when the communication to the Data Subject is not required)', ref - 'adgm-dpr-2021#s33_3 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_3_a, [label - 'ADGM Data Protection Regulations 2021 s 33(3)(a) (protection measures, such as encryption, applied to the affected data)', ref - 'adgm-dpr-2021#s33_3_a (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_3_b, [label - 'ADGM Data Protection Regulations 2021 s 33(3)(b) (subsequent measures make the high risk no longer likely)', ref - 'adgm-dpr-2021#s33_3_b (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_3_c, [label - 'ADGM Data Protection Regulations 2021 s 33(3)(c) (disproportionate effort; a public communication instead)', ref - 'adgm-dpr-2021#s33_3_c (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_33_4, [label - 'ADGM Data Protection Regulations 2021 s 33(4) (the Commissioner may require the communication or decide a s 33(3) condition is met; deferred, NAMED GAP)', ref - 'adgm-dpr-2021#s33_4 (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_commissionerofdataprotection, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Commissioner of Data Protection (deferred, reading (1))', ref - 'adgm-dpr-2021#s62_1_def_commissionerofdataprotection (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_controller, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Controller (deferred, reading (4))', ref - 'adgm-dpr-2021#s62_1_def_controller (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_dataprotectionofficer, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Data Protection Officer (deferred, reading (14))', ref - 'adgm-dpr-2021#s62_1_def_dataprotectionofficer (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_datasubject, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Data Subject (deferred, reading (6))', ref - 'adgm-dpr-2021#s62_1_def_datasubject (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_personaldata, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Personal Data (deferred, reading (3))', ref - 'adgm-dpr-2021#s62_1_def_personaldata (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_personaldatabreach, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Personal Data Breach', ref - 'adgm-dpr-2021#s62_1_def_personaldatabreach (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_processing, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Processing (deferred, reading (2))', ref - 'adgm-dpr-2021#s62_1_def_processing (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_62_1_def_processor, [label - 'ADGM Data Protection Regulations 2021 s 62(1) definition of Processor (deferred, reading (4))', ref - 'adgm-dpr-2021#s62_1_def_processor (Consolidated Version August 2025, ADGM PDF)']).
citation(adgm_dpr_2021_s_64_2, [label - 'ADGM Data Protection Regulations 2021 s 64(2) (the [quotation omitted]; deferred, read inside the establishment judgement)', ref - 'adgm-dpr-2021#s64_2 (Consolidated Version August 2025, ADGM PDF)']).

test(a_recorded_key_is_implemented) :-
    implements(adgm_dpr_2021_s_32_1).
test(the_definition_key_is_implemented) :-
    implements(adgm_dpr_2021_s_62_1_def_personaldatabreach).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(adgm_dpr_2021_s_32_9).
