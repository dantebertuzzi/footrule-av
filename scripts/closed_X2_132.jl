# Ajuste exato: Σ_{π∈Av_n(132)} X^k = A(n)·4^n + B(n)·C(2n,n) + E(n)·16^n/C(2n,n), polinômios de grau ≤ g.
# X = C(n+1,2) − D. Ajusta em n = 1..m e confere nos termos restantes até n = 200.
include("../src/ExactNull.jl"); using .ExactNull
t = [parse.(BigInt, split(l, "\t")) for l in readlines(joinpath(@__DIR__, "../out/moments_132.tsv"))[2:end]]
function sumXk(r, k)
    n = r[1]; c = binomial(big(n + 1), 2); M = r[2:6]
    sum(binomial(k, j) * c^(k - j) * (-1)^j * M[j+1] for j in 0:k)
end
for k in 1:parse(Int, get(ARGS, 1, "2")), g in 0:6
    y = [sumXk(r, k) for r in t]; N = length(y)
    basis(n) = vcat(Rational{BigInt}[big(n)^i * big(4)^n for i in 0:g], Rational{BigInt}[big(n)^i * binomial(big(2n), n) for i in 0:g],
                    Rational{BigInt}[big(n)^i * big(16)^n // binomial(big(2n), n) for i in 0:g])
    m = 3(g + 1) + 6
    A = Rational{BigInt}[basis(n)[j] for n in 1:m, j in 1:3(g+1)]
    K = exact_kernel(hcat(A, -Rational{BigInt}.(y[1:m])))
    (K === nothing || K[end] == 0) && continue
    v = K .// K[end]; c = v[1:end-1]
    ok = all(n -> sum(c .* basis(n)) == y[n], 1:N)
    if ok
        println("k=$k grau $g:\n  A = ", c[1:g+1], "\n  B = ", c[g+2:2g+2], "\n  E = ", c[2g+3:end]); break
    end
end
