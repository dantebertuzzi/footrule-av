# Momentos padronizados de D (231: D/n^{3/2}; 132: (n(n+1)/2 − D)/n^{3/2}) e comparação com
# a área sob a excursão browniana (Airy): E[A] = √(π/8), E[A²] = 5/12, E[A³] = (15/128)√(2π)·... ver abaixo.
include("../src/MomentDP.jl"); using .MomentDP
N = parse(Int, get(ARGS, 1, "200"))
for pat in (231, 132)
    Ms = moments(pat, N)
    open("out/moments_$(pat).tsv", "w") do io
        println(io, "n\tM0\tM1\tM2\tM3\tM4")
        for n in 1:N; println(io, join([n; Ms[n]], "\t")); end
    end
    println("== Av($pat)")
    for n in (50, 100, 150, 200)
        n > N && continue
        M = Ms[n]; T = n*(n+1)÷2
        # momentos da variável X (231: D; 132: T − D) via binômio
        X = pat == 231 ? M : [sum(binomial(big(k), i)*big(T)^(k-i)*(-1)^i*M[i+1] for i in 0:k) for k in 0:4]
        m = [Float64(X[k+1]/X[1]) for k in 0:4]
        mu = m[2]; v = m[3] - mu^2
        sk = (m[4] - 3mu*m[3] + 2mu^3)/v^1.5
        ku = (m[5] - 4mu*m[4] + 6mu^2*m[3] - 3mu^4)/v^2
        println("n=$n  E/n^1.5=$(round(mu/n^1.5,digits=4))  E[X²]/E[X]²=$(round(m[3]/mu^2,digits=4))  assimetria=$(round(sk,digits=4))  curtose=$(round(ku,digits=4))")
    end
end
println("Airy (área da excursão): E[A²]/E[A]² = 10/(3π) = ", round(10/(3π), digits=4))
