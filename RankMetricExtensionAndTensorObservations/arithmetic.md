# How many primes does a tensor isomorphism need?

For a finite set of rational primes $S$, put $R_S=\mathbb Z[1/p:p\in S]$. Two trilinear forms are SL-equivalent over a ring if changes of variables of determinant one in each slot identify them. A free set $B$ of primes costs nothing. We count the least number of *additional distinct primes* allowing equivalence over $R_{B\cup S}$.

**Results.** Even for two integral $2\times2\times2$ cubes equivalent over $\mathbb Q$ and every $\mathbb Z_p$, one extra prime can be insufficient after inverting the discriminant. An explicit example needs exactly two. On a specified menu of primes the same format realizes every finite binary linear span test. Allowing each input to enable a disjoint bundle of primes realizes every finite monotone Boolean function. Finally, for every $m\ge1$ there are two integral tensors of format $(2m)\times(2m)\times(2m)$ requiring exactly $2m$ extra primes, with rational and everywhere local SL-equivalence. The same lower bound holds for a single change of variables on cubic forms in $6m$ variables.

These statements concern denominator support. They give no uniform size bounds for the coefficients or primes used to realize a prescribed test.

## 1. Norm-one lattices

Let $K$ be imaginary quadratic with integer ring $O=\mathbb Z[\tau]$, discriminant $D$, and additive ideal class group $C$. Write $\ell(a+b\tau)=b$. Give each fractional ideal of absolute ideal norm one a positively oriented integral basis relative to $(1,\tau)$. The basis matrix then has determinant one by the index formula. For any nonzero fractional ideal $A$, put $J(A)=A/\bar A$, where division denotes multiplication by the inverse ideal. This ideal has norm one and class $2[A]$.

Take $I=J(A)$, $J=J(A')$, $L=(IJ)^{-1}$ and form the integral cube

$$
T(I,J)(x,y,z)=\ell(xyz),\qquad (x,y,z)\in I\times J\times L.
$$

Write $T_0=T(O,O)$. This construction uses the quadratic ideal triples of [Bhargava, Higher composition laws I](https://doi.org/10.4007/annals.2004.159.217). We give the localization argument directly.

All these cubes are rationally SL-equivalent by the basis matrices. They are SL-equivalent over every $\mathbb Z_p$ as well. Indeed $A$ locally has a generator $a$ over $O\otimes\mathbb Z_p$, so $a/\bar a$ generates $I$ with norm one. Do the same for $J$ and use the inverse product for $L$. These multipliers preserve the form and have determinant one. The cube discriminant is $D$ since contraction of $T_0$ in one slot has determinant $-N_{K/\mathbb Q}(x)$, a binary quadratic form of discriminant $D$.

For each split prime $p$ choose one prime ideal $P_p$ above it. Define

$$
H_S=\langle 2[P_p]:p\in S\text{ split}\rangle\subseteq C .
$$

**Localization criterion.** $T(I,J)$ is SL-equivalent to $T_0$ over $R_S$ exactly when $[I],[J]\in H_S$.

**Proof.** Over $K$ the rational trilinear form splits into a sum of two nonzero diagonal terms, one for each embedding, since $\ell(u)=(u-\bar u)/(\tau-\bar\tau)$. Contraction in any leg has rank one precisely on the two punctured coordinate axes. Thus any rational equivalence permutes these axes in each leg. The permutations must coincide by the diagonal support. Galois descent makes each map multiplication by some $u\in K^\times$, possibly followed by conjugation. Conjugation has negative determinant, whereas $N(u)>0$. Hence each SL map is multiplication by an element of norm one.

For a map from $O$ to $I$ we therefore need $I/(u)$ supported over $S$ and of norm one. Unique factorization of ideals makes such a quotient a product of integral powers of $P_p/\bar P_p$ over split primes in $S$. Conversely, if $[I]\in H_S$, divide $I$ by just such a product to obtain a principal ideal $(u)$ of norm one. Then $N(u)=1$ by positivity. Repeat for $J$ and use the inverse product on $L$. This proves both directions. $\square$

By the prime ideal theorem in ideal classes, every class contains infinitely many degree-one primes over split rational primes. Indeed prime ideals of residue degree two contribute only $O(\sqrt X)$ up to norm $X$. Thus two freely chosen primes always suffice for this entire family, one for $[A]$ and one for $[A']$.

## 2. Two primes are necessary already in dimension two

In lexicographic order, last index fastest, take

$$
(0,1,1,0,1,0,0,-1513),\qquad
(0,1,121,-1,361,-3,-138,1).
$$

Let $t=\sqrt{-1513}$, so $O=\mathbb Z[t]$ since $1513=17\cdot89$. Put $P=(11,t-70)$ and $Q=(19,t-68)$. Both are split prime ideals, with the displayed roots valid modulo the respective prime squares. Take $I=P/\bar P$, $J=Q/\bar Q$. Oriented bases for $I,J,L$ are respectively

$$
(11,(t-70)/11),\quad (19,(t-68)/19),\quad (209,(t-293)/209).
$$

Indeed $I=P^2/11$, $J=Q^2/19$, and $293\equiv-70\pmod{121}$, $293\equiv-68\pmod{361}$. Expansion yields precisely the two cubes above. This supplies a witness over $R_{\{11,19\}}$.

The classes $2[P],2[Q]$ are independent of order two. To see this, $32+3t$ and $183+8t$ have norms $11^4$ and $19^4$ respectively and are primitive, so the fourth powers of the classes vanish. Neither square ideal is principal, since $x^2+1513y^2=11^2$ or $19^2$ forces $y=0$. Nor is $P^2Q^2$ principal. A generator would have norm $209^2$ with $1\le |y|\le5$, and none of $209^2-1513y^2$ in this range is a square. A rational generator would have equal valuations at conjugate primes.

All primes dividing $|D|=6052$ are ramified. One extra prime contributes at most a cyclic subgroup to $H_S$, which cannot contain two independent involutions. Thus the minimum is exactly two even with the discriminant inverted.

## 3. Arbitrary span tests in a single cube

Fix $b,v_1,\ldots,v_n\in\mathbb F_2^r$. Choose a field with $\dim_{\mathbb F_2}(2C)[2]\ge r$, possible by the [4-rank distribution theorem of Fouvry and Klüners](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Computeralgebra/Publications-klueners/ranks.pdf). Embed $\mathbb F_2^r$ linearly into $(2C)[2]$ by $f$. Choose $A$ with $2[A]=f(b)$ and distinct split primes $p_i$ with $2[P_{p_i}]=f(v_i)$ by the prime ideal theorem in classes. Either choice of conjugate gives the same doubled class here. Put $I=J(A)$ and $J=O$. With $B$ the primes dividing $D$, for every subset $U$ we have

$$
T(I,O)\sim_{\rm SL} T_0\ \text{over }R_{B\cup\{p_i:i\in U\}}
\quad\Longleftrightarrow\quad b\in\operatorname{span}\{v_i:i\in U\}.
$$

For example, taking two copies of each coordinate vector and the all-ones target gives $2^r$ inclusion-minimal successful menus of size $r$. A prime outside this prescribed menu can solve the same instance by itself.

For a nonconstant monotone Boolean function, make a graph with terminals $s,t$ and one internally disjoint path per minimal true set. Label the edges along a path by the distinct inputs in that set. Represent each edge $uv$ by $e_u+e_v$ and the target by $e_s+e_t$. A path sums to the target, and summing coordinates over the component of $s$ rules out a representation when $t$ lies outside it. Give each input the bundle of all primes corresponding to its edge occurrences. This realizes the function. The constants use zero target or an unreachable nonzero target. The construction may use exponentially many primes.

## 4. Unrestricted support grows linearly

**Theorem.** Fix $m\ge1$ and any finite set $B_0$ of rational primes. There is an imaginary quadratic field and a pair of integral direct sums of $m$ cubes as above for which the minimum number of extra primes is exactly $2m$ with $B=B_0\cup\{p:p\mid D\}$ free. The same minimum holds for the cubic polynomials obtained by viewing the three slots as one vector of $6m$ coordinates under a single SL change of variables.

**Proof.** Choose $K$ such that the 8-rank of $C$ is at least $2m+|B_0|$. This existence follows from the 4-rank theorem cited above and [Smith, Theorem 1.4](https://arxiv.org/abs/1702.02325) by taking equal prescribed 4- and 8-ranks. Indeed the transition probability is the probability of a zero binary square matrix, which is positive. Positive lower density of the specified 4-rank among squarefree radicands follows already by counting negative fundamental discriminants up to the same bound.

Set $G=C/C[2]$. The elementary abelian group $(2G)[2]$ has dimension the 8-rank by the cyclic decomposition of $C$. In $G$ kill also the classes above $B_0$, writing $G'$ for the quotient. Each rational prime contributes at most one generator because conjugate classes are opposite. The subgroup killed therefore has 2-torsion dimension at most $|B_0|$. The image of $(2G)[2]$ contains $2m$ independent involutions. Lift these to classes in $2C$ and realize them as the classes of $I_i=J(A_i)$ and $J_i=J(A'_i)$ for $1\le i\le m$. Let $L_i=(I_iJ_i)^{-1}$.

Compare $\bigoplus_i T_0$ to $\bigoplus_i T(I_i,J_i)$. Rational and everywhere local equivalences follow blockwise. Choosing one split prime for each $A_i,A'_i$ gives the upper bound $2m$ simultaneously for tensors and cubics. For the lower bound it suffices to treat cubic forms under GL, since any three-slot SL change gives an invertible block diagonal change.

Over $K$ the cubic in embedding coordinates is a sum of $2m$ disjoint monomials $c_j x_j y_j z_j$ with nonzero coefficients. Its Hessian determinant is

$$
\prod_{j=1}^{2m}2c_j^3 x_j y_j z_j .
$$

Under linear substitution the Hessian determinant transforms by substitution and a nonzero scalar. By unique factorization an equivalence permutes all coordinate hyperplanes and is therefore monomial in these coordinates. Rationality forces the permutation to carry conjugate coordinate pairs to conjugate pairs. Consequently each output ideal receives exactly one copy of $O$ by a multiplier in $K^\times$, possibly with conjugation.

An equivalence over $R_{B\cup S}$ therefore makes each $I_i,J_i$ principal after localization there. Their classes in $C$ belong to the subgroup generated by prime ideals above $B\cup S$. Ramified primes have classes killed by two. Passing to $G'$ leaves at most $|S|$ generators, but the subgroup must contain $2m$ independent involutions. Hence $|S|\ge2m$. $\square$

The cubic assertion also gives symmetric integral order-three tensors under simultaneous change of basis by taking the third derivative tensor. Over every ring used here the cubic is recovered uniquely from this tensor by characteristic zero. The obstruction persists even when the equivalent cubic is allowed to mix all original slots.
