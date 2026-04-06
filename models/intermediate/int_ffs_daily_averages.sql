SELECT
    DATE_TRUNC('month', date_of_service)  AS month_of_service,
    provider_display_name,
    CASE WHEN COUNT(DISTINCT date_of_service) = 0 THEN NULL
         ELSE SUM(amount) / COUNT(DISTINCT date_of_service)
    END                                   AS avg_charges_per_day,
    CASE WHEN COUNT(DISTINCT date_of_service) = 0 THEN NULL
         ELSE SUM(finance_expected) / COUNT(DISTINCT date_of_service)
    END                                   AS avg_collections_per_day,
    CASE WHEN COUNT(DISTINCT date_of_service) = 0 THEN NULL
         ELSE SUM(finance_expected) / COUNT(DISTINCT date_of_service) * 0.32
    END                                   AS avg_doc_comp_per_day
FROM {{ ref('stg_carecloud__charges_combined_carecloud_focus') }}
WHERE
    date_of_service >= '2024-01-01'
    AND date_of_service <  '2025-05-30'
    AND procedure_grouping IN ('Office Visit', 'Diagnostics')
    AND insurance_policy_type = 'FFS'
GROUP BY
    1, 2