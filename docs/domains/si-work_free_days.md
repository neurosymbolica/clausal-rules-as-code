# For one DATE of the Gregorian calendar, whether it is a work-free day (dela prost dan) or a holiday (praznik) that is not a work-free day under Articles 1 and 2 of the ...

`si/work_free_days`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 257/257 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

For one DATE of the Gregorian calendar, whether it is a work-free day (dela prost dan) or a holiday (praznik) that is not a work-free day under Articles 1 and 2 of the Slovenian Zakon o praznikih in dela prostih dnevih v Republiki Sloveniji (ZPDPD), in the text in force on that date (NPB 9 from 23 April 2025 to 3 March 2026, NPB 10 from 4 March 2026 to 16 October 2026, NPB 11 from 17 October 2026 with no end, the changes by Art 2 of ZPDPD-H and Art 2 of ZPDPD-I), with the day named; and, for a SPAN of dates, the list of such days in date order. Art 3 (a day on a Sunday is not moved) is read. Easter Sunday, Easter Monday and Whit Sunday are computed by the anonymous Gregorian algorithm. A date before 23 April 2025 is outside_pinned_period. OUT OF SCOPE: whether any date, a Saturday, a Sunday or a holiday that is not work-free, is a working day (delovni dan) for a period of another act, and the days on which an authority does not work; these belong to the order that takes this list (si/zdijz_request_deadlines). NOT THE OFFICIAL VERSION: the texts are taken from PISRS; the text published in the Uradni list Republike Slovenije prevails. The readings are the drafter's, not a lawyer's.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| si-zpdpd-h | as pinned | 2026-12-01 | `db1ef1c61fbac4d9...` |
| si-zpdpd-i | as pinned | 2026-12-01 | `45b3216e2f45b427...` |
| si-zpdpd-npb10 | as pinned | 2026-12-01 | `91c15aef5e8ab3dd...` |
| si-zpdpd-npb11 | as pinned | 2026-12-01 | `cf93c3f0154af794...` |
| si-zpdpd-npb9 | as pinned | 2026-12-01 | `87493023579cc49e...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/si/work_free_days){ .md-button }

## Provisions deferred, and what follows

??? info "repeal_and_entry_into_force_of_the_base_act"

    **Why:** Art 4 of ZPDPD (in NPB 9, NPB 10 and NPB 11 alike) repeals, on the day the act came into force, the holiday act of the Socialist Republic of Slovenia (Uradni list SRS, št. 33/89) and the holiday act of the Socialist Federal Republic of Yugoslavia (Uradni list SFRJ, št. 6/73); Art 5 says the act came into force on the day after its publication in the Uradni list Republike Slovenije (in 1991). Neither reaches a date of the pinned period, which starts on 23 April 2025 (reading (9); open question (Q2)).

    **Consequence for a user:** No answer is given for a date before 23 April 2025 (outside_pinned_period), so the earlier acts are never read.

??? info "heading_of_the_final_provision_of_zpdpd_h"

    **Why:** The heading 'KONČNA DOLOČBA' (final provision) of ZPDPD-H names the part that holds its Art 2; Art 2 itself is read (reading (2)). No rule of this order rests on the heading.

    **Consequence for a user:** None for a caller.

