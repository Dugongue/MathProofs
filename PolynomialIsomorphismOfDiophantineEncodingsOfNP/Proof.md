# Polynomial-time isomorphism of Diophantine encodings of NP: proofs

Status: written proof, not independently audited.

Myhill's theorem makes every Σ₁-complete Diophantine problem computably isomorphic to the halting set, and the package ResourceBoundedIsomorphismOfDiophantineProblems pushed that collapse down to first-order isomorphisms for the natural encodings of Hilbert's tenth problem. This note does the polynomial-time analogue one level down, where NP = D (Yu, hexagon 2612.00279; short proof in ShortProofNPEqualsD) plays the role of the DPRM theorem and the Berman–Hartmanis conjecture plays the role of Myhill's theorem.

Short answer.

1. Every NP set is, literally and with the identity encoding, the set of positive values of one fixed integer polynomial. So "all NP-complete Diophantine sets are p-isomorphic" is exactly the Berman–Hartmanis conjecture, no weaker and no stronger (Theorem 2). An unconditional proof would give P ≠ NP.
2. The structured encodings — systems with a height bound, fixed polynomials whose value set was built from a padded SAT, and fixed-shape definite quadratics — are p-isomorphic to SAT unconditionally (Theorems 3, 4, 5). The first two are even first-order isomorphic. For the definite quadratics the padding comes from unimodular changes of variables, which every Diophantine encoding with at least two unknowns carries for free.
3. Two invariants block isomorphism. (a) Density: an encoding with unary coefficients at fixed shape is sparse, so it is NP-complete if and only if P = NP (Theorem 6). At the c.e. level the same encoding was still computably isomorphic to the halting set; at the NP level it drops out of the complete degree altogether unless P = NP. (b) The census sequence under length-determined bijections (Theorem 7), exactly as at the c.e. level.

## 0. Conventions

Alphabet {0,1}. Malformed strings are no-instances. For a string w put ν(w) = val(1w) ≥ 1, the integer with binary digits 1w. The map w ↦ ν(w) is a bijection from {0,1}* onto the positive integers, computable and invertible by first-order (Dlogtime-uniform AC⁰) projections. We call it the *1w numeral*.

Integers in instances (coefficients, constants) are written in signed binary as in the earlier package. A *system* is a finite list of integer polynomials, each a list of (coefficient, exponent vector) pairs.

Reductions: p-m (polynomial-time many-one), FO (first-order, i.e. Dlogtime-uniform AC⁰, with the variable output length convention of Agrawal), projections. A set is FO-complete for NP if it is in NP and every NP set reduces to it by FO reductions.

Cited facts.

- (BH) Berman–Hartmanis 1977. If A ≤ B and B ≤ A by one-one, length-increasing, polynomial-time computable and polynomial-time invertible reductions, then A and B are p-isomorphic. A set A is *paddable* if there is a polynomial-time, polynomial-time invertible, one-one S(x, y) with S(x, y) ∈ A ⟺ x ∈ A; if A is paddable and B ≤_m^p A, then B reduces to A by a one-one length-increasing p-invertible reduction (namely x ↦ S(f(x), x)). SAT is paddable.
- (Ag) M. Agrawal, The isomorphism conjecture for constant depth reductions, J. Comput. System Sci. 77 (2011), Thm 7.1 (journal version of the 2001 conference papers; P-uniform and non-uniform forms by Agrawal–Allender–Rudich 1998, Agrawal–Allender–Impagliazzo–Pitassi–Rudich 2001). For a class closed under TC⁰ reductions (NP is), all sets complete under Dlogtime-uniform AC⁰ reductions are isomorphic under Dlogtime-uniform AC⁰ isomorphisms.
- (FO-SAT) SAT (CNF formulas in a standard encoding) is NP-complete under first-order projections (Dahlhaus 1984; see Immerman, Descriptive Complexity, 1999).
- (Ma) Mahaney 1982: if a sparse set is NP-hard under p-m reductions, then P = NP. Berman 1978: the same for tally sets.
- (MA) Manders–Adleman, J. Comput. System Sci. 16 (1978): {(α, β, γ) ∈ N³ : ∃x₁, x₂ ∈ N, αx₁² + βx₂ = γ} is NP-complete under deterministic polynomial-time reductions.
- (Gauss) Every natural number is a sum of three triangular numbers T(u) = u(u+1)/2, u ∈ N. For u ∈ Z, T(u) = T(−u−1), so {T(u) : u ∈ Z} is the set of triangular numbers.
- (MRDP) Every c.e. set W ⊆ N has the form {a ∈ N : ∃y ∈ Z^ν U(a, y) = 0}. (NP = D) If W ∈ NP, U can be chosen so that every a ∈ W has such a y of bit length polynomial in the length of a (Yu; ShortProofNPEqualsD gives about n⁸ bits; soundness over all of Z is part of the informal proof there, not of its Lean formalisation).

## 1. Value sets of fixed polynomials

For R ∈ Z[z₁, …, z_m] put VAL_R := {w ∈ {0,1}* : ν(w) ∈ R(Z^m)}, the positive values of R read through the 1w numeral.

**Lemma 1 (Putnam form, with short witnesses).** For every set A ∈ NP there is R ∈ Z[z₁..z_m] with VAL_R = A. Moreover R can be chosen so that every w ∈ A has a preimage z with R(z) = ν(w) of bit length polynomial in |w|.

*Proof.* W := {0} ∪ {ν(w) : w ∈ A} is in NP (decoding ν is a projection; 0 is a fixed extra point). Take U for W from (MRDP), with short witnesses by (NP = D). Put t = t₁² + t₂² + t₃² + t₄² and Q(t₁..t₄, y) := (t + 1)(1 − U(t, y)²) − 1. If U(t, y) = 0 then Q = t; otherwise U² ≥ 1 and Q ≤ −1. So the positive values of Q are exactly the positive elements of W (every c ≥ 0 is a sum of four squares, Lagrange). Hence VAL_Q = A. For w ∈ A take t_i with Σt_i² = ν(w) (each t_i ≤ ν(w)^{1/2}, so of length ≤ |w| + 1) and y a short solution of U(ν(w), y) = 0. ∎

The construction is the one in Lemma 1.1 of ResourceBoundedIsomorphismOfDiophantineProblems, now used for a set in NP and with short witnesses. The complexity of VAL_R does not depend on the witness bound at all; the bound matters only for the representation to lie in D.

**Theorem 2 (BH for Diophantine value sets is BH).** The following are equivalent.
(i) Every NP-complete set is p-isomorphic to SAT (the Berman–Hartmanis conjecture).
(ii) For every polynomial R, if VAL_R is NP-complete then VAL_R is p-isomorphic to SAT.
(iii) The same as (ii) restricted to R whose value representation has polynomial-height witnesses.

*Proof.* (i) ⇒ (ii) because each VAL_R is a set; (ii) ⇒ (iii) because (iii) is a restriction of (ii). (iii) ⇒ (i): let A be NP-complete. By Lemma 1 there is R with VAL_R = A as sets of strings, with short witnesses. By (iii), A is p-isomorphic to SAT. ∎

**Consequences.** (a) The Berman–Hartmanis conjecture implies P ≠ NP: if P = NP, then every nonempty finite set other than {0,1}* is NP-complete, and a finite set is not in bijection with the infinite set SAT. So an unconditional proof that all NP-complete Diophantine value sets are p-isomorphic would prove P ≠ NP. (b) Kurtz–Mahaney–Royer (1989) showed that the conjecture fails relative to a random oracle; any proof of (ii) has to be non-relativizing in the corresponding sense. (c) No property of NP sets is lost or gained by passing to value sets of polynomials: the Diophantine encoding is the identity on sets.

## 2. Encodings that are isomorphic unconditionally

**Theorem 3 (bounded systems).** BSYS := {(P₁, …, P_k; 1^t) : the system P₁ = … = P_k = 0 has a solution in {0, …, 2^t − 1}^m}, coefficients in signed binary, and its single-equation version BEQ (one polynomial) are FO-complete for NP, hence FO-isomorphic (in particular p-isomorphic) to SAT.

*Proof.* Both are in NP (guess the solution, evaluate). For hardness take a CNF φ over x₁..x_m. Output the system x_i² − x_i = 0 (i ≤ m) and, for each clause ℓ₁ ∨ … ∨ ℓ_r, the equation ∏_j (1 − ℓ_j) = 0 with ℓ_j = x_i or 1 − x_i; and t = 1. Each clause equation is an expansion of a product of at most r linear factors whose signs are the clause's literal signs; for 3-CNF every coefficient is ±1 or 0 and is a fixed function of the three sign bits, at a position first-order definable from the clause index. So the map is an NC⁰ projection-like FO reduction, and composing with (FO-SAT) gives FO-completeness. For BEQ square-sum the system: the cross terms are products of two clause polynomials, each coefficient a sum of boundedly many products of sign bits, still FO. Apply (Ag). ∎

**Theorem 4 (a fixed polynomial).** There is a fixed polynomial R with polynomial-height witnesses such that VAL_R is FO-isomorphic to SAT.

*Proof.* By Lemma 1 choose R with VAL_R = SAT (as sets of strings). By (FO-SAT), VAL_R is FO-complete, and (Ag) gives an FO-isomorphism with SAT. (Here the isomorphism is trivial, the identity; the point is the next sentence.) More usefully, for every FO-complete set A, the polynomial R_A of Lemma 1 has VAL_{R_A} = A FO-isomorphic to SAT, and the reduction from SAT to VAL_{R_A} can be taken to be the composite of an FO reduction with the 1w numeral, which places the instance into the constant term of the fixed polynomial by a projection. ∎

The content of Theorem 4 against Theorem 2: a fixed polynomial in which only the constant term varies is already a complete problem under the weakest reductions, and the parameter enters through a projection; what cannot be proved is that *every* such R with an NP-complete value set behaves this way.

**Theorem 5 (definite quadratics in four unknowns).** Let DEF_ν be the set of integer polynomials P of total degree ≤ 2 in ν unknowns whose quadratic part is positive definite and which have a zero in Z^ν. Then DEF_ν ∈ NP for every ν, DEF₄ is NP-complete, and DEF_ν is p-isomorphic to SAT for every ν ≥ 4.

*Proof.* *Membership.* Write P(z) = zᵀAz + b·z + c with 2A an integer positive definite matrix (definiteness is decidable in polynomial time by leading minors). If P(z) = 0 then λ_min|z|² ≤ |b||z| + |c|, so |z| ≤ (|b| + |c|^{1/2})/λ_min + 1 (if |z| ≥ 1). Since 2A is integral and positive definite, λ_min(2A) ≥ det(2A)/λ_max(2A)^{ν−1} ≥ (ν‖2A‖_∞)^{−(ν−1)}. So every zero has bit length polynomial in the input; guess and check.

*Hardness.* For (α, β, γ) with α, β ≥ 1 put
  P_{α,β,γ}(x, u₁, u₂, u₃) := 2αx² + β Σ_{i=1}^{3} (u_i² + u_i) − 2γ.
Its quadratic part 2αx² + βΣu_i² is positive definite. Since u² + u = 2T(u), P = 0 ⟺ αx² + β(T(u₁) + T(u₂) + T(u₃)) = γ. By (Gauss) the values of T(u₁) + T(u₂) + T(u₃) over Z³ are exactly N, and x² over Z takes the same values as over N. So P_{α,β,γ} ∈ DEF₄ ⟺ (α, β, γ) is a yes-instance of (MA). Instances with α = 0 or β = 0 are decided in polynomial time and mapped to fixed yes/no instances. So (MA) ≤_m^p DEF₄. For ν > 4 add unknowns v with the term Σv_j² (still definite, zero only at v = 0).

*Isomorphism (padding by a change of variables).* We build a one-one, length-increasing, p-invertible reduction SAT ≤ DEF₄. Let r be the composite reduction φ ↦ P_{α,β,γ} above (with α ≥ 1 after the trivial-instance fix; map trivial instances to two fixed polynomials with α = 1 instead). Put λ(φ) := ν(φ) (the 1w numeral of the code of φ) and
  g(φ) := r(φ)(x + λ(φ)u₁, u₁, u₂, u₃).
The substitution x ↦ x + λu₁ is unimodular, so it is a bijection of Z⁴ and preserves solvability and positive definiteness of the quadratic part: g(φ) ∈ DEF₄ ⟺ r(φ) ∈ DEF₄ ⟺ φ ∈ SAT. The coefficient of x² in g(φ) is 2α and that of xu₁ is 4αλ, so λ = coef(xu₁)/(2·coef(x²)) is read off in polynomial time; from λ we read φ, recompute g(φ) and compare. Hence g is one-one, p-invertible (with a polynomial-time range test) and length-increasing (|g(φ)| ≥ |λ| > |φ|). In the other direction DEF₄ ≤ SAT by some p-m reduction f, and P ↦ S_SAT(f(P), P) is one-one, length-increasing and p-invertible because SAT is paddable. (BH) gives the p-isomorphism. The same argument works for ν ≥ 4. ∎

**Remark (intrinsic padding).** The argument shows a general mechanism: every Diophantine encoding with at least two unknowns, closed under unimodular substitutions, carries padding through the orbit of GL_ν(Z), as soon as some hard subfamily has a coefficient pattern from which the substitution can be read back. Unbounded-shape encodings carry padding even more simply (add an unknown v and the equation v = λ). What fails is only the fixed-shape, one-parameter case, where the orbit of a fixed R under substitutions does not move the constant term: that is exactly Theorem 2's case, where the question is the full Berman–Hartmanis conjecture.

We did not determine whether DEF₄ is complete under FO reductions. The Manders–Adleman reduction uses Chinese remaindering over many primes, which is TC⁰ but not obviously AC⁰.

## 3. What blocks isomorphism

**Theorem 6 (unary coefficients at fixed shape).** Fix ν and δ. Let E be any NP problem whose instances are integer polynomials of shape (ν, δ) written with unary coefficients (sign bit, |c| ones, a separator), possibly with a unary height bound 1^t. Then:
(a) E is polynomially sparse: |E ∩ {0,1}^{≤n}| ≤ (2n + 3)^{M+1}, M the number of monomials of the shape;
(b) E is NP-hard under p-m reductions if and only if P = NP;
(c) E is not p-isomorphic to SAT (unconditionally).

*Proof.* (a) A well-formed string of length ≤ n has M + 1 entries, each of absolute value ≤ n. (b) If P = NP every nontrivial set in P is NP-complete; conversely use (Ma). (c) SAT has at least 2^{n/c} members of length ≤ n, and a bijection with polynomially bounded lengths both ways maps them injectively into E ∩ {0,1}^{≤p(n)}. ∎

For instance the unary versions of DEF₄ and of BEQ at fixed shape are NP-complete only if P = NP. One-parameter families with the parameter in unary (fixed R, input 1^c) are tally and fall under Berman's theorem.

**Contrast with the c.e. level.** In ResourceBoundedIsomorphismOfDiophantineProblems, Theorem 3.1, the fixed-shape unary encoding of H10 is still 1-complete and computably isomorphic to the halting set, because a computable reduction may write a binary coefficient in unary at exponential cost. At the NP level that translation is not available, and the unary fixed-shape problem leaves the complete degree entirely unless P = NP. So the coefficient alphabet decides the isomorphism type at both levels, but at the NP level it decides completeness itself.

**Theorem 7 (census under length-determined bijections).** If A ≅ B by a bijection h with |h(x)| depending only on |x|, then |A ∩ {0,1}^n| = |B ∩ {0,1}^n| for every n. Consequently SAT and SAT' := {bx : b ∈ {0,1}, x ∈ SAT} are FO-isomorphic (with variable output length) but not isomorphic by any length-determined bijection.

*Proof.* Lemma 2.1 of ResourceBoundedIsomorphismOfDiophantineProblems: a length-determined bijection maps {0,1}^n onto {0,1}^n. For the second claim, SAT' is FO-complete (x ↦ 0x), so (Ag) applies; and equal censuses would force c(n+1) = 2c(n), so SAT would be empty or everything. ∎

## 4. Table

| encoding | isomorphism type | status |
|---|---|---|
| any NP set, as a value set of a fixed polynomial (1w numerals) | all such sets p-isomorphic to SAT ⟺ Berman–Hartmanis conjecture | PROVED (Thm 2) |
| a suitable fixed polynomial, binary parameter | FO-isomorphic to SAT | PROVED (Thm 4) |
| bounded systems / single equations, binary coefficients, unbounded shape | FO-isomorphic to SAT | PROVED (Thm 3; folklore-level) |
| definite quadratic, 4 unknowns, binary coefficients | p-isomorphic to SAT | PROVED (Thm 5) |
| definite quadratic, 4 unknowns, FO-completeness | ? | OPEN |
| fixed shape, unary coefficients (with or without unary height) | sparse; NP-complete ⟺ P = NP; never p-isomorphic to SAT | PROVED (Thm 6, from Mahaney) |
| a complete set versus its one-bit padding, length-determined maps | never isomorphic | PROVED (Thm 7) |

## 5. Self-check

- *Encoding of the parameter.* Theorem 2 needs the identity on sets, so the numeral must be a bijection of all strings onto the positive integers: that is why we use ν(w) = val(1w) and not plain binary (plain binary has leading-zero strings that would be malformed).
- *Witness bounds.* None of the complexity statements about VAL_R uses the witness bound; it is used only to say that R is a polynomial-height representation.
- *Deterministic reductions.* (MA) is a deterministic reduction (as recorded by Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations, arXiv math/0611209, §1, item (ii)). No randomized step is used anywhere.
- *Integral points.* All unknowns are integers; the four-square and three-triangular representations are over Z.
- *Weakest step.* Theorem 4 and Theorem 3 rest on Agrawal's theorem (cited, not re-proved). Theorem 5 rests on (MA) as a black box. The new arguments are Lemma 1's use for NP sets with the bijective numeral, the definite four-unknown encoding, and the unimodular padding; each is short.

## 6. Literature

Not found in the literature: Theorem 2 as an exact equivalence, the NP-completeness of DEF₄ via triangular numbers, and the unimodular padding. Each is elementary given the cited inputs, and the four-unknown encoding may well be folklore. Related: Sardari (Complexity of strong approximation on the sphere, arXiv 1703.02709) proves NP-completeness of representations by sums of d ≥ 2 squares with congruence conditions, assuming arithmetic conjectures; Theorem 5 uses no conjecture but has a non-homogeneous definite form.
