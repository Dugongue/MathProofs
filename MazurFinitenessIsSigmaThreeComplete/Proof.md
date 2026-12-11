# Mazur's finiteness property is Σ⁰₃-complete

Status: written proof, not independently audited.

## 0. Conventions and statement

A variety over Q is a separated reduced scheme of finite type over Q. For a variety X, cl X(Q) is the closure of X(Q) in X(R), with the Euclidean topology. c(X) ∈ {0, 1, 2, …, ∞} is the number of connected components of cl X(Q).

**Mazur's Conjecture 3** (Mazur, Exp. Math. 1 (1992); Astérisque 228 (1995); Cornelissen–Zahidi, Conj. 2.1) predicts c(X) < ∞ for every X. Call X *Mazur-finite* if c(X) < ∞.

Projective varieties are coded by finite lists of homogeneous polynomials with rational coefficients. Index sets below are sets of codes.

**Theorem A.**
1. (Upper bounds.) On projective varieties, "c(X) > k" is Σ⁰₂ uniformly in k. Hence "c(X) ≤ k" is Π⁰₂ and "X is Mazur-finite" is Σ⁰₃.
2. (Lower bounds.) There is a computable map e ↦ X_e to geometrically integral projective varieties over Q with c(X_e) = 2·r(e). Here r(e) ∈ {0, 1, …, ∞} is the number of maximal runs of consecutive integers in the c.e. set W_e ⊆ Z_{≥1}, counted as in §3. Consequently:
   - (a) MAZ = {X projective geometrically integral : X Mazur-finite} is Σ⁰₃-complete;
   - (b) for every j ≥ 1, {X : c(X) ≤ 2j} is Π⁰₂-complete and {X : c(X) > 2j} is Σ⁰₂-complete;
   - (c) in particular no algorithm, and no algorithm with a halting-problem oracle, decides whether a given projective variety satisfies Mazur's Conjecture 3.

Input: Bhargava–Burungale (arXiv 2611.16130), Z is Diophantine in Q. Fix Φ ∈ Z[s, w_1, …, w_m] with Z = {s ∈ Q : ∃ w ∈ Q^m, Φ(s, w) = 0}.

Everything else is classical: DPRM; Iskovskikh's surface; Colliot-Thélène–Sansuc–Swinnerton-Dyer (CTSSD87), Theorem B; Viray's explicit Poonen family (arXiv 0908.4440); Ehresmann's theorem.

## 1. Upper bounds

Fix the compact semialgebraic embedding P^N(R) → R^{(N+1)^2}, [x] ↦ x xᵀ/|x|^2. It maps rational points to rational points, so boxes and membership of rational points in boxes are decidable. A *rational body* is a finite union of closed boxes with rational corners.

**Lemma 1.1.** Let F be a compact metric space. F has more than k components iff F is the disjoint union of k + 1 nonempty relatively clopen sets.

*Proof.* In a compact Hausdorff space, components equal quasi-components. If F has at most k components, a clopen set is a union of components, so a clopen partition has at most k nonempty pieces. If F has k + 1 distinct components C_0, …, C_k, then for i ≠ j there is a clopen set containing C_i and missing C_j. Finite intersections and differences of these sets give a clopen partition with k + 1 nonempty pieces. ∎

**Proposition 1.2.** Let F = cl X(Q) with X projective. Then c(X) > k iff there are rational bodies K_0, …, K_k, pairwise disjoint, such that:
 (i) X(Q) ⊆ K_0 ∪ … ∪ K_k, and
 (ii) X(Q) ∩ K_i ≠ ∅ for every i.

Condition (i) is Π⁰₁ and condition (ii) is Σ⁰₁. Hence "c(X) > k" is Σ⁰₂.

*Proof.* (⇐) The union of the K_i is closed, so F ⊆ ∪K_i. The sets F ∩ K_i are disjoint closed sets that cover F, so each is clopen in F, and each is nonempty by (ii). Apply Lemma 1.1.

(⇒) Take a clopen partition A_0, …, A_k of F into nonempty pieces. These are compact, so δ = min over i ≠ j of dist(A_i, A_j) is positive. For each p ∈ F choose a closed rational box D_p of diameter < δ/3 with p in its interior. By compactness, finitely many interiors cover F. Let K_i be the union of the chosen boxes D_p with p ∈ A_i.

- Disjointness: a point of K_i is within δ/3 of A_i, and a point of K_j is within δ/3 of A_j. So K_i ∩ K_j = ∅ for i ≠ j.
- Condition (i): every rational point of X lies in F, hence in the interior of some chosen box.
- Condition (ii): A_i ≠ ∅. A chosen box D_p with p ∈ A_i has p in its interior, and p is a limit of rational points of X. So that box contains a rational point of X.

Complexity: X(Q) is computably enumerable and box membership is decidable. So (i) is a ∀ statement over rational points and (ii) is a ∃ statement. ∎

Theorem A.1 follows: "c ≤ k" is the negation of a Σ⁰₂ property, and "Mazur-finite" is ∃k (c ≤ k).

*Remark 1.3.* Compactness is used: for non-proper X, components and quasi-components of cl X(Q) can differ, and we do not claim the Σ⁰₃ bound there. The lower bounds below are for projective X, so they also give Σ⁰₃-hardness on the class of all varieties.

## 2. Two classical inputs

### 2.1 Viray's Châtelet bundle

Let P_0(x) = (x^2 − 2)(3 − x^2) and P_∞(x) = 2x^4 + 3x^2 − 1. Let 𝒱 → P^1_{(u:v)} be the Châtelet surface bundle

  y^2 + z^2 = f_{u,v}(x) := (6u^2 − v^2)^2 P_0(x) + (12v^2)^2 P_∞(x).

**Theorem 2.1** (proved in Viray, arXiv 0908.4440, making Poonen JEMS 2009 Prop. 7.2 explicit).
- The image of 𝒱(Q) in P^1(Q) is exactly {v ≠ 0}(Q).
- Every fibre over P^1(Q) is a smooth projective Châtelet surface.
- For v ≠ 0 the quartic f_{u,v} is irreducible over Q.

The fibre over (1:0) is Iskovskikh's surface y^2 + z^2 = P_0(x), which has no rational point.

**Corollary 2.2.** If (u:v) ∈ P^1(Q) with v ≠ 0, the fibre 𝒱_{(u:v)} has a rational point. Its rational points are dense in 𝒱_{(u:v)}(R).

*Proof.* Existence is Theorem 2.1. A smooth Châtelet surface whose quartic is irreducible satisfies weak approximation (CTSSD87, Thm B; the Brauer group is constant). Density at the real place follows. ∎

**Lemma 2.3 (the real family near the pointless fibre).** Put r = v/u ∈ [0, 1/128]. Then:
- f_{u,v}/u^4 = (6 − r^2)^2 P_0 + 144 r^4 P_∞ is a separable quartic with nonzero leading coefficient and exactly four simple real roots.
- 𝒱 is smooth over a real neighbourhood I of this interval, and 𝒱(R)|_I → I is a proper submersion.
- Its fibre F has exactly two connected components.

*Proof.* Divide by (6 − r^2)^2 and put ε = 144 r^4/(6 − r^2)^2 < 10^{-7}. The quartic is

  (2ε − 1)x^4 + (5 + 3ε)x^2 − (6 + ε).

As a quadratic in X = x^2 its discriminant is (5 + 3ε)^2 − 4(1 − 2ε)(6 + ε), which equals 1 at ε = 0 and stays positive. Its two roots X_1 < X_2 are positive (product (6 + ε)/(1 − 2ε) > 0, sum > 0). So there are four simple real roots ±√X_1, ±√X_2, and the leading coefficient is negative.

Hence f ≥ 0 exactly on [√X_1, √X_2] ∪ [−√X_2, −√X_1], and f < 0 at x = ∞. The real locus of the smooth conic bundle is therefore two 2-spheres: circle bundles over the two intervals, pinched at the ends.

Smoothness of all these fibres (including r = 0, Iskovskikh) holds because the quartic is separable of exact degree 4. Ehresmann's theorem gives local triviality, and the interval is contractible. ∎

### 2.2 Compression and the Fermat device

The Fermat device is from the package ExplicitSmoothProjectiveCounterexampleToMazur, Lemma 3.2. For Θ ∈ Q[ξ] nonconstant, the hypersurface {z^3 + z = Θ(ξ)^2} is geometrically integral and smooth at every real point. Its rational points are exactly {z = 0, Θ = 0}. The reason is that y^2 = z^3 + z has the single affine rational point (0, 0) (Fermat descent).

Inverse stereographic projection σ : A^M → S^M ⊂ A^{M+1} is

  σ(ω) = (2ω, |ω|^2 − 1)/(|ω|^2 + 1).

It is defined over Q, with image the sphere minus the north pole 𝔫 = (0, …, 0, 1). Its inverse is ω = σ'/(1 − σ_{M+1}), where σ' denotes the first M coordinates of σ. It is bounded: |σ| = 1.

## 3. The construction

Fix e. DPRM gives P_e ∈ Z[n, x_1, …, x_k], computable from e, with W_e = {n ≥ 1 : ∃ x ∈ Z^k, P_e(n, x) = 0}.

**Runs.** A *run* of W ⊆ Z_{≥1} is a maximal nonempty set of consecutive integers contained in W. Let ρ(W) be the number of runs, and put r(e) = ρ(W_e) + [W_e has infinitely many runs]. The bracket is the singleton component J_∞ below; it makes no difference to finiteness.

Then ρ(W) < ∞ iff W is finite or cofinite. Indeed, if W is infinite and coinfinite, every run is finite and followed by a gap, so there are infinitely many runs.

**3.1 The witness variety.** Use the variables:
- t_1, t_2, n;
- x = (x_1, …, x_k);
- w^{(0)}, …, w^{(k)} ∈ Q^m (Bhargava–Burungale witnesses);
- a ∈ Q^4 (for n − 1 ≥ 0);
- q ∈ Q^4;
- z.

Let Θ_e be the sum of the squares of:

  n(n+1) t_2 − ((n+1)t_1 − 1)(1 − n t_1),
  t_2 − |q|^2,
  n − 1 − |a|^2,
  Φ(n, w^{(0)}),  Φ(x_j, w^{(j)}) (1 ≤ j ≤ k),
  P_e(n, x).

Let V_e = {z^3 + z = Θ_e^2}. Over Q a sum of squares vanishes iff each term does. So V_e(Q) is the set of tuples with z = 0 for which:
- n ∈ Z_{≥1} and x ∈ Z^k;
- P_e(n, x) = 0, so n ∈ W_e;
- t_2 = |q|^2 ≥ 0 and n(n+1)t_2 = ((n+1)t_1 − 1)(1 − n t_1).

**Lemma 3.1.** On V_e(Q) ∩ {t_2 ≠ 0}:
- t_1 ∈ (1/(n+1), 1/n), and n ∈ W_e is determined by t_1;
- 0 < t_2 ≤ 1/16.

Conversely, for n ∈ W_e and every rational t_1 ∈ (1/(n+1), 1/n), every witness tuple and every rational q with |q|^2 = t_2(t_1) give a point of V_e(Q). Rational q exist, by Lagrange, and are dense in that 3-sphere, since a smooth quadric with a rational point is rational.

*Proof.* t_2 > 0 forces ((n+1)t_1 − 1) and (1 − n t_1) to have the same sign. Both negative would mean 1/n < t_1 < 1/(n+1), which is impossible. So t_1 ∈ (1/(n+1), 1/n), and these intervals are disjoint for distinct n. The maximum of t_2 = (t_1 − 1/(n+1))(1/n − t_1) is (n(n+1))^{-2}/4 ≤ 1/16. ∎

**3.2 Compression.** Let ω denote all the variables other than t_1, t_2, q, so ω ∈ A^M. Define

  Ψ(t_1, t_2, ω, q) = (t_1, t_2, y, q),  y = t_2 · σ(ω) ∈ A^{M+1}.

Let W° = {t_2 ≠ 0, y_{M+1} ≠ t_2, |y|^2 = t_2^2}. Then Ψ is an isomorphism from {t_2 ≠ 0} × A^M × A^4 onto W°, with inverse ω = σ^{-1}(y/t_2).

Let Y_e ⊆ A^{2+(M+1)+4} be the Zariski closure of Ψ(V_e ∩ {t_2 ≠ 0}), and let Ȳ_e be its projective closure, with homogenising coordinate s_0. Y_e is computable from e by elimination. It is geometrically integral, because V_e is and t_2 is not identically 0 on V_e. Since Y_e ⊆ {|y|^2 = t_2^2}, we have

  Y_e ∩ W° = Ψ(V_e ∩ {t_2 ≠ 0}),

which is closed in W°. Consequently:

  (3.2.1) Ȳ_e(Q) = Ψ(V_e(Q) ∩ {t_2 ≠ 0}) ⊔ {rational points with s_0 · T · (T − Y_{M+1}) = 0},

where T = s_0 t_2 and Y_{M+1} = s_0 y_{M+1} are the homogenised coordinates.

**3.3 Killing the boundary.** Let N = s_0^2 + Σ(all other homogeneous coordinates)^2. N has no nontrivial real zero. Put

  (u : v) = (N^2 : s_0^2 T (T − Y_{M+1})),

which is a rational map Ȳ_e ⇢ P^1 whose indeterminacy locus has no real points. Let X_e be the closure of the pull-back of Viray's bundle over the affine part, inside Ȳ_e × P^1_x × P^2. Since the conic never degenerates to the zero form, this is flat over Ȳ_e. The generic fibre is a geometrically integral Châtelet surface, so X_e is a geometrically integral projective variety, computable from e. Let π : X_e → Ȳ_e be the projection.

**Lemma 3.3.**
(i) Every point of X_e(Q) lies over Ψ(V_e(Q) ∩ {t_2 ≠ 0}).
(ii) Over each such base point b, X_e(Q) ∩ π^{-1}(b) is nonempty and dense in π^{-1}(b)(R).

*Proof.* (i) A rational point lies over a rational point of Ȳ_e, where N ≠ 0. If s_0 T (T − Y_{M+1}) = 0 there, then v = 0 and the fibre is Iskovskikh's surface, which has no rational point. Use (3.2.1).

(ii) At such a point, t_2 > 0 and y_{M+1} = t_2 σ_{M+1} < t_2, so v ≠ 0. Apply Corollary 2.2. ∎

## 4. Computing c(X_e)

Let B_e = cl Ψ(V_e(Q) ∩ {t_2 ≠ 0}) in Y_e(R). On B_e:
- 0 ≤ t_1 ≤ 1 and 0 ≤ t_2 ≤ 1/16;
- |y| = t_2 and |q|^2 = t_2.

So B_e is compact and lies in the affine chart s_0 = 1.

**Lemma 4.1.** cl X_e(Q) = π^{-1}(B_e) ∩ X_e(R), and this set is homeomorphic to B_e × F, with F as in Lemma 2.3. Hence c(X_e) = 2 · #components(B_e).

*Proof.* On the affine chart, u = (1 + |coords|^2)^2 ≥ 1 and 0 ≤ v = t_2(t_2 − y_{M+1}) ≤ 2 t_2^2 ≤ 1/128. So the classifying map φ = v/u sends a neighbourhood of B_e into the interval I of Lemma 2.3. Over that neighbourhood, X_e is the fibre product with 𝒱 (flatness, as in §3.3). So X_e(R)|_{B_e} ≅ B_e ×_I 𝒱(R)|_I ≅ B_e × F, by triviality over I.

The inclusion ⊆ holds because the right side is closed and contains X_e(Q) (Lemma 3.3(i)). For ⊇: the rational base points are dense in B_e, and over each of them the rational points are dense in the fibre (Lemma 3.3(ii)). So the closure contains {b} × F for a dense set of b ∈ B_e, hence all of B_e × F.

F has two components and B_e × F is a product, so the component count doubles. ∎

**Lemma 4.2 (the gadgets).** For n ≥ 1 let J_n = (1/n, 0, 0, 0) and J_∞ = 0, in the coordinates (t_1, t_2, y, q). For n ∈ W_e put

  G_n = cl{ Ψ-images of points of V_e(Q) with this n }.

Then:
(a) G_n is compact and connected, and contains J_n and J_{n+1}.
(b) G_n ⊆ {1/(n+1) ≤ t_1 ≤ 1/n}, and G_n ∩ {t_1 = 1/n} = {J_n}, G_n ∩ {t_1 = 1/(n+1)} = {J_{n+1}}.
(c) B_e = ⋃_{n ∈ W_e} G_n, together with J_∞ if W_e is infinite.

*Proof.* Fix n ∈ W_e and one witness tuple ω_0 (with z = 0). The rational points with this n and ω_0 are

  { (t_1, t_2(t_1), t_2(t_1) σ(ω_0), q) : t_1 ∈ Q ∩ (1/(n+1), 1/n), q ∈ Q^4, |q|^2 = t_2(t_1) }.

By Lemma 3.1 (density of rational q, and density of rational t_1) their closure is

  A_{ω_0} = { (t_1, t_2(t_1), t_2(t_1) σ(ω_0), q) : t_1 ∈ [1/(n+1), 1/n], |q|^2 = t_2(t_1) }.

This is a 3-sphere bundle over a closed interval, collapsing to the points J_{n+1} and J_n at the ends. It is connected and contains both junctions.

G_n is the closure of the union of the A_{ω_0} over all witness tuples. The union is connected because every A_{ω_0} contains J_n, and the closure of a connected set is connected. Boundedness (|y| = t_2, |q|^2 = t_2) gives compactness and (b). At t_1 = 1/n we have t_2 = 0, which forces y = 0 and q = 0.

(c) Every rational base point lies in some G_n. Points of G_n satisfy t_1 ≤ 1/n and t_2, |y|, |q| ≤ 1/(n(n+1)). So the only accumulation point of a sequence drawn from infinitely many distinct G_n is J_∞. ∎

**Proposition 4.3.** #components(B_e) = r(e).

*Proof.*
- Consecutive members n, n+1 of W_e give gadgets meeting at J_{n+1}. So the union of the gadgets over a finite run is compact and connected.
- For an infinite run R = {a, a+1, …}, the set ⋃_{n∈R} G_n ∪ {J_∞} is the closure of a connected set, hence connected.
- If n ∉ W_e, Lemma 4.2(b,c) shows that B_e has no point with t_1 ∈ (1/(n+1), 1/n). So B_e ∩ {t_1 ≥ 1/n} and B_e ∩ {t_1 ≤ 1/(n+1)} are disjoint closed sets covering B_e. Each gap therefore separates the runs on its two sides.
- If there are infinitely many runs, J_∞ is separated from every run by gaps arbitrarily close to 0, so {J_∞} is its own component.

Counting gives r(e). ∎

**Proof of Theorem A.2.** By Lemma 4.1 and Proposition 4.3, c(X_e) = 2 r(e).

(a) X_e is Mazur-finite iff ρ(W_e) < ∞ iff W_e is finite or cofinite. Given e, compute e' with

  W_{e'} = {2n : n ≥ 1} ∪ {2n + 1 : n ∈ W_e}.

W_{e'} is always infinite, and it is cofinite iff W_e is cofinite. So COF ≤_m MAZ via e ↦ X_{e'}. COF is Σ⁰₃-complete, and the upper bound is §1.

(b) Fix j ≥ 1. Compute e'' with

  W_{e''} = {odd n ≥ 1} ∪ {4i : i ≥ j} ∪ {4i + 2 : i ∈ W_e}.

In words: all odd numbers, all multiples of 4 except 4, 8, …, 4(j − 1), and 4i + 2 exactly for i ∈ W_e. The j − 1 deleted multiples of 4 are forced gaps, giving at least j runs. Every i ∉ W_e adds a further gap at 4i + 2.

So ρ(W_{e''}) = j iff W_e = Z_{≥1}, and otherwise ρ(W_{e''}) > j. Hence {e : W_e = Z_{≥1}} (Π⁰₂-complete) reduces to {X : c(X) ≤ 2j}, and §1 gives the Π⁰₂ upper bound. The Σ⁰₂ statement is the complement.

(c) A set decidable from 0′ is Δ⁰₂, but MAZ is Σ⁰₃-complete. ∎

## 5. Where the property is decidable

These classes cut the Σ⁰₃-complete problem down to a trivial or computable one.

| Class | Mazur-finite | c(X) | Status |
|---|---|---|---|
| curves | always | genus 0: 0 or 1, decidable (Hasse–Minkowski). Genus ≥ 2: #C(Q), computable using the effective Mordell bound announced by Alpöge et al., as used in Hexagon 2612.01144 and 2612.01092. Genus 1: needs a Mordell–Weil basis | PROVED (finiteness, unconditional); count CONDITIONAL on the announced bound plus a rank oracle for genus 1 |
| closed subvarieties of abelian varieties | always | finite | PROVED (below) |
| homogeneous spaces of connected linear groups; varieties with weak approximation | always (closure is a union of components of X(R), so c(X) ≤ #π_0 X(R), and that number is computable) | ≤ #π_0 X(R) | PROVED in the package WhereMazurConjectureSurvives; cited |
| projective varieties | Σ⁰₃-complete | Π⁰₂-complete at each bound | Theorem A |

**Proposition 5.1.** If X is a closed subvariety of an abelian variety A over Q, then X is Mazur-finite.

*Proof.* By Faltings (Mordell–Lang, 1991), X(Q) is a finite union of sets x_i + B_i(Q), where B_i are abelian subvarieties with x_i + B_i ⊆ X. The closure of B_i(Q) in the compact Lie group B_i(R) is a closed subgroup, so it has finitely many components. Translation is a homeomorphism. ∎

The effective form of this proposition, which lists the x_i and bounds the heights of the isolated points, is the effective Mordell–Lang coset statement announced by Alpöge et al., as used in Hexagon 2612.01144. Even with it, computing c(X) for X ⊆ A needs ranks and the identity component of cl B(Q). The second question is open: it is equivalent to the closure of B(Q) being algebraic (see WhereMazurConjectureSurvives).

## 6. Remarks and open questions

1. **Smooth projective.** Let X̃_e → X_e be a resolution that is an isomorphism over the smooth locus. X_e is smooth at every rational point: V_e is smooth at its real points, and the Viray fibres over B_e are smooth. So X̃_e(Q) = X_e(Q), and cl X̃_e(Q) maps onto cl X_e(Q). Hence c(X̃_e) = ∞ whenever c(X_e) = ∞, so the "not Mazur-finite" half of the reduction survives. The resolution can, however, separate gadgets at the junctions J_n, which are singular limit points. Whether MAZ restricted to smooth projective varieties is Σ⁰₃-complete is OPEN.
2. **Zariski-dense form.** X_e(Q) is not Zariski dense. The complexity of the dense form is OPEN.
3. **Connected (c = 1).** Our c(X_e) is always even. Whether "cl X(Q) is connected" is Π⁰₂-complete is OPEN (only Π⁰₂ membership is proved).
4. **Other fields.** The proof works verbatim over any number field K in which Z is Diophantine, with K ⊂ R real, embedding fixed. This includes every totally real field, by Hexagon 2612.08971 (as cited). For the analogues for Q_p-closures (Cornelissen–Zahidi Q. 4.1), the right notion of "component" must first be fixed.
5. Upper bound for non-proper X: OPEN (Remark 1.3).

## References

- [BB] M. Bhargava, A. Burungale, a Diophantine definition of Z in Q, arXiv 2611.16130.
- [CTSSD87] J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, Intersections of two quadrics and Châtelet surfaces I, II, J. reine angew. Math. 373, 374 (1987).
- [Isk71] V. A. Iskovskikh, A counterexample to the Hasse principle for systems of two quadratic forms in five variables, Mat. Zametki 10 (1971).
- [Vir09] B. Viray, A family of varieties with exactly one pointless rational fiber, arXiv 0908.4440.
- [Poo09] B. Poonen, Existence of rational points on smooth projective varieties, JEMS 11 (2009).
- [Maz92] B. Mazur, The topology of rational points, Exp. Math. 1 (1992); [Maz95] Speculations about the topology of rational points, Astérisque 228 (1995).
- [CZ] G. Cornelissen, K. Zahidi, Topology of Diophantine sets, math/0006140.
- [Fal91] G. Faltings, Diophantine approximation on abelian varieties, Ann. Math. 133 (1991).
- Hexagon 2612.01144, Effective Campana and Faltings–Siegel bounds on abelian varieties; Hexagon 2612.01092, Effective Shafarevich, isogeny and unfixed-conductor Northcott bounds.
- Packages: MazurConjectureFailsForSmoothProjectiveVarieties, ExplicitSmoothProjectiveCounterexampleToMazur (Fermat device, Lemma 3.2), WhereMazurConjectureSurvives.
