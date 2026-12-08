# Mod-p solvability, the real place, and Nullstellensatz fragments of function-ring Hilbert's tenth problems

Notation:
- S is a finite system of polynomials in Z[x_1, ..., x_n] (sparse encoding).
- R_S is the set of primes p such that S is solvable over F_p.
- HN is the complex Nullstellensatz problem.
- **(D)** is GRH for Dirichlet L-functions, Lean-verified (L. Alpöge with Claude, Nov 2026).
- **(E)** is the announced ExtendedRiemannHypothesis for every Dedekind zeta function (L. Alpöge and coauthor, Dec 2026, statement without proof).

The companion package HilbertNullstellensatzInAMUnderAnnouncedERH shows that HN ∈ AM is conditional only on (E).

---

## 1. Function rings: the Nullstellensatz fragment

The problems are Hilbert's tenth problem over the rings C[z] ⊂ O(C) ⊂ C^ω(C) ⊂ C^∞(C) ⊂ C(C, C) (one complex variable). The first is polynomial and the second entire; for C^ω, C^∞ and C(C, C) the functions are real-analytic, smooth or continuous in the underlying real plane. The real function rings are C^k, Nash, or analytic functions on real algebraic curves and germs. Their decidability status is set out in the HilbertTenthFunctionRingsAndProductSystemsIndex package.

**Proposition 1.1 (PROVED).** Let A be a ring containing C as a subring, with a ring homomorphism ev: A → C that is the identity on C. Every ring in the complex chain above qualifies, with ev evaluation at 0. For S with integer coefficients, in which the variable z does not occur,

S has a solution in A^n ⇔ S has a solution in C^n.

So the constant-coefficient fragment of H10(A) is exactly HN. It is:
- NP-hard;
- in CH unconditionally (Andrews–Garg–Schost 2026);
- in AM ∩ RP^NP, CONDITIONAL on (E) (Koiran's argument).

In particular this fragment of H10 over O(C) is in AM under (E), although decidability of full H10 over O(C) is open.

*Proof.* (⇐) Constants are elements of A. (⇒) Apply ev coordinatewise; it is a ring homomorphism fixing Z. ∎

*Real counterpart (PROVED, same proof, and no GRH gain is known).* For a ring A ⊇ R with an R-point ev: A → R (all real function rings above, by evaluation at a point of the curve or at the germ's base point), the constant fragment is the existential theory of the reals restricted to equations. It is ∃R-complete. The known bound is ∃R ⊆ PSPACE (Canny); no GRH-conditional improvement is known. Section 2 explains why Koiran's mechanism does not reach it.

**Proposition 1.2 (PROVED).** BOUNDED-DEGREE-H10(C[z]) asks: given S(z, x) ∈ Z[z, x] and B in unary, is there x ∈ C[z]^n with deg x_i ≤ B? It is polynomial-time equivalent to HN. Hence it is NP-complete under the derandomization hypotheses of Klivans–van Melkebeek and Miltersen–Vinodchandran, and in AM conditionally on (E).

*Proof.* Write x_i = Σ_{k ≤ B} a_{ik} z^k with unknowns a_{ik}. S(z, x(z)) = 0 in C[z] if and only if every z-coefficient vanishes. That is a system in n(B + 1) unknowns over Z of polynomial size, since the degree in z of each equation is ≤ deg_z S + B·deg S. Conversely, HN is the case B = 0. ∎

**Proposition 1.3 (PROVED: the exponential degree barrier).** Suppose S(z, x) has finite generic fibre over the z-line (fibre dimension 0), with deg S ≤ D.
1. Every x ∈ C[z]^n with S(z, x) = 0 has deg x_i ≤ D^n.
2. This is sharp up to the base. The system x_1 = z, x_{i+1} = x_i² (1 ≤ i < n) has D = 2, generic fibre one point, and unique solution with x_n = z^{2^{n−1}}.

So the reduction of Proposition 1.2 turns fibre-dimension-0 instances into HN instances with about n·D^n unknowns. That is exponential, and Koiran's protocol on such instances is no longer polynomial.

*Proof.*
1. A polynomial section x(z) has image an irreducible curve Γ that dominates the z-line. Γ lies in a component W of V(S) of dimension 1 dominating the line (fibre dimension 0), and deg W ≤ D^n (Bézout).
   The projection of W to the (z, x_i)-plane is a curve, contained in {P_i = 0} for a nonzero P_i ∈ C[z, y] with deg P_i ≤ deg W ≤ D^n.
   Write P_i(z, y) = Σ_j a_j(z) y^j. Suppose y = x_i(z) has degree e. In P_i(z, x_i(z)) = 0, the term a_j y^j has degree deg a_j + je. The maximum must be attained by two indices j ≠ k, so e = (deg a_k − deg a_j)/(j − k) ≤ max_j deg a_j ≤ D^n.
2. Immediate. ∎

*Status of the fibre-dimension-0 fragment.* It is decidable (this is the project's known decidable stratum). It is NP-hard: the 3-colouring systems below have z-free coefficients and finite fibres. Whether it lies in PH under (E) is OPEN.

The obstruction is exactly Proposition 1.3(2). Over a split prime, Koiran's certificate would be an F_p[z]-solution, which can have exponential degree. A protocol working with straight-line descriptions of the coefficients would be needed.

---

## 2. The real place and mod-p data

Koiran's protocol only measures |R_S ∩ [1, x]|. Over R the question is whether complex conjugation fixes a point. The following shows that for zero-dimensional systems, R_S nevertheless determines real solvability, although only through a Frobenius class that no counting protocol can isolate.

Setting. Let S be zero-dimensional, with finite solution set Z ⊂ Q̄^n. Let L be the Galois closure of the field generated by all coordinates of all points of Z, and G = Gal(L/Q). Define U_S = ∪_{z ∈ Z} Stab_G(z), a union of conjugacy classes. Fix L ⊂ C and let c be complex conjugation on L.

**Lemma 2.0 (PROVED; standard spreading out).** There is an integer N_S ≥ 1 such that for p ∤ N_S: p ∈ R_S ⇔ Frob_p ∈ U_S. Moreover S has a real solution ⇔ c ∈ U_S.

*Proof.*
- Let X = Spec Z[x]/(S). Its generic fibre is finite, and its reduction (X_Q)_red is étale over Q (characteristic 0).
- By generic flatness and spreading out, for some N the scheme X_red[1/N] is finite étale over Z[1/N] with generic fibre (X_Q)_red. F_p-points only see the reduced structure, and X and X_red have the same underlying space; finite flatness gives that every point of the fibre over p is a specialization of a generic point. So for p ∤ N, X(F_p) = X_red(F_p).
- For a finite étale scheme over Z_(p) these F_p-points correspond to the Frob_p-fixed points of Z.
- The real statement holds because a point z ∈ Z is real exactly when c(z) = z. ∎

**Theorem 2.1 (PROVED; extends the theorem "a polynomial with a root mod p for every p has a real root", arXiv:2210.13735, from one univariate polynomial to systems and to density statements).** Let S_1 and S_2 be zero-dimensional. If S_1 has a real solution and R_{S_1} \ R_{S_2} has natural density 0, then S_2 has a real solution.

*Proof.*
- Let M = L_1 L_2, with complex conjugation c_M (for compatible embeddings into C). Its restrictions are the complex conjugations c_1 and c_2 of L_1 and L_2.
- By Chebotarev, P = {p : Frob_p^M ∈ class of c_M} has positive density |class(c_M)|/[M : Q].
- For p ∈ P with p ∤ N_{S_1} N_{S_2} disc(M), Frob_p^{L_1} is conjugate to c_1 ∈ U_{S_1} (S_1 is real), so p ∈ R_{S_1}.
- Removing a density-0 set, a positive-density subset of P lies in R_{S_2}. Pick such a p not dividing the bad integers. Then Frob_p^{L_2} is conjugate to c_2 and lies in U_{S_2}. Since U_{S_2} is conjugation-stable, c_2 ∈ U_{S_2}, and S_2 has a real solution by Lemma 2.0. ∎

**Corollary 2.2 (PROVED).** A zero-dimensional system that is solvable mod p for a set of primes of density 1 has a real solution. (Take S_1 = {x_1 = 0, ..., x_n = 0}, for which R_{S_1} is all primes.) Hence real solvability of zero-dimensional systems is an invariant of R_S modulo density-zero sets.

**Example 2.3 (PROVED: what fails).**
1. *Density alone does not determine real solvability.* x² − 3 has a real root and x² + 3 does not. Both R-sets have density 1/2 (Frobenius in Q(√3), respectively Q(√−3)).
2. *Positive dimension.* x² + y² + 1 = 0 is solvable mod every prime, since a smooth conic over F_p has p + 1 points and the reduction at 2 also has points, yet has no real point. Theorem 2.1 genuinely needs zero-dimensionality.
3. *The 2-adic place is not determined.* f = (x² + 1)(x² + 2)(x² − 2) has a root mod every prime.
   - At p = 2, x = 0 works.
   - At odd p, (−1/p)(2/p)(−2/p) = (4/p) = 1, so one of −1, 2, −2 is a square.
   - So R_f = R_x is all primes. Yet f has no root in Q_2, since none of −1, 2, −2 is a 2-adic square, while x has the root 0.

   So Q_2-solvability is not an invariant of R_S. At unramified good primes ℓ, Hensel gives S(Q_ℓ) ≠ ∅ ⇔ ℓ ∈ R_S. The real place behaves like an unramified place because its decomposition group ⟨c⟩ is cyclic and generated by an element that is itself a Frobenius (Chebotarev). A ramified decomposition group is not cyclic in general and is not covered by Frobenius elements.

**Theorem 2.4 (CONDITIONAL on (E); on (D) when L is abelian).** Let S be zero-dimensional without real solution, with L, G, N_S as above and n_L = [L : Q]. There is an absolute constant c such that some prime p with

p ≤ c·(log d_L + n_L log N_S)²·(log(log d_L + n_L log N_S))⁴

satisfies p ∉ R_S.

*Proof.* The ingredients are:
- (E) for ζ_L gives GRH for every Hecke L-function attached to the abelian extensions L/E, E ⊆ L. These are entire (for nontrivial characters) factors of ζ_L, so any zero of one in 0 < Re s < 1 is a zero of ζ_L.
- That is all the Lagarias–Odlyzko effective Chebotarev theorem uses: GRH for ζ_L. It gives π_C(x) ≥ (|C|/|G|)·Li(x) − c_1 (|C|/|G|)·x^{1/2} log(d_L x^{n_L}) − c_2 log d_L for C = class(c).

Primes dividing N_S number at most log_2 N_S. Choosing x as stated makes π_C(x) > log_2 N_S + ω(d_L), using |G|/|C| ≤ n_L ≪ log d_L (Minkowski). A prime p ≤ x with Frob_p ∈ C, p ∤ N_S d_L, then has Frob_p ∉ U_S because c ∉ U_S, so p ∉ R_S. If L is abelian, ζ_L is a product of Dirichlet L-functions and (D) suffices. ∎

*Weakest step.* The explicit form of the Lagarias–Odlyzko constants and the bookkeeping of N_S. The integer N_S is effective (effective generic flatness: elimination bounds), but we did not compute it.

**Remark 2.5 (why this does not give a protocol for real solvability).**
- The witness in Theorem 2.4 shows non-membership in R_S at one prime. Checking p ∉ R_S is a coNP-type statement, and the bound on p involves n_L ≤ |Z|!, which is exponential in d^n.
- More fundamentally, AM approximate counting estimates |R_S ∩ [1, x]|, which is the density of U_S. Real solvability is the membership c ∈ U_S of one class, and Example 2.3(1) shows that the density does not see it.
- So Koiran's mechanism has no real analogue. Placing zero-dimensional real feasibility in PH under any GRH is OPEN.
- Unconditionally, univariate real-root existence is in P (Sturm), so the content of Theorem 2.4 is arithmetic, not algorithmic.

---

## 3. Status summary

| Statement | Status |
|---|---|
| 1.1 Constant fragment of H10 over C[z], O(C), C^ω, C^∞, C⁰ = HN: NP-hard, in CH, in AM | PROVED; AM part CONDITIONAL on (E) |
| 1.1' Real function rings: constant fragment ∃R-complete, no GRH gain | PROVED (reduction) / KNOWN (∃R) |
| 1.2 Bounded-degree H10(C[z]) ≡ HN | PROVED; AM CONDITIONAL on (E) |
| 1.3 Fibre-dimension-0 C[z] solutions have degree ≤ D^n, and 2^{n−1} is attained | PROVED |
| Fibre-dimension-0 fragment in PH under (E) | OPEN (exponential degree barrier) |
| 2.1–2.2 Zero-dimensional real solvability is determined by R_S modulo density 0 | PROVED (univariate case KNOWN, arXiv:2210.13735) |
| 2.3 Density, positive dimension and the 2-adic place do not determine it | PROVED (examples) |
| 2.4 No real point ⇒ explicit small prime p ∉ R_S | CONDITIONAL on (E); on (D) for abelian L |
| Real or zero-dimensional real feasibility in PH under GRH | OPEN |
