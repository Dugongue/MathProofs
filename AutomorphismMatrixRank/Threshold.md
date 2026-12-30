# Exact rank thresholds and a boundary test

Let $G=\operatorname{Aut}(X)$ act on $N$ vertices. Write $\mathcal A$ for the span of its permutation matrices and $\mathcal C$ for their commutant over a field $F$.

## Recovering the span by linear constraints

For each two ordered pairs $a,b$, include the column $e_a-e_b$ when some automorphism takes $a$ to $b$. These are GI tests by matched individual colors, after checking equality patterns. Write $U$ for their active span. Then $U^\perp=\mathcal C$ under entrywise pairing. Indeed commutation with all permutation matrices means invariance under simultaneous permutation of the two coordinates, exactly constancy on each orbit of ordered pairs.

If the characteristic is zero or greater than $N$, then $\mathcal A=\mathcal C'$ by complete reducibility and the double centralizer theorem. For background see [Milne, Group Theory, Theorem 7.22](https://jmilne.org/math/CourseNotes/GT.pdf). Here is a direct argument. On $N$ copies of $F^N$ the subspace

$$
S=\{(Ae_1,\ldots,Ae_N): A\in\mathcal A\}
$$

is invariant under the diagonal action of $G$. Average any projection onto $S$ by conjugation under this action, dividing by $|G|$, which is invertible by Lagrange's theorem. The resulting projection has every block in $\mathcal C$. Hence any $T\in\mathcal C'$ acting diagonally commutes with this projection and preserves $S$. Apply it to $(e_1,\ldots,e_N)\in S$ to obtain $T\in\mathcal A$. The reverse inclusion holds by definition.

Moreover $\rho_{\mathbb Q}=\rho_{\mathbb F_p}$ for **every** prime $p>N$. Reducing the integral list of permutation matrices modulo $p$ cannot increase its rank. The opposite inequality follows because $\mathcal C$ has the same integral orbit indicator basis over both fields. The kernel dimension of the integral system imposing commutation with these indicators cannot decrease modulo $p$. Apply the equality of the two descriptions on each side. Extension of scalars does not change rank.

## A single GI instance

Choose a prime $N<p\le 2N$ for $N\ge2$ by trial division using Bertrand's postulate. The case $N=1$ is immediate. Work initially over $\mathbb F_p$. For each $i,j$ write $L_{ij}(T)$ for the vector of coefficients of the entries of $Z$ in $(TZ-ZT)_{ij}$. These are linear in $T$ and computed without $G$. The preceding characterization says

$$
T\in\mathcal A\quad\Longleftrightarrow\quad L_{ij}(T)\in U\ \text{ for all }i,j .
$$

Any further linear equalities on $T$ can be imposed simultaneously. Introduce free variables for entries of $T$ and separate expansion coefficients of the active columns for each $L_{ij}$. This gives a linear system where the latter variables must vanish for inactive columns. Its right side is a target vector. Free variables are columns with constant true labels. Hence feasibility reduces to one GI comparison by the [span construction](../GraphActivatedSpans/Construction.md).

Assume $1\le k\le N^2$ and take the polynomial list of maps $P(t):E^{N^2}\to E^k$ from the folded Wronskian construction in that proof, with $E$ an extension field of polynomial cardinality. Use all equations over $E$. The extended space has dimension at least $k$ exactly when some $P(t)$ maps it onto $E^k$. Indeed the construction preserves independence of any fixed $k$ independent vectors for some $t$. For each $t$ test whether each basis vector $e_j$ has a lift $T_j\in\mathcal A_E$ with $P(t)T_j=e_j$, vectorizing matrices. Each test has the form above. A balanced OR of ANDs gives one GI comparison. Out-of-range thresholds are constants.

## Extra information at equality

One can also reduce the following predicate to one GI comparison for any two ordered pairs $a,b$.

$$
[\rho>k]\ \lor\ \big([\rho=k]\land [a,b\text{ in different }G\text{-orbits}]\big).
$$

At equality and for a successful $t$ the $k$ lifts are unique and form a basis. For every matrix coordinate and each value $\lambda\in E$ the assertion that a lift has that value is another feasibility test, using one extra linear equation. Exactly one of these tests per coordinate is true.

Seek a matrix $Z$ commuting with all $T_j$ and satisfying $Z_a-Z_b=1$. Such a matrix exists exactly for distinct orbits, by the orbit indicator description of $\mathcal C$. To make this a linear system with fixed coefficients, replace any scalar term $\alpha z$ with unknown matrix coefficient $\alpha$ by $\sum_{\lambda\in E}\lambda y_\lambda$. Require $\sum_\lambda y_\lambda=z$ and enable $y_\lambda$ only when the GI test for $\alpha=\lambda$ is true. Use separate variables per occurrence. This recovers the desired product since precisely one value is enabled. The resulting span test has polynomial size, with a constant number of layers of graph construction.

Require the lift tests as well as this last test for a common $t$, and disjoin over $t$. Finally disjoin with $\rho>k$. Rank below $k$ fails every full lift test and rank above $k$ is already handled. Thus no validity of the coefficient encoding is required away from equality. The cases $k<1$ or $k>N^2$ are immediate.

## An unambiguous use of supplied rank

A single rank number for a related graph suffices to certify generators. Take separately colored copies of $X$ with the first $i$ points pinned for $0\le i<N$. Write $G_i$ for the respective stabilizers. The combined action has rank $1+\sum_i(\rho(G_i)-1)$, because differences from the identity span independent subspaces on separate blocks and the identity supplies one more dimension. Each difference space has codimension one in its action span by row sums.

Given that exact number, guess a [canonical table](../OrbitHitTranscripts/Transcripts.md) for $H\le G$ and check the formula using the stabilizers of $H$. These ranks are computable from generators by starting with the identity matrix and closing the linear span under multiplication by generators and their inverses until it stabilizes. Use a prime above the degree. Every computed span lies in its true counterpart. Equality of the total forces equality of all spans. Reading one column at a time then gives equality of all stabilizer orbits. Orbit-stabilizer forces $H=G$, so exactly one table passes. The check assumes the correct rank number. No step here certifies its upper bound without that information.
