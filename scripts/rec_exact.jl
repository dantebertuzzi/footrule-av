# Recorrência exata Σ_{i=0}^r p_i(n) a(n+i) = 0 (deg ≤ d), com checagem em todos os termos.
include("../src/ExactNull.jl"); using .ExactNull
f, col, r, d = ARGS[1], parse(Int, ARGS[2]), parse(Int, ARGS[3]), parse(Int, ARGS[4])
a = [parse(BigInt, split(l, "\t")[col]) for l in readlines(f)[2:end]]
k = (r+1)*(d+1); rows = k + 15
M = zeros(Rational{BigInt}, rows, k)
for n in 1:rows, i in 0:r, j in 0:d; M[n, i*(d+1)+j+1] = big(n)^j * a[n+i]; end
w = exact_kernel(M)
p = [[w[i*(d+1)+j+1] for j in 0:d] for i in 0:r]
ev(c, n) = sum(c[j+1]*big(n)^j for j in 0:d)
ok = all(sum(ev(p[i+1], n)*a[n+i] for i in 0:r) == 0 for n in 1:length(a)-r)
println("recorrência (ajustada em $rows equações) vale em n = 1..$(length(a)-r): $ok")
for i in 0:r; println("  p_$i(n) = ", join(["$(p[i+1][j+1])·n^$j" for j in 0:d if p[i+1][j+1] != 0], " + ")); end
