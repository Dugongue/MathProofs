# Bell pairs, special-linear tensor orbits and normalization of the quotient image

All spaces are complex and all parties are labelled. Attach any collection of maximally entangled pairs to a tensor, grouping the incident factors at each party. This operation cancels on general-linear orbits. On special-linear orbits the exact ambiguity is multiplication by a root of unity whose order divides the least common multiple of the enlarged local dimensions.

On affine invariant quotients this gives a finite morphism. Its image has an explicit normalization, and the image itself can fail to be normal by arbitrarily many missing degrees. The proofs concern complex orbits and polynomial invariants.

## 1. Statements

Let $V=\bigotimes_{i=1}^k V_i$ with $k\ge2$ and $n_i=\dim V_i\ge1$. Write $G_V=\prod_i\mathrm{GL}(V_i)$ and $H_V=\prod_i\mathrm{SL}(V_i)$. Fix a graph on the parties and an integer $m_e\ge1$ per edge. For every edge place
$$
\beta_{m_e}=\sum_{a=1}^{m_e} e_a\otimes e_a
$$
at its two endpoints. Denote their tensor product by $B$ and the linear embedding $T\mapsto T\otimes B$ by $J$, always grouping by party. The enlarged space $W$ has local dimensions
$$
N_i=n_i\prod_{e\ni i}m_e,\qquad L=\operatorname{lcm}_i N_i .
$$
Use $\mu_d$ for the complex $d$th roots of unity.

**Orbit theorem.** For any $T,U\in V$,
$$
\begin{aligned}
J(T)\sim_{G_W}J(U)&\iff T\sim_{G_V}U,\\
J(T)\sim_{H_W}J(U)&\iff T\sim_{H_V}\zeta U\quad\text{for some }\zeta\in\mu_L.
\end{aligned}
$$

**Quotient theorem.** Put $X=V/\!/H_V$ and $Y=W/\!/H_W$, the spectra of the polynomial invariant rings. The induced map $f:X\to Y$ is finite, with set-theoretic fibres exactly the $\mu_L$-orbits. The normalization of its reduced closed image is $X/\mu_L$. In ring language, if $A=\mathbb C[V]^{H_V}$ and $R=J^*(\mathbb C[W]^{H_W})$, then the integral closure of $R$ in its own fraction field is
$$
A^{\mu_L}=\bigoplus_{d\ge0} A_{dL}.
$$

The argument distinguishes two periods. The scalar stabilizer of $T$ consists of the $z\in\mathbb C^*$ with $zT\sim_{H_V}T$. When its order is finite, say $p$, the new order is $\operatorname{lcm}(p,L)$. For semistable $T$, let $g(T)$ be the gcd of degrees of positive-degree homogeneous invariants nonzero at $T$. Then
$$
g(J(T))=\operatorname{lcm}(g(T),L).
$$
The two period statements use actual orbits and quotient points respectively.

## 2. Correcting a change of basis on one edge

Call a tensor concise when each one-party flattening has full rank. Begin with a single edge $ij$ of size $m$ and concise nonzero cores. For a concise tensor $P$, form the finite-dimensional algebra
$$
D_{ij}(P)=\{(x,y)\in\operatorname{End}(V_i)\times\operatorname{End}(V_j)^{\mathrm{op}}:x_i P=y_jP\},
$$
using the actual party spaces of $P$. Subscripts denote action in just that party. The reversed multiplication on the second side makes this an algebra since operators at different parties commute. Each projection is injective by conciseness. For a unit $(u,v)$ the operator acting by $u$ at $i$ and $v^{-1}$ at $j$ fixes $P$. Its conjugation on pairs is the inner automorphism of $D_{ij}(P)$ by $(u,v)$.

We need a basic algebra fact. Any two unital embeddings of $M_m(\mathbb C)$ into a finite-dimensional complex algebra $D$ are conjugate by a unit. Indeed view the right regular module $D_D$ under either set of matrix units as $m$ copies of its first diagonal summand. Those two first summands are isomorphic by Krull–Schmidt uniqueness for finite-length modules. Extend an isomorphism between them to all copies by the matrix units. The resulting automorphism of $D_D$ intertwines the embeddings and is left multiplication by a unit.

The tensor $J(P)$ has a distinguished copy of $M_m$ in its algebra of pairs, given on the new factors by $(a,a^t)$ and acting identically on the old factors. A general-linear isomorphism $h:J(T)\to J(U)$ conjugates the distinguished copy to another unital embedding in the target algebra. Apply the fact just proved and compose $h$ on the left with the corresponding target stabilizer. Now the distinguished embeddings agree **pointwise**. The corrected maps on both edge parties commute with the full matrix algebra on the new factor, hence are $g_i\otimes I_m$ and $g_j\otimes I_m$ by the matrix-unit equations. Cancelling the fixed nonzero Bell tensor gives $gT=U$. This proves general-linear cancellation for one edge.

## 3. The determinant of the correction

For a format $d=(d_i)$ put $l=\operatorname{lcm}_i d_i$ and
$$
\chi_d(h)=\prod_i\det(h_i)^{l/d_i}.
$$
Factoring each $h_i$ into a scalar and a determinant-one map gives $hP=z h'P$ with $h'\in H$ and $z^l=\chi_d(h)$. Every ambiguity in $z$ by an element of $\mu_l$ is absorbed by scalar matrices in $H$, since the subgroups $\mu_{d_i}$ generate $\mu_l$.

First suppose the scalar stabilizer of $U$ is infinite. It then equals $\mathbb C^*$, because the image of the algebraic group of pairs $(h,z)$ satisfying $hU=zU$, $h\in H_V$, is an algebraic subgroup of $\mathbb C^*$. In this case general-linear equivalence already implies special-linear equivalence to $U$.

Otherwise $\chi_n$ has finite image on the general-linear stabilizer of $U$ by the scalar factorization above. For every $(x,y)\in D_{ij}(U)$, the one-parameter stabilizers $(\exp(tx),\exp(-ty))$ at $i,j$ therefore have constant character. Differentiating gives
$$
\frac{\operatorname{tr}x}{n_i}=\frac{\operatorname{tr}y}{n_j}.
$$
The same normalized trace equality holds on $D_{ij}(J(U))$. Indeed expand an enlarged pair as $X=\sum x_{ab}\otimes E_{ab}$ and $Y=\sum y_{ab}\otimes E_{ab}$. Comparing the two new indices in $X_i J(U)=Y_j J(U)$ gives $(x_{ab},y_{ba})\in D_{ij}(U)$ for all $a,b$. Sum over $a=b$ and divide by $m$.

It follows that $\chi_N$ is trivial on every correction used in Section 2. Its differential there is zero by the enlarged trace equality, and the unit group of a finite-dimensional complex algebra is connected, being a nonempty Zariski open subset of its underlying vector space. Thus an $H_W$ isomorphism corrected as above has character one. For the corrected map this says
$$
1=\prod_i\det(g_i)^{L/n_i}.
$$
By scalar factorization the original cores consequently differ by an $H_V$ action and a scalar in $\mu_L$. Conversely every such scalar is absorbed by $H_W$, and extending an $H_V$ action by identities preserves determinant one. This proves the one-edge statement.

For arbitrary tensors, the one-party support spaces are intrinsic images of the flattenings. They enlarge by the new factors under padding. General-linear cancellation on the supports extends to the original spaces by completing bases. If a support is proper, an arbitrary determinant can be corrected on a complementary direction, so general-linear and special-linear equivalence coincide here. More explicitly, factor the local maps into scalars and special-linear maps first, then absorb the product scalar by scaling one support and compensating its determinant on the complement. Zero is separate. Finally iterate over the edges. Each intermediate least common multiple divides the final $L$, so the scalar ambiguity is precisely as claimed.

## 4. Passing to the quotient

We use standard affine reductive invariant theory and the Kempf–Ness criterion. Each quotient point has a unique closed orbit in its fibre. A nonzero tensor has closed $H$-orbit precisely when that orbit contains a balanced representative, meaning that its one-party reduced matrices are scalar identities after trace normalization. See [Kempf and Ness, *The length of vectors in representation spaces*](https://doi.org/10.1007/BFb0066647) and the [tensor scaling literature](https://arxiv.org/abs/1804.04739).

Padding takes closed orbits to closed orbits. A balanced representative remains balanced because each attached Bell pair has maximally mixed one-party marginals and marginals multiply. Also $J$ intertwines the original group with its extension by identities, so it induces $f$ on quotients. Applying the orbit theorem to closed representatives now proves the fibre assertion, including $f^{-1}(0)=\{0\}$.

Here are the ring details. Both invariant rings are finitely generated and positively graded with degree-zero part $\mathbb C$. By the zero-fibre assertion and the Nullstellensatz, the radical of $R_+ A$ is $A_+$. Hence $A/R_+ A$ is finite dimensional, since sufficiently high powers of each positive-degree algebra generator vanish. Finitely many homogeneous lifts of a vector-space basis generate $A$ over $R$ by induction on degree. This proves finiteness and closedness of the image.

The central scalar actions give $R\subset A^{\mu_L}$. The resulting finite map $\operatorname{Spec}(A^{\mu_L})\to\operatorname{Spec} R$ is bijective on complex points by the fibre description and separation of finite orbits. It is birational because a finite extension of function fields in characteristic zero is separable, and its degree counts the geometric points of a generic fibre on a nonempty open subset. Finally $A^{\mu_L}$ is normal as an invariant subring of a normal domain. Indeed an element of its fraction field integral over it lies in the polynomial ring by normality and is fixed by the groups. This proves the normalization formula.

For a semistable tensor, the scalar stabilizer of its quotient point is precisely $\mu_{g(T)}$ by homogeneous evaluation. The fibre description multiplies this subgroup by $\mu_L$, giving the stated gcd formula. For actual orbits use the orbit theorem in the same way.

## 5. Arbitrarily many missing degrees

Take the three-party core format $(m,m,1)$ with $m\ge2$. Identify the core with an $m$-square matrix. Its invariant ring is $\mathbb C[\det]$ since two invertible matrices with the same determinant are special-linearly equivalent and evaluation on $\operatorname{diag}(z,1,\ldots,1)$ gives a polynomial in $z$. Pad edges $13$ and $23$ by size $m$. The new format is $(n,n,n)$ with $n=m^2$, and the normalization is
$$
\mathbb C[(\det)^m].
$$
For every $1\le h<m$, its nonzero element $(\det)^{mh}$ of degree $nh$ is absent from the image ring.

Indeed there are no invariants in that degree even in the whole enlarged space. Polarize a homogeneous invariant and apply the first fundamental theorem for $\mathrm{SL}_n$ independently in each mode. Every resulting contraction partitions the $nh$ positions into $h$ determinant blocks in each mode. Each position thus has a triple of block labels. Since $nh>h^3$, two positions share all three labels. On identical tensor inputs their transposition fixes the inputs and reverses each of three determinants, so the contraction vanishes. This familiar degree obstruction is discussed in [Bürgisser and Ikenmeyer, *Fundamental invariants of orbit closures*](https://arxiv.org/abs/1511.02927). The normalization therefore acquires at least $m-1$ distinct missing graded pieces. The gcd formula alone cannot imply surjectivity in those degrees.

## Context and scope

[Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135) study tensor isomorphism under classical groups. The orbit calculation here describes the difference between general-linear and special-linear equivalence under a particular tensor operation. It concerns all complex cores for that operation. [*Tensor semistability and asymptotic slice rank over arbitrary fields*](https://hexagonmath.org/2612.01299v1) treats preservation of semistability for general grouped products. [Diao, *The Tensor Spectrum of Stabilizer States and the Failure of Cancellation*](https://hexagonmath.org/pdf/2612.01744v1) motivates distinguishing cancellative tensor factors from general catalysts. [Bernardi, De Lazzari and Gesmundo](https://arxiv.org/abs/2101.03148) study graph tensor isotropy. Our correction uses the full algebra of transferable endomorphisms of the decorated tensor, so the core can already contain entangled factors of its own. This written argument makes no priority claim.
