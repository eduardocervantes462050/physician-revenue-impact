WITH appointments AS (
    SELECT * FROM {{ source('carecloud', 'appointment') }}
),

patients AS (
    SELECT * FROM {{ source('carecloud', 'patients') }}
),

ref_location AS (
    SELECT * FROM {{ source('reporting_tables_ref', 'ref_location') }}
),

ref_provider AS (
    SELECT * FROM {{ source('reporting_tables_ref', 'ref_provider') }}
)

SELECT
    a.appointment_id,
    p.patient_id,
    p.chart_number,
    a.date_of_service,
    l.location_display_name,
    a.location_id,
    l.location_category,
    l.location_region,
    pr.provider_display_name,
    a.provider_id,
    pr.specialty,
    a.appointment_status,
    a.is_kept_appointment,
    a.is_new_patient,
    (a.is_kept_appointment AND a.is_new_patient) AS is_kept_new_patient,
    a.nature_of_visit,
    a.nature_of_visit_category,
    p.insurance_policy_type,
    a.cancellation_reason,
    a.cancellation_count,
    FALSE                                        AS must_be_excluded,
    FALSE                                        AS test_charge,
    a.start_time,
    a.check_in_time,
    a.tech_start_time,
    a.is_appointment_no_show                     AS is_no_show,
    a.is_appointment_no_show_denominator
FROM appointments a
JOIN patients p
    ON a.patient_id = p.patient_id
LEFT JOIN ref_location l
    ON a.location_id = l.location_id
LEFT JOIN ref_provider pr
    ON a.provider_id = pr.provider_id