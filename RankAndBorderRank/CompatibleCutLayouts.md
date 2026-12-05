# Exact compatible layouts for products of diagonal tensors

Let \(P\) be a partition of the tensor positions. For each block \(B\in P\), give its common label an alphabet \([n_B]\). Let \(D_P\) have coefficient \(1\) on consistent tuples and \(0\) elsewhere. A cut \(C\mid C^c\) splits the blocks \(\partial C\) that meet both sides. Two cuts are compatible if any of the four intersections of their sides is empty. Orient each allowed cut by selecting the side that avoids a fixed position. If the cuts are pairwise compatible, the selected sides form a laminar family.

## Theorem

Fix a nonnegative integer \(r_C\) for each allowed cut of a pairwise compatible family. The following conditions are equivalent over every field.

1. \(D_P\) is a sum of at most \(r_C\) cut-rank-one tensors on each cut \(C\).
2. \(D_P\) belongs to the Zariski closure of that fixed-layout locus over the algebraic closure.
3. For each cut \(C\) one can choose at most \(r_C\) tuples of values of its split labels. Every global label assignment restricts on the split blocks of some cut to one of its chosen tuples.

Consequently
\[
\sum_C \frac{r_C}{\prod_{B\in\partial C}n_B}\ \geq\ 1.
\]
The exact ordinary and border restricted ranks are \(\min_C\prod_{B\in\partial C}n_B\). Every shortest layout uses only cuts that minimize this product.

## Sufficiency of the cover

Order the allowed cuts and assign each global label tuple to the first cut whose cover contains its restriction. Fix a cut \(C\) and a chosen boundary tuple \(\lambda\). With \(\lambda\) fixed, labels on blocks wholly inside and wholly outside \(C\) vary independently.

For an earlier cut \(D\subset C\), every block split by \(D\) that meets \(C^c\) also crosses \(C\), so its label is fixed. The condition that \(D\) covers the tuple depends only on labels wholly inside \(C\). If \(D\supset C\) or \(D\cap C=\varnothing\), the condition depends only on labels wholly outside \(C\). Laminarity exhausts the cases.

The exclusions from all earlier cuts factor into independent indicators for the internal and external labels. Summing the supported coordinate tensors assigned to \(C,\lambda\) is therefore one product across \(C\mid C^c\). Summing over the chosen boundary tuples gives the required ordinary decomposition.

## Necessity for border layouts

Work over the algebraic closure. Add an artificial root equal to the entire position set and give it count zero. Each nonroot node is an oriented allowed side. Its children are its maximal strict selected subsets. Treat positions left over from its children as singleton pieces. Write \(V_C\) for the tensor product of the position spaces at node \(C\).

Given an ordinary decomposition, let \(U_C\subseteq V_C\) be the span of the selected-side factors of the terms on cut \(C\), of dimension at most \(r_C\). Define subspaces recursively from the leaves by
\[
K_C=\ker\!\left[V_C\longrightarrow
 \left(\bigotimes_{\text{children }D} V_D/S_D\right)\otimes V_{\mathrm{leftover}}\right],
\qquad S_C=K_C+U_C,
\]
where \(U_{\mathrm{root}}=0\). The kernel of a tensor product of quotient maps is the sum of the spaces with a kernel factor. Recursing shows that \(S_{\mathrm{root}}\) is the sum of the ambient spaces \(U_C\otimes V_{C^c}\), and hence \(D_P\in S_{\mathrm{root}}\).

Fix all dimensions \(\dim S_C\). The pairs consisting of a tensor \(T\) and subspaces \(S_C\) satisfying \(K_C\subseteq S_C\), \(\dim S_C-\dim K_C\leq r_C\) and \(T\in S_{\mathrm{root}}\) form a closed incidence in tensor space times a product of Grassmannians. The universal child quotient maps are surjective with kernels of constant rank, and the inclusions of these kernels in the universal \(S_C\) are closed conditions. The projection to tensor space is closed by projectivity. There are finitely many dimension tuples, so a border decomposition with the fixed layout also gives such subspaces for \(T=D_P\).

Act on each basis label \(a\) at each position \(p\) by a scalar \(z_{p,a}\), subject for every block \(B\) and label \(a\) to \(\prod_{p\in B}z_{p,a}=1\). This torus fixes \(D_P\). A one-parameter subgroup distinguishing the finitely many different characters in the \(V_C\) degenerates the subspaces in their Grassmannians to character-graded subspaces. The incidences persist. Each limit is fixed by that subgroup, and the subgroup has exactly the same weight spaces as the torus by the distinguishing choice.

For a boundary tuple \(\lambda\) at \(C\), let \(f_{C,\lambda}\) fix those boundary labels on positions in \(C\) and sum over the labels of the blocks wholly contained in \(C\). This is a weight vector. Distinct boundary tuples have distinct characters. The positions of a split block lying in \(C\) form a nonempty proper subset, so their product is a nontrivial character for the given label \(a\). Distinct labels use separate torus factors. Whole blocks contribute the trivial character.

Call \(\lambda\) removed at node \(C\) if \(f_{C,\lambda}\) has nonzero image modulo \(K_C\) and zero image modulo \(S_C\). Its image lies in \(S_C/K_C\). Different removed tuples give independent images by their distinct characters, so there are at most \(r_C\) of them.

Expand \(f_{C,\lambda}\) by choosing labels on the blocks wholly in \(C\) that meet several child or leftover pieces. Blocks wholly inside a single child are already summed in the child vector. For fixed choices the image modulo \(K_C\) is a product of the child vectors modulo their \(S_D\) and the leftover vectors. The product is nonzero exactly when every child vector survives. Different choices of the internal labels differ in an individual piece's boundary character, since a block meeting several pieces crosses each piece it meets. The products occupy different sectors in the tensor product of graded spaces. Their sum cannot cancel, even if some total characters coincide.

Suppose a global label assignment avoids every removed boundary tuple. Induction from the leaves shows that the vector at each node for this assignment survives modulo its \(S_C\). At a parent, the assignment produces a surviving summand modulo \(K_C\), and its boundary tuple is not removed there. The root conclusion contradicts \(D_P\in S_{\mathrm{root}}=K_{\mathrm{root}}\). Thus the removed tuples cover all global assignments.

A uniform global assignment hits a chosen tuple on \(\partial C\) with probability \(1/\prod_{B\in\partial C}n_B\), giving the inequality by the union bound. The matching upper bound expands in the boundary labels of a minimizing cut. If the minimum is \(M\) and \(\sum_C r_C=M\), a positive count on a nonminimizing cut would make the sum in the inequality strictly smaller than one.

At equality the chosen label cylinders are pairwise disjoint, since their individual probabilities already sum to one. Thus two cuts with disjoint sets of split blocks cannot both occur in an optimal layout. Any two nonempty cylinders on disjoint label sets intersect. Conversely, a tiling by cylinders on minimizing cuts gives an optimal ordinary decomposition.

## Literature

This settles a compatible-family case of Naslund's Problem 13 and of Peng's superlinear question for products of diagonal tensors. Peng proves the superlinear threshold for at most five allowed partitions. The compatible-layout classification allows arbitrary numbers of cuts and arbitrarily large diagonal blocks.

- [Naslund, Problem 13](https://arxiv.org/abs/1701.04475)
- [Karam, Question 1.3](https://arxiv.org/html/2310.11356)
- [Peng, Theorem 3 and the question following it](https://hexagonmath.org/pdf/2611.01470v1)
- [Sawin–Tao, Proposition 4](https://terrytao.wordpress.com/2016/08/24/notes-on-the-slice-rank-of-tensors/)
