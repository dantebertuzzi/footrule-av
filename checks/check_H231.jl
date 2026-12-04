# H231(x,u) = x C(x) C(xu) / (1 − xC(x)(1 + 1/u)) contra a força bruta: [x^n u^d] = #{(π,i): π(i)−i = d}.
include("brute.jl")
N = 9
Cat = [binomial(big(2n), n) ÷ (n+1) for n in 0:N]
L = Dict{Int,BigInt}
addto!(a::L, b::L) = (for (k, v) in b; a[k] = get(a, k, 0) + v; end; a)
lmul(a::L, b::L) = (r = L(); for (i, x) in a, (j, y) in b; r[i+j] = get(r, i+j, 0) + x*y; end; r)
smul(A, B) = [foldl((acc, i) -> addto!(acc, lmul(A[i+1], B[n-i+1])), 0:n; init=L()) for n in 0:N]
Cx = [L(0 => Cat[n+1]) for n in 0:N]; Cxu = [L(n => Cat[n+1]) for n in 0:N]
X = [n == 1 ? L(0 => 1) : L() for n in 0:N]
step = smul(X, Cx); step = [lmul(s, L(0 => 1, -1 => 1)) for s in step]       # xC(1 + 1/u)
G = [n == 0 ? L(0 => 1) : L() for n in 0:N]; Kp = G
for j in 1:N; global Kp = smul(Kp, step); addto!.(G, Kp); end
H = smul(smul(smul(X, Cx), Cxu), G)
function hbrute(n)
    h = L()
    eachperm(n) do p
        contains(p, [2,3,1]) && return
        for i in 1:n; d = p[i] - i; h[d] = get(h, d, 0) + 1; end
    end
    h
end
ok = all(n -> (hb = hbrute(n); all(d -> get(H[n+1], d, 0) == get(hb, d, 0), -n:n)), 1:N)
println("H231(x,u) = força bruta, n ≤ $N: $ok")
