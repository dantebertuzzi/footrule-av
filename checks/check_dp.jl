include("../src/ShiftDP.jl"); include("brute.jl"); using .ShiftDP
N = parse(Int, get(ARGS, 1, "9")); ok = true
for (pat, v) in ((132, [1,3,2]), (231, [2,3,1]))
    TD = totals(pat, abs, N); TS = totals(pat, x->x^2, N); P = dist(pat, N)
    for n in 1:N
        bD, bS, h = brute(v, n)
        hv = [get(h, d, 0) for d in 0:length(P[n])-1]
        good = TD[n] == bD && TS[n] == bS && hv == P[n] && sum(values(h)) == sum(P[n])
        good || (println("FALHA pat=$pat n=$n DP=($(TD[n]),$(TS[n])) brute=($bD,$bS)"); global ok = false)
    end
    println("pat=$pat n≤$N: ", ok ? "DP = força bruta (ΣD, ΣS e distribuição de D)" : "DIVERGE")
end
ok || exit(1)
