SELECT supplier_id,
        TRIM(supplier_name) AS supplier_name,
        NULLIF(TRIM(contact_name), '') AS contact_name,
        NULLIF(TRIM(address), '') AS address,
        NULLIF(TRIM(city), '') AS city,
        NULLIF(TRIM(postal_code), '') AS postal_code,
        NULLIF(TRIM(country), '') AS country
FROM {{ source('bronze', 'suppliers') }}