with 
    reports as (
        select *, date_trunc('second', report_at) as report_at_sec
        from {{ ref("patient_reports") }}
    ),
    report_timestamps as (
        select
            request_id,
            purified_plasma_test_id,
            min(
                iff(report_subtype = 'initial', report_at_sec, null)
            ) as initial_report_at,
            min(
                iff(report_subtype = 'corrected', report_at_sec, null)
            ) as corrected_report_at,
            min(
                iff(report_subtype = 'amended', report_at_sec, null)
            ) as amended_report_at
        from reports
        group by 1,2
    )

select *
from report_timestamps
