# Computing the first ambiguity and counting every shortest difference

For the [four-coordinate mixed observation problem](../TensorMethodsRefinements/Arithmetic.md), the Pell formula admits an exact two-list algorithm. It also determines how many nonzero **signed signal differences** at minimum distance can produce identical modular observations. These differences need not all fit one received word.

Reduce to distinct odd primes with rank-one errors as in the preceding proof. Exact checks and the prime 2 act by injective scaling maps, preserving multiplicity, and larger rank budgets impose no constraints. Put $P=\prod p$, $s=x-x^3$ in $R=\mathbb Z[x]/(x^4+1)$, and $h^*(x)=h(x^{-1})$. A shortest admissible $h$ satisfies

$$
h^*h=S+Ts,\quad S=d^2,\quad S^2-2T^2=P^2,\quad S<\sqrt2P.
$$

Set $g=\gcd(S,T)$, let $m$ count primes congruent to 3 or 5 modulo 8, and let $o$ count primes dividing $g$ congruent to 1 modulo 8.

**Multiplicity theorem.** The exact number of shortest signed differences is

$$
8\,(1+\mathbf 1_{T\ne0})\,2^m\,4^o.
$$

For the pair $7,17$ the count is 16. For $3,17$ it is 64.

## Local choices

Modulo each prime the polynomial $h$ vanishes at exactly two of the four primitive eighth roots. Indeed the rank equals the number of nonzero values by diagonalization over the splitting field. More than two zeros would give $p^3\mid\det C(h)$, impossible. The zeros must be stable under the Frobenius map $\xi\mapsto\xi^p$.

When $p\mid g$, $h^*h$ vanishes everywhere, so one root from each inverse pair is chosen. When $p\nmid g$, the zero set must be an inverse pair, uniquely specified by $S+T(\xi+\xi^{-1})=0$. The two possible inverse pairs have different values of $\xi+\xi^{-1}$.

| $p\bmod8$ | Choices of two zeros | Local factors of $h^*h$ |
|---|---|---|
| 3 or 5 | Two Frobenius orbits, each selecting one root per inverse pair | $p$ |
| 7 | Two inverse pairs | $(a\pm bs)^2$ |
| 1 | Four selections of one root per inverse pair, plus two inverse pairs | $p$ or $(a\pm bs)^2$ |

Here $|a^2-2b^2|=p$. The factors $a\pm bs$ of $h$ realize the two inverse pairs. For a selection of one root per pair use $A\pm Bx^2$ with $p=A^2+B^2$ or $A\pm B(x+x^3)$ with $p=A^2+2B^2$. For $p\equiv1$ both representations exist. The first type groups roots with the same square, while the second groups roots with the same value of $\xi+\xi^3$, pairing $\xi$ with $\xi^3$. These give four distinct selections. Each local factor has determinant $p^2$, hence preserves all zero sets at other primes.

For a fixed system of zero sets, the product $f$ of the indicated factors of $h$ generates the ideal of all signals vanishing on those sets. In fact the ideal has index $P^2$ by the Chinese remainder theorem, since each prescribed pair imposes two independent conditions over the prime field. The principal ideal $fR$ has the same index by its determinant. Thus any shortest difference with these zero sets is $f$ times a unit.

## Unit reduction and the count

For a unit $u$, $u^*u$ is a totally positive unit of $\mathbb Z[\sqrt2]$, identifying $s$ with $\sqrt2$. All such units are powers of $3+2\sqrt2$. To see this, scale one embedding into $[1,3+2\sqrt2)$. The mean of the two embeddings is then an integer in $[1,3)$, and 2 fails the norm-one equation. Conversely multiplying $f$ by $1+s$ realizes a factor $3+2s$ on $f^*f$.

For a product $A+Bs$ of local factors of $h^*h$, choose the power of $3+2s$ minimizing $A$. This places the normalized logarithm

$$
\ell=\log((A+B\sqrt2)/P)
$$

in the interval $(-\log(1+\sqrt2),\log(1+\sqrt2))$, since $A=P\cosh\ell$. An endpoint would give $A=\sqrt2P$, impossible. Equivalently, while $2|B|>A$, multiply by $3-2\operatorname{sgn}(B)s$. This strictly decreases the positive integer $A$.

For the optimal $S$ the determinant fixes $T$ up to sign, and conjugation $x\mapsto-x$ realizes the other sign. For either value, inverse pairs are forced at $p\nmid g$. At each $p\mid g$ all the choices in the table with local factor $p$ can be interchanged without changing $S,T$. Within a fixed system of zeros two generators with the same $h^*h$ differ by a unit with $u^*u=1$. Its coefficient vector has squared length one, giving exactly the eight signed monomials. This proves the count.

## Exact search without logarithms

The table gives $N=2^{\#\{p\equiv7\}}3^{\#\{p\equiv1\}}$ local product choices modulo 8 after merging equal factors. Divide the primes greedily between two lists to balance the products of their choice counts, within a factor of three. Enumerate and reduce each half independently. Normalized logarithms add modulo $2\log(1+\sqrt2)$. For each left entry, the best right match is one of the two cyclic neighbors of its negated logarithm. Since $B/P=\sinh(\ell)/\sqrt2$ is increasing, compare signed integer coefficients after cross-multiplying by the half-products. No approximate real arithmetic is needed.

With reduced local representations supplied (so each multiplication of reduced entries needs at most one unit correction), this takes $O(\sqrt N\log(2N)+k)$ arithmetic operations and comparisons for $k$ primes and $O(\sqrt N+k)$ stored pairs, folding all single-choice factors together first. This is a distance and multiplicity algorithm, not a decoder for arbitrary received words.

The list of primes 7, 17, 23, 31, 41, 47, 71, 73, 79, 89, 97, 103, 113, 127, 137, 151, 167, 191, 193, 199, 223 and 233 has 161,243,136 choices but half-lists of 15,552 and 10,368 entries. The resulting multiplicity is 256. 

The two-list idea is classical [Horowitz and Sahni](https://www.cise.ufl.edu/~sahni/papers/computingPartitions.pdf). Related [ideal-lattice shortest-vector work](https://arxiv.org/abs/2601.07511) studies prime ideals. The proposed transfer combines local zero-set choices, unit reduction and an exact multiplicity calculation for a union of ideals. A targeted search did not establish novelty.
