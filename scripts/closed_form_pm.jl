# Tenta a(n) = A(n)·4^n + B(n)·C(2n,n) + E(n), A,B,E polinômios racionais de grau ≤ g (n ≥ n0).
include("../src/ExactNull.jl"); using .ExactNull
f, col, g = ARGS[1], parse(Int, ARGS[2]), parse(Int, ARGS[3]); n0 = parse(Int, get(ARGS, 4, "1"))
a = [parse(BigInt, split(l, "\t")[col]) for l in readlines(f)[2:end]]
basis = Function[n -> big(n)^j*big(4)^n for j in 0:g]
append!(basis, [n -> big(n)^j*binomial(big(2n), n) for j in 0:g])
append!(basis, [n -> big(n)^j for j in 0:g]); append!(basis, [n -> big(n)^j*big(-4)^n for j in 0:g]); append!(basis, [n -> big(n)^j*binomial(big(2n),n)*big(-1)^n for j in 0:g])
k = length(basis); rows = k + 20
M = zeros(Rational{BigInt}, rows, k+1)
for (r, n) in enumerate(n0:n0+rows-1); for (c, b) in enumerate(basis); M[r, c] = b(n); end; M[r, k+1] = -a[n]; end
w = exact_kernel(M)
if w === nothing || w[end] == 0; println("sem forma fechada desse tipo (grau ≤ $g)"); exit(); end
c = w[1:k] .// w[end]
ok = all(sum(c[i]*basis[i](n) for i in 1:k) == a[n] for n in n0:length(a))
println("forma fechada vale em n = $n0..$(length(a)): $ok")
nm = ["n^$j·4^n" for j in 0:g]; append!(nm, ["n^$j·C(2n,n)" for j in 0:g]); append!(nm, ["n^$j" for j in 0:g]); append!(nm, ["n^$j·(-4)^n" for j in 0:g]); append!(nm, ["n^$j·(-1)^n·C(2n,n)" for j in 0:g])
for i in 1:k; c[i] != 0 && println("  ", c[i], "  ", nm[i]); end
