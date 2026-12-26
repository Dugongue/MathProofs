# One redundant edge and the cost of repairing an orthogonal representation

## 1. Results

Take rank-$m$ orthogonal projections on $\mathbb F^{3m}$, with $\mathbb F=\mathbb R$ or $\mathbb C$, requiring $P_vP_w=0$ on graph edges. Use any unitarily invariant norm $N$ on the ambient matrices with $N(I)=1$, with orthogonal invariance in the real case. Put
$$
 e_H(P)=\max_{vw\in E(H)}N(P_vP_w).
$$
For a subgraph $B$ on which $P$ is exact, let $d_{H|B}(P)$ be the minimum of $\max_v N(P_v-Q_v)$ over exact assignments $Q$ agreeing with $P$ on $B$. Absolute distance allows changes on all vertices. Stability, relative or absolute, means that errors tending to zero force distances tending to zero at the same sizes, allowing $m$ to vary. One may choose a separate norm at each size.

The frame below is the thirteen-vertex orthogonality configuration of the three axes, six pair diagonals and four sign lines of [Yu and Oh](https://arxiv.org/abs/1109.4396), with edges as specified in Section 2. Fix **any** finite graph $B$ containing that frame with a real multiplicity-one assignment.

**Theorem.** There is a decidable family of finite extensions $H$ of $B$ with a marked nonedge $f$ and $H^+=H+f$, of bounded degree and bounded pathwidth, with the following properties. The bounds may depend on $B$.

1. The two graphs have identical exact assignments. Before taking any quotient, restriction to $B$ is a homeomorphism on each exact assignment space, with inverse respecting conjugations and direct sums. In real coordinates fixing the frame, this bijection holds also for assignments over local Artin real algebras with residue field $\mathbb R$.
2. With $n=|V(H)|$, the optimal constant in
$$
 d_{H^+|B}(P)\le C\, e_{H^+}(P)
$$
is between $c_1 n$ and $c_2 n$ for positive constants uniform in the family, the multiplicity, both fields and all the norms.
3. For $H$ without the edge, relative stability is complete for computably enumerable sets under computable many-one reductions. The same instances work for every choice of norms and both fields. In the stable case there is a linear bound uniform in the sizes and norms for that graph. Otherwise real assignments exact on the base have operator-norm errors tending to zero, yet stay at least $1/3$ from **all** exact assignments, even over the complex numbers and in every indicated norm.
4. Equivalently on this family, it is c.e.-complete whether the orthogonality on $f$ follows approximately from the other edges. In stable cases its error is bounded linearly by $e_H$ even on tuples with inexact base. Otherwise its operator-norm error can stay equal to one.

With $B$ the frame alone, all these stability conclusions, including the sharp linear growth, also hold for absolute distance. Section 4 gives absolute stability consequences for prescribed compact real algebraic sets.

## 2. Ingredients and construction

We specify the results used from *Undecidable stability with a unique optimal graph representation at every size*. All errors use $N$ in size $3m$, extending smaller matrices by zero rows and columns.

* Section 1 of that paper gives a fixed finitely presented solvable group with c.e.-complete word problem and, for a word $w$, equations in unitary matrices. The only varying expression is the product $W$ of generator letters in $w$. There is a distinguished input $Z$ with $Z^2=I$. All inputs equal to identity solve the system. Every exact finite solution is this one. For trivial words, residuals at most $\rho$ force every input to differ from identity by at most $C_w\rho$ in the indicated norm. For nontrivial words there are real unitary tuples with $Z=-I$ and all residuals tending to zero in operator norm. These conclusions use the group construction of [Kharlampovich, Myasnikov and Sapir](https://arxiv.org/abs/1204.6506) and quasidiagonality of the canonical trace by [Tikuisis, White and Winter](https://arxiv.org/abs/1509.08318).
* Section 2 of that paper gives the frame and arithmetic estimates we use. The frame has an axis triangle, two adjacent diagonals $D_{ij}^\pm$ for each axis pair, both adjacent to the unused axis, and one vertex for each sign triple $s$ of product one adjacent to $D_{ij}^{-s_i s_j}$ for each pair. A frame of error $\epsilon$ can be changed by $O(\epsilon)$ to a standard frame up to conjugation. In its coordinates a unitary is represented by the plane $[U]=\{(h,Uh,0)\}$. Fixed finite arithmetic on such planes, including addition, product, inverse of a unitary and equality tests, is implemented by edges. At error $\epsilon$ one recovers unitary inputs, all comparison residuals are $O(\epsilon)$, and every computed projection differs by $O(\epsilon)$ from its prescribed construction on these inputs. Conversely exact computation on given inputs costs at most a constant times their equation errors on the comparison edges. The construction is Lipschitz on operator-bounded inputs used here. Constants for any fixed finite calculation are independent of multiplicity and norm. The exact rules use uniquely determined perpendicular spaces with invertible Gram matrices, so work over the local Artin rings above in the fixed frame as well.

We use only finitely many types of layers. Use an initial layer, one layer for each letter of $w$, and a terminal layer. The initial frame is the specified frame in $B$. Everything else is fresh. In each layer carry copies of all unitary variables and an extra unitary for the running product, starting at identity. Use comparison between copies in consecutive layers for the global variables. For the running product carry the preceding value to a fresh input by comparison and require the updated value to be the product by the current letter. Evaluate the fixed equations with the final product in the last layer. Each layer has its own frame. Between adjacent frames join each axis to the two other axes of the next frame and each pair diagonal to the opposite diagonal of the same pair. This forces agreement in exact assignments.

In each layer impose also
$$
 (I+Z)(U-I)=0
$$
for **every** local unitary input other than $Z$, including all running-product inputs and outputs. These extra equations hold on the identity tuple and vanish identically when $Z=-I$. Use the first frame's negative diagonal $D_{12}^-$ and the first $[Z]$ vertex as endpoints of $f$. Keep them distinct and use fresh auxiliary vertices for all comparisons so this edge is absent in $H$. In $H^+$ their orthogonality requires $Z=I$.

There are boundedly many vertices per layer and edges only within or between consecutive layers besides the fixed base. Adjacent pairs of layers, with the base added to the first bag, give bounded pathwidth. Degree is bounded and the graph order is comparable to the number of layers, with at least one vertex per letter. Membership in the marked family can therefore be decided by enumerating words through the given graph order and checking finite isomorphisms respecting the markings.

## 3. What the edge controls

In exact assignments the equations force identity inputs and identity partial products. Arithmetic then determines every added projection in the frame. All are scalar rank-one projections amplified by the identity, since all input matrices are identities. There is no dependence on the simultaneous multiplicity-space basis left free by the frame. Hence each assignment of the base extends uniquely, even before quotient. Continuity follows from compactness and the Hausdorff property. The construction commutes with direct sums and changes of coordinates. Over the stated Artin rings reduce first modulo the maximal ideal. The reduced $Z$ is identity, so $I+Z$ is invertible. Its product with $Z-I$ vanishes, and the remaining equations force every input to equal identity too. The fixed-frame arithmetic extends uniquely, proving the infinitesimal assertion.

Consider a tuple of edge error $\epsilon$ on either graph. Correct each local frame separately, keeping the first unchanged when the base is exact. Apply the fixed-size bounds in each layer. Corresponding corrected frame projections in successive layers differ by $O(\epsilon)$ with an absolute constant. Indeed a new axis is approximately perpendicular to the other two old axes, so is close to their complement. A new diagonal is likewise nearly perpendicular to the spare old axis and the opposite old diagonal. For equal-rank projections one uses
$$
 N(P-Q)\le2N((I-Q)P)
$$
by equality of the singular values of $(I-Q)P$ and $(I-P)Q$. The sign lines then agree up to the same order. More generally every real scalar line amplified in a corrected frame has a projection expressible as a fixed linear combination of axis projections and differences of opposite diagonal projections. These give the diagonal matrix units and the symmetric off-diagonal sums. Thus the identity-input constructions for any one layer in successive frames differ by $O(\epsilon)$.

Between layers, to compare a graph plane to the next copy use the perpendicular to the first plane and the spare axis, and require the copy perpendicular to this normal. The normal is within $O(\epsilon)$ of the exact construction in the first corrected frame. Since the spare axes agree to this precision, the copy is within $O(\epsilon)$ of the original graph plane by the same complement estimate. This also places the normal itself among the controlled vertices.

In $H^+$ the extra edge puts the initial $[Z]$ plane within $O(\epsilon)$ of the positive diagonal, by comparison with the complement of the spare axis and the negative diagonal. At layer $j$ starting at zero, telescoping the two adjacent-plane estimates puts the local $[Z]$ plane within $O((j+1)\epsilon)$ of its own positive diagonal. In local coordinates the lower left block of the graph projection is $Z/2$, so $N(Z-I)=O((j+1)\epsilon)$. The additional equations now give, for every local input,
$$
 2N(U-I)\le N((I+Z)(U-I))+2N(I-Z)=O((j+1)\epsilon).
$$
Here multiplication by a contraction does not increase any of the norms. The argument bounds every partial product **directly**, avoiding accumulation of a new word error at each multiplication. Fixed-size arithmetic gives the same bound on all local vertices relative to their identity constructions in the local corrected frame. Moving the identity construction to the first frame costs another $O(j\epsilon)$ by the scalar-line formula. This proves the required upper bound when the base is exact and for absolute distance when the base is just the frame.

For the matching lower bound let $L$ be the number of layers. Start with an exact real assignment and rotate the entire $j$-th layer, including any comparison normals built there, through angle $j\pi/(2(L-1))$ in the plane of the first two axes, tensored with identity. Use coordinates in which the first frame is standard and leave the base unchanged. Every crossing edge has operator-norm error at most $\pi/(L-1)$ by comparison with a common rotation. Corresponding first axes at the two ends are orthogonal, while they must agree in every exact assignment. Their difference has $2m$ singular values one. Since
$$
 \operatorname{Tr}|T|/(3m)\le N(T)\le\|T\|_{\rm op}
$$
by permutation averaging and contraction, the distance even allowing the base to change is at least $1/3$. This proves the sharp order in $n$.


For $H$ without $f$, first take a trivial word. For this fixed word all corrected frames differ from the first by $O_w(\epsilon)$. Treat every layer in the first frame, using these corrected axes and diagonals as the prescribed frame for the local arithmetic estimates. Equivalently, replace each layer's frame by the corrected first one, which changes edge errors by at most $O_w(\epsilon)$. Consecutive copies of each variable now differ by $O_w(\epsilon)$ in coordinates by the graph block formula. The partial products give the word value to this precision by telescoping products of unitaries. Hence one tuple of global inputs has residual $O_w(\epsilon)$ in the word system. The trivial-word estimate forces all inputs and then all partial products within $O_w(\epsilon)$ of identity. In particular the missing edge error is $O_w(\epsilon)$, and the estimate for $H^+$ applies.

For a nontrivial word use the real approximate solutions with $Z=-I$, computing all partial products exactly and extending a fixed real base assignment amplified at the required sizes. Use the same frame throughout. All extra equations hold exactly, so the errors on $H$ tend to zero in operator norm. The missing edge has equal endpoint projections, hence product of operator norm one. Moreover the first $[Z]$ plane and the positive diagonal are orthogonal, whereas they agree in every exact assignment. As in the rotation argument this gives the lower bound $1/3$ simultaneously in every norm even allowing complex exact assignments. Thus approximate implication fails for every norm too, since the missing product is a rank-$m$ projection.

This reduces word triviality to each stated decision problem. Enumerating trivial words and taking marked isomorphic copies gives the converse enumeration. This completes the proof.

## 4. Prescribed spaces of exact solutions

If the base has absolute stability for a chosen norm family, $H^+$ has absolute stability for that family, and $H$ does exactly for the trivial words. Indeed first repair the base, leaving other projections unchanged. The new errors tend to zero by the ideal inequality, so relative repair finishes. The obstruction in the nontrivial case already allows unrestricted repairs.

For instance take the framed graph of *Finite graphs realizing compact real algebraic sets, their infinitesimal equations and a cohomological stability test* for any fixed affine scheme of finite type over the rationals with nonempty compact real locus $X$. That theorem gives absolute stability in normalized Hilbert–Schmidt norm over the reals and complexes. It gives complex operator-norm stability when the covering dimension of $X$ is at most two and $\check H^2(X;\mathbb Q)=0$. For each applicable norm the decision on deleting the marked edge is therefore c.e.-complete with exact orbit spaces $\operatorname{Sym}^m X$ at **every** multiplicity and the same fixed-frame infinitesimal equations as the base. The two graphs on either side of the deletion have literally identical exact projection tuples at every size.
