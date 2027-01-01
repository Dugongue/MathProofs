# Exponential bounds for all three enumerators in Grochow’s Corollary 6.1

Use the formal polynomials of [Grochow, §6](https://arxiv.org/pdf/1510.08417#page=11), which discusses the projection bounds of [Mahajan and Saurabh](https://arxiv.org/abs/1603.04606). In particular the clique polynomial here has **edge** variables. The satisfiability polynomial has one clause variable for each of the eight sign choices on each triple of distinct indices.

**Theorem.** Over the nonnegative reals, each of $\mathrm{Sat}_n^q$, $\mathrm{Clique}_n$ and $\mathrm{Clow}_n^q$ needs

$$
s+\sum_{g\text{ permanent}}m_g^2\ \ge\ 2^{\Omega(n)}
$$

in monotone arithmetic circuits with $s$ nodes, binary sums and products, and arbitrary permanent gates of orders $m_g$. This holds for all integers $q\ge 2$, and the nonzero coefficients may be replaced by arbitrary positive numbers. The same bounds apply if polynomially many monotone witness sums of polynomial size are available as additional gates. For $\mathrm{Sat}_n^q$ one may include arbitrary cut gates of orders $k_g$ by adding $\sum_g k_g^4$ over those gates to the left side.

In particular the circuit exponents in [Corollary 6.1](https://arxiv.org/pdf/1510.08417#page=12) can all be taken linear in $n$ in this setting. This also gives exponential order lower bounds for a single permanent under monotone affine projections, since forming each affine entry takes only polynomially many operations in $n$. Grochow already notes Schnorr's exponential bound for ordinary monotone clique circuits.

## The three projections

We use the [permanent gate formulation](../AlgebraicComplexityFrontiers/PermanentOracles.md), which bounds the extension complexity of the output Newton polytope by $3s+\sum_g m_g^2$. One can take a face of the output polytope at no additional inequality cost by imposing the corresponding supporting equation in the lift. Further affine projection also costs no inequalities. Monotone witness sums can be replaced by circuits of the same support as explained in [§4 of the minimum-degree argument](MinimumCuts.md).

**Satisfiability.** Set all assignment variables $X_i$ to one. For a bit assignment $a$, each clause variable has exponent $q-1$ if satisfied and zero otherwise. Thus the remaining polynomial is homogeneous of degree $7(q-1)\binom n3$, since each triple has just one false clause. For a fixed triple $T$ write $C(T,b)$ for the clause uniquely falsified by the three-bit pattern $b$. From a vector $y$ of clause exponents form

$$
p_{T,b}=1-\frac{y_{C(T,b)}}{q-1}.
$$

On the point corresponding to $a$ these are the indicators that $a|_T=b$. For each pair $i,j$ choose any triple containing it and sum $p_{T,b}$ over $b_i\ne b_j$. The resulting coordinates are exactly the cut of $a$. All assignments occur, so the image of the convex hull is the full cut polytope on $n$ vertices. Since the restricted polynomial is homogeneous, the [minimum-degree bound](MinimumCuts.md) applies even with cut gates. This proves the first claim by the [exponential cut polytope bound](https://arxiv.org/abs/1111.0837).

**Clique.** The exponents on a clique on vertex subset $S$ are $y_{ij}=\mathbf 1_S(i)\mathbf 1_S(j)$. Take the face $y_{12}=1$. There the remaining membership bits are $y_{1i}$ for $3\le i\le n$. On the remaining pairs use the linear map

$$
z_{ij}=y_{1i}+y_{1j}-2y_{ij}.
$$

It yields the cut for the subset $S\setminus\{1,2\}$ and all subsets of the remaining vertices occur. This gives the same exponential lower bound using $n-2$ vertices.

**Clows.** In the closed walk polynomial a walk of length $n$ with minimum vertex appearing once contributes exponent $q-1$ on the vertex variable of every distinct visited vertex. Take the face maximizing the sum of vertex exponents. The maximum $n(q-1)$ is attained by Hamiltonian cycles. Equality forces all $n$ vertices to occur in the $n$ positions, hence each exactly once. Every undirected tour can be started at its least vertex. Forgetting the vertex coordinates and dividing the edge exponents by $q-1$ now projects this face onto the traveling salesman polytope. Its [exponential extension bound](https://arxiv.org/abs/1311.2369) finishes the proof.
