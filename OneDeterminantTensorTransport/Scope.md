# What this leaves of the reduction problem

**Informal residual theorem.** Fix $q>2$, $d\ge2$ and $C>0$. Over $\mathbb F_q$, ordinary TI and special-linear TI are polynomial-time Turing equivalent if and only if ordinary TI suffices, under deterministic polynomial-time Turing reductions, for the following promise problem.

* The two inputs are ordinarily isomorphic concise pencils from [the one-mode construction](OneMode.md), with a common label dimension divisible by $q-1$. Only the determinant of the label map is tested. The question is whether it can be one. Its possible values lie in one prime-power subgroup of the multiplicative group.
* Apply [the degree-$d$ construction](Algebra.md) to these pencils, with $b=\lceil C\log_2(N+2)\rceil$ and $N$ the length of this pair. In [the determinant calculation](Charges.md) retain just the output row of the label space. Keep all other words and all their relations. Project the realized lower subgroup onto the label determinant. The upper coset contains the requested value and the ambiguity $F$ for this one output is nonzero.
* Consequently the one-letter algebra has a factor $\operatorname{Mat}_t(E)$ acting on the label mode with $t>b$, with multiplicity nonzero modulo $q-1$ there. In particular the inverse-equation rank exceeds $b(b-1)/2$. These conclusions hold for the algebra computed from the equations. They do not assert the presence of such a group of genuine symmetries.

**Proof.** Ordinary TI reduces to special-linear TI by adding one unused coordinate to each mode. A comparison extends with reciprocal determinants. In the reverse implication for padded inputs, quotient out the contraction kernels to obtain the concise tensors. The original kernels have matching dimensions and can be matched arbitrarily after splitting the vector spaces. Thus the missing direction is special-linear decision from ordinary TI.

For that direction use the one-mode reduction. For each query reject ordinary nonisomorphism first. Apply the determinant calculation with the indicated single row. If the upper coset excludes zero in logarithmic coordinates, the answer is no. If $F=0$, the computed set is exact. In every remaining case the pair has the stated promise. Indeed some homogeneous difference with all small coordinates zero gives nonzero output modulo the lower subgroup, so a large factor must contribute with nonzero multiplicity modulo $q-1$. The width bound then applies. Conversely the promise problem reduces to unrestricted special-linear decision by enumerating the remaining two determinants, with the standard target changes. This proves both directions. One may apply any fixed finite list of degree and width tests before passing a case to the promise problem, requiring that all of them leave it unresolved.

For a prime-power improvement, suppose the possible label determinants are promised to lie in the subgroup of order $\ell^e$ for $\ell^e\Vert q-1$. Project the entire calculation to that primary component by reduction of the logs modulo $\ell^e$. This is injective on the promised subgroup. One can compute the full small profile before projecting. The relation systems split by primary components, and affine subgroups likewise. Thus a surviving large multiplicity must be nonzero specifically modulo $\ell^e$.

There is no analogous claim here for a single many-one reduction. The equivalence uses several TI queries, including those needed to compute small profiles. The residual theorem gives a target sufficient for a positive answer and necessary for it in the stated reduction sense. It does not claim any residual instance is computationally hard.

## 1. An input that the width bound alone misses

Take $A$ to be the identity flattening $V_3^*\to V_1\otimes V_2$ with $\dim V_1=u$, $\dim V_2=v$, $\dim V_3=uv$. Compare with any invertible flattening $B$. Applying $Y_3^{\mathsf T}$ in the third tensor slot transposes it on the right in matrix coordinates, so the defining relation reads
$$
 (X_1\otimes X_2)A=B Y_3 .
$$
Every member of the comparison space satisfies that linear block identity by construction. On the source the two word modules $V_1\otimes V_2$ and $V_3^*$ are therefore isomorphic via $A$. Combining equality of their multiplicity rows with the reference block identity and the word relations gives
$$
 (\det X_1)^v(\det X_2)^u\det X_3=\det B/\det A .
$$
All triples satisfying this equation occur. Choose $X_1,X_2$ freely and solve for $Y_3$. On the source, varying one of $X_1,X_2$ at a time generates all homogeneous solutions by automorphisms fixing the other mode. Thus the lower and upper subgroups coincide. In particular the test succeeds for arbitrarily large $u,v$. The projections of the self algebra to the first two modes contain all invertible matrices, which span the full matrix algebras. Indeed elementary off-diagonal matrices are differences of units, and their products supply the diagonal matrix units. Thus the inverse rank can be quadratically large despite success. This illustrates the benefit of using actual composition relations together with realized determinant corrections.

## 2. A precise restriction on change-of-field methods

Over an odd finite field choose a nonsquare $\lambda$. Use the pencil
$$
 A(x,y)=\operatorname{diag}(x,y,y,x+y,x+y,x+y).
$$
Its self maps on the label must be scalar by the three distinct multiplicities in its formal determinant. Make a target by applying the label change $\operatorname{diag}(\lambda,1)$, identity on the matrix input, and a diagonal output change of determinant $\lambda^{-3}$. In the convention $h A(v)g^{-1}=B(fv)$ this means defining $B$ by that equality using precisely the given maps.

No determinant-one transporter exists over the base field, as the first determinant of every comparison is $\lambda$ times a square. Over the quadratic extension choose $\mu^2=\lambda^{-1}$. Compose the indicated comparison with the source automorphism $(\mu I_2,I_6,\mu I_6)$. Its determinant triple is $(\mu^2,1,\mu^6)$, exactly cancelling the three determinants. Thus special-linear decision changes over this extension.

It follows that an algorithm whose **entire transcript** is invariant under extension cannot work uniformly on both fields. For instance field operations with prime-field constants, fixed-pivot linear algebra and equality tests preserve the transcript, as do oracle tests known to be stable under that extension. This does not rule out using a field-dependent operation, or an ordinary TI comparison that itself changes answer upon extension. Nor does it constrain a method designed for just one fixed field. The explicit example avoids any general assertion about stabilizer schemes.

## 3. Which bilinear arguments transfer?

* **Linear consequences and inverse constraints.** The transporter equations are structured quadratic systems. They compose, and reversing an arrow is linear in the augmented variables. This is what makes the filtered spaces into algebras and modules. It is also what permits the quantitative obstruction count in the width bound. An arbitrary bilinear feasibility instance carries no such composition law.
* **Cancellation and fixed patterns.** A product of generators in a three-step representation records evaluation of a bilinear map. Repeated elementary summands enforce exactly the desired identifications. This is a positive use of bilinear encoding, with an explicit proof of both implications and of determinant preservation.
* **Counting, universality and arithmetic.** A nonempty transporter set is a coset, so its projection to determinants is an affine subgroup. General bilinear solution sets need not have this property. For example over $\mathbb F_5$ the equation $xy=0$ has nine solutions in a group of additive order $25$, impossible for a coset there. On the other hand every finite-field tensor instance is decidable by finite enumeration. Undecidability results involving unbounded integral solutions, function rings or arithmetic on a fixed infinite object cannot directly imply undecidability here. A polynomial-time equivalence requires control of input lengths and preservation of the specific constrained answer. No unproved number-theoretic hypothesis is needed for these results.
* **Invariants and canonical forms.** A complete invariant of the ordinary orbit agrees identically on all target translates of a given source. By the realization theorem these can have different answers for the special-linear question. Thus a method using only the two ordinary orbit invariants and the format is insufficient. Comparing auxiliary objects constructed from both presentations is a different access model. The exact character-query lower bound likewise leaves access to the coefficients unrestricted outside its model.

The most direct next target is the action on a surviving large simple label constituent. The scalar of interest is the norm of its determinant with the indicated multiplicity, possibly combined with other such scalars. Even there the actual target is the image on the transporter coset. A new relation between constituent determinants or a new source of realized self maps can remove the ambiguity without identifying the full constituent action.
