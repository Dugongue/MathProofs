# Linear and triangular differentiable germ problems: proofs

Written proof, not independently audited.

## 0. Setting

n ≥ 1 and 0 ≤ k < ∞ are fixed. P_{k,n} is the space of real polynomials of degree ≤ k on Rⁿ, identified with k-jets;
R_x is P_{k,n} with the jet product P ⊙_x Q := J_x^k(PQ). For F ∈ C^k, J_x^k F ∈ P_{k,n} is its Taylor polynomial at x.
A *C^k germ solution* of a system P(x, y) = 0 is a C^k map F on a neighbourhood of 0 with P(x, F(x)) ≡ 0 there.
"First-order" means first-order in the language of ordered fields with constants from Q.

## 1. The Fefferman–Luli criterion (used as cited)

The following is taken from C. Fefferman and G. K. Luli, arXiv:1209.2449 (Rev. Mat. Iberoam. 30 (2014)), Section 1 and
Section 5, read in the source.

Fix k, n, d. Let E ⊂ Rⁿ be compact. A *bundle* over E is a family H = (H(x))_{x∈E} of (possibly empty) affine subspaces
of (P_{k,n})^d such that each non-empty H(x) has the form P_x + I(x) with I(x) an R_x-submodule of (P_{k,n})^d. No
dependence on x is assumed. A *section* is F ∈ C^k(Rⁿ, R^d) with J_x^k F ∈ H(x) for every x ∈ E.

*Glaeser refinement* (with a constant k# depending only on k, n, d). P₀ ∈ H(x₀) lies in H̃(x₀) iff for every η > 0 there
is δ > 0 such that for all x₁, …, x_{k#} ∈ E ∩ B(x₀, δ) there are P_i ∈ H(x_i) with
  |∂^α(P_i − P_j)(x_i)| ≤ η |x_i − x_j|^{k−|α|}   for |α| ≤ k, 0 ≤ i, j ≤ k#.

Facts (loc. cit.): (P1) H̃ ⊂ H; (P2) every section of H is a section of H̃ (Taylor's theorem); (Lemma 5.1) with
H⁰ = H, H^{l+1} = (H^l)~, one has H^l = H^L for l ≥ L := 2·dim (P_{k,n})^d + 1; the refinements keep the
"translate of a submodule" form; (Theorem 2) a bundle that is its own Glaeser refinement and has all fibres non-empty has a
section. Hence: **H has a section iff H^L has no empty fibre.**

The motivating example there (equation (1.2)): for R^s-valued functions f₁, …, f_d, φ on E, the bundle
  H(x) = {P = (P₁, …, P_d) : Σ_j P_j(x) f_j(x) = φ(x)}
has I(x) = {P : Σ P_j(x) f_j(x) = 0}, a submodule (the condition only involves the values P_j(x), and (Q ⊙_x P)(x) =
Q(x)P(x)). Its sections over E are exactly the F ∈ C^k(Rⁿ, R^d) with Σ F_j f_j = φ on E. No regularity of f_j, φ is
needed.

**Remark 1.1 (any larger constant works).** Let k' ≥ k# and let H' denote refinement with k' points. Taking repeated
points shows H'(x) ⊂ H̃(x). (P2) holds for H' by the same Taylor argument. The proof of Lemma 5.1 uses only (P1), (P2)
and lower semicontinuity of fibre dimension along refinements, so it holds for H' as well (we take this from the structure
of the proof, which uses no property of the number k#). If H is H'-stable, then H ⊃ H̃ ⊃ H' (H) = H, so H is H̃-stable
and Theorem 2 applies. Hence the criterion holds with any k' ≥ k#. In particular the decision procedures below exist for
each fixed (k, n, d) once some valid k# exists; they are explicit when an explicit k# is.

## 2. First-order bookkeeping

**Lemma 2.1.** Let f_j, φ: Rⁿ → R^s be semialgebraic (not necessarily continuous) with first-order definitions, let ε > 0
be a parameter and E_ε := [−ε, ε]ⁿ. Let H_ε be the bundle of Section 1 over E_ε and H_ε^l its l-th refinement. Then
"P ∈ H_ε^l(x)" is a first-order formula Φ_l(ε, x, P) in (ε, x, coefficients of P), computable from the data and l.

*Proof.* Φ₀(ε, x, P): x ∈ E_ε ∧ Σ_j P_j(x) f_j(x) = φ(x). Given Φ_l, the formula Φ_{l+1}(ε, x₀, P₀) is
Φ_l(ε, x₀, P₀) ∧ ∀η > 0 ∃δ > 0 ∀x₁ … x_{k#} [ ⋀_i (x_i ∈ E_ε ∧ |x_i − x₀| < δ) → ∃P₁ … P_{k#} ( ⋀_i Φ_l(ε, x_i, P_i)
∧ ⋀_{i,j,α} (∂^α(P_i − P_j)(x_i))² ≤ η² |x_i − x_j|^{2(k−|α|)} ) ].
The derivatives ∂^α P(x) are polynomials in x and the coefficients of P, and |x_i − x_j|^{2(k−|α|)} is a polynomial. ∎

**Lemma 2.2 (germs versus sections).** A system has a C^k germ solution iff for some ε > 0 the bundle over E_ε has a
section.

*Proof.* If F solves on an open U ∋ 0, pick ε with E_{2ε} ⊂ U and a C^∞ cutoff χ equal to 1 on E_ε with support in U;
χF ∈ C^k(Rⁿ) (bounded derivatives) is a section over E_ε. Conversely a section satisfies the equations on E_ε, which
contains the open cube (−ε, ε)ⁿ. ∎

## 3. Linear systems

**Theorem 1.** For every n and 0 ≤ k < ∞, there is an algorithm deciding, for A ∈ Z[x]^{s×d} and b ∈ Z[x]^s, whether
A(x)y = b(x) has a C^k germ solution at 0 ∈ Rⁿ.

*Proof.* With f_j the columns of A and φ = b, the sections over E_ε are the C^k solutions on E_ε (Section 1). By
Lemma 2.2 and the criterion of Section 1, a germ solution exists iff
  ∃ε > 0 ∀x ∈ E_ε ∃P Φ_L(ε, x, P),
a first-order sentence over Q (Lemma 2.1). Tarski–Seidenberg decides it. ∎

*Example (the separating system of the plane package).* y·D = x₁^N with D = (x₂ − x₁²)² + x₁^{2k+4}, N = 3k + 5,
satisfies A_k but has no C^k solution. Theorem 1 decides it; the refinement detects the blow-up of ∂_{x₂}^k(x₁^N/D) along the
parabola, which A_k (a C⁰ condition) cannot see.

## 4. Triangular systems

Unknowns u ∈ R^a, v ∈ R^b. A *triangular system* is
  Q(x, u) = 0 (finitely many polynomial equations),   A(x, u)v = b(x, u),
with integer polynomial data, such that Z := {x : {u : Q(x, u) = 0} is infinite} has empty interior near 0 (Z is
semialgebraic, and this condition is first-order, so decidable).

**Theorem 2.** For every n and 0 ≤ k < ∞, C^k germ solvability of triangular systems at 0 ∈ Rⁿ is decidable.

*Proof.* Step 1 (finitely many candidates for u). Z is semialgebraic with empty interior near 0, so dim Z̄ < n there.
By Hardt's semialgebraic triviality theorem (BCR 9.3.2) there is a finite partition of a ball B_{ε₀} ∖ Z̄ into
semialgebraic sets, the top-dimensional ones open, C₁, …, C_r, with union dense in B_{ε₀}, such that over each C_i the
set W := {(x, u) : Q(x, u) = 0} is semialgebraically trivial with finite fibre. Hence W ∩ (C_i × R^a) is the disjoint
union of the graphs of continuous semialgebraic maps ξ_{i,1}, …, ξ_{i,l_i}: C_i → R^a. By the local conic structure
theorem (BCR 9.3.6, applied to the finite family C_i), after shrinking ε₀ and replacing each C_i by the connected
components of C_i ∩ B_{ε₀} (finitely many), every C_i ∩ B_δ is connected for 0 < δ ≤ ε₀.

Let U be a continuous solution of Q(x, U) = 0 on B_δ, δ ≤ ε₀. On the connected set C_i ∩ B_δ the sets
{x : U(x) = ξ_{i,j}(x)} are closed, pairwise disjoint (the graphs are disjoint) and cover it, so U = ξ_{i,σ(i)} there for
one index σ(i). As ⋃_i C_i is dense, U is determined on B_δ by σ. So there are finitely many candidates U_σ, each a
first-order definable function on ⋃_i C_i ∩ B_{ε₀}.

Step 2 (C^k test). "U_σ extends to a C^k map on B_δ satisfying Q(x, U_σ) = 0" is first-order in δ: the extension is the
pointwise limit (definable); partial derivatives of a definable function are defined by first-order limits of difference
quotients, iterated k times, together with their continuity. This is the same test as in the rigid germ theorem of
`AnalyticNashSingularCurvesAndRigidGerms`.

Step 3 (linear block). For a candidate σ and δ, the v-equations become A(x, U_σ(x))v = b(x, U_σ(x)) on B_δ. The functions
f_j(x) := j-th column of A(x, U_σ(x)) and φ(x) := b(x, U_σ(x)) are semialgebraic and first-order definable (on the null set
B_δ ∖ ⋃ C_i use the continuous extension from Step 2). The bundle of Section 1 uses only their values, so Lemma 2.1 and the
criterion apply verbatim.

Step 4 (decision). The system has a C^k germ solution iff for some σ
  ∃δ ∈ (0, ε₀] [ (U_σ extends C^k on B_δ with Q = 0) ∧ ∃ε (0 < ε√n < δ ∧ ∀x ∈ E_ε ∃P Φ_L^σ(ε, x, P)) ].
⇒: given a germ solution (U, V), U is continuous, so U = U_σ near 0 for some σ by Step 1, and V restricted gives a section
over a small cube (Lemma 2.2). ⇐: U_σ is C^k on B_δ, and a section V over E_ε (with E_ε ⊂ B_δ) solves the v-equations on
E_ε; (U_σ, V) is a C^k solution on the open cube. Each disjunct is a first-order sentence; finitely many σ. ∎

## 5. Consequences

**Corollary 3.** The separating systems of `DifferentiableGermProblemsInThePlane` (y³ = x₁^{3k+1}, rigid; y² = x₁² + x₂², rigid;
y·D = x₁^N, linear) and every system of the rigid or linear shape are decided by Theorems 1–2. On the triangular class the
bracket A_k ⊃ C^k ⊃ N_k is replaced by an exact criterion. ∎

**Corollary 4.** If C^k germ solvability at 0 ∈ R² is undecidable for some k, the problem stays undecidable on the
non-triangular systems (being triangular for some split of the unknowns is decidable: the linearity of v is syntactic and
the condition on Z is first-order, and the triangular part is decidable by Theorem 2); in particular the hard instances need an equation that is nonlinear in unknowns with
positive-dimensional generic fibres. The same holds for any further undecidable class for n ≥ 3; the construction of
Theorem 8 of `RealFunctionRingsDimensionDichotomy` (the equation g_h(F)H² = |x|^{…} with F ∈ R⁶) is of this kind. ∎

## 6. Weakest steps

1. Remark 1.1: that the Stabilization Lemma and Theorem 2 survive replacing k# by a larger k'. The inclusion argument is
   elementary; the claim that Lemma 5.1's proof does not use the size of k# was checked against the printed proof sketch only.
2. Theorem 2 of Fefferman–Luli is used as stated; its proof (reduction to the scalar case of Fefferman, Ann. of Math. 2006)
   was not rechecked.
3. Step 1 of Theorem 2 needs triviality over open cells with finite fibres and conic structure respecting finitely many sets;
   both are standard (BCR 9.3.2, 9.3.6), numbers not rechecked.
