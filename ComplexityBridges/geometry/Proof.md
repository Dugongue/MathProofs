# Rank two, constrained inverses and persistence

## 1. Results and status

**Theorem.** Each of the following problems is complete for $\exists\mathbb R$ under polynomial many-one reductions.

1. Given two square patterns of zeros and independent free entries, can they be filled over the reals to be inverses?
2. Given two direct sums of staircase persistence modules over the reals with finitely many rational corners in two parameters, are they 1-interleaved? Hardness holds with interleaving distance promised to be 1 or 3.
3. Can a partially specified matrix with observations from $\{0,1\}$ be completed to real rank at most two? Hardness holds even with at most four observations per row and column. It holds with the same reduction if one requires a nonnegative completion or a nonnegative factorization of inner dimension two. It also holds for ordinary symmetric, positive semidefinite or nonnegative Gram rank-two completions with only bipartite cross entries observed and no diagonal entries observed.

Problem 1 is [Schaefer, Cardinal and Miltzow, A-Open7](https://arxiv.org/pdf/2407.18006#page=84). The proposed solution uses a reduction from **binary partial matrix completion**, including a way of coherently normalizing all the observed ones using only zero patterns. The equivalence with generalized constrained invertibility and the staircase reduction in Problem 2 are due to [Bjerkevik, Botnan and Kerber, Lemma 2 and Theorems 2 and 5](https://doi.org/10.1007/s10208-019-09442-y). We supply direct constructions to check field dependence. Their finite-field NP-completeness result does not give the real lower bound by changing fields.

For Problem 3 compare [A16 and A17 of the compendium](https://arxiv.org/pdf/2407.18006#page=44), [Shitov, Theorem 3.3](https://www.rxiv.org/pdf/2107.0049v2.pdf) on rank three, and [Chawin and Haviv's survey of earlier hardness results](https://doi.org/10.4230/LIPIcs.MFCS.2025.37). Rank three already yields hardness for approximation factors below $4/3$ and for fixed target four by padding. The point here is the threshold **two** together with the restrictions above. We make no separate claim for the broader questions already covered by prior work.

## 2. A binary rank-two arithmetic construction

Let $F$ be an infinite field. Reduce solvability of systems of polynomial equations over its prime subring to partial rank-two completion. The mapping is uniform in the field. Over the reals every solution has a lift with nonnegative factors. The reduction also reflects solvability over extensions, even allowing factors of either sign.

Recall that real polynomial feasibility is complete for $\exists\mathbb R$ ([compendium, A1](https://arxiv.org/abs/2407.18006)). Inequalities can be replaced by squares, disequalities by inverse variables, and disjunctions by Boolean selectors for active subformulas. Integer constants and powers take a polynomial number of addition and multiplication gates by binary expansion. Use registers with operations addition and multiplication, constants zero and one, and equality. Signed expressions can use an extra register satisfying $x+y=0$.

**Nonzero registers.** Write each register $x=p_x-n_x$ using two nonzero registers. For addition impose
$$
 p_x+p_y+n_z=n_x+n_y+p_z ,
$$
and for multiplication impose
$$
 p_xp_y+n_xn_y+n_z=p_xn_y+n_xp_y+p_z .
$$
Use the same expansion for constants and equalities. On each side of each equation begin the sum with the same fresh nonzero offset. This permits every intermediate sum to be nonzero, by avoiding finitely many forbidden values for the offset. The initial differences can likewise avoid zero components. Over the reals choose positive components and positive offsets. Thus it suffices to realize ordinary gates on nonzero register values, with a lift for every positive real assignment and a lift over any infinite field for any assignment of nonzero values.

**Coordinates.** Observe an identity block of size two. With this pivot any rank-at-most-two completion is uniquely described by row pairs and column pairs, obtained from their entries against the pivot. All other entries are dot products. We may pin any coordinate at zero or one. Use two sorts of nonzero registers, called first and second, one for each row coordinate. For a first register $x$ take a row $(x,0)$ and a column $(x^{-1},0)^t$ by requiring their product one. Similarly use the second axis for second registers. Other rows can now be given arbitrary prescribed registers in their corresponding slots by requiring product one against the appropriate axis columns. Columns can similarly be given reciprocal registers by using axis rows. Use fresh rows and columns for each occurrence. Only binary observations are involved. Equality of registers in the same sort is immediate by a unit product with a reciprocal.

We can therefore impose
$$
 x/y + b/c=1 \tag{1}
$$
for first registers $x,y$ and second registers $b,c$. The two sorts can be interchanged throughout.

**Multiplication within a sort.** To impose $xy=z$ require
$$
 x/H=z/D,\qquad 1/H=y/D.
$$
Each ratio equality is implemented by giving both sides the same fresh complement in the opposite sort in (1), with denominator one. The second equality forces $D=yH$ and the first gives the claim. For the converse choose $H$ avoiding $0,1,x$, or larger than $1,x$ for positive real inputs. Then the complements exist as nonzero registers, positive in the real lift. This also implements division of nonzero quantities.

**Addition within the first sort.** We first produce registers $s,r$ of the first sort and $u$ of the second with $s+u=1$ and $r=u$. Use a first register $a$ and second registers $b,c$ with
$$
 a+b=1,\qquad a^2+c=1,\qquad cu=b,\qquad s+u=1,\qquad ar=s.
$$
These use only multiplication and (1). Since all registers are nonzero, $u=1/(1+a)$, $s=a/(1+a)$ and $r=u$. To impose $x+y=z$ use first registers $w,d$ and second registers $B,E$ with
$$
 sw=y,\qquad d=wr,\qquad x/d+B=1,\qquad E=uB,\qquad z/w+E=1.
$$
Elimination gives $z=w(1-u)+x=x+y$. Conversely choose $a$ avoiding $0,1,-1$ and $y/x$, then take $w=y/s$ and $d=y/a$. This keeps $B$ and all the other registers nonzero. For positive real inputs choose $0<a<\min(1,y/x)$. All constructed registers and reciprocal coordinates are then positive. Each gate has constant size. This completes the arithmetic construction.

**Sparsity.** All vectors used in the lift are nonzero. Split any vector with $m>4$ incident observations into $m$ occurrence copies. Arrange these as leaves of a tree with internal degrees at most three. For each tree edge introduce one further copy of the vector shared by its two endpoint nodes. At each node constrain all its incident edge copies and its occurrence copy if present to be equal. There are at most three such copies at a node. Impose equality by making them all pair to one with two fresh opposite vectors $p,q$, made independent by a fresh same-side vector pairing to zero and one with $p,q$ respectively. Each copy is now forced to be the same, since it solves two independent linear equations in dimension two. This uses at most four observations on every vector. For a positive pair $(s,t)$ use $p=(1/s,0)$ and $q=(0,1/t)$ with the evident witness. On an axis use $p=(1/s,0)$ and $q=(1/s,1)$ for $(s,0)$ and interchange coordinates on the other axis. These choices also work over a field for nonzero coordinates. Thus nonnegative lifts persist. Soundness uses any width-two factorization of the split matrix, merging equal vectors before invoking the identity block. All new observations are binary.

Finally put this rectangular pattern in the cross block of a symmetric matrix with both same-side blocks free. The cross block of any rank-at-most-two completion still has rank at most two. Conversely stack the rows and transposed columns of the nonnegative lift and take their Gram matrix. This proves every assertion of Problem 3. Membership follows by existentially quantifying factors, with additional symmetry constraints for unrestricted symmetric completion. For the rectangular variants padding by an identity block with zero cross blocks gives hardness at every fixed rank $k\ge2$ (the ordinary rank lower bound suffices for soundness). A square instance can be obtained by free padding.

## 3. From binary completion to a matrix and its inverse

Here every step works over any field. Use row and column vectors of a common dimension with prescribed zero coordinates. Impose selected zero dot products, together with unit dot products forming a matching. In particular **one** coordinate of any vector can be forced nonzero by giving it a private opposite vector supported on that axis and requiring a unit product. All vectors below have at most one such requirement.

Take a binary partial matrix. Use two data coordinates, three more coordinates $a,b,h$ and one distinct coordinate $e$ for each observed one. A listed support means other coordinates must vanish.

* Row $R_i$ uses the data coordinates, $a$ and the coordinates $e$ incident with row $i$. Force $R_{ia}\ne0$. Column $C_j$ uses the data coordinates, $b$ and coordinates $e$ incident with column $j$. Force $C_{bj}\ne0$. Require $R_iC_j=0$ at **every** observation.
* Take a row $S$ on $a,h$ and column $T$ on $b,h$, requiring both coordinates of each nonzero. To implement this with the matching restriction, force the $h$ coordinate nonzero and give each an orthogonal partner supported on its two axes with $h$ coordinate also forced nonzero. Orthogonality forces the remaining coordinates nonzero. The partners always exist.
* For each one at $(i,j)$ with coordinate $e$, introduce a column $U$ on $a,h,e$ with $U_a\ne0$, and a row $V$ on $b,h,e$ with $V_b\ne0$. Impose exactly the following further zero products for this gadget,
$$
 SU=VT=VU=R_iU=VC_j=0.
$$

Write $s=S_a/S_h$ and $t=T_b/T_h$. Then
$$
 U_h=-sU_a,\quad V_h=-tV_b,\quad V_e U_e=-stU_aV_b\ne0.
$$
The last two constraints therefore force
$$
 R_{ie}C_{ej}=-R_{ia}C_{bj}/(st).
$$
Consequently the data parts of $R_i,C_j$, scaled respectively by $s/R_{ia}$ and $t/C_{bj}$, give a factorization of the required partial matrix. At an observed zero they share only the data coordinates. At an observed one they share precisely one further coordinate.

Conversely, use the given data factors and set the scales $R_{ia},C_{bj},S_a,S_h,T_b,T_h$ all to one. Use $(1,-1,1)$ for $U$ on $a,h,e$ and $(1,-1,-1)$ for $V$ on $b,h,e$, with $R_{ie}=-1$ and $C_{ej}=1$. These choices solve all equations, including in characteristic two.

**Removing the extra freedom.** Order the row and column lists so matched pairs have the same index and all unmatched objects have their own separate indices. Add dummy zero vectors on the missing sides in the original coordinates. Thus all constrained products agree with entries of an identity matrix. For each unconstrained position $(i,j)$ add a separate coordinate usable only by row $i$ and column $j$. Choose the two entries to contribute the discrepancy from the identity (one times that discrepancy). Conversely discarding all these coordinates preserves the constrained products. This gives rectangular matrices $A,B$ with only zero patterns and $AB=I_n$. Pad the inner dimension $m$ by zero coordinates if necessary to ensure $m\ge n$.

Extend $B$ by columns forming a basis of $\ker A$. The resulting square matrix is invertible since its first $n$ columns map to the standard basis under $A$. Its inverse starts with the rows of $A$. Thus leaving all newly added rows and columns unrestricted gives the desired pair of inverse patterns, and taking the initial rows and columns gives the converse. The number of extra coordinates is at most quadratic in the vector count. This also proves the needed special case of the generalized-to-ordinary conversion directly. Real membership is immediate by writing the inverse equations.

Combining §§2–3, for every infinite field this zero-pattern problem and polynomial feasibility over that field with integer coefficients are polynomially interreducible. In particular the rational version is equivalent to Hilbert's tenth problem over the rationals. This does not decide that problem.

## 4. A distance gap using scalar maps

For clarity we give a spaced-corner version of the construction of Bjerkevik, Botnan and Kerber cited in §1. Use $\mathbb R^2$ with the coordinate order. A staircase is the union of closed upper quadrants with a nonempty finite list of corners. Its module has the coefficient field at every point of the staircase, zero elsewhere and identity maps inside. Morphisms from a staircase $S$ to $T$ shifted by $\delta\ge0$ are arbitrary scalars if $S+(\delta,\delta)\subseteq T$, zero otherwise. Indeed all components agree on the common upper region by using a common upper bound. An uncovered point of the source forces the scalar to be zero by naturality. Containment permits any scalar by direct inspection.

For two sums of $n$ staircases, a $\delta$-interleaving is therefore exactly two inverse matrices of scalars with forbidden entries determined by failure of the corresponding containments. Compositions can be read at a sufficiently high common point, which determines each component morphism. This characterization gives real membership by checking corner containments and writing the matrix equations.

Give every staircase one corner
$$
 (10k,-10k)+(c_k,c_k)
$$
for each index $k$ of a common list, using offsets in $\{0,1,2,3\}$. For shifts through three, containment requires precisely that at each index the target offset minus source offset be at most the shift. Distinct indices are too far apart in one coordinate to help. Use one index with offsets zero on the first family and one on the second, and one index with the roles reversed. For each forbidden entry from the first family to the second add an index with source offset zero at its designated source, two at all other sources, target offset three at its designated target and one at all other targets. Only the designated directed difference exceeds one. For the inverse pattern use the same rule with roles reversed.

Thus below one all cross maps vanish, from one up to but excluding three exactly the prescribed patterns are available, and at three all entries are available. For nonempty families the distance is precisely one or three as claimed. No infinite-field certificate bound is assumed. The argument also gives the same equivalence over any other coefficient field.

## 5. Further consequences and limitations

**Fixed target matrix rigidity.** Over the reals, deciding whether changing at most $K$ entries of a fully specified nonnegative integer matrix can lower its rank to at most two is $\exists\mathbb R$-complete. The same holds if the resulting matrix must have a nonnegative factorization of width two. Compare [Shitov, §§4 and 9](https://www.rxiv.org/pdf/2107.0049v2.pdf) for the general rigidity reduction. Here is an explicit amplification at target two.

Replace each observed entry by a constant $t$-by-$t$ block and each of the $q$ missing entries by a block $D_{ij}=1+ij+(ij)^2$, $1\le i,j\le t$. Use $t=(5(q+1))^3$ and $K=qt^2$. The positive direction repeats the completion. Conversely any rank-at-most-two matrix agrees with $D$ on fewer than $5t^{5/3}$ entries. Every three-by-three minor of $D$ is nonzero by the Vandermonde factorization, so if the row agreement counts are $d_i$, then $\sum_i\binom{d_i}{3}\le2\binom t3$. Thus $\sum_i\max(d_i-2,0)^3\le 2t^3$, proving the bound by Hölder. A solution within budget must therefore change fewer than $t^2$ observed-block entries. Selecting one row and column uniformly per block row and block column yields fewer than one such error in expectation. Some selection gives a completion, as required. The argument for $q=0$ uses zero errors directly. This threshold result concerns rank after changes, with the error budget part of the input.

For [A-Open8, $p=0$](https://arxiv.org/pdf/2407.18006#page=85) the strict threshold is $\epsilon=K+1$. The variable-rank question in this case is already covered by the rank-three construction of [Shitov, Theorem 9.8](https://www.rxiv.org/pdf/2107.0049v2.pdf#page=22). Our threshold is two. At rank one the question with rational input belongs to NP. Guess the set of entries on which agreement is required, then view each nonzero prescribed entry as a product constraint along an edge of the bipartite observation graph. In each connected component containing an edge, assign one variable one and propagate the others by division. Check consistency on remaining edges. This normalization is valid by reciprocal scaling on opposite sides and produces polynomial bit length along a spanning tree. Every incident vertex must carry a nonzero factor. Set isolated vertices to zero and check all prescribed zeros. This also decides rank-one completion in polynomial time without a guess when the observation set is input. No conclusion about positive $p$ follows.

**Restricted Gram conditions.** [Majumdar, Problems 6.3 and 6.4](https://arxiv.org/pdf/2603.19976#page=25) ask for tractable restrictions and connections with other factorizations. The theorem gives hardness with no affine side conditions for partial nonnegative Gram data. Replacing observations by pairs of weak inequalities preserves that hardness. If all conditions involve only diagonal entries and are affine, linear feasibility with nonnegative diagonals suffices for any positive width by taking square roots on one axis. For a bounded number of involved entries only boundedly many vectors matter. Even if width is input, on $l$ involved vectors the width can be capped at $l(l+1)/2$ by conic Carathéodory on the rank-one summands. Fixed-dimensional real elimination is then polynomial time. These address the indicated examples. Fully observed symmetric nonnegative factorization is a different question. [Shitov, Theorem 10](https://vixra.org/pdf/2101.0167v1.pdf#page=6) already gives the variable-width CP-rank hardness, which also applies to a tolerance allowing zero.

The arguments above concern exact observations, arbitrary real completions and existential interleavings. They give no robustness to perturbations of the matrix entries. [Check.py](Check.py) checks elementary identities and finite instances of the reductions. None of the general complexity claims follows from those finite tests alone.
