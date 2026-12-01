{#
    Deprecated compatibility model. Patient reports now provides report_subtype
    directly from report event parameters, so no worksheet join is needed here.
#}
with
    report as (
        select
            request_id,
            report_content,
            report_at,
            report_subtype,
            is_fasttrack_qns_reportid as is_qns_reportid,
            report_event_id
        from {{ ref("patient_reports") }}
        where report_subtype in ('initial', 'amended', 'corrected')
    ),
    final as (
        select *
        from report
        qualify
            row_number() over (
                partition by request_id, report_subtype order by report_event_id desc
            ) = 1
    )

select *
from final
