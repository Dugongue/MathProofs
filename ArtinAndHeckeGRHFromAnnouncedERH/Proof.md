# What the two Riemann-hypothesis inputs give for Hecke and Artin L-functions

## 0. The two inputs, kept separate

**(DGRH-Lean).** L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026: for every Dirichlet character χ (any modulus, primitive or not), every zero of L(s,χ) with 0 < Re s < 1 has Re s = 1/2; also Mathlib's `RiemannHypothesis`. Lean-verified, not human-checked.

**(ERH-ann).** L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz), file `ExtendedRiemannHypothesis.lean`, released with `sorry`: for every number field F there is an entire Z with Z(s) = (s−1)ζ_F(s) for Re s > 1, and every zero of Z with Re s > 0 has Re s = 1/2.

**(AH-ann).** Same release, `ArtinHolomorphy.lean`, with `sorry`: for every Galois extension L/K of number fields and every irreducible finite-dimensional complex representation ρ of Gal(L/K) that is nontrivial (some ρ(g) ≠ 1), the Euler product ∏_v P_v(Nv^{−s})^{−1}, with P_v(z) = det(1 − z·ρ(Frob_v) | V^{I_v}), agrees on Re s > 1 with an entire function.

Fidelity of the Lean statements, read directly.
- ERH-ann is about (s−1)ζ_F only. Z is identified with (s−1)ζ_F on Re s > 1 and is entire, so Z is the analytic continuation; the pole at s = 1 is removed by the factor (s−1); nothing is said for Re s ≤ 0 (trivial zeros), which costs nothing. Hecke L-functions, Artin L-functions as such, L(E,s), modular or automorphic L-functions and Grössencharacters of infinite type are not mentioned.
- AH-ann defines the Euler factor on the inertia invariants with σ any element satisfying σx ≡ x^{Nv} (mod Q) on O_L; such σ lies in the decomposition group of Q and in the Frobenius coset, so the factor is the usual Artin factor (independent of choices, and the statement quantifies over all choices). It asserts holomorphy only; no zero location, no functional equation.

Label for every statement below that uses ERH-ann: "CONDITIONAL on the announced statement ExtendedRiemannHypothesis.lean (Alpöge and coauthor, Dec 2026; statement released without proof)".

## 1. Classical tools (KNOWN, cited, used as black boxes)

- (T1) Hecke: for a nontrivial finite-order (primitive) Hecke character ψ of a number field E, L(s,ψ) is entire; ζ_E is holomorphic except a simple pole at s = 1.
- (T2) Non-vanishing on Re s ≥ 1 of ζ_E and of every L(s,ψ), ψ ≠ 1 of finite order (Hecke, Landau).
- (T3) Artin reciprocity with exact Euler factors: for a 1-dimensional character ψ of Gal(M/E), M/E abelian, the Artin L-function L(s,ψ, M/E) (inertia invariants at ramified places) equals the L-function of the primitive Hecke character attached to ψ, Euler factor by Euler factor.
- (T4) Artin formalism: L(s, ρ⊕ρ') = L(s,ρ)L(s,ρ'); L(s, Ind_H^G ψ, L/K) = L(s, ψ, L/L^H), exactly as Euler products on Re s > 1. Regular representation: ζ_M = ∏_{ψ ∈ Ĝ} L(s,ψ, M/E) for M/E abelian with group G.
- (T5) Brauer's induction theorem: every character of a finite group G is a Z-linear combination of characters induced from 1-dimensional characters of (elementary) subgroups.

## 2. Theorem A (finite-order Hecke L-functions from ERH alone)

**Theorem A.** CONDITIONAL on ERH-ann. Let E be a number field and ψ a finite-order Hecke character of E, ψ ≠ 1, primitive or not. Then every zero of L(s,ψ) with Re s > 0 has Re s = 1/2. Status: KNOWN-IMPLICATION (folklore; the argument is the one implicit in Lagarias–Odlyzko 1977), proof written here.

*Proof.* Primitive first. By class field theory ψ cuts out a cyclic extension M/E with Gal(M/E) ≅ ⟨ψ⟩ of order m. By (T3)–(T4),
ζ_M(s) = ζ_E(s) · ∏_{k=1}^{m−1} L(s, ψ^k)
on Re s > 1 (each ψ^k replaced by its primitive version, which is what (T3) produces), hence everywhere by continuation. Multiply by (s−1):
Z_M(s) = [(s−1)ζ_E(s)] · ∏_{k=1}^{m−1} L(s,ψ^k).
Every factor on the right is entire by (T1). Let s₀ with Re s₀ > 0, Re s₀ ≠ 1/2, and suppose L(s₀,ψ) = 0. Then Z_M(s₀) = 0 (a product of entire functions one of which vanishes), contradicting ERH-ann for F = M. If ψ is imprimitive, L(s,ψ) = L(s,ψ*) ∏_{𝔭 | 𝔣, ψ* (𝔭) ≠ 0}(1 − ψ*(𝔭)N𝔭^{−s}); the extra factors vanish only where |N𝔭^{−s}| = 1, i.e. on Re s = 0. ∎

Remark. Only ERH for the single field M is used. The Artin holomorphy statement is not used.

## 3. Theorem B (Artin L-functions from ERH alone: zeros AND poles on the line)

**Theorem B.** CONDITIONAL on ERH-ann. Let L/K be Galois with group G and ρ any finite-dimensional complex representation of G. Then L(s,ρ, L/K) extends meromorphically to C, and in the half-plane Re s > 0 every zero and every pole of L(s,ρ) lies on Re s = 1/2, except possibly s = 1, where the order is −⟨ρ, 1⟩. In particular for irreducible nontrivial ρ: no zeros and no poles in {Re s > 0, Re s ≠ 1/2}. Status: KNOWN-IMPLICATION (Brauer 1947 together with Theorem A; folklore, cf. A. R. Booker, Artin's conjecture, Turing's method, and the Riemann hypothesis, Experiment. Math. 2006), proof written here.

*Proof.* By (T5) write χ_ρ = Σ_i n_i Ind_{H_i}^G ψ_i with n_i ∈ Z and ψ_i 1-dimensional characters of subgroups H_i. Put E_i = L^{H_i}. By (T4) and (T3), as Euler products on Re s > 1,
L(s,ρ) = ∏_i L(s, ψ_i, L/E_i)^{n_i} = ∏_i L(s, ψ_i^Hecke)^{n_i},
where ψ_i^Hecke is a primitive finite-order Hecke character of E_i (or ζ_{E_i} if ψ_i = 1). The right side is meromorphic on C by (T1). Let Ω = {Re s > 0} minus ({Re s = 1/2} ∪ {1}). On Ω each factor is holomorphic (T1) and, by Theorem A (nontrivial ψ_i) or ERH-ann for E_i (trivial ψ_i), non-vanishing. A finite product of integer powers of functions holomorphic and zero-free on Ω is holomorphic and zero-free on Ω. At s = 1: by (T1)–(T2) the order of the right side is −Σ_i n_i [ψ_i = 1] = −Σ_i n_i ⟨Ind ψ_i, 1⟩_G = −⟨ρ,1⟩ by Frobenius reciprocity. On Re s ≥ 1 everything is zero-free by (T2). ∎

**Corollary C (Artin-GRH).** CONDITIONAL on ERH-ann and AH-ann. For every Galois L/K and every irreducible nontrivial ρ, L(s,ρ) is entire and all its zeros with 0 < Re s < 1 have Re s = 1/2. Status: KNOWN-IMPLICATION.

*Proof.* AH-ann gives an entire f agreeing with the Euler product on Re s > 1, hence f = L(s,ρ). Theorem B places its zeros with Re s > 0 on the line (s = 1 is not a zero since ⟨ρ,1⟩ = 0). ∎

**What AH-ann adds, exactly.** Under ERH-ann, the announced Artin holomorphy statement is equivalent to: no Artin L-function of an irreducible nontrivial ρ has a pole on the critical line Re s = 1/2. (⇐: Theorem B leaves only poles on the line and in Re s ≤ 0; poles in Re s ≤ 0 are excluded by the functional equation, which relates them to poles in Re s ≥ 1, none by (T2) and the order computation. ⇒: trivial.) So AH-ann is a statement about the line only, and it is never needed for zero-location arguments.

**Corollary D (the companion Dedekind statement).** Under ERH-ann alone, for every extension K/k of number fields, ζ_K/ζ_k has, in Re s > 0, zeros and poles only on Re s = 1/2. (Apply Theorem B to ρ = Ind_{Gal(N/K)}^{Gal(N/k)} 1 − 1 in the Galois closure N.) The announced `DedekindConjecture.lean` (entire quotient) is thus also only a statement about poles on the line, given ERH-ann. Status: KNOWN-IMPLICATION.

## 4. Proposition E (effective Chebotarev needs ERH only)

KNOWN (Lagarias–Odlyzko 1977, Lagarias–Montgomery–Odlyzko 1979, Bach 1990, Bach–Sorenson 1996; Serre 1981). For L/K Galois and a conjugacy class C, the GRH-conditional forms
π_C(x) = (|C|/|G|) Li(x) + O(|C|/|G| · √x · log(d_L x^{[L:Q]})) and least prime ideal with Frobenius in C ≪ (log d_L)²
are proved under GRH for ζ_L alone: for g ∈ C, Lagarias–Odlyzko pass to the cyclic extension L/L^{⟨g⟩} and use the Hecke L-functions of L^{⟨g⟩}, whose product is ζ_L, all factors entire except ζ_{L^{⟨g⟩}}; so their zeros are zeros of ζ_L (this is Theorem A for the field L). Hence: CONDITIONAL on ERH-ann, and on nothing else, every effective-Chebotarev and every effective prime-ideal-theorem input (the latter for a non-Galois K needs ERH for K only) is available. The refinement with error |C|^{1/2}√x log(...) (Murty–Murty–Saradha 1988) uses Artin holomorphy in addition; it is the one classical place where AH-ann enters.

## 5. Proposition F (what the Lean-verified Dirichlet theorem already covers)

**Proposition F.** CONDITIONAL on DGRH-Lean only (plus Kronecker–Weber and (T3)–(T4), on paper, not in the Lean). Let L/Q be abelian and K ⊆ L. Then for every character ψ of Gal(L/K), every zero of L(s,ψ, L/K) with 0 < Re s < 1 is on Re s = 1/2; in particular ζ_K satisfies GRH, and all of §4 holds unconditionally-modulo-Lean for L/K. Status: KNOWN-IMPLICATION.

*Proof.* G = Gal(L/Q) abelian, H = Gal(L/K). Ind_H^G ψ = Σ_{χ ∈ Ĝ, χ|_H = ψ} χ, so by (T4) L(s,ψ, L/K) = ∏ L(s,χ, L/Q), and by Kronecker–Weber and (T3) each L(s,χ, L/Q) is a primitive Dirichlet L-function (ζ for χ = 1). ∎

Boundary of Proposition F, exactly. It does not cover: ring class fields and ray class fields of imaginary or real quadratic fields (generalized dihedral over Q, not abelian), Kummer fields Q(ζ_n, a^{1/n}) with n > 2, power-residue symbols of Q(ζ_r) whose class field is non-abelian over Q, splitting fields with non-abelian Galois group, and Dedekind zeta of any non-abelian K. Each of these is covered by ERH-ann via Theorem A or Proposition E. The intermediate input of Axiom's November 2026 release (ERH for totally real and CM fields, plus parity-uniform Hecke characters over totally real fields; Lean, with three cited external theorems as axioms) sits strictly between the two and is subsumed by ERH-ann.

## 6. Proposition G (a closure under the Lean-verified input: bounded-exponent class groups)

**Proposition G.** CONDITIONAL on DGRH-Lean only. There is an absolute constant c such that every imaginary quadratic field K of discriminant −D whose class group has exponent dividing e satisfies log D ≤ c(1 + e log(e+1)). In particular the list of such fields is finite and computable for each e. Status: KNOWN-IMPLICATION (Weinberger 1973 under GRH; the point is that only Dirichlet L-functions are needed, so the result now rests on the Lean-verified theorem).

*Proof.* Let χ = χ_{−D}, a primitive quadratic Dirichlet character. Under DGRH-Lean there is a prime p with χ(p) = 1 and p ≤ c₁ log² D (least prime in the index-2 subgroup ker χ of (Z/D)^×; Bach-type bound, Lamzouri–Li–Soundararajan 2015 give explicit constants). Then p = 𝔭𝔭̄ with 𝔭 ≠ 𝔭̄. Since 𝔭^e is principal, 𝔭^e = (α). If α ∈ Q then (α) is stable under conjugation, so 𝔭^e = 𝔭̄^e, impossible by unique factorisation. Hence α = (a + b√−D)/2 with b ≠ 0, and p^e = N(α) = (a² + Db²)/4 ≥ D/4. So D ≤ 4 (c₁ log² D)^e, which gives the bound. ∎

Use in the decidability project. The statement "bounded class-group exponent forces finitely many discriminants, hence bounded class number, hence polynomial time" (used in the binary-quadratic representation hardness analysis) now rests on DGRH-Lean, not on general GRH.

## 7. Adversarial self-check

- Quantifiers in Theorem A: ERH-ann is used for one field M depending on ψ; the statement is uniform in all ψ because ERH-ann quantifies over all number fields. Effectivity: no constants are produced in Theorems A–B; constants in Proposition E are those of the cited papers.
- Could a zero of L(s,ψ) be cancelled by a pole of another factor in Theorem A? No: all other factors are entire after multiplying ζ_E by (s−1); and (s−1) itself vanishes only at s = 1, where L(1,ψ) ≠ 0.
- Brauer coefficients n_i can be negative: this is why Theorem B gives zero-freeness and pole-freeness only together, and why holomorphy on the line genuinely needs AH-ann.
- Weakest step: the identification of Artin L-functions of 1-dimensional characters with primitive Hecke L-functions including ramified Euler factors (T3); standard, not re-derived here. For Proposition G, the explicit form of the least-split-prime bound (cited).
