# Conjectura h_n(d) em Av(123) contra Miner–Pak (n ≤ 40) e a soma simples de ΣD, ΣS contra out/ (n ≤ 300).
include("../src/MinerPak.jl"); using .MinerPak
cat(r) = binomial(big(2r), r) ÷ (r+1)
hconj(n, d) = iseven(n+d) ? 2cat(n-1) : 2cat(n-1) - cat((n-1+abs(d))÷2)*cat((n-1-abs(d))÷2)
ok = all(n -> all(d -> hconj(n, d) == sum((P123(n,j,j+d) for j in 1:n if 1<=j+d<=n); init=big(0)), -(n-1):n-1), 1:40)
println("h_n(d) de 123 conjecturado = Miner–Pak, n ≤ 40: $ok")
t = [split(l, "\t") for l in readlines(joinpath(@__DIR__, "../out/totals_123.tsv"))[2:end]]
D(n) = sum(abs(d)*hconj(n, d) for d in -(n-1):n-1)
S(n) = sum(d^2*hconj(n, d) for d in -(n-1):n-1)
Dsum(n) = 2n*(n-1)*cat(n-1) - 2sum(((n-1-2b)*cat(b)*cat(n-1-b) for b in 0:(n-1)÷2); init=big(0))
println("ΣD(123) = Σ|d| h = soma simples = valores de out/, n ≤ 300: ",
        all(n -> D(n) == parse(BigInt, t[n][3]) == Dsum(n), 1:300))
println("ΣS(123) = Σ d² h = valores de out/, n ≤ 300: ", all(n -> S(n) == parse(BigInt, t[n][4]), 1:300))
