# ADGM Data Protection Regulations 2021, ss 32 and 33, behind the scope gate of ss 2(1), 2(2) and 3(1) and the s 62(1) definition of Personal Data Breach. Decided here, ...

`ae/adgm_dpr_breach_notification`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 215/215 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

ADGM Data Protection Regulations 2021, ss 32 and 33, behind the scope gate of ss 2(1), 2(2) and 3(1) and the s 62(1) definition of Personal Data Breach. Decided here, for one actor (Controller or Processor) and one Personal Data Breach: which duties the actor has (the Processor's notification to the Controller, s 32(2); the Controller's notification to the Commissioner of Data Protection, s 32(1); its documentation of the breach, s 32(5); its communication to the Data Subject, s 33(1), or a public communication instead, s 33(3)(c)); whether a notification to the Commissioner met the time requirements of s 32(1) from a whole number of hours; whether a notification gave the items of s 32(3)(a) to (d); and the 72-hour mark of s 32(1) from the day and clock hour of awareness (the book's own end-of-hour mark, with the drafter's start-of-hour end labelled drafters_reading(start_of_hour)). The mark is not a deadline: feasibility, undue delay and whether a notification was due are the caller's judgements or other queries. Every open-textured judgement (scope, breach, risk, high risk, the s 33(3) conditions, undue delay, feasibility) is the caller's and an unsure value is referred to a ...

## Sources

The statute text is not reproduced here. Read it at ADGM (adgm.com):

| Instrument | Link | Last read |
|---|---|---|
| rules-and-regulations | <https://www.adgm.com/legal-framework/rules-and-regulations> | 2026-11-25 |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/ae/adgm_dpr_breach_notification){ .md-button }

## Provisions deferred, and what follows

??? info "processor_for_controller_outside_adgm"

    **Why:** s 3(2) (a Processor processing for a Controller outside ADGM complies '[quotation omitted] [quotation omitted] [quotation omitted] at home) is a NAMED GAP, not read (readings (2) and (10), Q10).

    **Consequence for a user:** A processor answer duties_due([processor_notifies_controller]) does not say how far s 3(2) tempers the duty where the controller is outside ADGM.

??? info "al_reem_island_period_expired"

    **Why:** s 3(4) (the Regulations did not apply to persons on Al Reem Island from [quotation omitted] to 31 December 2024) ended by its own terms; the order reads no date of the processing (reading (2), Q11).

    **Consequence for a user:** A breach within that period by such a person is answered as if the Regulations applied.

??? info "content_of_communication_to_data_subject"

    **Why:** s 33(2) (the communication to the Data Subject describes the breach in clear and plain language, contains at least the information and measures of s 32(3)(b) to (d), and where practical makes recommendations) is not formalised here (reading (16), Q14).

    **Consequence for a user:** No answer of this order says whether a communication to the Data Subject gave what s 33(2) requires.

??? info "commissioner_requirement_or_decision"

    **Why:** s 33(4) (the Commissioner may require the Controller to communicate the breach to the Data Subject, or decide that a condition of s 33(3) is met) is a Commissioner discretion and a NAMED GAP, not read (reading (12), Q8).

    **Consequence for a user:** Every answer about the communication to the Data Subject is the Controller's own position before any requirement or decision of the Commissioner, which displaces it.

