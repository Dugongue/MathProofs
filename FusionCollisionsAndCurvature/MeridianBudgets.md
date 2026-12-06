# Counting dotted meridian spheres in graph surgeries

OpenAI's gluing calculation gives a basis of puncture cohomology from products of normalized dotted meridian spheres. For a graph Laplacian surgery, recording the number of positive meridians needed for each basis line recovers a specialization of the Tutte polynomial. The dimension alone gives only the number of spanning trees.

## The filtration

Let \(G\) be a finite connected undirected loopless multigraph, with chosen sink \(s\), \(r=|V|-1\ge1\), and cycle rank \(g=|E|-|V|+1\). Write \(L\) for its reduced Laplacian. Perform framed surgery on \(r\) disjoint oriented loops in \(\#^r(S^1\times S^3)\) with homology columns \(L\), obtaining \(W\). Such loops exist by representing column vectors by words, disjoining them by general position and framing their oriented normal bundles over the circle. The words and framings may be chosen arbitrarily subject to these homology columns.

In the complex, unlifted empty-link evaluation of the coordinate puncture \(W^\circ\), let \(F_m\) be the span of all products of at most \(m\) **positively oriented normalized dotted meridian spheres** on the displayed surgery cut. Put \(F_{-1}=0\). A surface here may use the same cap more than once. This defines a filtration for the chosen meridian presentation.

**Theorem.** The successive dimensions satisfy
\[
 \sum_{m\ge0}\dim(F_m/F_{m-1})\,z^m=z^g T_G(1,z^{-1}).
\]
In particular \(g\) meridians suffice to span every basis line, and this budget is sharp. Any choice of sink gives the same dimensions.

**Weighted form.** Give vertex \(i\ne s\) a nonnegative real cost \(w_i\). If \(Lw\ge0\) coordinatewise, the class of a parking configuration \(a\) has minimum cost \(w\cdot a\). With \(Lw>0\) it is the unique minimizing nonnegative exponent vector in its class. At a boundary weight, the other minimizers are precisely \(a+Lh\ge0\) with \(h\) a nonnegative integral vector supported where \((Lw)_i=0\). Consequently the dimension through any budget \(b\) equals the number of parking configurations with \(w\cdot a\le b\).

## Proof

The reduced Laplacian is positive definite by its edge energy with the sink value set to zero. In §6 of the gluing paper the sphere sweeps first reduce the gluing to width zero. In the final Laurent-polynomial calculation, the \(j\)-th relation sets the monomial whose exponent is row \(j\) of the surgery matrix equal to one. The normalized meridian monomials therefore label a basis by \(\mathbb Z^r/L\mathbb Z^r\), since \(L\) is symmetric. The exponent vector \(b\ge0\) places \(b_i\) positive dotted spheres on cap \(i\). Thus the budget for a basis line is a shortest nonnegative representative problem in a finite group. [OpenAI, proof of the determinant formula in §6](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Gluing-sweep-operators-and-skein-width-in-dimension-four-December-4-2026/build/F-surgery.tex)

A nonnegative integral vector \(a\) is a \(G\)-parking configuration if for each nonempty set \(S\) of nonsink vertices, some \(i\in S\) satisfies \(a_i<\operatorname{out}_S(i)\), counting all edges from \(i\) to the complement, including the sink. We give the minimum-cost argument because the sign of the lattice relation determines which meridian budget it computes.

Every class has a nonnegative representative. For instance, \((\det L)e_i\) is in the image of \(L\) for every \(i\), so add positive multiples as needed. If a representative \(b\) fails to be parking, choose a nonempty \(S\) witnessing the failure and replace \(b\) by \(b-L1_S\). Inside \(S\) this subtracts the outgoing edge counts. Outside \(S\) it adds the incoming counts. Both preserve nonnegativity. For termination take \(w_* = L^{-1}\mathbf1\). Its entries are strictly positive: at a vertex of nonpositive minimum the Laplacian cannot equal 1 when the sink is set to zero. Each firing decreases \(w_*\cdot b\) by \(|S|\), yielding a parking representative after finitely many steps.

Now suppose \(b=a+Lh\ge0\) with \(a\) parking and \(h\) integral. If the minimum entry of \(h\) is negative, take \(S\) to be its minimum set and extend \(h\) by zero at the sink. At a vertex \(i\in S\) each outgoing edge contributes at most \(-1\) to \((Lh)_i\), and the internal edges contribute zero. Choose \(i\) by the parking condition. Then \(b_i\le a_i-\operatorname{out}_S(i)<0\), a contradiction. Thus \(h\ge0\). Two parking representatives in the same class force both \(h\ge0\) and \(-h\ge0\), hence coincide. For any qualifying weight,
\[
 w\cdot b-w\cdot a=(Lw)\cdot h\ge0.
\]
The equality condition proves the weighted assertion. The formal proof covers the minimum-set step for arbitrary nonnegative integral edge and sink weights. [Lean proof](ParkingScript.lean)

For unit cost \(L\mathbf1\) is the sink-edge vector, hence nonnegative. Each basis line first appears in degree \(|a|=\sum_i a_i\) for its parking representative. Merino's parking-function enumeration gives \(T_G(1,y)=\sum_a y^{g-|a|}\), proving the polynomial formula. For sharpness one can see both sides of the degree bound without the polynomial. Burn the vertices of any parking configuration starting from the sink. On adding vertex \(i\), its value is at most the number of edges back to burned vertices minus one; summing counts every edge once. Conversely choose a connected vertex order starting at the sink and assign at each later vertex its back-edge count minus one. These values are nonnegative, pass the burning test in that order, and sum to \(g\). [Parking-function enumeration](https://doi.org/10.1186/s40687-017-0107-z) · [Parking functions and spanning trees](https://arxiv.org/abs/1309.2201)

The parking-function algebra and its Tutte specialization have a separate combinatorial history. The deduction here identifies their counting function with an explicit filtration of a marked four-manifold evaluation, using the meridian-level conclusion of the surgery calculation. [Postnikov and Shapiro](https://arxiv.org/abs/math/0301110) · [Laplacian ideals](https://arxiv.org/abs/1212.6244)

## Equal determinant, different budgets

A square with any sink has critical group \(\mathbb Z/4\) and graded dimensions \(1+3z\). Its four parking configurations are zero and the three unit vectors. For two vertices joined by four parallel edges, attach two additional leaves directly to the sink. The reduced Laplacian is \(\operatorname{diag}(4,1,1)\), and the graded dimensions are \(1+z+z^2+z^3\). These two surgeries have the same matrix size, the same finite group and the same total cohomology dimension. In the first presentation one positive meridian suffices for every nonvacuum line. In the second, one line first appears at cost three.

## An inverse theorem for two kinds of graph blocks

Suppose each block of \(G\) is a bridge, a simple cycle of length \(k\ge3\), or a two-vertex bundle of \(b\ge2\) parallel edges. Count a digon as a bundle of size two. Then the dimensions of the spaces \(F_m\), with the unit cost above, determine the **entire multiset of nonbridge blocks**, including each type and size. Conversely the multiset determines all these dimensions. The arrangement of the blocks and the number of bridges are invisible to this measurement.

To prove this directly, the connected-spanning-subgraph formula
\(T_G(1,y)=\sum_{A\ {\rm connected,\ spanning}}(y-1)^{|A|-|V|+1}\)
factors across a one-vertex union. Connectivity must hold on both sides, and excess edge counts add. A bridge contributes 1. A cycle has \(k\) spanning trees and one whole cycle, so its budget factor is \(1+(k-1)z\). For \(b\) parallel edges every nonempty subset is spanning and connected, giving \(1+z+\cdots+z^{b-1}\) after reversal. Thus a cycle of length \(k\) contributes one root \(-1/(k-1)\) strictly inside the unit disk. All bundle roots lie on the unit circle, and occur once at each nontrivial \(b\)-th root of unity.

Read off each cycle multiplicity from its interior root and divide out those linear factors. For \(j\ge2\) the multiplicity \(c_j\) of the \(j\)-th cyclotomic polynomial in the remaining product is \(\sum_{j\mid b} n_b\), with \(n_b\) the number of size-\(b\) bundles. Starting at the largest \(j\) with \(c_j>0\), recover \(n_j=c_j-\sum_{t\ge2}n_{tj}\) in decreasing order. With no roots, all blocks are bridges. This gives exact reconstruction from the dimension data alone on the specified family.

## Shattering by supports of minimum representatives

Let the set system on the nonsink vertices consist of the supports of the parking representatives. This family is downward closed because decreasing an entry preserves every parking inequality. Its VC dimension is exactly the maximum, over orders starting at the sink and adding one adjacent vertex at a time, of the number of added vertices with at least two edges to earlier vertices, counted with edge multiplicity.

Indeed a downward-closed family shatters a set exactly when it contains that set. In any burning order valid for a parking representative, a positive entry needs at least two back edges, so the claimed maximum bounds every support. Conversely, in any connected order assign 1 at each vertex with at least two back edges and 0 elsewhere. The prescribed order burns this vector and certifies it is parking. Its support attains the count for the order. This statement refers to the distinguished parking representatives, which also uniquely minimize any cost with strictly positive Laplacian.
