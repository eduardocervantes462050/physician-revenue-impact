WITH doctor_vacation AS (
    SELECT * FROM {{ source('carecloud', 'doctor_vacation') }}
),

ref_provider AS (
    SELECT * FROM {{ source('reporting_tables_ref', 'ref_provider') }}
)

SELECT
    rp.provider_display_name,
    DATE_TRUNC('month', dv.vacation_date) AS vacation_month,
    SUM(dv.days)                          AS total_days_off
FROM doctor_vacation dv
LEFT JOIN ref_provider rp
    ON dv.provider_id = rp.provider_id
GROUP BY
    1, 2