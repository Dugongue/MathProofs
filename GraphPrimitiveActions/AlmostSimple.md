# Detecting a change of simple socle

**Lemma.** Given a primitive almost simple permutation group $A$ with socle $T$ on $n$ points, one can deterministically list in polynomial time nonabelian simple permutation groups $U$ properly containing $T$ with the following guarantee. For **every** primitive almost simple $B\ge A$ with socle $S>T$, some listed group satisfies
$$
                         T<U\le S.
$$
The input does not include $B$. The output need not contain every $S$. This lemma also applies at prime-power degrees.

## 1. The first change

If $S$ is the natural alternating group, simply include that group when larger than $T$. In any other case $B$ misses the natural alternating group (handle bounded degrees directly). Every intermediate group is primitive. By [Aschbacher, Proposition 1](https://doi.org/10.1017/S1446788708000785), each is almost simple, since the prime-degree affine exception is solvable. Their socles are nested by perfectness and solvability of outer automorphism groups. In a saturated chain take the first step $H<K$ at which the socle changes. Rename the new socle $S_0$. Thus
$$
 T=\operatorname{soc} H < S_0=\operatorname{soc} K\le S,\qquad
 K=H K_x,
$$
where $x$ is any point. Both factors are maximal in $K$, neither contains $S_0$, and $T$ itself is transitive by primitivity. Also
$$
      (H\cap S_0)^{(\infty)}=T,
$$
where the superscript denotes the terminal derived subgroup. This follows since the intersection contains $T$ and $H/T$ is solvable.

We need two lists in a common abstract model of $S_0$.

1. Degree $n$ actions of $S_0$, including the action on cosets of $K_x\cap S_0$.
2. Subgroups $T_0$ in the model, covering the image of $T$.

Covering each list up to automorphisms of the model suffices. Fix the identification that realizes the first action. Apply all outer representatives to the second list. The remaining discrepancy is conjugation by an element of $S_0$, which acts on the model points and preserves the model group by conjugation. Thus some identification of the original point set with the model sends $S_0$ to the given action and $T$ onto the selected $T_0$. For each such trial use the [simple group comparison procedure](README.md) on $T,T_0$, skipping wrong types and intransitive images. It supplies all equivariant maps modulo postcomposition by $T_0$. That last freedom also preserves the model group. Pull the model group back along every returned map. Retain only simple groups properly containing $T$, testing by permutation group operations. This includes the desired $S_0$. No simultaneous classification of the relative positions of the two maximal subgroups is needed.

Fix a sufficiently large absolute exponent $C\ge8$ for all polynomial-order cases below. All constants are independent of the input. In particular, when a family has $|S_0|=q^{O(d^2)}$ and index at least $q^{\Omega(d^2)}$ with absolute constants, this is a polynomial-order case.

## 2. Polynomial-order targets

For $|S_0|\le n^C$, list the simple group tables up to this bound as in [Small, Section 3](../GraphPrimePowerActions/Small.md). This uses the classification and the usual order formulas. For example, in classical rank $r$ the order is $q^{\Omega(r^2)}$, so enumeration of all ambient matrices is polynomial in the order. Exceptional Lie types have bounded rank and can be constructed by root generators, fixed groups of the defining twists and the standard derived groups and central quotients. Alternating groups are listed on their letters and sporadic groups are fixed tables.

By [Burness, Liebeck and Shalev, Theorem 2](https://seis.bristol.ac.uk/~tb13602/docs/maxgen28.pdf#page=2), $K_x\cap S_0$ has at most four generators since $K_x$ is maximal in the almost simple $K$. It need not be maximal in $S_0$. Try all four-tuples and take the coset actions at index $n$. For the second list try all generating pairs of subgroups, using two-generation of finite nonabelian simple groups. Filter by the required tests. These lists even cover the actual subgroups.

For larger targets apply [Kantor, Luks and Mark, Theorem 6.2](https://darkwing.uoregon.edu/~kantor/PAPERS/klmFINAL.pdf#page=35) **as a structural bound** to a faithful primitive quotient action of $S_0$ of degree at most $n$. Such an action exists by taking a maximal proper invariant equivalence in the transitive action. It can be specified by a generating pair, so the input length for this structural bound is polynomial in $n$. The theorem gives alternating or classical type and a polynomial bound on the number of letters or projective points, since the algorithm outputs the natural action explicitly. In classical dimension $d$ over a field of size $Q$, also $Q^d$ is polynomially bounded since $Q^{d-1}$ is at most the number of points and $d\ge2$. Thus bounded classical dimension is covered by increasing $C$. We can enumerate the remaining parameters without having the unknown group, using the fixed polynomial bound of that theorem. In particular no field of superpolynomial size needs to be constructed. Use the symplectic model for odd-dimensional orthogonal groups in even characteristic.

## 3. Alternating targets

Write $S_0=A_m$ and take $m$ sufficiently large, so $K=A_m$ or $S_m$. Consider $K_x$ on the $m$ letters. If primitive, its order is at most $2^{O(\sqrt m\log m)}$ by [Maróti's theorem](https://doi.org/10.1016/S0021-8693(02)00646-4). Indeed, in the exceptional subset-product family of degree $\binom ak^j$ with $1\le k\le a/2$, one has $a=O(\sqrt m)$ unless $j=k=1$, which would give the excluded natural alternating subgroup. More precisely $aj=O(\sqrt m)$ since for $j\ge2$ we have $a\le m^{1/j}$ and $j\le\log_2 m$, treating $j=2$ separately. The remaining order bounds are quasipolynomial or bounded. This forces $n\ge |A_m|^{1/2}$ for large $m$, already handled.

Otherwise maximality gives the action on $k$-sets, $1\le k<m/2$, or partitions into $a$ equal parts of size $b$, $a,b\ge2$ and $ab=m$. An intransitive subgroup stabilizing a half-set lies properly below the bipartition stabilizer. The actions are obtained by orbit traversal from one sample, stopping as soon as the length exceeds $n$. The natural action has already been allowed directly. In the other actions use the following arguments on the unknown embedded $T$.

### Subsets with $k\ge2$

For a $T$-orbit on unordered letter pairs write $w_{ij}$ for its zero-one indicator. The sum over pairs inside a $k$-set is constant by transitivity on the $n$ points. For distinct $i,j$ the sum of $w_{iu}-w_{ju}$ over every $(k-1)$-subset of the other letters is therefore zero. Exchanging one member shows every difference is equal, hence zero. Thus the orbit is all pairs. By the odd order theorem $T$ contains an involution. It swaps a pair and so $T$ is doubly transitive.

For polynomial order in $m$ list all such letter actions by Section 2 applied to $T$ and a letter stabilizer, and embed in $A_m$ by perfectness. For the remaining possibilities use the [classification of doubly transitive groups, Reid, Section 2.2, Table 2](https://doi.org/10.1515/jgth-2023-0062). Besides the excluded $A_m$, only projective linear actions of $\mathrm{PSL}_h(q)$ and the actions of $\mathrm{Sp}_{2h}(2)$ on quadratic forms of a given type need be listed. The other families have order bounded by a fixed power of their degree. Include projective points and dual points, and both quadratic types. In the first case $q^h\le m^2$ and in the second $2^{2h}\le4m$. Thus elementary generators on the letters, or symplectic transvections acting on the quadratic refinements, are available in polynomial time. A change of letter labeling is an automorphism of $A_m$.

### Equal partitions

Again let $w$ be any orbit indicator on unordered pairs of letters. Its sum over all within-part pairs is constant. Swapping $i,j$ between two parts gives equality of sums of $w_{iu}-w_{ju}$ on the two remaining $(b-1)$-sets. Now exchange $u,v$ between those sets and subtract. For any four distinct letters,
$$
                   w_{iu}-w_{ju}=w_{iv}-w_{jv}.
$$
This works also for two parts or parts of size two. If $T$ is letter-transitive, row sums agree, so this common difference is zero. Again $T$ is doubly transitive, and the same list suffices. If intransitive it cannot preserve any set with size between $2$ and $m-2$ inclusive. Indeed its clique indicator, a sum of orbit indicators, violates the identity with $i,u$ inside and $j,v$ outside. Hence it has a unique fixed letter and is transitive on the rest. Since $H$ normalizes $T$, it fixes this letter, so by maximality in $K$ it is the full letter stabilizer. Include $A_{m-1}$ fixing one letter.

## 4. Classical targets of large dimension

Use the **embedded** maximal factorization theorem of Liebeck, Praeger and Saxl, [The maximal factorizations of the finite simple groups and their automorphism groups, Theorem A](https://doi.org/10.1090/memo/0432), in the notation of [Li and Xia, Lemma 2.14, Theorem 2.15 and Tables A.1–A.7](https://arxiv.org/pdf/1408.0350#page=95). Abstract orders alone would not suffice. See also the corrections in [Guralnick, Li, Wang and Xia, Section 2.2](https://arxiv.org/pdf/2402.18373#page=5). Triality and bounded-dimensional rows are covered by Section 2.

Let $d$ be natural dimension, larger than a sufficiently large absolute constant, in particular larger than $40$. Write $q$ for the group parameter, with vector field size $Q=q^2$ for unitary groups and $Q=q$ otherwise. Write $P_i$ for a parabolic, $N_i$ for a nonsingular or nondegenerate subspace stabilizer (including orthogonal nonsingular lines in even characteristic), and $D_1$ for the stabilizer of a decomposition into a line and a complementary hyperplane. Allow all signs. These are the needed structures in the two factors together, allowing overlisting. Scalar, determinant and normalizer conventions are those of the cited tables.

| Table, rows and ambient type | Small-index possibilities | Other structures at large dimension |
| --- | --- | --- |
| A.1, 1–4, linear | $P_1,P_{d-1},D_1$ | Extension-field linear, symplectic form |
| A.2, 1–10, symplectic $d=2m$ | $P_1,N_2$, orthogonal forms in even characteristic | Extension-field symplectic, $P_m$, two equal symplectic summands, subfield symplectic |
| A.3, 1–4, unitary $d=2m$ | $N_1$ | $P_m$, symplectic over the fixed field, complementary maximal singular spaces |
| A.4, 1, odd orthogonal $d=2m+1$ | $N_1$ | $P_m$ |
| A.5, 1–4, minus orthogonal $d=2m$ | $P_1,N_1,N_2$ | Unitary, extension-field orthogonal |
| A.6, 1–11, plus orthogonal $d=2m$ | $P_1,N_1,N_2$ | End parabolics $P_m,P_{m-1}$, unitary, complementary maximal singular spaces, extension-field orthogonal, symplectic tensor product of dimensions $2,m$ |

### 4.1. The point action

The intersection $K_x\cap S_0$ must come from the middle column. Every entry in the last column has index $q^{\Omega(d^2)}$. Indeed in base $q$ logarithms the linear and unitary ambient leading term is $d^2$, and for the other types it is $d^2/2$, with errors $O(d+\log d)$ by the classical order formulas. Restriction from an extension of degree $b\ge2$ or passage to a proper subfield divides the corresponding leading term by at least two. The same half bound holds for two equal summands, symplectic inside linear or unitary, the complementary-space Levi groups, unitary inside orthogonal, and the tensor entry. For example $\mathrm{GU}_{d/2}(q)$ has leading term $d^2/4$. For the end parabolics there are $q^{\Omega(d^2)}$ maximal singular spaces in each orbit. In a split hyperbolic part use graphs of symmetric, alternating or skew-Hermitian matrices in the symplectic, orthogonal or unitary case respectively, obtained by unipotent shears. In odd orthogonal type use a hyperbolic part of codimension one. Scalar and outer corrections do not affect the estimate. Such indices would put $S_0$ in Section 2.

Enumerate lines, hyperplanes, two-spaces and line-hyperplane decompositions, taking the $S_0$-orbits of the required size. In even-characteristic symplectic type include the quadratic refinements of the fixed alternating form. They are obtained from any one refinement by adding arbitrary linear combinations of squared coordinates. The stabilizer is the corresponding orthogonal group. The lists have length polynomial in $Q^d$. This includes complementary pairs in A.1 even when a graph automorphism occurs in $K$. Only the restriction to $S_0$ is required. All stabilizers are taken **in** $S_0$.

### 4.2. The embedded smaller socle

Use the table now for $H\cap S_0$. A parabolic is impossible because of its nontrivial normal unipotent radical. Any solvable normal subgroup of $H\cap S_0$ would centralize $T$, impossible in $H$. The two equal symplectic summands give two nonabelian simple sections in the terminal derived group and so are impossible as well.

Use the following constructions, taking terminal derived groups and ambient projective images. Retain only nonabelian simple images of the required type. In particular a central cover with surviving center cannot be replaced by its abstract simple quotient.

* For the middle column form actual stabilizers as in Section 4.1, here allowing all orbit lengths. This handles degenerate polar behavior on a nonsingular orthogonal line in characteristic two.
* For A.1 take $\mathrm{SL}_{d/b}(q^b)$ by restriction of scalars for the indicated divisors $b$, and the natural symplectic group when $d$ is even.
* For A.2 take $\mathrm{Sp}_{d/b}(q^b)$ with the trace of the alternating form and the symplectic subfield groups in a standard symplectic basis. This includes rows 9 and 10 with parameters $4,16$ and subfields of sizes $2,4$ respectively.
* For A.3 extend a symplectic space over $\mathbb F_q$ to $\mathbb F_{q^2}$ using the alternating matrix multiplied by a nonzero scalar $\lambda$ with $\lambda^q=-\lambda$ to obtain a Hermitian matrix. Also take $\mathrm{SL}_m(q^2)$ on a space and its conjugate dual, with the hyperbolic Hermitian form.
* For A.5 and A.6 take $\mathrm{SU}_m(q)$ viewed over $\mathbb F_q$ with quadratic form $v\mapsto h(v,v)$, and orthogonal groups in dimension $m$ over $\mathbb F_{q^2}$ with the trace of their quadratic forms. Try both signs when applicable. Also take $\mathrm{SL}_m(q)$ on a space and its dual with quadratic form $(v,f)\mapsto f(v)$. For the tensor entry take the two symplectic groups acting on the tensor product. In a symplectic basis of the two-space the quadratic form on the two copies of the other space is $(v,w)\mapsto \langle v,w\rangle$, using its alternating pairing. Allow this entry even if the small factor is solvable.

These are the natural models for the last column after removing solvable extensions. More explicitly, passing from a linear or unitary full group to the special group changes only a cyclic determinant quotient, and from a full orthogonal group to its derived group only a solvable quotient. The extra scalar, field and duality factors in the rows listed above are solvable as well. In each applicable row the perfect part of the indicated natural group lies in the intersection and the quotient of the intersection by that part is solvable, by the natural subgroup descriptions in the maximal factorization tables. Thus taking the residual gives exactly the required image. Use forms of the correct type, transporting by a change of basis. For trace forms try scalar multiples before taking trace. Also allow similarity scalars. Different identifications of an ambient form differ by a similarity, inducing an automorphism of the model. Twist by the outer representatives as in Section 1.

All constructions are polynomial in $Q^d$. Realize the ambient simple group faithfully on projective points. Use elementary matrices for special linear groups. For an isometry group use a Witt basis, ordered in hyperbolic pairs followed by an anisotropic part of bounded dimension. For each fixed prefix try all vector images of the next basis member. Require independence and the same restricted form. Complete a pending hyperbolic pair by searching vectors if necessary. Orthogonal complements of the completed hyperbolic planes then have matching type by Witt cancellation, and one can complete the two bases by successive hyperbolic pairs and direct search in the anisotropic remainder. If the prefix already enters that remainder just finish it by direct search. This supplies one element for every possible next image. These transversals generate by successive stripping. This uses only nonsingular ambient forms, with the odd orthogonal case in odd characteristic. Take the standard derived groups and projective images, using direct enumeration in bounded dimension if needed (see Taylor, *The Geometry of the Classical Groups*, for the classical group structure). For natural linear lifts in auxiliary spaces work on all vectors before passing to the ambient projective image. Vector counts over extension fields stay polynomial since the dimension decreases by the extension degree. Basis reduction is finite-field linear algebra, with searches over the vector set permissible. Orbits and point stabilizers use permutation group algorithms. Images of words in a second action can be carried along on a disjoint union or evaluated by straight-line programs.

This constructs both lists. The alignment in Section 1 proves the lemma. $\square$
