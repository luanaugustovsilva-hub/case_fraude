WITH faixas AS (
    SELECT 
      fraude,
      NTILE(10) OVER(ORDER BY score_fraude_modelo) AS decil
      FROM `projeto-fraude-517817.ProjetoFraude.abt_Fraude`
)

SELECT 
  decil, 
  COUNT(*) AS transacoes,
  ROUND(100 * AVG(fraude), 2) AS taxa_fraude_pct
FROM faixas
GROUP BY decil
ORDER BY decil;
