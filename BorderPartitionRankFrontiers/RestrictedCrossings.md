# Restricted partition rank of identity tensors

An identity tensor of dimension \(q\) on a pair of positions is \(\sum_{i=1}^q e_i\otimes e_i\). A product of identities can be grouped at shared vertices. For a fixed family of cuts, the restricted partition rank counts products across the allowed cuts. Its geometric border version takes the Zariski closure over an algebraic closure. Equivalently, one sums a flattening-rank-bounded tensor for each allowed cut and counts the sum of those bounds.

## Exact exponent for two cuts

Fix two cuts \(C,D\) and identity dimensions \(N^{w_e+o(1)}\) with \(w_e\ge0\). Orient the cuts by choosing a side of each. Let \(A,B\) be the total widths of identities crossed by both cuts whose ends on the two chosen sides agree or disagree, respectively. Let \(H\) be the total width crossed just by \(C\) and \(V\) the total crossed just by \(D\). Then the ordinary and geometric border restricted ranks are both \(N^{R+o(1)}\), where

\[
 R=
 \begin{cases}
 \min(H,V)+A+B,& |H-V|\ge2\min(A,B),\\[2mm]
 \dfrac{H+V+\sqrt{4(A^2+B^2)-(H-V)^2}}2,& |H-V|<2\min(A,B).
 \end{cases}
\]

The proof uses the Euclidean price and integral shifted-crossing theorems. The price comparison assigns a unit directional vector to each identity, with opposite endpoints at that vector and its negative. To each cut \(C\) it assigns the signed sum \(F_C\) of the crossed width vectors. The exponent is at least \(\min_C\|F_C\|\). Indeed if the group on \(C\) has rank at most \(N^\rho\), it factors through a wire between hubs at \(\pm\epsilon F_C/\|F_C\|\). Sending the external wires to the hubs decreases their cost from the origin by \(2\epsilon\|F_C\|\log_2 N+O(\epsilon^2\log N)+o(\log N)\). The central wire adds \(2\epsilon\rho\log_2 N\). If \(\rho\) is strictly below each cut norm, choosing fixed small \(\epsilon>0\) contradicts the exact price of the target. These network upper bounds also hold on the closures of sums of these networks with fixed ranks. Thus the comparison gives the same border lower bound. Multiple edges at a shared vertex can first be given separate endpoint modes, since splitting or regrouping them there preserves every allowed cut. [OpenAI, Euclidean geometry in the asymptotic spectrum of tensors, Theorems 1.1 and 4.1](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) · [Peng, Lemma A.1](https://hexagonmath.org/pdf/2611.01470v1) · [Sra, Lemma 2.1](https://hexagonmath.org/pdf/2611.01066v1)

Choose unit directions \(u,v\) for the two types of doubly crossed edges. Their contributions are \(Au+Bv\) on \(C\) and \(Au-Bv\) on \(D\). Align the singly crossed edges with the corresponding sum, choosing any direction when the sum vanishes. Varying the angle of \(u,v\) therefore gives

\[
 R\ \ge\ \max_{|\delta|\le 2AB}
 \min\bigl(H+\sqrt{A^2+B^2+\delta},\,V+\sqrt{A^2+B^2-\delta}\bigr).
\]

At the two endpoints the square roots are \(A+B\) and \(|A-B|\) in opposite orders. If \(|H-V|\ge2\min(A,B)\), the maximum is attained at an endpoint and equals the smaller of the two single-cut exponents. The ordinary upper bound then uses that cut alone. Otherwise the two quantities are equal at an interior maximizing \(\delta\). Their common value solves \((R-H)^2+(R-V)^2=2(A^2+B^2)\), giving the formula.

For the matching upper bound in the interior case, regard the intersections of the sides of the two cuts as four groups. Each doubly crossed type joins a pair of opposite groups. Merge the identities of each type into one identity by taking their product dimension. Apply the shifted crossing theorem at widths \(A,B\) and shift \(\delta\). It gives the two flattening ranks with exponents \(\sqrt{A^2+B^2+\delta}\) and \(\sqrt{A^2+B^2-\delta}\) across \(C,D\). Tensor all the remaining identities into each branch. This adds \(H\) and \(V\) to the two exponents, respectively. The theorem gives dimensions along a sequence with the stated logarithmic widths. To reach arbitrary dimensions of those widths, run the construction with its scale enlarged by any fixed relative slack, restrict each label, and let the slack decrease to zero. Width-zero identities may be reinserted at a total cost \(N^{o(1)}\). This proves the claimed exponent.

In particular, for a product of independent identities of dimension \(N\), any fixed cut family in which each cut crosses at least two identities has border rank at least \(N^{\sqrt2-o(1)}\). Give each identity its own orthogonal direction. The same conclusion holds for multipartition families of pair blocks, since each multipartition that splits two blocks can be coarsened to a cut that still splits those two. This supplies the superlinear bound for pair blocks in Peng's question about unrestricted fixed families of allowed partitions. [Naslund, Problem 13](https://arxiv.org/abs/1701.04475) · [Peng, question after Theorem 3](https://hexagonmath.org/pdf/2611.01470v1)

For two cuts and diagonal tensors on larger blocks, the same formula gives a lower bound after retaining a pair of positions per split block. A block split by both cuts has two positions that differ in both cut-membership bits. Indeed a set of codes in \(\{00,01,10,11\}\) varying in both coordinates contains a complementary pair. For a block split just once retain a pair crossing that cut. Contract all omitted positions with all-ones covectors. The contraction produces precisely the identity product used in the two-cut theorem and preserves each cut. If each block meets at most two intersection cells of the two cuts, the answer is exact. In that case, copying each retained label inside its cell recovers the original diagonal, by a linear map within a group that neither cut separates.

## Three of the four transversal cuts

A transversal cut of three independent identities crosses every identity. There are four such cuts up to swapping sides. For any three of them, if the logarithmic widths are \(t,t,c>0\), the ordinary and geometric border ranks are \(N^{R+o(1)}\) with

\[
 R=\frac{c+\sqrt{c^2+8t^2}}{2}.
\]

To prove the lower bound orient the omitted cut as \((+,+,+)\) and each retained cut as one sign flipped. Put \(x=R-c\), so \(x^2+cx=2t^2\) and \(0<x<2t\). Choose vectors \(v_1,v_2\) of length \(t\) with \(\|v_1+v_2\|=x\), and set \(v_3=-c(v_1+v_2)/x\). The three pairwise inner products equal \(-cx/2\). Thus every retained signed sum has length \(R\), and the price bound applies.

For the upper bound, relabel endpoints to write the retained cuts as \((+,+,+),(+,+,-),(+,-,+)\). Use a shifted crossing on the first two identities with shift \(\delta=cx\). Its exponents on the \((+,+)\) and \((+,-)\) branches are \(\sqrt{2t^2+\delta}\) and \(x\), respectively. Append the third identity to the latter, using \((+,-,+)\) at exponent \(x+c=R\). Express the first branch as the image, by local maps on its two sides, of an identity of width \(\sqrt{2t^2+\delta}\). Apply an unshifted crossing to that identity and the third one. This gives the two remaining cuts at exponent \(\sqrt{2t^2+\delta+c^2}=R\). Restriction from dimensions with a fixed logarithmic slack again supplies the upper bound along all widths. In particular the exponent is two when all three widths are one.

## Exact finite values

For three identities of dimension \(2\), the ordinary and geometric border restricted ranks are four if at least two transversal cuts are allowed. For three identities of dimension \(3\), both ranks are seven if at least three transversal cuts are allowed. These finite statements hold over every field.

For the lower bound write each identity as the pairing \(\langle u_i,v_i\rangle\) on a pair of copies of \(\mathbb P^{n-1}\). The Chow ring of the complement of the product-pairing hypersurface is \(\mathbb Z[x_1,x_2,x_3]/(x_1^n,x_2^n,x_3^n)\). In each pair the incidence divisor is the projectivization of the kernel of a bundle surjection \(\mathcal O^n\to\mathcal O(1)\). The projection formula and the projective bundle formula show that the image of its Chow groups in the ambient ring is the ideal generated by the sum of the two hyperplane classes. Localization on the union of these divisors gives the stated quotient. The Chern class of the factor chosen from a cut is the corresponding signed sum of the \(x_i\). In a border decomposition its product must vanish in this ring. In fact, on the generic fiber of a discrete valuation ring the chosen factors are nowhere simultaneously zero off the generic tensor hypersurface. The product of the Chern classes is represented there by a cycle supported on that hypersurface, by localization. Closing up and specializing that cycle preserves the class in the ambient product of projective spaces and gives a cycle supported on the special hypersurface. [Peng, proof of Theorem 1](https://hexagonmath.org/pdf/2611.01470v1) · [Fulton, Intersection Theory, §20.3](https://link.springer.com/book/10.1007/978-1-4612-1700-8)

Put \(A=x+y+z,\ B=x-y+z,\ C=x+y-z,\ D=x-y-z\). Signed permutations of \(x,y,z\) induce all permutations of these four forms up to sign, so it suffices to check decreasing multiplicity profiles. Pad any shorter product up to degree \(3(n-1)\). At \(n=2\), the coefficients of \(xyz\) for profiles \((3),(2,1),(1,1,1)\) are \(6,2,2\). At \(n=3\), the coefficients of \(x^2y^2z^2\) for \((6),(5,1),(4,2),(4,1,1),(3,3),(3,2,1),(3,1,1,1),(2,2,2),(2,2,1,1)\) are \(90,30,-6,18,-18,6,-6,10,-2\). The coefficients are obtained by multiplying the displayed linear forms in order \(A,B,C,D\). The nonzero integers give the required lower bounds on length.

For the upper bound on two identities of the same dimension \(n\), on one flattening write the identity matrix as \((I-S)+S\), with \(S\) the swap matrix on two labels. The matrix \(I-S\) has rank \(\binom n2\) because each distinct-label pair gives one rank-one \(2\times2\) block, over every field. The swap tensor \(S\) has rank one on the other transversal cut. At \(n=2\) use this decomposition on a pair of identities whose relative orientation differs in the two retained cuts and append the third identity. This gives length four. At \(n=3\) relabel three retained cuts as in the weighted proof. The rank-one branch of the first two identities costs three after appending the third identity. The other branch is a local image across its cut of an identity of dimension three. Splitting its product with the third identity by the same swap identity gives the remaining two cuts at total cost four. This yields length seven.
