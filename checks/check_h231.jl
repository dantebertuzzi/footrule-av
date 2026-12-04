# Teorema 3 (231): h_n(d) = Σ_{j ≥ max(0,−d)} Cat_{j+d}·(j+1)/(n−j−d)·C(2n−2j−2d, n−2j−d−1)
# contra a força bruta (n ≤ 10) e contra ΣD, ΣS do DP (n ≤ 200).
include("brute.jl")
cat(r) = binomial(big(2r), r) ÷ (r+1)
function h231(n, d)
    s = big(0)
    for j in max(0, -d):n
        k = n - 2j - d - 1; k < 0 && break
        s += cat(j+d) * ((j+1) * binomial(big(2n-2j-2d), k)) ÷ (n-j-d)
    end
    s
end
function hbrute(n)
    h = Dict{Int,Int}()
    eachperm(n) do p
        contains(p, [2,3,1]) && return
        for i in 1:n; d = p[i]-i; h[d] = get(h, d, 0) + 1; end
    end
    h
end
println("h231 = força bruta, n ≤ 10: ", all(n -> (hb = hbrute(n); all(d -> h231(n,d) == get(hb,d,0), -n:n)), 1:10))
t = [split(l, "\t") for l in readlines(joinpath(@__DIR__, "../out/totals_231.tsv"))[2:end]]
println("Σ|d|h e Σd²h = DP, n ≤ 200: ", all(1:200) do n
    sum(abs(d)*h231(n,d) for d in -n:n) == parse(BigInt, t[n][3]) &&
    sum(d^2*h231(n,d) for d in -n:n) == parse(BigInt, t[n][4]) end)
println("Σ_d h = n·Cat_n, n ≤ 200: ", all(n -> sum(h231(n,d) for d in -n:n) == n*cat(n), 1:200))
println("h_n(0) (pontos fixos), n=1..10: ", [h231(n,0) for n in 1:10])
