# Recorrência exata para a_n = Σ_{Av_n(132)} X², X = C(n+1,2) − D:
#   Σ_{i=0}^{R} P_i(n) a_{n+i} = 0, grau(P_i) ≤ G, coeficientes inteiros (núcleo exato sobre Q).
# Confere em todos os termos até n = 200 e estende a sequência até N.
include("../src/ExactNull.jl"); using .ExactNull
a = [parse(BigInt, split(l, "\t")[3]) for l in readlines(joinpath(@__DIR__, "../out/sumX2_132.tsv"))[2:end]]
R, G = 5, 4; nun = (R + 1) * (G + 1)
row(n) = Rational{BigInt}[big(n)^j * a[n+i] for i in 0:R for j in 0:G]
M = vcat([permutedims(row(n)) for n in 1:nun+10]...)
c = exact_kernel(M)
P(i, n) = sum(c[i*(G+1)+j+1] * big(n)^j for j in 0:G)
ok = all(n -> sum(P(i, n) * a[n+i] for i in 0:R) == 0, 1:length(a)-R)
println("recorrência (R=$R, G=$G) confere em n ≤ $(length(a)): $ok")
for i in 0:R; println("P_$i(n) = ", [c[i*(G+1)+j+1] for j in 0:G]); end
N = parse(Int, get(ARGS, 1, "20000"))
b = copy(a)
for n in length(a)-R+1:N-R
    q, r = divrem(-sum(P(i, n) * b[n+i] for i in 0:R-1), P(R, n))
    r == 0 || error("divisão não exata em n = $n")
    push!(b, q)
end
open(joinpath(@__DIR__, "../out/sumX2_132_long.txt"), "w") do io; foreach(x -> println(io, x), b); end
println("estendido até n = ", length(b))
