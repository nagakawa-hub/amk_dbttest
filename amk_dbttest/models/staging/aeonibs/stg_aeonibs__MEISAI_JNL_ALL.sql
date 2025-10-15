with

source as (

    select * from {{ source('raw','MEISAI_JNL_ALL')}}

),

renamed as (

    select	
        TRIM(TEN_CD) as TEN_CD,
	    TRIM(TORIHIKI_YMD) as URIAGE_DT,
	    TORIHIKI_TM,
	    REJI_NO,
	    RESHITO_NO,
	    MEISAI_NO,
	    TORIHIKI_KBN,
	    (suryo * abs(go_kingaku)) AS kaiagekei_gaku,
	    MBLCRMID_NO,
	    BMN_CD,
	    CATEGORY_CD,
	    SCATEGORY_CD,
	    TRIM(SHOHIN_CD) as SHOHIN_CD,
	    SHOHIN_MEI,
	    SURYO,
	    GO_KINGAKU,
	    MAE_KINGAKU,
	    BAIHEN_GAKU,
	    SIHAKBN,
	    SHIHASHYU,
	    TRIM(HANBAI_KBN) as HANBAI_KBN,
        (suryo * (abs(go_kingaku) - abs(mae_kingaku))) AS nebikikingaku,
        kaiagekei_gaku AS receipt_gokei_gaku,
        case
            when HANBAI_KBN = '1'
            then 'N'
            else 'X'
        end as URIAGE_YOBI

    from source
)

select * from renamed