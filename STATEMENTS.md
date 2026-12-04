# Revisão humana dos enunciados Lean

O Lean garante que **a prova prova o enunciado escrito**, não que o enunciado escrito é o que se
queria dizer. Este arquivo lista toda definição e todo teorema de `lean/`, com o significado
pretendido, para uma pessoa conferir. Só uma pessoa marca `[x]`. Agentes podem anotar
"pré-revisão (IA)", mas nunca marcam a caixa.

Escopo: o Lean **certifica casos finitos** (n ≤ 6, todo d). As provas gerais (todo n) estão em
`docs/` e foram conferidas por computação simbólica (`checks/symbolic*.py`) e numérica (n ≤ 300).
n = 7 estoura o teto de 6 GB de RAM do kernel e não foi incluído.

## Definições (`lean/FootruleAv/Basic.lean`)
- [ ] `perms n`: todas as permutações de {1, …, n} (mesma definição de doubly-sorted). *Teste:* 24
  elementos para n = 4; lista explícita para n = 3.
- [ ] `subseq3`, `rankOf`, `avoids pat π`: π não tem subsequência de comprimento 3 cujo padrão
  relativo seja `pat`. *Testes:* 2413 contém 231 e evita 321 e 123; |Av_n| = 1, 1, 2, 5, 14, 42
  (Catalan) para 132, 231, 123.
- [ ] `disps π` = (π(i) − i)_{i=1..n} em Int, posições a partir de 1. *Teste:* 312 ↦ (2, −1, −1).
- [ ] `footrule π` = Σ|π(i) − i|; `spearman π` = Σ(π(i) − i)². *Teste:* 312 ↦ 4 e 6.
- [ ] `h pat n d` = #{(π, i) : π ∈ Av_n(pat), π(i) − i = d}.
- [ ] `sumD`, `sumS`: Σ D e Σ S sobre Av_n(pat).
- [ ] `cat` (Catalan por convolução; teste até 429), `choose` (Pascal; C(10,4) = 210).
- [ ] `thm1`, `thm2`, `thm3`: os lados direitos dos Teoremas 1 (132), 2 (123) e 3 (231) do paper,
  valendo 0 fora de |d| ≤ n − 1. *Conferir:* em `thm3` a divisão `/ m` é exata (Nat) e as condições
  j + d ≥ 0, n − 2j − d − 1 ≥ 0 delimitam a soma.

## Teoremas (`lean/FootruleAv/Small.lean`, `decide +kernel`)
- [ ] `thm1_small`: para n ≤ 6 e todo d com |d| ≤ n, h 132 n d = thm1 n d.
- [ ] `thm2_small`: idem para 123 e `thm2`.
- [ ] `thm3_small`: idem para 231 e `thm3`.
- [ ] `table_sumD_*`, `table_sumS_*`: as seis linhas da Tabela 1 do paper para n = 1..6.

Axiomas (`lean/FootruleAv/Axioms.lean`): só propext, Classical.choice, Quot.sound.
