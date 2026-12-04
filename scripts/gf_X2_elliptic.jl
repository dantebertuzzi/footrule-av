# Ansatz para G(x) = Σ a_n x^n, a_n = Σ_{Av_n(132)} X²:
#   den(x)·G = (p1 + s p2)·K̃ + (p3 + s p4)·Ẽ + (p5 + s p6),  s = √(1−4x),
#   K̃ = Σ C(2m,m)² x^{2m} = 2F1(1/2,1/2;1;16x²),  Ẽ = 2F1(−1/2,1/2;1;16x²) = Σ −C(2m,m)²/(2m−1) x^{2m}.
# Resolve os p_i (grau ≤ d) por álgebra linear exata e confere em todos os termos até n = 200.
include("../src/ExactNull.jl"); using .ExactNull
a = [parse(BigInt, split(l, "\t")[3]) for l in readlines(joinpath(@__DIR__, "../out/sumX2_132.tsv"))[2:end]]
N = length(a)                                  # a[n] = a_n, n = 1..N; a_0 = 0
T = Rational{BigInt}
ser(f) = T[f(k) for k in 0:N]
G  = vcat(T(0), T.(a))
S  = ser(k -> k == 0 ? T(1) : -2 * binomial(big(2k - 2), k - 1) // k)          # √(1−4x)
K  = ser(k -> iseven(k) ? T(binomial(big(k), k ÷ 2)^2) : T(0))
E  = ser(k -> iseven(k) ? T(-binomial(big(k), k ÷ 2)^2 // (k - 1)) : T(0))
mul(u, v) = T[sum(u[i+1] * v[k-i+1] for i in 0:k) for k in 0:N]
shift(u, j) = vcat(zeros(T, j), u[1:end-j])
function attempt(den, d)
    lhs = mul(den, G)
    B = [K, mul(S, K), E, mul(S, E), ser(k -> T(k == 0)), S]
    cols = [shift(b, j) for b in B for j in 0:d]
    M = hcat(cols..., -lhs)
    rows = 1:min(N + 1, length(cols) + 40)
    c = exact_kernel(M[rows, :])
    (c === nothing || c[end] == 0) && return nothing
    v = c .// c[end]
    all(k -> sum(v[j] * cols[j][k] for j in eachindex(cols)) == lhs[k], 1:N+1) ? v : nothing
end
poly(cs) = (p = zeros(T, length(cs) + 1); p[1] = 1; p)
dens = Dict("(1−4x)^3"   => mul(mul(ser(k -> T([1,-4][min(k,1)+1]) * (k <= 1)), ser(k -> T([1,-4][min(k,1)+1]) * (k <= 1))), ser(k -> T([1,-4][min(k,1)+1]) * (k <= 1))))
lin(c) = ser(k -> k == 0 ? T(1) : k == 1 ? T(c) : T(0))
powr(u, e) = e == 0 ? ser(k -> T(k == 0)) : mul(u, powr(u, e - 1))
for (α, β) in ((2, 0), (3, 0), (3, 1), (4, 1), (4, 2)), d in (4, 6, 8, 10)
    den = mul(powr(lin(-4), α), powr(lin(4), β))
    v = attempt(den, d)
    if v !== nothing
        println("achou: den = (1−4x)^$α (1+4x)^$β, grau $d")
        nm = ["K", "sK", "E", "sE", "1", "s"]
        for (i, s) in enumerate(nm); println("  p[$s] = ", v[(i-1)*(d+1)+1:i*(d+1)]); end
        exit()
    else
        println("não: α=$α β=$β d=$d")
    end
end
