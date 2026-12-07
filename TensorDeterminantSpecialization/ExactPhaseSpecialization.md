# Exact determinant phases under tensor specialization

Let \(k\) be a finite field and \(R\) a complete equal-characteristic discrete valuation ring containing \(k\), with fraction field \(K\) and finite residue field \(\kappa\). Let \(V_1,V_2,V_3\) have positive finite dimensions over \(k\). Write \(G=\prod_i\mathrm{GL}(V_i)\), \(N=\prod_i\mathrm{SL}(V_i)\) and \(W=\bigotimes_i V_i\). Fix a source tensor \(T\in W(k)\), a target \(S\in W(R)\), and prescribed determinants \(\delta_i\in R^\times\).

**Theorem.** Suppose \(\overline S\), the reduction of \(S\), lies in the geometric ordinary orbit of \(T\). If there is \(g\in G(K)\) with \(gT=S\) and \(\det(g_i)=\delta_i\) for every \(i\), there is such a transporter in \(G(R)\). In particular, the prescribed residue determinants are attained by an exact transporter over \(\kappa\). The given \(g\) can have poles of any size. This theorem allows disconnected and nonreduced scheme-theoretic stabilizers.

Conversely, let \(d_i=\operatorname{diag}(\delta_i,1,\ldots,1)\), and suppose \(d^{-1}S_K\) is geometrically in the \(N\)-orbit of \(T\) and the prescribed residue determinants are attained over \(\kappa\). After a finite purely inseparable extension of \(K\) of degree at most the degree of
\[
  N/H_{\mathrm{red}}\longrightarrow N/H,\qquad H=\operatorname{Stab}_N(T),
\]
there is an integral transporter with the prescribed determinants. When \(H\) is smooth, the lift already exists over \(R\).

Both directions are unconditional. In applying log-resolution profiles to tensor transporters over Laurent-series fields, the first direction converts any realization with unit determinants into an exact residue test whenever the special tensor retains the ordinary geometric orbit. For constant tensors and determinant targets over \(k\), a finite ramified extension with residue field \(k\) gives precisely the same prescribed-determinant comparison as \(k\) itself. A change of residue field replaces \(k\) in that comparison by the new residue field.

## Why the phase survives with poles

Normalize by \(d\), so the target is \(B=d^{-1}S\), and the acting matrices belong to \(N\). The ordinary geometric orbit \(\mathcal O_G\) and the special-linear geometric orbit \(\mathcal O_N\) are locally closed. Since \(N\) is normal in \(G\), translation by any geometric element of \(G\) sends an \(N\)-orbit in \(\mathcal O_G\) to another such orbit. All these orbits have the same dimension. An orbit in the boundary of the closure of an \(N\)-orbit has strictly smaller dimension, as \(N\) is geometrically connected. Consequently \(\mathcal O_N\) is closed inside \(\mathcal O_G\). In the forward direction \(B_K\) lies in \(\mathcal O_N\) and \(B_\kappa\) is in \(\mathcal O_G\), so \(B_\kappa\) also lies in \(\mathcal O_N\). In the converse direction \(B_\kappa\) lies in \(\mathcal O_N\) by the supplied residue comparison. In either case \(B\) is an \(R\)-point of \(\mathcal O_N\). For this last assertion, equations of the orbit closure that vanish generically vanish over the domain \(R\), and the locally closed orbit is open in its closure with both points of the trait landing there. [Milne, Algebraic Groups, Chapter 7](https://www.jmilne.org/math/Books/iAG2017.pdf#page=154)

The schematic stabilizer \(H\) over the perfect field \(k\) has a smooth reduced subgroup \(H_{\mathrm{red}}\). The map \(N/H_{\mathrm{red}}\to N/H=\mathcal O_N\) is finite flat and radicial. Indeed its fppf geometric fibre is \(H/H_{\mathrm{red}}\), which is zero-dimensional with one geometric point. Finiteness and flatness descend from the quotient chart, and the same geometric description shows universal injectivity. Let \(\ell\) denote its finite degree. In the forward direction the given transporter lifts \(B_K\) to \(N/H_{\mathrm{red}}\). Finiteness extends this lift to \(R\) by the valuative criterion. In the converse direction the unique point over \(B_K\) has a finite purely inseparable residue extension \(K'/K\), of degree at most \(\ell\). Extend the valuation and work over its integral valuation ring \(R'\). The field \(K'\) is again complete discretely valued and its residue extension is purely inseparable over the finite field \(\kappa\), hence trivial. The point over \(B_{K'}\) again extends by finiteness. [Milne, Algebraic Groups, §§3h and 7e](https://www.jmilne.org/math/Books/iAG2017.pdf#page=154)

Pulling back \(N\to N/H_{\mathrm{red}}\) gives a smooth \(H_{\mathrm{red}}\)-torsor \(P\) over the resulting valuation ring. The corresponding component torsor \(P/H_{\mathrm{red}}^\circ\) is finite étale. In the forward direction it has a point over the fraction field, so properness extends that point integrally. In the converse direction it has a residue point by the assumed comparison. The residue lift to \(N/H_{\mathrm{red}}\) used here is the unique one over \(B_\kappa\), by radiciality. A point of a finite étale scheme over the residue field of the complete valuation ring lifts to a section. Over the selected component the fibre torsor is under the smooth connected group \(H_{\mathrm{red}}^\circ\). Lang's theorem gives its residue point, and smoothness lifts that point integrally. Multiplying the resulting integral \(N\)-transporter by \(d\) restores the determinants \(\delta_i\). [Lang's theorem](https://doi.org/10.2307/2372673) · [Henselian local rings](https://stacks.math.columbia.edu/tag/04GE)

## Testing a phase by its first valued digit

Fix tensors \(T,S_0\) and a nonzero determinant tuple \(\delta^0\) over \(k\). Assume an ordinary comparison succeeds over \(k\), or more generally that the two have the same geometric ordinary orbit. Let \(L/k((t))\) be any finite extension with residue field \(\kappa\). Then the following conditions are equivalent.

1. A transporter over \(\kappa\) from \(T\) to \(S_0\) has determinants \(\delta^0\).
2. Three matrices over \(L\) have determinants congruent to \(\delta^0\) modulo the valuation ideal, and their tensor action on \(T\) is congruent to \(S_0\) modulo the valuation ideal.

For 2 implies 1, the determinant conditions make the matrices invertible. Apply the theorem with the integral target equal to their actual action on \(T\) and with their actual determinants. For 1 implies 2, a complete equal-characteristic local field with finite residue field contains the residue field as its coefficient field, extending \(k\). The constant transporter is itself an exact witness. If \(T\) has geometrically closed \(N\)-orbit, the same equivalence holds for arbitrary \(S_0\), since the closed orbit condition gives the required special-orbit incidence after diagonal normalization.

This specializes the log-resolution profile to an exact test. Monitor the coefficient errors \(gT-S_0\) and the determinant errors \(\det(g_i)-\delta_i^0\). These are polynomial observables. Their orders must all be at least one, including the value infinity at zero. The announced strict log resolution supplies a semilinear contact-order description of these inequalities over all extensions, by principalization and normal-crossings charts. At any fixed residue degree \(f\), the resulting set of feasible ramification indices \(e\) is either empty or all positive integers. In fact the same statement holds for separable extensions alone. If there is a residue transporter, put \(\kappa=\mathbb F_{q^f}\), embed \(k((t))\) into \(\kappa((u))\) by sending \(t\) to \(u^e\) if \(p\nmid e\), or to \(u^e(1+u)\) otherwise, and use the constant transporter. These embeddings have ramification \(e\), residue degree \(f\), are finite by the power-series module basis \(1,u,\ldots,u^{e-1}\), and are separable by the nonzero derivative. If there is no residue transporter, the first-digit theorem gives emptiness for every \(e\). The exact interpretation of the test and this empty-or-all law are independent of the resolution premise. The release-dependent description gives no polynomial bound on computing the contact charts. [Anonymous Resolution overview, Theorem A](https://www.math.ias.edu/~bhatt/resolutions/overview.pdf#page=17)

A polynomial amount of Laurent data certifies the first digit for given pole bounds. If mode \(i\) has entry valuations at least \(-b_i\) with \(b_i\ge0\), keep its entries modulo \(\pi^{M_i}\), where
\[
 M_i=1+\max\left((\dim V_i-1)b_i,\ \sum_{j\ne i} b_j\right).
\]
Replacing a matrix by any lift with the same truncation changes its determinant by terms of order at least \(M_i-(\dim V_i-1)b_i\), by multilinearity in its columns. In the tensor output, expand the difference by replacing one mode at a time. Each term has order at least \(M_i-\sum_{j\ne i}b_j\). Both are at least one. The finite Laurent polynomials therefore suffice to check the two first-digit conditions, by ordinary polynomial-length operations in the tensor format and the stated pole bounds.

## Exact finite precision when the stabilizer is smooth

If the geometric phase condition in the converse holds and an exact residue transporter with the intended phase is supplied, smoothness of \(H\) gives a deterministic lift modulo any chosen \(\pi^M\) by linear algebra. Here \(\pi\) is a uniformizer of \(R\), and the tensors and determinant units are input as truncated series. Suppose \(g\) is correct modulo \(\pi^m\), lifted arbitrarily to precision \(m+1\). Correct it by left multiplication with \(I+\pi^m X_i\) in each mode. In the residue field the required equalities are
\[
 \sum_i X_i\cdot \overline S
   = (S-gT)/\pi^m\bmod\pi,
 \qquad
 \operatorname{tr}(X_i)
   =(\delta_i-\det(g_i))/(\pi^m\overline{\delta_i})\bmod\pi .
\]
The dot means action on the indicated single mode. These equations follow by multiplying out the tensor action and using the first differential of determinant at the identity. Terms involving two corrections vanish modulo \(\pi^{m+1}\) since \(m\ge1\). The scheme of transporters over \(R\) is a torsor under the smooth stabilizer once the normalized target lies in \(\mathcal O_N(R)\). Formal smoothness guarantees a solution at every step, for every preceding choice. Thus \(M-1\) linear systems suffice, each of polynomial size in the dense tensor format. A directly checkable sufficient smoothness certificate is that the linearized stabilizer has dimension zero. More generally one may compare that dimension with a known smooth subgroup of the same dimension. Over a perfect field equality of tangent dimension and group dimension is the smoothness criterion.

## The inseparable extension can be arbitrarily large

Use the multiplication bimap of \(A=M_m(k)\), with its two input modes and output mode, where \(m=p^a\) and \(a\ge1\). The same argument applies to a covariant tensor by dualizing the two input modes, which only inverts the associated determinant phases. Over any field extension \(E/k\), an autotopy of matrix multiplication is
\[
  (L_u\sigma,\ R_v\sigma,\ L_uR_v\sigma),
  \qquad u,v\in\mathrm{GL}_m(E),\quad
  \sigma\in \operatorname{Aut}_{E\text{-alg}}(M_m(E)).
\]
For a direct proof, evaluate the bimap equation on each unit. The two images \(u,v\) of the units must be invertible because multiplication by them composes invertible linear maps. The adjusted common map \(L_{u^{-1}}R_{v^{-1}}h\), where \(h\) is the output map, is then multiplicative and unital. An algebra automorphism \(\sigma\) is inner and has determinant one as a linear map on \(A\); its left and right determinant powers cancel. The left and right multiplication determinants equal the \(m\)-th powers of the respective ordinary matrix determinants. Hence the full stabilizer determinant image is
\[
 \{(a_1^m,a_2^m,a_1^m a_2^m):a_1,a_2\in E^\times\}.
\]
[Skolem–Noether](https://stacks.math.columbia.edu/tag/074P)

Over \(k[[t]]\) change the input and output bases of \(T\) by diagonal transformations with determinants \((1+t,1,1+t)\). Call the new target \(S\). At \(t=0\) it is exactly \(T\). The two are geometrically special-linear isomorphic generically, since over an algebraic closure \(1+t\) has an \(m\)-th root. There is a special-linear transporter over \(L/k((t))\) exactly when \(1+t\) has a \(p^a\)-th root in \(L\), or equivalently \(t^{1/p^a}\in L\). In particular the required purely inseparable degree is exactly \(p^a\), and the base change realizes it by the displayed stabilizer. The base change \(t=X^{p^r}\) has such a root exactly when \(a\le r\), by the exact [power-series lemma](InseparablePhase.lean). Any root of the displayed unit in the fraction field is itself a unit in the valuation ring, so the series argument applies.

These statements give exact transfer and lifting from geometric or valued certificates. They do not supply a polynomial construction of such certificates for arbitrary raw inputs. The broader same-field polynomial reduction remains the question in the comparison of classical-group tensor problems. [Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)
