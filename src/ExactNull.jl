# Núcleo exato sobre Q (eliminação com Rational{BigInt}); devolve vetor inteiro primitivo.
module ExactNull
export exact_kernel
function exact_kernel(M::Matrix{Rational{BigInt}})
    M = copy(M); m, k = size(M); piv = Int[]; row = 1
    for c in 1:k
        r = findfirst(i -> M[i, c] != 0, row:m); r === nothing && continue; r += row-1
        M[row, :], M[r, :] = M[r, :], M[row, :]; M[row, :] ./= M[row, c]
        for i in 1:m; i != row && M[i, c] != 0 && (M[i, :] .-= M[i, c] .* M[row, :]); end
        push!(piv, c); row += 1; row > m && break
    end
    free = setdiff(1:k, piv); isempty(free) && return nothing
    f = free[1]; v = zeros(Rational{BigInt}, k); v[f] = 1
    for (i, c) in enumerate(piv); v[c] = -M[i, f]; end
    L = lcm(denominator.(v)); w = numerator.(v .* L); g = gcd(w); w .÷ g
end
end
