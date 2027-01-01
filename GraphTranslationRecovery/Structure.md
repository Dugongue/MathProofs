# Large linear sections and short commutators

Throughout these arguments all constants are absolute unless a parameter is displayed. A natural classical group $D$ means the group on its natural space before passing to the simple projective quotient, of type $\mathrm{SL},\mathrm{Sp},\mathrm{SU}$ or $\Omega$. Write $q=p^f$ for the cardinality of the **vector field**, also in the unitary case, and $m$ for natural dimension. Only sufficiently large $m$ occur below. We use irreducible natural modules, so the odd orthogonal action with a polar radical in characteristic two is excluded. Its irreducible natural quotient gives the symplectic case.

## 1. The linear group input

Let $K\le \mathrm{GL}_d(p)$ be irreducible. Take a decomposition into a maximal number $t$ of nonzero summands permuted by $K$. The action on the summands is transitive, and the stabilizer of one induces an irreducible linearly primitive group $L$ on that summand of dimension $e=d/t$. Indeed a proper invariant subspace would transport to a proper invariant direct sum, and an imprimitivity decomposition would transport to a refinement. Fix transports in $K$. Thus
$$
                 K\le L^t\rtimes S_t .
$$

**Lemma 1.** Either $v_p(|K|)=O(d)$ or $L$ contains a normal quasisimple natural classical subgroup $D$ with
$$
             e=afm,\qquad [L:D]\le p^{5e},
             \qquad |D/Z(D)|>p^{6e},
$$
acting identically on $a$ copies of its natural space, with scalars restricted to the prime field. We can require $m$ larger than any preassigned absolute constant, changing the constant in the first alternative. Put $K^*=K\cap D^t$. In the second alternative
$$
 v_p([K:K^*])\le 6d,\qquad
 v_p(|K|)\le 6d+tfm^2.
$$
In this alternative we may require also that $K^*$ projects onto $D$ in every coordinate.

**Proof.** Use A. Jaikin-Zapirain and L. Pyber, [Random generation of finite and profinite groups and group enumeration, Propositions 5.6 and 5.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n2-p04-p.pdf), also in the [author's version, Section 5](https://andreijaikin.wordpress.com/wp-content/uploads/2024/03/pfgsmallcorrections.pdf). For an explicit restatement see [Halasi, Maróti, Pyber and Qiao, Theorem 3.1](https://www.renyi.hu/~maroti/LaciYouming33.pdf#page=9). Apply the primitive linear result to $L$ over the prime field. Above an absolute order threshold $p^{c_4 e}$ it supplies a normal layer of index at most $p^{5e}$ in $L$, alternating on the natural module or classical on the natural module with scalar extension and a tensor multiplicity space. Normality here follows since the layer on the second tensor factor is normal in the ambient tensor group there. The alternating degree is at most $e+2$, giving $p$-valuation at most $e+2$ for that layer. For the classical case, choose bases of the multiplicity space and of the scalar extension. Restriction to the prime field then gives the stated identical copies.

Since $v_p(t!)\le t$, we can assume $v_p(|K|)>C d$ with $C$ arbitrarily large and fixed. This forces $v_p(|L|)>(C-1)e$, eliminating the small and alternating cases. The center of $D$ acts by scalars of order prime to $p$. Thus $|D/Z(D)|\ge |D|_p>p^{(C-6)e}$, where $|D|_p$ is the $p$-part. Also $|D|\le p^{fm^2}$, forcing large $m$. The index bound on $K^*$ follows by taking the quotient of the wreath product by $D^t$. Each projection of $K^*$ is normal in $L$ by conjugation by the summand stabilizer. Being normal in $D$, it is central or all of $D$ by simplicity modulo center and perfection. If one is central all are, contradicting $v_p(|K|)>Cd$. This proves the lemma. $\square$

For $t<m$, **every section of $K/K^*$ that is simple has order less than $|D/Z(D)|$**. Indeed $K/K^*$ embeds in $(L/D)^t\rtimes S_t$. The factor groups on intersecting any subgroup with the base and then successive coordinate kernels have orders at most $t!$ or $p^{5e}$. For large $m$, $t!<|D/Z(D)|$ since the latter has order $q^{\Omega(m^2)}$. This comparison concerns sections of subgroups, which is important when different local actions are coupled.

## 2. A choice invariant under all abstract isomorphisms

For a nonabelian simple group $S$ let $A(S)$ be the union of the nonidentity conjugacy classes of smallest size. It generates $S$ by normality, so some two elements of $A(S)$ do not commute.

**Lemma 2.** There is an absolute $r_0$ with the following property. In any realization $S=D/Z(D)$ as above, if $x,y\in A(S)$, arbitrary lifts $X,Y\in D$ satisfy
$$
                    \operatorname{rank}_{q}([X,Y]-I)\le r_0.
$$
The condition on $x,y$ is intrinsic, even if simultaneous identifications of $S$ with different quotients use arbitrary automorphisms.

**Proof.** We give details using only standard classical group orders and forms. See P. J. Cameron, [Notes on Classical Groups, Chapters 2–6](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf). Let $I_m$ be the full linear group in the linear case and the full isometry group of the form otherwise. In all cases the index over $D$ is $q^{O(1)}$. For forms, the order formulas give
$$
                \log_q |I_m|=m^2/2+O(m)
$$
uniformly, including both signs for quadratic spaces and with the vector field convention for unitary spaces. For the linear case the exponent is $m^2+O(1)$. These estimates give the order comparison used above.

There is a noncentral element of $D$ differing from the identity in rank at most six. Use $\mathrm{SL}_3(q)$ on three coordinates in the linear case. In a formed space use three hyperbolic pairs, acting on one triple and by the contragredient (conjugate contragredient for unitary groups) on the dual triple. This perfect subgroup of the isometry group lies in $D$ by the standard determinant and orthogonal quotient descriptions. Extend by the identity. Rank at most six matrices factor through a six-space, so the minimum nontrivial projective class size is at most $q^{12m}$.

Fix a sufficiently large absolute integer $k$, then take $m$ sufficiently large in terms of $k$. Suppose $X$ has rank distance greater than $2k$ from every scalar in the vector field. We can choose $k$ vectors $v_i$ such that the $2k$ vectors $v_i,Xv_i$ are independent. In fact, if the construction fails at a span $U$ of dimension $2i<2k$, every $v\notin U$ has $Xv\in U+\langle v\rangle$. Applying this also to $v+u$ for $u\in U$ and using two independent quotient directions shows $XU\subseteq U$. The induced map preserves every line, hence is scalar, a contradiction.

The orbit of this ordered frame under $I_m$ has at least
$$
                      q^{2km-O(k^2)-O(m)}
$$
members with absolute constants. For linear groups count independent frames directly. In the other cases extend its span to a subspace of dimension $b\le4k$ nondegenerate for the polar or sesquilinear form. This is possible by adjoining vectors pairing dually with a basis of the radical of the span, after splitting off a nondegenerate complement in the span. An isometry fixing the frame has at most $q^{m(b-2k)}$ choices for images of the added basis vectors. Once these are fixed the remaining freedom is the isometry group on the perpendicular complement. The order estimates give the claimed orbit bound.

In the centralizer of $X$ the frame images are determined by the first $k$ vector images, with at most $q^{km}$ possibilities. Dividing the orbit bound by this number bounds the class size from below. Restriction to $D$ and projection modulo center lose only a factor $q^{O(1)}$. The resulting exponent $km-O(k^2)-O(m)$ exceeds $12m$ for our choices of $k,m$. Thus every lift of a member of $A(S)$ differs from a nonzero scalar by rank at most $2k$. Divide both lifts by their respective scalars. Their commutator is unchanged, and subadditivity of rank distance from the identity under products bounds its rank distance by $8k$. $\square$
