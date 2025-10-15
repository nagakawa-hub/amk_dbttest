{{
    config(
        enable="true",
        materialized= "table"
    )
}}
with AH40N_MEISAI_SUM as (
    SELECT
        *
    FROM {{ref('intermediate_meisai__MEISAI_SUM')}}
    WHERE KOURI_CD = 'AH'
)
select * from AH40N_MEISAI_SUM
