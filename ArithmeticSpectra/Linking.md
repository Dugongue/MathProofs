# Quadratic linking signs in a fixed tensor pencil

[Deninger's discussion of primes and knots](https://arxiv.org/pdf/2301.11643#page=4) compares the quadratic residue symbol to the sign of a mod-two linking number. The construction of a universal graph by quadratic reciprocity is classical, as described by [Cameron, The Random Graph, p. 3](https://arxiv.org/pdf/1301.7544#page=3). Here we realize that graph, and its antisymmetric counterpart, by a single tensor count observable. Its first visible extension degree can be arbitrarily large. This uses arithmetic linking signs only. It constructs no embedded knots.

## A count that reads the sign

Let $\ell=2g+1$ be a prime congruent to $3$ modulo four. Let $S,T(b)$ be the fixed source and target pencil of [Spectral, §1](Spectral/Spectral.md) for the single coefficient $b$ in $y^2=x^\ell+b$. Use the parameter values $b=a^\ell$ for positive integers $a$. The point $(-a,0)$ supplies integral witnesses, so ordinary tensor rank stays at the common flattening bound over every field.

Take an odd prime $p$ of order $g$ modulo $\ell$ and a label $a$ coprime to $p$. For $Q=p^n$ divide the raw witness count by the known factor $D_g(\mathbb F_Q)$ from Spectral and denote the result by $N_n(a)$. Then

$$
 p^n-N_n(a)=\left(\frac{a}{p}\right)^n (p^n-N_n(1)).
$$

Indeed substitute $x=au$ in the quadratic character sum, and use that the quadratic character of $\mathbb F_{p^n}$ restricts to the $n$-th power of the one over $\mathbb F_p$. Thus every rotation-invariant spectral statistic is independent of $a$ at $p$.

For $1\le n<g$ the power map is bijective, so $N_n(a)=p^n$. At $n=g$ the nonzero $x$ occur in free orbits of size $\ell$ under multiplication by $\ell$-th roots of unity, leaving just the contribution from $x=0$ modulo $\ell$. As $g$ and $\ell$ are odd,

$$
 N_g(a)-1\equiv \left(\frac{a}{p}\right)\pmod\ell .
$$

This reads the sign unambiguously. Division by the auxiliary factor must be done in the integers **before** reducing. The factor may vanish modulo $\ell$. The two labels of opposite sign also give disjoint Frobenius spectra, by the numerator argument in Spectral §3, since the two middle coefficients are nonzero and opposite. At each smaller residue degree the failure persists over finite local rings with that residue field by smooth lifting.

## A graph or a tournament

Use as vertices all primes $p\ge5$ of order $g$ modulo $\ell$ with a fixed choice of $p\bmod4$ in $\{1,3\}$. At vertex $p$ read the above sign for the label $a=q$ of any other vertex. Use the negative sign to declare adjacency in the first case, or an arrow from $p$ to $q$ in the second. Quadratic reciprocity gives symmetry in the first case and exactly one direction in the second.

Given $k$ existing vertices and any requested signs, pick a new prime label with the required square or nonsquare class modulo each vertex, with the prescribed class modulo four, and with a fixed residue of order $g$ modulo $\ell$. The Chinese remainder theorem and Dirichlet's theorem give infinitely many choices. The prime number theorem for progressions gives relative density $2^{-k}$ inside the vertex set when all residues of order $g$ are allowed. This proves the extension property and realizes every finite graph or tournament as an induced substructure. The construction is effective by searching primes, with no efficiency claim. For $g=1$ the first observable is already over the prime field. Infinitely many choices of $\ell$ give unbounded delays.

## Keeping the graph and the decision problem separate

Take the product with the single-copy arithmetic family of [Joint](Joint.md) over $\mathbb Z$. Put $t$ in one coefficient slot and $b$ in another. This gives one source with an affine two-parameter target by the same product theorem. Divide the raw count by the new auxiliary factor and by the known positive count of the arithmetic family. The signs just constructed survive unchanged. For each $a$ the curve has its integral point, so integral solvability at $(t,a^\ell)$ depends only on $t$. At each fixed $a$ the finite-ring point functor is independent of $t$ up to natural isomorphism. Thus these pairwise signs can encode arbitrary finite combinatorics even when the entire set of finite observations misses a separate halting problem. No undecidability claim is made for computing a quadratic symbol.
