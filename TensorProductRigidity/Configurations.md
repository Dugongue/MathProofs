# Projective configurations survive arbitrary tensor catalysts

Let $X$ be a finite spanning set of distinct points of a complex projective space with representative vectors $v_x$ in $V$. Put $P_X=\sum_x e_x\otimes e_x\otimes v_x$. Label the three parties and group corresponding legs.

**Theorem.** If $P_X^{\otimes k}\otimes C$ and $P_Y^{\otimes k}\otimes C$ are locally GL equivalent for any common nonzero three-party tensor $C$ and positive $k$, the configurations are projectively equivalent. The converse holds. For connected represented matroids, at equal format the same conclusion follows from degeneration in either direction.

## Recovering tuple counts

The [paired algebra argument](Pencils.md) uses only that distinct points have independent representatives in pairs. Consequently the intrinsic list of third-leg block spaces in $P_X\otimes C$ is
$$
(L_x\otimes W_s)_{x,s}
$$
where $L_x=\mathbb C v_x$ and $W_s$ are the nonzero third-leg block spaces of the catalyst, with repetitions retained. A change of bases preserves this list up to one common linear map and permutation.

Fix a tuple length. For each ordered projective tuple type $H$ of rank $r$ count ordered tuples of list indices, allowing repetitions, whose spaces are jointly isomorphic in their span to the lines of $H$ tensored with one common nonzero space. Type means projective equivalence respecting every position. We recover the number of ordinary ordered tuples of type $H$ in $X$ by induction on $r$.

For each contributing tuple the first lines have rank $p\le r$, because independent lines give independent subspaces of the common dimension $t$ and the total span has dimension $rt$. Contributions with $p<r$ depend only on the lower-rank tuple counts and the fixed catalyst: any projective equivalence of the first tuple transports all the tests. Only finitely many types from the two candidates occur.

For $p=r$ take basis lines of the first tuple. Their tensor spaces already span the whole tuple. Expanding another first representative in this basis and projecting to each nonzero coordinate forces its second space to be contained in the corresponding basis second space, hence equal by dimension. Thus the second spaces are constant on components of the represented matroid. Concretely connect each nonbasis position to all basis positions in its expansion. These are the components since each such fundamental circuit lies in one component and the resulting groups span a direct sum.

On each component the tuple is therefore its first lines tensored with a common space of dimension $t$. Such an amplification determines the original projective type. Indeed, in basis coordinates an isomorphism acts by invertible matrices $A_i$ on the basis spaces. For another position with coefficient lists $a_i,b_i$ in the two configurations one has $a_i A_i=b_i B$ for one invertible matrix $B$ for that position. Choose a common linear functional on matrices nonzero on all these finitely many invertibles. Applying it gives scalar basis changes and scalar representative changes, as required.

The rank-$r$ contribution is consequently the desired count times a positive number depending only on $H,C$. More explicitly, sum over common dimensions $t$ the product over components $J$ of
$$
\sum_{W \mid \dim W=t} m_W^{|J|},
$$
where $m_W$ is the multiplicity of the distinct space $W$. A constant second index always works. This completes the induction, including rank one. A tuple enumerating the full set recovers $X$.

For powers first cancel the catalyst for the two product configurations. To take roots use the same induction on tuple rank. Each factor tuple has rank at most $r$. If a factor has rank $r$ it has type $H$ by the preceding argument with the other factors grouped as second lines. Thus the product count is a polynomial in the unknown count of $H$, with nonnegative coefficients determined by lower ranks and $H$. This polynomial is strictly increasing on nonnegative counts: for $r>1$ take one factor of type $H$ and all others constant, and at rank one use the $k$th power. A configuration has equally many points as the other by format. This proves recovery.

For connected matroids every endomorphism preserving the individual lines is scalar, by using basis coordinates and the same component graph. The product configuration stays connected since each coordinate fiber is connected and the grid is connected through such fibers. In the stabilizer proof of [the pencil theorem](Pencils.md), the operator on the third leg preserves each $L_x\otimes D$ with $D$ the concise catalyst support. In matrix coordinates on $D$ its entries on $V$ each preserve every line, so it is identity tensored with a common operator. The other two legs are block diagonal by the same mismatch argument. Thus orbit dimensions agree at equal format and strict degeneration is impossible.

## Factorization for uniform configurations

For products of configurations of rank $d_i\ge2$ with more than $d_i$ points and every $d_i$ independent, the multiset of individual projective types is determined even with common catalysts and equal powers. All these configurations are connected.

Indeed let $d$ be the least factor rank. In any circuit of product points, a varying coordinate has dependent distinct labels there. Otherwise projection by a dual coordinate would isolate a proper subrelation. Hence every circuit has at least $d+1$ points. This size occurs in a minimum-rank fiber. At equality every varying coordinate has $d+1$ distinct labels forming a circuit of rank $d$. The rank-equality argument above forces all other coordinates constant on that circuit. Thus the shortest circuits are precisely those inside minimum-rank coordinate fibers.

Any ordered uniform rank-$d$ test of size at least $d+1$ lies in one such fiber by overlapping circuits sharing at least two points. Its count divided by total configuration size is the sum of the individual test counts divided by individual factor sizes over the minimum-rank factors. Descending by size recovers their types and multiplicities exactly as for pencils. Cancel the recovered factors by the theorem and repeat. This is uniqueness within the stated class of factors.
