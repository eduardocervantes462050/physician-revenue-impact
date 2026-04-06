WITH charges AS (
    SELECT * FROM {{ source('carecloud', 'charges') }}
),

encounters AS (
    SELECT * FROM {{ source('carecloud', 'encounters') }}
),

appointments AS (
    SELECT * FROM {{ source('carecloud', 'appointment') }}
),

ref_provider AS (
    SELECT * FROM {{ source('reporting_tables_ref', 'ref_provider') }}
),

ref_location AS (
    SELECT * FROM {{ source('reporting_tables_ref', 'ref_location') }}
)

SELECT
    c.charge_id,
    e.encounter_id,
    c.patient_id,
    c.provider_id,
    c.location_id,
    a.date_of_service,
    pr.provider_display_name,
    l.location_display_name,
    l.location_region,
    pr.specialty,
    c.procedure_code,
    c.procedure_grouping,
    c.rev_type,
    c.charge_type,
    c.amount,
    c.amount*0.3                    AS finance_expected,  -- placeholder, same as amount for now
    NULL::DOUBLE PRECISION      AS avg_paid_2024,     -- placeholder for future calculation
    c.insurance_policy_type,
    c.payer_name,
    FALSE                       AS test_charge
FROM charges c
JOIN encounters e
    ON c.encounter_id = e.encounter_id
LEFT JOIN appointments a
    ON e.appointment_id = a.appointment_id
LEFT JOIN ref_provider pr
    ON c.provider_id = pr.provider_id
LEFT JOIN ref_location l
    ON c.location_id = l.location_id