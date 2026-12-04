# UAE Federal Decree by Law No. (45) of 2021 Concerning the Protection of Personal Data (the PDPL), read in the English translation of the UAE legislation portal (the ...

`ae/uae_pdpl_controller_processor_duties`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 188/188 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

UAE Federal Decree by Law No. (45) of 2021 Concerning the Protection of Personal Data (the PDPL), read in the English translation of the UAE legislation portal (the Arabic text prevails and was not read). Six determinations about ONE actor and ONE processing, record, assessment or set of security measures as the caller describes it, the caller choosing the query that fits the actor's role: (a) pdpl_dpo_required, whether a controller or processor must appoint a Data Protection Officer under Art 10(1) items a to c (with the Art 10(3) notice cited); (b) pdpl_dpia_required, whether a controller must assess the impact of a proposed processing under Art 21(1) and (2); (c) pdpl_dpia_content, whether an assessment holds the Art 21(3) minimum items a to d, else the first it lacks; (d) pdpl_controller_record_content, the nine contents of the controller's record under Art 7 item 4; (e) pdpl_processor_record_content, the ten contents of the processor's record under Art 8 item 7; (f) pdpl_security_measures, Art 20(1): the highest standard suitable for the risks (a caller judgement, never decided here) with the four measures a to d. Open-textured judgements are handed to a lawyer ...

## Sources

The statute text is not reproduced here. Read it at UAE Legislation portal (uaelegislation.gov.ae):

| Instrument | Link | Last read |
|---|---|---|
| download | <https://uaelegislation.gov.ae/en/legislations/1972/download> | 2026-11-25 |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/ae/uae_pdpl_controller_processor_duties){ .md-button }

## Provisions deferred, and what follows

??? info "controller_general_obligations_not_read"

    **Why:** Art 7 lead-in ('The Controller shall abide by the following') and items 1 to 3, 5 and 6 (protective measures; measures in determining the means of processing, with the pseudonymisation mechanism; automatic settings limiting processing to its purpose; appointing a processor with sufficient guarantees; giving the Bureau information on a decision of the competent judicial authority) state duties with no closed test that this order formalises (reading (18), Q15). Item [quotation omitted] [quotation omitted]') is a NAMED GAP: the Executive Regulations are not known to have been issued. Item 4 is formalised by the controller record query.

    **Consequence for a user:** No answer of this order says whether those duties, or obligations the Executive Regulations may add, are met.

??? info "processor_general_obligations_not_read"

    **Why:** Art 8 lead-in ('The Processor shall abide by the following') and items 1 to 6 and 8 to 10 (processing on the controller's instructions and contracts; design-stage measures; processing within the purpose and period, with notice to the controller when the period is exceeded; erasure after the period; avoiding disclosure; protecting processing, media and devices; providing means to prove compliance; following the rules of the Decree-Law and the Bureau's instructions; a written contract where several processors take part, failing which they are jointly responsible) state duties with no closed test that this order formalises (reading (18), Q15). Item 11 (the Executive Regulations [quotation omitted] [quotation omitted]) is a NAMED GAP: the Executive Regulations are not known to have been issued. Item 7 is formalised by the processor record query.

    **Consequence for a user:** No answer of this order says whether those duties are met, or what the Executive Regulations specify.

??? info "officer_who_may_serve_and_regulations"

    **Why:** Art 10(2) (the officer may be an employee of the controller or the processor, printed 'an employer', or authorised by them, inside or outside the State) is not read: no query asks who may be the officer (reading (7), Q11). Art 10(4) leaves the types of technologies and the criteria for the volume of data to the Executive Regulations, not known to be issued: a NAMED GAP; the caller's judgements carry the Art 10(1) cases (reading (4), Q5).

    **Consequence for a user:** officer_required and officer_not_required rest on the caller's judgements of risk, technologies and volume, not on criteria of the Executive Regulations; no answer says whether a person may serve as the officer.

??? info "security_evaluation_factors_read_in_judgement"

    **Why:** Art 20(2) (what is observed when the security level of Art 20(1) is evaluated: the processing risks, and the costs, nature, scope and purposes of processing and potential risks to the data subject) has no limb of its own: it is read inside the caller's judgement security_measures_ensure_highest_standard_suitable_for_risks (reading (16), Q3).

    **Consequence for a user:** The caller weighs these matters in the security judgement; the order computes nothing from them.

??? info "assessment_permission_coordination_list_and_review"

    **Why:** Art 21(4) (one evaluation for a set of operations of similar nature and risks: a permission), Art 21(5) (coordination with the officer), Art 21(6) (the Bureau's list of processing operation types that need no assessment: a NAMED GAP, the list is not known) and Art 21(7) (regular review of the evaluation results) are not formalised here (readings (10) and (11), Q6 and Q14).

    **Consequence for a user:** assessment_required does not say that the processing type is not on the Bureau's list; no answer says whether the controller coordinated with the officer or reviews the results.

??? info "penalties_and_executive_regulations"

    **Why:** Art 26 (the Council of Ministers decides the violations and the administrative penalties) and Art 28 (the Executive Regulations, due within six months of promulgation) are NAMED GAPS: neither the decision nor the Executive Regulations are known (readings (4), (17) and (18)).

    **Consequence for a user:** No answer of this order says whether a penalty applies or what the Executive Regulations add.

??? info "commencement_not_read"

    **Why:** Art 31 (in force as of 02 January 2022) is quoted; no query reads a date, and every answer is about processing on or after that day (reading (2), Q16).

    **Consequence for a user:** A caller asking about processing before 2 January 2022 gets an answer that does not speak to it.

??? info "scope_and_bureau_exemption"

    **Why:** Art 2 (the scope of the Decree-Law and the cases it does not apply to) and Art 3 (the Bureau's power to exempt [quotation omitted] [quotation omitted]) are left to a sibling order on scope and exclusions (drafted on its own branch, not in this tree), not read here (reading (2), Q16).

    **Consequence for a user:** Every answer assumes that the Decree-Law applies to the actor and that no Bureau exemption covers it.

