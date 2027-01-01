# Canonizing a tensor using the centers at one slot

Consider dense trilinear forms $T$ on three named vector spaces over the explicit field $k=\mathbb F_q$. A comparison $f$ satisfies $T'(f_1v_1,f_2v_2,f_3v_3)=T(v_1,v_2,v_3)$. Thus the action on forms uses inverse substitutions. Dualizing gives the equivalent array convention. We give an informal reduction to a specific theorem of Xuda Ye.

## 1. Parameters and conclusion

Start with a concise nonzero form, meaning zero radical in each argument. Fix **one** slot $V$ consistently across inputs, or select it by an isomorphism-invariant rule. Orient the pairs cyclically and take the outgoing and incoming adjoint algebras $A,B$ at $V$. For a pair, the algebra consists of the pairs of operators whose separate insertions in the form give equal values. Use opposite multiplication on the second end. Thus the two actions at $V$ are a left action of $A$ and a right action of $B$. They commute since each can be transferred to its other endpoint. All projections are faithful by conciseness. Each unit acts by the first operator and the inverse of the second, giving an actual automorphism.

Take semisimple sections of both algebras. Write their simple factors as $M_{r_i}(K_i)$ on the outgoing side and $M_{r_j}(K_j)$ on the incoming side. Put
$$
 t=\#\{\text{factors on both sides}\},\qquad
 e_i=[K_i:k],\qquad D=\prod_{\text{both sides}} e_i .
$$
For each opposed pair take the corner in $V$ given by the first diagonal matrix units of $i,j$. Split it over the field factors $L$ of $K_i\otimes_k K_j$. For a nonzero piece $a=(i,j,L)$ write $m_a$ for its dimension over $L=L_a$. Define
$$
 M=\prod_a\mathrm{GL}_{m_a}(L_a),\qquad
 Z=\operatorname{im}\left(\prod_i K_i^\times\longrightarrow M\right),
 \qquad R=[M:Z].
$$


The product defining $Z$ runs over both sides. On $a$ the map is the scalar $\iota_i(z_i)/\iota_j(z_j)$, using the two canonical embeddings into $L_a$. This subgroup acts on $V$ by restrictions of actual incident unit symmetries. The spaces here use the whole corner, including all radical layers.

**Theorem.** Given the two-unit theorem specified in Section 2, deterministic bit cost
$$
                   2^{O(t)}(q D R N)^{O(1)}
$$
suffices for ordinary and special-linear canonical forms with witnessing maps. The same bound gives comparison counts and a witness when the count is positive, with any prescribed triple of nonzero determinants. Here $N$ counts the input bits. For a pair one can use the larger parameters. Thus $t=O(\log N)$ and $qDR$ polynomial suffice for deterministic polynomial time. Neither of the other two spaces has a size or width hypothesis. There is no semisimplicity hypothesis on the adjoint algebras or on the stabilizer.

In particular, over $\mathbb F_2$, split centers at $V$ and all nonzero multiplicities equal to one give $D=R=1$. This allows quadratically many occupied pairs of factors in $t$. Over any $k$, if the centers split, multiplicities are one and the bipartite support is a forest, again $D=R=1$. Prescribe arbitrary ratios on its edges and solve successively from one root in each component. Enumeration of the factor permutations would introduce up to a factorial cost even when $R=1$.


## 2. The external result and its scope

We use Xuda Ye, [*Graph Canonical Labeling at Bounded Maximum Degree is FPT*, Theorem 8.2](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper/chapters/08-components.tex), with proof concluding in [Chapter 11](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper/chapters/11-layers.tex). For fixed action data, a generated permutation group on $t$ letters acts projectively on a vector space, and two given unital algebras of operators commute with each other and the label lifts. One can select a vector in the orbit under labels and the two unit groups, constant on this orbit. The output includes a witness, the full coset of labels reaching its unit class and recovery of unit corrections for any such label. The cost is $2^{O(t)}$ times a polynomial in explicit size charging the characteristic at value. We use honest linear actions.

The quoted preprint theorem is an external input. Its proof uses the normalization in the earlier work of Ye, Chu and Lin, the rectangle and path tests of Chapter 9, synchronization in Chapter 10 and successive radical restrictions and recursion accounting in Chapter 11. We do not independently certify that chain. In particular our reduction needs the full label coset and the canonical selection. The later named-position theorem in Chapter 12 treats a different problem on subspaces, with a size charge for matrix positions. We do not apply it to an arbitrary third unit action.

For forms with one generated label action at $V$, take the other two unit algebras to be full endomorphism algebras acting on the two other dual slots. These commute exactly with the label action and with each other. In the right-action convention use the corresponding inverse choices for basis changes. For fixed label data, the theorem now gives a canonical form, an ordinary comparison and every feasible label as a coset with recoverable corrections. Indeed two vectors compare precisely when their selected vectors coincide, and one composes their label cosets to that common vector. In the application below the large group $M$ need not commute with permutations of the factors. We treat it **outside** the theorem.

## 3. Sections and the precise remaining label action

The normalization follows [the matrix-factor construction, Sections 1–2](../TensorTransportAndGrowth/MatrixFactorTransport.md) at just two adjacent algebras. We give the details needed for independence of choices. Compute radicals, semisimple quotients and matrix coordinates by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) on regular representations, using the deterministic bound polynomial in the characteristic.

For a quotient $S$ with radical kernel $J$ choose a separability element $\sum u_\ell\otimes v_\ell$ with product sum one and $\sum a u_\ell\otimes v_\ell=\sum u_\ell\otimes v_\ell a$ for all $a$. In a field factor use the idempotent for the multiplication component of the tensor square, and in a matrix factor combine it with $\sum_i E_{i1}\otimes E_{1i}$. Alternatively solve the displayed linear conditions. Lift a unital section modulo $J^n$ linearly and unitally modulo $J^{n+1}$. Its defect $f(a,b)=s(a)s(b)-s(ab)$ belongs to the square-zero layer. Associativity yields
$$
 a f(b,c)-f(ab,c)+f(a,bc)-f(a,b)c=0.
$$
Substituting $u_\ell,v_\ell$ via the separability identities gives $f(a,b)=a h(b)-h(ab)+h(a)b$ with $h(a)=\sum u_\ell f(v_\ell,a)$. Thus $s-h$ is a section there. Two sections agreeing modulo $J^n$ differ at the next layer by a derivation $d(a)=a z-z a$, where $z=\sum u_\ell d(v_\ell)$. This is a conjugation by $1-z$ on that layer. Iteration constructs the sections and proves conjugacy by radical units.


On transporting a tensor, the adjoint algebras are carried along by conjugation. Correct by incident units so the two sections are matched, then match the standard matrix units after relabeling the factors. The latter adjustment is inner in each factor, as the images of a first column of matrix units acting on a first diagonal vector give a basis. Corrections for either pair act trivially on the other algebra. We call the resulting comparisons normalized. These conditions refer just to sections and matrix units, allowing field isomorphisms. They impose no additional matching of radical bases.

In section coordinates each piece contributes $r_i r_j$ copies of $L_a^{m_a}$ over $k$ to $V$, by transfer from the corner using the matrix units. Normalized maps on $V$ must permute same-type factors on each side, carry each field by an isomorphism, transport the idempotents of the tensor products accordingly and act by the induced field map followed by an arbitrary $L$-linear change on each multiplicity space, repeated on the copies. Conversely, on a genuine comparison this prescription at $V$ forces normalization at both ends of each incident pair by the faithful projection to $V$. In particular the parameters are intrinsic, and no action on the **other** modes needs to be specified. In the normalized model all maps at $V$ are distinguishable as actual linear maps. If such a map is the identity, faithfulness forces trivial permutations and field actions and then identity multiplicity matrices.

For use across different input tensors fix deterministic field models for each degree over $k$. Here and below polynomial factoring of bounded-degree polynomials over explicit finite fields costs polynomial time in the degrees and the characteristic, by Berlekamp factoring over the prime field or its finite-algebra form in the cited decomposition theorem. For clarity, factoring a squarefree polynomial also follows by representing the quotient algebra, decomposing into its simple ideals and taking the minimal polynomial of the residue variable on each. Only separable polynomials will be needed.

One construction builds extensions by the prime factors $\ell$ of the desired degree in fixed order. In characteristic $\ell$ use $X^\ell-X-a$ with nonzero absolute trace of $a$, found by testing a basis. It has no root since differences have trace zero, and adjoining a root gives a splitting field with Galois group a nontrivial subgroup of the additive prime field. Otherwise first adjoin a primitive $\ell$-th root of unity by factoring $X^\ell-1$. Repeatedly extract $\ell$-th roots in this auxiliary field until reaching a nonpower $b$. Each step increases the order by $\ell$, so the number of steps is at most the bit length of the auxiliary field size. Then $X^\ell-b$ gives a splitting extension of degree $\ell$ by the analogous Galois argument with the root-of-unity group. Take the unique subfield of the required degree $\ell$ over the field at the start of this step by a Frobenius fixed-space calculation. All choices use fixed ordering. A prime-degree step embeds in any desired copy by taking an element outside the previous field and finding a root of its minimal polynomial. This builds identifications in polynomial time. Use the fixed field models and ordered coordinates also for the products $K_i\otimes_k K_j$. Their induced maps are computed by linear algebra.

## 4. Canonical incidence data and label cosets

Order the factors by side, matrix size and field degree. Let $\Pi\le S_t$ permute equal types. Fix the field models at each index and a fixed decomposition of the tensor product for each pair of degrees. Record every multiplicity including zeros at the corresponding field components. Equal types use identical coordinate conventions. Under $\Pi$ this is just an array with permuted positions. Encode each multiplicity by its indicator vector of length $1+\dim_k V$, so the characteristic loses no information.

The following two steps canonize this array under field maps as well as permutations.

1. Try each of the $D$ possible independent Frobenius choices at the factors. Each acts by its induced permutation on field components. On the resulting array apply the two-unit theorem to $\Pi$, with both algebras just scalar. Add one fixed coordinate with value one, and at output divide through by the resulting value there. This removes the scalar and leaves the full coset of permutations carrying the array to the selected array.
2. Take the least selected array over these choices. Retain every winning coset, with its field choices. The result is invariant since the attempted changes cover the entire group of type permutations and field maps. Pick any winning identification as coordinates for $V$. In these coordinates call the chosen array $I$.


Recover the full stabilizer of $I$ in the form of disjoint cosets $Hc$ where $H\le\Pi$ consists of the pure permutations preserving $I$ and $c$ includes the field choices. Here maps compose right to left. To do this apply the same tests with $I$ as both source and target. For each Frobenius tuple compare its image of $I$ to $I$ under $\Pi$, retaining all successful permutation labels. Distinct tuples prescribe distinct field maps. There are at most $D$ cosets. Use just the data of $I$ to specify generators of $H$, so that the action supplied to the vector algorithm is fixed on equivalent inputs.

Give each incidence symmetry its natural lift to $V$ by preserving natural-copy and multiplicity indices and using the induced field maps on the coefficients. This is a representation because the maps on the tensor products compose exactly. We use the same letters for these lifts. By Section 3 every possible normalized comparison between models with this array has label
$$
                           h c m,\qquad h\in H,\quad m\in M .
$$
The factorization is unique for the chosen coset representatives. The tensor equation still has to be imposed. Since each $z\in Z$ can be completed on the source to a tensor automorphism, the labels $h c m$ and $h c m z$ are equivalent for feasibility under free changes on the other two slots.

## 5. Listing the residual changes without listing all center units

All operations here are deterministic in $(qRN)^{O(1)}$ time. Write $S_0=\prod_a L_a^\times$ for the scalars in $M$. Then
$$
              R=\left(\prod_a|\mathrm{PGL}_{m_a}(L_a)|\right)[S_0:Z].
$$
Enumerate projective matrices on each piece with $m_a\ge2$ and divide by the first nonzero entry. This fits the bound since $|L|^{m^2}$ is polynomial in $|\mathrm{PGL}_m(L)|$ for $m\ge2$, by the order formula. Dimension one has only one projective choice.

For the scalar quotient, compute $|Z|$ from the kernel on the input fields. It consists of assignments satisfying $\iota_i(z_i)=\iota_j(z_j)$ on all edges and nonzero at every vertex. On a connected component, a solution vanishing at one vertex vanishes throughout. Hence if its linear solution space has dimension $d$ over $k$ there are $q^d-1$ allowed solutions. Multiply these counts and divide the domain order by the product. This yields $r=[S_0:Z]$. For membership of $u\in S_0$ in $Z$ use the linear equations
$$
                        \iota_i(z_i)=u_a\iota_j(z_j)
$$
and require a nonzero solution on every component. This also supplies lifts.


Factor $r$ by trial division, affordable since $r\le R$. For each prime $\ell\mid r$ and field $L_a$ whose unit order is divisible by $\ell$, find a primitive $\ell$-th root in the field and take successive $\ell$-th roots there until impossible, as in Section 3. This generates the full $\ell$-primary subgroup of this field's units by cyclicity. The degrees used in factoring are at most $r$. Together these elements generate the quotient, since all primary components for other primes have trivial image. Traverse the quotient by generator products using the linear membership test for equality, keeping one representative of each reached class. Combining with the projective lists gives a transversal $m$ of $M/Z$ of length $R$. No logarithm oracle or enumeration of large extension fields is used.

## 6. Canonization and exact orders

For each $c$ and each transversal element $m$, apply $cm$ on the label slot and use Section 2 on this tensor with group $H$. Take the least returned tensor, retaining one witness and composing all initial coordinate changes. This is canonical under ordinary comparison. Indeed in the common incidence coordinates the collection of orbits examined under $H$ and the other two general linear groups is exactly the decomposition into such orbits of the orbit under all allowed normalized label maps and the two free groups. The omitted right factors $z$ can always be absorbed on the two free slots. Any ordinarily isomorphic tensors in these models are related by a normalized comparison, and therefore give the same collection. The output is an actual orbit member, so equality also implies isomorphism.

For an order calculation compare a model $x$ to itself. For each $c,m$ as above let $I_{cm}$ consist of all $h\in H$ for which the transformed input reaches $x$ after applying $h$ and free changes on the other slots. Section 2 returns this as a coset or the empty set. Its size is available by the ordinary permutation stabilizer chain. Write $K$ for the kernel on the label slot, exactly the unit group of the adjoint algebra on the opposite pair. The normalized group order is
$$
                      |K|\,|Z|\sum_{c,m}|I_{cm}|.
$$
Each successful label has precisely $|K|$ lifts, and the $|Z|$ possible right factors give distinct labels. This counts the normalized subgroup since normalizing the sections and matrix units, allowing permutations and field maps, is closed under composition and inverse.


For each incident algebra $E$ with radical $J$ and section $S$, multiply this order by
$$
           q^{\dim_k J-\dim_k C_J(S)}
                 \prod_{i\text{ in }E}
                    \frac{|\mathrm{GL}_{r_i}(K_i)|}{|K_i|-1},
 \qquad C_J(S)=\{a\in J:as=sa\text{ for all }s\in S\}.
$$
Indeed the extra index counts choices of sections and matrix units up to component reordering and field identifications. Radical units act transitively on sections and their stabilizer is $1+C_J(S)$, since conjugation by them induces the identity modulo $J$. Section units then act transitively on the standard matrix units with scalar stabilizers on the factors. The incident unit actions vary the two choices independently. This gives the order of the full ordinary stabilizer without assuming the pair unit groups have trivial intersections.

The determinant subgroup and witnesses can be found without generating every kernel unit group explicitly. The full group is generated by normalized maps and incident units. For each nonempty $I_{cm}$ retain lifts to actual comparisons for a base element $h_0$ and for $h_0 u$ for generators $u$ of the subgroup in a presentation $I_{cm}=h_0 U$. Their quotients and products realize labels for the entire coset after the fixed $cm$ is included. Explicitly, if the base label is $f=h_0 cm$, the differences $f^{-1}h_0 u cm$ generate $(cm)^{-1}U(cm)$. Adjoin incident units accounting for $Z$ and the kernel units in $K$ to account for all lifts.

For any adjoint unit group its order is the product of general linear orders of the simple factors times $q^{\dim J}$. Radical units have trivial determinants. On a factor the determinant over the extension field contributes its norm to $k$ raised to the natural multiplicity on each endpoint, inverting at the incoming endpoint. This follows by restriction of scalars and decomposition under a section. Every norm value occurs. For actual witnesses one can find generators of the $\ell$-primary subgroups of the extension units for primes $\ell\mid q-1$ exactly as in Section 5, now using degrees at most $q$. Their norms generate $k^\times$, since the norm is surjective and all complementary primes have trivial image. Put these elements in one diagonal entry of a section matrix.


Close the obtained determinant images in $(k^\times)^3$ keeping witnesses. Given one comparison, all determinant possibilities form the translate of this subgroup by its triple, each with count the full stabilizer order divided by the subgroup size. An ordinary comparison is obtained by composing the two witnesses to a common canonical form, or its nonexistence follows from unequal canonical forms.

For special-linear canonization let $y$ be the ordinary canonical tensor. Take the least triple $\delta$ of maps to $y$ and a realizing map. Postcompose on each slot by a fixed diagonal change of determinant $\delta_i^{-1}$ at $y$. The resulting comparison has all determinants one. Both $y$ and the determinant set to it agree on special-linear orbits, so this gives a special-linear canonical tensor with witness.

## 7. Degenerate forms and complexity

For nonconcise tensors use the three argument radicals and their concise quotient. Match radical dimensions and pad the ordinary canonical quotient by zeros in fixed coordinates. A quotient map extends over a radical of dimension $a$ with quotient dimension $b$ in $q^{ab}|\mathrm{GL}_a(k)|$ ways. If $a>0$ a prescribed determinant imposes no quotient condition and changes this multiplier to $q^{ab}|\mathrm{SL}_a(k)|$, with a diagonal adjustment giving a witness. Include all basis determinants. This gives the full ordinary canonical target and the set of determinant triples to it, so the same special-linear correction applies. Treat zero tensors directly, with determinant one on a zero-dimensional slot.

There are $O(D)$ array calls and at most $DR$ tensor cases per input. All actions are on explicitly polynomial-dimensional spaces. Each label group uses at most $t$ letters. All required recovery calls, matrix operations and order calculations use polynomial overhead in $q,D,R,N$ and the cost of a label call. This proves the stated time bound with the cited preprint input.

The one-slot restriction here is on the sizes of the field and multiplicity data, with arbitrary natural matrix sizes and arbitrary behavior on the two other slots. For example, if both incident algebras consist of scalars, $R$ can be the order of a full projective linear group on $V$. The bound therefore does not give polynomial time or FewP on unrestricted tensors.

