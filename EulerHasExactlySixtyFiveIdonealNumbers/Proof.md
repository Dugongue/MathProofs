# Proof

## 0. Inputs from Alpöge et al. (Dec 2026)

**ExtendedRiemannHypothesis (ERH).** For every number field F there is an entire function Z with Z(s) = (s − 1)ζ_F(s) for Re s > 1 and every zero of Z with Re s > 0 lies on Re s = 1/2. By the identity theorem Z is the continuation of (s − 1)ζ_F. Consequently every zero of ζ_F with Re s > 0 lies on Re s = 1/2 (the factor s − 1 only cancels the pole).

**ArtinHolomorphy (AH).** For K ⊂ L Galois and ρ a nontrivial irreducible complex representation of Gal(L/K), the Euler product L(s, ρ) (with the inertia-invariant ramified factors) continues to an entire function.

**DedekindConjecture.** ζ_K/ζ_k is entire for k ⊂ K. (Used only in the ledger, §3.)

**Lemma 0 (GRH for quadratic characters).** Let χ be a real primitive Dirichlet character of conductor |D|, D a fundamental discriminant. Every zero of L(s, χ) with Re s > 0 lies on Re s = 1/2. The same holds for any imprimitive character induced by χ.

*Proof.* With K = ℚ(√D), ζ_K(s) = ζ(s) L(s, χ) (Dedekind's factorisation, classical). If L(ρ, χ) = 0 with Re ρ > 0, then ρ ≠ 1 because L(1, χ) ≠ 0 (Dirichlet), so (s − 1)ζ(s) is holomorphic at ρ and (ρ − 1)ζ_K(ρ) = 0; ERH for K gives Re ρ = 1/2. An imprimitive character mod q induced by χ has L-function L(s, χ) ∏_{p | q} (1 − χ(p) p^{−s}), and the extra factors vanish only on Re s = 0. ∎

## 1. Idoneal numbers (Theorem 1)

**Definitions.** A positive integer n is idoneal (Euler) if every odd m > 1 coprime to n that has exactly one representation m = x² + n y² with x, y ≥ 0 and gcd(x, ny) = 1 is a prime, a prime power, or twice one of these (Euler's convenient numbers; we use the formulation in Kani 2011). Two equivalent characterisations:

- (Gauss) n is idoneal iff the form class group of discriminant −4n has exponent dividing 2, i.e. each genus of primitive positive definite forms of discriminant −4n contains exactly one class.
- (Euler's criterion) n is idoneal iff n cannot be written as ab + bc + ca with integers 0 < a < b < c.

Both are proved in Kani, *Idoneal numbers and some generalizations*, Ann. Sci. Math. Québec 35 (2011), Corollary 23 and Remark 24 (where the folklore claim "at most one more" is also corrected to "at most two more").

**Weinberger's theorem (1973).** P. J. Weinberger, *Exponents of the class groups of complex quadratic fields*, Acta Arith. 22 (1973) 117–124:
(W1) unconditionally, only finitely many further discriminants with one class per genus can exist, giving at most two further idoneal numbers (Kani's reading of Weinberger's bound);
(W2) if L(s, χ) satisfies GRH for every real Dirichlet character χ, then the known list of negative discriminants (fundamental or not) with one class per genus is complete; in particular the 65 known idoneal numbers are all of them.
More generally (W3), under the same hypothesis, a negative discriminant D whose class group has exponent dividing e satisfies log|D| ≪ e log(e + 1) with an effective constant.

**Proof of Theorem 1.** By Lemma 0, the hypothesis of (W2) holds for every real Dirichlet character (primitive or induced). Hence the list of negative discriminants with one class per genus is the known one, and by Gauss's characterisation the idoneal numbers are exactly those n for which −4n is on that list: the 65 numbers displayed in the README. ∎

**Consistency check (computation, not used in the proof).** A C++ enumeration of n ≤ 200000 not of the form ab + bc + ca with 0 < a < b < c returns exactly the 65 listed numbers, the largest being 1848.

**Proof of Theorem 2.** (W3) with Lemma 0. ∎

Fidelity. Weinberger's argument uses the explicit formula for ζ_K, K imaginary quadratic, and the hypothesis is used only through the zeros of L(s, χ_D) = ζ_K(s)/ζ(s). If one prefers to read his hypothesis as GRH for ζ_K directly, ERH states exactly that. Either reading is covered.

## 2. Siegel zeros

**Theorem 3.** No Dirichlet L-function has a real zero β with 1/2 < β < 1. In particular there are no Siegel (Landau–Siegel) zeros: for every c > 0 and every real primitive χ of conductor q > e^{2c}, L(s, χ) has no zero in (1 − c/log q, 1).

*Proof.* For a real character this is Lemma 0. For a complex primitive character χ mod q, L(s, χ) divides ζ_{ℚ(ζ_q)}(s) = ∏_{ψ mod q} L(s, ψ*) (product over primitive characters inducing the characters mod q), all factors entire except ζ, so a zero of L(s, χ) with Re s > 0 is a zero of (s − 1)ζ_{ℚ(ζ_q)}, hence on the line. For q > e^{2c}, 1 − c/log q > 1/2. ∎

**Corollary 4 (effective Siegel).** For real primitive χ mod q, L(1, χ) ≥ (π²/(12 e^γ) + o(1)) / log log q, and for imaginary quadratic fields h(−d) ≥ (π/(12 e^γ) + o(1)) √d / log log d, with effective o(1). (Littlewood 1928 on GRH; explicit versions for q ≥ 10^{10} in Lamzouri–Li–Soundararajan 2015.)

## 3. Ledger of the other entries

**Artin's conjecture on primitive roots — SOLVED.** Hooley (1967) proved, assuming RH for the Dedekind zeta functions of the fields K_k = ℚ(ζ_k, a^{1/k}) for squarefree k, that for a ≠ −1 not a perfect square,

  #{p ≤ x : a is a primitive root mod p} = A(a) li(x) + O(x log log x / log² x),

with A(a) = Σ_k μ(k)/[K_k : ℚ] > 0. These are Dedekind zeta functions of number fields, so ERH supplies Hooley's hypothesis; positivity of A(a) for every a ≠ −1 non-square is in Hooley's formula (corrected Artin constant; see Moree's survey, §3–4). When a is not a perfect power and its squarefree part is ≢ 1 mod 4, A(a) is Artin's constant ∏_p (1 − 1/(p(p − 1))) = 0.3739558…. The multi-element and Frobenius-conditioned forms are treated in the package PrimitiveRootPredicateOverPrimeFieldsUnderAnnouncedERH.

**Lindelöf hypothesis — SOLVED.** RH implies ζ(1/2 + it) ≪ exp(C log t / log log t) (Littlewood 1912; Titchmarsh, Ch. XIV), which is o(t^ε) for every ε > 0. The same argument applies to every ζ_K (ERH) and, with ArtinHolomorphy, to every Artin L-function: these are entire of order 1 with a functional equation (Brauer), and their zeros with Re s > 0 are zeros of ζ_L by the Brauer–Aramata factorisation ζ_L = ∏_ρ L(s, ρ)^{dim ρ} (all factors entire, L(1, ρ) ≠ 0 for ρ nontrivial irreducible), hence on the line (package ArtinAndHeckeGRHFromAnnouncedERH, item C).

**Density hypothesis — SOLVED.** Under RH, N(σ, T) = #{ρ = β + iγ : β ≥ σ, |γ| ≤ T} = 0 for σ > 1/2, which is stronger than N(σ, T) ≪ T^{2(1−σ)+ε}.

**Grand Riemann hypothesis / GRH for the Selberg class — NOT REACHED.** The 41 statements give zeros on the line for Dedekind zeta functions and (with AH) Artin L-functions only. L-functions of non-dihedral cusp forms of weight ≥ 2 (e.g. Ramanujan's Δ, elliptic curves over ℚ) are not Artin L-functions, and no statement concerns them.

**Real quadratic fields of class number 1 — NOT REACHED.** For ℚ(√d), h(d) R(d) = √d L(1, χ_d)/2; GRH pins L(1, χ_d) between (log log d)^{±1}, so h = 1 is equivalent to R(d) ≍ √d up to log log factors. Producing infinitely many d with such a large fundamental unit is a question about continued fractions/units that no zero-location statement decides; the uniform class-group bounds (ClassGroupsAndFields) bound h from above by d^ε but give no h = 1 statement.

**Kummer–Vandiver and Siegel's density of regular primes — NOT REACHED.** Both are p-divisibility statements about class numbers of ℚ(ζ_p) and its real subfield (equivalently Bernoulli numbers mod p); zero locations of L-functions over number fields carry no information about divisibility by p of these class numbers, and none of the 41 statements is an Iwasawa-theoretic or p-adic statement.

**Montgomery pair correlation, Hilbert–Pólya, Keating–Snaith — NOT REACHED.** RH places zeros on the line but says nothing about their vertical spacing, spectral interpretation, or moment asymptotics.

**Legendre and Brocard — PARTIAL.** See package LegendreBrocardOppermannAndricaFailAtMostLogCubedOften.
