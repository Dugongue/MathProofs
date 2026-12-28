# Short generators for comparisons with thin displacement spaces

We give a sufficient condition for the row bound in [Xuda Ye, *A Faster Deterministic Algorithm for Graph Isomorphism*, version 1](https://hexagonmath.org/2612.07827v1). References to numbered chapters, definitions and lemmas below are to that manuscript. We use its structural results as hypotheses.

Suppose the displacement space is a sum of trivial, natural and dual modules for the supported special linear group. There is no bound on their multiplicities. The paired allowance in Definition 55.8 can then be taken to be $O_A(w)$, independently of the number of earlier comparisons. A sufficient numerical test involves only the dimensions of simple factors. We also give a test on a finite $p$-group before taking any displacement images.

Two steps are important. Relations on at most four positions force the relevant quotient of the space of formal rows to have the same three kinds of simple factors. Then one can move many positions independently without changing their classes in that quotient. The second step needs a single perfect subgroup fixing the moved positions simultaneously.

## 1. Supports and moving factors

Write $q=p^f$, $k=\mathbb F_p$, and let $W$ have dimension $n$ over $\mathbb F_q$. Write $S=\operatorname{SL}(W)$. A finite $p$-cover is a surjection $\pi:G\to S$ with a $p$-group kernel $P$. A paired frame $B$ consists of subspaces of $W$ and its dual paired perfectly with each other. Its rank is their common dimension. Write $S_B$ for the special linear group on the paired complement fixing the frame pointwise. A mark is a pair of subspaces without the perfect pairing requirement. Its size is the sum of the two dimensions. By Lemma 36.2 a mark has a paired completion of rank at most its size.

A **thin** $kS$-module is a direct sum of trivial modules, the natural module $W$ and the contragredient $\mathbb F_q$-dual $W^\vee$, both viewed over $k$. The moving count is the total multiplicity of the last two types. For a cover, thinness includes factorization through the scalar projection. Restriction to a supported special linear group in the stable range preserves this count.

For a point $y$ with stabilizer covering the scalar under consideration, use the orbit grades of Definition 37.7. Explicitly, for $P_0=P$ and $P_{i+1}=[P,P_i]P_i^p$, these are

$$
\frac{P_i P_y}{P_{i+1}P_y},\qquad P_y=P\cap G_y .
$$

The action uses lifts in the stabilizer. Their moving counts are added. A frame of rank $b$ and a count $u$ at $y$ mean that $G_y$ covers $S_B$ and the grades there are thin with total moving count at most $u$. One restricts the group to the preimage of $S_B$ for this assertion.

We use the following consequence of Lemmas 41.3 and 41.4. Let $\widehat G$ be a $p$-cover of a special linear group, let $J\leq\widehat G$ cover the same group, and let each of a list of points have stabilizer in $\widehat G$ covering that group. Suppose their thin orbit grades in $\widehat G$ have total moving count at most $u$. In $J$ the **joint** stabilizer covers the scalar off a frame of rank $c\leq u$. The new orbit grades of the ordered tuple in $J$ there have moving count at most $u-c$.

Indeed use Lemma 41.3 with empty initial mark and the numerical hypothesis of Definition 41.2. Lemma 41.4 bounds the sum of the final mark size and the relative moving count from the kernel in $J$ to the kernel in the terminal subgroup $Z$ of the joint stabilizer. Complete that mark minimally. Its complementary scalar is a full middle group as in Lemma 36.3. The lower endpoint can be enlarged to the kernel in the tuple stabilizer because $Z$ fixes the tuple. Lemmas 37.9 and 37.10 compare the series and give the claimed count. A perfect subgroup covering a complementary scalar is obtained by taking the last derived subgroup of its full preimage in the stabilizer.

We use these statements only with ample dimension. For a total count $u$ it suffices here to have dimension at least $100(u+2)+100$, by taking the rank parameter $R=u+1$ in Chapter 41.

**Lemma A.** Suppose every point in a finite list has stabilizer covering $S$ and thin orbit grades of count at most $m$ in $G$. If $n\geq 500(m+1)$, one may replace each point independently by a member of its $G$-orbit so that a single perfect subgroup of $G$ fixes all replacements and covers $S_B$ for a frame of rank at most $m$.

**Proof.** Work inside a current cover over the complement of the axes already set aside. For each current point keep a frame of rank $b$ in this complement and a count $u$ there. Initially $b=0$ and $u\leq m$. We decrease the maximum of $b+u$ by at least one in each round while it is positive.

Choose one inclusion-minimal subgroup $L$ of the current cover projecting onto the entire current scalar. For a given point restrict both the cover and $L$ to the preimage of the scalar off its frame. The preceding consequence with $J$ the restriction of $L$ adds a paired frame of rank $c$ there, with remaining count at most $u-c$. Thus in $L$ the total frame rank is $b+c$. When $b+c=0$ the stabilizer in $L$ projects onto the entire scalar, so it equals $L$ by minimality. This point now has count zero.

Choose a common paired axis in the current space. For every point with $b+c>0$, carry one axis of its enlarged frame to the chosen axis by an element of $L$, transporting the point and the frame together. Such a scalar exists by an adapted choice of bases, with determinant corrected on the complement. Different points may use different elements of $L$. Now set aside the common axis and use the preimage in $L$ of the complementary scalar as the next cover. Each transported frame loses one axis. The scalar off its remaining frame is the same as the scalar off the enlarged frame before passage to the next cover, in transported coordinates. The kernel has not changed in this passage. The new sum is at most

$$
(b+c-1)+(u-c)=b+u-1 .
$$

Points already fixed by $L$ remain fixed. At all intermediate steps at most $m$ axes have been set aside and each pending frame has rank at most $m$, leaving the required dimension. When the maximum is zero a single minimal lift fixes all points by the zero-count case of Lemma 37.18. It is perfect because its derived subgroup still covers the perfect scalar. All moves were in the original cover. $\square$

## 2. The row theorem

Let a $p$-cover $G$ act on a finite set $I$ and transport finite-dimensional $k$-spaces $A_i$ over the points. Assume the following conditions.

* At each $i$ there is a frame $B_i$ of rank at most $r$ and a count at most $m$ in the sense of Section 1.
* Every perfect subgroup in $G_i$ over a supported scalar off a frame containing $B_i$ acts trivially on $A_i$. We need this only for the large complementary dimensions used below.
* The dimension satisfies $n\geq 1000(r+m+1)$.

The second condition can use a smaller intrinsic mark contained in the frame. For transported points we can use the transported frames and the corresponding conjugate conditions. Let

$$
F=\bigoplus_{i\in I} A_i,\qquad \phi:F\longrightarrow Y
$$

be an equivariant linear map. A term is a vector in $F$. We call a term fixed off a frame if one perfect subgroup over the complementary scalar fixes every occupied position and its entry separately.

**Theorem B.** If $\operatorname{im}\phi$ is thin, then $\ker\phi$ is spanned by its terms fixed off frames of rank at most $8r+4m+3$.

**Proof.** Let $R$ be the span of all kernel terms supported on at most four positions. It is $G$-invariant. Each such term has the required fixing group. Indeed the sum of the associated frames in the two signs has a completion of rank at most $8r$. The orbit grades on its complementary scalar still have total moving count at most $4m$ by Lemma 37.10. Apply the joint stabilizer statement of Section 1 inside the preimage of this scalar. At most $4m$ more axes suffice. The coefficient hypothesis fixes the entries.

**The quotient.** Put $X=F/R$ and let $\psi:X\to\operatorname{im}\phi$ be the induced map. For $a\in A_i$ and $g\in P$ the difference $ga-a$ belongs to $R$, since it has at most two positions and the scalar kernel acts trivially on the image. Thus $X$ is an $S$-module.

Let $s,t$ be determinant-one signed interchanges on disjoint pairs of basis axes, each with plane matrix

$$
\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
$$

On every thin module $(s-1)(t-1)=0$. Apply the same expression with any lifts to each $a\in A_i$. Its image under $\phi$ vanishes and it has at most four positions. Hence

$$
(s-1)(t-1)X=0 .
$$

We recall why this forces thinness. The identity passes to all absolutely simple constituents after extension of scalars. By Proposition 36.10 and Lemma 36.22, an absolutely simple constituent other than a trivial line or a single signed Frobenius twist has a rational weight with two disjoint unequal pairs. Choose the interchanges on those pairs. For a nonzero vector $v$ of that weight, the four vectors $v,sv,tv,stv$ have distinct rational weights. Indeed the two interchanges permute the entries independently, and equal sums rule out any nonzero common translation of a weight tuple. This contradicts the displayed identity even in characteristic two. The prime-field descent in Lemma 36.22 gives only trivial, natural and dual simple factors over $k$. Lemma 36.21 splits the extensions. Thus $X$ is thin, without a bound on its dimension.

**A smaller frame.** Choose a frame $D$ of rank $d=\max(3,r)$. By independent translations choose one point per $G$-orbit whose frame lies in $D$. The class in $X$ of its entire coefficient space is fixed by $S_D$, since there is a perfect lift in the point stabilizer acting trivially on that space. Let $X_D$ denote $X^{S_D}$. It consists of the static summand together with the parts of the moving summands on the two spaces of $D$.

Take all translates of these chosen coefficient spaces by the preimage of the special linear group **on** $D$, fixing its complement. Their classes span $X_D$. To see this, let $U$ be the span of the original chosen classes. Its full $S$-span is $X$ since we chose every orbit. In the decomposition of a thin module, the group algebra acts by all triples of a scalar over $k$, a matrix over $\mathbb F_q$ on the natural summands, and an independent matrix over $\mathbb F_q$ on the dual summands. Each matrix acts identically across copies of its type. This follows from Lemma 36.13 and the inequivalence of the three simples, or by the Chinese remainder theorem for their distinct maximal two-sided annihilator ideals. The same assertion holds on $D$ since $d\geq3$. Projecting the full span of $U$ onto $X_D$ therefore gives exactly its span under the group on $D$. Indeed one just takes the two diagonal matrix blocks on $D$ when acting on $U\subseteq X_D$.

**One fixing group.** Each translated position just obtained has stabilizer covering $S_D$ and count at most $m$ there, since its transported frame lies in $D$. Apply Lemma A to their list inside $\pi^{-1}(S_D)$, using the complementary space of $D$. Its dimension is at least $500(m+1)$. All the independent replacements preserve the classes of the coefficient vectors in $X_D$, because the replacing group acts trivially there. We obtain positions whose coefficient spaces still span $X_D$ in the quotient and which are fixed simultaneously by one perfect subgroup off at most $d+m$ axes. The moves preserve $D$ pointwise, so the same subgroup fixes every coefficient at these positions.

Every member of $\ker\psi\cap X_D$ now lifts to a term on these positions in $\ker\phi$. The $S$-span of $\ker\psi\cap X_D$ is $\ker\psi$. Indeed $\ker\psi$ is a submodule of a thin module, and each of its simple summands has a nonzero $S_D$-fixed vector. Translate the lifted terms to obtain generators modulo $R$. Conjugation transports their fixing groups. Together with the terms generating $R$ this proves the theorem. $\square$

## 3. Application to the field comparison

Write $\kappa$ for the numerical parameter denoted by $k$ in Chapter 54, reserving $k$ here for the prime field. At a field block of rank $h$, the scale in (54.1) is

$$
w=1+\frac{\kappa}{h\log q}.
$$

The logarithm of the high orbit size of one output position is $O_A(\kappa)$. The subscript in $O_A$ refers to the fixed presentation bounds, independently of the Hall subgroup below.

Return to Definitions 55.6 and 55.8. In the marked case $\Pi$ is a Sylow $p$-subgroup of the top kernel $T$. In the augmented case $\Pi=\Pi^+\cap T$ with $\Pi^+$ a Sylow $p$-subgroup of $T^+$. In each case $A$ is the specified Hall $p'$-subgroup of the scalar kernel of the chosen lift and $C=C_\Pi(A)$, with $C=C^+\cap T$ in the augmented case. The intersection $K_0=C\cap B$ uses the original shared kernel $B$. We use the actual translation image

$$
U=d(K_0)=d(B)^A\ \leq\ N=\bigoplus_{i\in\bar I} N_i ,
\qquad E=U^\perp .
$$

Here $\bar I$ consists of the $A$-orbits of slots, and $N_i$ is the invariant space on the whole orbit. These identifications are those of Lemmas 55.7 and 61.2. In particular a constraint at a position does not change the group defining $U$.

For a request $(W,H')$ take $H_1\leq H'$ minimal over $\operatorname{SL}(W)$ as in Lemma 55.10. For the finite fixed copy set $J$ and transported coefficient subgroups $L_i\leq (N_i^*)^J$ take

$$
G=H_1,\qquad A_i=L_i,\qquad
\phi:\bigoplus_i L_i\longrightarrow (U^*)^J
$$

given by restriction of every copy to $U$. Its kernel is exactly $E^J\cap\bigoplus_i L_i$. The direct sum already includes all couplings between copies at each position.

**Corollary C.** If $U$ is thin for this request, its constrained rows satisfy Definition 55.8 with paired allowance $O_A(w)$. If thinness holds for every required request the conclusion is uniform over the requests.

**Proof.** Lemmas 54.12 and 55.10 supply the initial frames and counts $r,m=O_A(w)$ for $H_1$ by restriction of the high measurements. Include in the frames the projections of the intrinsic signed columns of Lemma 61.2, using Lemmas 36.2 and 37.10. Lemma 61.2 gives the trivial action on coefficients for the perfect lifts in Theorem B. The rank floor in Chapter 54 leaves the needed multiple of $1+w$ in the stable range. Duality, fixed powers and invariant subspaces preserve thinness. Theorem B supplies the generators in the prescribed intersection, with fixing groups inside $H_1$. For repeated local maps and output restrictions apply Lemma 45.18. In particular, forgetting positions uses zero maps while keeping the input domain, and requiring zero values imposes local kernels. $\square$

**A relative version.** Let $U_0\leq U$ be $H_1$-invariant. Suppose that, after the given constraints, the rows annihilating $U_0$ in every copy are spanned by such rows on at most $s$ positions each, with $s\geq1$. If $U/U_0$ is thin, the rows annihilating $U$ have paired allowance $O_A(sw)$, provided the dimension is at least a sufficiently large multiple of $1+sw$.

For the proof use as new positions all ordered tuples of at most $s$ distinct original positions. At each tuple take the space of allowed rows on those positions annihilating $U_0$. Addition maps the direct sum of these spaces onto the rows annihilating $U_0$. Evaluate the sum on $U/U_0$ in every copy. The kernel maps onto exactly the desired rows. For each tuple combine the frames and apply the joint stabilizer argument of Section 1, with total moving count at most $sm$. Thus its frame and count are $O_A(sw)$. Fixing an ordered tuple fixes every site in it, so the coefficient and projection assertions follow from the original intrinsic marks. Apply Theorem B and then add the entries at repeated sites. Each projected term retains its one fixing group.

This relative statement requires a bound on the number of positions in the first spanning family. A bound on the rank of a fixing frame alone does not provide the estimate on tuple grades used in this proof.

## 4. Tests on the groups before comparison

For a finite $p$-group $Q$ write $\Phi(Q)$ for its Frattini subgroup and put

$$
\rho(Q)=\dim_k Q/\Phi(Q),\qquad
\tau(e)=\min\left\{fe,\binom e2\right\}.
$$

**Proposition D.** Let a perfect finite $p$-cover $L$ of $\operatorname{SL}_e(q)$, $e\geq15$, act on $Q$ by automorphisms. If $\rho(Q)<\tau(e)$, then $L$ centralizes $Q$.

**Proof.** Each simple constituent of the Frattini quotient descends to the scalar, since a normal $p$-subgroup fixes a nonzero vector on any simple module in characteristic $p$ and its fixed space is invariant. By Lemma 36.22 the only nontrivial simples below dimension $\binom e2$ are the two moving types, each of dimension $fe$. Thus every constituent is trivial. The image on the Frattini quotient is unitriangular in an adapted basis and therefore a $p$-group. Perfection makes the image trivial.

The kernel of $\operatorname{Aut}(Q)\to\operatorname{Aut}(Q/\Phi(Q))$ acts freely on lifts of an ordered basis of the Frattini quotient. Indeed each lift generates $Q$, since a proper subgroup lies inside a maximal subgroup containing $\Phi(Q)$. The number of lifts is $|\Phi(Q)|^{\rho(Q)}$. Thus the kernel is a $p$-group, and perfection again gives the assertion. $\square$

There is also an elementary numerical alternative independent of the small-module classification. For $a=\rho(Q)$ the inequality $a(a-1)<fe(e-1)$ suffices. Every nontrivial quotient of $L$ has a projective special linear section by perfection and simplicity modulo the center. Its order is therefore divisible by $p^{fe(e-1)/2}$, whereas the $p$-part of $|\operatorname{GL}_a(p)|$ is $p^{a(a-1)/2}$. The same free action argument finishes the proof.

The following uses of these tests separate three different groups.

1. **Displacements.** If every simple constituent of $U$ has dimension less than $\binom n2$, Lemmas 36.22 and 36.24 make $U$ thin because $H_1$ is a minimal lift. In particular this works if $\rho(K_0)<\binom n2$, since $U$ is an elementary abelian image of $K_0$. It also suffices to have an injective equivariant map from $U$ into a product of images each satisfying the simple factor test. One may use projections to invariant unions of positions.
2. **All raw maps.** If $\rho(C)<\tau(n)$, Proposition D gives $[H_1,C]=1$, so the action on $U$ is trivial even if the subgroup $K_0$ has large Frattini rank. Indeed Lemma 55.10 gives the genuine conjugation action on $C$, and Lemma 61.2 gives equivariance of $d$. In $G_0=CH_1$ the subgroup $H_1$ is now normal with $p$-group quotient. Every perfect chart node lies in $H_1$, hence is centralized by $C$.
3. **Individual whole maps.** Let $D$ be a perfect chart node in $G_0$ with middle dimension $e\geq15$. Set

$$
R_D=\bigcap_{c\in C}c(C\cap D)c^{-1}.
$$

This is the kernel of the $C$-action on the cosets of $C\cap D$. It is normalized by $D$ since both $C$ and $C\cap D$ are. The map from $D$ to its middle special linear group is a $p$-cover by Lemma 36.3. If $\rho(C/R_D)<\tau(e)$, Proposition D yields $[C,D]\leq R_D\leq D$. Hence $C$ normalizes $D$ and $C\cap D=R_D$. Every whole map $c(C\cap D)$ of Definition 39.13 has destination $D$. For several specified records one may apply the test separately at each node. One may also use the intersection of the kernels when it is invariant under all the nodes, with the smallest of the dimension thresholds.

The last test fixes destinations of whole maps. It does not assert that all bare addresses are fixed or that the group of maps at a fixed destination is abelian. The results above give sufficient conditions on a comparison. They do not establish those conditions for every graph, so the unrestricted graph isomorphism bound remains open to improvement by this method.
