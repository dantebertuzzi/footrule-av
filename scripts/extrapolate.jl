# Extrapola (razão, assimetria, curtose) para n → ∞ ajustando a + b n^{-γ} + c n^{-2γ} (mínimos quadrados).
function stats(M, n, pat)
    T = big(n)*(n+1)÷2
    X = pat == 231 ? M : [sum(binomial(big(k), i)*T^(k-i)*(-1)^i*M[i+1] for i in 0:k) for k in 0:4]
    m = [X[k+1]/X[1] for k in 1:4]; mu = m[1]; v = m[2] - mu^2
    Float64.([m[2]/mu^2, (m[3] - 3mu*m[2] + 2mu^3)/v^(3//2) |> Float64, (m[4] - 4mu*m[3] + 6mu^2*m[2] - 3mu^4)/v^2])
end
for (pat, γ) in ((132, 0.5), (231, 0.25))
    rows = [parse.(BigInt, split(l, "\t")) for l in readlines("out/moments_$(pat).tsv")[2:end]]
    ns = 80:10:200
    S = [stats(rows[n][2:end], n, pat) for n in ns]
    A = hcat(ones(length(ns)), [n^-γ for n in ns], [n^(-2γ) for n in ns])
    est = [round((A \ [S[i][j] for i in eachindex(ns)])[1], digits=4) for j in 1:3]
    println("Av($pat), correção n^-$γ: limite estimado (razão, assimetria, curtose) = $est")
end
println("Airy: (1.061, 0.7006, 3.5604)")
