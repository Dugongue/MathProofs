# Part 2: existence of hypersurface Hasse failures from undecidability

**Verdict.** The main target is the many-one reduction from Hilbert's tenth problem over Q to rational points on smooth projective hypersurfaces of dimension ≥ 3. That reduction was **not obtained**. It is Poonen's open question 12(iii) (JEMS 2009, arXiv 0712.1782; located and read by Part 1). What is proved here:

- (§1) everywhere local solvability is decidable, with every constant explicit;
- (§2) four kills that cover every route I could build from the RationalPointDecision package, including the complete-intersection fallback;
- (§3) an unconditional dichotomy, and its conditional corollary under Bhargava–Burungale.

Throughout, X = V(F) ⊂ P^N_Q, F ∈ Z[x_0..x_N] is a primitive form of degree D ≥ 2, and X is smooth of dimension n = N−1. A smooth hypersurface of dimension ≥ 1 is connected (Lefschetz), hence geometrically integral.

## 1. Local solvability is decidable (unconditional)

**Theorem 1.** There is an algorithm which, given F defining a smooth hypersurface X ⊂ P^N_Q with N ≥ 2, decides whether X(A_Q) ≠ ∅. Smoothness itself is decidable by a Gröbner-basis test that (∂_0F, …, ∂_NF) is irrelevant.

*Proof.*

(a) *Certificate.* V(∂_0F, …, ∂_NF) is empty in P^N_Q, because Euler's identity D·F = Σ x_j ∂_jF puts every common zero of the partials on X, and X is smooth. By the Nullstellensatz over Q there are integers M ≥ 1 and e ≥ 1, and polynomials A_{ij} ∈ Z[x], with

  M·x_i^e = Σ_j A_{ij} ∂_jF  for every i.

Find one by enumerating candidate identities and checking them. This terminates. Fix such M.

(b) *Real place.* X(R) ≠ ∅ is the sentence ∃x ∈ R^{N+1} with Σx_i^2 = 1 and F(x) = 0, which Tarski–Seidenberg decides.

(c) *Good primes.* Let p ∤ M. Reducing the certificate mod p puts x_i^e in (∂F) mod p, so the partials have no common zero on P^N(F̄_p), and X_{F_p} is a smooth hypersurface. Then X_{Z_p} is smooth over Z_p. By Deligne (Weil I), for a smooth hypersurface,

  |#X(F_p) − #P^n(F_p)| ≤ b·p^{n/2},  b = ((D−1)^{N+1} + (−1)^{N+1}(D−1))/D

(the primitive middle Betti number). Since #P^n(F_p) > p^n, there is an F_p-point once p^{n/2} > b, i.e. once p > b^{2/n}. Every F_p-point of a smooth Z_p-scheme lifts to a Z_p-point by Hensel's lemma. Hence X(Q_p) ≠ ∅ for all p ∤ M with p > b^{2/n}.

(d) *Remaining primes:* p | M or p ≤ b^{2/n}. Put μ = v_p(M).

  - Let x ∈ Z_p^{N+1} be a primitive vector with F(x) = 0. Some x_i is a unit, so the certificate gives min_j v_p(∂_jF(x)) ≤ μ.
  - Conversely, let x be primitive with F(x) ≡ 0 mod p^{2μ+1} and v_p(∂_jF(x)) ≤ μ for some j. Then v_p(F(x)) > 2v_p(∂_jF(x)). Hensel's lemma in the variable x_j, with the other coordinates fixed, gives a Z_p-root congruent to x, and it is still primitive.

  So X(Q_p) ≠ ∅ if and only if some primitive residue class mod p^{2μ+1} passes this finite test. The test depends only on x mod p^{2μ+1}, so it is a search over at most p^{(2μ+1)(N+1)} classes. ∎

*Inputs:* Nullstellensatz, Tarski–Seidenberg, Hensel's lemma, Deligne's bound. Deligne's bound can be replaced by Lang–Weil with explicit constants (Cafure–Matera). Cited from standard knowledge; nothing here was downloaded.

## 2. The reduction: what dies, with proofs

**K1 (Faltings guards are impossible).** Let X be a smooth complete intersection of dimension ≥ 2 in P^N over a field of characteristic 0. Then X admits no dominant rational map to a curve of genus ≥ 1, and no nonconstant rational map to an abelian variety.

*Proof.* For a curve C of genus ≥ 1: φ: X ⇢ C is defined outside codimension 2. Pull back a nonzero holomorphic 1-form ω on C. The result is regular off codimension 2, so it extends to all of X (Ω^1_X is locally free; Hartogs). It is nonzero because φ is dominant and generically smooth in characteristic 0. But h^0(X, Ω^1) = h^1(X, O_X) = 0 for a complete intersection of dimension ≥ 2.

For an abelian variety A: invariant 1-forms span the cotangent space at every point, so some invariant form restricts nonzero to the smooth locus of the image. The same argument applies. ∎

*Consequence.* Every guard in RationalPointDecision works through a map to a fixed curve with known points: z^2 = h(cG^2) maps to genus two, and z^3 + z = c^2G^2 maps to y^2 = z^3 + z of rank 0. So no such guarded affine hypersurface has a smooth complete-intersection compactification, and its projective closure is singular.

I checked the closure directly. Take z^3 w^{2e−3} + z w^{2e−1} = c^2 Ĝ(w,x)^2 with deg G = e. For e ≥ 3 every partial vanishes along the whole boundary {w = 0, G_e = 0}. For e = 2 the closure is singular along {w = z = 0, G_2(x) = 0}. Faltings-type control, the only proved global finiteness tool used in the RationalPointDecision package, is therefore unavailable on the target class.

**K2 (local confinement is impossible).** Let X be smooth with X(Q_v) ≠ ∅. Then X(Q_v) is a v-adic manifold of dimension n, hence Zariski dense in X. So no set of local conditions forces X(Q) into a proper closed subset Z unless X(A_Q) = ∅.

In dimension ≥ 3, X(A)^{ét,Br} = X(A) (Part 1: Poonen's book, Thm 8.6.12). So for the locally soluble outputs that undecidability guarantees, the reduction's soundness proof cannot be any known obstruction. It must transport each rational point of X to a solution of the input, for instance by a rational map to an encoding variety Y_f, with the base locus controlled separately.

**K3 (encodings put the target points at singularities).**

- If F = Ψ(φ_0, …, φ_m) with deg Ψ ≥ 2, then ∇F = Σ ∂_iΨ(φ)∇φ_i vanishes over Sing V(Ψ) and along the base locus of φ. That locus is nonempty once m+1 ≤ N.
- A form that is semidefinite on R^{N+1} has zero gradient at each real zero.
- For F = A(x) + B(y) (Thom–Sebastiani), X is singular at (x, 0) whenever x is a singular point of V(A).

So sum-of-squares or anisotropic-norm encodings, and their compositions, always sit the encoded rational points on singular points. The variant F·M = Ψ(φ) with M ≠ 1 is not excluded. My test instance, F = Y^2 t − M^2 u(u^2 + t^2) (a map to the rank-0 curve), is singular along V(Y, M). That case is K1 again.

**Structure that survives.** Pic X = Z·O(1) is ample for a smooth complete intersection of dimension ≥ 3 (Grothendieck–Lefschetz). So every morphism from X to a projective variety is finite or constant, and any fibration X ⇢ P^r has a base locus. Rational points on the base locus *can* be removed without spoiling smoothness. Example: coordinates (x, y), with the pure-y part of F a smooth anisotropic form, such as the Fermat form of even degree. Then the base locus {x = 0} ∩ X has no rational point. This is not a kill.

**K4 (Poonen's Châtelet fibre mechanism is forbidden by conjecture).** Suppose X ⇢ P^r has fibres that are rational surfaces, BM-obstructed over every rational base point outside an encoded set (Poonen's 2009 mechanism). Then X is uniruled, hence K_X is not pseudo-effective, hence D ≤ N. By Graber–Harris–Starr, X is rationally connected. Colliot-Thélène's conjecture then gives the Hasse principle for X in dimension ≥ 3. So no such X can fail it.

A fibrewise mechanism on the target class therefore needs fibres of Kodaira dimension ≥ 0: genus ≥ 1 curves, or K3 or general-type surfaces. It also needs a proof that these fibres are pointless uniformly over all rational base points outside the encoded set. No such mechanism is known.

**Birational route (not pursued).** Suppose instead φ: X ⇢ Y_f is generically finite and lifts points. By Lang–Nishimura this essentially requires X birational to Y_f. The encoding varieties would then need the birational invariants of a smooth hypersurface (q = 0, prescribed plurigenera), which is circular.

**Complete-intersection fallback.** K1–K4 apply verbatim to smooth complete intersections of dimension ≥ 3, so the fallback does not escape them.

**Remaining obstruction (one line).** On smooth complete intersections of dimension ≥ 3 there is no proved tool that certifies X(Q) = ∅ for a locally soluble X. Faltings is excluded by Hodge theory (K1). Local and (étale) Brauer–Manin arguments are vacuous (K2). Poonen's rationally connected fibrations are excluded by Colliot-Thélène's conjecture (K4). Any reduction must invent a fibrewise pointlessness mechanism for fibres of non-negative Kodaira dimension, uniform over the base.

## 3. Conclusion: dichotomy and infinitude

**Theorem 2 (unconditional).** Let 𝒞 be a decidable set of (defining equations of) smooth projective varieties over Q. Let P ⊆ 𝒞 be the members with a rational point and L ⊆ 𝒞 the everywhere locally soluble members. Then exactly one of the following holds:

- (i) P is decidable;
- (ii) L \ P, the Hasse failures, is not computably enumerable.

*Proof.*

- P is c.e., by searching for points. L is decidable by Theorem 1, or by Poonen 2006 Thm 5.2 (i) for general smooth projective varieties.
- If L \ P were c.e., then 𝒞 \ P = (𝒞 \ L) ∪ (L \ P) would be c.e. A set that is c.e. and co-c.e. is decidable, so P would be decidable.
- Conversely, if P is decidable then L \ P = L ∩ (𝒞 \ P) is decidable, hence c.e. So (i) and (ii) exclude each other. ∎

**Lemma 3.** Let X, X' be smooth hypersurfaces of degree D ≥ 2 and dimension ≥ 3 in P^N. Every isomorphism X_{Q̄} ≅ X'_{Q̄} is induced by an element of PGL_{N+1}(Q̄).

*Proof.*

- Pic X_{Q̄} = Z·O(1) (Grothendieck–Lefschetz), so the isomorphism carries O_{X'}(1) to the ample generator O_X(1).
- H^0(P^N, O(1)) → H^0(X, O_X(1)) is an isomorphism, because H^0 and H^1 of O(1−D) vanish.
- Hence the isomorphism comes from a linear change of coordinates g with F'∘g = λF. ∎

So for fixed F_0, the set of F that are Q̄-equivalent to F_0 is c.e.: enumerate matrices with algebraic entries and test exactly.

**Corollary 4 (unconditional).** Fix N ≥ 4 and D. If rational-point existence for smooth degree-D hypersurfaces in P^N over Q is undecidable, then the Hasse failures in that class are not c.e. In particular they fall into infinitely many Q̄-isomorphism classes, since a finite union of the c.e. classes of Lemma 3 is c.e. By Part 1's reduction, each of them satisfies X(A)^{ét,Br} ≠ ∅ = X(Q).

Known results restrict where this can happen:

- D = 2: Hasse–Minkowski holds.
- Birch: every smooth form with N+1 > (D−1)2^D satisfies the Hasse principle. So the classes in which this can happen have N+1 ≤ (D−1)2^D.
- Under Colliot-Thélène's conjecture, they need D ≥ N+1.

**Corollary 5 (conditional on Bhargava–Burungale AND on a positive answer to Poonen 12(iii)).** Assume Bhargava–Burungale (Z is Diophantine in Q, arXiv 2611.16130, so Hilbert's tenth problem over Q is undecidable). Assume also a computable many-one reduction from it to smooth projective hypersurfaces of dimension ≥ 3. Then the existence of a smooth projective hypersurface over Q failing étale Brauer–Manin follows. This existence is non-constructive. The failures form a non-c.e. set, infinite up to Q̄-isomorphism.

Inputs to Corollary 5: Theorem 1; Theorem 2; Part 1's Lefschetz reduction (Poonen book 8.6.12); Bhargava–Burungale; and the unproved reduction. If the reduction lands in a fixed (N, D), Corollary 4 applies to that class. Without the reduction, nothing here yields a hypersurface. The best proved neighbours are:

- smooth affine hypersurfaces: [RationalPointDecision](../RationalPointDecision/PROOF.md), unconditional;
- smooth projective varieties in general: Poonen 2009, with Bhargava–Burungale giving undecidability;
- a fixed smooth projective family with étale-BM survivors: [LocalHasse](../RationalPointDecision/LocalHasse.md), with Bhargava–Burungale. Its fibres are not hypersurfaces.

## Cited

- Read by Part 1: Poonen JEMS 2009, question 12(iii); Poonen, Rational Points on Varieties, Thm 8.6.12; Poonen 2006 Thm 5.2 (i).
- Read by me: RationalPointDecision PROOF.md and LocalHasse.md.
- From standard knowledge, not re-read this work: Deligne Weil I, Grothendieck–Lefschetz, Graber–Harris–Starr, Birch 1962, Colliot-Thélène's conjecture.
- No new papers were downloaded.

## Weakest step

Theorem 1 (d) and K1–K3 are complete. K4 relies on a conjecture by design: it records what is forbidden, not a theorem. The real gap is the reduction itself, which stays open.
