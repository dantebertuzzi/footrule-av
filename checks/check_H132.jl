# Confere H(x,u) = x C(x) C(xu) / (1 − x C(xu) − (x/u) C(x/u)) contra a matriz de Miner–Pak:
# [x^n u^d] H = h_n(d) = Σ_j Q_n(j, j+d).  Séries em x com coeficientes de Laurent em u (Dict).
include("../src/MinerPak.jl"); using .MinerPak
N = 12
Cat = [binomial(big(2n), n) ÷ (n+1) for n in 0:N]
L = Dict{Int,BigInt}                       # polinômio de Laurent em u
ser() = [L() for _ in 0:N]
addto!(a::L, b::L, c=1) = (for (k, v) in b; a[k] = get(a, k, 0) + c*v; end; a)
lmul(a::L, b::L) = (r = L(); for (i, x) in a, (j, y) in b; r[i+j] = get(r, i+j, 0) + x*y; end; r)
smul(A, B) = [foldl((acc, i) -> addto!(acc, lmul(A[i+1], B[n-i+1])), 0:n; init=L()) for n in 0:N]
Cx  = [L(0 => Cat[n+1]) for n in 0:N]             # C(x)
Cxu = [L(n => Cat[n+1]) for n in 0:N]             # C(xu)
Cxv = [L(-n => Cat[n+1]) for n in 0:N]            # C(x/u)
X = ser(); X[2] = L(0 => 1)                       # x
Xv = ser(); Xv[2] = L(-1 => 1)                    # x/u
K = smul(X, Cxu); addto!.(K, smul(Xv, Cxv))       # K = xC(xu) + (x/u)C(x/u)
G = ser(); G[1] = L(0 => 1); Kp = G               # 1/(1−K) = Σ K^j
for j in 1:N; global Kp = smul(Kp, K); addto!.(G, Kp); end
Hs = smul(smul(smul(X, Cx), Cxu), G)
ok = all(1:N) do n
    all(-n:n) do d
        get(Hs[n+1], d, 0) == sum((Q132(n, j, j+d) for j in 1:n if 1 <= j+d <= n); init=big(0))
    end
end
println("H(x,u) de 132 = diagonais de Miner–Pak, n ≤ $N: $ok")
