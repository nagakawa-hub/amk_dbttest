{{
    config(
        enable="true",
        materialized= "table"
    )
}}
with MST_TEN_ALL as (
    select * from {{ref('stg_aeonibs__MST_TEN_ALL')}}
),
MST_KOURI as (
    select * from {{ref('stg_aeonibs__MST_KOURI')}}
),
MEISAI_JNL as (
    select * from {{ref('stg_aeonibs__MEISAI_JNL_ALL')}}
),
MEISAI_JNL_KOURI as (
    select MST_KOURI.KOURI_CD1 , MEISAI_JNL.*
    from MEISAI_JNL
    inner join MST_TEN_ALL on MEISAI_JNL.TEN_CD = MST_TEN_ALL.TEN_CD
    inner join MST_KOURI on MST_TEN_ALL.KAISYA_CD = MST_KOURI.KOURI_CD2 
),
w_receipt as (
    SELECT 
        KOURI_CD1,
        TEN_CD,
        URIAGE_DT,
        REJI_NO                  AS REJI_NO,
        RESHITO_NO               AS RESHITO_NO,
        SHOHIN_CD,
        URIAGE_YOBI,
        SUM(SURYO) as SURYO,
        SUM(KAIAGEKEI_GAKU) as KAIAGEKEI_GAKU,
        SUM(NEBIKIKINGAKU) as NEBIKIKINGAKU
    FROM MEISAI_JNL_KOURI 
    GROUP BY 1,2,3,4,5,6,7
),
MEISAI_SUM as (
SELECT
    KOURI_CD1             AS KOURI_CD,
    TEN_CD,
    URIAGE_DT,
    SHOHIN_CD,
    SUM(SURYO)            AS SURYO,
    SUM(KAIAGEKEI_GAKU)   AS KAIAGEKEI_GAKU,
    SUM(NEBIKIKINGAKU)    AS NEBIKIKINGAKU,
    COUNT(DISTINCT REJI_NO || '|' || RESHITO_NO) AS RECEIPT_MAISU,
    ''                    AS URIAGE_WEEK,
    URIAGE_YOBI
FROM w_receipt
GROUP BY
    KOURI_CD1,
    TEN_CD,
    URIAGE_DT,
    SHOHIN_CD,
    URIAGE_YOBI
ORDER BY TEN_CD
)
select * from MEISAI_SUM