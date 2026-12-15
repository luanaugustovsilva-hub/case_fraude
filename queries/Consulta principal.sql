CREATE TABLE `projeto-fraude-517817.ProjetoFraude.abt_Fraude` AS (

SELECT 
  t.entrega_doc_1,
  t.entrega_doc_2,
  t.entrega_doc_3,
  t.data_compra,
  t.valor_compra,
  t.pais,
  t.produto,
  t.categoria_produto,

  sm.score_8,
  sm.score_fraude_modelo,
  sm.fraude,

  sc.score_1,
  sc.score_2,
  sc.score_4,
  sc.score_5,
  sc.score_7,
  
  sf.score_3,
  sf.score_9,
  sf.score_10

FROM `projeto-fraude-517817.ProjetoFraude.transacoes` AS t
JOIN `projeto-fraude-517817.ProjetoFraude.scores_modelo` AS sm ON sm.id_transacao = t.id_transacao
JOIN `projeto-fraude-517817.ProjetoFraude.scores_financeiros` AS sf ON sf.id_transacao = t.id_transacao
JOIN `projeto-fraude-517817.ProjetoFraude.scores_comportamentais` AS sc ON sc.id_transacao = t.id_transacao
WHERE t.is_teste = 0);
