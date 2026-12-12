# Bounded Discriminant Decorations on Log General Type Line Schemes

## Result and status

This is an informal written theorem. Let (K) be a number field, let (C/K) be a smooth projective geometrically integral curve, let (Dsubset C) be a reduced effective divisor, and put (U=Csetminus D). Assume

\[
 a=\deg(K_C+D)=2g(C)-2+\deg D>0.
\]

Let (T) be a finite étale (K)-scheme, set (W=C\times_KT), and mark (E=D\times_KT). Fix a proper integral model, a finite set (S) of places containing its bad places, an integer (r\ge1), and (B\ge0). Consider geometric points (w\in W(\overline K)\setminus E) with (F=K(w)) satisfying

\[
 [F:K]\le r,
 \qquad
 d(F):=\frac{\log|\operatorname{Disc}F|}{[F:Q]}\le B,
\]

and whose reduction avoids (E) outside (S). Assuming OpenAI's effective truncated Vojta inequality, the set of such points is finite and effectively listable from the displayed data. The same is true after replacing each point by the corresponding line on a smooth hypersurface whose full line scheme is (W).

Every direct (R)-equivalence class on (W(L)\setminus E(L)) is a singleton for every field extension (L/K). The only exceptional curve case is \(C_L\simeq\mathbf P^1_L\) with \(D_L=\varnothing\), where all points of \(\mathbf P^1(L)\) lie in one direct (R)-equivalence class.

The finite étale decoration (T) may simultaneously contain (i) a finite set of Manin degree vectors obtained from full-rank marked sphere-extension data and (ii) a finite Galois root scheme. The first is effectively enumerable under OpenAI's effective (abc) theorem; the second is recoverable from synchronized labelled Frobenius observations at the subgroup-generator threshold, with an effective prime supply under OpenAI's Dedekind-ERH theorem. No period or tensor assertion is inferred from these finite decorations. No formal verification is claimed.

## The bounded-discriminant theorem

Choose an ample line bundle (A) on (C), write (ell=\deg A), and write (h_A) for a Weil height. Apply OpenAI's effective truncated Vojta inequality to the smooth proper curve (C/K), the reduced divisor (D), the model and (S), degree bound (r), and a rational (0<\varepsilon<a/\ell). It computes a proper closed subset (Z\subset C), containing (D), and a constant (C_0) such that every (x\in U(\overline K)\setminus Z) with (F=K(x)) and ([F:K]\le r) satisfies

\[
 h_{K_C+D}(x)
 \le d(F)+N_S^{(1)}(D,x)+\varepsilon h_A(x)+C_0.
\]

On a curve, heights for (K_C+D) and ((a/\ell)A) differ by a bounded constant. For an (S)-integral point, (N_S^{(1)}(D,x)=0). Hence there is an effectively known constant (C_1) for which

\[
 (a/\ell-\varepsilon)h_A(x)\le B+C_1. \tag{1}
\]

The points in (Z\setminus D) form a finite geometric set, so their points of degree at most (r) can be listed by finite field arithmetic. The points outside (Z) satisfy (1). There are only finitely many fields (F) of bounded degree and bounded discriminant, by the effective form of Hermite's theorem. Enumerate those fields, enumerate their (C(F))-points of the height bound in (1), and test the equation of (D) and the finitely many reduction conditions outside (S). This gives exactly the desired list. The same argument works for (W=C\times T): a point of (W) is a point of (C) together with a point of the finite étale scheme (T), and the residue field still has bounded degree and discriminant.

The positivity assumption is the precise one used in (1). It includes (g(C)\ge2) with (D) arbitrary, (g(C)=1) with (D\ne\varnothing), and (C\simeq\mathbf P^1) with at least three geometric marks. The theorem makes no finiteness claim when (a\le0).

## Exact (R)-equivalence

Let (L/K) be any extension. A direct (R)-equivalence in (U(L)) is supplied by a morphism (f\colon\mathbf P^1_L\to U) taking (0) and (\infty) to the two points. If (g(C)\ge1), a nonconstant map (\mathbf P^1_L\to C_L) is impossible by Riemann--Hurwitz: its left side is (-2), while the right side is nonnegative for (g(C)=1) and positive for (g(C)\ge2). If (C_L) has genus zero and (D\ne\varnothing), pull back a section cutting out (D). A nonconstant map has positive degree, so the pullback section has positive degree and therefore a zero over an algebraic closure; this contradicts that the image lies in (U_L). Thus every map to (U_L) is constant whenever (C\not\simeq\mathbf P^1) with (D=\varnothing), and all (R)-classes are singletons.

In the remaining case (U=C\simeq\mathbf P^1), an automorphism of (mathbf P^1_L) carries (0,\infty) to any prescribed ordered pair of points. Hence all points lie in one direct class. The finite étale factor (T_L) does not change the argument: a morphism from connected (mathbf P^1_L) to a finite étale scheme is constant, so the decoration cannot jump during an (R)-chain.

## Transfer to actual lines

Embed the projective scheme (W) by a very ample line bundle. Ganz's full line-scheme theorem gives, over the infinite field (K), a projective space and a smooth hypersurface (H) with

\[
 F_1(H)\simeq W,
 \qquad
 \mathcal U_1(H)\simeq W\times\mathbf P^1,
\]

scheme-theoretically over (K). Therefore every (w\in W(L)) is an actual (L)-line on (H_L), and the marked condition (w\notin E) is a condition on the line parameter itself. The universal incidence correspondence preserves residue fields, degrees, discriminants, and reduction conditions. Consequently the list from the bounded-discriminant theorem becomes a finite effective list of marked lines, with no new geometric points introduced by the realization.

This transfer also preserves the exact (R)-statement about parameters. It does not assert that the corresponding points of (H), or arbitrary chains of curves on (H), have the same (R)-equivalence. The assertion concerns the parameter space of the selected lines.

## Manin decorations

Here is an explicit finite source for the first factor of (T). Fix (q\ge3), an even sphere dimension, a quadratic sphere-extension system, and an integral marking matrix (A) of full column rank. A marked degree vector (x) satisfies the quadratic extension equations and, in every row, both (u=(Ax+c)_i) and (u-h_i) are nonzero (q)-full integers.

For one row put (g=\gcd(|u|,|h_i|)) and (H=\max(|u|,|u-h_i|,|h_i|)). After division by (g), the three absolute values form a primitive additive triple. Since a (q)-full integer (v) has (\operatorname{rad}(|v|)\le |v|^{1/q}), its radical is at most

\[
 H^{2/q}|h_i|/g.
\]

Apply effective (abc) with (\varepsilon_q=1/(4q)). The explicit (abc) threshold gives a computable bound

\[
 H\le B_q(h_i):=\max\{T_q|h_i|,|h_i|^{K_q}\},
\]

where (T_q=\operatorname{tow}_6(10^{15}(4q+1))) and (K_q) is any integer at least

\[
 \frac{1+\varepsilon_q}{1-2(1+\varepsilon_q)/q}.
\]

Choose an invertible square row submatrix (A_I). Cramer's rule bounds every coordinate of (x) in an explicit finite box depending on the (B_q(h_i)), the shifts, and the cofactors of (A_I). Exhaustive testing of that box gives the finite Manin set (M). Thus (M_K) is a finite effectively presented factor of (T). If the sphere-extension construction uses the usual multiplier \(L\) on each attached cell, each admissible degree vector contributes the fixed finite fibre coming from the corresponding group \(\pi_{2d}(S^d)\), because multiplication by \(L\) kills that finite ambiguity. This paragraph uses only the displayed effective (abc) input and the stated full-rank marking hypotheses.

## Synchronized Frobenius decorations

Let (R) be the geometric root set of a separable polynomial whose splitting field is a finite Galois extension (K'/K) with group (G). For a good labelled prime \(\mathfrak p\) of (K'\) above a rational prime, retain the chosen prime, so its Frobenius is an element (g\in G), not merely a conjugacy class. For a tuple \(\boldsymbol{\mathfrak p}=(\mathfrak p_1,\ldots,\mathfrak p_j)\), let (J_R(\boldsymbol{\mathfrak p})\) count the same roots that reduce to residue-field points at every chosen prime. Then

\[
 J_R(\boldsymbol{\mathfrak p})=|R^{\langle g_1,\ldots,g_j\rangle}|. \tag{2}
\]

Indeed, a good root is rational after reduction at \(\mathfrak p_i\) exactly when it is fixed by (g_i), and requiring the same root at all primes is intersection of the fixed-point sets. Every subgroup (H\le G) has a generating tuple of length at most (d_*(G)=\max_{H\le G}d(H)). Hence observations of length at most (d_*(G)), including the empty observation, give every subgroup mark (m_H(R)=|R^H|). Ordering subgroup conjugacy classes by decreasing order makes the table-of-marks matrix triangular with nonzero diagonal; back-substitution recovers every orbit multiplicity and therefore (R) up to (G)-equivariant isomorphism.

Under OpenAI's Dedekind-ERH theorem and its effective Chebotarev corollary, the finitely many labelled primes needed for a prescribed finite list of group elements can be found effectively after excluding the finite bad set. Thus (R) is an effectively recoverable finite étale decoration. This use of synchronized observations is essential: separate one-prime counts retain only individual fixed-point data and do not determine the subgroup marks in (2).

Taking

\[
 T=M_K\times_K R
\]

in the main theorem gives one line-scheme parameter for every simultaneously selected curve point, Manin degree vector, and Galois root label. The three labels remain synchronized because they are coordinates of one point of the product (W=C\times_KT), while the bounded-discriminant argument still applies to the single curve factor.

## Scientific citations

- OpenAI, *Vojta's conjecture and strong Bombieri--Lang*, Theorem A, effective truncated Vojta inequality, [paper.pdf](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).
- OpenAI, *The abc conjecture*, Theorem A, effective (abc), [paper.pdf](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
- OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1 and Corollary A.1, [paper.pdf](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).
- David Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, full line-scheme theorem (Theorem 2.1 in the public version), [arXiv:2612.00619](https://arxiv.org/abs/2612.00619).
- Riemann--Hurwitz formula, [Stacks Project, Tag 0C1B](https://stacks.math.columbia.edu/tag/0C1B).
