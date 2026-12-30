# Every minor in a trace-compatible tower

Let $L/K$ be an abelian Galois extension of characteristic zero, with no cardinality restriction. There are elements $x_E\in E$ for all finite intermediate fields satisfying
$$
\operatorname{Tr}_{F/E}x_F=[F:E]x_E\qquad(E\subset F)
$$
such that **every square minor** of
$$
M_E=\big((ab^{-1})(x_E)\big)_{a,b\in\operatorname{Gal}(E/K)}
$$
is nonzero. In particular they give completely normal elements by taking subgroup rows and columns. One may prescribe the elements on the subfields of a fixed finite intermediate field provided those data already satisfy the conditions.

For number fields the [ray group construction](../RayGroupAverages/Averages.md) can impose this simultaneously on the averages of a **single continuous function** on the full signed ray class limit, retaining its uniformly convergent ordinary Dirichlet series at one and algebraic independence of its values on every finite tuple of distinct points. There is no cutoff on the size or complementary size of the minors.

For the general completely normal basis theorem see [Lundström](https://arxiv.org/abs/2610.22247). We combine the column rank method of Section 4 of the ray group construction, inspired by the [polymatroid and minor arguments in *gln*](https://github.com/constantterm/gln), with a leading monomial argument using Plücker exchange. The latter handles the case of unequal counts of full fibres.

## 1. Lifting a matrix

Let $\pi:A\to B$ be a surjection of finite abelian groups written additively, with kernel $H$ of prime order $p$ and $|B|=N$. Suppose the matrix $(m(b-b'))$ on $B$ has all square minors nonzero. Lift $m$ to
$$
f(a)=m(\pi a)+z(a),\qquad \sum_{\pi a=b}z(a)=0\quad(b\in B).
$$
We claim that **each** square minor of $(f(a-a'))$ is a nonzero polynomial on this affine space. We may work over an algebraically closed field of characteristic zero.

Fix row and column sets of size $k$. By transposing and replacing the functions by their reflections if necessary, suppose there are $r$ full row fibres and $c\le r$ full column fibres. In each full row fibre replace the rows by their average and $p-1$ differences from one anchor. Leave partial row fibres unchanged. In each occupied column fibre keep one anchor and use differences from it for the remaining columns. These are invertible transformations.

The average rows have zero $z$-part and the difference columns have zero old part. The homogeneous component of degree $k-r$ in the transformed determinant is therefore
$$
\sum_{|J|=r}\pm\det M_B[I_0,J]\, G_J .
$$
Here $I_0$ lists the full row fibres, $J$ runs over occupied column labels, and $G_J$ is the determinant of the pure $z$-matrix on the nonaverage rows, all difference columns and the anchors outside $J$. If an anchor in a full column fibre is retained then the entire fibre is present and its column sum before changing basis is zero, so this determinant vanishes. Valid choices containing the full column fibres exist because the number of occupied columns of the quotient is at least $k/p\ge r$.

## 2. Nonzero pure determinants

Write $d=k-r$. For a valid $J$, both lists of tests in each fibre can be taken to be either $m'\le p-1$ ordinary selected evaluations, or $m'\le p-1$ differences from a common anchor. Indeed if the column anchor is retained in a partial fibre we undo its difference operations. For either type, the evaluation vectors of any $j\le m'$ distinct nontrivial characters of $H$ have rank $j$. For ordinary tests use [Chebotarev's prime Fourier minor theorem, Tao, Lemma 1.3](https://arxiv.org/abs/math/0308286). For differences add the anchor row and the trivial character column, then subtract the anchor row. Character values are cyclotomic, so these rank assertions transfer from $\mathbb C$.

The Fourier coefficients of $z$ on the $(p-1)N$ characters nontrivial on $H$ are independent variables, the others zero. For any subset $S$ of the new characters we show that their columns in the row test matrix have rank at least
$$
\frac{d|S|}{(p-1)N}.
$$
The same proof applies to inverse characters on the column tests. Group $S$ by restriction to $H$, with decreasing sizes $s_1,\ldots,s_{p-1}$ including zeros. Let $m_j$ count fibres with at least $j$ tests. On each such fibre project by a functional annihilating the previous $j-1$ restriction vectors and taking the current one to one, using chosen origins on fibres. This kills the preceding classes. The current projected matrix is an $m_j$ by $s_j$ submatrix of the Fourier matrix of $B$ up to row phases, by dividing by one extension of the current restriction. Its squared Frobenius norm is $m_j s_j$ and squared operator norm at most $N$ over $\mathbb C$, so the rank gain is at least $m_j s_j/N$. Sum and use the similarly ordered sequences inequality with $\sum m_j=d$.

The ranks for the row tests on $S$ and the column tests on its complement therefore sum to at least $d$. By [Edmonds' matroid intersection theorem in rank form](https://page.math.tu-berlin.de/~felsner/Lehre/SemMatS/Literatur/1-A.3.b.pdf) there are $d$ characters independent on both sides. Cauchy–Binet gives a nonzero coefficient of the product of their Fourier variables in $G_J$. This includes the empty determinant convention.

## 3. Preventing cancellation

Return to spatial variables with $p-1$ independent entries per fibre and the last equal to minus their sum. Give each variable degree in the group $B$ equal to its fibre label. Every term of $G_J$ has degree the sum of the retained row labels minus the sum of the retained column labels, counted with multiplicity. A single exchange of labels in $J$ changes this degree, so the resulting determinants have disjoint monomial supports.

Fix a monomial order. The largest leading monomial among all nonzero $G_J$ occurs for a unique $J$. Indeed suppose $J,K$ tie, and take $a\in J\setminus K$. The determinants are maximal minors of one matrix with the difference columns common to every choice. The Plücker exchange identity, with complementary indexing of anchors, gives
$$
G_JG_K=\sum_{b\in K\setminus J}\pm G_{J-a+b}G_{K-b+a}.
$$
This follows by expanding the column indexed by $a$ of the second basis in the first basis and applying Cramer's rule over the fraction field. Terms with repeated columns vanish. At least one product on the right must reach the square of the maximal monomial. Neither factor can have larger leading monomial, so both must tie. This contradicts the single-exchange degree observation. The old determinant multiplying the unique winner is nonzero by hypothesis. This proves the lifting claim.

## 4. Infinite extensions

Let $\Gamma$ be the discrete group of finite-order continuous characters of $\operatorname{Gal}(L/K)$ with values in the roots of unity in an algebraic closure. Finite subgroups $D$ correspond to intermediate fields $E_D$ finite over $K$, by taking the fixed field of the common kernel.

For every cyclic subgroup $C$ choose a vector $y_C$ from the summand of $E_C$ cut out by the sum of the character idempotents for generators of $C$. This idempotent is rational since cyclotomic conjugation permutes the generators. Include the trivial subgroup. Put
$$
x_{E_D}=\sum_{C\le D\ \mathrm{cyclic}}y_C .
$$
After extending scalars to an algebraic closure the embedding coordinates identify $E_D$ with the regular function space on its Galois group. The summands are the Fourier blocks indexed by characters generating $C$. Normalized trace is averaging over a kernel and kills precisely the blocks outside the smaller subgroup. This proves compatibility and also that every compatible choice on an initial finite subgroup has this description.

Well-order the characters in initial cardinal order and enlarge the subgroup generated so far by one character at each successor stage. Start with the prescribed finite subgroup if given, otherwise choose a nonzero value on the trivial subgroup. At a limit take the union. For each finite subgroup $D$ in an enlarged stage let $D_0$ be its intersection with the previous stage. The new blocks in $D$ span after scalar extension exactly the kernel of averaging down to $D_0$. All old minors there are nonzero. Factor the quotient of the dual groups into prime steps. Section 1 gives a simultaneous good lift at each step since finitely many nonzero polynomials have a common nonvanishing point over an infinite algebraically closed field. Thus each desired minor is a nonzero polynomial in the new coordinates with the old choices fixed. Express it in $K$-bases of the new summands and of the field of values, retaining one nonzero scalar component.

For countable $\Gamma$ each finite stage has only finitely many conditions and $K$ is infinite. Otherwise $|\Gamma|\le |K|$ since $L$ is algebraic over $K$ and each finite subextension contributes only finitely many characters. At each stage the subgroup and all its finite subsets have cardinality strictly below $|\Gamma|$. The field generated over $\mathbb Q$ by the coefficients of the scalar conditions therefore has cardinality strictly below $|K|$. Choose the new scalar coordinates in $K$ algebraically independent over it, possible by cardinality of a transcendence basis. Every finite subgroup is eventually included, proving the theorem.

## 5. The analytic version

In the [ray group construction, Sections 2–5](../RayGroupAverages/Averages.md) retain its prime-step tower $L_i$ and its new Dirichlet blocks. At stage $i$ impose every minor on every subfield $E$ of $L_i$ first occurring there. The old quotient is the one for $E\cap L_{i-1}$. The projected new variables surject onto the fibrewise mean-zero functions by the Fourier block description there. Thus the preceding lifting claim gives nonzero polynomials for all the tests. There are only finitely many, of degrees at most $[L_i:K]$. The same finite denominator and house bounds of Section 2 apply after enlarging the list, and the separation tests of Section 5 remain simultaneous. Later blocks average away. Consequently the single continuous function constructed by that argument has all the asserted properties without any size parameter.
