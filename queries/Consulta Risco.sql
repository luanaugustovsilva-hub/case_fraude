WITH base AS (

  SELECT 
    CASE
      WHEN valor_compra < 100 THEN '1) ate 100'
      WHEN valor_compra < 500 THEN '2) ate 500'
      WHEN valor_compra >= 500 THEN '3) acima de 500'
      ELSE                          '4) valor NULL'
    END AS faixa_valor,
    fraude,
    valor_compra  
  FROM `projeto-fraude-517817.ProjetoFraude.abt_Fraude`
)

SELECT 
  faixa_valor,
  COUNT(*) AS transacoes,
  SUM(fraude) AS fraudes,
  ROUND(100 * SUM(fraude) / COUNT(*), 2) AS taxa_fraude_pct,
  ROUND(100 * SUM(fraude) / SUM(SUM(fraude))OVER(), 1) AS pct_de_casos,
  ROUND(SUM(CASE WHEN fraude = 1 THEN valor_compra ELSE 0 END), 2) AS valor_exposto,
  ROUND(100 * SUM(CASE WHEN fraude = 1 THEN valor_compra ELSE 0 END)
        / SUM(SUM(CASE WHEN fraude = 1 THEN valor_compra ELSE 0 END))OVER(), 1) AS pct_valor,
  ROUND (SAFE_DIVIDE(
        SUM(CASE WHEN fraude = 1 THEN valor_compra ELSE 0 END),
        SUM(fraude)
       ), 2) AS perda_media_por_fraude

FROM base
GROUP BY faixa_valor
ORDER BY faixa_valor;








