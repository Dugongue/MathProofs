# Five integral bilinear equations for all finite arities

Let $D\ge1$ be a multiplicity bound. Write $M_D$ for the nonzero finitely supported sequences of digits in $\{0,\ldots,D\}$ indexed by the natural numbers. For $D=1$ these are just nonempty finite subsets.

**Theorem 1.** For every coloring $f:M_D\to\mathbb N$ there exist positive integer pairs $(w_i,a_i)$ such that, putting

$$
H=1+\sum_i t_iw_i,\qquad A=\sum_i t_i a_i,\qquad G=\gcd(H,A),
$$

one has $G>1$ odd and

$$
f(t)=v_2(G^2-1)-3
$$

for every $t\in M_D$. Here $v_2$ denotes the exponent of two. The weights may satisfy $w_n>D\sum_{i<n}w_i$.

In particular the same fixed decoder works on finite sets of every size at once. Labels depend on the coloring. Their growth is unrestricted.

## Prescribing the exact common divisor

Use $G(0)=1$. At step $n$ consider every earlier digit vector $T$ on indices below $n$, including zero. Write $H_T,A_T,G_T$ for its data. We arrange that all weights are multiples of $D+1$ and satisfy the growth condition. Distinct earlier vectors have distinct $H_T$ by the last differing digit.

Each new vector has form $(T,k)$ with $1\le k\le D$. For distinct pairs $(T,k),(S,\ell)$,

$$
\ell H_T-kH_S\ne0.
$$

Indeed reduction modulo $D+1$ forces $\ell=k$ in case of equality, and then $T=S$. Choose $B>D+1$ exceeding all earlier $H_T$ and all absolute values of these determinants.

For each new pair let $r=f(T,k)$, $m=2^{r+3}$ and choose an integer $q_{T,k}>1$ satisfying

$$
q_{T,k}G_T\equiv 1+2^{r+2}\pmod m.
$$

All earlier gcds are odd by induction. Choose the new factors successively coprime to one another and with all prime divisors above $B$. The Chinese remainder theorem permits this by imposing residue one at each forbidden odd prime, with parity already fixed.

Choose $w_n$ by the same theorem. Make it divisible by $D+1$ and, for every prime $p\le B$, by a power of $p$ exceeding $B$. Require

$$
H_T+k w_n\equiv0\pmod {q_{T,k}}
$$

for every pair. This is possible because $k$ is invertible at its assigned modulus. Increase the solution to meet the growth condition.

Any prime above $B$ dividing one of the new shifted sums divides only that one, by the determinant bound. We may therefore choose a positive $a_n$ as follows by simultaneous congruences.

* At small primes impose the same prime power divisibilities as for $w_n$.
* For each prime above $B$ dividing $H_T+k w_n$, let $e$ be its exponent in $q_{T,k}$, possibly zero. Impose $A_T+k a_n\equiv p^e\pmod {p^{e+1}}$.

These conditions are finite and compatible. At small primes the new gcd retains its old valuation since $0<H_T<B$ and both increments vanish modulo a power exceeding $B$. At large primes the second condition gives exactly the prescribed exponent in the gcd. Consequently

$$
G(T,k)=G_T q_{T,k}.
$$

The old factor is inherited from the prefix obtained by deleting the last occupied index. This recursion gives $G\equiv1+2^{r+2}\pmod{2^{r+3}}$. Thus $v_2(G-1)=r+2$ and $v_2(G+1)=1$, proving the formula.

## A fixed system with varying right sides

For any binary coloring regard its colors as zero and one in Theorem 1. Color zero is equivalent to $G\equiv5\pmod8$, while color one gives $G\equiv1\pmod8$. Use left integer variables $x,g,h,s,t'$ and right integer variables $y,u,v$. The five equations are

$$
xy=1,\qquad (g-8h)y=5,\qquad gu=A,\qquad gv=H,\qquad su+t'v=1.
$$

Only the two pooled right sides vary. Simultaneous negation normalizes $x=y=1$. The last three equations force $|g|=G$ by Bézout's identity. Conversely either sign of the gcd permits coprime quotients and Bézout witnesses. Thus the system accepts exactly color zero, since neither sign of residue one equals five modulo eight. For the countable palette, the same labels work for all colors. Replacing eight and five by $2^{r+3}$ and $1+2^{r+2}$ tests color $r$, since either permitted sign gives valuation $r+3$.

**Corollary.** Any countable catalogue of relations of finite positive arities on countable sets can be read by the same five equations with a single label table. Take one vertex for each role and argument value in each relation, and a marker for each relation. Color the finite set consisting of a marker and one vertex for each of its roles zero exactly for true tuples. Extend the coloring arbitrarily elsewhere and apply the binary construction with $D=1$. The marker can be added to the first argument's pair. For symmetric relations of arity at most $D$, a single shared vertex per value with digit multiplicities also handles repetitions.

**Ultrafilter consequence.** On a product of finitely many countable sets, any finite list of distinct ultrafilters can be separated in any prescribed binary pattern by one labeling of these equations. For each pair choose a separating set. Their finite Boolean algebra puts the ultrafilters in distinct atoms, and the union of the desired atoms is a relation to which the corollary applies. In particular this separates arbitrary finite lists of distinct couplings even with identical one-coordinate marginals.

## Why a multiplicity bound matters

On repeated copies of a single pair the gcd becomes

$$
\gcd(1+tw,ta)=\gcd(1+tw,a),
$$

periodic in $t$ with period $a$. No test depending only on that gcd realizes a nonperiodic coloring of the ray. More generally no decoder on a fixed finite number of integer sum coordinates can realize every countable coloring with unrestricted multiplicities. An injective coloring would require distinct multiset sums, whereas any sufficiently many positive vectors are rationally dependent. Clearing denominators and moving opposite signs to opposite sides gives distinct nonempty multisets with equal sums.

Informal proofs. No priority claim is intended.
