# Arbitrary extensions and the part of the ambiguity in characteristic p

We work over $k=\mathbb F_q$ of characteristic $p$. This chapter uses the primitive block analysis and the projected tensor verifier in [Few witnesses from low-rank changes of basis](../GraphCertificateTransport/Tensor.md), here called the block argument. We prove the additional lifting and counting steps. All complexity statements are informal mathematical proofs.

For any finite matrix group $H\le\mathrm{GL}(V)$ of degree $d\ge1$, write $P=O_p(H)$ for its largest normal $p$-subgroup and
$$
 D_r=D_r(H)=\langle x\in H \mid \operatorname{rank}(x-I)\le r\rangle,\qquad 1\le r\le d .
$$
Conjugation preserves rank distance to the identity, so $D_r$ is normal in $H$.

**Theorem 1.** Without any assumption of complete reducibility,
$$
 \log_q [H:PD_r]=O\left(d\log(d+1)+d^2/r\right).
 \tag{1}
$$
If, on the semisimplification, the primitive blocks have bounded normalized field degrees as in the block argument, the term $d^2/r$ improves to $d^2/r^2$. If $H$ is solvable the entire bound in (1) improves to $O(d)$.

The remaining contribution to $\log_q[H:D_r]$ is exactly
$$
               \rho_r=\log_q[P:P\cap D_r].
$$
In particular (1) bounds the part of the index prime to $p$ for **every** $H$. Sections 3 and 4 bound $\rho_r$ using groups acting on $P$. No bound on the length of the composition series of $V$ beyond its dimension and no splitting of the extensions are required.

**Tensor consequence.** Let $N$ be the explicit input length of a comparison of two dense three-tensors in named factors. Let $H$ be the first projection of the ordinary source stabilizer on a mode of dimension $d$. Each of the following rows gives promise FewP for both ordinary and special-linear comparison, including arbitrary prescribed determinant triples. For the determinant version one may instead take $H$ to be the projection of the source stabilizer satisfying homogeneous determinant constraints.

| Structural condition | Sufficient size bound | Required residual bound |
|---|---|---|
| None | $q^{d^{3/2}}\le N^{O(1)}$ | $\rho_r=O(d^{3/2})$ for $r=\lceil\sqrt d\rceil$ |
| Bounded normalized field degrees on semisimplification | $q^{d^{4/3}}\le N^{O(1)}$ | $\rho_r=O(d^{4/3})$ for $r=\lceil d^{1/3}\rceil$ |
| Solvable $H$ | $q^d\le N^{O(1)}$ | $\rho_r=O(d)$ for some fixed positive radius $r$ |

Radii may be multiplied by fixed positive integer constants and capped at $d$. The first row always applies if $|P|\le q^{O(d^{3/2})}$. In particular this includes every group with trivial $p$-core, regardless of whether the representation splits. Section 3 gives examples allowing $|P|=q^{\Theta(d^2)}$.

Indeed, test all changes of rank distance at most $r$ on that mode by strict module isomorphism, generating $D_r$ in deterministic time $q^{O(dr)}N^{O(1)}$. Sections 3–5 of the block argument give a verifier with one word per feasible coset of this subgroup. The rank test is on the projected matrix only. For determinants, testing the whole coset uses the determinant image of the inverse image of $D_r$ in the ordinary stabilizer. The number of words is at most $[H:D_r]$. The size and residual bounds yield the claim. No generators or structural decomposition are supplied to the verifier.

## 1. The lift must preserve rank

Use a composition flag of the $kH$-module $V$, and let $V_0$ be the direct sum of its factors. The kernel in $H$ of the action on $V_0$ is a $p$-group by upper triangular block form with identity diagonal. Conversely $P$ has a nonzero fixed vector on each nonzero factor, by counting orbits on the underlying vectors modulo $p$. Each fixed subspace is $H$-invariant since $P$ is normal, so it is the full factor. Thus the image $\bar H$ is $H/P$.

Let $z\in\bar H$ have order prime to $p$. A lift in $H$ can be replaced by its prime-to-$p$ part, by taking a power that is one modulo $|z|$ and zero modulo the $p$-part of the order of the lift. The resulting lift has the same rank distance to the identity as $z$ on $V_0$. Indeed each successive extension splits under this cyclic group by averaging projections. It follows that the image of $D_r$ contains
$$
 B_r=\langle z\in\bar H \mid p\nmid |z|,\ \operatorname{rank}_{V_0}(z-I)\le r\rangle .
$$
Controlling $[\bar H:B_r]$ requires a prime-to-$p$ refinement of the block argument, since a lift of a unipotent matrix need not preserve its rank distance.

## 2. A prime-to-p refinement for completely reducible actions

We first give the refinement for the large classical groups used in the block argument. We use its notation for the natural perfect matrix group $L$, simple projective group $S$, natural dimension $h$ and field size $Q$ (the matrix field for a unitary group). Only sufficiently large $h$ are at issue.

Choose a nonidentity element $x\in S$ with order prime to $p$ minimizing conjugacy class size among such elements. We claim that on the natural module its support
$$
        \min_{\lambda\in\overline{\mathbb F}_p}\operatorname{rank}(\tilde x-\lambda I)
$$
is bounded by an absolute constant, where $\tilde x$ is any lift in $L$.

To see this, the minimum class has size at most $Q^{8h}$. Use an element of order prime to $p$ on two coordinates in $\mathrm{SL}_2(Q)$, diagonal with reciprocal entries and nonidentity when $Q>2$, or of order three when $Q=2$. For form groups use this matrix on a totally isotropic two-space and its inverse transpose or inverse conjugate transpose on the paired two-space. Use the identity elsewhere. The resulting element lies in $L$, including in the orthogonal case by embedding the first action in $\mathrm{SL}_3(Q)$ on three hyperbolic pairs. That group is generated by elementary commutators and its paired action lies in the derived isometry group. The resulting rank distance is at most four, so all conjugates can be lifted using the identity plus a product of an $h\times4$ and a $4\times h$ matrix.

For support $s$ the class size lower bound from the small conjugacy class calculation of the block argument is $Q^{ht/2-O(1)}$ for $t=\min(\lfloor s/2\rfloor,\lfloor h/16\rfloor)$. That estimate uses no condition on the order of the element. Comparison bounds $s$ by an absolute $c$. This choice of projective class is intrinsic under all isomorphisms between the linked factors in characteristic $p$.

There exists $y\in S$ such that $[x,y]$ is nonidentity and of order prime to $p$. In large dimension, $\tilde x$ is semisimple since its projective order and the scalar center order are both prime to $p$. Its unique eigenvalue $\lambda$ of multiplicity greater than $h/2$ lies in the matrix field by Frobenius invariance. It is scalar on a space $A$ of codimension at most $c$ and has a complementary invariant space $B$ on which it has no eigenvalue $\lambda$. In the form cases the eigenspace $A$ cannot be totally isotropic by dimension. Thus $\lambda^2=1$ or its unitary norm is one. It follows that $B$ is perpendicular to $A$, and both restrictions are nondegenerate for the associated bilinear or Hermitian pairing.

Choose two more copies of $B$ inside $A$, mutually orthogonal in the form cases and isometric to $B$. For sufficiently large $h$ this follows from the hyperbolic pairs in $A$, using at most $\dim B$ pairs for each copy. In detail, put each basis vector of the copy above a distinct first member of a hyperbolic pair. Adding combinations of the paired members realizes all prescribed off-diagonal pairings and quadratic values, using the trace onto the fixed field for Hermitian diagonal entries. See also [Cameron, Section 5](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/mgo.pdf#page=7) for the classical space background. Permute these three copies by a 3-cycle using fixed identifications and leave a complement fixed. This permutation belongs to $L$ since it is a commutator of two swaps in the full linear or isometry group. Let $y$ be its projective image. Now $\tilde x$ and its conjugate commute, their nonscalar parts being supported on disjoint summands after removing $\lambda I$. Their quotient is not scalar and has order prime to $p$, as required.

### Applying the refinement

We recall precisely the ingredients from Section 2 of the block argument. Enlarge $\bar H$ by scalars. In a decomposition into primitive blocks of dimensions $b_i$ summing to $d$, there is a normal subgroup $K_1$ of this enlargement of index $q^{O(d\log(d+1))}$ acting only on the large classical blocks, through natural classical groups with multiplicities and field restrictions. Its image modulo the individual scalar centers is a product of diagonal simple groups, on disjoint sets $J$ of blocks. The kernel costs at most $q^{O(d)}$. The natural dimensions $h_i$ on these blocks can be required to exceed any fixed constant by charging the smaller cases to the initial index. The order of the simple group on $J$ is at most $q^{b_i h_i}$ for every $i\in J$, and at most $q^{e h_i^2}$ under the field-degree bound $e$. These inputs use [Jaikin-Zapirain and Pyber, Proposition 5.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n2-p04-p.pdf#page=18).

Choose $x,y$ as above on one member of $J$ and transfer both through the diagonal identifications. Lift them in $K_1$ with trivial simple projections elsewhere. The commutator of the lifts lies in $\bar H$, since the enlargement was by scalars. It is trivial away from $J$, has nontrivial image just on the one diagonal factor, and has order prime to $p$ since the projective images do and the kernel has order prime to $p$. Its rank distance on $V_0$ is at most
$$
  2c\,u_J,\qquad u_J=\sum_{i\in J} b_i/h_i.
$$
Indeed for lifts $X,Y$ on a natural factor, $\operatorname{rank}([X,Y]-I)=\operatorname{rank}(XY-YX)\le2\operatorname{rank}(X-\lambda I)$ for any scalar, including over the algebraic closure. Multiplicity and field restriction multiply this bound by $b_i/h_i$.

When $2c u_J\le r$, this commutator lies in $B_r$. Since $B_r$ is normal in the enlargement, conjugation by $K_1$ covers the whole diagonal simple factor in the image of $B_r\cap K_1$. Otherwise some $h_i<2c b_J/r$ for $b_J=\sum_{i\in J} b_i$. Each remaining simple group therefore costs at most $q^{2c b_J^2/r}$ or, under the field bound, $q^{4e c^2 b_J^2/r^2}$. As $\sum_J b_J^2\le d^2$, this proves (1) and its improvement.

If $H$ is solvable, its semisimplification has order at most $q^{O(d)}$. Indeed each primitive block stabilizer induced on a block of dimension $b$ has order at most $q^{O(b)}$ by the same primitive group proposition. Its large classical and alternating normal subgroups are impossible in unbounded natural dimension. The permutation action on blocks has order at most $C^{d-1}$ for an absolute $C$.

For the permutation bound, induct on the degree $m$, using orbits in the intransitive case and $a$ blocks of size $b$ in the imprimitive case, where $(a-1)+a(b-1)=m-1$. In a primitive solvable action a minimal nontrivial normal subgroup is elementary abelian, transitive by primitivity and therefore regular by commutativity and faithfulness. The point stabilizer embeds into its automorphism group by conjugation. Thus the group has order at most $m^{1+\log_2 m}$, bounded by $C^{m-1}$ for sufficiently large absolute $C$. This finishes the solvable assertion.

## 3. External symmetries of the p-core

**Theorem 2.** Suppose $T$ is any subgroup of the linear normalizer of $P$ of order prime to $p$. Suppose it is generated by elements $t$ each satisfying at least one of the following conditions.

* $t$ belongs to $D_r$.
* For some scalar $\lambda$ over the algebraic closure, $\operatorname{rank}(t-\lambda I)\le r/2$.

Then
$$
 \rho_r\le\log_q |C_P(T)|\le\dim_k\operatorname{End}_{kT}(V).
 \tag{2}
$$
If $T$ has a multiplicity-free action over the algebraic closure, then $\rho_r=0$. These conditions apply to groups $T$ external to the tensor automorphism group. They are only used to bound ambiguity.

**Proof.** Put $L=P\cap D_r$. For each indicated generator $t$ and $x\in P$, $[t,x]\in L$. In the first case use normality of $D_r$. In the second case the commutator is in $P$ by normalization and has rank distance at most $r$ by the commutator inequality, hence lies in $D_r$. Thus $T$ preserves $L$ and acts trivially on $P/L$.

Every $T$-fixed coset of $L$ in $P$ has a $T$-fixed representative. For completeness use the successive subgroups $L_0=L$, $L_{i+1}=L_i^p[L_i,L_i]$, which are characteristic in $L$ and reach one by the existence of index-$p$ subgroups in every nontrivial finite $p$-group. Given a $T$-stable coset $xL_i$, its subcosets modulo $L_{i+1}$ form an affine space over $\mathbb F_p$ with affine $T$-action. Average the orbit of any point with weights $1/|T|$ to get a fixed point. Iteration proves the assertion. Therefore $C_P(T)$ maps onto $P/L$, giving (2). In the multiplicity-free case the commuting algebra after scalar extension is a product of fields, and no nonidentity element of $p$-power order can be invertible in that algebra. $\square$

If $q>2$ and $P$ is normalized in some basis by the full split diagonal group, take $r\ge2$. Single-coordinate scalings generate this group, and the coordinate characters are distinct. Thus $P\le D_r$. In particular upper unitriangular groups of order $q^{d(d-1)/2}$ are allowed. In characteristic two over $\mathbb F_2$, an example in even dimension uses independent order-three multipliers from $\mathbb F_4^\times$ on two-dimensional blocks. Here $r\ge4$ suffices and each block gives two distinct characters after extension. The full strictly block upper triangular algebra plus the identity is one possible $P$.

More generally, for a direct sum into $T$-irreducibles over the algebraic closure, with multiplicities $m_j$, the bound in (2) is $\sum_j m_j^2$ by semisimplicity and scalar extension of the linear commutation equations. A maximum multiplicity of $O(\sqrt d)$ is sufficient for the first row of the tensor result, even when the $p$-core is much larger.

## 4. A refinement by character ratios

No generation condition on $T$ is needed here. Take any **abelian** group $T$ of order prime to $p$ normalizing $P$. Work over an algebraic closure to decompose $V$ into character spaces $V_\alpha$ with dimensions $m_\alpha$. Use only characters that occur. For a nontrivial ratio $\chi=\alpha\beta^{-1}$ define
$$
 s_\chi=\sum_{\gamma} m_\gamma
 \,[\,\text{some occurring }\delta\ne\gamma
          \text{ agrees with }\gamma\text{ on }\ker\chi\,].
$$

**Theorem 3.** One has
$$
 \rho_r\le \sum_\alpha m_\alpha^2+
       \sum_{\substack{\alpha\ne\beta\\s_{\alpha\beta^{-1}}>r}}
                                  m_\alpha m_\beta.
 \tag{3}
$$
If $T$ acts multiplicity-freely and all $s_\chi\le r$, then $\rho_r=0$.

**Proof.** Take the normal subgroup $L_0$ of $P$ generated by all its elements at rank distance at most $r$. This subgroup is $T$-invariant and lies in $D_r$. For $U=\ker\chi$ and $x\in C_P(U)$, $x$ preserves each sum of character spaces with a given restriction to $U$. On a summand consisting of just one character space, every element of $T$ is scalar. It follows that $[t,x]$ has rank distance at most $s_\chi$ for each $t\in T$. Thus if $s_\chi\le r$, $T$ acts trivially on the image of $C_P(U)$ in $P/L_0$.

Take a $T$-stable filtration of $V$ on which $P$ acts trivially on each successive quotient, by repeatedly taking fixed vectors of $P$ on the remaining quotient. Let $J$ be the algebra of operators strictly lowering the filtration by at least one step. Set $J_i$ to be the space of operators lowering it by at least $i$ steps and $P_i=P\cap(1+J_i)$.

The successive factors of $P_i L_0/L_0$ form elementary abelian sections of $P_i/P_{i+1}$, which embeds additively and $T$-equivariantly in $J_i/J_{i+1}$ by subtracting the identity. For $s_\chi\le r$ the $U$-fixed subspace on every such section is fixed pointwise by $T$. Indeed the averaging argument of Section 3, now applied inside $P_i$ with the kernel of its map to that section, lifts each $U$-fixed class to $C_{P_i}(U)$. Thus after extending scalars no such nontrivial $\chi$ occurs on any section. Fixed subspaces commute with scalar extension.

The sum of the prime-field dimensions of these sections is $\log_p[P:L_0]$. Their possible character multiplicities are bounded by those on $\operatorname{End}_k(V)$ regarded over $\mathbb F_p$, since the filtration is equivariant and the action of $T$ is semisimple. Over the algebraic closure this endomorphism representation is the sum of $[k : \mathbb F_p]$ Frobenius twists of the $k$-representation. The ratio characters on the twists are raised to powers of $p$, preserving their kernels and the exclusion just proved. Therefore the total surviving dimension on each twist is at most the right side of (3). Division by $[k : \mathbb F_p]$ proves the estimate. For multiplicity-free $T$, no trivial character occurs on $J$ because operators commuting with $T$ are diagonal and those in $J$ are nilpotent. Here $J$ is used as a vector space with the conjugation action. Thus in the last assertion no characters at all survive and $P=L_0$. $\square$

## 5. A version with no dimension bound

Here a coordinate condition lets us enumerate small submatrices even if $q^d$ is superpolynomial. The first-mode basis is the given basis. The same statement works in any deterministically selected basis depending on the source alone. No group generators or invariant flags occur as inputs.

**Theorem 4.** Let $q$ be polynomially bounded in the input length $N$. Let $H$ be as in the tensor consequence and assume $[H:P]\le N^{O(1)}$. Suppose a group $T$ as in Theorem 3 acts multiplicity-freely and each of its eigenlines over the algebraic closure is a coordinate line. For every nontrivial ratio $\chi$ suppose the set of coordinates counted by $s_\chi$ is contained in one member of a polynomial-time constructible family $\mathcal S$ of coordinate sets, each of size at most $b$, with $q^{b^2}\le N^{O(1)}$. The family is determined from the input and need not identify the characters or $T$.

Then the two comparisons have promise FewP verifiers for arbitrary $d$. For instance for $q>2$ it suffices that $P$ be normalized by the full split diagonal group, together with the stated polynomial bound on $[H:P]$. Here one takes all pairs of coordinates, since imposing equality on two independent diagonal entries merges just the corresponding two characters. When $H=P$ the verifier for that projection has just one accepting word on positive inputs.

**Proof.** Test all invertible changes supported on each member $S$ of $\mathcal S$, meaning the direct sum of an arbitrary invertible matrix on $S$ and the identity elsewhere. Generate $B\le H$ by all successful projected self-comparisons, using the strict module and determinant tests of Section 3 of the block argument. No enumeration of $k^d$ is used.

We show $P\le B$. Write $\Phi=P^p[P,P]$, and $F=P/\Phi$ as an elementary abelian group. From Section 4 the characters of $F$ after scalar extension from $\mathbb F_p$ are among the nontrivial ratios and their Frobenius twists, since the trivial character is absent on $J$.

For each such character take $U=\ker\chi$, unchanged by twisting. Every $U$-fixed class in $F$ lifts to $x\in C_P(U)$ by the coprime averaging argument. For $t\in T$, $[t,x]$ is supported on the coordinate set counted by $s_\chi$, by the restriction decomposition in Theorem 3. In particular it belongs to $B\cap P$. Thus the image of $B\cap P$ in $F$ contains the span of the $(t-1)F^U$ for all $t$. Extending scalars shows this includes the whole character space in question, by choosing $t$ on which the character is nontrivial. Hence $B\cap P$ maps onto $F$. This implies $P\le B$, because every maximal subgroup of a finite $p$-group is normal of index $p$ and contains $\Phi$.

**Extracting a large triangular subgroup.** Form the unital matrix algebra $R$ spanned by $B$, by closing the span of the identity under multiplication by the generators. Compute its Jacobson radical $J_R$ by the commutator and power calculation in Section 3 of the block argument. In $R/J_R$ enumerate the image of $B$ by generator multiplication. Indeed
$$
             U_0=B\cap(1+J_R)=O_p(B)\ \supseteq P .
$$
The left side is a normal $p$-subgroup by nilpotence. Conversely the fixed vectors of $O_p(B)$ on each simple $R$-module form a nonzero $B$-invariant space, thus the entire module because $B$ spans $R$. The differences from the identity annihilate all simple modules, proving the equality. Normality of $P$ in $H$ gives the inclusion. Consequently the enumeration has polynomial size. Store one representative per image and take the Schreier generators of $U_0$. Explicitly, for a representative $a$ and a generator or inverse $g$, record $ag(a')^{-1}$ where $a'$ represents the image of $ag$. These words generate the kernel by telescoping along any word in the kernel, using the identity representative for the identity.

**Coset minimization.** Choose a deterministic basis making $U_0$ upper unitriangular by lifting successive fixed spaces, computed by linear equations on generators. In these source coordinates minimize a proposed first map $A$ in $AU_0$, processing columns from first to last, with entries in fixed order inside each column. At every step use the current representative $A_0$ and subgroup $K\le U_0$ preserving the prefix. At the current position $(i,j)$ the function
$$
                   g\longmapsto (A_0g-A_0)_{ij}
$$
is additive on $K$. Indeed $g$ fixes each earlier basis vector since $A_0$ is invertible and the earlier columns are fixed. For $h\in K$ the vector $(h-I)e_j$ is a combination of those earlier vectors, so $(g-I)(h-I)e_j=0$. Enumerate the image in the additive group of $k$ by generators, choose a representative giving the least possible next entry, and replace $K$ by the kernel via the same Schreier procedure. This enumerates at most $q$ values per position.

To prevent growth of generator lists, after each step reduce them as follows. Inspect strictly upper entries by increasing distance from the diagonal, using fixed orders within each distance and then prime-field coordinates. The first nonzero coordinate adds under multiplication when all earlier coordinates vanish. Keep generators with distinct leading positions, normalized to leading coefficient one by taking a power prime to $p$. For each new generator cancel occupied leading positions by powers of the stored generators until it is the identity or has a new leading position. The subgroup generated is unchanged, by reversing the cancellations and the invertible powering on a cyclic $p$-group. This keeps at most $[k : \mathbb F_p]\binom d2$ generators. Completeness of a general membership test by these reductions is not needed.

Finally use $U_0$ in place of $D_r$ in the block verifier, computing determinant images above its generators and above the identity for the ordinary projection. In the homogeneous determinant projection variant, test directly whether $A$ lifts with the prescribed determinants. The number of accepting words is at most $[H:U_0]\le [H:P]$. Impose polynomial cutoffs throughout. The true positive cosets pass within the stated promises, and the final lifting test protects soundness. $\square$
