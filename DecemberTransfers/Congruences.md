# A simultaneous twist invariant bound for congruences of elliptic curves

Assume the critical-line assertion of [OpenAI, *The arithmetic tensor curve VII*, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.pdf) for unitary cuspidal representations over $\mathbb Q$ of ranks at most four. This preprint assertion is an external hypothesis. Only the zeros for three tensor products are needed.

Let $E_1,E_2$ be elliptic curves over $\mathbb Q$. Write $Q_{ij}$ for the finite conductor of the tensor product of their two-dimensional representations, normalized to weight zero. Set

$$
D=\log Q_{12}+\min(\log Q_{11},\log Q_{22}).
$$

**Theorem.** Suppose $E_1[m]\simeq E_2[m]$ as Galois modules for an integer $m\ge2$. For every $\epsilon>0$ the curves are $\mathbb Q$-isogenous if

$$
m > \left(\frac{60\sqrt{15}}{59}+\epsilon\right)D+C_\epsilon
$$

for a constant independent of the curves. In particular the coefficient can be taken strictly below four. All conductors in the test are unchanged by simultaneous quadratic twist. One may take $m$ to be a product of distinct congruence primes by the Chinese remainder theorem.

This is a sufficient range for [ProofAtlas 191](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It leaves the uniform threshold 17 open. For earlier GRH bounds using the least prime of differing traces see [Mayle and Wang, §4.2](https://doi.org/10.1112/blms.13002). We use the cheaper of the two self-products and extend a weighted prime sum a short distance beyond the interval on which congruence forces equality.

## The weighted prime sum

Suppose the curves are nonisogenous. Relabel to make $Q_{11}$ minimal among the self-products. Let $L_{ij}$ be the finite tensor $L$-function in unitary normalization. By modularity of rational elliptic curves, the isogeny theorem and [Ramakrishnan's tensor product theorem](https://arxiv.org/abs/math/0007203), these are standard functions of isobaric sums of unitary cuspidal representations. In fact the tensor products are tempered locally by the elliptic curve local parameters, and the archimedean parameters are fixed. The usual Rankin–Selberg pole criterion gives a simple pole at one for $L_{11}$ and none for $L_{12}$. The only possible poles of the completions are the corresponding poles at zero and one. Indeed a norm twist identifying the two forms would have to preserve their common trivial central character, so its imaginary shift is zero. All these products are self-dual. This argument also covers complex multiplication.

Write $-L'/L(s)=\sum_n b(n)n^{-s}$. For either product of conductor $Q$ write $a=1$ or $0$ for its pole order at one. For fixed $0<\delta<1/4$, set $w(t)=t^\delta\log(1/t)$ on $(0,1]$. Uniformly for $x\ge2$ and every fixed $\sigma>1$,

$$
\left|\sum_{n\le x} b(n) w(n/x)-\frac{a x}{(1+\delta)^2}\right|
\le \sqrt x\left((2\sigma-1)\log Q+O_\sigma(1)\right)
+O_\delta(1+x^{-\delta/2}\log(2Q)).
\tag{1}
$$

Here are the details of the conductor constant. For the completed function $\Lambda$ the order-one entire function $[s(s-1)]^a\Lambda(s)$ is even or odd about $1/2$. Pair its zeros at $1/2\pm i\gamma$ in the Hadamard product, accounting separately for any central zero. Its logarithmic derivative on the real axis gives

$$
\sum_\gamma\frac{\sigma-1/2}{(\sigma-1/2)^2+\gamma^2}
=\tfrac12\log Q+O_\sigma(1).
$$

The sum counts both signs with multiplicities. The gamma factors are fixed and the finite logarithmic derivative is bounded by $4\sum_n\Lambda_{\rm vM}(n)n^{-\sigma}$, with $\Lambda_{\rm vM}$ the von Mangoldt function. Since $(\sigma-1/2)^2/(1/2+\delta)^2\le 4(\sigma-1/2)^2$, comparison bounds $\sum_\gamma |1/2+\delta+i\gamma|^{-2}$ by $(2\sigma-1)\log Q+O_\sigma(1)$.

Mellin inversion with kernel $x^s/(s+\delta)^2$ now gives (1) by shifting from real part two to $-\delta/2$. The only extra possible residue at zero costs $O_\delta(1)$ since the gamma factors and pole order are bounded. On the new vertical line the functional equation bounds the logarithmic derivative by $O_\delta(\log(2Q)+\log(2+|\Im s|))$. For completeness the horizontal edges can be sent to infinity for each fixed product. The real part of the completed logarithmic derivative with poles removed at $2+iT$ bounds the number of zeros within one unit of height $T$ by $O(\log(2Q(2+|T|)))$, by the same paired expansion. In each successive unit interval choose a height separated from all ordinates by a sufficiently small constant times the reciprocal of this bound. Subtracting the logarithmic derivative at real part two at that height leaves a sum with inverse-square tails and at most a squared logarithm from nearby zeros. This suffices because the kernel decays quadratically.

## Local cancellation including common bad reduction

At any prime $q\nmid mQ_{12}$ both curves acquire good reduction after the same local quadratic twist, possibly trivial. Indeed on an auxiliary Tate module of residue characteristic different from $q$ the inertia action on the tensor is trivial. Two invertible matrices whose tensor product is the identity are reciprocal scalars. Each determinant on inertia is one, hence these scalars coincide and are signs. The common sign character is invariant under a Frobenius lift and extends to a quadratic or trivial character of the local group by assigning that lift value one. This uses the splitting over the procyclic unramified quotient supplied by the lift. Twist both curves and apply Néron–Ogg–Shafarevich.

The twisted traces $A_1,A_2$ at $q$ are integers congruent modulo $m$, since the twisted torsion modules are isomorphic and $q\nmid m$. Both tensor factors $L_{11},L_{12}$ are unchanged by this simultaneous twist. Thus

$$
 b_{11}(q)-b_{12}(q)=\frac{A_1(A_1-A_2)}q\log q .
$$

By Hasse the difference vanishes if $q<m^2/16$ and is bounded in absolute value by $8\log q$ otherwise.

Suppose the asserted bound fails along nonisogenous pairs with $m\to\infty$ and $D=O(m)$. Put $y=15/16$ and $x=m^2/(16y)$. In the difference of the sums in (1), prime powers of exponent at least two contribute $O_\delta(\sqrt x\log x)$ by the elementary prime-power count and bounded local parameters (the prime number theorem gives $\sum_{q^k\le x,k\ge2}\log q=O(\sqrt x)$). Primes dividing $mQ_{12}$ cost $O_\delta(\log m+D)$. Both are $o(x)$. The remaining difference is bounded above by

$$
8\sum_{\substack{yx\le q\le x\\q\ {\rm prime}}}\log q\log(x/q)
=8x(1-y+y\log y)+o(x)
$$

by the prime number theorem and partial summation. Comparing with (1) gives

$$
(1+\delta)^{-2}-8(1-y+y\log y)
\le (2\sigma-1)D/\sqrt x+o(1).
$$

Take a subsequence realizing the lower limit of $D/m$ before letting $\sigma\downarrow1$ and $\delta\downarrow0$. Since

$$
1-y+y\log y=\int_y^1\log(1/t)\,dt\le\frac{(1-y)^2}{2y}=\frac1{480},
$$

we have $\liminf D/m\ge59/(60\sqrt{15})$. This contradicts any sequence on which $m-(60\sqrt{15}/59+\epsilon)D$ tends to infinity, proving the theorem.
