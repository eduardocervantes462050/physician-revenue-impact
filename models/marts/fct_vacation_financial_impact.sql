{{ config(materialized='table') }}

SELECT
    v.provider_display_name                              AS provider_name,
    v.vacation_month,
    v.total_days_off,
    f.avg_charges_per_day     * v.total_days_off         AS estimated_ffs_charges_lost,
    f.avg_collections_per_day * v.total_days_off         AS estimated_ffs_collections_lost,
    f.avg_doc_comp_per_day    * v.total_days_off         AS estimated_ffs_doc_comp_lost
FROM {{ ref('stg_carecloud__doctor_vacation') }} AS v
LEFT JOIN {{ ref('int_ffs_daily_averages') }}    AS f
    ON  v.provider_display_name = f.provider_display_name
    AND v.vacation_month        = f.month_of_service
WHERE
    v.vacation_month BETWEEN '2024-01-01' AND '2025-12-31'
ORDER BY
    provider_name,
    vacation_month