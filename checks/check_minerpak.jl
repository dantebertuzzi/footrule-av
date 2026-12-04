include("../src/MinerPak.jl"); using .MinerPak
# 123 contra a força bruta (av14.txt, código independente) e o exemplo P_4 dos slides
refD = [0, 2, 16, 86, 428, 1996, 9056, 40078, 174940, 753908, 3222536, 13669124, 57670312, 242077624]
refS = [0, 2, 24, 186, 1192, 6868, 36976, 189946, 942824, 4558940, 21594960, 100606052, 462331664, 2100426856]
D, S, T = totals_pv(P123, 14)
println("123: Miner–Pak = força bruta (ΣD, ΣS) n ≤ 14: ", D == refD && S == refS)
println("123: Σ_jk P_n = n·Catalan: ", T == [n*(binomial(big(2n),n)÷(n+1)) for n in 1:14])
println("P_4 = ", [Int(P123(4,j,k)) for j in 1:4, k in 1:4])
# 132 contra o DP (método independente)
tsv = [split(l, "\t") for l in readlines(joinpath(@__DIR__, "../out/totals_132.tsv"))[2:end]]
D2, S2, _ = totals_pv(Q132, 60)
println("132: Miner–Pak = DP (ΣD, ΣS) n ≤ 60: ",
        D2 == [parse(BigInt, t[3]) for t in tsv[1:60]] && S2 == [parse(BigInt, t[4]) for t in tsv[1:60]])
