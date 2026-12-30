# Recovering hidden tensor embeddings by quadratic equations

Let $K=\mathbf F_4$, $\bar x=x^2$ and $A^\dagger=\bar A^\mathsf T$. Consider the [balanced embedding](../SpecialUnitaryTensorDescent/Balanced.md), its [conjugation-compatible version](../SpecialUnitaryTensorDescent/BalancedConjugate.md), and the [scalar pair-adjoint embedding](../SquareZeroDeterminants/ScalarPairs.md) with tag dimension eighteen. Use the dimension and concision hypotheses of each construction. Allow hidden unitary changes of basis independently at the two endpoints.

**Theorem.** In deterministic polynomial time one can recover the underlying payload spaces and tensors in explicit bases. Every unitary comparison induces a comparison of the recovered payloads, unitary for the scalar embedding and ordinary linear for the balanced embedding. A constant list of branches with ordinary tensor conditions covers every unitary comparison. On each branch the outer determinant triple is a known coordinate factor times the payload triple, componentwise inverted for the balanced embedding. The conditions and the determinant formula refer to the same comparison.

The result also applies to a balanced embedding followed by the scalar embedding. A determinant test on the underlying maps that can be attached to a simultaneous tensor system therefore applies after these embeddings. No embedding coordinates, payload dimensions or comparison are required as advice. The assertions are on the indicated images, without a recognition claim for general tensors.

## 1. The square subspace

On one mode $V$, contract against $x\in V^*$ to give a matrix linear in $x$. Let $L$ be the span of its formal two-by-two minors in the space of quadratics on $V^*$. Form

$$
                  W=\{v\in V:x(v)^2\in L\}.
$$

This is intrinsic by the transformation rule for minors. The squares form a linear space over $K$, and squaring on coefficients is a field automorphism. Hence intersection with that space followed by inverse squaring computes $W$ by linear algebra. For any $x$ giving rank at most one we have $x(W)=0$.

Write $C$ for the sum of copy spaces in the mode, in the original orthogonal presentation. Each coordinate covector supported at one copy coordinate contracts to rank one. Thus $W\subseteq C^\perp$. We show equality by producing the square of every remaining coordinate.

## 2. The scalar pair-adjoint embedding

Use cyclic triples $(i,j,h)=(i,i+1,i+2)$ on three modes. The tensor contains a primary tensor on $V_1,V_2,V_3$, a tag tensor on $T_1,T_2,T_3$ of sides eighteen, and one identity coupling

$$
        \sum_{a,b}e_a^{V_i}\otimes e_{ab}^{C_j}\otimes e_b^{T_h}
$$

for each cyclic choice. For a primary coordinate $a$ the submatrix on copy coordinates $(a,b),(a,b')$ and tags $b,b'$ with $b\ne b'$ is a scalar identity with that primary coordinate as scalar. For a tag coordinate $b$ use two distinct primary indices with the same $b$. Only the indicated coupling contributes to these blocks. Their determinants supply the required squares.

This recovers $C_j=W^\perp$. Contracting against $C_j^*$ extended by zero on its orthogonal complement yields $V_i\otimes T_h$, so the two supports recover $V_i,T_h$ separately. Projection gives the primary tensor. Choose orthonormal bases on the primary and tag spaces by splitting off unit lines. A nonzero Hermitian form has a nonzero norm among basis vectors and their two-term combinations over $K$.

Choose the copy basis by expanding the coupling in the chosen $V_i,T_h$ bases. The independent coefficients give precisely a basis. Enumerate the three tag maps in these bases and impose each choice on the actual unitary comparison. With $g_i$ the primary maps and $t_h$ the prescribed tag maps the copy map is

$$
                         (g_i\otimes t_h)^{-\mathsf T}.
$$

Its determinant is $(\det g_i)^{-18}(\det t_h)^{-\dim V_i}$, a known scalar. Thus in the assembled bases the three determinants are the primary determinants times known factors.

## 3. The balanced embeddings

Recall the blocks for the cyclic choice $(i,j,h)$. In mode $i$ there is a primary space $H_i$ with a totally isotropic half $U_i$. The payload lies in the product of these halves. There are nine copies $K_{i,l}$ of $H_i$ in mode $j$ and nine tag lines $t_{i,l}$ in mode $h$. The matrix at label $l$ has the identity between $H_i$ and $K_{i,l}$. For each triple $S$ of labels and for the full label set it also has a private block between $P_{i,S}$ and $Q_{i,S}$ in modes $i,j$ if $l\in S$. These spaces are mutually orthogonal coordinate summands within their modes.

The private matrices on a triple are repetitions of $I,X,Z$ or their conjugates in some order, with the order allowed to vary between the two sheets of the conjugation-compatible version. Here $X e_a=e_{a+1}$ and $Z e_a=\omega^a e_a$ for $a$ modulo three and $\omega$ of order three. The full block uses all nine $X^a Z^b$. It also contains $I,X,Z$.

For a primary coordinate use its matching coordinate on two distinct copies as rows and the corresponding tags as columns. The diagonal minor gives the square. For a tag coordinate take two distinct primary positions and their matching positions in its copy. Again the diagonal minor is the desired square.

For a private coordinate restrict the opposite private mode to the three positions of the same repetition. Use the three tag columns for $I,X,Z$ on that repetition in the appropriate order. They are $v,X^{\pm1}v,Z^{\pm1}v$ for the corresponding three variables $v$, allowing transpose and conjugation. The minors using the first and third columns supply every mixed product because the diagonal entries are distinct. The minor of $v,X^{\pm1}v$ on rows $a,a\pm1$ gives $v_a^2$ modulo mixed products. Other repetitions do not contribute on these rows. This works on both private sides, proving $W=C^\perp$ where $C$ now sums the nine incoming copies.

Contracting against the dual of this copy sum in mode $j$ yields exactly the tensor product of $H_i$ with the nine-dimensional tag space in mode $h$. Thus all three primary and tag spaces are recovered. Project onto the three primary spaces. The three supports of the result are the $U_i$ by concision. Choose bases there to read the underlying tensor.

## 4. Private coordinates without any supplied labels

For each tag space take the pure tag contractions using its dual extended by zero on the orthogonal complement. Enumerate the projective lines in this nine-dimensional dual. The nine lines of lowest rank are exactly the original coordinate lines. Indeed, with $N=\max_i\dim U_i$ and $R=2(N+100)$, the single-label ranks in the two balanced constructions are bounded above by

$$
   2N +3(1+20N/3)+3(28R+840) < 98R .
$$

The extra triple multiplicity at label $l$ is $42w_l+14\sum w_j$. The original weights are at most eight and sum to $36$, and the conjugation-compatible weights are at most five and sum to at most $45$. A contraction on two or more labels meets at least $49$ private triples. In each repetition a nonzero combination of $I,X,Z$ has rank at least two, by the cyclic recurrence when the $X$ coefficient is nonzero and by the distinct diagonal entries otherwise. The same holds on conjugate sheets. The total rank is at least $98R$.

Use the primal tag bases dual to any ordered representatives of the nine recovered lines. For each family fix this frame at the source and try every ordering and scaling at the target. Require comparison to take the source frame to the target frame. These constant lists cover all comparisons. Denote the matrices at corresponding tags by $M_l,M'_l$.

On the mode $j$ side the intersection of the nine supports is $Q_{i,*}$, the full private block. The intersection over each triple $S$ is $Q_{i,*}\oplus Q_{i,S}$. Taking the orthogonal difference gives $Q_{i,S}$. Removing the private spaces from each support gives $K_{i,l}$. Contracting the corresponding matrix against each recovered summand on this side gives the paired summand on the $i$ side. All these operations use nondegenerate spaces and are transported by every comparison on the branch.

On a paired private block write $L_l$ for the restricted matrix. It is invertible for each incident label. A comparison by $A,B$ on the two sides satisfies $A L_l B^\mathsf T=L'_l$ in any chosen bases. Thus the ratios $Y=L_1L_0^{-1}$ and $Z_0=L_2L_0^{-1}$ for a chosen three labels are intertwined by $A$. On a triple use its three labels. On the full set choose a triple for which the commutator has no eigenvalue one, which exists by the presence of $I,X,Z$. Use the corresponding target labels.

On each original repetition these ratios are scalar multiples of Weyl matrices $X^aZ^b$ with linearly independent exponent pairs over $\mathbf F_3$. On a triple this follows from noncollinearity of the three exponent pairs, preserved by conjugation and relabelling. On the full set it follows from the commutator choice. Consequently $Y^3=Z_0^3=I$, and the commutator $Z_0YZ_0^{-1}Y^{-1}$ commutes with both and has only eigenvalues $\omega,\omega^2$. Discard a branch if the identities or matching dimensions fail at the target.

On each commutator eigenspace with eigenvalue $\xi$ one has $Z_0Y=\xi YZ_0$. Choose a basis of the $1$-eigenspace of $Z_0$ there followed by its images under $Y,Y^2$. This is a basis since $Y$ permutes the three eigenspaces cyclically. Between source and target bases formed this way, $A$ acts by three copies of the same matrix on each commutator part. Its determinant is therefore one. Choose the opposite private bases making $L_0$ the identity at both ends. Then $B=A^{-\mathsf T}$ has determinant one as well. No identification of the individual sheets or repetitions is necessary.

## 5. Basis factors and the common comparison

Extend the chosen basis of $U_i$ to a basis of $H_i$ by vectors pairing dually with that basis at both endpoints. For the restriction $g_i$ on $U_i$ unitarity gives diagonal blocks $g_i,\bar g_i^{-\mathsf T}$ on $H_i$. The determinant there is $(\det g_i)^{-1}$. At each copy use the basis making its coupling to $H_i$ the identity in these coordinates. The copy action is the inverse transpose of the whole primary action. The nine copies together give determinant one. The tag maps are identities in the paired frames and Section 4 gives one on both sides of each private coupling. Hence only $(\det g_i)^{-1}$ remains in mode $i$.

In either construction assemble the chosen bases as columns of $F_i,F'_i$ in the input coordinates, ordering corresponding summands identically. Multiply the determinant in assembled coordinates by $\det F'_i/\det F_i$ to get the input determinant. All choices use linear algebra and constant-size enumerations. In a composition apply the formulas successively in the recovered coordinates.

Keep the original unitary comparison in every branch. Inclusions and specified vectors tie the recovered subspaces and frames to that comparison, and the restrictions on the payload are forced. Hermitian forms can be encoded using the span of vector squares in the symmetric square, as in the balanced embedding. These bounded-order data admit [ordinary three-tensor packing](../DeterminantCharacterReductions/ThreeCharacters.md). Thus a test on the induced maps may be imposed with its prescribed determinant corrected by the displayed basis factors.

## 6. Consequences

For example the [intrinsic field test](IntrinsicFields.md) applies to the underlying first-mode linear map whenever the recovered payload satisfies its field criterion. The formal minor construction is covariant for arbitrary invertible maps, including the basis choices on the isotropic halves.

There are also opposite answers on which quadratic recovery works despite equality of all algebraic special-linear invariants of the tensor and its paired covector. Take a binary balanced cube $D$ of odd side, and use as payload the grouped tensor $D\otimes C_3$ with the three-by-three matrix multiplication tensor. Apply a first-mode change of determinant $a\in K^\times$ to this payload. By [A common degeneration and a determinant test on balanced cubes, Sections 3–4](../BalancedCubeDeterminants/Networks.md), every ordinary automorphism of the unchanged payload has all determinants one. The argument uses normalization of the pair algebras, valid for ordinary linear maps. The comparison to the conjugate thus has the sole determinant triple $(a,1,1)$, realized by undoing the change and applying its conjugate.

Apply the conjugation-compatible balanced embedding followed by the scalar pair-adjoint embedding. The determinant triple is now $(a^{-1},1,1)$. A unitary binary presentation exists by lifting the inverse payload change through both embeddings, and taking the change to be identity at $a=1$ supplies the special case. Thus both answers occur on the promise. At a fixed format these examples have the same special-linear degeneration for the vector and covector by [the scalar pair-adjoint embedding, Section 7](../SquareZeroDeterminants/ScalarPairs.md). Every outer ordinary pair adjoint is scalar. Nevertheless recovery exposes the inner pair algebras. On their radical layers the matrix degrees and multiplicities are divisible by three, so the [joint matrix-algebra test](MatrixFactors.md) has no active roles and gives each payload determinant in the recovered bases. The outer determinants follow on the branches by Section 5. This procedure depends on the indicated embeddings and does not supply a general reduction for arbitrary balanced tensors.
