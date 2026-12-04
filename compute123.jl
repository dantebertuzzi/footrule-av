include("src/MinerPak.jl"); using .MinerPak
N = parse(Int, get(ARGS, 1, "300"))
D, S, T = totals_pv(P123, N)
open("out/totals_123.tsv", "w") do io
    println(io, "n\tcatalan\tsumD\tsumS")
    for n in 1:N; println(io, "$n\t$(T[n]÷n)\t$(D[n])\t$(S[n])"); end
end
