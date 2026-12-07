# Real-analytic solutions in one complex variable: exact criterion and decidability

Informal written proof. Not independently audited.

## 0. Setting

C^ω(C) is the ring of real-analytic complex-valued functions on C = R², with the constant z. A system is P₁, …, P_s ∈ K[z, u₁, …, u_m], K = Q̄ ∩ C; V = {P = 0} ⊂ C × C^m, f(z, u) = z. A solution is a real-analytic section s(z) = (z, u(z)) of f.

We use the packages `SmoothSectionsHolomorphicGermCriterion` (cited [HG]; Lemma 1.1 and Corollary 1.2 there, Łojasiewicz separation of classes along a ray) and `RealAnalyticSectionsHolomorphicGermCriterion` (cited [RA]) and the notation of [RA]: for a horizontal irreducible subvariety W (closed, irreducible, dominating C), W^reg is the set of smooth points of W where d(f|_W) ≠ 0, B_W is a finite set over whose complement W^♮ := W^reg ∩ f^{-1}(C ∖ B_W) → C ∖ B_W is a locally trivial smooth bundle, and Ψ_b^♮(W) is the set of classes [h|ρ_b] ∈ π₀(W^♮_{q_b}) of holomorphic section germs h of W at b with h(z) ∈ W^♮ for 0 < |z − b| small. The criterion is

**(HG♮)(W):** some c ∈ π₀(W^♮_{x₀}) has τ_b(c) ∈ Ψ_b^♮(W) for every b ∈ B_W.

Enlarging B_W by finitely many points does not change (HG♮)(W): at a point b over which W^♮ is a submersion with nonempty fibre in every class, the implicit function theorem gives a holomorphic germ through any point of the fibre.

[RA, Theorem A]: if (HG♮)(W) holds for some horizontal irreducible W ⊆ V, then V has a C^ω solution. Its proof uses only that W is a closed irreducible subvariety of C × C^M; we use it in that form.

**Bad set.** Σ(W) is the union of the horizontal irreducible components of the Zariski closure of W ∖ W^reg (singular points of W and critical points of f|_{W_reg}). It is defined over Q̄ and computable by the Jacobian criterion, primary decomposition (Gianni–Trager–Zacharias) and elimination. dim Σ(W) < dim W.

**Tree.** T(V) is the smallest set containing the horizontal irreducible components of V and, for each W ∈ T(V), the irreducible components of Σ(W). The dimension drops at each step, so T(V) is finite and computable.

## 1. Lifting to the normalisation

**Lemma 1.** Let W be horizontal irreducible, ν : W^ν → W its normalisation (affine, over Q̄), and s a real-analytic section of W with s ⊄ Sing(W). Then there is a unique continuous map s^ν : C → W^ν with ν ∘ s^ν = s, and it is real-analytic.

*Proof.* Fix z₀ ∈ C and p = s(z₀). Composition gives a homomorphism s* : O_{W,p} → A := C^ω_{z₀}, the ring of complex-valued real-analytic germs at z₀. A is isomorphic to C{x, y}, a regular local ring, hence a normal domain. So P := ker s* is prime. If P contained two distinct minimal primes Q₁, Q₂ of O_{W,p}, the germ of s would lie in the zero set of Q₁ + Q₂. That set lies in the intersection of two local analytic branches, hence in Sing(W). Then every polynomial generator of I(Sing W) would vanish on s near z₀, and by the identity theorem on all of C, contradicting s ⊄ Sing(W). So s germ lies in a unique local branch, and the same argument shows it does not lie in the non-normal locus, which is contained in Sing(W).

Take an element γ of the conductor of O_{W,p} with γ ∉ P; this is possible because otherwise the germ of s would lie in the non-normal locus. Each coordinate function a of W^ν near the point of ν^{-1}(p) on the branch of s is an element of the normalisation of the branch, so a = α/γ with α ∈ O_{W,p}, and a is integral over O_{W,p}. Hence α(s)/γ(s) lies in Frac(A) and is integral over A, so it lies in A. These germs define s^ν near z₀. They agree with ν^{-1} ∘ s wherever ν is a local isomorphism, so they glue to a global real-analytic lift. Uniqueness of the continuous lift: on the dense set where s ∉ Sing(W), ν is a homeomorphism over a neighbourhood. ∎

**Lemma 2 (classes).** Let W be horizontal irreducible. There is a finite set B ⊇ B_W such that for z ∉ B:
(a) the fibre W^ν_z is normal;
(b) the map ν⁻¹ : W^♮_z → W^ν_z induces a bijection π₀(W^♮_z) → π₀(W^ν_z);
(c) W^ν → C is locally trivial over C ∖ B, compatibly with W^♮.

*Proof.* (a) The generic fibre of W^ν → C is a localisation of a normal ring, hence normal. It is geometrically normal because the characteristic is 0. The locus of normal fibres of a flat finite-type morphism is open (EGA IV₃ 12.2.4).

(b) ν is an isomorphism over W_reg ⊇ W^♮. So W^♮_z ≅ W^ν_z ∖ F_z with F := ν^{-1}(W ∖ W^♮), a proper closed subset of the irreducible W^ν. F has dimension ≤ d, where d + 1 = dim W, so for generic z we have dim F_z ≤ d − 1, while every component of W^ν_z has dimension d. Since W^ν_z is normal, its connected components are irreducible. An irreducible complex variety minus a proper closed subset is connected.

(c) Thom–Mather / Verdier / Hardt finiteness of bifurcation sets for algebraic maps. Bijectivity propagates along paths in C ∖ B. ∎

## 2. Necessity

**Theorem 1.** If V has a C^ω solution s, then some W ∈ T(V) satisfies (HG♮)(W).

*Proof.* C^ω(C) is a domain, so the Zariski closure of the graph of s is irreducible and horizontal. Hence s lies in a component W₀ of V. If s ⊆ Σ(W₀), then s lies in a component W₁ of Σ(W₀), and we repeat. Since the dimension drops, we reach W ∈ T(V) with s ⊆ W and s ⊄ Σ(W). Fix B as in Lemma 2 and the base point, arcs and end segments for B.

*Global class.* By Lemma 1 (note Sing(W) ⊆ W ∖ W^reg, and its horizontal part lies in Σ(W)) s lifts to s^ν. Let c ∈ π₀(W^♮_{x₀}) correspond under Lemma 2(b) to the component of W^ν_{x₀} containing s^ν(x₀). Along α_b, s^ν is a path in W^ν. By Lemma 2(b),(c), τ_b(c) corresponds to the component of W^ν_{q} containing s^ν(q) for q on ρ_b.

*Local germ at b ∈ B.* Let g₁, …, g_k generate I(Σ(W)). Since s ⊄ Σ(W), some g = g_j has g(z, s(z)) ≢ 0 near b (identity theorem). Write ζ = z − b, ω = z̄ − b̄ and let U(ζ, ω) be the Taylor series of s at b. Then G := g(b + ζ, U) ≠ 0 has a nonzero term of some degree K.

By Artin's approximation theorem (1968) applied to the polynomial system defining W, there is a convergent Ũ ∈ C{ζ, ω}^m on a polydisc |ζ|, |ω| < ε with Ũ(ζ, ω) ∈ W over b + ζ, and Ũ ≡ U mod (ζ, ω)^N. Choose N > K and N > L, where L is the Łojasiewicz exponent of [HG, Lemma 1.1] for W^ν along ρ_b. Then G̃(ζ, ω) := g(b + ζ, Ũ) ≢ 0.

The map Ũ from the polydisc to W does not lie in Sing(W), because G̃ ≢ 0. A holomorphic map from a normal space whose image does not lie in the non-normal locus lifts to the normalisation (Riemann extension applied to α/γ as in Lemma 1). So Ũ lifts to Ũ^ν.

- s̃(ζ) := Ũ(ζ, ζ̄) satisfies s̃ − s = O(|ζ|^N). The same holds for the lifts, because the normalisation coordinates are analytic functions of (z, u) on a neighbourhood of the relevant branch after the division above. So s̃^ν and s^ν lie in the same component of W^ν_q for q on ρ_b near b ([HG, Cor. 1.2] in W^ν).
- For t ∈ [0, 1], ζ ↦ Ũ^ν(ζ, tζ̄) is a family of sections, so Ũ^ν(ζ, 0) lies in the same component.
- G̃(·, c) ≢ 0 for all small c outside a set without accumulation points. If G̃(ζ, c) ≡ 0 in ζ for c in a set with an accumulation point, every ζ-Taylor coefficient of G̃, which is holomorphic in c, would vanish identically. Fix such a c. Then h(ζ) := Ũ(ζ, c) is a holomorphic section germ of W at b. The path c′ ∈ [0, c] ↦ Ũ^ν(ζ, c′) puts h^ν in the same component as Ũ^ν(ζ, 0).
- g(b + ζ, h(ζ)) ≢ 0, so h(ζ) ∉ Σ(W) for 0 < |ζ| < δ. As b + ζ ∉ B for such ζ, h(ζ) ∈ W^♮.

By Lemma 2(b), [h|ρ_b] = τ_b(c) in π₀(W^♮_q). So τ_b(c) ∈ Ψ_b^♮(W). This holds for every b ∈ B, so (HG♮)(W) holds. ∎

**Theorem 2 (exact criterion).** V is solvable in C^ω(C) ⇔ some W ∈ T(V) satisfies (HG♮)(W).

*Proof.* ⇒ Theorem 1. ⇐ [RA, Theorem A]. ∎

Remark. The normalisation appears only in the proof. The point is that a real-analytic section can never switch branches through a singular stratum (Lemma 1), and π₀ of the regular part of a generic fibre equals π₀ of the normalised fibre (Lemma 2). So no resolution and no lifting through blow-ups is needed.

## 3. Decidability

**Theorem 3.** For W ∈ T(V), b ∈ B (algebraic) and a class κ ∈ π₀(W^♮|ρ_b), membership κ ∈ Ψ_b^♮(W) is decidable. Consequently H10 over C^ω(C) with constant z and coefficients in Q̄ is decidable.

*Proof.* Choose e_b algebraic. κ is a semialgebraic, relatively open-closed subset of the semialgebraic set W^♮|ρ_b, computable by Collins' cylindrical algebraic decomposition. By the finiteness theorem it is W^♮|ρ_b ∩ O_κ with O_κ a finite union of basic open sets {p₁ > 0, …, p_k > 0}, with polynomials p_i in (r, Re u, Im u) with real algebraic coefficients, where z = b + e_b r.

Claim: κ ∈ Ψ_b^♮(W) iff the following holds in the ordered field R((r)) (r > 0 infinitesimal). There are a, c ∈ R[[r]]^m such that, with h = a + ic:

- P_W(b + e_b r, h) = 0 (real and imaginary parts), where P_W generates I(W);
- g_j(b + e_b r, h) ≠ 0 for some j;
- for some basic piece of O_κ, every p_i(r, a, c) > 0.

(⇒) For a holomorphic germ h in κ ∖ Σ(W), the finitely many functions p_i(r, h(b + e_b r)) have eventually constant signs. So h lies eventually in one basic piece, and the signs are the signs of the leading coefficients, which are the orderings in R((r)).

(⇐) Given a formal solution, apply Artin approximation (1968, one variable) to obtain a convergent h̃ ≡ h mod r^N, with N larger than the orders of the finitely many nonzero series g_j(h) and p_i(h). Then h̃ satisfies the same strict sign conditions for small real r > 0, h̃ ⊄ Σ(W), and h̃(b + e_b r) ∈ W^♮ for small r. Since κ is open-closed in W^♮|ρ_b and h̃ lies in O_κ ∩ W^♮, its class is κ. Here we use that the class sets of O_κ are separated: replace O_κ by O_κ ∖ closure(other classes), which is still open semialgebraic, before decomposing into basic pieces.

The condition is a first-order sentence in the ring language over R((r)), with the constant r:
- R[[r]] is definable: x ∈ R[[r]] ⇔ ∃y y² = 1 + r x².
- The ordering is definable: x > 0 ⇔ x ≠ 0 ∧ ∃y (x = y² ∨ x = r y²).
- Each real algebraic number is definable as the unique root of its minimal polynomial in R((r)) lying between two rationals. By Hensel's lemma the only roots in R((r)) of a polynomial over Q with simple real roots are those real constants.

The theory of R((r)) with a constant for r is decidable by the Ax–Kochen–Ershov principle. It is the complete, recursively axiomatised theory of henselian valued fields with real closed residue field (Tarski) and value group a Z-group (Presburger) with v(r) = 1. See also the relative quantifier elimination of Pas (1989) with an angular component. Hence the sentence is decidable.

Then H10 over C^ω(C): compute T(V). For each W compute B_W (finite superset of the bifurcation set, as in the earlier packages via a computable Whitney stratification of a compactification), the classes of W^♮_{x₀}, the transports and the classes along each ρ_b (Collins), and the sets Ψ_b^♮(W) by the above. Then test (HG♮)(W) and apply Theorem 2. ∎

Remark. The same sentence without the g_j condition gives a second proof of the decidability of the plain criterion (HG) of `SmoothSectionsHolomorphicGermCriterion` (Theorem 4.1 there), without the Greenberg-function search.

## 4. (HG) for a component is not sufficient; C^∞ ≠ C^ω for an irreducible system

**Theorem 4.** The single equation

  w² = z (y² − z + 1)²

(unknowns y, w; V irreducible) has the following properties:
(a) V satisfies the holomorphic-germ criterion (HG) (for its only component);
(b) it has no solution in C^ω(C);
(c) it has a solution in C^∞(C).

*Proof.* Put q = y² − z + 1. V is irreducible, since z is not a square in C(z, y).

(a) For z ∉ {0, 1}, the fibre is the union of the two curves w = ±√z q in the (y, w)-plane. They meet at the two points y = ±√(z − 1), w = 0, so the fibre is connected and there is a single class. Germs: at 0, y = √(z − 1) (a holomorphic branch near 0) with w = 0. At 1, y = 0 with w = −√z (z − 1), where √z is holomorphic near 1. The fibres over 0 and 1 are also reached by such germs, and every other point is regular for the fibration on a dense open set. So (HG) holds.

(b) Let (y, w) be real-analytic on C. If q ≡ 0 then y² = z − 1 on C, which is impossible: y would be a continuous square root of z − 1, and on a circle around 1 the winding number of y² is 1, which is odd. If q ≢ 0, then g := w/q lies in the fraction field of each local ring C^ω_{z₀} and satisfies g² = z. Each C^ω_{z₀} ≅ C{x, y} is normal, so g is real-analytic on C with g² = z, which is impossible for the same winding reason.

(c) Let χ be smooth on C, with χ = 1 on {Re z ≤ 1/4} and χ = 0 on {Re z ≥ 1/2}. Put y := χ(z) √(z − 1), using the principal branch, holomorphic on {Re z < 1}, so y is smooth. Then q = 0 on {Re z ≤ 1/4}. Put w := √z · q with the principal √z, cut along (−∞, 0]. Then w vanishes identically on a neighbourhood of the cut and is smooth elsewhere, so w is smooth and w² = z q². ∎

In the language of §2: T(V) = {V, Γ} with Γ = {w = 0, y² = z − 1} = Σ(V).
- (HG♮)(V) fails. W^♮_z has two classes, w/q = ±√z, which are exchanged by monodromy around 0, and there is no germ at 0 avoiding Γ, by parity of orders.
- (HG♮)(Γ) fails, since there is no holomorphic √(z − 1) at 1.

The bump system of `RealAnalyticVersusSmoothOneComplexVariable` separated C^∞ from C^ω using two components. Theorem 4 does it with an irreducible hypersurface in two unknowns.

## 5. Weakest steps

1. B_W and the transports for W^♮ are computed as in the earlier packages (computable Whitney stratification, Thom–Mather). This is cited, not redone.
2. Decidability of Th(R((r))) with constant r is cited (Ax–Kochen–Ershov / Pas). The definability of R[[r]] and of the order are verified above.
3. Lemma 2(a) cites openness of the normal-fibre locus (EGA IV₃ 12.2.4).
4. [RA, Theorem A] is used as proved there.

## 6. References

- M. Artin, On the solutions of analytic equations, Invent. Math. 5 (1968).
- J. Ax, S. Kochen, Diophantine problems over local fields I–III, Amer. J. Math. 87 (1965), Ann. of Math. 83 (1966); Yu. Ershov (1965); J. Pas, Uniform p-adic cell decomposition and local zeta functions, J. reine angew. Math. 399 (1989).
- A. Tarski; M. Presburger; G. Collins (cylindrical algebraic decomposition).
- A. Grothendieck, EGA IV₃, 12.2.4.
- J.-L. Verdier (1976), R. Hardt (1980): bifurcation sets.
- P. Gianni, B. Trager, G. Zacharias (1988).
- Earlier packages of this repository: `RealAnalyticSectionsHolomorphicGermCriterion`, `SmoothSectionsHolomorphicGermCriterion`, `RealAnalyticVersusSmoothOneComplexVariable`, `ContinuousComplexFunctionsOneVariable`.
