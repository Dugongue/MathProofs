# Simultaneous observation with maximal rank on every stack

There is a stronger rank requirement than constant rank on every individual direction. For $`T:Z\to\operatorname{Hom}(W,V)`$ ask that **for every subspace** $`H\subseteq Z`$ the map $`W\to H^*\otimes V`$ have rank $`\min(\dim W,(\dim H)\dim V)`$. The construction here satisfies this requirement. Its prescribed isomorphism tests are on coordinate observations.

**Theorem 4.** Fix $`n\ge3`$ and an increasing diagram of finitely generated ideals $`J_C\subseteq k[x]`$ indexed by subsets of $`n`$ observers, zero for $`|C|\le2`$. Over an algebraically closed field of arbitrary characteristic there is one split affine-linear system $`T(x)`$ and a single reference $`T_0`$ with $`n`$ coefficients. For both systems, everywhere on the parameter space,

* $`\dim W : \dim V = 5 : 3`$. Every nonzero combination is onto and every stack on at least two independent directions is injective.
* All pencils on independent pairs lie in one equivalence class, across all planes and parameters.
* Under arbitrary changes of the three bases, including full mixing of observed coefficients, the reduced orbit closure of the reference on coordinate set $`C`$ pulls back to exactly $`J_C`$. Over every commutative $`k`$-algebra, isomorphism to this observation is equivalent to vanishing of $`J_C`$, with a universal isomorphism over the solution ring.

Consequently even observing the rank of the stack on **every** linear subspace carries no information about the input. Two common coefficients give arbitrary increasing diagrams zero at the empty coalition by adjoining those two coordinates to each nonempty label. The directions used for the tests are fixed before changing bases.

The proof uses [the auxiliary tuples](Rigid.md) constructed separately. Their properties are recorded there with proofs. We use the dual convention, so a coefficient matrix goes from a smaller to a larger space. This interchanges the two matrix factors and does not change the equivalence problem.

## Step 1. Encoding differences of directions

For each label $`D`$ of size $`d\ge3`$ first use an independent variable column $`p_D`$ with as many entries as generators desired. We describe a family polynomially equivalent after substitution to a split affine one. Take a level-raising operator $`N(x)`$ for the column of generators as follows. Source and final spaces are $`k`$ and the column space. Use copies of their sum with scratch coordinates as interiors. Start by including the source, end by projecting onto the final space. Between these use elementary additions, one per arrow, sending the input along fresh scratch positions multiplied successively by the factors of each monomial, and adding the result times its coefficient to the designated output. Constants use the source directly. Include unused additions displaying every $`x_i`$ on private positions. The adjacent arrows of this chain form a strictly triangular matrix in reverse level order.

Transport interior bases by the remaining interior products so all interior maps become identities. The first arrow now has components $`(1,c(x),p_D(x))`$ with $`p_D(x)`$ the column of generators. An interior shear subtracts the scratch component using the source. Write $`N(p_D)`$ for the normal model with first arrow $`(1,0,p_D)`$ and all other arrows as just described. The affine operator is similar to $`N(p_D(x))`$ by polynomial changes with polynomial inverses. The terminal power of length the number of arrows has just the column $`p_D`$. At $`p_D=0`$ the derivative in any nonzero column direction is therefore **not** tangent to conjugation, since that power is zero along the entire zero-model orbit. Also scaling $`p_D`$ by any nonzero scalar is induced by a change of the final space and its interior copies.

Let $`L\subset k^n`$ be the hyperplane of coordinate sum zero, and $`L_C=L\cap k^C`$. The space $`L_D`$ has dimension $`d-1`$ and $`L_C\cap L_D=L_{C\cap D}`$. Construct a system $`Q`$ on $`L`$ for this label.

* If $`d\ge4`$, use the unmarked core in [Supports](Supports.md) on $`L_D`$ with the pair $`X=N(p_D),Y=0`$ and zeros at all later positions. Extend by free columns on the complement as in that proof. Only the first two inclusions and the two changes of presentation are needed. No spectral condition on $`X`$ is used.
* If $`d=3`$, take on $`L_D`$ the square pencil $`aI+bN(p_D)`$, choosing the first coordinate functional $`a`$ nonzero on each of the three coordinate-difference lines. Such a functional exists over the infinite field. Extend by free columns, meaning that the stack on $`L`$ has column space the original column space plus all columns annihilating $`L_D`$ in a chosen splitting.

If $`D\not\subseteq C`$, the restriction of $`Q`$ to $`L_C`$ is equivalent to a fixed surjective stack. Indeed the free columns span all columns vanishing on the intersection $`L_{C\cap D}`$. On that intersection the core stack is onto by the proper-restriction argument, or by invertibility of $`aI+bN`$ when $`a\ne0`$ since $`N`$ is nilpotent. The trivialization is polynomial by the splitting in Theorem 1 or the finite geometric series for this pencil, followed by elimination with the free columns.

If $`D\subseteq C`$, the infinitesimal variation of $`Q|_{L_C}`$ at $`p_D=0`$ in a nonzero direction is not tangent to strict equivalence (fixed coefficients). Restrict further to $`L_D`$ and discard the common zero source columns. An infinitesimal row and column change on the enlarged tuple restricts to such a change on its nonzero columns. In the pencil case the identity arrow forces conjugation. In the other case the two changes of presentation are reversible over the dual numbers by the same free kernel and quotient charts, so an infinitesimal equivalence induces one of the first two inclusions and the given pair, hence conjugation of $`N`$. The terminal power rules this out. Equivalences of the original operator always lift by these same charts. All these systems depend affinely on $`N`$, with an affine left inverse on the core.

## Step 2. Making every stack maximal

Denote the domain and target of $`Q`$ by $`S,T`$. Choose $`z_i=e_i-e_1\in L`$ and put $`Q_i=Q(z_i)`$. On $`T\oplus S`$ set
```math
 A_i=\begin{pmatrix}I&Q_i\\0&I\end{pmatrix}.
```
On a nonempty coordinate observation choose any base index $`j\in C`$. Right multiplication by $`A_j^{-1}`$ subtracts $`Q_j`$ from all the upper blocks. The differences now display exactly the tuple on the basis $`e_i-e_j`$ of $`L_C`$ for $`i\ne j`$. These are polynomial basis changes, also for varying parameters.

For the tuple of [Lemma 5](Rigid.md), write $`C_i:k^{3b}\to k^{5b}`$. Replace the $`n`$ arrows by
```math
 T_i=C_i\otimes A_i .
```
Take the direct sum over the labels, and also include the fixed summands of Lemma 6 in [Rigid](Rigid.md). These operations retain a split affine embedding when the original affine operators are used. Indeed one recovers every $`A_i`$ from a nonzero entry of $`C_i`$, then $`Q`$ by differences, then the original matrix. Use a zero generator for any empty list if necessary. The reference uses $`p_D=0`$ throughout.

On any subspace the dual stack is block triangular with diagonal copies of the corresponding auxiliary dual stack. The latter is injective on lines and onto on planes and larger spaces. Both properties persist under block triangular extension, proving the maximal-rank formula. On a plane every diagonal pencil lies in the same open orbit for its size. The triangular pencil specializes to the diagonal one by rescaling the two blocks. Since the diagonal pencil lies in an open orbit, the original is in that orbit too. This proves the pencil statement including oblique planes. Hidden-label changes of bases of $`Q`$ lift to the blocks using the differences and common diagonal changes on $`T\oplus S`$.

## Step 3. Detecting every first-order direction

Fix $`|C|\ge3`$. Work first in independent column variables, setting hidden ones to zero using their polynomial trivializations. Normalize by a base index as above, writing $`Q_j=0`$. At the reference any infinitesimal equivalence of the whole system has scalar coefficient mixing modulo strict basis changes, by its diagonal equations on the fixed summands of Lemma 6. The same holds for an infinitesimal equivalence to a varying family since these summands have zero derivative. Off-diagonal blocks of infinitesimal changes between direct summands do not enter diagonal equations. Absorb the scalar by a strict change.

Within a varying summand write the derivative as $`Y T_i-T_i X`$ with source and target endomorphisms $`X,Y`$ in two-by-two blocks. Suppress identities on the multiplicity spaces. The lower left equation is $`Y_{21}C_i=C_i X_{21}`$, so the two blocks are identities on the auxiliary spaces tensored with the same map $`F:T\to S`$ by Lemma 5. The upper left and lower right equations now read
```math
 Y_{11}C_i-C_i X_{11}=C_i\otimes(Q_iF),\qquad
 Y_{22}C_i-C_i X_{22}=-C_i\otimes(FQ_i).
```
Apply the rescaling assertion of Lemma 5 entry by entry in the multiplicity indices. The right multipliers are constant in $`i`$, hence zero by the base index. Both diagonal pairs are consequently identities tensored with respective maps $`G_T,G_S`$. The upper right equation becomes
```math
 Y_{12}C_i-C_iX_{12}
   = C_i\otimes(\dot Q_i-G_TQ_i+Q_iG_S).
```
Again the multiplier is independent of $`i`$ and zero at $`j`$. Thus the variation of the difference tuple is tangent to strict equivalence, which Step 1 excludes unless $`\dot p_D=0`$ for every visible label.

## Step 4. From tangents to ideals

The strict stabilizer is smooth since it is the open invertible part of the linear space of pairs satisfying the intertwining equations. The full stabilizer contains the strict one times an independent one-dimensional scalar coefficient group compensated on the target. Its tangent space has exactly this dimension by the fixed summands. Equality of dimension and tangent dimension proves smoothness at the identity, and translations give smoothness throughout. The orbit map is therefore separable, and the orbit tangent is exactly the space of infinitesimal changes just used. Equivalently the differential has dimension equal to the orbit dimension and the reduced orbit is smooth. The orbit is open in its reduced closure.

Let $`I`$ be the inverse ideal of this closure in the independent visible column space. Step 3 gives zero tangent space at the origin, so the linear parts of $`I`$ span all linear forms. The ideal is homogeneous. Indeed simultaneous scaling of the columns by a nonzero scalar is induced by changes of bases of the normal operators, lifting through each presentation and the tensor blocks. In these models the lifts can be chosen regularly in the parameter variables, using the explicit free kernel and quotient frames. Thus substitution preserves the invariant ideal in both directions. Over the infinite field invariance under scalar dilations implies homogeneity by coefficient extraction. Hence $`I`$ is the full ideal of the origin.

Substitute the specified polynomial columns and undo the polynomial basis changes. The inverse ideal becomes $`\sum_{D\subseteq C,\,|D|\ge3}J_D=J_C`$. Modulo this ideal all visible normal models are identical to the reference and all hidden ones are polynomially equivalent to constants. These give an explicit isomorphism over the quotient. Conversely the orbit equations are identities on the generic invertible changes and so hold for actual changes over any commutative $`k`$-algebra. This proves Theorem 4, including the cases of at most two coefficients by the hidden-label argument. No claim about the isomorphism rule for noncoordinate observations of dimension at least three is needed for the global rank statement.
