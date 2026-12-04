import FootruleAv.Basic

/-!
# Teoremas 1–3 e totais da tabela, verificados pelo kernel para n pequeno

`decide` puro: o kernel avalia as definições de `Basic.lean` (sem código compilado).
Cada enunciado vale para todo `d` com `|d| ≤ n` (fora de `|d| ≤ n − 1` os dois lados são 0).
-/

namespace FootruleAv

/-- Teorema 1 (132, Elizalde), n = 1..6. -/
theorem thm1_small : (List.range 7).all (fun n => (dRange n).all fun d => h [1,3,2] n d == thm1 n d) = true := by
  decide +kernel

/-- Teorema 2 (123), n = 1..6. -/
theorem thm2_small : (List.range 7).all (fun n => (dRange n).all fun d => h [1,2,3] n d == thm2 n d) = true := by
  decide +kernel

/-- Teorema 3 (231), n = 1..6. -/
theorem thm3_small : (List.range 7).all (fun n => (dRange n).all fun d => h [2,3,1] n d == thm3 n d) = true := by
  decide +kernel

/-- Tabela 1 do paper (Σ D e Σ S), n = 1..6. -/
theorem table_sumD_132 : (List.range 6).map (fun n => sumD [1,3,2] (n+1)) = [0, 2, 14, 76, 374, 1748] := by decide +kernel
theorem table_sumD_231 : (List.range 6).map (fun n => sumD [2,3,1] (n+1)) = [0, 2, 12, 60, 276, 1220] := by decide +kernel
theorem table_sumD_123 : (List.range 6).map (fun n => sumD [1,2,3] (n+1)) = [0, 2, 16, 86, 428, 1996] := by decide +kernel
theorem table_sumS_132 : (List.range 6).map (fun n => sumS [1,3,2] (n+1)) = [0, 2, 22, 164, 1030, 5868] := by decide +kernel
theorem table_sumS_231 : (List.range 6).map (fun n => sumS [2,3,1] (n+1)) = [0, 2, 18, 116, 650, 3372] := by decide +kernel
theorem table_sumS_123 : (List.range 6).map (fun n => sumS [1,2,3] (n+1)) = [0, 2, 24, 186, 1192, 6868] := by decide +kernel

end FootruleAv
