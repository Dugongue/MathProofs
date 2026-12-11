# Proofs — the remaining areas of the Manin programme under the fundamental laws

Status: informal, not independently audited.

## 1. Theorem A₀ (abstract uniformity trap)

**Setting.** A family of finite-or-infinite sets S_b (b ∈ ℕ), an invariant σ : ℕ → ℕ, and a computable F : ℕ → ℕ with |S_b| ≤ F(σ(b)) whenever S_b is finite (F nondecreasing, without loss of generality). A *count-programming* is a computable b : ℕ → ℕ with |S_{b(e)}| = |W_e| whenever W_e is finite.

**Claim.** If b is a count-programming, then e ↦ σ(b(e)) is not bounded by any computable function.

*Proof.* Suppose σ(b(e)) ≤ R(e) with R computable. Then G(e) := F(R(e)) is computable and |W_e| ≤ G(e) for every e with W_e finite. By the s-m-n theorem there is a computable h with W_{h(e)} = {0, 1, …, G(e)} for all e. By Kleene's recursion theorem there is e₀ with W_{e₀} = W_{h(e₀)}. Then W_{e₀} is finite of size G(e₀) + 1 > G(e₀), a contradiction. ∎

Note that only the *existence* of a computable F is used; nobody needs to know F. This matters below, where F involves an unspecified constant.

## 2. Theorem A (curves)

Dimitrov–Gao–Habegger, arXiv 2001.10276, Theorem 1.1 (opened): for integers g ≥ 2, d ≥ 1 there is c = c(g, d) ≥ 1 such that every smooth curve C of genus g over a number field F with [F : ℚ] ≤ d satisfies #C(F) ≤ c^{1+ρ}, ρ = rank Jac(C)(F). (Curves there are geometrically irreducible and projective.)

Apply Theorem A₀ with S_b = C_b(F_b), σ(b) = rank Jac(C_b)(F_b) and F(r) = c^{1+r}, which is a computable function for the true integer c (c is a fixed integer; we may take it to be an integer by rounding up). The family is computable, which is only needed to make "b(e) computable" meaningful; the bound is unconditional. ∎

**Remarks.** (1) The theorem says nothing about whether such a family exists. It says that if point counts on curves of fixed genus were universal in the counting sense, the universality would be carried by ranks and the ranks would escape every computable bound along the programming. (2) A weaker realisation suffices: it is enough that |W_e| ≤ #C_{b(e)}(F_{b(e)}) whenever W_e is finite. (3) Under the announced uniform Mordell statements with explicit constants, F becomes explicit; the conclusion is the same.

## 3. Theorem B

**(i) Programmability of ℂ_exp, ℂ_sin, ℂ_cos.** Work in (ℂ; +, ·, f) with f a unary function symbol.

- 0 is pp-definable: o + o = o.
- f = exp: Γ := {z : ∃o, u (o + o = o ∧ exp(o) = u ∧ exp(z) = u)} = {z : e^z = 1} = 2πiℤ.
- f = sin: Γ := {z : ∃o (o + o = o ∧ sin z = o)} = πℤ, since the complex zeros of sin are exactly πℤ.
- f = cos: Γ := {z : ∃a, b, o (o + o = o ∧ cos a = o ∧ cos b = o ∧ b + z = a)} = πℤ, since the zeros of cos are π/2 + πℤ.

In each case Γ is an infinite cyclic subgroup of (ℂ, +), the induced addition on Γ and the addition on ℂ are pp-definable, and multiplication Γ × Γ → ℂ is biadditive with value γ² ≠ 0 (γ a generator), of infinite additive order. So (Γ, Γ, ℂ; +, +, +, ·) is a full integral gate pp-interpreted without parameters. By Theorem U and Theorem P of FullGateLawForExistentialUniversality (equivalently its Proposition R4, the trap law for arbitrary rings), H10(ℤ) many-one reduces to the pp-theory and the structure is programmable. ∎

**(ii) o-minimal ceiling.** An o-minimal expansion of an ordered field is NIP (Pillay–Steinhorn; Knight–Pillay–Steinhorn; cited by name), and so is every reduct of it, in particular (ℝ; +, ·, exp) without the order. A programmable structure has the independence property (Theorem T of FullGateLawForExistentialUniversality; also UniversalityLadderAndTheIndependenceProperty, Theorem 1). Hence no such structure is programmable. ℝ_exp is o-minimal by Wilkie; ℝ_an and ℝ_an,exp by van den Dries, Macintyre and Marker (cited by name). ∎

**Reading for Schanuel.** RealExponentialDecidabilityIsZeroRecognition (e09a24c) shows Th(ℝ, exp) ≤_T 0′ and decidability ⇔ a Π⁰₁ zero test. Theorem B(ii) adds that, even if the zero test failed to be decidable, no single existential formula of ℝ_exp could realise every c.e. set: the only route to undecidability is the zero test, never a definable gate. Over ℂ the kernel of exp is a definable discrete trap, and the gate appears unconditionally.

## 4. Theorem C

(K^×; ·, constants) is an abelian group with constants. In an abelian group every pp-formula φ(x̄; ā) with parameters defines either ∅ or a coset of the subgroup defined by the homogeneous version (standard: pp-definable sets in modules; the solution set of a homogeneous pp-formula is a subgroup, and an inhomogeneous one is empty or a translate). The operation x y⁻¹ z is a Mal'tsev polymorphism, so by Law IV (RectangularityObstructionAcrossDecidabilityCountingAndGeometry, Theorem 1) the structure is not programmable, whatever its pp-theory. ∎

## 5. Notes on the placements

- **Hyperbolic rigidity.** Law III's rigid side was stated for witnesses with a linear shadow. On curves of genus ≥ 2 (and, under the announced Vojta statements, on varieties of general type) the witnesses have no linear shadow but are finite with height bounds; under the announced effective Mordell statement this gives decidability. We record this as a second rigid mechanism inside Law III, not as a new law: it is the classical Lang–Vojta picture, and the sources (c7e14e1, ad51da3, 46e6077) already state it.
- **VP ≠ VNP.** The determinant is Σ_σ sgn(σ) Π x_{iσ(i)}, the permanent the same sum without the sign. The sign is the only nontrivial one-dimensional character of S_n, and with it the sum is a GL-invariant (Gaussian elimination); without it, it is not. In characteristic 2 they coincide. This places the separation on Law II's counting rung; Laws I–V cannot prove a non-uniform circuit lower bound, and the Hexagon proof of VP ≠ VNP (2611.00954) uses entirely different tools. Placement only.
- **𝔹[ℤ].** The structure has idempotent addition; Law IV's Theorem 2 shows its multiplication breaks rectangularity, so Law IV does not forbid programmability. Law I would explain its Σ⁰₁-completeness if a full gate were pp-interpretable. We have not found one; the question is open (README §8, Q1).
