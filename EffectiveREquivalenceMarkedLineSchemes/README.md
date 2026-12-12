# Effective R Equivalence on Marked Universal Line Schemes

## Result

Let \(K\) be a number field, let \(F(X,Y)\in K[X,Y]\) be a squarefree homogeneous form of degree \(r\geq 3\), and put

\[
D=V(F)\subset \mathbf P^1_K,\qquad U=\mathbf P^1_K\setminus D.
\]

Fix a finite set \(S\) of finite places of \(K\). Call \(P\in U(K)\) \(S\)-integral for \(D\) when, after separately making the coefficients of \(F\) and the coordinates of \(P\) primitive at every finite place \(v\notin S\), the reduction of \(P\) is not in the reduction of \(D\). Equivalently, \(F(P)\) has no zero of contact outside \(S\).

The following holds.

1. Every \(R\)-equivalence class in \(U(K)\) is a singleton. In contrast, all points of \(\mathbf P^1(K)\) lie in one direct \(R\)-equivalence class.
2. Assume OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A from the December release. Then the \(S\)-integral set \(U(K)\) is finite and effectively listable from \(K,F,S\). More precisely, for every rational \(0<\varepsilon<r-2\), the theorem computes a proper closed subset \(Z\subset\mathbf P^1_K\), containing \(D\), and a constant \(C\), such that every \(S\)-integral \(P\in U(K)\setminus Z(K)\) satisfies

\[
(r-2-\varepsilon)h(P)\leq d(K)+C+O_{K,F}(1).
\]

The points in \(Z(K)\cap U(K)\) form a finite effectively computable set, and the remaining points can be found by enumerating \(K\)-points of the displayed height bound.

By Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, Theorem 2.1, there is a smooth hypersurface \(X/K\) whose full scheme of lines is \(\mathscr F_1(X)\simeq\mathbf P^1_K\). Therefore the statement applies verbatim to any reduced degree-\(r\) marked divisor on this universal line scheme: the allowed marked lines \(U(K)\) have no nontrivial \(R\)-chains in the line-parameter space, and their \(S\)-integral members are effectively finite under the stated Vojta input. This is a statement about \(R\)-equivalence of line parameters, not about \(R\)-equivalence of points of \(X\).

## Proof

For the \(R\)-equivalence assertion, let \(f: \mathbf P^1_K\to U\) be a morphism. Suppose that \(f\) is nonconstant and write \(e>0\) for its degree as a map to \(\mathbf P^1_K\). The form \(F\) is a section of \(\mathcal O_{\mathbf P^1}(r)\). Since the image of \(f\) is contained in \(U\), the pullback \(f^*F\) is a nowhere-vanishing section of \(\mathcal O_{\mathbf P^1}(re)\). This is impossible: every nonzero section of a positive-degree line bundle on \(\mathbf P^1\) has a zero over an algebraic closure. Thus every morphism \(\mathbf P^1_K\to U\) is constant. A direct \(R\)-equivalence, and hence any chain of them, can connect only equal points.

On the complete parameter space, two distinct points \(P,Q\in\mathbf P^1(K)\) are joined directly by an automorphism of \(\mathbf P^1_K\) carrying \(0\) and \(\infty\) to \(P\) and \(Q\). Hence \(\mathbf P^1(K)\) has one direct \(R\)-equivalence class.

For effectivity, \(D\) is a reduced geometrically normal-crossings divisor on the smooth proper curve \(\mathbf P^1_K\), and

\[
K_{\mathbf P^1}+D\simeq\mathcal O_{\mathbf P^1}(r-2).
\]

Apply the cited Vojta theorem with \(A=\mathcal O_{\mathbf P^1}(1)\), degree bound \(1\), the specified integral model and \(S\), and the chosen \(\varepsilon\). It computes a proper closed \(Z\) containing \(D\) and a positive integer \(C\) for which

\[
h_{K_{\mathbf P^1}+D}(P)
 \leq d(K(P))+N_S(D,P)+\varepsilon h(P)+C
\]

for every \(P\notin Z\) of degree at most \(1\) over \(K\). For \(P\in U(K)\) that is \(S\)-integral, \(K(P)=K\) and \(N_S(D,P)=0\). Comparing the height of \(K_{\mathbf P^1}+D\) with \((r-2)h\), and absorbing the fixed height-normalization error, gives

\[
(r-2-\varepsilon)h(P)\leq d(K)+C+O_{K,F}(1).
\]

Because \(Z\) is proper in \(\mathbf P^1\), \(Z(K)\cap U(K)\) is finite. Its defining homogeneous equations are computed by the theorem, so its \(K\)-rational points can be obtained by factoring the resulting univariate equations over \(K\). The bounded-height part of \(U(K)\setminus Z(K)\) is finite by Northcott's theorem and is effectively enumerated in projective coordinates over \(K\); checking the finitely many places in \(S\) and the equation \(F(P)\neq0\) leaves exactly the \(S\)-integral points.

There is also a numerical version from OpenAI, *The abc conjecture*, Theorem B. With \(d=[K : \mathbf Q]\), for every rational \(0<\eta<r-2\), it gives

\[
(r-2-\eta)h(P)\leq N_K^{(1)}(F,P)+C_{d,r,\eta}\bigl(1+h(F)+\delta_K\bigr).
\]

For an \(S\)-integral point, the truncated contact count is at most
\(
[K : \mathbf Q]^{-1}\sum_{v\in S}\log N v
\),
so this independently yields a uniform height bound with the expected \(r-2\) logarithmic-canonical coefficient. The Vojta application above is the part that supplies an explicitly computed proper exceptional set and a complete finite enumeration argument.

## Status

Informal proof. The \(R\)-equivalence argument and the line-parameter transfer are unconditional. Finiteness and effective enumeration use the stated conditional input: OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A. The final displayed numerical sharpening uses OpenAI, *The abc conjecture*, Theorem B. No claim of priority or novelty is made, and no Lean formalization is supplied.

## Scientific citations

- David Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, Theorem 2.1, [2612.00619v1](https://hexagonmath.org/2612.00619v1).
- OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, December release, [paper.pdf](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).
- OpenAI, *The abc conjecture*, Theorem B, December release, [paper.pdf](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
