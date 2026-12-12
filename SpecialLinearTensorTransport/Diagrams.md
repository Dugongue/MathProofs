# Search and exact counting with overlapping restrictions

The construction below keeps the subspace matches that were discarded in [SmallSlice](SmallSlice.md). This permits **witnesses and exact counts** at the same TI oracle cost, including in characteristic two. The final algebra computation applies more generally to a diagram of filtered linear maps and arbitrary multilinear forms whose simultaneous restriction in any three argument positions is zero.

## 1. A diagram with fixed quotient maps

Work over a fixed finite field $k$ of characteristic $p$. At each vertex $i$ give spaces $W_i\subseteq V_i$ and corresponding primed spaces. Prescribe invertible maps on $U_i=V_i/W_i$ to the corresponding quotients. Include any collection of linear arrows $A:V_i\to V_j$ taking $W_i$ into $W_j$, matched to corresponding primed arrows. Also include scalar-valued multilinear forms on lists of vertices with repetitions allowed. A form must vanish whenever **at least three** of its arguments belong to their respective $W_i$, with all other arguments arbitrary. Forms of arity at most two are unrestricted.

A comparison is a family of invertible maps $g_i:V_i\to V'_i$ inducing the specified quotient maps, intertwining all arrows and satisfying $T'\circ g=T$ for every matched form. The same map is used on repeated vertices. Input tensors are dense.

**Proposition.** In deterministic polynomial time without an oracle one can decide feasibility and count all comparisons. For a constant number of designated vertices one can give the count and a witness for every attainable tuple of determinants. The number of other vertices, arrows and forms is unrestricted.

Identify the quotients by the prescriptions and choose splittings. In the order $W_i,U_i$ write
$$
 g_i=\begin{pmatrix}a_i&s_i\\0&1\end{pmatrix},
 \qquad
 A=\begin{pmatrix}B_A&C_A\\0&D_A\end{pmatrix}.
$$
Test $D_A=D'_A$. The remaining arrow equations are
$$
 a_j B_A=B'_A a_i,\qquad
 a_j C_A-C'_A=B'_A s_i-s_jD_A .
 \tag{1}
$$

Sort the coefficient blocks of each form by the number of arguments in the $W$ spaces. Only counts two, one and zero can occur. Call them the leading, middle and top blocks. Include the leading bilinear forms for each pair of positions and each choice of quotient basis indices at the remaining positions.

As in [Pinned, Section 2](Pinned.md) use separate primal and dual vertices for each $W_i$. A linear morphism $(a_i,b_i)_i$ must intertwine every leading bilinear form and its transpose as arrows from primal to dual. It must also intertwine the $B_A$ on primal vertices and the reversed transposes of the $B_A$ on dual vertices. Dual transpose gives an adjoint exchanging the vertices. Its unitary isomorphisms have $b_i=a_i^{-t}$ and are exactly the diagonal comparisons of the leading data.

Use a single target for the linear map of shears $\Phi$. This target is the direct sum of

* the middle coefficient blocks of every form, one dual vector for each tuple of the other quotient indices and each chosen position,
* the spaces $\operatorname{Hom}(U_i,W_j)$ for the linear arrows.

On the form blocks insert one shear at every possible quotient position of the middle evaluation and sum the resulting leading terms. On an arrow use $B_A s_i-s_jD_A$. These are linear maps from $\bigoplus_i \operatorname{Hom}(U_i,W_i)$. Every morphism of the leading data intertwines the source and target versions of $\Phi$, acting on shear variables by $a_i$, on middle form outputs by $b_i$ and on arrow outputs by $a_j$. For the form part this is the primal-to-dual equation for each inserted leading term. For the arrows it is the first equation of (1).

In the cokernel of $\Phi$ mark the vector with entries the middle form data and the blocks $C_A$. A diagonal unitary isomorphism carries the marked vector to its counterpart exactly when **one common set of shears** matches all middle terms and arrows. Indeed for forms evaluate the comparison with one $W$ argument, then move $a_i$ at that position to the other side by inverse transpose. The transformed source value minus the target value is the indicated sum of target leading terms. Two shear insertions would produce at least three $W$ arguments. For arrows use the second equation of (1).

Thus the augmentation and two marked-vector equations of Pinned apply verbatim. Composition and adjoint of the resulting augmented morphisms preserve the equations since the cokernel maps are linear in the morphism and compositional. The odd-characteristic algorithm [Constructive](Constructive.md) and the characteristic-two algorithm [Even](Even.md) compute one unitary isomorphism or reject, count the source unitary group and supply the lists needed for elementary abelian $p$-images and determinant norms. Solve the joint linear system for shears, with exactly $q^{\dim\ker\Phi}$ choices per source unitary element. On the group preserving all but the top blocks the simultaneous top displacement is an additive homomorphism because pure quotient forms are fixed pointwise. Correct this displacement, count the kernel, and obtain the determinant image and witnesses by [Constructive, Section 4](Constructive.md) or [Even, Section 5](Even.md). The number of prescribed determinant coordinates is constant, so their target group has bounded size. All expansions and insertions have polynomial cost because they are on disjoint coefficient blocks of explicit tensors, with at most quadratically many choices of positions. A zero space in a form makes that form vacuous.

## 2. Keeping the local comparisons

Assume the hypotheses of [SmallSlice](SmallSlice.md). In each of the three modes we have a polynomial-size spanning family of subspaces, preserved as a family by all comparisons. Write $s$ for the maximum slice rank on a product of three family members. We compute an actual witness for every attainable determinant triple and its exact count in deterministic $q^{O(s)}\operatorname{poly}(N)$ time with ordinary TI decision queries. In particular this works on the raw, high-analytic-rank examples of SmallSlice even for a constant local bound.

First discard repetitions in each family. On the promised inputs this does not change the set of comparisons. Each original comparison now determines the index bijections uniquely. Check ordinary feasibility at the outset. In each rectangle use the common thresholds across rectangles in SmallSlice with $\tau=q^{-h}/4$ at trial bound $h$. [OneRound](OneRound.md) gives vanishing after just one step at $h\ge s$. Start at one and check vanishing at every trial. Use the same family lists and thresholds on the source for all self tests.

In the notation of SmallSlice each $X_i$ has an intersection $A_i=\bigcap_{j,l}A_{ijl}$ and $W_X=\sum_i A_i$ inside $X$. Use the corresponding constructions in the other modes. These give a vanishing triple $W_X,W_Y,W_Z$. Match indices, then pin the local dual basis images by the TI tests of SmallSlice. Use basis vectors chosen from the local lists. Each complete prescription determines the maps on all $X_i/A_i$ by their injections into the sums of local quotients, and on $X/W_X$ by the surjection from the sum of the $X_i/A_i$. Use the same procedure on the other two modes.

For a completed feasible prescription keep **each** $X_i$ as a separate vertex with subspace $A_i$, quotient map just computed, and arrow the inclusion into $X$ with subspace $W_X$. Use all other modes likewise. Include the single original trilinear form. All the hypotheses of Section 1 now hold. The diagram solutions are in bijection with the original comparisons satisfying the whole prescription. In one direction the additional vertex maps are forced restrictions. Conversely, respecting the specified quotient maps on $X_i/A_i$ forces all prescribed local covectors because they vanish on $A_i$. The inclusions enforce index matches. No constraint internal to a $W$ space has been dropped. This last point matters for counting.

Take the stabilizer chain on the source, first for the indices and then for the local covectors. At each stage with all preceding marks fixed, try every possible next image. There are polynomially many indices, and each local list has at most $8q^h$ members. For every feasible choice complete one feasible prescription by subsequent ordinary TI tests. Use Section 1 to extract an actual comparison realizing that prescription. These representatives and the next stabilizer generate the previous stabilizer. At the terminal identity prescription use Section 1 to count its stabilizer and represent all its determinant triples. The full order is the terminal order times the product of all measured orbit sizes. Close the representative determinants and terminal determinant subgroup under multiplication, recording products of actual matrices. Finally one feasible cross completion gives a comparison to the target by Section 1. Compose it with the stored source representatives. Each attained determinant triple occurs equally often by the homomorphism property, completing the count and witness computation.

