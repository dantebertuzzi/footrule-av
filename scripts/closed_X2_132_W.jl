# Ajuste exato de a_n = Σ_{Av_n(132)} X² numa base com W_n = Σ_{k=0}^{n} C(2k,k)²/16^k:
#   termos n^i · {4^n, C(2n,n), 16^n/C(2n,n), 4^n W_n, C(2n,n) W_n, 16^n W_n / C(2n,n)}, i ≤ g.
include("../src/ExactNull.jl"); using .ExactNull
a = [parse(BigInt, split(l, "\t")[3]) for l in readlines(joinpath(@__DIR__, "../out/sumX2_132.tsv"))[2:end]]
N = length(a)
W = accumulate(+, [binomial(big(2k), k)^2 // big(16)^k for k in 0:N]); Wn(n) = W[n+1]
fams = [n -> big(4)^n // 1, n -> binomial(big(2n), n) // 1, n -> big(16)^n // binomial(big(2n), n),
        n -> big(4)^n * Wn(n), n -> binomial(big(2n), n) * Wn(n), n -> big(16)^n // binomial(big(2n), n) * Wn(n)]
names = ["4^n", "C(2n,n)", "16^n/C", "4^n W", "C W", "16^n W/C"]
for g in 0:5
    basis(n) = Rational{BigInt}[big(n)^i * f(n) for f in fams for i in 0:g]
    k = length(basis(1)); m = k + 8
    K = exact_kernel(vcat([permutedims(vcat(basis(n), -a[n])) for n in 1:m]...))
    (K === nothing || K[end] == 0) && continue
    c = K[1:end-1] .// K[end]
    if all(n -> sum(c .* basis(n)) == a[n], 1:N)
        println("grau $g: forma fechada confere em n ≤ $N")
        for (j, nm) in enumerate(names); println("  ", nm, ": ", c[(j-1)*(g+1)+1:j*(g+1)]); end
        break
    else
        println("grau $g: não")
    end
end
