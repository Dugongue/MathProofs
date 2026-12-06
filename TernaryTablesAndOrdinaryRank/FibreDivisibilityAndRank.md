# Fibre divisibility and the ordinary rank of independent AND presentations

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider a system of Boolean quadratic equations on a finite binary vector space \(V\) whose solution set projects linearly onto exactly \(A^m\). Let \(R\) be the ordinary rank of the generic linear combination of the alternating polar forms. There is no bound on the number of auxiliary coordinates.

Eliminate the common radical as follows. Let \(W\) be the common radical, choose \(V=U\oplus W\), and write the equations on \(u+w\) as \(q(u)+Lw=0\) for one fixed linear map \(L\). Put \(t=\dim U\). The compatibility space \(C\) consists of linear combinations of \(q\) by the functionals annihilating \(\operatorname{im}L\). Write \(k=\dim C\), and let \(S\subseteq U\) be the common zero set of all compatibility equations.

**Theorem.** The ordinary generic polar rank satisfies
\[
 R\ \ge\ 2\bigl(t-k+m-\lfloor\log_2|S|\rfloor\bigr).
\]
In particular \(R\ge2m\) whenever the effective feasible density satisfies
\[
 \frac{|S|}{2^t}<2^{1-k}.
\]
For \(k\ge1\), a sufficient condition for this density inequality is minimum polar rank at least \(2k\) among the nonzero elements of \(C\). For \(k=0\) the inequality is automatic. The rank conclusion therefore covers compatibility spaces with nonzero quadratics, and the density form also applies to some systems with low-rank compatibility combinations.

The estimate uses only the number of feasible effective points. It does not require an affine feasible set, quadratic coordinates with small ordinary individual ranks, uniform witness multiplicities, or an affine lift.

## Exact divisibility of quadratic solution counts

Let \(p_1,\ldots,p_d\) be binary quadratics on an affine space of dimension \(n\), and suppose every scalar combination has polar rank at most \(2s\). For every prescribed right-hand side \(b\in\mathbb F_2^d\), the number of solutions to \(p_i=b_i\) is divisible by
\[
 2^{n-d-s}
\]
when \(n-d-s\ge0\).

For a quadratic \(f\), let \(\beta(f)\) be its mean sign. If the polar rank of \(f\) is \(r\), then \(\beta(f)\) is zero or \(\pm 2^{-r/2}\). Indeed squaring the mean, substituting one input as a translate of the other and summing the character over the first input leaves only translations in the polar radical. On this radical the normalized quadratic is linear, so if its sign mean is nonzero it is one, giving \(\beta(f)^2=2^{-r}\). Alternating ranks are even. Character orthogonality therefore gives the count
\[
 2^{n-d}\sum_{\lambda\in\mathbb F_2^d}
 (-1)^{\lambda\cdot b}\beta\left(\sum_i\lambda_i p_i\right).
\]
Each signed term after multiplication is an integer multiple of \(2^{n-d-s}\). This includes the constant combination. Dependencies between equations cause no problem.

As a separate consequence, the indicator of a fibre of such a quadratic map has Boolean degree at most \(d+s\). Restrict it to any coordinate subcube of dimension greater than \(d+s\); the sum of its values there is even by divisibility. The sum on the subcube in which precisely the variables in a monomial are free and all others are zero is the coefficient of that monomial modulo two. Thus higher-degree coefficients vanish. Restriction to any affine subspace never increases polar rank, so the same parity estimate applies in arbitrary affine coordinates.

## Singleton slices of the projected fibres

Each \(u\in S\) gives exactly one visible point. The reason is that \(\pi(\ker L)\) stabilizes \(A^m\) by translation, while \(A^m\) has trivial translation stabilizer. The latter fact follows from affine independence of the four points in a single block and then projection to each block. A linear right inverse of \(L\) on its image, extended linearly to the full coefficient space, yields a quadratic formula \(\Phi(u)\) for that visible point, defined on all of \(U\). Every polar of a coordinate of \(\Phi\), and every compatibility polar, belongs to the restriction of the original pencil.

For a desired visible point \(a\in A^m\), the effective fibre consists exactly of the common zeros of the \(k\) basis compatibility equations together with \(m\) further quadratics, one condition per block. To define this condition, let \(g_i\) be the affine form in the three visible coordinates of block \(i\) whose restriction to \(A\) is the indicator of the desired \(a_i\). This exists by affine independence. Use \(g_i(\Phi(u))=1\). It is quadratic and its polar belongs to the restricted original span. On \(S\) it has precisely the desired interpretation.

Choose a visible point with a smallest nonempty effective fibre and call its size \(N\). The \(2^{2m}\) fibres partition \(S\), so \(N\le |S|/2^{2m}\). A finite nonempty subset of size \(N\) in a binary affine space has a singleton intersection with some affine subspace of codimension at most \(\lfloor\log_2 N\rfloor\). To see this, while there are distinct surviving points choose a linear functional separating a pair, then take the smaller of the two nonempty sides. Each such cut leaves at most half as many points. The cuts are taken within the current affine space and each increases the codimension by one. When the codimension reaches \(\lfloor\log_2 N\rfloor\) there is at most one surviving point.

Restrict the equations describing this chosen fibre to the isolating affine slice, of codimension \(j\le\lfloor\log_2 N\rfloor\). There is exactly one common zero. All scalar polar combinations still have rank at most \(R\), since they come from the original pencil and are then restricted to an affine slice. Divisibility with \(d=k+m\) and \(s=R/2\) therefore forces
\[
 t-j-k-m-R/2\le0.
\]
Using \(j\le\lfloor\log_2|S|\rfloor-2m\) gives the claimed rank lower bound.

Finally, if \(k\ge1\) and all nonzero compatibility combinations have polar rank at least \(2k\), then
\[
 \frac{|S|}{2^t}
 =2^{-k}\left(1+\sum_{0\ne c\in C}\beta(c)\right)
 \le 2^{-k}\bigl(1+(2^k-1)2^{-k}\bigr)<2^{1-k}.
\]
For \(k=0\), \(S=U\) and \(2^{1-k}=2\). This proves the exact-rank sufficient conditions.

## Compatibility equations sharing a selector factor

**Further sufficient condition.** The same exact-rank conclusion \(R\ge2m\) holds when every compatibility equation is a product \(a b\) of one common nonconstant affine bit \(a\) with an affine bit \(b\) depending on the equation. It also holds if the common affine factor is allowed to be \(a\) or its complement in the different equations. This case permits feasible density much larger than \(2^{1-k}\).

First note a direct consequence of the count argument. If a quadratic map on an affine space has image contained in \(A^m\) and its coordinate polar pencil has generic rank at most \(r\), then its image has at most \(2^{m+r/2}\) points. Each visible label fibre is defined by one quadratic point-indicator equation per block, so by divisibility a nonempty fibre has at least \(2^{\dim U-m-r/2}\) points whenever that exponent is nonnegative. When the exponent is negative the asserted capacity bound follows from the dimension of the domain alone.

Write \(H=\ker a_{\mathrm{lin}}\), and let \(R_H\) be the generic rank of the full original pencil restricted to \(H\) in the effective coordinates. Elimination of the common radical preserves the full rank, so all rank comparisons can use \(U\). On either selector slice, the compatibility equations are affine. The resulting feasible portions are therefore affine spaces or empty. Suppose \(R<2m\), so \(R\le2m-2\) by evenness. If \(R_H<R\), then \(R_H\le2m-4\); each selector branch has capacity at most \(2^{2m-2}\). Their union cannot be \(A^m\).

Suppose instead \(R_H=R\). For each compatibility equation \(c\) the polar restricts to zero on \(H\), and its pairing between the selector direction and \(H\) is \(b_{\mathrm{lin}}|_H\). This covector must lie in the row space of the generic restriction on \(H\), over the rational function field. In fact, introduce an independent parameter multiplying \(B_c\) in addition to the generic original combination. This does not increase the generic rank, since \(B_c\) belongs to the original span. The restriction on \(H\) does not change, while the cross row acquires that parameter times \(b_{\mathrm{lin}}|_H\). If it had any new component outside the row space, some vector in the radical of the generic restriction would pair nontrivially with the selector over the rational function field. Splitting off a nonsingular principal block of rank \(R_H\) inside \(H\) would leave an alternating block with a nonzero selector entry, increasing the rank by at least two. This is forbidden, so the stated row-space conclusion holds.

If one nonempty branch has a nontrivial affine cut \(b=0\), then its directional space lies in \(\ker (b_{\mathrm{lin}}|_H)\). Restricting an alternating form to the kernel of a nonzero covector in its row space drops its rank by two. Indeed, on the symplectic quotient by the radical the hyperplane is the orthogonal of a nonzero vector, and its restriction has that one-dimensional radical. Thus the affected branch has rank at most \(R-2\) and capacity at most \(2^{2m-2}\), while the other has capacity at most \(2^{2m-1}\). Their union is still too small. If neither nonempty branch has a nontrivial cut, then each is either the whole selector slice or empty. If one is empty, the other still has capacity at most \(2^{2m-1}\). If both are the entire slices, all of \(U\) is feasible and its capacity is again at most \(2^{2m-1}\). This exhausts the cases and proves the asserted rank bound.
