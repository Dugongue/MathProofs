# Algebra canonization by ranks of individual radical products

Let $F$ have order $q$ with fixed ordered coordinates. We consider finite-dimensional associative unital $F$-algebras by explicit structure constants. We allow a presentation of the semisimple quotient
$$
 A/J\simeq\prod_i M_{m_i}(K_i),\qquad K_i=\mathbb F_{q^{s_i}},
$$
with a quotient map and nilpotent kernel. Such a presentation is auxiliary. An isomorphism need not preserve it, nor any ordered list of simple factors. For split basic algebras we obtain the result directly from structure constants. For general background on obtaining quotient decompositions see [Rónyai, Computing the structure of finite algebras](https://www.sciencedirect.com/science/article/pii/S074771710880017X).

The key parameter measures the ranks of individual corner products. The dimension of the radical, its nilpotency index, matrix sizes in the quotient and dimensions of individual corners are unbounded. The argument uses [mixed tensor canonization](../RecursiveTensorRealizations/README.md) with support spaces enlarged by small coefficient algebras. It does not require an invariant choice of matrix units.

## 1. Statement

Take matrix-unit lifts and coefficient field lifts as in Section 2. Let $e_i$ be the first diagonal matrix unit of factor $i$. Put
$$
 V_{ij}=e_i J e_j,\qquad
 T_{ijk}:V_{ij}\times V_{jk}\longrightarrow V_{ik}
$$
with $T_{ijk}$ the multiplication. This is an ordinary three-slot tensor over $F$ with slots $V_{ij}^*,V_{jk}^*,V_{ik}$. Let $r$ be the largest singleton flattening rank of any such tensor, rounded up to at least one. Repeated spaces retain separate slots.

Use an intrinsic refinement of the colors $(m_i,s_i)$ of the simple factors. Repeatedly refine each color by the multiset over $j$ of its current neighbor colors and the two dimensions of $V_{ij},V_{ji}$ and by the multiset over ordered pairs $j,k$ of their colors and the three ranks of $T_{ijk}$. Sort descriptions canonically at each round, retaining the previous color, and stop when the partition stops splitting. Write $p$ for the largest final class size and $s=\max_i s_i$. The zero algebra is treated directly.

**Theorem 1.** There is a deterministic algorithm producing a canonical multiplication table, an isomorphism to it and generators of the full algebra automorphism group in
$$
 q^{O(p^6 s^4 r^2)} N^{O(1)}
$$
time for explicit length $N$, given the auxiliary quotient presentation. The result is independent of all choices of presentation, matrix units and field lifts. The same bound applies to split basic algebras from structure constants alone, with $s=1$.

Many different products can have low rank separately while jointly using an entire large space. The color multiplicity parameter is needed by the argument. No bound in terms of $r$ alone is asserted.

## 2. Corners and independence of choices

The kernel is the Jacobson radical since it is nilpotent with semisimple quotient. Use one fixed field model per degree, available for example by testing monic polynomials and identifying supplied models by a root search. This costs $q^{O(s)}$ times polynomial work.

Lift all diagonal primitive idempotents to a complete orthogonal family. A lift $x$ modulo a nilpotent ideal is corrected by $3x^2-2x^3$, since its idempotence error is divisible by $(x^2-x)^2$ and the residue is unchanged. Iterate in the complementary corner for each successive lift, using the remaining identity last. This works in all characteristics. Denote the lifts by $e_{ia}$ with $e_{i1}=e_i$. For each $a$ choose lifts of the two opposite quotient matrix units
$$u_{ia}\in e_{ia} A e_i,\qquad v_{ia}\in e_i A e_{ia}.$$
Correct $v_{ia}$ by multiplication on the left by $(v_{ia}u_{ia})^{-1}$ in its corner. Now $v_{ia}u_{ia}=e_i$ and $u_{ia}v_{ia}=e_{ia}$, since the latter is an idempotent invertible in its corner. Use $u_{i1}=v_{i1}=e_i$. Inverses modulo nilpotents use a finite geometric sum.

In $e_iAe_i$ lift a field generator with separable minimal polynomial $f$. Newton correction $x-f(x)f'(x)^{-1}$ doubles the ideal order of the error, since the derivative is a unit and all terms involved commute. This produces a unital copy $\phi_i(K_i)$. For degree one use the scalar copy. These constructions require polynomially many operations since the nilpotency index is at most $1+\dim A$.

Two such systems above the same quotient choices are conjugate by a unit in $1+J$. For a second system with primes, use
$$
 t_i=|K_i^\times|^{-1}
 \sum_{x\in K_i^\times}\phi'_i(x)\phi_i(x^{-1}).
$$
The scalar denominator is invertible. This element lies in $e'_i A e_i$, reduces to the first diagonal unit and intertwines the two field copies by reindexing the sum. Then $t=\sum_{i,a}u'_{ia} t_i v_{ia}$ reduces to one and intertwines the entire systems of matrix units and fields by multiplication. Thus it provides the required conjugation.

Any algebra isomorphism on the quotient permutes simple factors, induces field isomorphisms on centers and is inner on a matrix factor after these identifications. For the last assertion, the matrix units after transport act on the natural module with their diagonal images splitting it into equal-dimensional spaces, necessarily lines. Transport a nonzero vector of the first line to the others by the first-column units. In this basis the transported units are standard. Hence the only non-inner center changes in our models are powers of the $q$-Frobenius. Every quotient unit lifts to a unit of $A$.

It follows that after composing with inner automorphisms any algebra isomorphism can be taken to transport all chosen matrix units exactly, with the specified permutation of factors and Frobenius identifications of the fields. The radical is then specified by the bimodules $V_{ij}$ and the products $T_{ijk}$. In fact
$$
 e_{ia}J e_{jb}=u_{ia} V_{ij} v_{jb}.
$$
Multiplication of such entries vanishes for mismatched middle indices and otherwise contracts the middle units and uses the indicated product. Multiplication by a semisimple entry uses the left or right field action. Conversely any simultaneous isomorphism of the bimodules and products with the indicated permutation and twists extends uniquely to an algebra isomorphism carrying those systems accordingly. This proves the invariance of the parameters.

## 3. Enlarging a support by its coefficient algebra

Each corner is a module over $D=K_i\otimes_F K_j$ via left and right multiplication. This commutative algebra is a product of fields of total dimension at most $s^2$ over $F$. Indeed represent the second field by a separable polynomial and factor that polynomial over the first field. The Chinese remainder theorem gives the assertion. Even enumeration within $D$ costs at most $q^{s^2}$ choices. Use fixed models and ordered bases of all the factors.

At a corner take all primal and dual leaf maps from the multiplication tensors, with source sums $E^+,E^-$. These maps are constructed in Section 4. The dual module action is $(d\lambda)(v)=\lambda(dv)$ for $d\in D$, using commutativity. Write the two combined maps as $P,Q$ and inflate them to
$$
 \widehat P:D\otimes_F E^+\to V,\quad d\otimes x\mapsto dP(x),
 \qquad
 \widehat Q:D\otimes_F E^-\to V^*,\quad d\otimes y\mapsto dQ(y).
$$

**Lemma 2.** Under $D$-linear changes of coordinates of $V$ the two inflated kernels and the $F$-matrix $\widehat Q^{\mathsf T}\widehat P$ classify the original maps, given the dimensions of $V$ on the idempotents of $D$. They allow canonical reconstruction and lifting, including generators for the pointwise stabilizer.

*Proof.* Decompose by the field factors $L$ of $D$. On each factor write an $F$-linear functional as the trace of a unique $L$-linear functional. This is an isomorphism of $L$-modules by nondegeneracy of the trace pairing. The $F$-pairing data on that factor recover the whole $L$-pairing by evaluating on all multiples of one argument and using the same nondegeneracy. Thus the two kernels and the product are known over $L$.

After factoring out the kernels there is an injection $a:U\to V_L$ and a surjection $b:V_L\to W^*$ with prescribed product $ba$. Begin a basis of $V_L$ with the images of a basis of $U$ adapted to $\ker(ba)$. Adjoin lifts of a basis complementary to $baU$ in $W^*$ and complete using vectors in $\ker b$. Applying $b$ verifies this construction. Deterministic quotient bases and complements give fixed matrices independently of the lifts. The remaining pointwise stabilizer fixes $aU$ and induces the identity under $b$. It is generated by general linear operations on the last completion vectors, additions to those vectors from $a(\ker ba)$, and additions to the complementary lifts from $\ker b$. Indeed the first two operations generate the allowed restriction on $\ker b$ and the last operations correct the lifts. Use elementary generators over $L$ and prime-field bases for additive choices. Recover the original maps by restriction to $1\otimes E^\pm$.

If two different corners are identified by a field twist on each side, first transport scalars through the resulting isomorphism of coefficient algebras. It permutes the field factors and transports their trace pairings. Matching component dimensions then permit an arbitrary semilinear identification using bases. The same proof applies after that identification. $\square$

## 4. A common movement for every product

Fix the order of refined color classes and temporarily number within each. Allow all permutations inside classes and all field twists independently at each index. Their combined group acts on ordered pairs and triples of indices and on the coefficient algebras. Use explicit permutation domains for indices and their field elements so this action is faithful. Ordinary permutation group operations below have polynomial cost in the domain size.

First normalize the list of component dimensions for every corner and of the three singleton ranks for every product. Group entries by their patterns of colors and role, including the complete dimension vector of a corner as one entry. For each pattern process its entire array under the remaining group. Its orbit has size at most $((p!)s^p)^3$, since only the movements in at most three classes matter. Enumerate its orbit, take a least image, carry all remaining data by a winner and keep the full stabilizer of that image. This uses the small orbit itself via generator search and Schreier generators on the original domains. A different winner differs by a target stabilizer, proving canonicity by induction. Use a fixed basis identification of field components of like dimensions to carry the actual data.

For every nonzero $T_{ijk}$ choose bases for its three singleton supports, the images of contraction against the other two slots. Denote the resulting leaf injections by $j_v$ with domains $E_v$ of dimensions at most $r$. By adapting bases in the three slots the tensor lies in the product of the supports. Keep its coordinate tensor there as the core. The $j_v$ with a given target corner or dual corner are precisely the maps combined in Lemma 2. A zero tensor needs no leaves.

In addition to residual index movements and twists allow independent $h_v\in\mathrm{GL}(E_v)$ for all leaves. A movement carries the core by the tensor product of the three leaf changes along the permutation of products. Move the injections by the inverse changes on their domains. If $\theta$ is the induced map between coefficient algebras, the corresponding inflated domain movement is $\theta\otimes h_v$. Indeed an ambient map satisfying $g(dx)=\theta(d)g(x)$ carries the dual action by inverse transpose with the same scalar transport. Thus each inflated kernel transforms by the sum of the indicated domain movements, and the pairing transforms by inverse transpose and inverse. These transformation laws respect composition, so we can retain permutation generators on the original faithful domain and the disjoint union of all leaf vector sets.

Normalize the cores in arrays by ordered triple of colors. In one array at most $p^3$ products move, so the orbit size is at most
$$
 ((p!)s^p)^3 q^{3p^3r^2}.
$$
Next form **one direct sum of all primal inflated kernels** and likewise one of all dual inflated kernels. Each summand can be recovered by intersection with its known corner domain. For the small-block operation partition each of the two domains by the ordered triple of colors of the product and the position of the leaf in that product. Such a block is invariant under the full current group, with dimension at most
$$
 b=p^3s^2r.
$$
The movement inside it is linear over $F$, including permutations of its leaf summands.

Apply the subspace normalization of [compressed tensor canonization, Theorem 2](../RecursiveTensorRealizations/README.md) on these two ordered subspaces. To recall the cost, project successively to block prefixes. The next step records a kernel inside one new block and a map from the old projected space to the new block modulo that kernel. Extend the latter map onto the entire old prefix, and allow translations by all maps vanishing on the projected space. Each restriction of the extension to an earlier block belongs to a set of size at most $q^{b^2}$. Normalize these restrictions in order by orbit search and project the stabilizer back, retaining precisely the stabilizer on the projected space because every discrepancy on an extension is correctable by an allowed translation. Keep all original faithful domains during this calculation, including their kernels of action on the tested blocks.

Finally take the direct sum pairing, zero between different corners, and normalize each ordered pair of blocks. This uses orbits of size at most $q^{2b^2}$. Thus the entire cost is $q^{O(b^2)}N^{O(1)}$. Every normalization uses the full stabilizer remaining from the preceding steps, with generator reduction, so costs add over the polynomially many steps.

## 5. Reconstruction and symmetries

Reconstruct the leaf maps by Lemma 2, contract the cores and reassemble the algebra as in Section 2 in fixed basis order. Changes of leaf coordinates cancel. Any change of coefficient models has been carried by an allowed scalar transport. Equality of normalized data gives actual equivalences on every corner by Lemma 2, with one shared permutation and field movement, and these give an algebra isomorphism. Conversely an isomorphism can be normalized by inner maps as in Section 2. It then induces all the required movements on the intrinsic leaf supports. This proves canonicity. Keeping the winners and the basis extensions gives the promised map to the output.

Conjugate the retained group of movements back to the original data. Lift each generator by Lemma 2 to corner maps and then to the algebra. The kernel with identity permutation, field and leaf actions is generated by the pointwise stabilizers in that lemma. This gives the entire group preserving the system of lifts up to permutations and field twists. Adjoin inner automorphisms by unit generators. In the quotient use general linear generators in each matrix factor, lifted through the chosen systems. In $1+J$ use $1+x$ for lifts of prime-field bases of $J^a/J^{a+1}$ for all $a\ge1$. These generate by successive cancellation since multiplication modulo the next power is addition on each layer. Section 2 proves sufficiency for the full group.

For split basic algebras $A/J\simeq F^m$ the missing quotient map can be found directly. On the dual of $A$ find simultaneous eigenvectors of precomposition by left multiplication by every basis element. Intersect the current subspaces successively with the eigenspaces for each scalar in $F$, starting with the whole dual and dropping zero intersections. Distinct eigenvalue patterns give a direct sum of joint eigenspaces by induction, so at most $\dim A$ nonzero spaces occur at any stage. A nonzero final functional satisfies $v(xy)=\lambda(x)v(y)$ for all $x,y$, where $\lambda$ extends the eigenvalues linearly. Substituting the identity gives $v(1)\ne0$ and $v/v(1)=\lambda$, a multiplicative character. Conversely every character appears. The joint eigenspaces are therefore lines. All characters kill the nilpotent radical and on the split quotient are exactly its coordinate projections. Their product supplies the required map. This completes Theorem 1. $\square$

For a simple family illustrating the parameter, take upper triangular matrices of order $n$ over $F$. The quotient is split basic. Every nonzero corner of the radical is a line and the outgoing dimensions distinguish all vertices by total count. Hence $r=p=s=1$ while the radical nilpotency index is $n$. Replacing each matrix position by a square block of the same arbitrary size increases the simple matrix sizes without increasing these three parameters.
