# Named exponential without π over entire functions: proofs

Informal written proof, not independently audited.

## 0. Setting and earlier results

A = O(C), entire functions of z. The language (A; z, e^z) has the constants 0, 1, z, e^z, ring operations, and positive-existential formulas (Diophantine definitions); coefficients lie in Z[z, e^z]. R = O(C²) with the language {z_1, z_2, e^{z_1}, e^{z_2}}.

Known in this repository:
- `ExponentialAndDoubleShiftRungsOverEntireFunctions`, Theorem 1.1(a): H10 over (A; z, e^z) is undecidable, by transferring Laczkovich's theorem (the existential theory of (C, +, ·, exp) is undecidable) through the Diophantine exp graph on constants; its open question 3 asks for an explicit existential definition not passing through the cited theorem.
- `ZeroSetCriterionForAnalyticCompleteness` ([ZS]), Theorem 1: if s ∈ A is computable with infinitely many zeros, all simple, zero set D, and Z is Diophantine over (C; D), then H10(R; z_1, z_2, s(z_1), s(z_2)) is Σ¹₁-complete. For s = e^z − 1 it needed the constant π, and listed {z_1, z_2, e^{z_1}, e^{z_2}} without π as open (§3, item 2), reduced to: is Z Diophantine over (C; 2πiZ)?
- `HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete` ([A]): Σ¹₁-completeness with e^{2πiz_j}; Lemma 4.1 (linewise transfer of positive-existential one-variable formulas).

## 1. Explicit Diophantine definitions in (A; z, e^z)

**Lemma 1.1.**
(a) κ(x): "x is constant" is Diophantine: x ∈ C iff ∃y y² = x⁵ + 1 (an entire map into a once-punctured affine curve of genus 2 is constant; standard, as in `ExponentialsAndTorusFibresOverEntireFunctions`, Lemma 1.1).
(b) Exp(a, b): "a, b are constants and e^a = b" is Diophantine: κ(a) ∧ κ(b) ∧ ∃q (e^z − b = (z − a)q). Indeed for constants a, b, z − a divides e^z − b in A iff e^a − b = 0.
(c) D(d): "d ∈ 2πiZ" is Exp(d, 1).
(d) Q(x): "x is a rational constant": ∃d, d′, v (D(d) ∧ D(d′) ∧ dv = 1 ∧ xd = d′). If d = 2πik, k ≠ 0, d′ = 2πik′, then x = k′/k ∈ Q; every rational p/q arises with d = 2πiq, d′ = 2πip, v = 1/d.

**Proposition 1.2 (integers, explicit).** Let Θ(x) be

 ∃t ∃y ( Exp(t, 2) ∧ Q(x) ∧ Exp(xt, y) ∧ Q(y) ).

(Here xt is a product of two unknowns, so Exp(xt, y) is a Diophantine condition on x, t, y.) Then Θ defines Z ⊂ A.

*Proof.* This is Laczkovich's existential definition of Z in (C, exp) (as quoted by Kirby–Macintyre–Onshuus, arXiv 1101.4224, §2.2: ∃t [E(t) = 2 ∧ E(xt) ∈ Q ∧ x ∈ Q]), transferred by Lemma 1.1; for completeness we check it. If x = n ∈ Z take t = log 2 (real), y = 2^n. Conversely let t = log 2 + 2πik and x = p/q in lowest terms, q ≥ 1, and suppose y = e^{xt} ∈ Q. Then y^q = e^{pt} = 2^p, so |y| = 2^{p/q} is rational. Write 2^{p/q} = r/s in lowest terms with r, s > 0; then r^q = 2^p s^q. If a prime ℓ divides s it divides r^q, hence r: impossible; so s = 1 and r^q = 2^p (for p ≥ 0; for p < 0 apply the same to 1/|y|), so r = 2^m with mq = p, and gcd(p, q) = 1 forces q = 1. So x ∈ Z. ∎

Consequences.
- H10 over (A; z, e^z) is undecidable by DPRM, with an explicit elementary reduction (no appeal to the undecidability of the existential theory of C_exp as a black box). This answers open question 3 of `ExponentialAndDoubleShiftRungsOverEntireFunctions` in the form "Z explicitly", not "±2πi" (see §4).
- The same holds over every subring of A that contains z, e^z, is closed under the quotients used ((e^z − b)/(z − a) for constants a, b with e^a = b, and 1/d for nonzero constants), and in which constants are Diophantine; e.g. the ring of entire functions of finite order (κ is still given by little Picard; this case was already known to be undecidable by Pasten, arXiv 2406.12791).

## 2. Σ¹₁-completeness in two variables without π

**Theorem 2.1.** H10(O(C²); z_1, z_2, e^{z_1}, e^{z_2}) is Σ¹₁-complete.

*Proof.* Upper bound: [A, Prop. 3.1] (e^z is computable). Lower bound: run the proof of [ZS, Theorem 1] with s = e^z − 1 (computable, zero set D = 2πiZ, all zeros simple) and replace its one-variable formula ζ(c) ("c is an integer constant", built there from a Diophantine definition of Z over (C; D)) by Θ(c) of Proposition 1.2, written in the one-variable language {z, s} via e^z = s + 1. The proof of [ZS, Theorem 1] uses ζ only as a positive-existential formula of the one-variable language that defines the integer constants in A; its linewise lifts ζ^h, ζ^v are supplied by [A, Lemma 4.1], which [ZS] checks holds verbatim for any s with simple zeros (properties R1, R2, R3′ in [ZS, §2]). The witnesses of Θ on each line (constants t = log 2, y = 2^n, the constants d, d′, v of Lemma 1.1(d), the quotients (e^z − b)/(z − a), and the square roots of x⁵ + 1 for κ) are constants or fixed entire functions of the line variable, with uniformly controlled growth only needed in the gluing (R2), where [ZS] glues arbitrary families. So the system Φ_e of [ZS] with ζ := Θ is solvable iff the computable tree T_e has an infinite path, and e ↦ Φ_e is computable. ∎

This closes [ZS, §3, item 2] without deciding whether Z is Diophantine over the structure (C; 2πiZ) alone: the named exponential supplies the whole exp graph on constants, which (C; 2πiZ) does not have.

Remark. With a single named exponential e^{z_2} (and z_1, z_2) the integers are still Diophantine as constants (Θ in the variable z_2), but the coupling between lines described in [ZS, §3, item 1] is unchanged: on the lines z_2 ∈ 2πiZ the restricted language is {z_1} only, and Θ cannot be applied to line-dependent constants. That case remains open.

## 3. The exponential family in (A; z, e^z)

The question whether E = {(c, e^{cz}) : c ∈ C} is Diophantine over (A; z, e^z) is no longer needed for undecidability (Section 1), but it remains the key to the plain language (the conditional Theorem D of [A] needs E over plain A). We record what the named exponential changes.

**3.1 Rational exponents become rigid.** For fixed q ≥ 1, v^q = e^z, v(0) = 1 defines v = e^{z/q} uniquely (v is a unit, v = e^{h}, qh − z ∈ 2πiZ is constant, normalised to 0 by v(0) = 1 up to a q-th root of unity, fixed by v(0) = 1). So the named-exponential language has rigid transcendental witnesses that the plain language (coefficients in Q̄[z]) cannot have: e^{z/q} is algebraic over C(z, e^z), so this does not contradict the earlier no-go theorems, which are stated relative to C(z).

**Proposition 3.2 (monomial witnesses define only rational exponents).** Let S be a system with coefficients in Z[z, e^z] and p a witness of monomial type with respect to e^z: p = Φ(e^z, t_1, …, t_N) with Φ a tuple of Laurent polynomials with coefficients in C(z) and t_i ∈ A^* units. Let x be a coordinate of p that is not algebraic over C(z, e^z). Then for every finite Σ and N there is a witness p′ of S with the same N-jets as p on Σ and x′ ≠ x. In particular, no Diophantine definition of E, nor of {(c, e^{cz}) : c ∈ C_0} for any C_0 ⊂ C containing an irrational number, over (A; z, e^z) uses only witnesses of this type over an irrational c.

*Proof.* Put t_0 = e^z and t = (t_0, …, t_N). By the monomial coset theorem (`ExponentialsAndTorusFibresOverEntireFunctions`, Theorem 2, Borel's theorem with rational coefficients) the Zariski closure of t over K = C(z) is a coset W = t·H, H a K-split subtorus of G_m^{N+1} (more precisely W = {τ : τ^m = t^m for m ∈ M_t} and H its stabiliser). Let χ_0 : H → G_m be the restriction of the 0-th coordinate and H′ the identity component of ker χ_0. Deform t by λ_ε = exp(εℓξ) with ξ ∈ Lie(H′)(C) (H is split and defined by integer exponent relations, so its Lie algebra is defined over Q) and ℓ ∈ C[z] vanishing to high order at Σ and at the poles of the coefficients of Φ: the 0-th coordinate is unchanged (ξ_0 = 0), so the coefficients of S are untouched, t·λ_ε ∈ W(M), and p_ε = Φ(t·λ_ε) is a witness of S with the same N-jets on Σ (as in the proof of Theorem 4(a) of `ExponentialsAndTorusFibresOverEntireFunctions`). Suppose every such deformation fixes x. Expanding x(ε) = Σ_ν C_ν e^{(ν·ε)ℓ} over ν in the character lattice of H′ as there, all C_ν with ν ≠ 0 vanish, so x = Φ_x takes a single value on every H′-orbit of W(F), F an algebraic closure of M. Hence Φ_x restricted to W factors through W → W/H′, and W/H′ is a torsor under H/H′, which χ_0 maps to G_m with finite kernel. So Φ_x|_W is algebraic over K(τ_0), and x = Φ_x(t) is algebraic over K(t_0) = C(z, e^z): contradiction. For E: if c ∉ Q, e^{cz} is not algebraic over C(z, e^z) (by the same coset theorem, the closure of (e^z, e^{cz}) over K is a coset of a torus of dimension 2 − rank M_t, and M_t = {m : e^{(m_1 + m_2 c)z} ∈ K} = 0, so (e^z, e^{cz}) are algebraically independent over K). A definition of E would, by the evaluation criterion of [ZS]/`SplitGroupActionsAndRigidEntireWitnesses` Corollary D, need the coordinate e^{cz} rigid at Σ = {0}, N = 0. ∎

**3.3 What stays open.** Whether E, or even P = {(n, e^{nz}) : n ∈ N}, is Diophantine over (A; z, e^z). P would give {(c, e^{cz}) : c ∈ Q} (u^q = e^{pz}, u(0) = 1). The obvious conditions (u a unit, u(0) = 1, (e^z − c) | (u − c^n) for finitely many constants c, with c^n Diophantine via Exp and Θ) constrain u = e^h only on finitely many discrete sets, and u·exp(∏_j (e^z − c_j)² g) satisfies them for every entire g; so a definition of P needs a witness outside the monomial class of Proposition 3.2, exactly as for E in the plain language.

## 4. Open questions

1. Is E, or P, Diophantine over (A; z, e^z)?
2. Is the pair {±2πi} Diophantine over (A; z, e^z) (equivalently, existentially definable in (C, +, ·, exp) up to the transfer of Lemma 1.1)? Z is; a generator of the kernel is not obviously.
3. One named exponential in two variables, {z_1, z_2, e^{z_2}}: Σ¹₁-complete?
4. Is Z Diophantine over the structure (C; 2πiZ) (field plus kernel predicate, no exponential)?

## 5. References

- M. Laczkovich, The removal of π from some undecidable problems involving elementary functions, Proc. Amer. Math. Soc. 131 (2003) 2235–2240 (existential definition of Z in C_exp; the formula as quoted in J. Kirby, A. Macintyre, A. Onshuus, The algebraic numbers definable in various exponential fields, arXiv 1101.4224, §2.2; we re-verify it in Proposition 1.2).
- J. Kirby, The rational field is not universally definable in pseudo-exponentiation, arXiv 1407.1068.
- H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791.
- É. Borel (1897), units; Davis, Putnam, Robinson, Matiyasevich (DPRM); S. C. Kleene (Σ¹₁-completeness of ill-founded computable trees).
- Repository packages: `ZeroSetCriterionForAnalyticCompleteness`, `HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete`, `ExponentialAndDoubleShiftRungsOverEntireFunctions`, `ExponentialsAndTorusFibresOverEntireFunctions`, `SplitGroupActionsAndRigidEntireWitnesses`.
