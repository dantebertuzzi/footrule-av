/-!
# Definições: permutações, padrões de tamanho 3, deslocamento, footrule e Spearman

Permutações de `[n]` são listas de `Nat` com os valores `1, …, n`; a posição de uma entrada é
contada a partir de 1.

* `perms n`: todas as permutações de `[n]`, por inserção (mesma definição de doubly-sorted).
* `avoids pat π`: nenhuma subsequência de comprimento 3 de `π` tem o padrão relativo `pat`
  (por exemplo `[2,3,1]`).
* `disps π`: a lista dos deslocamentos `π(i) − i` (em `Int`).
* `footrule π = Σ |π(i) − i|`, `spearman π = Σ (π(i) − i)²`.
* `h pat n d = #{(π, i) : π ∈ Av_n(pat), π(i) − i = d}`.
-/

namespace FootruleAv

/-- Insere `x` em todas as posições de uma lista. -/
def insertAll (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertAll x ys).map (y :: ·)

/-- Todas as permutações de `[n] = {1, …, n}`. -/
def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n + 1 => (perms n).flatMap (insertAll (n + 1))

/-- Todas as subsequências de comprimento 3 (na ordem original). -/
def subseq3 : List Nat → List (List Nat)
  | [] => []
  | x :: xs =>
    let pairs := (List.range xs.length).flatMap fun j =>
      (List.range xs.length).filterMap fun k =>
        if j < k then some [x, xs.getD j 0, xs.getD k 0] else none
    pairs ++ subseq3 xs

/-- Padrão relativo de uma lista de valores distintos: posto (1, 2, 3, …) de cada entrada. -/
def rankOf (t : List Nat) : List Nat := t.map fun v => (t.filter (· ≤ v)).length

/-- `π` evita o padrão `pat` (de comprimento 3). -/
def avoids (pat : List Nat) (π : List Nat) : Bool := (subseq3 π).all fun t => rankOf t != pat

/-- `Av_n(pat)`. -/
def av (pat : List Nat) (n : Nat) : List (List Nat) := (perms n).filter (avoids pat)

/-- Deslocamentos `π(i) − i`, com posições a partir de `i`. -/
def dispsFrom : Nat → List Nat → List Int
  | _, [] => []
  | i, x :: xs => ((x : Int) - (i : Int)) :: dispsFrom (i + 1) xs

def disps (π : List Nat) : List Int := dispsFrom 1 π

/-- Footrule de Spearman `D(π) = Σ |π(i) − i|`. -/
def footrule (π : List Nat) : Nat := ((disps π).map Int.natAbs).foldl (· + ·) 0

/-- `S(π) = Σ (π(i) − i)²`. -/
def spearman (π : List Nat) : Nat := ((disps π).map fun d => d.natAbs * d.natAbs).foldl (· + ·) 0

/-- Distribuição do deslocamento: `#{(π, i) : π ∈ Av_n(pat), π(i) − i = d}`. -/
def h (pat : List Nat) (n : Nat) (d : Int) : Nat :=
  ((av pat n).map fun π => (disps π).count d).foldl (· + ·) 0

/-- Totais `Σ D` e `Σ S` sobre `Av_n(pat)`. -/
def sumD (pat : List Nat) (n : Nat) : Nat := ((av pat n).map footrule).foldl (· + ·) 0
def sumS (pat : List Nat) (n : Nat) : Nat := ((av pat n).map spearman).foldl (· + ·) 0

/-- Números de Catalan pela convolução `Cat_{n+1} = Σ Cat_k Cat_{n−k}`. -/
def catList : Nat → List Nat
  | 0 => [1]
  | n + 1 => let l := catList n; l ++ [(List.zipWith (· * ·) l l.reverse).foldl (· + ·) 0]

def cat (n : Nat) : Nat := (catList n).getD n 0

/-- Binomial pela recursão de Pascal. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- Deslocamentos possíveis em `[n]`: `−(n−1), …, n−1`. -/
def dRange (n : Nat) : List Int := (List.range (2 * n + 1)).map fun (k : Nat) => (k : Int) - (n : Int)

/-! ## Fórmulas dos Teoremas 1–3 do paper -/

/-- Teorema 1 (132; Elizalde): `h_n(d) = Σ_{r=|d|}^{n−1} Cat_r Cat_{n−1−r}` para `|d| ≤ n − 1`. -/
def thm1 (n : Nat) (d : Int) : Nat :=
  if d.natAbs < n then
    ((List.range n).filter (fun r => d.natAbs ≤ r)).foldl (fun s r => s + cat r * cat (n - 1 - r)) 0
  else 0

/-- Teorema 2 (123): `2 Cat_{n−1}` se `n + d` é par; senão `2 Cat_{n−1} − Cat_a Cat_b`,
`a = (n−1+|d|)/2`, `b = (n−1−|d|)/2`; zero fora de `|d| ≤ n − 1`. -/
def thm2 (n : Nat) (d : Int) : Nat :=
  if n = 0 ∨ n ≤ d.natAbs then 0
  else if (n + d.natAbs) % 2 = 0 then 2 * cat (n - 1)
  else 2 * cat (n - 1) - cat ((n - 1 + d.natAbs) / 2) * cat ((n - 1 - d.natAbs) / 2)

/-- Teorema 3 (231): `h_n(d) = Σ_{j ≥ max(0,−d)} Cat_{j+d} (j+1)/(n−j−d) · C(2n−2j−2d, n−2j−d−1)`
(a divisão é exata). Somamos `j` de 0 a `n` com a condição `j + d ≥ 0` e `n − 2j − d − 1 ≥ 0`. -/
def thm3 (n : Nat) (d : Int) : Nat :=
  (List.range (n + 1)).foldl (fun (s : Nat) (j : Nat) =>
    let jd : Int := (j : Int) + d
    let k : Int := (n : Int) - 2 * (j : Int) - d - 1
    if jd < 0 ∨ k < 0 then s
    else
      let m := ((n : Int) - (j : Int) - d).toNat
      s + cat jd.toNat * ((j + 1) * choose (2 * m) k.toNat / m)) (0 : Nat)

end FootruleAv
