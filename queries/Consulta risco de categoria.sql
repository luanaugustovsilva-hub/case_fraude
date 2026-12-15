SELECT 
  c.nivel_risco_categoria,

  COUNT(*) AS transacoes,
  ROUND(100*AVG(a.fraude), 2) AS taxa_fraude 


FROM `projeto-fraude-517817.ProjetoFraude.abt_Fraude` AS a
JOIN `projeto-fraude-517817.ProjetoFraude.dim_categorias` AS c ON c.id_categoria = a.categoria_produto
GROUP BY c.nivel_risco_categoria
ORDER BY taxa_fraude DESC