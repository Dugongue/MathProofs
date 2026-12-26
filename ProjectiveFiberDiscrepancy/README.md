# Power-law face discrepancy for projective relations with nonspanning fibers

Let $X_i$ be the points of $\operatorname{PG}(k_i-1,q)$, $1\le i\le d$, for fixed $d\ge2$ and fixed prime power $q$. Use uniform measures and put $\rho=1/q$. Suppose $W: \prod_i X_i\to\{0,1\}$ has **every one-variable fiber contained in a projective hyperplane**. In other words, no product in $W$ spans one part even when only nonempty sets are requested in the others. Define
$$
 \delta=\rho-\mathbb E W .
$$

**Theorem 1.** For constants $C,c>0$ depending only on $d,q$,
$$
 \sup_{|g_i|\le1}
 \left|\mathbb E(W(x)-\rho)\prod_{i=1}^d g_i(x_{-i})\right|
 \le C\delta^c .
$$
The functions may be complex and each can depend on all but the indicated variable.

**Theorem 2.** Draw $t_i$ independent uniform points in part $i$ and evaluate $W$ on all $\prod_i t_i$ tuples, with repetitions allowed. For every fixed shape $(t_1,\ldots,t_d)$ the resulting joint distribution is within $C_t\delta^{c_t}$ in total variation of independent Bernoulli variables of mean $\rho$. In fact for any fixed bounded function of the array the same expectation estimate follows by Theorem 1 and expansion into patterns.

This is the target-one case of [projective spanning boxes](../ProjectiveSpanningBoxes/README.md). The contrast with higher targets is sharp. For targets at least two and $d\ge3$, [the product test dichotomy](../ProjectiveTestDichotomy/README.md) supplies extremal sequences with persistent discrepancy against the very face tests in Theorem 1.

Our main geometric step is to lift a map on a product of finite projective spaces that is an embedding on each individual slice to a multilinear map after separate field automorphisms. Random restrictions will give these maps **exactly** on moderately large finite subspaces. The argument uses no approximation theorem for multilinear maps.

## 1. Lifting a separately projective map

Write $\mathbb P(V)$ for the one-dimensional subspaces of $V$ and $[v]$ for the point of a nonzero vector. Let $V_1,\ldots,V_m$ have common dimension $h$ over $\mathbb F_q$ and let $E$ be any vector space over the same field. Assume
$$
 h\ge3,\qquad |\mathbb P(\mathbb F_q^h)|>2(q+1)^2.
$$

**Lemma 3.** Suppose
$$
 F: \prod_{i=1}^m\mathbb P(V_i)\to\mathbb P(E)
$$
is injective and sends lines to lines in each variable separately, with the other arguments fixed. Then there are field automorphisms $\sigma_i$ and a map $T: \prod_i V_i\to E$, additive and $\sigma_i$-semilinear in argument $i$, inducing $F$. In particular $T$ is nonzero whenever all arguments are nonzero.

*Proof.* First recall the one-variable argument for these finite spaces. Lines map onto lines because the sizes are the same. The image of a projective subspace is the span of the images of any spanning basis, by repeatedly taking joins of points. Counting points shows that independence of a basis is preserved. Thus use corresponding projective coordinates on source and image. Take one basis point as origin in an affine chart, with the other basis points the coordinate directions at infinity. The induced affine bijection fixes zero and preserves parallel lines because the intersections at infinity are respected. Scale the image coordinate vectors so the unit points on the axes are fixed. Motion in one coordinate changes only that coordinate, so the map acts on each coordinate by a bijection $\phi_i$ fixing zero and one. The diagonal in each two-coordinate plane forces these bijections to agree. Denote the common function by $\phi$. The lines of slope one with intercept $b$ give $\phi(t+b)=\phi(t)+\phi(b)$, and the lines through zero of slope $a$ give $\phi(at)=\phi(a)\phi(t)$. Thus $\phi$ is a field automorphism. Points at infinity are determined by the affine lines, so the entire projective map comes from an injective semilinear map. Two such lifts differ by a single nonzero scalar and have the same automorphism, by comparing basis vectors, their pairwise sums and then their weighted sums.

We next check how the lifts on parallel slices fit together. Fix two distinct variables and all other points. In the first variable choose distinct points $a,b$ and a third point $c$ on their line. As functions of the second variable take semilinear lifts
$$
 A(z),\quad B(z),\quad C(z)
$$
of the three corresponding slices. For each nonzero $z$, $A(z),B(z)$ are independent, and
$$
 C(z)=\alpha_z A(z)+\beta_z B(z)
$$
with nonzero coefficients, by the line condition in the first variable.

For each $[z]$ let $L_z$ be the projective line joining $[A(z)]$ and $[B(z)]$. A fixed point of $\mathbb P(E)$ lies on at most $q+1$ such lines counted by $[z]$, since it must be the image at some point of the first-variable line $ab$, and for each such point the second-variable map is injective. Therefore at most $(q+1)^2$ choices of $[w]$ have $L_w$ meeting $L_z$. Whenever the lines are disjoint, the four vectors $A(z),B(z),A(w),B(w)$ are independent. Comparing the displayed relation at $z,w,z+w$ by additivity shows that the two coefficients are the same at $z$ and $w$. For any two nonzero vectors we may find a third line disjoint from both of their lines, by the bound on $h$. Hence the coefficients are constant on all nonzero vectors. Comparing at scalar multiples now proves that all three automorphisms coincide.

Varying the other arguments one at a time shows that the field automorphism for each variable is independent of the slice. Apply the inverse field automorphism to input coordinates in each variable to reduce to the case of linear slice lifts. Fix one nonzero vector representative of every point in each source space. Along a change of one point, transport a nonzero vector representing the old output to the new output by the linear lift normalized to take the old source representative to that vector. This is well defined by uniqueness up to scale. Transport composes along a single slice.

Transport also commutes around every rectangle of two variables. To verify this, use the three first-variable points above and choose their representatives with the third equal to $s a+t b$ in vector notation, $s,t\ne0$. Normalize the second-variable lifts $A,B$ so that at one fixed second point their values are related by first-variable transport. At that point the image of the third point is $[s A+t B]$. Since $C=\alpha A+\beta B$ with constant ratio, the same statement holds at every second point. For each second point this forces the normalized first-variable lift taking $a$ to $A(z)$ to take $b$ to $B(z)$, by independence of $A(z),B(z)$. This proves commutation.

Starting with one output representative, transport now gives a consistent representative at every tuple. Indeed consecutive changes of different coordinates can be interchanged and changes in one coordinate combined. Extend from the fixed representatives by homogeneity and put the value zero when any input is zero. On each slice this is its normalized linear lift up to a constant factor from the other representatives, proving multilinearity. Undo the coordinate twists to finish. $\square$


## 2. Independence on a random grid

**Lemma 4.** For $F$ as in Lemma 3 choose independently two uniform projective points in each of the $m$ parts. With probability at least
$$
 1-C_{m,q}\,q^{-h/2^m}
$$
the $2^m$ image points are linearly independent, meaning that their vector representatives are independent.

*Proof.* Choose independent uniform vectors $z_i^0,z_i^1$ allowing zero, with $i=1,\ldots,m$. Fix a nonzero coefficient array $(a_\omega)$ and, by interchanging the two draws in some parts, suppose $a_0\ne0$. Write
$$
 P(z^0,z^1)=\sum_{\omega\in\{0,1\}^m}a_\omega T(z^\omega).
$$
Here $z^\omega$ uses draw $\omega_i$ in part $i$. Put $p=\Pr(P=0)$. Duplicate all the $z_i^0$ variables independently, retaining the $z_i^1$. By successive conditional squaring, the probability of $P=0$ on the whole resulting binary grid in the superscript-zero variables is at least $p^{2^m}$. Indeed each duplication replaces a conditional probability by its square before averaging.

On this event the alternating sum of $P$ over that grid vanishes. All terms except the all-zero term in its definition miss at least one duplicated variable. By additivity the remaining sum is $a_0 T$ evaluated on the differences of the paired draws. Each difference is uniform and independent of the others. Since $T$ does not vanish on products of nonzero vectors, the event has probability at most $m q^{-h}$. This bounds $p$. Sum over the fewer than $q^{2^m}$ possible nonzero coefficient arrays. Conditioning all input vectors to be nonzero costs a bounded factor, and gives the required projective distribution. $\square$

## 3. Exact restrictions of a near-extremal relation

Write $X=X_1$, $Y_j=X_{j+1}$ for $1\le j\le m=d-1$. For an opposite tuple $y$ choose one hyperplane $H_y$ of $X$ containing its neighborhood. Let $F(y)$ be its defining point in the dual projective space. For every orientation $i$ put
$$
 h_i=\frac{q^{k_i-1}-1}{q^{k_i}-1}.
$$
Since $\mathbb E W\le h_i$ we have $q^{-k_i}=O_q(\delta)$ for all $i$. We may restrict attention to $\delta$ small enough that all dimensions are at least three, by enlarging constants otherwise. The average proportion of missing points in the chosen $H_y$, measured relative to all points of $X$, is $h_1-\mathbb E W\le\delta$.

Fix one opposite variable $j$ and sample all other opposite coordinates uniformly. Sample distinct uniform points $u,v$ in $Y_j$ and denote the corresponding hyperplanes by $H_u,H_v$, suppressing the fixed coordinates. We claim
$$
 \Pr(H_u=H_v)=O_q(\delta).
$$
For each fixed point of $X$ and other opposite coordinates, the probability that both $u$ and $v$ are allowed is at most $\rho^2$, by sampling without replacement in a subset of a hyperplane of $Y_j$. Thus
$$
 \mathbb E\,\mu_X(H_u\cap H_v)\le \rho^2+2\delta.
$$
Distinct hyperplanes meet in proportion $h_{12}=(q^{k_1-2}-1)/(q^{k_1}-1)=\rho^2+O_q(\delta)$, whereas equal ones meet in proportion $h_1$. The gap proves the claim.

Now choose $w$ uniformly on the line through $u,v$ excluding those points. In $Y_j$ choose for each fiber one containing hyperplane just as on $X$. If a point $x$ belongs to $H_u\cap H_v$ and both pairs are allowed there, that fiber hyperplane in $Y_j$ contains $w$. If $x\notin H_w$ then the pair at $w$ is missing from this latter fiber hyperplane. Averaging, the losses at $u,v$ cost at most $2\delta$ and the loss at $w$ costs at most $\delta$ since $w$ is marginally uniform, independently of $x$ and of the other coordinates. Hence
$$
 \mathbb E\,\mu_X((H_u\cap H_v)\setminus H_w)\le3\delta.
$$
If $F(w)$ lies outside the span of $F(u),F(v)$, the displayed set has measure at least $(q-1)q^{k_1-3}/(q^{k_1}-1)$, by counting vectors in the intersection on which the third form does not vanish. This is bounded below in terms of $q$ only. Therefore the probability of this failure is $O_q(\delta)$.

In each $Y_j$ choose independently a uniform linear embedding of an $h$-dimensional vector space, passing to projective points. Every fixed ordered pair of distinct points and every fixed ordered triple of distinct collinear points map to uniform such pairs and triples respectively, by transitivity of linear coordinate changes. For triples, rescale the first two representative vectors so their sum represents the third and extend them to a basis. By a union bound over all slices, pairs and collinear triples, with probability at least
$$
 1-C_{d,q}\delta\, q^{(m+1)h}
$$
the restricted $F$ is separately injective and takes lines to lines. Indeed there are at most $q^{(m-1)h}$ settings of the other variables in each direction, at most $q^{2h}$ ordered pairs and at most $q-1$ choices of a third point on their line.

## 4. From independent normals to face discrepancy

Choose
$$
 h=\left\lfloor\frac{\log_q(1/\delta)}{2(m+1)}\right\rfloor .
$$
For sufficiently small $\delta$ this satisfies the size condition of Lemma 3 and fits in each opposite vector space because $q^{-k_i}=O_q(\delta)$. First sample the embeddings as above, then sample two distinct projective points in each embedded part. Unconditionally they are independent across parts and uniform ordered distinct pairs in the respective original spaces. By Lemma 4, conditioning there on distinctness at bounded cost, the failure of independence of the $2^m$ normals has probability at most
$$
 C_{d,q}\left(\delta^{1/2}+q^{-h/2^m}\right)
 \le C'_{d,q}\delta^{1/(2^{m+1}(m+1))}.
$$
Allowing repetitions in the full spaces adds $O_{d,q}(\delta)$.

For $L=W-\rho$ form the binary box average
$$
 B_d(L)=\mathbb E\prod_{\omega\in\{0,1\}^d} L(x^\omega)
$$
on two independent draws in each input space. Replacing each $W(x,y)$ by $1_{H_y}(x)$ changes this average by at most $2^d\delta$, by telescoping and the marginal missing mass estimate. Conditional on the opposite grid and independence of its normals, evaluate the hyperplane events on a uniform vector in the first space. They are independent events of probability $\rho$ by surjectivity of the linear map with those rows. For a uniform projective point the distribution differs by at most $q^{-k_1}$ in total variation, by excluding zero before projectivization. Thus the mean product of the centered indicators for one first-space draw has absolute value $O_q(\delta)$. Its square is the conditional box average for the two independent draws. The exceptional grids contribute at most their probability.

Finally, successive Cauchy–Schwarz gives
$$
 \left|\mathbb E L(x)\prod_i g_i(x_{-i})\right|^{2^d}\le B_d(L).
$$
At each step discard the bounded factor independent of the variable being duplicated and square the conditional average in that variable. Combining the bounds proves Theorem 1, for example with $c=1/(d\,2^{2d})$. $\square$


## 5. Fixed patterns and a stronger local conclusion

For Theorem 2 fix a binary pattern on the index grid and express its probability as the expectation of the product of $W$ or $1-W$ according to that pattern. Replace these factors one at a time by $\rho$ or $1-\rho$. At a replacement, condition on all point draws except the $d$ draws of that cell. Every other cell misses at least one of those $d$ variables because its index tuple is different. Group the remaining factors by a missing variable. The conditional error is at most the bound of Theorem 1. With $t=\prod_i t_i$ this proves a total variation bound $2^{t-1}t C\delta^c$ by summing pattern errors. $\square$

There is also a structural conclusion that precedes taking moments. In the setting of Section 3 the chosen hyperplane map on random subspaces of the opposite parts has a separately semilinear lift with probability at least $1-C_{d,q}\delta q^{dh}$. The **same lift** prescribes a hyperplane for every tuple in the product of those subspaces. The original relation need only be close to its chosen hyperplanes in average measure. We make no assertion that one global multilinear form describes the whole relation.

For an exact example let all spaces be copies of the vector space of $\mathbb F_{q^k}$ over $\mathbb F_q$ and take $W$ to mean that the product of representatives is killed by one fixed nonzero linear functional. Each fiber is a hyperplane since all the other factors are nonzero. Here $\delta=(1-\rho)/(q^k-1)$, so all fixed array statistics approach the independent ones with exponentially small error in $k$.
