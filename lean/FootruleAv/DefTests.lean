import FootruleAv.Basic

/-!
# Testes das definições (exemplos conferidos à mão)
-/

namespace FootruleAv

-- perms: tamanhos n! e um exemplo
example : (perms 4).length = 24 := by decide
example : (perms 3) = [[3,2,1],[2,3,1],[2,1,3],[3,1,2],[1,3,2],[1,2,3]] := by decide
-- padrão relativo e evitação: 2413 contém 231 (2,4,1) e evita 321 e 123
example : rankOf [5, 9, 2] = [2, 3, 1] := by decide
example : avoids [2,3,1] [2,4,1,3] = false := by decide
example : avoids [3,2,1] [2,4,1,3] = true := by decide
example : avoids [1,2,3] [2,4,1,3] = true := by decide
-- Catalan: |Av_n(σ)| = 1, 2, 5, 14, 42 para as três classes
example : (List.range 6).map (fun n => (av [1,3,2] n).length) = [1, 1, 2, 5, 14, 42] := by decide
example : (List.range 6).map (fun n => (av [2,3,1] n).length) = [1, 1, 2, 5, 14, 42] := by decide
example : (List.range 6).map (fun n => (av [1,2,3] n).length) = [1, 1, 2, 5, 14, 42] := by decide
example : (List.range 8).map cat = [1, 1, 2, 5, 14, 42, 132, 429] := by decide
-- deslocamentos, footrule e Spearman: π = 3 1 2 → (2, −1, −1), D = 4, S = 6
example : disps [3, 1, 2] = [2, -1, -1] := by decide
example : footrule [3, 1, 2] = 4 := by decide
example : spearman [3, 1, 2] = 6 := by decide
-- binomial
example : choose 10 4 = 210 := by decide

end FootruleAv
