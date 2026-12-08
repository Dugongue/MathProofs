# Proofs: Diophantine problems over hyperfields

Status: informal, not independently audited. No computation is used as proof.

## 0. Setting

A **hyperfield** (Krasner) is a set H with a commutative multivalued addition ⊞: H × H → 2^H \ {∅}, a zero 0 and a multiplication making H^× = H \ {0} an abelian group, such that:
- ⊞ is associative (on sets);
- 0 ⊞ x = {x};
- for each x there is a unique −x with 0 ∈ x ⊞ (−x);
- reversibility holds: x ∈ y ⊞ z ⇔ z ∈ x ⊞ (−y);
- multiplication distributes over ⊞.

Examples:
- every field;
- the Krasner hyperfield K = {0, 1}, with 1 ⊞ 1 = {0, 1};
- the sign hyperfield S = {0, ±1}, with 1 ⊞ (−1) = S;
- Viro's tropical hyperfield T = R ∪ {−∞}, where a ⊞ b = max(a, b) if a ≠ b and [−∞, a] if a = b;
- the phase hyperfield and the triangle hyperfield (Viro);
- for a field F and a subgroup G ≤ F^×, the **quotient hyperfield** F/G of Connes–Consani, with elements 0 and the cosets xG, and [a] ⊞ [b] = {[ag + bh] : g, h ∈ G}, where [0] = 0.

Connes–Consani note that K = F/F^× for any field F with more than two elements, and S = R/R_{>0}. The tropical hyperfield is the quotient of a non-archimedean field with surjective real valuation by its group of valuation units (Viro).

A polynomial over H is a formal sum p = Σ_i c_i x^{α_i} with c_i ∈ H and distinct exponents α_i. A point x ∈ H^n is a **zero** of p if 0 ∈ c_1 x^{α_1} ⊞ … ⊞ c_k x^{α_k}. H10(H) is the problem: given a finite system with coefficients in a fixed finite set of constants (we use only 0, 1, −1), does it have a common zero?

Since a ⊞ 0 = {a}, terms that evaluate to 0 can be dropped. Distinctness of exponents is not needed for any of the lower bounds below.

---

## 1. Every hyperfield is NP-hard

**Theorem 1.** For every hyperfield H, H10(H) is NP-hard. This holds even for systems with coefficients in {0, 1, −1}, degree at most 3, and at most four terms per equation.

*Proof.* We use three gadgets.

(G1) **Booleanisation.** The equation x² ⊞ (−x) ∋ 0 holds iff x² = x, by uniqueness of inverses. Since H^× is a group, this means x ∈ {0, 1}.

(G2) **NAND.** The single-term equation xyz ∋ 0 holds iff xyz = 0, iff one of x, y, z is 0 (H^× is a group). On Booleans this is the relation NAND₃ = {0, 1}³ \ {111}. The equations x ∋ 0 and x ⊞ (−1) ∋ 0 give the constants 0 and 1.

(G3) **Counting.** For Booleans x, y, z, the equation 1 ⊞ (−x) ⊞ (−y) ⊞ (−z) ∋ 0 holds iff 0 ∈ 1 ⊞ (−1)^{⊞j}, where j is the number of ones among x, y, z. It defines R_A = {x ∈ {0, 1}³ : |x| ∈ A} with A = {j ≤ 3 : 0 ∈ 1 ⊞ (−1)^{⊞j}}. Always 0 ∉ A, because the hypersum is {1}, and 1 ∈ A, because 0 ∈ 1 ⊞ (−1).

The Boolean constraint language Γ = {NAND₃, R_A, {0}, {1}} is NP-complete by Schaefer's dichotomy theorem. Because Γ contains both constants, it is neither 0-valid nor 1-valid, and it lies in a tractable class only if every relation does:
- NAND₃ is Horn, but it is not dual-Horn (110 ∨ 001 = 111 ∉ NAND₃), not affine (7 elements, not a power of 2) and not bijunctive (the majority of 011, 101, 110 is 111);
- R_A is not Horn, since 100 ∧ 010 = 000 ∉ R_A.

So Γ is contained in none of the six Schaefer classes, and CSP(Γ) is NP-complete. Gadgets G1–G3 translate every CSP(Γ) instance into an instance of H10(H) of the stated shape. ∎

**Theorem 2.** For every finite hyperfield H, H10(H) is NP-complete.

*Proof.* Hardness comes from Theorem 1. For membership, guess x ∈ H^n. For each equation, compute the set-valued hypersum term by term, as a subset of the fixed finite set H, and test whether 0 is in it. This takes polynomial time for fixed H. ∎

Theorem 2 covers every finite field, K, S, and every finite quotient F/G: for example Q_p/Q_p^{×2}, or F_q/G for a subgroup G of F_q^×. For K the NP-complete core is monotone SAT. For S it is NAE-SAT, since on ±1 values 0 ∈ x ⊞ y ⊞ z iff x, y, z are not all equal. Both are visible directly.

---

## 2. The quotient lemma: where the additive defect sits

**Lemma 3.** Let G ≤ F^× and H = F/G. A point ([x̃_1], …, [x̃_n]) is a zero of Σ_i [a_i] x^{α_i} over H iff there are g_i ∈ G with Σ_i a_i g_i x̃^{α_i} = 0 in F.

So H10(F/G) is the **G-twisted** H10 of F: every term carries its own independent factor from G.

*Proof.* By induction on the number of terms, the iterated hypersum [b_1] ⊞ … ⊞ [b_k] is the set of classes of all sums Σ b_i g_i with g_i ∈ G. Hence 0 is in it iff some such sum vanishes. Associativity of the quotient hyperaddition is Connes–Consani's. ∎

**Corollary 3.1.** H10(F/G) reduces to the existential theory of (F, +, ·, G). As G grows, the problem only becomes more permissive. At G = F^× everything collapses to the combinatorics of K.

---

## 3. Infinite hyperfields

**Theorem 4.**
(a) **Tropical.** H10(T) is NP-complete. Membership and hardness are Theobald's theorem: deciding whether an intersection of tropical hypersurfaces in R^n is non-empty is NP-complete (Theobald 2006). Points with coordinates −∞ are handled by guessing the support. The lower bound also follows from Theorem 1.
(b) **Real quotients.** For the phase hyperfield C/R_{>0}, the triangle hyperfield C/S¹, and S = R/R_{>0}, H10 is decidable. In each case Lemma 3 turns zeros into a semialgebraic existential statement over R, so the problem is in the existential theory of the reals (∃R ⊆ PSPACE), and it is NP-hard by Theorem 1. For S it is NP-complete (Theorem 2). The ∃R-hardness of H10(R) itself therefore does not survive the passage to signs.
(c) **Q.** The quotients Q/Q^× = K and Q/Q_{>0} = S are NP-complete, while H10(Q) is undecidable (Bhargava–Burungale, arXiv 2611.16130).

*Proof of (b).* By Lemma 3, x is a zero over C/G (G = R_{>0} or S¹) iff there are complex lifts and twists g_i ∈ G with Σ a_i g_i x̃^{α_i} = 0. Writing everything in real coordinates gives a semialgebraic existential statement, decidable by Tarski. ∎

---

## 4. The quadratic hyperfield of Q

Let Q₂ := Q/Q^{×2}. Its nonzero elements form the F₂-vector space V = Q^×/Q^{×2}, with basis e_{−1} and e_p for p prime.

**Lemma 5.** For c_1, …, c_k ∈ V, the relation 0 ∈ c_1 ⊞ … ⊞ c_k holds iff:
- k = 0 (the empty sum);
- k = 2 and c_1 + c_2 = e_{−1};
- k ≥ 3 and the quadratic form ⟨c_1, …, c_k⟩ is isotropic over Q. For k ≥ 5 this holds iff the c_i do not all have the same sign.

It never holds for k = 1.

*Proof.* By Lemma 3, the condition is that Σ c_i y_i² = 0 has a solution with all y_i ≠ 0. For k = 2 this says −c_1c_2 is a square. For k ≥ 3, an isotropic nondegenerate form defines an irreducible projective quadric of dimension k − 2 ≥ 1 with a smooth rational point. That quadric is rational, so its rational points are Zariski dense and some of them avoid the coordinate hyperplanes. For k ≥ 5, Meyer's theorem (Hasse–Minkowski) says isotropic iff indefinite. ∎

**Theorem 6 (torus points, ≤ 2 or ≥ 5 terms).** Restrict H10(Q₂) to systems in which every equation has at most two terms or at least five terms, and to zeros in (Q₂^×)^n. The coefficients are nonzero rationals, given in binary. Under this restriction, H10(Q₂) is NP-complete. In particular it is decidable, in contrast with H10(Q).

*Proof.* Write the unknowns as s_j ∈ V and the term classes additively, c = [a] + Σ_j α_j s_j, with α_j taken mod 2. These are affine F₂-linear forms in the unknowns.

By Lemma 5:
- a two-term equation is the affine linear condition c_1 + c_2 = e_{−1};
- a one-term equation is unsatisfiable on the torus;
- an equation with at least five terms is the condition that the sign coordinates of its c_i are not all equal.

Decompose V coordinatewise: the sign coordinate, plus one coordinate per prime. The linear conditions split into one F₂-system per coordinate, all with the same matrix, and the "not all equal" conditions involve only the sign coordinate. Solvability is therefore equivalent to two things:

(i) for every prime p, the F₂-system with right-hand side (v_p of the coefficient data) mod 2 is solvable;

(ii) the sign coordinate admits a solution of its linear system that also satisfies the not-all-equal constraints.

For (i), compute a coprime base b_1, …, b_r of all numerators and denominators in polynomial time (Bach–Driscoll–Shallit). This avoids factoring. A prime p divides at most one b_i. The right-hand side at such a p is v_p(b_i)·E_i mod 2, where E_i is the vector of exponents of b_i in the equations. So (i) holds iff, for each i, either b_i is a perfect square or E_i mod 2 lies in the column space. Both are polynomial-time tests, and primes dividing no b_i have right-hand side 0.

For (ii), guess the sign bits: NP.

For hardness, NAE-3SAT reduces as follows. With w forced nonzero, the five-term equation x ⊞ y ⊞ z ⊞ x w² ⊞ y w² ∋ 0 says NAE(sign x, sign y, sign z), since w² is the trivial class. ∎

**What remains open.** Equations with three or four nonzero terms impose that a ternary or quaternary form be isotropic. By Hasse–Minkowski these are conditions on Hilbert symbols (−c_1c_3, −c_2c_3)_v at every place. Those conditions are *bilinear* in the unknown classes and couple different primes through quadratic reciprocity. Theorem 6 shows that every equation of length ≤ 2 or ≥ 5 is harmless. Whatever difficulty H10(Q₂) has, it sits in relations of length 3 and 4, which are exactly the lengths at which a quadratic form can still be anisotropic over Q while being indefinite.

---

## 5. Bilinear systems

For a fixed finite hyperfield H, Manin-type bilinear systems Σ a_{ij} u_i v_j ∋ 0 with coefficients in H are in NP by Theorem 2. Whether every nonzero bilinear form over every finite hyperfield gives an NP-hard family is open. The proof of Theorem 1 uses x², which is not bilinear. Over the Boolean semifield the corresponding statement holds (`IdempotentSemiringBilinearSystems`).
