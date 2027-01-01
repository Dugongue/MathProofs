# Primitive affine groups with linearly primitive stabilizers

Let $X$ be a graph or explicitly given colored relations of bounded arity on $n$ points. Assume its full automorphism group is primitive affine. Thus for $n>1$ there are a prime $p$, a regular normal elementary abelian group $V$ of order $p^d=n$, and an irreducible point stabilizer $K$ on $V$ with
$$
                        G=\operatorname{Aut}(X)=V\rtimes K.
$$
Assume also that $K$ is **linearly primitive**. This means it preserves no unordered direct sum decomposition of $V$ into more than one nonzero subspace. This is an extra condition beyond irreducibility. The data above are hidden.

**Theorem.** A polynomial-time transducer with exactly one successful transcript recovers $G$, its order and $V$. On two promised inputs the whole comparison coset, including emptiness, admits such a transcript. In particular isomorphism on these pairs is in promise $\mathsf{UP}\cap\mathsf{coUP}$. Positive comparison is in promise $\mathsf{UP}$ with the hypothesis on the source only.

There is no restriction on $p,d$, the order of $K$, its solvable radical or the multiplicities in its restriction to that radical. In particular the theorem includes actions in which the radical of $G$ is just the translation group. The proof uses classification results, including the primitive linear theorem of Jaikin-Zapirain and Pyber. No string canonization assumption is used.

## 1. A common certificate

Use the fixed vertex order and the unique subgroup tables of [Large, Section 1](Large.md) for $H\le G$ and its proposed regular normal elementary abelian group $V'$. Require $H$ primitive as a permutation group and verify both tables by regeneration. Require unique padding and use deterministic choices for all subsequent calculations. For example one can work with the first point as origin, and the first possible basis by successive enlargement. The degree $n$ determines $p,d$ by trial division. Degree one is direct.

On the promise, $V'=V$. Conjugation by $V'$ on $V$ has a nonidentity fixed element by orbit counting. A permutation commuting with the regular abelian $V'$ lies in $V'$ since it is determined by one point image. Thus $V'\cap V$ is nontrivial, normal in $H$, and therefore transitive. It has order at least $n$, giving equality. In particular
$$
                         H=V\rtimes J,\qquad J\le K
$$
in the recovered coordinates. Here $J$ is irreducible since an invariant proper nonzero subspace gives a block system.

Fix an integer $C$ sufficiently large for [Large](Large.md). Determine $|J|$ by permutation group operations. There is **one** test selected by this order. The tests must exclude a smaller proposed group even when the true group would use the other test.

## 2. The order tests

When $|J|>n^C$, apply the full verifier of Large to the already supplied tables. Then $|K|>n^C$ also, so the large-order hypotheses apply. This test forces $J=K$ and passes for the true group.

When $|J|\le n^C$, enumerate $J$ and require linear primitivity using [Small, Sections 1 and 3](Small.md). Impose both of the following tests.

1. List the immediate strict linear overgroups of $J$ of order at most $n^{C+6}$ by Small, Section 4. Reject if any preserves the input in the translation coordinates.
2. Enumerate all simple unital matrix algebras normalized by $J$ by [Algebras](Algebras.md). For each algebra $M_a(k)$ in that list impose the rank test of Large, Section 2. In detail, use its matrix units to write $V$ as $a$ copies of $k^m$, and enumerate all invertible maps acting identically on the copies by $I+T$ with $\operatorname{rank}_k T\le 6$. Whenever such a map preserves the input require it to belong to $J$. Factoring through a six-space costs at most $|k|^{12m}\le n^{12}$ trials per algebra.

If $J<K$ and $|K|\le n^{C+6}$, a minimal strict enlargement within $K$ occurs in the first list. In particular this covers the interval just above the test threshold. If $|K|>n^{C+6}$, then $K$ has a normal quasisimple subgroup $D$ of index at most $n^5$ acting on identical copies of a natural classical or fully deleted alternating module, by Large, Section 1. Consequently
$$
                       |D|>n^{C+1}>|J|.
$$
Its commutant $\operatorname{End}_D(V)$ is a simple matrix algebra, normalized by $K$ and therefore by $J$. The rank test in this algebra includes generators of $D$, since it includes three-cycles in the alternating case, and the conjugates of a noncentral element of rank distance at most six in the classical case. Coordinate choices in the commutant do not change the rank of the repeated action. Every such generator preserves the input. Passing would force $D\le J$, contradicting the order inequality.

Thus no proper proposal survives. The true small proposal passes both tests, since no strict linear overgroup of the full point stabilizer preserves $X$ and every preserving linear map belongs to it. The two size regimes are disjoint on the proposed table. All lists, choices of cocycles and model repetitions are deterministic, giving exactly one successful transcript.

## 3. Comparison

Recover both groups. Any comparison carries translations to translations by uniqueness of the minimal normal subgroup, and can be made linear by a target translation. Hence the degrees and orders of the linear stabilizers must agree. If they do, use the linear conjugators of Small, Section 4, in the small case. In the large case use Large, Sections 3–5, which suffice modulo a subgroup of source automorphisms. Test representatives on the relations. One successful map and the full source group give the entire coset. With no successful map the answer is empty. These operations give the two-sided assertion.

With just the source promise, recover its group and guess one actual comparison. Require that it be lexicographically least modulo the full source group, checked greedily by successive stabilizer orbits. This leaves exactly one guess on isomorphic inputs and none on nonisomorphic ones. $\square$
