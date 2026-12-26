# A hierarchy of exact deletion distances for projective relations

In each of $d\ge2$ parts take the points of $\operatorname{PG}(s-1,q)$ over a fixed finite field. Put
$$
 N=\frac{q^s-1}{q-1},\qquad H=\frac{q^{s-1}-1}{q-1},
 \qquad Q=q^{s-2},\qquad M=HN^{d-1}.
$$
A relation is admissible if every one-variable fiber is contained in a hyperplane. Maximum relations have size $M$, equivalently every fiber is a hyperplane. Let
$$
 D=M-|W|,\qquad
 \tau(W)=\min_R |W\setminus R|,
$$
where $R$ ranges over maximum relations. Thus $\tau$ counts the least number of deletions needed before the relation can be completed to a maximum one.

**Theorem 1.** For fixed $d,q$ there are $c,\eta>0$ such that for all sufficiently large $s$ and every integer $t\ge1$ with $t^{2d-2}\le cQ$, the exact largest admissible size at deletion distance $t^d$ is
$$
 \boxed{M-dQ t^{d-1}+t^d}.
$$
The same largest size holds over the entire range $t^d\le\tau(W)\le\eta N^d$. Every equality case in this range has distance exactly $t^d$ and has the following description.

- Take a maximum relation $R$ and a disjoint box $B=\prod_i B_i$ with $|B_i|=t$ and each $B_i$ nonspanning.
- In each of the $d t^{d-1}$ coordinate fibers meeting $B$, intersect the old hyperplane with any hyperplane containing the corresponding $B_i$.
- Add the entire box $B$.

This extends the one-tuple obstruction in [the sharp completion gap](../ProjectiveCompletionGap/README.md) to growing prescribed distances. We also obtain a dichotomy which explains the upper cutoff in the second assertion.

A twisted multilinear form $T$ is additive in each variable, linear in the first and semilinear with a fixed field automorphism in each other variable. Write $Z(T)$ for the relation of projective zeros. Call a coordinate fiber singular if the contraction of $T$ along that variable vanishes identically. Say $T$ is nonsingular if there are no such fibers on projective inputs.

**Theorem 2.** For constants $c_0,\eta_0,C>0$ and sufficiently large $s$, every admissible $W$ with $D\le c_0 Q^2$ has a unique twisted form up to nonzero scalar within a fixed small positive fraction of all tuples in zero-relation distance. This form satisfies
$$
 |W\mathbin{\triangle}Z(T)|\le CD .
$$
The total number of singular fibers and nonsingular fibers containing a tuple of $W\setminus Z(T)$ is at most $CD/Q$. Moreover
$$
 |W\setminus Z(T)|\le C(D/Q)^{d/(d-1)} .
$$
If $T$ is nonsingular then $Z(T)$ is the unique closest maximum and $\tau(W)=|W\setminus Z(T)|$. If $T$ has a singular fiber then $\tau(W)\ge\eta_0 N^d$.

The last case is conditional on the tensor obtained. We make no general existence claim for singular tensors at all these deficits. The distance in Theorem 2 uses the actual finite deficit. In particular it is zero at a maximum, where the density deficit below $1/q$ is still positive.

## 1. Starting tensor and a small set of exceptional indices

Use [global projective tensor rigidity, Theorem 1](../GlobalProjectiveTensor/README.md). It gives a twisted form $T$ with
$$
 \frac{|W\mathbin{\triangle}Z(T)|}{N^d}
 \le C_1\left(\frac1{qN}+\frac{D}{N^d}\right), \tag{1}
$$
since the quantity in parentheses is the deficit below density $1/q$. For sufficiently small deficit any twisted form with zero relation within a fixed positive fraction of $W$ is proportional to $T$. We use the same rigidity in lower arity on large slices. Here and below choose $c_0$ sufficiently small in terms of $d,q$, then take $s$ sufficiently large. In particular (1) is within the uniqueness range.

In direction $i$ call a fiber exceptional if it is singular for $T$ or if it contains an entry of $W\setminus Z(T)$. Each singular fiber loses at least $N-H=qQ$ entries of $Z(T)$. Each other exceptional fiber loses at least $Q$, because a containing hyperplane for $W$ differs from the old hyperplane and two distinct hyperplanes meet in $H-Q$ points.

**Lemma 3.** For any fixed sufficiently small $\alpha>0$ one can take $c_0$ sufficiently small and $s$ sufficiently large so that there are sets $B_i'\subseteq X_i$ of size at most $\alpha Q$ with the following property. Every exceptional fiber in direction $i$ has all its fixed coordinates in the corresponding $B_j'$, $j\ne i$.

*Proof.* For $d=2$, in either direction the exceptional fiber count is at most $|W\mathbin{\triangle}Z(T)|/Q=O_q(1+D/Q)$ by (1). Mark their opposite indices. This gives the result.

Suppose $d\ge3$. Fix one part and consider the slices obtained by fixing its point. The deficits of these $(d-1)$-part relations from $HN^{d-2}$ sum to $D$. Therefore at most
$$
 \frac{D}{(d-1)Q-1}
$$
slices have deficit at least $(d-1)Q-1$. By [the sharp completion theorem](../ProjectiveCompletionGap/README.md) every remaining slice lies in a maximum relation $R$ of that arity and misses at most $(d-1)Q$ of its entries.

For a small fixed $\lambda>0$ exclude also all slices on which the zero relation of the contraction of $T$ differs from the slice of $W$ on more than $\lambda N^{d-1}$ tuples. By (1) there are at most
$$
 \frac{C_1}{\lambda}\bigl(1/q+D/N^{d-1}\bigr)=O_{q,d,\lambda}(1)
$$
such slices, since $d\ge3$. The union of the exclusions in this part has size at most $\alpha Q$ for the indicated parameters. Take it as $B_i'$ for that part.

On a remaining slice the contraction of $T$ has zero relation within $\lambda+O_d(Q/N^{d-1})$ in normalized distance of $R$. Normalize its first remaining twist by a field automorphism of the output, leaving its zero relation unchanged. The maximum $R$ is itself the zero relation of a nonsingular twisted form by [exact projective fibers, Theorem 2](../ExactProjectiveFibers/README.md). By the fixed-neighborhood uniqueness of global tensor rigidity in arity $d-1$, choosing $\lambda$ sufficiently small gives exact agreement with $R$. The identically zero contraction is excluded by the same distance bound, since its zero relation would be full.

Thus on every remaining slice $W$ is contained in $Z(T)$ and all free one-variable contractions are nonsingular. An exceptional fiber cannot belong to such a slice. Repeating the argument for every part proves the assertion. $\square$


## 2. Accounting outside the exceptional product

Let $a$ be the number of singular fibers in a given direction. It is independent of the direction because counting $Z(T)$ by any direction gives $M+qQa$. Let $u_i$ count the other exceptional fibers in direction $i$, put $u=\sum_i u_i$ and let
$$
 E=W\setminus Z(T),\qquad e=|E| .
$$
Write $B'=\prod_i B_i'$ as in Lemma 3 and $b=\max_i |B_i'|$. Every entry of $E$ belongs to a nonsingular exceptional fiber in each direction, hence lies in $B'$ because $d\ge2$. In particular $e\le b u$. Two exceptional fibers in distinct directions can meet only in $B'$. Thus counting losses **outside** $B'$ gives
$$
 \begin{aligned}
 D&=|Z(T)\setminus W|-e-qQa\\
  &\ge d(qQ-b)a+(Q-b)u-e-qQa\\
  &\ge\bigl((d-1)qQ-db\bigr)a+(Q-2b)u .
 \end{aligned}
$$
Take $\alpha$ small enough that both coefficients are at least $Q/2$. It follows that $a+u\le2D/Q$, and $|W\mathbin{\triangle}Z(T)|=D+qQa+2e=O_{d,q}(D)$.

For sharper control of $e$, the projection of $E$ omitting coordinate $i$ has cardinality $u_i$. The finite Loomis–Whitney inequality gives
$$
 d e^{(d-1)/d}\le d\Bigl(\prod_i u_i\Bigr)^{1/d}\le u. \tag{2}
$$
We include the equality detail. For nonempty $E$ let $X$ be uniform on $E$ and use Shannon entropy $\mathcal H$ with natural logarithms. By the chain rule and monotonicity under conditioning,
$$
 \sum_i\log u_i\ \ge\ \sum_i\mathcal H(X_{-i})
 \ \ge\ (d-1)\mathcal H(X)=(d-1)\log e .
$$
In any ordering, each conditional entropy term in the full chain appears $d-1$ times with at most its original conditioning. Equality implies equality of all these comparisons for every ordering. Fix a variable and any subset of the others as its predecessors. Removing any one predecessor then leaves its conditional entropy unchanged. Iterating removes all predecessors, so the joint entropy is the sum of the individual entropies. The variables are independent and their joint support is a product. Equality in both steps of (2) also forces equal projection sizes, hence equal side sizes.

Combining (2) with the bound on $u$ gives the asserted estimate for $e$. Every maximum relation $R$ satisfies
$$
 |W\mathbin{\triangle}R|=D+2|W\setminus R|.
$$
By the fixed-neighborhood uniqueness in Section 1, there is a constant $\eta_0>0$ such that if $|W\setminus R|<\eta_0 N^d$ then $R=Z(T)$. Indeed make $c_0$ smaller if necessary so that $D/N^d+2\eta_0$ is inside the uniqueness radius, and use the exact form description of $R$. If $T$ is singular this is impossible. If it is nonsingular then $Z(T)$ is maximum, and the bound for $e$ puts this maximum strictly inside the indicated distance for small enough $c_0$. These estimates prove Theorem 2. $\square$

## 3. The exact hierarchy

Choose $0<\eta<\eta_0$. Suppose
$$
 D\le dQ t^{d-1}-t^d,\qquad
 t^d\le\tau(W)\le\eta N^d,\qquad t^{2d-2}\le c Q .
$$
All constants below are uniform in this range. For large $s$ the first bound gives $D\le c_0 Q^2$. Therefore Theorem 2 gives a nonsingular $T$, $R=Z(T)$ the closest maximum, and $e=\tau(W)$. Write $p=t^{d-1}$. We have
$$
 dp\le d e^{(d-1)/d}\le u\le2dp .
$$
Each of these $u$ exceptional fibers loses at least $Q$ entries of $R$. Counting overlaps of losses by pairs of fibers, which intersect in at most one point, gives
$$
 D\ge Q u-\binom u2-e.
$$
Since $e\le (u/d)^{d/(d-1)}$ and $d/(d-1)\le2$, the two subtracted terms together are at most $C_d p^2$. Choose $c$ so small that $C_d p^2<Q$. If $u\ge dp+1$ the last display then contradicts the assumed deficit. Thus $u=dp$, $e=t^d$ and both inequalities in (2) are equalities. Hence $E$ is a product $B$ with each side of size $t$. The sides are nonspanning by admissibility of $W$.

Every exceptional fiber is indexed by the corresponding projection of $B$. Any two such fibers of different directions that meet do so inside $B$, which is disjoint from $R$. Thus there is **no** overlap of losses from $R$ on these fibers. We obtain $D\ge dQp-t^d$ with equality forced. Each exceptional fiber loses exactly $Q$ old entries and there are no other losses. Its containing hyperplane includes $B_i$, and intersection with the old hyperplane has exactly $H-Q$ entries. Therefore all those intersection entries remain. This proves the necessary equality description.

Conversely perform the stated operation on any maximum and any such disjoint box. The resulting relation is admissible, since outside the indicated fibers entries are only removed, and within each one the retained and added entries all belong to the prescribed new hyperplane. Losses cannot overlap for the reason above, so its deficit is $dQp-t^d$. The original maximum is within deletion distance $t^d$. No other maximum can be this close, by the fixed-neighborhood uniqueness used in Section 2 applied to this relation. Indeed $(D+2t^d)/N^d\to0$ uniformly under $t^{2d-2}\le cQ$. Thus the distance is exactly $t^d$.


## 4. Disjoint boxes throughout the claimed range

Use $K=\mathbb F_{q^s}$ in a polynomial basis $1,\theta,\ldots,\theta^{s-1}$ from an irreducible polynomial of degree $s$. Let $\lambda:K\to\mathbb F_q$ extract the constant coefficient in this basis and let $R$ be the zero relation of
$$
 \lambda(v_1\cdots v_d).
$$
This is maximum by invertibility of multiplication by nonzero elements. Put $l=\lfloor(s-1)/d\rfloor$. In each part take representatives of the form
$$
 1+a_1\theta+\cdots+a_l\theta^l,\qquad a_i\in\mathbb F_q .
$$
They determine $q^l$ distinct projective points, all in a proper subspace for large $s$. Every product of $d$ representatives has degree at most $dl<s$ before reduction, hence constant coefficient one. The entire box is disjoint from $R$.

For $d=2$, $q^l\ge Q^{1/2}$, and for $d>2$ the strict inequality $1/d>1/(2d-2)$ gives $q^l\ge Q^{1/(2d-2)}$ for large $s$. Taking $c\le1$ therefore permits $t$ arbitrary points from this set in each part throughout the required range. This completes Theorem 1. $\square$
