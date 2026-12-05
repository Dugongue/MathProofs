# Adding a matrix wire to determinant and permanent tensors

Let \(F\) be a field, \(E_q=\sum_{i=1}^q e_i\otimes e_i\), and let \(\widetilde R_F\) denote asymptotic tensor rank. An external wire \(T\otimes E_q\) has two new parties. Write \(D_n,P_n\) for the row-resolved \(n\)-party determinant and permanent tensors. All logarithms below are base two.

**Theorem.** Assume the spectral geometry and rectangular exponent statements specified below.

1. For every even \(n\ge 2\), writing \(M=\binom n{n/2}\), both \(T=D_n\) and \(T=P_n\) satisfy
   \[
   \widetilde R_F(T\otimes E_q)=qM
   \qquad\text{if}\qquad
   \log q\ge
   \max\!\left(256L,\,6L+\frac{3L^2}{\log(1+2/n)}\right),\quad L=n\log n.
   \]
   In particular the threshold has \(\log q=O(n^3\log^2 n)\).
2. Let \(T\in(F^3)^{\otimes3}\) be any tensor with the six permutations of \(0,1,2\) as its support, with each of their coefficients nonzero. For every integer \(q\ge1\),
   \[
   \log\frac{\widetilde R_F(T\otimes E_q)}{3q}
   \ \ge\ \frac{4}{225\bigl(\log(3q)-4/15\bigr)}.
   \]
   Its logarithmic excess over the limiting cut bound has order \(\Theta(1/\log q)\) as \(q\to\infty\). This holds for \(D_3\) and \(P_3\), and the lower bound is unchanged by varying all six nonzero coefficients.

The upper assertions use the projection and finite-cut estimates reproduced below from the spectral-space method. The lower assertion uses Strassen spectral duality, the semidirect sum inequality, and the exact rectangular formula. The rectangular identity used here is \(\omega_F(x,y,y)=x+y+y^2/(4x)\) for \(x\ge y>0\). The proofs below are written mathematics. [Liu, *A uniform exponent bound for asymptotic tensor rank*, Theorem 5.1](https://hexagonmath.org/pdf/2611.00972v1) · [Tomar, *Euclidean prices for tensors and graphs*, §2 and Lemma 5.4](https://hexagonmath.org/pdf/2612.00226v2) · [Li, *Semidirect sums of tensors and the matrix multiplication exponent*, Theorem 2.8](https://arxiv.org/html/2611.04175v1) · [OpenAI, *Exact square and rectangular matrix multiplication exponents over every field*](https://github.com/openai/math/blob/main/lean/docs/107.md)

## Six-term tensors

Fix a normalized spectral point \(\phi\) on three parties \(A,B,C\). Write \(d=d_\phi(A,C)\) and \(s=d_\phi(A,B)+d_\phi(B,C)\). Here \(d_\phi(i,j)=\log\phi(E_2)\) with the wire at \(i,j\). The wire rule gives \(\phi(E_r)=r^{d_\phi(i,j)}\) and \(s\ge d\) by contraction of two wires. For \(d>0\), Li's semidirect sum inequality asserts that
\[
\phi(U_1+\cdots+U_k)^{1/d}\ge \sum_{i=1}^k \phi(U_i)^{1/d}
\]
when the supports of the summands on \(A\) are pairwise disjoint and those on \(C\) are pairwise disjoint, with the \(B\) factor allowed to be shared. We use this inequality for labeled tensor factors in their coordinate spans.

Use two-character labels \(00,\ldots,22\) on each party of \(T^{\boxtimes2}\), where \(\boxtimes\) groups equal parties. At each outer party \(A,C\), put \(X=\{00,01,10,11\}\), \(Y=\{02,12,20,21\}\), and \(Z=\{22\}\). A supported term consists of three two-character labels whose three entries at each coordinate form a permutation of \(0,1,2\). Give \(A,C\) labels in \(X,Y,Z\) the integer weights \(2,1,0\), respectively. At \(B\), give \(22\) weight \(0\) and all other labels weight \(2\). Then the minimum total weight on the support is \(4\). Exactly the terms with outer class pairs
\[
(X,X),\quad(X,Z),\quad(Z,X),\quad(Y,Y)
\]
have weight \(4\). The other supported pairs \((X,Y)\), \((Y,X)\) have weight \(5\). Multiplying each coordinate at each party by the corresponding power of a parameter and retaining the lowest coefficient gives a degeneration.

Next project middle labels \(00,11,22\) only for analyzing the \((X\cup Z)\times(X\cup Z)\) summand. On \(A,C\) labels \(01,10\), there is a rank-two wire with the middle factor fixed at \(22\). On \(A,C\) labels \(00,11,22\), there is a copy of the original support with all coefficients squared, denoted \(T^{[2]}\). No cross terms survive this projection on the residual. The two \((Y,Y)\) blocks are \(\{02,12\}\times\{20,21\}\) and \(\{20,21\}\times\{02,12\}\). Each has four nonzero coefficients, one per distinct middle label in \(\{00,01,10,11\}\). Independent scaling of those middle labels makes each block separately isomorphic to \(E_2\) on \(A,B\) times \(E_2\) on \(B,C\). This individual isomorphism suffices for the semidirect inequality with common \(B\).

By monotonicity under degeneration, multiplicativity, the semidirect sum inequality first on \(Y,Y\) and the residual, and then the residual projection and semidirect sum inequality on its two pieces, it follows that
\[
\phi(T)^{2/d}\ge 2+2\cdot2^{s/d}+\phi(T^{[2]})^{1/d}.
\tag{1}
\]
Let \(m\) be the infimum of \(\phi(T)^{1/d}\) over all tensors with the prescribed support. This family is closed under coefficientwise squaring and its spectral values are at least \(1\). Taking the infimum in (1) yields \(m^2-m\ge 2+2\cdot2^{s/d}\).

Put \(z=2^{s/d-1}\ge1\). The inequality \(m\ge3z^{4/15}\) follows from
\[
2+4z-9z^{8/15}+3z^{4/15}\ge0 .
\]
The expression and its first derivative vanish at \(z=1\), and its second derivative is \(z^{-26/15}(504z^{4/15}-132)/225>0\) on \(z\ge1\). Also \(m\ge1\), so \(m^2-m\) is increasing in the relevant range. Thus
\[
\log\phi(T)\ge d\log 3+\frac4{15}(s-d).
\tag{2}
\]

Grouping the two extra wire factors into \(A,C\) cannot increase asymptotic rank. On the grouped tensor write \(x=\log(3q)-4/15\) and \(y=4/15\). Equations (1)–(2) bound its log spectral value below by \(xd+ys\) whenever \(d>0\). The maximum of \(xd+ys\) over the spectrum is \(\omega_F(x,y,y)=x+y+y^2/(4x)\), by the wire rule and spectral duality first for rational weights and then by continuity. The maximum is attained with \(d>0\), since \(d=0\) gives at most \(2y\), while \(x+y>2y\) for \(q\ge1\). This proves the lower bound in the theorem.

The price inequalities above may also be applied over an algebraic closure. Given a tensor over \(F\), extension cannot increase rank. An asymptotic upper over the closure descends by implementing a finite-extension rank decomposition over \(F\) with overhead subexponential in the number of copies. For this last fact, fix one decomposition over a finite extension \(K/F\), tensor the decomposition repeatedly over \(K\), and expand each product term along a fixed \(F\)-basis of \(K\); the overhead is bounded by \([K:F]^k\) for \(k\) parties, independently of the number of repetitions. Taking progressively better base decompositions gives invariance of asymptotic rank. This justifies using interpolation over an infinite field for degeneration monotonicity even when \(F\) is finite.

## Cut ranks and finite stabilization

For \(T=D_n\) or \(P_n\), a cut with \(k\) original rows on its first side has flattening rank \(\binom nk\) over every field. Indeed, rows in the flattening are indexed by assignments of column labels to the first \(k\) tensor legs. Assignments with a repeated label contribute zero. Group the others by their column sets \(I\). Each such row block connects only to the column block with set \(I^c\). Within that block the coefficients factor as the two permutation signs times a fixed sign in the determinant case, and are all \(1\) in the permanent case. Every block has rank one, with pairwise disjoint row and column coordinates. The same reasoning includes an empty shore.

Here are the spectral-space inputs for the upper assertions. For a normalized spectral point on a finite set of parties, place those parties in a complete CAT(0) spectral space. Moving a leg of dimension \(r\) changes the log price by at most \(\log r\) times the distance, and moving a single leg along a geodesic gives a convex log price. If \(A,B\) are two actual parties, put \(D=d(A,B)\le1\) and \(\eta=1-D\). A site projects to a point of \([A,B]\). If its distance from this point is \(h\) and the projection is at distance \(s_0\) from the nearer end, the projection inequalities are
\[
h\le3\sqrt\eta,\qquad h\le6\eta+\sqrt{6\eta s_0}.
\tag{3}
\]
They follow from \(h^2\le6\eta(s_0+h)\). Here are details for that inequality. The price \(\delta\) of the shared binary index on the triple is at most \(1\). For the tripod arms \(\alpha,\beta,\gamma\), with \(\gamma\) at the site being projected, the spectral tripod inequality gives
\[
\delta\ge\alpha+\beta+\gamma-(\alpha^{-1}+\beta^{-1}+\gamma^{-1})^{-1}
\]
with zero harmonic term if an arm vanishes. Since \(\alpha+\beta=D\) and \(\min(\alpha,\beta)\le s_0+h\), this gives \(\eta\ge\gamma^2/(\gamma+s_0+h)\). If \(\gamma\ge h/2\), we obtain \(h^2\le6\eta(s_0+h)\). This case covers an endpoint projection, by the CAT(0) Pythagorean inequality. For an interior projection, both angles between the ray of the site and the end rays are at least \(\pi/2\). If both are at least \(2\pi/3\), the cosine rule in the comparison triangles also gives \(\gamma\ge h/2\). Otherwise use the spectral tangent-plane development at an angle \(\theta\in[\pi/2,2\pi/3]\). This consists of blowing up at the projection, then at an interior point of the chosen end ray, whose sector on the side of the site is a Euclidean half-plane. Tangent development cannot increase \(\delta\). The developed triangle has base length \(D\) and height \(v=h\sin\theta\). Its price is half its perimeter. If \(u\) is the signed horizontal separation of its off-axis point from the nearer end of the original projection, then \(|u|\le s_0+h\). That end alone contributes at least
\[
\frac{\sqrt{u^2+v^2}-u}{2}=\frac{v^2}{2(\sqrt{u^2+v^2}+u)}\ge\frac{3h^2}{16(s_0+h)}
\]
to the half-perimeter excess over \(D\). The other end contributes a nonnegative amount. This proves the desired bound. The cases \(h=0\) and \(D=0\) follow directly from the diameter bound. [Tomar, hypotheses in §2 and tangent development in Lemma 5.4](https://hexagonmath.org/pdf/2612.00226v2) · [OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) · [OpenAI, *The matrix multiplication exponent is nine fourths*](https://github.com/openai/math/blob/main/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/paper.pdf)

For an arbitrary nonzero tensor with sum of log local ranks \(L\), let \(M\) be its maximum flattening rank. Project its original sites to the external wire segment. Independently send each projection to \(B\) with probability equal to its normalized coordinate, and to \(A\) otherwise. If the segment has length zero, the projected tensor has a single site and log price zero. Otherwise geodesic convexity bounds the log price after projection by the expected log price of the endpoint placements. At the endpoints the price is exactly \(D\) times the log rank of the corresponding cut, since local maps on the merged sites make the resulting matrix equivalent to the rank wire. For every \(\eta\), the bound \(h\le3\sqrt\eta\) in (3) gives
\[
\log \widetilde R_F(T\otimes E_q)-\log(qM)
\le \frac{9L^2}{4(\log q+\log M)}
\qquad(q\ge2).
\tag{4}
\]
Indeed, the log price excess at any point is bounded above by \(3L\sqrt\eta-\eta(\log q+\log M)\). Completing the square and maximizing by spectral duality proves (4). This also proves the upper order for the cubic assertion.

Now suppose that no two maximizing cuts of \(T\) differ in a single original leg of local rank exceeding \(1\), and that the next lower log cut rank is separated by \(g>0\). Let \(\zeta\) be the probability that independent endpoint rounding gives a suboptimal cut. When \(\eta\le1/256\), we have \(D\ge1/2\). Conditioning on all choices except one nontrivial leg shows that the probability of its less probable endpoint choice is at most \(\zeta\), since at least one of its two choices gives a suboptimal cut. Thus \(s_0\le\zeta\) for the projected position of every such site. By (3), the price increase from projected sites to original sites is at most \(6L\eta+\sqrt6L\sqrt{\eta\zeta}\). The endpoint expectation is at most \(D\log M-Dg\zeta\). The two terms involving \(\zeta\) sum to at most \(3L^2\eta/g\), by \(D\ge1/2\) and another completion of the square. The external wire contributes \(D\log q\), so the excess over \(\log(qM)\) is nonpositive if \(\log q\ge6L+3L^2/g\). For \(\eta\ge1/256\) the usual bound \(\log\phi(T)\le L\) suffices when \(\log q\ge256L\). A cut taking a maximizing cut of \(T\) and separating the new parties gives the exact lower bound \(qM\).

For even \(n\), all maximizing cuts have exactly \(n/2\) original rows on each side, so the single-leg hypothesis holds. Their log rank gap is
\[
g=\log\frac{\binom n{n/2}}{\binom n{n/2-1}}=\log(1+2/n).
\]
Substitution proves the first assertion. In the cubic assertion every one-leg cut is maximizing, and the strict lower bound demonstrates that the distinction between tied and separated maximizing cuts can occur for determinants and permanents themselves.
