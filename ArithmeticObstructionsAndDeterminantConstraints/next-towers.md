# A single ordinary isomorphism test for norms down nonnormal towers

## Result

Let $K$ be a number field. Consider multiplication tensors of finite étale $K$-algebras, allowing independent changes of basis in all three modes. For each field factor $L$ take a tower
$$
K=L_0\subset L_1\subset\cdots\subset L_t=L.
$$
Let $M_i$ be the normal closure of $L_i/L_{i-1}$ **over the preceding field**. The relevant size parameter is the sum of the degrees $[M_i:K]$ over all steps and factors, together with the input dimension. There is a single ordinary three-tensor isomorphism test over $K$, of polynomial size in this parameter, for any prescribed determinant triple. Explicit tower presentations include the embeddings of each step in its relative closure. No normality is required of a step or of the whole tower.

In particular the reduction has polynomial size for **all solvable normal closures**, even of superpolynomial degree. Over number fields the solvable case admits deterministic polynomial-time construction from the tensors. More generally the size assertion permits nonsolvable steps with small relative closures. The same construction tests simultaneous monomial equations in norms with shared unknowns.

The starting point is the Galois norm construction in *Norm chains: special-linear isomorphism of Galois multiplication tensors reduces to ordinary isomorphism*. Its single overfield can be replaced by independent relative closures because the intermediate unknowns can be transported through linear inclusions. We give the entire construction.

## Field-valued unknowns

For every occurrence of a field $D$ use a vertex equal to its underlying $K$-space. Force its isomorphism to be multiplication by an unknown $u_D\in D^\times$ by including the linear endomorphism given by multiplication by a primitive generator. The commutant consists exactly of multiplications, as is seen by applying a commuting operator to polynomials in the generator evaluated on one. Distinct vertices can carry independent unknowns in the same field.

A mark one on the source and $c$ on the target pins an unknown to $c$. An embedding as a linear arrow forces the target unknown to be the image of the source unknown, by evaluating at one. Multiplication as a bilinear arrow forces the output unknown to be the product of its inputs, again with sufficiency by commutativity. These statements use only $K$-linear and $K$-bilinear maps.

For one step introduce unknowns $u_i$ in $L_i$ and $u_{i-1}$ in $L_{i-1}$. In $M_i$ take the images of $u_i$ under the $[L_i:L_{i-1}]$ embeddings fixing $L_{i-1}$, and multiply them successively. Require the product to be the image of $u_{i-1}$ under the given inclusion. This enforces exactly
$$
u_{i-1}=N_{L_i/L_{i-1}}(u_i).
$$
Use the **same vertex** for this output and the input of the next step down. Transitivity gives $u_0=N_{L/K}(u_t)$. There is no need to identify the two relative closures on either side of an intermediate vertex. Concatenate products at ground level over any list of factors. Negative exponents use an inverse variable with product one, and binary powering uses linearly many gates in the bit length. Sharing the original unknowns across equations preserves all correlations.

## One ordinary tensor

Here are details ensuring that the number of relation types stays bounded. Give every port of every gate its own copy of its variable vertex, including the output port, and link all copies of each variable in a directed path by identity arrows. Include isolated vertices if needed. Use their direct sum $W$, and a coordinate algebra $K^b$ with one idempotent per copy, acting on $W$ by projections. Include the algebra product and the linear shift sending the $j$-th idempotent to the next and the last to zero. An algebra automorphism permutes the idempotents and commutation with this shift forces the identity. Thus the map on $W$ preserves every copy.

Use one block diagonal endomorphism for the primitive generators, one sum of path arrows, one sum of embedding arrows, one sum of multiplication gates, and one vector for all marked ports. In each sum the relations recover separately by projecting to their individual ports. Hence the resulting signature is constant. All maps have order at most three. Apply Chen, Grochow, Qiao, Tang and Zhang, [Theorem 4.1](https://arxiv.org/pdf/2306.03135), to obtain a single ordinary three-tensor pair. Before this last reduction a step costs $O([L_i:L_{i-1}][M_i:K])$ total dimension. In particular costs add across levels.

## From raw tensors to the equations

Use the convention $S(fx,gy)=hT(x,y)$. For an isotope of étale multiplication, fixing the first input to a generic vector gives an invertible slice, and likewise for the second. These can be chosen deterministically. The bad vectors are a union of at most $n$ proper hyperplanes over a splitting field in dimension $n$, by diagonalizing the algebra. The moment curve $(1,t,\ldots,t^{n-1})$ therefore has at most $n(n-1)$ bad parameters. For such choices $a,b$ write $R_b x=T(x,b)$ and $L_a y=T(a,y)$. The product
$$
x\circ y=T(R_b^{-1}x,L_a^{-1}y)
$$
on the output has unit $T(a,b)$ and is isomorphic to the original algebra, since in field coordinates it is multiplication divided by the product of the two fixed input elements. The maps $R_b,L_a,I$ transport the input to this product. If testing an unpromised second input, reject failure to find slices or to recover a commutative associative unital algebra with nonsingular trace pairing.

Identify the recovered algebras with a common product $A$ or reject if they are nonisomorphic. Compose the source and target identifications with the desired transporter, multiplying the prescribed determinants by the corresponding target-to-source determinant ratios. Call the adjusted triple $(x,y,z)$. Every autotopism of multiplication has the form $(a\sigma,b\sigma,ab\sigma)$ with $a,b$ units and $\sigma$ an algebra automorphism, by substituting the unit in each slot. Thus the exact conditions are
$$
xy/z\in\det\operatorname{Aut}_K(A),\qquad
z/y,\ z/x\in\prod_{L\mid A} N_{L/K}(L^\times).
$$
Here the product runs over field factors. The first test is a sign test since automorphisms permute the geometric factors. It suffices to inspect each field automorphism and the swaps of isomorphic factors, using a common model for equal factors. The other two tests are independent copies of the construction above. An immediate rejection can use a zero versus nonzero ordinary tensor pair.

## Why solvable closures suffice

Take a maximal chain of intermediate fields. Each relative extension is primitive in the sense of having no intermediate fields, so its relative normal closure acts faithfully and primitively on its embeddings. Its group is a section of the full solvable Galois group. By the Pálfy–Wolf bound a solvable primitive permutation group of degree $d$ has order at most $d^4$. Consequently every relative closure has ground degree at most $[L:K]^4$, and there are at most $\log_2[L:K]$ proper steps. This argument bounds the size independently of the choice of maximal chain.

For clarity on uniformity, use the classical [Landau–Miller solvability algorithm](https://www.sciencedirect.com/science/article/pii/0022000085900133) for its tower of minimal block extensions and polynomial-degree relative splitting fields. A minimal block containing a fixed root gives the top primitive step, and passage to the block system repeats on the lower field. The same argument works over a number field using factorization over number fields. Equivalently, over the current bottom field $F$ with top $L=F(\alpha)$, factor the minimal polynomial over $L$. Each factor represents an orbit of the point stabilizer on conjugates $\beta$. Solve the linear equalities $u(\alpha)=u(\beta)$ for $u\in F[X]$ of degree below $[L:F]$, in the corresponding factor field. The resulting subfield is the largest one on which those two embeddings agree. Every maximal proper intermediate field arises this way, by taking a different embedding over it. Pick a largest proper result and descend, retaining the same ambient top field for linear coordinates. For repeated descent one may precompute these principal subfields once over $K$ and intersect with the current field, since embeddings of a subfield extend to $L$. Store intersections by stacking the original linear constraints, avoiding recursive coefficient growth. Primitive generators of separable subalgebras are found by the same moment-curve argument applied to differences of embeddings. Standard polynomial-time number-field factorization and the bounded-output splitting-field algorithm of Landau give field matching, all field automorphisms and the relative closures with embeddings. This uses the classical polynomial bit-size presentations of those algorithms, not a dense presentation of the global normal closure.

## Separation from the single-closure bound

For an odd prime $s$ let $F/\mathbb Q$ be cyclic of degree $s$ (a subfield of a prime cyclotomic field). Choose a completely split odd prime and an element $a$ of valuation one at one place over it and zero at all the others by approximation. The $s$ conjugates of $a$ have independent square classes by those valuations. Thus $F(\sqrt a)$ has degree $2s$ and normal closure of degree $s2^s$, whereas the two relative closures have degrees $s$ and $2s$ over the ground field. The new construction needs only the latter. The argument gives no polynomial bound for arbitrary primitive nonsolvable extensions and leaves unrestricted special-linear to ordinary isomorphism open.

## A consequence for prescribed obstructions

Over a number field, take either algebra of the companion note on prescribing the full local-global obstruction. Suppose the two inputs are arbitrary isotopes of the same model, presented by their tensor entries, with no isotopies supplied. One ordinary test suffices to decide prescribed determinants, even when the local-global kernel is an arbitrary finite abelian group.

Indeed in any finite-dimensional associative algebra a generic unit can be found here by avoiding the vanishing of the residue coordinates of its commutative étale quotient. In both models the nonunits are exactly the union of the corresponding geometric hyperplanes, so the slice argument applies. The unital isotope is isomorphic to the model by associativity as in the companion note.

For the dual-number model recover the trace radical, its annihilator in the quotient, the complementary field and a section by the square-zero correction in that note. For the triangular model recover the center, commutator ideal and the two scalar actions and lift the ordered idempotents. These are linear operations apart from the stated polynomial correction and field matching. Bases of the radicals over the fields can be selected greedily by linear independence of their field multiples. This gives explicit identifications with a common model. The adjusted coordinates $(z/y,z/x,xy/z)$ then require membership in the norm group only for the third coordinate in the first model and for all three in the second. The extension is already Galois. Apply the simultaneous construction above. Thus realizing large arithmetic obstructions is compatible with a one-query ordinary reduction on these families.
