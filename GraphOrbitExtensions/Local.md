# Simultaneous string transport with a solvable normal subgroup

Let $\widehat\Gamma_t$ consist of groups all of whose composition factors embed in $S_t$, cyclic factors included. Write $F(B)$ for the largest nilpotent normal subgroup of $B$. Use right actions. We extend string transport by adapting the common translation argument of [Xuda Ye, Chapters 18 and 20](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Our separation and offset arguments below use the difference spaces in Chapter 20. We specify where the larger groups enter.

**Theorem 1.** Let $U$ act faithfully on a finite set $\Omega$, and let $K\trianglelefteq U$ be solvable, with both groups given by generators. Assume $U/K\in\widehat\Gamma_t$ for $t\ge5$. Put
$$
             M=\max_{\Delta\in\Omega/K}
                  [K^\Delta:F(K^\Delta)]
$$
using $1$ for the empty domain. For two strings on $\Omega$, find all maps carrying one to the other in a coset of $U$, as a representative and source stabilizer generators or the empty answer. With $L$ the explicit input length, the time bound is
$$
                        2^{O(\log^2(t+2))}(L+M)^{O(1)} .
$$
The same result holds for strings on tuples of any fixed length, with constants depending on that length. Neither $[K:F(K)]$ nor the order of an individual orbit action is required to be small.

For tuples of length $k$ adjoin their domain to the original points for faithfulness, marking the sorts and assigning a constant string on the old points. On an orbit of tuples from point orbits $\Delta_1,\ldots,\Delta_k$, the common preimage in $K$ of the local Fitting subgroups is normal of index at most $M^k$ and induces a nilpotent group there. Thus the new parameter is at most $M^k$. We prove the string assertion.

## 1. Ingredients and the local index

We use the following preprint results of [Ye](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf) on an acting group in $\widehat\Gamma_t$ given as a permutation quotient.

* Chapters 4–5 and 22 give full table transport. Each row has a type and a right coset of a subgroup specified by the type. The action moves the row and multiplies its coset on the right.
* Chapters 17 and 22 give full affine point transport over a prime field, counting the prime at value. The bound used here requires a polynomial permutation source for the **linear** module. This means it comes from conjugation on an elementary abelian section in a permutation group, allowing restriction, passage to acting images and module subquotients. We exhibit the source below.

These bounds are $2^{O(\log^2(t+2))}$ times a polynomial in the input and source sizes. A canonical image with its full transporter yields pairwise transport by comparing images. For permutation groups we use [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf), and for intersections with one solvable side use [Luks and Miyazaki, Theorem 3.7](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=10), including coset transport. We use finite-field module algorithms as in Ye, Chapters 6 and 20, to find an invariant proper subspace or establish simplicity. All group computations on quotients keep the original permutation covers.

**Small-index lemma.** If a permutation quotient $J$ has a given solvable normal subgroup $D$ of order at most $M$, with $J/D\in\widehat\Gamma_t$, one can find a subgroup $J_0\in\widehat\Gamma_t$ of index at most $M$ and its cosets in polynomial time in the cover size and $M$.

Indeed for any prime $p>t$ a Sylow $p$-subgroup of $D$ is Sylow in $J$. If it is not normal, replace $J$ by its normalizer and $D$ by the intersection with that normalizer. Sylow conjugacy in $D$ shows that the new group still surjects onto the original quotient. Compute the normalizer by orbit traversal of the subgroup under conjugation, with at most $|D|$ images, since all conjugates are already obtained in $D$. This decreases $|D|$ strictly. Once all large Sylow subgroups are normal, split them off one at a time. Each has a complement by Schur–Zassenhaus. Compute this by the linear equations in [Coprime, Section 1](../GraphOrbitLifting/Coprime.md), applied on the quotient. On the permutation cover of the current group solve the crossed homomorphism equations using a polynomial presentation of that cover. Give the denominator zero values, and prescribe the quotient coordinates on the lifted elementary abelian layer. This makes the solution descend and gives generators of the preimage of the complement by the same adjusted-generator formula. Other normal large Sylow subgroups remain normal in that complement since they commute with the removed Sylow subgroup and are the unique Sylow subgroups at their primes. Every replacement still surjects modulo the initial $D$. At termination the remaining kernel is solvable with prime divisors at most $t$, proving the lemma by extension closure. List the cosets by traversal.

For each original $K$-orbit $\Delta$ let
$$
            F_\Delta=\{k\in K:k^\Delta\in F(K^\Delta)\}.
$$
These subgroups of $K$ are permuted under conjugation by $U$. Their intersection $N$ is nilpotent since it embeds in a product of nilpotent groups. They can be computed by normal $p$-subgroup algorithms and permutation preimages. The lemma applied to $U_\Delta/F_\Delta$ gives a subgroup of index at most $M$ whose quotient by $F_\Delta$ is in $\widehat\Gamma_t$. Here $U_\Delta$ denotes a set stabilizer, computed on the set of $K$-orbits. On $\Delta$ the action of $F_\Delta$ is nilpotent. Thus the [nilpotent-kernel string theorem](../GraphOrbitLifting/Coprime.md) applies to this subgroup on $\Delta$ by passing to the induced image. Testing all its cosets gives the full local transporter in $U_\Delta$. A nonempty union known to be a transporter is recovered using one representative, the source stabilizers of the constituent cosets and the differences of their representatives.

## 2. Tables and one strict reduction

For each string take one row per $K$-orbit with content the restriction of the string, including the name of the domain of that restriction. To encode a pair of tables it suffices to find the full transporter between each pair of named contents in their union, including self-comparisons. Indeed group the contents by equivalence under transport, choose a reference of each type and store all maps from that reference to each occurrence as a right coset of the reference stabilizer. This encoding is equivariant for right multiplication and detects equality. For the initial contents move the specified orbit to its proposed image first, then use Section 1 on the stabilizer. This works also when the two orbits cannot be matched, by giving the empty answer.

Start with the whole allowed coset, pulling back the target through its representative. Write $B\le U$ for the current group and $C=B\cap K$. The latter is computable by solvable intersection. Row names are fixed by $C$. On restricting to $B$ at the start of a new search, rebuild the records by the same local procedure with $B$ and the original rows. Indeed $B_\Delta/(B\cap F_\Delta)$ has normal subgroup $C/(B\cap F_\Delta)$ of order at most $M$ with quotient in $\widehat\Gamma_t$. The subgroup $B\cap F_\Delta$ acts nilpotently on $\Delta$.

A search either rejects, finishes with all current maps valid, or returns a coset of a **proper** subgroup containing all remaining solutions. Restart on the original strings after each strict reduction. The following descent within one search has only one child per step.

Maintain $R\trianglelefteq B$, $R\le C$. A current table in $B/R$ is a necessary equivariant feature of the original table. Initially $R=1$. Its row names are acted on through $B/C$ and can be either the original names or a new copy of that set. Denote the two feature tables by $X,Y$. If $X$ is fixed by every generator, reject if $X\ne Y$. Equality finishes the search at the original root. We descend only on a moving feature, so this fixed case is not needed lower down. If $R=C$, the table theorem in $B/C$ gives the full feature transporter, which is empty or proper for a moving feature. Lift the answer.

Otherwise choose a minimal nontrivial normal subgroup $S=E/R$ of $B/R$ contained in $C/R$. It is elementary abelian by solvability. Project each row content onto its $S$-orbit. For a record with subgroup $D$ this replaces $D$ by $DS$, retaining the type, and allows descent to $B/E$. If the projected table moves, descend on it and return its restriction. If it is fixed, test equality with the projection of $Y$ and reject a mismatch.

Now $X,Y$ have the same rowwise $S$-orbits, invariant as a family under $B$. Choose $X_i$ as origin in row $i$. The row coordinates and their common translation quotient are
$$
 T=\bigoplus_{i\in I} S/J_i,\qquad
 J_i=\operatorname{Stab}_S(X_i),\qquad
 W=T/\delta(S),\qquad \delta(s)=(s+J_i)_i .
$$
Each row value is written as $X_i^{s_i}$, uniquely specifying $s_i+J_i$. Coordinates are found by intersecting the required record coset with $S$, using the solvable preimage $E$ in the cover. The action from $i$ to $i^g$ is conjugation of $s_i$ followed by adding the displacement of the chosen origin, so gives a known affine action. Its action on $W$ factors through $B/E$. The two points in $W$ coincide exactly when a common translation suffices.

If the point of $X$ in $W$ is fixed, any mismatch rejects. Otherwise, in the case of equality, the full orbit of $X$ under $B$ equals its orbit under $E$. Find a map to $Y$ by the common translation equations. To generate the stabilizer, correct each generator of $B$ on the right by a common translation returning its image of $X$ to $X$, and include the kernel of the translation map in $E$. These generate by surjection to $B/E$. The stabilizer is proper since $X$ moves.

If the point moves, pass to a moving affine point on a simple linear subquotient $V$ of $W$. At a nonzero proper invariant subspace, first test movement modulo the subspace. If there is movement continue in the quotient. If the quotient point is fixed, reject unequal quotient points and otherwise translate the common fiber to the subspace, continuing with the induced affine action. Dimension drops and all desired maps remain possible.

The linear part on $V$ has a polynomial permutation source. On $I\times\Omega$ take independent copies of $E$ and the simultaneous action of $B$ on rows and points. In the group generated by these permutations the section $E^I/R^I$ has the required row permutation and conjugation action. Take its indicated module subquotients. This source remains valid after restriction and passage to acting images. All primes used are at most the faithful degree.

## 3. Reading the simple quotient locally

Write $v$ for the moving source point, with action $z^g=z\rho(g)+c(g)$ for $g\in B$, trivial on $E$. Let $D=\rho(C)$ and $Z=C\cap\ker\rho$. To compute $Z$ use a kernel algorithm as in [Kantor and Luks, P9(iii)](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=4) or the following stabilizer calculation.

Specifically apply [Ye, Chapter 7, solvable actions](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf) to the linear action of the solvable permutation group $C$ on a tuple of basis vectors, viewed as one point in a direct sum. Its stabilizer is $Z$. If $c(Z)\ne0$, this translation image is the full space $V$ by normality and simplicity. Solve for a translation carrying the source to the target, correct every generator of $B$ by a translation, and include the kernel in $Z$, exactly as for the common translation above. The translation action of $Z$ is an additive homomorphism, so images and lifts are linear algebra and its kernel can be computed using disjoint cycles for the additive coordinates. This gives a strict restriction.

Now $c(Z)=0$, so the cocycle on $C$ descends to $D$. If $D=1$ the whole affine action factors through $B/C$. Use Ye's affine theorem with the displayed source and return the corresponding strict restriction. Suppose $D\ne1$.

For the original orbit names $\Delta$ put
$$
    P_\Delta=B\cap F_\Delta,\qquad
    D_\Delta=\rho(P_\Delta),\qquad
    V_\Delta=V/[V,D_\Delta] .
$$
Here $[V,H]$ is spanned by $v(h-1)$ over $v\in V$ and $h\in H$, computable with generators. The $P_\Delta$ are normal in $C$ and permuted under $B$.

**Separation.** The maps $V\to V_\Delta$ jointly separate vectors. Order the names $\Delta_1,\ldots,\Delta_h$ arbitrarily. Filter $E$ by $E_0=E$ and $E_j$ the kernel on the first $j$ original orbits. These are normal in $C$, and $E_h=1$. At step $j$, repeated commutation of $E_{j-1}$ with $P_{\Delta_j}$ lands in $E_j$. Indeed on $\Delta_j$ the first commutator lies in $F(K^{\Delta_j})$ by normality, and subsequent commutators go down its lower central series until they act trivially there. They already fix all earlier orbits.

Refine each step by inserting these commutator subgroups multiplied by $E_j$. This gives a filtration with every factor centralized by the corresponding $P_{\Delta_j}$. Pass to the images in $S$, then to their powers with row set $I$. Since $C$ fixes the rows, the same centralizations hold. Intersect the filtration with the numerator of the module subquotient $V$ and project modulo its denominator. This is a filtration from $V$ to zero by $C$-submodules. At the first strict drop, some $[V,D_\Delta]$ lies in a proper subspace. The intersection of all the difference spaces is $B$-invariant and therefore zero by simplicity. This proves separation. Repeated commutation is the extra step that allows local Fitting subgroups in place of pointwise kernels.

**Offsets.** For $z\in D_\Delta$ its cocycle offset lies in $[V,D_\Delta]$. To prove this, take any minimal nontrivial normal subgroup $A$ of $D$. If contained in $D_\Delta$, it fixes $V_\Delta$. Otherwise $A$ commutes with $D_\Delta$, and for $a\in A$ comparison of offsets at $za$ and $az$ gives
$$
                     c_D(z)(a-1)=c_D(a)(z-1)\in[V,D_\Delta],
$$
where $c_D$ is the descended cocycle. Thus the offset projects to a vector fixed by the socle of $D$. This socle is nontrivial and normal in $\rho(B)$. The restriction of $V$ to it is semisimple, since the translates of any simple submodule span $V$ by simplicity under $B$. It has no trivial constituent, since its fixed subspace is $B$-invariant and the matrix image acts faithfully. The quotient $V_\Delta$ therefore has no fixed vectors under the socle, proving the claim.

**Returning to a table.** Project the moving point and its target simultaneously onto all $V_\Delta$. The affine action carries these projections from each $\Delta$ to its image and the tuple moves by separation. The local action of $B_\Delta$ factors through $B_\Delta/P_\Delta$ by the offset calculation. The linear permutation source above still suffices, by restriction and quotient. To compare any two named coordinates first move the names together, then apply the small-index lemma to $B_\Delta/P_\Delta$ with normal subgroup $C/P_\Delta$ of order at most $M$. On each coset of the resulting subgroup apply Ye's affine theorem. Pull the complete answers back to the cover and combine them. This gives every pairwise transporter required by the encoding in Section 2.

The action on this new table factors through $B/E$ since the affine action already did and $E$ fixes the names. Encode in that quotient, descend once on the moving table and return the resulting restriction.

## 4. Termination and use for comparison

Every descent increases $R$ strictly, every restart decreases $B$ strictly, and a search never has two recursive children. Both depths are bounded by $1+\log_2|U|$. Each current table has at most $|\Omega|$ rows, recorded by subgroups on the original cover and one representative per record. Types can be renumbered jointly on the two inputs. Coordinate spaces have dimension at most $|\Omega|\log_2 |U|$ before taking subquotients. Presentations, generator lists, records and matrices can thus be kept polynomial in the original input length. The local enumeration cost is polynomial in $M$, and all calls using the exponential parameter factor are to the cited routines or the nilpotent string theorem on polynomial-size inputs. There is no multiplication of this factor across descents. Rejection is sound because all tests are necessary. A proper restriction keeps every solution, and finishing at the root checks the entire original string. This proves Theorem 1. $\square$

**Corollary 2.** In [Coprime, Corollary 4](../GraphOrbitLifting/Coprime.md), replace the requirement on leaves by solvable internal automorphism groups satisfying the fixed orbit-color hypothesis of [Pairs, Theorem 9](../GraphOrbitLifting/Pairs.md) in arity $3b$, with $M$ bounded by a fixed polynomial in the size of the whole graph on each leaf. Recognition of the resulting class and both in-domain comparison predicates are in ordinary $\mathsf{UP}$. Here $t$ for the tree satisfies $\log^2(t+2)=O(\log(n+2))$.

Indeed recover and compare every leaf by Pairs and check the index bound on all internal orbits. These are unambiguous tests and deterministic checks on the recovered groups. Match the tree using leaf comparison types and include all independent leaf automorphisms as in the cited corollary. The normal kernel on leaves is their direct product, with exactly the stated local indices, and the quotient is in $\widehat\Gamma_t$ by the child multiplicity condition. Apply Theorem 1 on ordered pairs to impose all cross edges. This calculation is deterministic after the unique transcripts. Each full comparison respects the tree by hypothesis. No solvability condition on the resulting graph group or restriction on cross edges is needed.
