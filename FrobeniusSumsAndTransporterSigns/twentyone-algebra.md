# Exact Frobenius sums from transporter spans in defining characteristic

Work over $k=\mathbb F_3$. The Frobenius extraction (F) at a ternary target is the finite sum of a weight over genuine comparisons. For example inserting a determinant filter restricts the comparison set, while inserting the product of entry parameters gives its weighted enumerator. We address this sum even when every nonempty sign fiber has cardinality divisible by three.

**Theorem.** Under the adaptive covering hypotheses of adaptive comparison (A), with mixed comparison terminals, one can evaluate deterministically with ordinary TI
$$
\sum_{g\in X} f(g)
$$
for the comparison set $X$ restricted by any polynomial list of prescribed determinant products. For fixed degree one can sum all monomials in forward and inverse entries and observed determinant products simultaneously in polynomial time. More generally $f$ can be an arithmetic circuit of arbitrary degree on these entries and signs, with cost polynomial also in the largest intermediate compressed rank on the genuine restricted comparisons. The bound applies to specialization of the entry parameters over extensions of polynomial degree. If the cover is unnecessary and the mixed theorem applies directly, no TI decisions are needed.

The calculation never divides by a kernel size or a fiber size. The next transfer result works without an adaptive cover, including for arbitrarily large matrix groups with suitable projected information.

## Transfer from any subgroup of index prime to three

For a finite group $H$ acting on $V$ write $S_H=\sum_{h\in H}\rho(h)$. For a set of maps between two spaces use the analogous sum. Keep the trivial representation alongside any action when computing spans. This gives both the linear span and the affine span, the latter by setting the trivial coordinate to one.

**Transfer lemma.** Suppose $K\le H$ has index $j$ prime to three. The affine span of $\rho(H)$, the operator $S_K$ and $j\bmod 3$ determine $S_H$ by linear algebra. Neither generators of $H$ nor normality of $K$ are required.

For each basis vector $y$ solve for $v$ satisfying
$$
v-y\in [H,V]=\sum_{h\in H}(\rho(h)-I)V,\qquad
S_Kv\in V^H.
$$
Both spaces are computed from any affine spanning list. Existence follows by taking, only in the proof, the sum of $\rho(h)y$ over representatives of the sets $Kh$, divided by $j$. Its image by $S_K$ is $j^{-1}S_Hy$. For every solution we have
$$
S_Hy=S_Hv=j S_Kv.
$$
The first equality uses annihilation of the difference space by $S_H$. The second uses the sets $hK$ and invariance of $S_Kv$. This proves uniqueness of the answer.

For a subgroup of arbitrary index a different rule applies. For each set $hK$ one may take **any** matrix $A$ in the affine span of any nonempty subset of its maps. Then $A S_K$ equals the sum over $hK$, since all its actual maps give this same product. Add these products over the cosets. In particular a cross-torsor sum is any one affine representative times the source group sum. The representative itself need not be invertible.

**Vanishing test.** If the three-part of $|H|$ exceeds $\dim V$, then $S_H=0$ on $V$. Indeed for a Sylow three-subgroup $D$, nonzero $S_D y$ would make the map $k[D]\to V$ sending $a$ to $ay$ injective. Every nonzero submodule of the regular module contains a nonzero fixed vector and hence the group sum up to a scalar. To see the fixed vector assertion, a central element of order three has nonzero fixed space by nilpotence of its difference from identity. Induct there on the quotient group. Thus $\dim V\ge |D|$ would follow. Decomposition into cosets now gives the claim. The statement concerns a sum in $k$ and gives no emptiness test.

## Actual sums at a fixed projection

Use the notation and hypotheses of exact spans (E). At a specified feasible projection $f$ to the matrix factors, after pulling back the reference the entire fiber is
$$
u_y^{-1} Q\, C_f\, f u_x,\qquad C_f=t_0 A .
$$
Here $Q$ is a normalized pure radical stabilizer with the ordered list of radical normalization (R). The field coset is specified by multiplicative equations. All factors are as in the span proof. Every pair $(q,t)\in Q\times C_f$ occurs exactly once by the semidirect product decomposition.

On original vertices, duals, determinant lines and fixed tensor powers, one can sum the factors separately. More generally on an auxiliary vertex forced by subquotients, use only the genuine target automorphisms $u_y^{-1}q u_y$ and genuine comparisons $b(t)=u_y^{-1}t f u_x$. These have induced matrices even if the separate normalizing factors do not. Write $L_i$ for the action of the conjugated ordered generators of $Q$. By the unique ordered digits in that list, the sum on the fixed fiber is
$$
\left(\prod_i (I+L_i+L_i^2)\right)
\left(\sum_{t\in C_f} \rho(b(t))\right).
$$
The product order is the digit order. The generators need not have order three.

For the second factor use the local field expansion from exact spans (E), $\rho(b(t))=\sum_i \phi_i(t) M_i$. Each function is a monomial in embedded field variables times constants. Keep just the terms whose function is constant on the coset. Replace these functions by their known constant values and multiply the resulting matrix by $|C_f|$ reduced in the coefficient field. Indeed every other term sums to zero by translation in $A$ by an element with nonidentity character. The count and constant values use the field calculation (K). The answer is in the original coefficient field by construction. For fixed powers one may simply do this in the field eigenbases. For compressed vertices each surviving constant lies in the local value field of its term, so one may sum by the compatible linear retractions of the exact span proof.

## Projected groups of arbitrary size

Write $B=\pi(H)$ for the projected source group and $K=\ker(\pi|_H)$. The previous calculation over identity gives $S_K$. The exact span theorem supplies the affine span of the whole source action given generators of $B$. For every specified $b\in B$ it also supplies an affine representative of the fiber over $b$. The same applies to one feasible cross-projection.

If $B$ has a supplied chain down to identity with polynomial total transversal length, go up this chain through the inverse images in $H$. At each step sum over an explicit transversal using the arbitrary-index rule. For the mixed theorem such a chain is obtained by fixing successive points of the faithful permutation domain, using the stabilizer tables of mixed comparison (M). Each permutation representative retains its matrix coordinates by the faithful action. The main calculation uses only the already computed sum on the subgroup and one affine representative per transversal element.

There is another sufficient hypothesis with no bound on the matrix dimensions. Suppose given the order of $B$ and generators of a Sylow three-subgroup $D$ of $B$, in addition to the projected generators and cross-projection. If $|D|>\dim V$, the vanishing test already applies to $H$. Otherwise enumerate just $D$ by closure under its generators. Sum over these $|D|$ sets above $K$ to obtain $S_{\pi^{-1}(D)\cap H}$. Apply the transfer lemma with index $[B:D]$. In particular for $3\nmid |B|$ the order modulo three suffices and no Sylow information is needed. This proof permits a nontrivial three-part in the kernel throughout. These hypotheses on projections are sufficient conditions, without an algorithm here to obtain them on general inputs.

## Polynomially many adaptive paths

At a feasible node with children as in the adaptive theorem, the nonempty child sets are right torsors for the same subgroup of the node's source group. Intersect with the prescribed sign conditions. All surviving children are again right torsors for one subgroup, obtained by intersecting with the kernel of the sign conditions. Their feasibility can be tested by applying the counting part of the adaptive theorem to the child's remaining cover. This uses only polynomially many extra complete paths provided the cover hypotheses hold on these calls. Equivalently one can require a cover directly on the restricted sets with an available feasibility test.

Retain one main path. For each other successful child of a main node complete one successful path to a terminal, recording its nonempty restricted comparison set $Z$. Write $Y$ for the main terminal. There are at most the sum of the main branching numbers many alternatives. Fix in the proof only some $y\in Y$. At a main node write $H_i$ for its restricted source group and $H_{i+1}$ for the next one. The main child is $y H_{i+1}$. Each alternative supplies a nonempty subset $y^{-1}Z$ of one left coset of $H_{i+1}$ in $H_i$. If the first factor varies in $Y$, its inverse differs from $y^{-1}$ by **left** multiplication by an element of the terminal group. Such a variation need not preserve that coset when $H_{i+1}$ is not normal. We use a common first factor across the entire transversal.

Take a single affine representative $A$ of $Y^{-1}$. For each successful child, including the main child with $Z=Y$, choose any affine representative $B_Z$ of $Z$. Then the correct update is
$$
S_{H_i}= A\left(\sum_Z B_Z\right) S_{H_{i+1}}. \tag{1}
$$
For a genuine common first factor $y^{-1}$ the products $B_Z S_{H_{i+1}}$ are the sums of the entire children, independent of the representatives. Their sum is the sum of the entire node. Every $y^{-1}$ from $Y^{-1}$ sends this node to $H_i$. Taking any affine combination proves (1). The formula requires no independence assumption on the choices of possible first factors.

Start at the main terminal with its source group sum computed above and use (1) back to the root. Left multiplication by any affine representative of $Y$ then gives the desired cross-sum. All these operations restrict to the original vertices and any functorial constructions on them. Unique lifts of terminal comparisons ensure that counting auxiliary maps introduces no extra multiplicities.

## Weights and exact circuit compression

For fixed-degree moments use a trivial coordinate, all primal and dual matrices and the observed determinant lines, padded to the desired tensor power as in the exact span theorem. Taking the corresponding entries of the sum gives all the requested sums, including the constant count reduced modulo three. Observed determinant products are separate from sign conditions imposed on the data.

For the circuit version compress each gate on the **whole restricted root category** of genuine maps. We detail why the required category is available even though only polynomially many terminal paths have been retained. For each current direct sum of vertices take the terminal spans of $Y,Z$ and their inverse sets by fixed-projection and projected-group closure in the exact span theorem. In the inverse direction one can equivalently solve on the reversed terminal objects. To implement this in a reference coset, first pull back the target and then reverse inside the same matrix group, undoing the reference in the appropriate slot. The resulting maps are genuine reverse maps of the restricted root.

Products of spans give spans of products of sets by bilinearity. The sets $Y^{-1}Y$ and $Y^{-1}Z$ for all recorded alternatives generate the entire restricted source group. All are contained in it, and for one fixed $y\in Y$ they contain representatives for every alternative coset at its level. Upward induction proves generation. Closing under multiplication thus gives the true source span. Composing with the spans of $Y$ and $Y^{-1}$ gives both cross-spans and the target span. Here the extra products from varying the first factor are harmless, since only generation is required.

Apply the two-sided subquotient construction of gate compression (C) to this category. At each gate the source vector generates a span under maps out of the source, and the quotient removes the common kernel of all continuations evaluated at the output covector. These operations use only the four matrix spans. The dimension is the rank of the bilinear pairing of incoming and outgoing maps by the gate coefficient. Every subquotient is respected by all maps used in the terminal families, since all are genuine root maps in the appropriate direction. This includes the main terminal source stabilizer. Propagate the subquotients through each fixed family by the local function expansions and translation generators in the exact circuit proof (E). Each terminal projection calculation uses only polynomially many such families. With small permutation factors the input lists for the projected sums are polynomial as well. Tensor products and direct sums before each compression have polynomial dimension in the preceding ranks and input dimensions.

For coefficients over an extension $E/k$ of degree $e$, use $E$-linear spans, restrictions and quotients. In the local function expansion, normalized terms are permuted by the $3^e$ power because the matrices take values over $E$. An orbit of length $a$ thus has coefficient matrices and function values in a field of degree $ea$ over $k$, with $a$ at most the vertex dimension. In the merging argument choose all local output fields to contain $E$ and use the same tower retractions. Linear equations over $E$ can be expanded in local field bases over $E$. The variable fields and coset membership conditions remain the original ternary ones. This gives polynomial overhead in $e$.

At the final gate write the coefficient as $\ell \rho(g)v$ and apply $\ell$ and $v$ to the cross-sum. In particular the specialized weight
$$
\prod_j \sum_{\alpha\in k} z_{j,\alpha}\big(1-(u_j-\alpha)^2\big)
$$
for forward entries $u_j$ has a circuit of polynomial size. The cost also depends on the ranks of its intermediate gates. A small final rank alone does not suffice. The theorem concerns evaluation, without a bound on the size of the expanded enumerator or a claim that a vanishing specialization proves emptiness.

## Limits

The transfer lemma reduces the part of a finite sum outside a Sylow subgroup to two linear conditions, once the affine span and the index residue are known. On unrestricted inputs those spans may themselves encode a hidden comparison. In particular on a singleton fiber the affine span of the original action is already the desired matrix. No unrestricted construction of these spans, of successful adaptive refinements or of polynomial ranks for arbitrary specialized weights is proved.

## Sharp lower bound for every weight preventing cancellation

Let $X$ be any nonempty comparison fiber with source group $H$, over $k$ or with weights over a finite extension $E/k$. Here use the actual unrestricted representation rank of a scalar function $f$ on $X$. After choosing a comparison to identify $X$ with $H$, this is the rank over $E$ of the matrix
$$
(f(gh))_{g,h\in H}.
$$
The choice only permutes rows. This rank equals the minimum dimension of a realization $f(g)=\ell \rho(g)v$. Indeed any such matrix factors through that representation. Conversely take the space of functions spanned by $g\mapsto f(gh)$ as $h$ varies, with the right translation action on functions, initial vector $f$ and evaluation at identity.

**Sharp bound.** The least possible rank of a weight with $\sum_{g\in X}f(g)\ne0$ equals the dimension of the projective cover of the trivial $E[H]$-module. In particular this is at least the three-part of $|H|$. The bound applies at the output of exact gate compression regardless of the arrangement of the preceding arithmetic circuit. The minimum is over all weights without a circuit-size restriction.

Put $R=E[H]$, write $\epsilon$ for augmentation, and $N=\sum_{h\in H}h$. Take a primitive idempotent $e$ with $\epsilon(e)=1$, obtained in principle by decomposing the identity into primitive orthogonal idempotents. Both $Re$ and $eR$ have simple top, the trivial module by augmentation. To recall the elementary reason, modulo the nilpotent radical a primitive idempotent remains primitive, since a nontrivial decomposition there would lift inside the corner by taking sufficiently high powers of three of an idempotent lift and its complement. In the product of simple matrix rings such an idempotent gives a simple one-sided ideal. Thus $Re$ is the projective cover in question.

The coefficient-of-identity pairing $(a,b)\mapsto \operatorname{coeff}_{1}(ab)$ identifies $Re$ with the dual of $eR$. Indeed the pairing on $R$ is perfect and symmetric, and for a first argument in $Re$ one can replace the second argument by its left product with $e$, with the dual observation for the other side. Consequently the socle of $Re$ is the dual of the simple top of $eR$. It is precisely $EN$, since $Ne=N$ and $hN=N$. Every nonzero submodule contains a simple submodule, hence contains $N$.

If $\ell \rho(N)v\ne0$, the map $Re\to V$ sending $a$ to $\rho(a)v$ is injective, since its kernel misses $N$. Conversely on $Re$ take $v=e$ and a functional nonzero on $N$. This attains the bound. The three-part estimate follows from the vanishing test. Every function on the finite fiber can be interpolated by products of ternary entry indicators and linear combinations, though the resulting expressions may be very large.

### A polynomial-size Sylow subgroup can still force superpolynomial rank

For a positive integer $s$ let $q=2^{6s+1}$ and $L=\mathrm{SL}_2(\mathbb F_q)$. Its order is $q(q-1)(q+1)$ by counting first columns and determinant-one completions. Since $q\equiv2\bmod 9$, its three-part is exactly three. Every nontrivial action of $L$ on an $E$-space has dimension at least $q-1$. Indeed the upper unipotent subgroup is elementary abelian of exponent two and splits into sign characters in the representation. If it acts trivially, so does the lower unipotent subgroup by conjugacy, and elementary elimination generates $L$ from these two subgroups. Otherwise all $q-1$ nontrivial characters occur. Diagonal conjugation scales the additive parameter by all nonzero squares, which exhaust $\mathbb F_q^\times$, and acts freely on the nontrivial characters since multiplication by any nonzero scalar difference is onto. The projective cover above has nontrivial action because $N$ acts nontrivially there while $3\mid |L|$.

For $H=L^s$ the dimension of the trivial projective cover is the product of the individual dimensions. Indeed take the tensor product of the chosen idempotents. Its corner algebra is the tensor product of the individual local corners with residue field $E$, hence local again. The sum of the ideals from individual radicals is nilpotent and the quotient is $E$. Thus this idempotent is primitive with augmentation one, giving the dimension formula.

Realize $H$ by $s$ separately named copies of the coordinate algebra $k^L$ with pointwise multiplication and all named right translations. An algebra automorphism permutes the primitive coordinate idempotents. Commuting with every right translation forces precisely a left translation. Thus the self-comparison group is $H$, with explicit diagram length polynomial in $s$ and $q$ and at least $q$. The Sylow order $3^s$ is polynomial in that length, while every weight with nonzero sum has rank at least $(q-1)^s$, superpolynomial in the length. For instance entry parameters selecting the identity have nonzero sum, even though the distinguished comparison is known. This is a limitation of representing a noncancelling weight on the whole fiber. It does not obstruct evaluation by another method or by refining the fiber before choosing a weight.
