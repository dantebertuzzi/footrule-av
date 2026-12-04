# Recorrência de ordem mínima para a_n = Σ X² (Av_n(132)): testa ordem R e grau G crescentes.
include("../src/ExactNull.jl"); using .ExactNull
a = [parse(BigInt, split(l, "\t")[3]) for l in readlines(joinpath(@__DIR__, "../out/sumX2_132.tsv"))[2:end]]
for R in 1:4, G in 1:14
    nun = (R + 1) * (G + 1); nun + 10 > length(a) - R && continue
    row(n) = Rational{BigInt}[big(n)^j * a[n+i] for i in 0:R for j in 0:G]
    c = exact_kernel(vcat([permutedims(row(n)) for n in 1:nun+10]...))
    c === nothing && continue
    P(i, n) = sum(c[i*(G+1)+j+1] * big(n)^j for j in 0:G)
    if all(n -> sum(P(i, n) * a[n+i] for i in 0:R) == 0, 1:length(a)-R)
        println("ordem $R grau $G confere em n ≤ $(length(a))")
        for i in 0:R; println("  P_$i = ", [c[i*(G+1)+j+1] for j in 0:G]); end
        break
    end
end
