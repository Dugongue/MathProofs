# The dual-number cube over polynomial rings and fields

> **Status.** Informal written proofs, self-checked, for review. Nothing here is machine-checked.

Let T(x,y,z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x on vectors x = (n_x,b_x). For a commutative ring R and a label set Λ ⊂ R, **CUBE(R,Λ)** asks, given a finite tripartite 3-uniform hypergraph with a label in Λ on each triple, for vectors in R² at the vertices that give every triple its label. Over Z with labels 0,1 the problem is c.e.-complete (package DualNumberBinaryFeasibility, using Bhargava–Burungale, arXiv 2611.16130). Here the base changes.

## Results

**Theorem 1 (PROVED, unconditional).** There are a finite hypergraph H, with all labels fixed in Z[t] except one label ν ∈ {1,2,3,…}, and a c.e.-complete set K of positive integers, such that for **every field k of characteristic zero**

  H with label ν is solvable over k[t] ⟺ ν ∈ K.

In particular CUBE(C[t], Λ) is undecidable for a finite Λ ⊂ Z[t] together with the positive integers. Nothing beyond Matiyasevich's theorem is used. The contrast: Hilbert's tenth problem for the field C(t) is open ("the biggest open problems for function fields", Eisenträger, math/0610162), and Theorem 2 alone would only give that open problem as a lower bound.

**Theorem 2 (PROVED).** For every field k of characteristic ≠ 2, solvability over k(t) of polynomials with coefficients in Z[t] reduces in polynomial time to CUBE(k[t], {0,1,t,t²}). Hence CUBE(k[t], {0,1,t,t²}) is undecidable when k has odd characteristic and contains no algebraically closed subfield, for instance k = F_q with q odd. The arithmetic input is Daans, arXiv 2509.02290v2, Theorem 1.4 (F/K a function field, char K > 0, K without an algebraically closed subfield, t ∈ F transcendental: no algorithm for zeros in F of polynomials over Z[t]); for K finite it is due to Pheidas and Videla, and it refines Eisenträger–Shlapentokh.

**Theorem 3 (PROVED).** For every infinite field k, of any characteristic *including 2*, CUBE(k,{0,1}) is polynomial-time equivalent to the solvability in k of systems of polynomials over the prime ring (Z or F_p).

**Corollary 4 (the border).** "k is not algebraic over a finite field" is the exact condition for intrinsic Manin rays (package ManinMarkedRays). It is **not** the border for the cube, in either direction.

| base | algebraic over a finite field | not algebraic over a finite field |
|---|---|---|
| the field k | finite k: decidable. Some infinite computable k: undecidable (§4) | C, R, Q_p: decidable |
| the ring k[t] | F_q[t], q odd: undecidable | k of characteristic 0: undecidable, with one and the same instance for all k |

For k[t], nothing proved here separates any two fields. What is left open: odd characteristic with k containing the algebraic closure of F_p, where Theorem 2 gives hardness from the open problem H10(k(t)); and characteristic 2 (§5).

**Corollary 5 (curves).** Let X_ν be the affine scheme over the t-line whose points are the solutions of H with label ν. For complex algebraic curves:

* it is undecidable, given ν, whether X_ν → A¹_t has a polynomial section over C; equivalently whether the closure of X_ν in (P²)^V × P¹, V the vertex set, carries a rational curve that is a section over P¹_t and meets the boundary only over t = ∞;
* for each bound on the degree this is decidable, so the least degree of such a curve is not bounded by any computable function of ν ∈ K;
* for the same question over all instances with labels in Z[t], allowing the curve to meet the boundary anywhere gives H10(C(t)) with coefficients in Z[t], open (Theorem 3 with k = C(t), with the extra label t).

So the unknown problem about curves with arbitrary poles becomes undecidable once the poles are confined to one fibre, already for the one equation shape T = label.

## 1. Common preliminaries over a domain R

*Frame.* Write e = (1,0), h = (0,1). Two unknown frame vertices in each part, with the eight labels T(e/h, e/h, e/h), may be normalised to e,h: in part i, testing the two frame columns against (h,e) and (e,e) gives an identity matrix factoring through the 2×2 frame matrix P_i, so det P_i is a unit, and T is invariant under (P_1,P_2,P_3). This is the argument of the integral case and uses no property of Z.

*Registers.* R(s) = (s,1) is imposed by T(R(s),e,e) = 1. Then
 (G1) T(R(s),R(t),e) = s + t;
 (G2) T(R(s),R(t),h) = st;
 (G3) T(R(s),R(t),R(w)) = st + sw + tw.
From (G1) with label c: constants R(c), negation, s ↦ s + c, and copies between or within parts (two negations). So each test can use fresh copies in the parts required. If s,t,w ≠ 0, then
 (L) T(R(s),R(t),R(−w)) = 0 ⟺ 1/s + 1/t = 1/w.
For σ ∈ R,
 (S_σ) T(R(σ+n),R(σ−n),R(w)) = σ² ⟺ 2σw = n².

*Two tests with a free vertex F = (a,b).*
 (J) T(F,R(m),e) = 1 and T(F,R(m),R(z)) = ℓ is solvable for F iff z ≡ ℓ − m mod m². Indeed a = 1 − bm, and the second value is z(a+bm) + am = z + m − bm².
 (C) T(R(s),R(r),F) = 1 is solvable iff (s+r, sr) = R, that is, iff (s,r) = R: a maximal ideal contains s+r and sr exactly when it contains s and r.

## 2. Proof of Theorem 1

k has characteristic 0, R = k[t], d = t² − 4.

**Pell.** Impose on registers X,V,w₁,w₂: 2w₁ = X² (S_1), 2d·w₂ = V² (S_d), w₁ − w₂ = 2 (G1). *This holds for suitable V,w₁,w₂ iff X = ±L_n for some n ≥ 0*, where L_n(z+1/z) = z^n + z^{−n}.

Since d is squarefree, V = dY, and the conditions read X² − dY² = 4. Embed R in k[z,1/z] by t = z + 1/z; then d = (z − 1/z)². Put α = (X + (z−1/z)Y)/2. The involution z ↦ 1/z takes α to ᾱ = (X − (z−1/z)Y)/2, and αᾱ = 1. Units of k[z,1/z] are cz^n, so α = cz^n, c² = 1, and X = α + ᾱ = ±(z^n + z^{−n}). Conversely L_n² − dY² = 4 with Y = (z^n−z^{−n})/(z−1/z) ∈ R.

**The jet.** L_0 = 2, L_1 = t, L_{n+1} = tL_n − L_{n−1}. By induction L_n(2) = 2, and the derivatives at 2 satisfy a_{n+1} = 2a_n − a_{n−1} + 2, a_0 = 0, a_1 = 1, so a_n = n²:
  L_n ≡ 2 + n²(t−2) mod (t−2)².

**Reading n² as a constant.** Add a vertex Δ with T(Δ,e,e) = 0, so Δ = (δ,0), and registers γ,m with T(Δ,R(γ),h) = δγ = 1 and T(Δ,R(m),h) = δm = t − 2. Then γ ∈ k^× and m = γ(t−2), and every γ ∈ k^× occurs. Apply (J) with z = −X, ℓ = −2: it says X ≡ 2 + m mod m², that is X ≡ 2 + γ(t−2) mod (t−2)². The value X(2) = 2 rejects X = −L_n, as −2 ≠ 2. Comparing derivatives gives γ = n², and γ ≠ 0 gives n ≥ 1. Conversely each n ≥ 1 gives a solution. So R(γ) is exactly constrained to γ ∈ {n² : n ≥ 1}, a set of constants independent of k.

**Arithmetic on constants.** Restrict further registers to units by giving each c a partner c′ with cc′ = 1 (G2); units of R are k^×. For units, a + b = c is (L) on the partners: 1/a′ + 1/b′ = 1/c′. And ab = c follows from 2w_x = x² (S_1) for x = a, b, a+b together with w_{a+b} = w_a + w_b + c. All these relations hold exactly, for any unit assignment; they have the required unit witnesses whenever a,b are positive integers.

**The equation.** Every integer is p² − q² + r² with p,q,r ≥ 1: choose r ∈ {1,2,3,4} making x − r² odd with |x − r²| ≠ 1 (within the pair {1,3} or {2,4} of the right parity the two values x − r² differ by at least 8, so they are not both ±1), and an odd integer j with |j| ≥ 3 is a difference of the squares of two consecutive positive integers, up to order. So let P(ν,x_1,…,x_r) ∈ Z[ν,x] be a polynomial such that {ν ≥ 1 : P(ν,·) has an integer zero} is c.e.-complete. Substitute x_i = γ_{i1} − γ_{i2} + γ_{i3} with γ_{ij} constrained to positive squares, expand, move negative terms across and add 1 to both sides. Both sides are evaluated by additions and multiplications of positive integers; equate the outputs. The input ν enters by the single label in T(R(s),R(0),e) = ν.

*Soundness:* in any solution over k[t] the γ_{ij} are squares of positive integers, and all later registers are the exact values of the circuit, so P(ν,x) = 0 for integers x. *Completeness:* an integer zero gives squares γ_{ij} and positive integer wires, all units of R, and all witnesses exist. Neither direction depends on k. ∎

*Membership.* For k = C, degree by degree solvability is decidable and, by the Nullstellensatz, insensitive to passing from Q̄ to C; so CUBE(C[t],Λ) is c.e. for Λ ⊂ Z[t]. The same holds for any k in which solvability of polynomial systems over Z is c.e., for instance R, Q_p and every computable field. For Corollary 5, a polynomial section is precisely a solution over C[t], and solutions with poles anywhere are solutions over C(t).

**What is new.** Undecidability of Diophantine equations over k[t] in characteristic 0 is Denef (1978); the Pell equation and the idea of reading an integer at a point are his. New is that the single trilinear form T, with no addition or multiplication of general polynomials available from §1, already suffices. The reading of Corollary 5 for *arbitrary* equations follows from Denef directly. The earlier package OneValuePairingExtensions covers bilinear forms of rank ≥ 3 over k[t]; it does not treat this cube.

## 3. Proof of Theorem 2

R = k[t], F = k(t), char k ≠ 2.

**Nonzero guard.** For a register n impose, with fresh x,w,
  w = x(x−1), (x,t) = R, (x−1,t−1) = R, n² | w − n.
The first is T(R(x),R(1−x),R(w)) = 0; the next two are (C); the last is (J) with m = n, z = −w, ℓ = 0, which says w ≡ n mod n². *Satisfiable iff n ≠ 0.* If n = 0 then w = 0, x ∈ {0,1}, and one coprimality fails. If n ≠ 0, choose x by the Chinese remainder theorem: modulo the t-part of n² take x ≡ 1+n if t | n, and x ≡ 1 mod t otherwise; modulo all the rest of n² take x ≡ −n; if t−1 ∤ n add x ≡ 0 mod t−1. Then x(x−1) ≡ n mod n², x ≡ 1 mod t, and x − 1 ≡ −1 mod t−1.

**Homogeneous arithmetic.** A guarded n carries 1/n. Addition is (L); 2w = n² is (S_1). Take one guarded register n₀ and guarded u, u_t with 2u = n₀² (S_1) and 2t·u_t = n₀² (S_t, label t²). So u_t = u/t. A guarded register n decodes as u/n; then u decodes as 1 and u_t as t. Addition of decoded values is (L). The product relation xy = z is
  (x+y)² + z² + 1 = (z+1)² + x² + y²,  (∗)
each square being 2w = n² and the sums being (L) on the w's. Soundness is immediate: every solution decodes to an F-solution.

**Avoiding zero.** No decoded value may be 0, and positivity is not available, so mask. Represent a value v ∈ F by two wires M = v + y and y, with a fresh y for each value. Constants 1,t enter by M = 1 + y or M = t + y; changing a mask is M + y′ = M′ + y; testing v = 0 is M = y (a copy). Then
 v₁ + v₂ = v₃: (M₁ + M₂) + y₃ = M₃ + (y₁ + y₂);
 v₁v₂ = v₃: (M₁M₂ + y₃) + y₁y₂ = (M₃ + M₁y₂) + y₁M₂,
with four product gates (∗), always on inputs with independent masks (copy to a fresh mask before squaring a value). For fixed v's, every wire, partial sum and entry of a gate (∗) is a nonzero polynomial in the masks: for (∗) with x = v+y, x̃ = ṽ+ỹ the entries are x+x̃, xx̃+1, their squares, and the partial sums (x+x̃)²+x²x̃², the same plus 1, and (xx̃+1)²+x². As F is infinite, masks can be chosen in F making all of these nonzero.

**Lifting.** Given such a solution, list the decoded values q of all ordinary wires, and the values r of all squares and sums of squares. Let n₀ be a nonzero polynomial divisible by t and by the numerators of all q and r, and put D = n₀²/2. Use registers D/q for ordinary wires and D²/(2r) for the second list. They are nonzero polynomials, u = D, u_t = D/t; (L) holds on each list and (S_1) takes D/q to D²/(2q²). Guards are satisfiable. ∎

## 4. Proof of Theorem 3 and Corollary 4

A cube instance over k is a polynomial system. Conversely let k be infinite. Use registers with partners ss′ = 1 (G2). Thus nonzero elements, inversion, and by (L) addition of nonzero elements with nonzero sum, are available. *Char k ≠ 2:* 2w = s² is (S_1), so products come from (∗). *Every characteristic:* for a,b ≠ 0, ab ≠ 1, Hua's identity gives
  a²b = a − ( a^{−1} + (b^{−1} − a)^{−1} )^{−1},
all whose intermediate values are nonzero: b^{−1}−a = (1−ab)/b, the bracket is 1/(a(1−ab)), its inverse is a − a²b. Subtraction is addition read backwards. *Char k = 2:* for x,y,z ≠ 0 with xy ≠ 1, x ≠ 1, impose "z²·y^{−1} = x²·y" by two uses of Hua's identity, with (a,b) = (z,y^{−1}) and (x,y). This says z² = x²y², and Frobenius is injective, so z = xy; the nondegeneracy for (z,y^{−1}) is zy^{−1} = x ≠ 1. Masking as in §3 makes all the required quantities nonzero and all the excluded coincidences fail, since k is infinite. (The order of summation in the masked product was chosen so that no partial sum vanishes identically in characteristic 2.) ∎

*Corollary 4.* C, R, Q_p have decidable theories, so their cube problems with labels 0,1 are decidable although these fields are not algebraic over a finite field. In the other direction let S be a c.e. undecidable set of primes and k = the union of the fields F_{p^m} with m a product of distinct members of S. This k is infinite, computable and algebraic over F_p. For a prime ℓ, an irreducible polynomial of degree ℓ over F_p has a root in k iff ℓ ∈ S. By Theorem 3, CUBE(k,{0,1}) is undecidable. This is exactly the only obstruction: for infinite k algebraic over F_p the problem is decidable relative to N_k = {m : F_{p^m} ⊂ k}. Indeed an F_p-irreducible variety W has geometric components conjugate over some computable F_{p^m}. If m ∈ N_k, such a component is geometrically integral over k and has a k-point because infinite algebraic extensions of finite fields are pseudo-algebraically closed. If m ∉ N_k, every k-point of W lies on at least two conjugate components, hence in a proper closed F_p-subvariety; recurse on its components. The entries for k[t] are Theorems 1 and 2.

**Why the two borders differ.** The ray obstruction over an algebraic extension of F_q is that Frobenius fixes all the finite data and only finitely many points. A yes/no feasibility question has no marked points to be fixed, so that argument gives nothing, and over F_q[t] undecidability begins at the smallest possible constant field.

## 5. Characteristic two over k[t]

Theorem 2 cannot be repeated. The gate w = cn² fails, and so does (∗). The arithmetic input does not fail (Videla; Eisenträger; Daans), and by Theorem 3 neither does the cube over *fields*. The obstruction is in the gates (L) and (G1):

**Proposition 6 (PROVED).** Let F have characteristic 2, n an indeterminate. Let 𝒫 ⊂ F(n) be the smallest set containing n, closed under p ↦ p + c for c ∈ F, and under (p,q) ↦ pq/(p+q), p ≠ q. Then dp/dn = 1 for every p ∈ 𝒫. In particular no cn^j with j ≥ 2 and no cn with c ≠ 1 lies in 𝒫.

*Proof.* If p′ = q′ = 1 then (p+q)′ = 0, so (pq/(p+q))′ = (q+p)/(p+q) = 1. ∎

So neither a homogeneous square, nor any homogeneous power, nor even multiplication of a register by t, can be composed functionally from reciprocal addition and translation. A reduction in characteristic 2 must use the integral tests (J), (C) as more than guards. The proposition limits this method of construction. It does not show CUBE(F_2[t],Λ) decidable, which is **open** here.

## 6. Evaluation fibres of the ray observer

In ManinMarkedRays the minimum-degree evaluation fibre is ∏_e S_e × ∏_v M̄_{0,q_v}. Two observations limit its use for cube gates.

* M̄_{0,q} always has rational points over the (infinite) base fields, so these factors impose no condition. All arithmetic lies in the S_e. Choosing an S_e without a rational point as in the hypothesis and letting it encode an instance is just rational-point solvability on S_e, and the existing packages on universal R-equivalence already do this over number fields. **KILLED as a new result.**
* Over an algebraically closed k, any fixed-degree stable-map or evaluation-fibre question is nonemptiness of a finite-type scheme, hence decidable. So over C a cube can only be realised by curves of *unbounded degree*. Corollary 5 is such a realisation. It differs from the repository's rational-curve statements in using C rather than a number field, no Bhargava–Burungale input, and unbounded degree with poles in one fibre; but its target is an affine family and not a smooth projective variety.

## ESTABLISHED
* Theorem 1: the cube over k[t] is undecidable for every characteristic-0 field k, unconditionally, by one hypergraph with one varying label and the same answer for all k.
* Theorem 2: H10(k(t)) reduces to the cube over k[t], char ≠ 2; undecidable for F_q[t], q odd.
* Theorem 3: over an infinite field, in every characteristic, the cube is the polynomial solvability problem of the field.
* Corollary 4: "not algebraic over a finite field" is not the cube's border in either direction.
* Corollary 5; Proposition 6.

## KILLED
* The proposed coincidence of the two borders.
* Product evaluation fibres as a source of cube gates (reformulation only); any fixed-degree version over an algebraically closed field (decidable).
* Squares, powers or scaling in characteristic 2 from reciprocal addition and translation.

## SURVIVES (open)
* CUBE(k[t]) in characteristic 2, beginning with F_2[t].
* CUBE(k[t]) for k ⊇ closure of F_p, p odd. The Pell part of §2 works, but the jet reads n² only modulo p.
* Whether the curves of Corollary 5 can be placed in a smooth projective target with a marked-point condition alone replacing the pole condition.

## NEXT
Characteristic 2 is the sharpest question: either a gate n ↦ tn from the integral tests, or a decision procedure for F_2[t].

## Weakest steps
* Theorem 2 in odd characteristic rests on the cited theorem of Daans, whose statement (not proof) was read. "Undecidable" is claimed, not many-one completeness, for that reason.
* Novelty: the repository index was searched for polynomial-ring and Denef entries, plus two web searches on H10 over function fields; the literature on restricted multilinear systems over C[t] was not searched systematically.
* That H10(C(t)) is open is read in a 2006 survey; a 2025 paper (Daans) does not report a change.
* In Theorem 1 the label ν is unbounded; replacing it by a ν-dependent hypergraph with bounded labels is routine (unit shifts) but changes "one fixed hypergraph".
