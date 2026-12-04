# Adivinhação de recorrências P-recursivas Σ_{i=0}^{r} p_i(n) a(n+i) = 0, deg p_i ≤ d,
# por núcleo de matriz módulo um primo grande (sobreamostrado: linhas ≥ incógnitas + 20).
module Guess
export guess_prec
const P = 2305843009213693951  # 2^61 − 1
mulm(a, b) = Int(widen(a)*widen(b) % P)
function powm(a, e); r = 1; a %= P; while e > 0; e & 1 == 1 && (r = mulm(r, a)); a = mulm(a, a); e >>= 1; end; r; end
invm(a) = powm(mod(a, P), P-2)
function nullspace_mod(M)
    M = copy(M); m, k = size(M); piv = Int[]; row = 1
    for c in 1:k
        r = findfirst(i -> M[i, c] != 0, row:m); r === nothing && continue; r += row-1
        M[row, :], M[r, :] = M[r, :], M[row, :]
        iv = invm(M[row, c]); M[row, :] = mulm.(M[row, :], iv)
        for i in 1:m
            i != row && M[i, c] != 0 && (f = M[i, c]; M[i, :] = mod.(M[i, :] .- mulm.(f, M[row, :]), P))
        end
        push!(piv, c); row += 1; row > m && break
    end
    free = setdiff(1:k, piv); length(free)
end
"Retorna (r, d) mínimos (por r+d) com núcleo não trivial, ou nothing."
function guess_prec(a::Vector{BigInt}; rmax=10, dmax=20, slack=20)
    am = [Int(mod(x, P)) for x in a]; N = length(a)
    for tot in 1:(rmax+dmax), r in 1:min(rmax, tot)
        d = tot - r; d > dmax && continue
        k = (r+1)*(d+1); rows = N - r; rows < k + slack && continue
        M = zeros(Int, rows, k)
        for n in 1:rows, i in 0:r, j in 0:d
            M[n, i*(d+1)+j+1] = mulm(powm(n, j), am[n+i])
        end
        nullspace_mod(M) > 0 && return (r, d, rows, k)
    end
    nothing
end
end
