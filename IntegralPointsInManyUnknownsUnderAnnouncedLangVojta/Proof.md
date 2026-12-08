# Integral points in many unknowns under the announced Lang–Vojta statement: proofs

"Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs.

## 0. The input, read literally

BombieriLangHeights.lean, `Arithmetic.LogarithmicHeights.SpecialWith G` with G(g) = ack(21, g + 5) (`Special`):

for all g, M, r, e and homogeneous integer forms B_1, …, B_r in y_0, …, y_M of degree e, with M + r ≤ g and every B_j
g-bounded (degree ≤ g, sum of |coefficients| ≤ 2^g), for every number field F and every y ∈ F^{M+1} with y_0 = 1 and
some B_j(y) ≠ 0, one of the following holds:

- (H) logHeight y ≤ G(g)·count_B(y) + G(g + [F:Q])(1 + log|disc F|), where count_B(y) is the sum of log N𝔭 over primes
  𝔭 of O_F at which, for every j, B_j(y) is more 𝔭-divisible than y_b^e for some b;
- (E) there is a site X (a Q-irreducible affine variety with chosen coordinates and transcendence basis) of positive
  dimension, with `X.Size (G g)`, such that y ∈ X, X lies in every g-bounded integer hypersurface through y, and
  `¬ LogGeneral X B e`.

`ProjectiveHeights.SpecialWith` is the same without boundary (count omitted) and with `¬ IsGeneralType` in (E).

We use from the repository package PointsOffSpecialSubvarietiesDecidable:
- (L) Lemma 1 there: for fixed s, M, n the sites of size s and dimension n in A^M form a finite computable list, and
  containment in a given closed W is decidable.
- (C) with B = (y_0), e = 1: for y = (1, x) with x ∈ O_{F,S}^M, count_B(y) ≤ Σ_{𝔭∈S} log N𝔭; and if W's equations are
  g-bounded and g ≥ M + 1, any site in (E) for y ∈ W lies in W. "LogGeneral X (y_0) 1" is log general type of the affine
  variety X ∩ A^M (weakest step, inherited).

## 1. Degree thresholds (PROVED)

**Lemma 1.1.** Let V ⊂ A^n be cut out by f_1, …, f_c of degrees d_1, …, d_c, with closure V̄ ⊂ P^n a smooth complete
intersection of dimension n − c ≥ 1 and D = V̄ ∩ H_∞ smooth. Then K_{V̄} + D = (Σd_i − n)H|_{V̄}.

*Proof.* Adjunction: K_{V̄} = (Σd_i − n − 1)H; D ∈ |H|. ∎

So (V̄, D) is a smooth pair and κ̄(V) = dim V if Σd_i ≥ n + 1, κ̄(V) = 0 if Σd_i = n, κ̄(V) = −∞ if Σd_i ≤ n − 1.
Smoothness of V̄ and of D is decidable (Jacobian criterion with Gröbner bases), and when D is smooth, V̄ is smooth
along D (the partial derivatives at infinity are those of the leading forms). For a hypersurface (c = 1) the threshold
is d ≥ n + 1, extending d ≥ 4 for three unknowns.

## 2. Dimension drop and the computable exceptional set

**Theorem 2.1 (CONDITIONAL on `LogarithmicHeights.Special`).** Let W ⊂ A^n_Q be geometrically irreducible (over Q,
or Q-irreducible with log-general-type geometric components) and of log general type. Choose g ≥ n + 1 with W's
defining equations g-bounded. Let Z_W be the union of all sites of size G(g) contained in W of dimension 1, …, dim W − 1.
Then Z_W is a computable proper closed subset of W, and for every number field F and finite S, every
x ∈ W(O_{F,S}) ∖ Z_W satisfies h(x) ≤ G(g)·Σ_{𝔭∈S} log N𝔭 + G(g + [F:Q])(1 + log|disc F|).

*Proof.*
- Computability of Z_W: (L) lists the finitely many candidate sites; containment in W is decidable; take those of
  dimension < dim W.
- Properness: a finite union of closed sets of dimension < dim W.
- Let x ∈ W(O_{F,S}) violate the height bound. By (C), alternative (H) fails, so (E) gives a site X ∋ (1, x) of size
  G(g), X ⊆ W, not of log general type.
- dim X < dim W: otherwise X, Q-irreducible and closed in the Q-irreducible W of equal dimension, equals W, which is of
  log general type. (For the Q-irreducible case: `LogGeneral` is computed with Kähler differentials over Q, equal to
  those over the algebraic closure L of Q in the function field; this is log general type of a geometric component.)
- Hence X ⊆ Z_W and x ∈ Z_W. ∎

Note that Z_W does not depend on F or S: the size bound G(g) in (E) depends on g only.

**Proposition 2.2 (KNOWN-IMPLICATION).** For each fixed k there is an algorithm deciding, for an affine variety Y of
dimension k given by equations, whether Y is of log general type.

*Proof.* Compute a resolution Ỹ → Y and a smooth compactification Ȳ ⊃ Ỹ with simple normal crossing boundary D
(algorithmic resolution: Villamayor; Bierstone–Milman). Y is of log general type iff K_Ȳ + D is big. The pair (Ȳ, D) is
log smooth with reduced boundary, hence log canonical. By Hacon–McKernan–Xu (ACC for log canonical thresholds, Annals
2014, Theorem 1.3, coefficient set {1}) there is m_k such that for every such pair of dimension k with K + D big, the map
given by |m_k(K + D)| is birational. Conversely, birationality of that map implies bigness. Computing H^0(Ȳ, m_k(K+D))
and testing birationality onto the image are Gröbner-basis computations. ∎

m_k is not explicit, so the algorithm exists but is not written down (weakest step (b)).

**Theorem 2.3 (CONDITIONAL on `Special`, with 2.2).** For W ⊂ A^n define recursively a residual list Res(W):
- split W into geometric components (over a computable number field); for each component C:
- if dim C = 0, put nothing;
- if C is not of log general type (2.2; for curves: genus 0 with ≤ 2 places at infinity), put C in Res(W);
- otherwise add Res(Z_C) (Theorem 2.1, applied over the field of definition of C by adjoining a coordinate for a
  primitive element).

The recursion terminates (dimension drops). Exc(W) := ∪ Res(W) is closed and computable, and:
(a) for all F, S, the points of W(O_{F,S}) off Exc(W) have height bounded by an explicit computable function of
    (W, F, S);
(b) if Y ⊆ W is a closed subvariety and Y(O_{F,S}) is Zariski dense in Y for some F, S, then Y ⊆ Exc(W);
(c) Exc(W) ≠ W when W is of log general type.

*Proof.* (a) by induction on dimension with Theorem 2.1, taking the maximum of the finitely many bounds. (b) all but
finitely many points of Y(O_{F,S}) lie in the closed set Exc(W), and they are dense in Y. (c) Exc(W) ⊆ Z_W there. ∎

So the exceptional set of integral points, in the Lang sense, has a computable closed superset that is uniform in F and
S and contains every subvariety with dense integral points.

## 3. Thresholds in the number of unknowns

Let LS_n be the promise problem: given a geometrically irreducible affine variety Y ⊂ A^n of dimension 2 ≤ dim Y ≤ n − 1,
not of log general type, and (F, S), decide Y(O_{F,S}) ≠ ∅.

**Theorem 3.1 (CONDITIONAL on `Special`, with 2.2).** H10 over O_{F,S} in n unknowns, uniformly in (F, S), is
decidable iff LS_n is decidable. The same holds over N (points with non-negative integer coordinates) and over Z.

*Proof.* ⇒: a point of Y is an n-unknown instance (with equations for Y). ⇐: given W ⊂ A^n, compute Res(W) and the
height bound of 2.3(a), and enumerate the bounded points. W(O_{F,S}) ≠ ∅ iff a bounded point exists or some member R of
Res(W) has R(O_{F,S}) ≠ ∅. Members of dimension n are components equal to A^n (solvable). Members of dimension 1 are
curves of genus 0 with at most two places at infinity, decidable classically (Poulakis; Alvanos–Bilu–Poulakis; with
sign conditions over N as well: the points are a parametrised line or a Pell-type orbit). Members of dimension 2, …, n − 1
are LS_n instances. Over N, intersect with the orthant: bounded points are checked directly, curves as above, and LS_n is
stated with the same orthant condition. ∎

**Corollary 3.1′.** ν(Z) > n iff LS_n (over Z) is decidable; ν(N) > n iff LS_n over N is decidable. For n = 3 this is the
statement of ThreeUnknownEquationsDecidableOutsideDegreeThree (surfaces in A³ not of log general type, containing
x³ + y³ + z³ = k). The known bounds 3 ≤ ν(Z) ≤ 11 and 3 ≤ ν(N) ≤ 9 are unchanged.

**Corollary 3.2 (CONDITIONAL, as 3.1; the undecidability input is unconditional).** LS_11 over Z is undecidable (Sun's
universal equation in 11 integer unknowns), and LS_9 over N is undecidable (Matiyasevich's 9 unknowns). So integral
points on non-log-general-type affine varieties of dimension ≤ 10 in A^11 cannot be decided by any algorithm.

**Remark 3.3 (product systems and bilinear systems).** The project's product systems H_n, three-product systems and
bilinear left-unknown systems BLIN_r are log special in their fibres (repository packages
SpecialStrataOfThreeProductAndBilinearSystems, BilinearThreeLeftUnknownsUnderAnnouncedHeights). Theorem 3.1 adds nothing to
them: they are LS instances. This is consistent with their undecidability thresholds.

## 4. Classes where everything is decided

**Theorem 4.1.** Let P ∈ Z[x_1, …, x_n], n ≥ 3, of degree d, with V̄ ⊂ P^n very general in the sense of Clemens–Ein–Voisin:
d ≥ 2n − 1 (or d ≥ 2n − 2 when n ≥ 6, Pacienza), so that every subvariety of V̄ (curves included) is of general type.
- CONDITIONAL on `ProjectiveHeights.Special`: V̄(F) is finite and computable for every number field F, with no rank
  oracle. Points outside the bound would lie on a positive-dimensional site in V̄ that is not of general type, and none
  exists.
- Hence V(O_{F,S}) and V(N) are computable as well. (From `LogarithmicHeights.Special` alone: every subvariety Z of V of
  dimension ≥ 1 has Z̄ of general type, so K + D is big on a resolution, and Z is of log general type.)

**Theorem 4.2 (CONDITIONAL on `LogarithmicHeights.Special`).** Let F ∈ Z[x_0, …, x_n] be a very general form of degree
d ≥ 2n. Then the set of primitive x ∈ O_{F,S}^{n+1} (up to units) with F(x) ∈ O_S^* is computable. It is finite when
d ≥ 2n + 1.

*Proof.* Apply `Special` with M = n, the coordinates y = x/x_b on the chart x_b ≠ 0, and the boundary B = (F), e = d.
For such x the boundary count is ≤ Σ_{𝔭∈S} log N𝔭. In alternative (E) the site is a log subvariety of (P^n, {F = 0}) that
is not of log general type. Pacienza–Rousseau: for very general F of degree d ≥ 2n + 2 − k, every k-dimensional log
subvariety is of log general type. With k ≥ 2 this gives d ≥ 2n, so the sites are curves of genus 0 with at most two
boundary points, which are decidable. With k = 1 (d ≥ 2n + 1) there are none, and the set is finite. ∎

**Remark 4.3.** "Very general" means outside a countable union of proper closed subsets. It is not decidable from the
coefficients, and we know of no integer P or F certified to be very general. Theorems 4.1–4.2 are promise statements:
the algorithm (enumerate up to the bound, then decide the residual curves) is always sound for "yes", and complete on
the class. Zariski-open versions follow from hyperbolicity theorems; see GenericHyperbolicEquationsUnderAnnouncedHeights.

## 5. Why log general type is not enough from four unknowns on (PROVED)

In three unknowns the exceptional subvarieties of a log-general-type surface are curves, which is why d ≥ 4 suffices
there. From four unknowns on they can be surfaces.

**Proposition 5.1 (four unknowns; PROVED).** (a) If V̄ ⊂ P^4 is a smooth hypersurface of degree d, every surface
Σ ⊂ V̄ is a member of |mH| on V̄ for some m ≥ 1, so deg Σ = md (Grothendieck–Lefschetz: Pic V̄ = Z·H). In particular a
smooth-at-infinity V ⊂ A^4 of degree d ≥ 4 contains no plane, quadric or cubic surface.
(b) Nevertheless exceptional surfaces occur. For odd d ≥ 5, V = {x^d + y^d + z^d + u^d + 1 = 0} ⊂ A^4 has smooth closure
(Fermat) and smooth curve-at-infinity (Fermat), so it is of log general type by 1.1. It contains the surface
{x = −y, z^d + u^d = −1} ≅ A^1 × C°, with C° an affine Fermat curve, which has κ̄ = −∞ and infinitely many integral points
((z, u) = (−1, 0), x = −y arbitrary). Its closure is a hyperplane section of V̄ that is a cone, consistent with (a).

So in four unknowns Theorem 2.1 reduces V(O_{F,S}) to bounded points plus integral points on surfaces such as A^1 × C°.
Those are easy, but we do not know whether a smooth-at-infinity V ⊂ A^4 of degree ≥ 5 can contain a log-special surface
with undecidable or unknown integral points.

**Proposition 5.2 (five or more unknowns; PROVED).** Let n ≥ 5, d ≥ n + 1, k ∈ Z ∖ {0}, C = x³ + y³ + z³ − k, and
P = C·A + w·R + v·Q, with w, v two further unknowns and A, R, Q general of degrees d − 3, d − 1, d − 1. Then V̄ and D are
smooth, so V is of log general type, and V contains the log Calabi–Yau surface {w = v = 0, x³ + y³ + z³ = k}.

For n > 5 we use instead P = P_5(x, y, z, w, v) + s_1^d + ⋯ + s_{n−5}^d, with P_5 as below for n = 5.

*Proof (n = 5).* Homogenise with t, so C_hom = x³ + y³ + z³ − k t³. The linear system spanned by C_hom·A + w·R + v·Q
(A, R, Q ranging over forms of degrees d − 3, d − 1, d − 1) has base locus exactly the smooth cubic surface
S̄ = {C_hom = w = v = 0} ⊂ P^5 (smooth because k ≠ 0). By Bertini, a general member is smooth off S̄. On S̄ the gradient is
A∇C_hom + R∇w + Q∇v. The three differentials are independent along the smooth complete intersection S̄, so the gradient
vanishes only where A = R = Q = 0: three general conditions on a surface, hence empty for general A, R, Q. At infinity
(t = 0) the same argument in P^4, with base locus the smooth Fermat cubic curve {x³ + y³ + z³ = 0, w = v = 0}, shows the
leading form defines a smooth D. Both are open conditions, so a general choice satisfies them together.

*Proof (n > 5).* V̄ = {P_{5,hom}(x, …, v, t) + Σ s_i^d = 0}. If all partial derivatives vanish at a point, then every
s_i = 0, the partial derivatives of P_{5,hom} vanish, and by Euler's identity P_{5,hom} = 0. That would be a singular
point of the smooth V̄_5. So V̄ is smooth, and the same argument at infinity shows D is smooth. V contains
{s = 0, w = v = 0, x³ + y³ + z³ = k}. ∎ In this V, deciding V(Z) ≠ ∅ goes through the sums-of-three-cubes surface, among others.
Smoothness at infinity alone cannot remove log-special surfaces from five unknowns on. In four unknowns it removes the
low-degree ones (5.1(a)) but not all (5.1(b)).

## 6. Self-check

- Quantifiers: in `Special`, G(g) in (E) does not depend on F, so Z_W is uniform in F and S. The height bound in (H)
  depends on [F:Q] and disc F, which are known for given F.
- Integral, not rational: count_B is bounded by S only for S-integral points. Rational points need
  `ProjectiveHeights.Special` and generally a rank oracle (genus-1 sites); 4.1 avoids it because no such sites exist.
- Theorem 2.1 needs only `Special` and lemma (L). Theorem 2.3 also needs 2.2 to split the list into log-general-type
  members (recurse) and the rest (residual). Without 2.2, recurse on every proper site: the residual still gets computed,
  but then dimension-≥ 2 sites cannot be dropped, so Theorem 3.1 holds only with an oracle for log general type.
- Section 5: Bertini with explicit base loci; Grothendieck–Lefschetz for Pic of smooth hypersurfaces of dimension ≥ 3.
- Weakest steps: the Lean `LogGeneral` ↔ classical log general type identification; Hacon–McKernan–Xu used as stated.

## References

Alpöge and coauthor, announced statements, December 2026. H. Clemens, Curves on generic hypersurfaces, Ann. Sci. ENS 1986.
L. Ein, Subvarieties of generic complete intersections, Invent. Math. 1988, 1991. C. Voisin, On a conjecture of Clemens on
rational curves on hypersurfaces, J. Diff. Geom. 1996 (and correction 1998). G. Pacienza, Subvarieties of general type on a
general projective hypersurface, Trans. AMS 2004. G. Pacienza and E. Rousseau, On the logarithmic Kobayashi conjecture,
J. reine angew. Math. 2007. C. Hacon, J. McKernan, C. Xu, ACC for log canonical thresholds, Ann. of Math. 2014. O.
Villamayor; E. Bierstone and P. Milman (constructive resolution). D. Poulakis; P. Alvanos, Yu. Bilu, D. Poulakis (2009).
Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 2021. Yu. Matiyasevich; J. P. Jones (1982).
