# Witness degree, fibre dimension and honest Diophantine definitions over C[z]

Written proof, not independently audited.

Throughout, a system is F = (F_1, …, F_s) with F_i ∈ Z[z, x_1, …, x_m] (or Q̄[z, x]); V ⊂ A¹ × A^m is its zero set and π : V → A¹ the projection to z. The **generic fibre dimension** is the dimension of the generic fibre of π over C(z) (dimension of the union of the components of V dominating A¹, minus 1). For a system with a C[z]-solution, δ(F) denotes the least D such that a solution with all deg x_j ≤ D exists; δ(F) = ∞ if there is none. DegBd-H10 is the problem of the companion package `DegreeBoundedHilbertTenthOverPolynomialRings`: given F and D in unary, is δ(F) ≤ D? There it is shown to be polynomial-time equivalent to Hilbert's Nullstellensatz problem HN (NP-hard, in PSPACE and in the counting hierarchy; in AM from the announced extended Riemann hypothesis).

## 1. Fibre dimension 0: all function rings agree

**Theorem 1 (PROVED).** Let F have generic fibre dimension ≤ 0. Let R be any ring with C[z] ⊆ R ⊆ C(C, C). Then F has a solution in R iff it has one in C[z]. More precisely, every continuous solution σ : C → C^m is a polynomial map, and δ(F) ≤ ∏_i deg F_i (total degrees in (z, x)).

*Proof.* Let σ be continuous with F(z, σ(z)) = 0 for all z. Let H be the union of the irreducible components of V that dominate A¹; by hypothesis each is a curve. The other components lie over a finite set. Choose a finite B ⊂ C such that over C ∖ B: (i) the vertical components are absent, (ii) H is smooth and π|_H is a finite unramified covering (a dominant quasi-finite map of curves is finite étale over a dense open set), (iii) distinct irreducible components of H do not meet.

Over the connected set C ∖ B, σ is a continuous section of a finite covering, so its image is a connected component of the covering mapped homeomorphically onto C ∖ B. Each connected component of H ∩ π⁻¹(C ∖ B) is H₁ ∩ π⁻¹(C ∖ B) for one irreducible component H₁ (the regular locus of an irreducible complex curve is connected, and removing finitely many points keeps it connected). Hence π|_{H₁} has degree 1, so H₁ is birational to A¹ via π and each coordinate x_j restricted to H₁ is an element of C(H₁) = C(z). Thus σ_j = r_j on C ∖ B for a rational function r_j. Since σ_j is continuous on C, r_j is bounded near each point of B, so it has no pole in C and is a polynomial. Then σ = (r_1, …, r_m) on all of C by continuity, and F(z, σ(z)) = 0 everywhere.

Degree: the graph of σ is the curve H₁, of degree max(1, max_j deg σ_j) (count intersections with a generic hyperplane c₀z + Σ c_j x_j = c). By the refined Bezout inequality the degrees of the irreducible components of V add up to at most ∏ deg F_i. ∎

*Check.* The theorem needs no hypothesis on the vertical components and no effective Mordell input; in fibre dimension 0 the index package's conditional decidability becomes unconditional, with an explicit degree bound. It is consistent with the strict gaps Sol(C[z]) ⊊ Sol(O(C)) ⊊ … ⊊ Sol(C(C,C)) recorded in the repository: all their examples have generic fibre dimension ≥ 1. Sanity check: w² = z has no continuous solution and no polynomial one; w² = z² has ±z.

**Corollary 1.1.** For systems of generic fibre dimension ≤ 0, H10 over every ring C[z] ⊆ R ⊆ C(C,C) (O(C), C^ω(C), C^∞(C) included) is the same problem. It is decidable unconditionally, NP-hard (a 3-colouring system without z has fibre dimension 0), and in EXPSPACE (DegBd-H10 with D = ∏ deg F_i, an exponential-size HN instance, HN ∈ PSPACE). Whether it is in PSPACE is OPEN.

## 2. The Pell-torus encoding carries integers in unary

Denef's fact (1978): over C[z], the solutions of a² − (z² − 1) b² = 1 are exactly a + b√(z²−1) = ±(z + √(z²−1))ⁿ, n ∈ Z. Write a = ±X_n, b = ±Y_n; then deg X_n = |n|, deg Y_n = |n| − 1 (Y_0 = 0), Y_{−n} = −Y_n and Y_n(1) = n. So b(1) runs over all of Z as (a, b) runs over the solutions, and deg a = |b(1)|.

For P ∈ Z[n_1, …, n_r] let Π_P be the system (from the package `ProductsOfPellToriOverPolynomialRings`)

a_i² − (z² − 1) b_i² = 1 (1 ≤ i ≤ r),  (z − 1) h = P(b_1, …, b_r).

Its generic fibre is a product of r Pell tori (h is determined), so it has generic fibre dimension r. Since P(b_1, …, b_r)(1) = P(b_1(1), …, b_r(1)), the last equation is solvable iff P(n) = 0 for n_i = b_i(1).

**Theorem 2 (PROVED).** (a) Π_P has a solution with all deg a_i, deg b_i ≤ D (and deg h ≤ deg P · D) iff P has an integer zero in [−D, D]^r. In particular δ(Π_P) = min { max_i |n_i| : P(n) = 0 } (measured on the a_i, b_i).
(b) DegBd-H10 restricted to the systems Π_P (r and P part of the input, D unary) is NP-complete.
(c) For each fixed r it is in P.

*Proof.* (a) is the computation above. (b) Membership: guess n ∈ [−D, D]^r (polynomially many bits since D is unary) and check P(n) = 0. Hardness: for a 3-CNF φ in variables v_1, …, v_r let P = Σ_i (n_i² − n_i)² + Σ_clauses (∏_{ℓ ∈ C} (1 − ℓ))², where ℓ = n_i for the literal v_i and ℓ = 1 − n_i for ¬v_i; take D = 1. Integer zeros in [−1, 1]^r are exactly 0/1 assignments satisfying φ. P has O(r + #clauses) terms of degree ≤ 6. (c) Try all (2D + 1)^r points. ∎

So the C[z]-witness degree in Denef-type encodings is the absolute value of the integer witness, i.e. its **unary** size. Transported through this encoding, an NP = D representation over Z with witnesses of polynomially many bits (Yu, hexagon 2612.00279) needs C[z]-witnesses of exponential degree. On these systems the bounded-degree problem is NP-complete, whereas on general systems it is HN-complete (Theorem 1 of the companion package); the extra content of HN sits in the continuous part of the fibre, not in the encoded integers.

## 3. Bounded-degree complexity does not see fibre dimension; witness growth does

**Proposition 3 (PROVED).** For every r ≥ 0, DegBd-H10 restricted to systems of generic fibre dimension ≤ r is NP-hard and in AM (from the announced ExtendedRiemannHypothesis.Statement), in PSPACE and in the counting hierarchy. The same bounds hold on the decidable strata (r ≤ 1) and on the undecidable one (r = 11).

*Proof.* Hardness already at r = 0 by the 3-colouring systems; the upper bounds are those of DegBd-H10 in general. ∎

**Theorem 4 (PROVED).** Let 𝒞 be a decidable class of systems. H10 over C[z] restricted to 𝒞 is decidable iff there is a computable function B with δ(F) ≤ B(F) for every solvable F ∈ 𝒞.

*Proof.* (⇐) Decide DegBd-H10 with D = B(F) (HN is decidable). (⇒) On input F decide solvability; if solvable, test D = 0, 1, 2, … with HN until a solution of degree ≤ D exists, and output that D; otherwise output 0. ∎

**Corollary 4.1.**
1. Fibre dimension 0: δ(F) ≤ ∏ deg F_i (Theorem 1). Unconditional.
2. Fibre dimension ≤ 1: δ is computably bounded, conditionally on the inputs of the package `PolynomialPointsOnTwistedTori` (effective Mordell over function fields for hyperbolic components), by Theorem 4.
3. Fibre dimension 11: on the systems Π_P with r = 11, δ(Π_P) is the least sup-norm of an integer zero of P (Theorem 2a). Since integer solvability of polynomials in 11 unknowns is undecidable (Z.-W. Sun), no computable function bounds δ on this family. PROVED from Sun's theorem.

So the decidable/undecidable boundary over C[z] in generic fibre dimension (somewhere in 2..11) is exactly the place where the witness-degree function stops being computably bounded; bounded-degree complexity (Proposition 3) is the same on both sides.

## 4. Honest Diophantine definitions over C[z]

Following the package `ShortSolutionsPolynomialRings`, call a set L ⊆ Z of constant inputs **honestly Diophantine over C[z]** if there are a fixed system F(a, z, w) over Z and a polynomial p such that: for a ∈ L there is a solution w ∈ C[z]^k with degrees ≤ p(log(|a| + 2)); for a ∈ C ∖ L there is no solution of any degree.

**Proposition 5.1 (PROVED).** Every honestly Diophantine L ⊆ Z over C[z] lies in PSPACE and in the counting hierarchy, and in AM from the announced ExtendedRiemannHypothesis.Statement.

*Proof.* By honesty, a ∈ L iff DegBd-H10 holds for F(a, z, w) with D = p(log(|a|+2)); substituting the binary integer a gives an HN instance of polynomial size. ∎

**Proposition 5.2 (PROVED).** Denef's Diophantine definition of Z in C[z],

a ∈ Z ⇔ ∃ x, y, v ∈ C[z]: x² − (z² − 1) y² = 1 and y − a = (z − 1) v,

is not honest: the least witness degree for a ∈ Z is exactly |a|.

*Proof.* y − a ∈ (z − 1) means y(1) = a; by Denef's fact y = ±Y_n with ±n = a, x = ±X_n of degree |a|. ∎

**Theorem 5.3 (PROVED given Yu).** Assume NP = D over Z in Yu's form: every NP set L ⊆ Z is {a : ∃ x ∈ Z^k, G(a, x) = 0} with a fixed G and, for a ∈ L, a solution of polynomially many bits (soundness over all of Z as claimed in the informal proof; the Lean formalisation does not cover it). Then the following are equivalent:
1. every NP set L ⊆ Z is honestly Diophantine over C[z];
2. Z is honestly Diophantine over C[z].

*Proof.* (1 ⇒ 2) Z itself is an NP subset of Z. (2 ⇒ 1) Let E(c, z, u) honestly define Z. Define L by the system: E(a, z, u_0), E(x_j, z, u_j) for j ≤ k, and G(a, x) = 0, combined into one system (or one equation via f² + z g², which vanishes only if f = g = 0 by parity of degrees). If a ∈ L, take Yu's short x; each E-witness has degree polynomial in the bit length, so the whole witness is honest. If a ∈ C is accepted, then a and all x_j are integers (honesty of E), and G(a, x) = 0 holds in Z, so a ∈ L. ∎

So within this repository's assumptions, "NP = D over C[z]" (for integer inputs) is equivalent to an honest definition of Z in C[z], and would place NP inside a class contained in AM (Proposition 5.1) — no collapse follows either way.

**Proposition 5.4 (PROVED; no obstruction).** For any fixed F, the set C_D of constants c ∈ C for which F(c, z, w) has a solution of degree ≤ D is constructible over Q; if F defines Z (or any infinite co-infinite set), each C_D is finite with |C_D| ≤ exp(O(D)) (components of the coefficient-extracted variety). Hence any Diophantine definition of Z in C[z] needs degree ≥ c · log|a| for infinitely many a. This is compatible with honesty, so counting does not decide the question.

Whether Z is honestly Diophantine in C[z] is **OPEN**. The obstruction met by natural attempts: every C[z]-equation holds pointwise in z, so coefficient conditions (such as "all coefficients lie in {0, 1}", the natural way to read bits) are not directly expressible; reading bits through residues modulo a squarefree u = ∏(z − r_j) needs both the roots r_j = 2^j (a dilation u(2z), i.e. composition) and a degree comparison, and neither composition nor "deg f < deg g" is known to be Diophantine over C[z]. Over F_q[t] both are honestly Diophantine (Hasse–Minkowski and Frobenius; package `ShortSolutionsPolynomialRings`), which is why NP = D holds there.

## 5. Open questions

1. Is Z honestly Diophantine in C[z]? (Equivalent, given Yu, to NP = D over C[z] for integer inputs.)
2. Is composition {(c, b, c∘b)}, or degree comparison, Diophantine over C[z] (with any witnesses; honestly)?
3. Fibre dimension 0: is H10 in PSPACE (Corollary 1.1 gives EXPSPACE)?
4. Is there an encoding of integers over C[z] whose witness degree is sublinear in the value (Section 2 shows Pell tori are linear)?
