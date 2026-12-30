# Separating field twists on linked linear and unitary roles

This extends *Arbitrarily many linked unitary roles over the four-element field*. We retain its conventions, in particular mixed tensors of bounded order, with the active group forms kept separate from the tensors. A mixed tensor has natural or dual slots. The action on each slot uses the named map or its inverse transpose. No Frobenius conditions on the active roles are included among these tensors.

**Theorem.** Work over any fixed finite field $k=\mathbf F_q$ of characteristic $p$. Permit any number of active roles, each with one of the following requirements.

* General linear comparison, with an additional prescribed nonzero determinant.
* Isometry of a supplied perfect Hermitian form, with a prescribed determinant in orthonormal coordinates belonging to the norm-one group. This option uses $q=s^2$ with the involution of order two.

Let $G$ be the ordinary source automorphism group fixing every other role pointwise, with all active determinant prescriptions omitted. Assume its projection on each active role contains the corresponding special linear or special unitary group. Then the simultaneous problem reduces deterministically in polynomial time to one ordinary explicit three-tensor comparison over $k$, without any independence promise. If all roles are active and all dimensions sufficiently large in terms of the field and order bound, one obtains deterministic polynomial-time decision.

The assumptions concern actual large symmetries. General determinant constraints without those symmetries are outside the theorem. For $q=2$ the determinant requirement is automatic. For the decision assertion in this case we also give the elementary invariant argument below.

## 1. A finite-group invariant lemma

On one common $n$-space $V$ consider a tensor of order at most $d$, with $n>2d+q+10$. Allow extra coefficient spaces fixed by the action. Each active occurrence uses a sign and an index $b$. Its action is the entrywise $p^b$ power of $g$ for sign $+$ and of $g^{-t}$ for sign $-$.

* For $g\in\operatorname{SL}_n(q)$ use $0\le b<f$ where $q=p^f$.
* For $g\in\operatorname{SU}_n(s)$ in orthonormal coordinates use $0\le b<f$ where $s=p^f$. This suffices because entrywise $s$-power on a unitary matrix is inverse transpose.

**Lemma.** In both cases every fixed tensor is a linear combination of matching tensors pairing natural slots with dual slots of the **same** index $b$. In particular it is invariant under independent full general linear actions for each $b$, with the indicated duals.

For a coefficient specified by a tuple of coordinate indices, call it balanced if for each coordinate and each $b$ the numbers of plus and minus occurrences agree as integers. The entries of the identity pairing tensor are Kronecker deltas in these bases. Renaming coordinates preserves coefficients, since a permutation can be corrected to determinant one on a spare coordinate by a sign, also in unitary type.

We first prove vanishing of all unbalanced coefficients by descending induction on the number of distinct coordinates. When splitting one coordinate into several, use fresh coordinates for the extra ones. The inductive argument expands the coefficient of the tensor at the split tuple after acting by a matrix supported on these coordinates, with a spare coordinate available to correct the determinant. A term involving at least two input coordinates in the changed positions has strictly more distinct coordinates than the original. It is still unbalanced if the split coordinate was unbalanced, since the totals of each sign and twist on those positions are unchanged. Consequently only terms using a **single** input coordinate on all changed positions need to be considered. By renaming, each of these uses the original coefficient.

### Linear type

At an unbalanced coordinate suppose at least two occurrences have plus sign. Move one of them to a fresh coordinate, keeping all remaining occurrences on the old one. The new coefficient vanishes by induction. Read it after the action on old and fresh coordinates by
$$
 L=\begin{pmatrix}1&0\\1&1\end{pmatrix},
 \qquad
 L^{-t}=\begin{pmatrix}1&-1\\0&1\end{pmatrix}
$$
on plus and minus occurrences respectively, unchanged by field twists. Among the single-input terms the old column contributes the original coefficient, while the fresh column contributes zero because a plus occurrence remains on the old row. Thus the original coefficient vanishes. If at least two have minus sign, use $L^{-t}$ as the group element and reverse the roles.

For a lone occurrence the same shear works by reading the component with that occurrence moved to the fresh row. The unchanged fresh-column term cancels the left side, leaving the old coefficient equal to zero. The remaining unbalanced possibility has one occurrence of each sign with distinct twists. A diagonal entry varying through $k^\times$ and compensated on an unused coordinate has character exponent $p^a-p^b$, nonzero modulo $q-1$ for distinct indices. This exhausts linear type, including $q=2$ where no distinct twists occur.

### Unitary type

Let $m=s+1$, and take $\zeta$ of order $m$ in $k^\times$. At the unbalanced coordinate write $w_j=\pm p^{b_j}$ for the signed weight of each occurrence. Variation of a diagonal entry through the norm-one group, compensated on a spare coordinate, shows that
$$
 \sum_j w_j=0\pmod m
$$
is necessary. Opposite residues among these weights correspond exactly to opposite signs with equal twist, since $2p^{f-1}<m$. Every weight is a unit modulo $m$, and $m\ge3$.

There are therefore at least three occurrences. Choose two with nonopposite weights $w_1,w_2$, possible since no unit equals its own negative modulo $m$. On $m$ coordinates including the old one use the matrix
$$
 U=(\zeta^{ab})_{a,b\in\mathbf Z/m}.
$$
This is unitary by the geometric sum and $m=1$ in the field. Its inverse transpose is its conjugate. A scalar on a further spare coordinate corrects the determinant to one.

Split the occurring positions onto output rows as follows. Use row $w_2$ for the first, row $-w_1$ for the second, and row zero for all others. These are three distinct rows, and the output coefficient vanishes by the diagonal test on a singleton row. For each constant input column $b$, its multiplier in the expansion is
$$
 \zeta^{b(w_1 w_2-w_2 w_1)}=1.
$$
All other terms vanish by induction. Since $m=1$ in $k$, this proves the required vanishing. In particular a cancellation of $p$ weights of one twist against one weight of the next twist does not evade this test.

### Balanced components

Subtract matching tensors to make every balanced component with just one pair on each used coordinate zero. Each such component specifies precisely one matching and its coefficient is independent of the choice of distinct labels. Matching tensors vanish on unbalanced components. Now use descending induction again. For a repeated balanced coordinate, the shear of linear type works verbatim, since a plus occurrence remains on the old row, and all components with more distinct indices already vanish. In unitary type split off one matched pair to row one and keep the remaining pairs on row zero. The split coefficient vanishes by induction and the multiplier for every constant input column is one. The same expansion gives zero on the original tuple. This proves the lemma.

## 2. Applying the lemma

Here are the details transferring the linked-role proof to these fields. Work in orthonormal bases on unitary roles and account for the basis determinants at the two ends. Adopt a fixed sufficiently large threshold $n_0>2d+q+10$, where $d$ bounds tensor order. First pass to the kernel of the action on all active roles of dimension at most $n_0$, called small. We justify that the projection on each remaining role still contains the specified special group.

In fact the image on the small roles is subdirect in its individual projections. Every composition factor of a subdirect product of finite groups occurs as a composition factor of some factor group. To see this, remove one coordinate and observe that the kernel identifies with a normal subgroup of that coordinate projection, then induct. The individual projections here lie between the special and full groups by hypothesis. In large enough ranks their only possible nonabelian simple composition factor is the corresponding projective special group. In the bounded exceptional ranks the factors have bounded order. The large projective special groups in linear and unitary type are mutually nonisomorphic for distinct type or dimension, taking the threshold large enough. We use the standard classical group facts in Kleidman and Liebeck, *The Subgroup Structure of the Finite Classical Groups*, Chapter 2, including Theorems 2.1.3–4 and Section 2.9. Thus none of the projective simple groups above the threshold occurs in the small image. The kernel must project onto at least the full special group on each large role by perfectness and projective simplicity, as claimed. In actual comparisons retain the small roles and impose their determinant prescriptions by exterior powers.

The stable derived group of this kernel acts by independent linked classes, by the subdirect argument of Section 2 of *Arbitrarily many linked unitary roles over the four-element field*. All members of a class have the same dimension and type. In linear type the projective identifications come from linear conjugation, a field twist and possibly inverse transpose. In unitary type they come from semilinear similarities. A unitary similarity can be rescaled to an isometry by norm surjectivity. The field twists on a unitary group reduce to indices below $f$ by using the dual choice as in Section 1. All scalar errors in identifying maps on the stable derived group vanish by perfectness. Thus each class uses exactly the action of Section 1 on each tensor, with dual occurrences reversing signs.

Use a representative with twist zero in each class. If two distinct twists occur in the class, the lemma gives independent simultaneous general linear actions on the respective sets of roles, with opposite roles dualized. In particular on just the twist-zero roles one may use a special linear or special unitary action while leaving all other roles fixed. In the unitary case these actions preserve the supplied forms in the chosen isometric coordinates. In either case this is a perfect subgroup of the kernel, so lies in its stable derived group. This contradicts the projective link between the two twists. Thus every class has **only twist zero** with respect to the chosen representative, leaving just natural and dual identifications.

## 3. Recovery and correction

Now take the Lie algebra and its stable derived algebra of Section 3 of the four-element-field result. Only the original mixed tensors enter, with zero on auxiliary and small roles. Matching tensors imply infinitesimal invariance, so this stable algebra still contains the independent traceless diagonals. The Lie invariant argument of Lemma 2 of that result works over every field. It uses a spare index and the opposite signs of natural and dual contributions in the derivative, and involves no division.

The same Lie subdirect argument applies. For odd characteristic the simplicity of the traceless algebra modulo scalars follows by the matrix-unit proof there with an easier separation. The commuting brackets with $E_{aa}-E_{bb}$ have eigenvalues $0,1,-1,2,-2$ interpreted in $k$. Their joint eigenspaces for off-diagonal units are individual ordered pairs. Indeed the coordinate differences of the vector $e_i-e_j$ determine it up to a constant vector, forced to be zero in a comparison with $e_u-e_v$ by a spare index, and in odd characteristic the order is determined. Project onto eigenvalues using polynomials in these diagonalizable operators, using only distinct field values. As before, the Lie classes cannot properly refine the group classes since their separate traceless actions imply separate full general linear actions on the ordinary tensors by Lemma 2 cited above.

Thus solve the two intertwining systems from that section to recover the classes and orientations. Use any nonzero generator of each intertwining line in linear type. In unitary type choose one that is an isometry, by trying the scalar multiples. Failure of a required target check excludes comparison. For each representative $i$ and member $j$ of its class the transporter equation on a line is
$$
 g_j C_j=c_j C'_j g_i^{(\epsilon_j)}
$$
with $\epsilon_j=1$ or $-1$ for natural or dual and $g_i^{(-1)}=g_i^{-t}$. The line scalar $c_j$ is arbitrary nonzero in linear type and has norm one in unitary type. As before impose the lines and equations
$$
 c_j^n(\det C'_j/\det C_j)\delta_i^{\epsilon_j}=\delta_j
$$
by ordinary marks. Independent class actions give all corrections on the representative, using one coordinate scaling, of norm one for a unitary role. This proves the ordinary three-tensor reduction by the same packing argument.

When all roles are large and active, the same direct decision procedure suffices. Set the representative maps to identity and impose the scalar equations for all tensors and determinants. Include $c_j^{s+1}=1$ in unitary type. These are linear congruences modulo $q-1$ after writing nonzero scalars as powers of one generator. They are decidable by Smith reduction, or separately over prime powers by pivoting on units and dividing remaining equations by the prime when every coefficient is divisible, after checking the constants. The field is fixed, and the zero modulus-one group needs no congruence tests. This proves the theorem.

The argument does not apply to auxiliary spaces that must move with the active ones in order to realize the individual projected special groups. In particular it makes no unrestricted special-linear comparison claim.
