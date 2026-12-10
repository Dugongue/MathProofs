# Proofs

## Theorem 1

Write z = x + iy and L_λ(z) = λx + iy, an R-linear bijection of C (λ > 0). E_λ = exp∘L_λ.

- *Homomorphism*: L_λ is additive and exp is a homomorphism (C, +) → (C^×, ·).
- *Onto*: L_λ is onto C and exp is onto C^×.
- *Kernel*: E_λ(z) = 1 ⇔ λx + iy ∈ 2πiZ ⇔ x = 0 and y ∈ 2πZ ⇔ z ∈ 2πiZ. The generator 2πi is transcendental, so the kernel is standard in Zilber's sense.
- *Other properties*: E_λ(iy) = e^{iy}; E_λ(x) = e^{λx} > 0 for real x; E_λ is real-analytic as a map R² → R².
- *Field statements*: the underlying field of (C, +, ·, E_λ) is (C, +, ·) itself, so every statement whose truth depends only on that field holds, whatever E is. The announced ZP is such a statement: it asserts finiteness and bounds for optimal subvarieties of algebraic varieties over C inside (mixed) Shimura varieties, which are algebraic objects. The same applies to CIT, Zilber–Pink for semiabelian varieties (Gu–Huang), height bounds, and any o-minimal counting statement about algebraic data.
- *Failure of SC*: if λ = log a with a > 0 algebraic, a ≠ 1, then z = 1 is Q-linearly independent but td Q(1, E_λ(1)) = td Q(a) = 0 < 1. Since 1 ∈ R, real SC also fails. (For λ = 1, E_1 = exp and SC is the open conjecture.) ∎

**Corollary 1.** Suppose a proof derived SC for exp from hypotheses of types (i)–(iii). Each of these hypotheses holds for E_{log 2} with exp replaced by E_{log 2} (types (ii), (iii) by the list above, type (i) because it does not mention exp). The same proof would then show that E_{log 2}(1) = 2 is transcendental, which is false. The same applies to "e is transcendental", the case n = 1, z = 1 of SC. ∎

**Remark.** The example can be made much worse with discontinuous homomorphisms. (C, +) and C^×/μ_∞ are Q-vector spaces of dimension continuum. Choose a Q-complement V of Q·2πi containing any prescribed tuple that is Q-independent together with 2πi, and a divisible torsion-free complement D of μ_∞ in C^× containing the positive real rational powers of prescribed multiplicatively independent positive real algebraic numbers. Then any Q-linear bijection V → D, combined with q·2πi ↦ e^{2πiq}, is a surjective homomorphism with kernel 2πiZ that can send a prescribed independent tuple to those algebraic numbers. So with no analytic hypothesis, SC can fail in every dimension n. The point of Thm 1 is that real-analyticity does not help either.

## Theorem 2

Let E: (C, +) → (C^×, ·) be a continuous homomorphism. C is simply connected and exp: C → C^× is a covering homomorphism, so E lifts uniquely to a continuous homomorphism L: (C, +) → (C, +) with L(0) = 0 and E = exp∘L. A continuous additive map of R² is R-linear. ker E = L^{-1}(2πiZ). If L is not injective, ker E contains a real line, which is not cyclic. So L is an R-linear bijection, and ker E = L^{-1}(2πiZ) = 2πiZ forces L(2πiZ) = 2πiZ, that is, L(2πi) = ±2πi. Conversely every such L works. E is holomorphic iff L is C-linear (L is the lift of E through a local biholomorphism), so L(z) = cz with c·2πi = ±2πi, that is, c = ±1. Finally, SC for E(z) = exp(−z): for Q-independent z̄, −z̄ is Q-independent and Q(z̄, exp(−z̄)) = Q(−z̄, exp(−z̄)), so SC for exp(−·) at z̄ is SC for exp at −z̄. ∎

So, among continuous exponentials on C with the correct kernel, a two-real-parameter family (L(1) can be any complex number off iR), SC is a property of the two holomorphic members. Thm 1 shows it fails at countably many other members.

## Theorem 3 (conditional)

The announced ZP gives CIT in the form "for every irreducible W ⊆ G_m^n over C, W^{atyp} is Zariski closed". The torus datum is contained in the announced encoding (AnnouncedZilberPinkForTori, Lemma 1), and CIT follows from the optimal-subvariety form (PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink, §0). Independently, Gu–Huang reduce Zilber–Pink for semiabelian varieties to the mixed Shimura case.

**Lemma 3.0** (proved in ExistentialTheoriesOfComplexAndPseudoExponentiation, Lemma 3.0). For C_exp, SC ⇔ Schanuel property ⇔ Schanuel property over the kernel (SPOK). The last step uses that π is transcendental.

(b) C_exp satisfies the Kirby–Zilber axioms 1 (ELA), 2a–2c (kernel 2πiZ, cyclic over Z, transcendental, Z a model of true arithmetic), and satisfies axiom 3 (SPOK) iff SC (Lemma 3.0). Kirby–Zilber Thm 1.5: assuming CIT, a model of axioms 1, 2, 3 satisfies SEAC iff it satisfies EAC. So under ZP and SC, SEAC ⇔ EAC for C_exp. (Aslanyan's survey, §2, records this as "SEC ⇔ EC given SC + CIT", crediting Kirby–Zilber and Eterović.)

(a) Zilber's conjecture C_exp ≅ B_exp is equivalent to SC ∧ SEAC: Zilber verified the other axioms, including the countable closure property, for C_exp, and Bays–Kirby (1512.04262) removed the remaining technical axiom from the categoricity theorem. By (b), under ZP this is SC ∧ EAC. (If SC fails, both sides fail.)

(c) is Thm 3(d) of ExistentialTheoriesOfComplexAndPseudoExponentiation. (d) is Thm 3 of PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink. ∎

**What ZP does not touch.** In each of (a)–(c), SC appears unchanged on one side. In the Kirby–Zilber framework, CIT is used only to make the Schanuel property over the kernel and rotundity-type conditions first-order, that is, to bound the integer matrices that must be checked. Whether a given tuple of complex numbers satisfies the predicted transcendence is untouched. Thm 1 explains why: the bounds hold equally for E_λ.

## Remark 4

Aslanyan's survey (§2.2) describes CIT as the difference between SC and uniform SC, after Zilber 2002. Uniform SC trivially implies SC. So under ZP, SC ⇔ uniform SC. We cite this and do not re-prove Zilber's argument.
