# Constante c0 = lim Σ X² / (Cat_n n³) = 8 E[F²]. Ajuste só em n par (elimina o termo (−1)^n)
# com base n^{-k/2} e n^{-k/2} log n; estabilidade em K e no intervalo.
setprecision(BigFloat, 4000)
b = [parse(BigInt, l) for l in readlines(joinpath(@__DIR__, "../out/sumX2_132_long.txt"))]
catn(n) = binomial(big(2n), n) ÷ (n + 1)
u(n) = BigFloat(b[n]) / (BigFloat(catn(n)) * big(n)^3)
function fit(K, nmax, logs)
    ns = [2 * round(Int, x / 2) for x in range(nmax ÷ 2, nmax, length = K)]
    cols = vcat([n -> BigFloat(n)^(-k / 2) for k in 0:(logs ? K ÷ 2 : K)-1],
                logs ? [n -> BigFloat(n)^(-k / 2) * log(BigFloat(n)) for k in 1:K - K ÷ 2] : [])
    A = [f(n) for n in ns, f in cols]
    A \ [u(n) for n in ns]
end
for logs in (false, true), (K, nmax) in ((20, 20000), (30, 20000), (40, 20000), (40, 12000))
    c = fit(K, nmax, logs)
    println("logs=$logs K=$K nmax=$nmax  c0 = ", string(c[1])[1:42])
end

# Coeficientes do melhor ajuste (com logs): parte sem log e parte com log.
c = fit(50, 20000, true)
println("sem log:  ", [string(x)[1:22] for x in c[1:6]])
println("com log:  ", [string(x)[1:22] for x in c[26:31]])
