SELECT
  COUNT(*) AS total,
  SUM(fraude) AS fraudes,
  ROUND(100*AVG(fraude),3) AS taxa_fraude,
  ROUND(SUM(CASE WHEN fraude = 1 THEN valor_compra ELSE 0 END), 2) AS  valor_exposto,
  ROUND(AVG(CASE WHEN fraude = 1 THEN valor_compra END), 2) AS ticket_medio,
  ROUND(AVG(valor_compra), 2) AS ticke_medio_geral

FROM `projeto-fraude-517817.ProjetoFraude.abt_Fraude`



