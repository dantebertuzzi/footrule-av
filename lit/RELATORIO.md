# Busca sistemática de literatura (2026-12-03)

Método (reproduzível): `lit/search.sh` (16 consultas no OpenAlex e no arXiv) e `lit/citers.sh`
(todos os trabalhos que citam Elizalde 2004 [tese e EJC], Miner–Pak, HRS I, Petersen–Tenner e
Diaconis–Graham, via OpenAlex `cites:`). 587 resultados de busca + 911 citantes; filtrados por
padrão/estatística; resumos dos próximos em `lit/abstracts.md`. Google Scholar não foi varrido
(sem API); o OpenAlex tem cobertura comparável para periódicos e arXiv.

## Conclusão
Nenhum trabalho calcula a distribuição de π(i) − i (d ≠ 0) em Av(123) ou Av(231), nem o footrule
D sobre classes que evitam um padrão. **Teoremas 2, 3, 4 e os totais de ΣD seguem inéditos.**

## Ajustes necessários no paper
1. **ΣS não é independente da literatura.** S(π) é combinação linear de inversões e das contagens
   de padrões de tamanho 3 (`checks/S_pattern_expansion.py`, resíduo 0 para n ≤ 7; ver também
   Berman–Tenner 2022 e Cavey–Dennin–Tenner 2026 sobre expansões em padrões). As ocorrências totais
   de padrões de tamanho 3 em Av(132) e Av(123) são de Bóna (2010, 2012) e Homberger (EJC 2012,
   arXiv:1206.0320). Logo as fórmulas de ΣS são corolários (não enunciados) desses resultados:
   reenquadrar como corolário e citar. D não tem essa expansão (valor absoluto).
2. Citar como relacionados:
   - Li (2026, Zenodo 10.5281/zenodo.22369862): dois pontos fixos em Av(123) por distância;
     prova a Conjectura A.2 de Birmajer–Gil–Tirrell–Weiner. Objeto diferente de h_n(d). Sem revisão
     por pares.
   - Hoffman–Rizzolo–Slivken, parte II (arXiv:1506.04174): pontos fixos de 123 e 231 via excursão.
   - Krityakierne–Thanatipanonda–Zeilberger (arXiv:2609.10492): deficiências duplas em classes de
     padrões.
   - Archer–Geary–Laudone (arXiv:2412.11999): permutações rasas (depth mínimo) que evitam padrões.
   - Chelikavada–Panzo (arXiv:2311.04623): pontos fixos com viés.

## Busca direcionada: lei de 132 e o funcional F (2026-12-03, `lit/search_F.sh`, 480 resultados)
Nada sobre o footrule em Av(132) nem sobre F = ∫_0^{1/2} min_{|t−1/2|≤r} e(t) dr. O mais próximo:
Janson (CPC 2017, arXiv:1401.5679), leis-limite de contagens de padrões em Av(132) como funcionais
da excursão. Não cobre D (D não é função de padrões); citado no paper. Dukes–Reifegerste (2009):
área do diagrama, outra estatística.
