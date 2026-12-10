# Residue groups and existential undecidability of differential fields: proofs

Status: informal, not independently audited.

## 0. Setting

A differential field (F, ∂) has characteristic 0 unless stated otherwise. It is read in the language {+, −, ×, 0, 1, ∂}. pe means positive-existential. Parameters are named explicitly when they are used. The **field of constants** C_F = {x : ∂x = 0} is a subfield, and it is pe-definable.

A **coordinate** is an element s ∈ F with ∂s = 1. Any two coordinates differ by a constant.

**Definition.** The residue group of (F, ∂) at a coordinate s is

 Res(F, s) := {n ∈ C_F : ∃y ∃w (yw = 1 ∧ s·∂y = n·y)}.

So n ∈ Res(F, s) iff the logarithmic differential equation ∂y/y = n/s has a solution in F^×. The **global residue set** is Res(F) := ⋃_c Res(F, s + c), with c ranging over C_F. It is pe-definable without parameters, by also quantifying over s with ∂s = 1.

**Lemma 0.1.** Res(F, s) is an additive subgroup of C_F that contains Z.

*Proof.* Note s ≠ 0, because ∂s = 1. The element y = 1 gives n = 0. If s∂yᵢ = nᵢyᵢ for i = 1, 2, then s∂(y₁y₂) = (n₁ + n₂)y₁y₂ by the Leibniz rule, and s∂(y₁⁻¹) = −n₁y₁⁻¹. Finally s∂(s^m) = m·s^m for every m ∈ Z. ∎

## 1. The two theorems

**Theorem A (transmission from the constants).** Th_∃+(C_F) ≤_m Th_∃+(F, ∂). In particular, Th_∃+(F, ∂) is Σ⁰₁-hard if C_F = Q (Bhargava–Burungale, 2611.16130: Z is Diophantine in Q). It is undecidable if C_F is a rational function field over a finite field (Pheidas, Invent. Math. 1991, for odd characteristic; Videla for characteristic 2).

*Proof.* C_F is a pe-definable subfield with the induced operations. Apply Theorem 1(a) of ExistentialTransmissionTheorem. ∎

**Theorem B (creation by residues).** Suppose Res(F, s), or Res(F), is a subring R₀ of C_F. Then R₀ is pe-interpreted in (F, ∂), with the parameter s, or without parameters in the case of Res(F). Hence H10(R₀) ≤_m Th_∃+(F, ∂, s). In particular:
- if R₀ = Z, then Th_∃+ is Σ⁰₁-hard (MRDP);
- if R₀ = Z[1/S] with S a finite set of primes, then Th_∃+ is undecidable (Koymans–Pagano, 2412.01768);
- if R₀ = Q, then Th_∃+ is Σ⁰₁-hard (Bhargava–Burungale).

*Proof.* R₀ is a pe-definable subset of F, closed under the field operations of F, so it is pe-interpreted with the induced ring structure. Apply Lemma 0.1 of ExistentialTransmissionTheorem. ∎

In the language of ExistentialTransmissionTheorem: the additive group of constants provides Key 1, and integrality of residues provides the read-out (Key 2) directly as the ring Z.

## 2. Computations of residue groups

**Proposition 2.1 (rational functions).** Let K be a field of characteristic 0 and F = K(t) with ∂ = d/dt. Then C_F = K and Res(F, t + c) = Z for every c ∈ K. Hence Res(F) = Z, and Th_∃+(K(t), ∂) is Σ⁰₁-hard **without parameters**, for every field K of characteristic 0.

*Proof.* Constants: a rational function with zero derivative is constant in characteristic 0. Let y ∈ K(t)^×. Over K̄ we have the partial-fraction identity y′/y = Σ_a ord_a(y)/(t − a), a finite sum over the zeros and poles a ∈ K̄. If (t + c)y′ = ny, then y′/y = n/(t + c). Comparing residues at t = −c gives n = ord_{−c}(y) ∈ Z. Conversely, y = (t + c)ⁿ works for n ∈ Z. The coordinates of F are exactly t + c with c ∈ K. ∎

**Proposition 2.2 (Laurent series).** Let F = K((t)) with ∂ = d/dt. Then Res(F, t) = Z, so Th_∃+(K((t)), ∂, t) is Σ⁰₁-hard. Here the parameter t matters: for c ≠ 0 we have Res(F, t + c) = K, because (1 + t/c)ⁿ is a power series for every n ∈ K.

*Proof.* Let y = Σ_{m ≥ m₀} a_m t^m. Then t·y′ = Σ m·a_m t^m. The equation t·y′ = ny gives (m − n)a_m = 0 for all m. Since y ≠ 0, some a_m ≠ 0, so n = m ∈ Z. Conversely, y = tⁿ. ∎

*Contrast.* For formal **power** series in one variable, solvability of systems of algebraic differential equations is decidable (Denef–Lipshitz, Math. Ann. 267, 1984, as recalled in Denef–Lipshitz, J. Symb. Logic 54, 1989). Passing from K[[t]] to K((t)) allows unbounded pole orders. That is exactly what puts the integers back as orders of t.

**Proposition 2.3 (Puiseux series and algebraic functions).** Let K be a field of characteristic 0.
(a) Let F = ⋃_m K((t^{1/m})) with ∂t^q = q·t^{q−1}. Then Res(F, t) = Q.
(b) Let F = K(t)^alg with the unique extension of d/dt. Then C_F = K^alg and Res(F, t + c) = Q for every constant c. So Res(F) = Q.
Hence Th_∃+(F, ∂) is Σ⁰₁-hard in both cases. In case (b) no parameter is needed, and the underlying field is algebraically closed, so its theory without ∂ is decidable (ACF₀). In case (b) the derivation alone creates the undecidability.

*Proof.* (a) The argument of 2.2 applied to exponents in (1/m)Z gives n = q ∈ Q. Conversely, tⁿ ∈ F for n ∈ Q.
(b) Constants of an algebraic extension are algebraic over the base constants, so C_F = K^alg. Coordinates are t + c with c ∈ K^alg. Put u = t + c. By Newton–Puiseux (characteristic 0), F embeds into ⋃_m K^alg((u^{1/m})) compatibly with d/du = d/dt. So (a) gives Res ⊆ Q. Conversely, u^{p/q} is algebraic over K(t). The Σ⁰₁-hardness comes from Theorem B with R₀ = Q. ∎

**Proposition 2.4 (meromorphic functions).** Let U ⊆ C be a connected open set, a ∈ U, and F = M(U) with ∂ = d/dz. Then C_F = C and Res(F, z − a) = Z. Hence Th_∃+(M(U), ∂, z − a) is Σ⁰₁-hard. For U = C every coordinate z + c has −c ∈ U, so Res(M(C)) = Z. Therefore Th_∃+(M(C), +, ×, d/dz) is Σ⁰₁-hard without parameters. The same holds for germs at 0 of meromorphic functions, that is for C{t}[1/t] with the parameter t.

*Proof.* Constants: U is connected. Let y ≢ 0 satisfy (z − a)y′ = ny. Near a, write y = (z − a)^m h with h holomorphic and h(a) ≠ 0. Then (z − a)y′/y = m + (z − a)h′/h. Evaluating at z = a gives n = m ∈ Z. Conversely, (z − a)ⁿ ∈ M(U) for n ∈ Z. ∎

Rubel asked whether H10 is decidable for M(C) in the language {+, ×, z}. That question is open. Proposition 2.4 shows that adding d/dz settles the differential version negatively.

**Proposition 2.5 (positive characteristic).** For F = F_p(t) with d/dt, the constants are F_p(t^p) ≅ F_p(u). So Th_∃+(F_p(t), d/dt) is undecidable by Theorem A and Pheidas–Videla. Here the residue mechanism is unavailable, because n·y = s·∂y only sees n modulo p.

## 3. Where residues give nothing

**Proposition 3.1 (large residue groups).**
(a) Differentially closed fields: Res(F, s) = C_F for every coordinate s, since ∂y = (n/s)y always has a solution in F^×. DCF₀ is decidable (quantifier elimination: Blum, Robinson).
(b) The differential field T of transseries, with s = x: x^r = e^{r·log x} ∈ T for every r ∈ R = C_T, so Res = R. The model theory of T is tame (Aschenbrenner–van den Dries–van der Hoeven, 1509.02588). We rely on their published summary for model completeness and the effective axiomatisation, and did not re-check them.
(c) Liouville-closed H-fields: Res = C_F, by Liouville closure.
(d) Rings of real-analytic or smooth functions on an interval I, with d/dx. Units have no zeros. If a ∈ I, then (x − a)y′ = ny with y a unit forces n = 0 (evaluate at a). If a ∉ I, every (x − a)^r is a unit. So the residue group is {0} or R and carries no integer structure. Nevertheless the global existence problem on [0, 1] is undecidable (Jaśkowski; Adler; recalled in Denef–Lipshitz 1989). That proof uses periodic solutions. So Theorem B is sufficient for creation but not necessary.

In (a)–(c) the residue group is the whole field of constants, and the residue relation adds nothing beyond the constants. These are exactly the classical decidable differential fields.

**Proposition 3.2 (difference fields: multiplicative residues).** Let K have characteristic 0, q ∈ K^× not a root of unity, and σ_q the automorphism of K(t) with t ↦ qt. Define Res_σ := {n : ∃y ∈ K(t)^×, σ_q y = n·y}. Then the σ-constants are K, and Res_σ = q^Z. Hence (K(t), σ_q) pe-interprets (K, +, ×, q^Z), and Th_∃+(K, +, ×, q^Z) ≤_m Th_∃+(K(t), σ_q).

*Proof.* Let σ_q y = ny with n ∈ K^×. The divisors of y(qt) and y(t) on K̄^× then agree. The divisor of y(qt) is the divisor of y translated by q⁻¹. A finite multiset of points of K̄^× invariant under multiplication by q⁻¹ is empty, since every orbit is infinite. So y = c·t^m and n = q^m. With n = 1 this also computes the σ-constants. ∎

For K = Q this gives Σ⁰₁-hardness, through Theorem A for difference fields: the σ-constants are Q. For K = R the induced structure (R, +, ×, q^Z) is decidable: van den Dries (Manuscripta Math. 1985) for q = 2, and the method is general. So the multiplicative residue group q^Z is a rank-1 multiplicative read-out without additive coupling. This is the rank-1 regime of ExistentialTransmissionTheorem, Proposition 3.1, in multiplicative form. We do not know whether Th_∃+(R(t), σ_q) or Th_∃+(C(t), σ_q) is decidable. The shift t ↦ t + 1 has Res_σ = {1} and gives nothing.

## 4. Summary of the mechanism

Integrality of residues of logarithmic derivatives (monodromy integrality) is the differential form of the second key. When the residue group is a ring in which Z is Diophantine (Z, Z[1/S], Q), existential undecidability is created regardless of the field of constants. When the residue group is the whole constant field, the residue relation gives nothing new. Every classical decidable differential field (DCF₀, transseries, Liouville-closed H-fields) falls in this second case.
