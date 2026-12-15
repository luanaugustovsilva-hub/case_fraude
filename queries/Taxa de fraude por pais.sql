SELECT
  p.nome_pais,
  p.regiao,
  COUNT(*) AS transacoes,
  ROUND(100*AVG(a.fraude), 2) AS taxa_fraude


FROM `projeto-fraude-517817.ProjetoFraude.abt_Fraude` AS a
JOIN `projeto-fraude-517817.ProjetoFraude.dim_paises` AS p ON p.sigla_pais = a.pais
GROUP BY p.nome_pais, p.regiao
HAVING COUNT(*) >= 1000
ORDER BY taxa_fraude DESC;



