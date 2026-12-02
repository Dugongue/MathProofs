# Contracting the complete anchor stripes

Choose three anchor rows and three anchor columns. Observe every entry from an anchor row to a nonanchor column and from a nonanchor row to an anchor column. Call this set of entries \(S\). The remaining cells lie in the anchor block or in the block with neither endpoint anchored. For any subset \(E\) of these remaining cells, let \(H_E\) be the bipartite graph of just those edges.

**Theorem.** In every characteristic, the rank-three determinantal matroid contracted by \(S\) is the restriction of the generic tensor-product matroid \(T(3,3)\) to the union of the two remaining blocks. In particular,
\[
\operatorname{rank}(S\cup E)=|S|+\operatorname{rank}_{T(3,3)}(H_E).
\]
Here \(T(3,3)\) assigns a generic vector of dimension three to each row and column vertex and represents an edge by the tensor product of its endpoint vectors. Thus Proposition 3.4 of Brakensiek, Dhar, Gao, Gopi and Larson gives a graph-only rank and closure criterion in this setting, including arbitrary partial observations of the anchor block. [Brakensiek, Dhar, Gao, Gopi and Larson, Proposition 3.4 and Theorem 1.6](https://mattlarson2399.github.io/Papers/BDGGL2026.pdf#page=12)

## Proof

On the dense chart with invertible anchor block \(M\), any rank-three matrix has a unique form
\[
\begin{pmatrix}M&C\\B&B M^{-1} C\end{pmatrix},
\]
where the entries of \(B,C,M\) are algebraically independent. The observed stripes consist of \(B,C\), so they are independent and contraction amounts to measuring transcendence degree over \(K=k(B,C)\). Set \(Y=M^{-1}\). The coefficients in the differential are computed with \(B,C\) fixed.

For the nonanchor entry \(b_iYc_j\), with \(b_i\) a row of \(B\) and \(c_j\) a column of \(C\), the differential is \(b_i(dY)c_j\). The differential of the anchor entry \(M_{ab}\) is the \((a,b)\) entry of \(-M(dY)M\). Introduce the invertible tangent coordinate change \(Z=M(dY)M\). In the \(Z\) coordinates, the anchor differentials are the negatives of the coordinate functionals and the nonanchor differentials are \((b_iY)Z(Yc_j)\). Over \(k(M)\) the transformed nonanchor vectors are jointly generic, as the two transformations are invertible and \(B,C\) were jointly independent. On each side of a generic \(T(3,3)\) representation, we may send the three generic anchor vectors to the coordinate basis by an invertible change, retaining generic nonanchor vectors over the field of anchor coordinates. The two Jacobian representations therefore have identical ranks, in any characteristic.

In characteristic zero the differential rank is exactly the desired relative transcendence degree. In characteristic \(p\), the absolute Jacobian in \((B,C,Y)\) has identity rows on the stripe coordinates. Eliminating those coordinates from the other rows gives absolute rank \(|S|\) plus the differential rank just computed. Over the perfect prime field the absolute Jacobian rank is a lower bound for the algebraic rank of \(S\cup E\). Both ranks are unchanged by scalar extension from the prime field, and the Jacobian rank agrees with characteristic zero by the cited theorem. An algebraic dependence among an entry subset in characteristic zero gives, after clearing denominators and dividing by the content, a primitive integer polynomial relation in those entries. The polynomial evaluation in the generic row and column factors is identically zero over the integers. In characteristic \(p\) the primitive polynomial reduces to a nonzero formal polynomial and still vanishes on the entries. This gives the matching upper bound on rank over every field of characteristic \(p\).

## When the anchor block is completely hidden

Let \(mathcal L\) be the span over \(K\) of the coefficient tensors \(b_i\otimes c_j\) of the observed nonanchor entries. These entries are linear forms in the nine free coordinates of \(Y\). An extra nonanchor entry is algebraic over the observations exactly when its coefficient tensor belongs to \(mathcal L\). In that case, the same linear combination of observed values recovers the entry rationally.

If \(mathcal L\) has dimension nine, solve for \(Y\) and invert to recover the entire matrix rationally. If \(mathcal L\) is proper, choose a nonzero \(K\)-linear functional on tensor coordinates vanishing on \(mathcal L\). Its value on the coefficient tensor of \(dM_{ab}\) is a nonzero polynomial in the independent entries of \(M\). Indeed, the nine monomials \(M_{ai}M_{jb}\) for \(1\le i,j\le3\) are distinct. The variable sets in row \(a\) and column \(b\) have only \(M_{ab}\) in common. Thus every hidden anchor entry increases differential rank and hence algebraic rank in every characteristic. No hidden anchor entry is algebraic until the tensor rank reaches nine.

For example, if the only observed nonanchor entries form a matching of size \(h\), their coefficient tensors have rank \(\min(h,9)\), as can be seen by specializing them to distinct basis tensors. Thus the threshold for completing the hidden anchor block is exactly nine matched observations.
