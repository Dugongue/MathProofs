# Commuting unipotent orbit hitting: the threshold k_min is exactly the Hilbert-tenth unknown threshold, and it is at least 3

## Headline

Dave Goel, "The Dynamical Mordell–Lang Conjecture Is Decidable for Abelian Varieties and Curves Under Split Polynomials, and Undecidable for 9 Commuting Unipotent Maps" (Hexagon 2612.00876, §7, third open frontier), asks for **the minimal number k_min ∈ {2, …, 9} of commuting unipotent automorphisms at which orbit hitting becomes undecidable**. We prove that, on G_a^d (any target) and on G_m^d and E^d (algebraic-subgroup-coset targets, the target class of his Theorem 4.9), k_min is *exactly* the least number δ_N of unknowns for which Hilbert's tenth problem over N is undecidable (Theorem 1), and that the effective Siegel theorem he already takes as an input (his Theorem 2.3(6), from Alpöge 2026) makes two-parameter orbit hitting decidable, so **k_min ∈ {3, …, 9}** (Theorem 2). Without that input, two-parameter hitting is still decidable in ambient dimension d ≤ 4 (Theorem 3). Goel would care for two reasons. His interval cannot be narrowed further without improving Matiyasevich's nine-unknown theorem, an open problem since 1975, or deciding three-unknown equations. And the drop from decidability to undecidability that he places at k = 2 does not happen there under his own hypotheses: the return set {(m, m²)} is not semilinear, but it is still decidable.

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | For every k, orbit hitting under k commuting unipotent automorphisms (G_a^d with arbitrary subvariety targets; G_m^d with cosets of algebraic subgroups; E^d with translates of kernels of End(E)-matrices) is many-one equivalent to H10 over N in k unknowns. Hence k_min = δ_N in all three settings simultaneously. | Hexagon 2612.00876, §7 "third frontier": determine k_min ∈ {2,…,9} | PROVED |
| 2 | Assuming the effective Siegel theorem for plane curves (Alpöge 2026, recorded as Theorem 2.3(6) of Hexagon 2612.00876), H10 in two unknowns over N and over Z is decidable; hence k_min ≥ 3 in all three settings, and the k = 2 return set is effectively described. | same | CONDITIONAL (on Alpöge's effective Siegel theorem, the same input Goel's paper uses) |
| 3 | Unconditionally: a system of polynomial equations in two unknowns is decidable over N and over Z whenever its one-dimensional part has degree ≤ 3 (more generally, all its geometric components have genus ≤ 1). Hence k = 2 orbit hitting is decidable in ambient dimension d ≤ 4 for the target classes of Theorem 1 (for G_a^d: affine-linear targets). | same (partial unconditional answer at k = 2) | PROVED |

### Conventions and definitions

K denotes a number field, given by a primitive element. N = {0, 1, 2, …}. For n ∈ N^k and α ∈ N^k write binom(n, α) = ∏_i binom(n_i, α_i).

**H10_N(k)** is the problem: given P ∈ Z[x_1, …, x_k], decide whether P(n) = 0 for some n ∈ N^k. H10_Z(k) is the same over Z^k. A finite system of equations with rational coefficients is equivalent to a single one with integer coefficients and the same unknowns (clear denominators and sum the squares). H10_N(k) reduces to H10_N(k+1) (add a dummy unknown), so the set of k for which H10_N(k) is undecidable is upward closed. Let

  δ_N := min{k : H10_N(k) is undecidable}.

Known: δ_N ≤ 9 (Matiyasevich 1975; proof published by J. P. Jones, "Universal Diophantine equation", J. Symbolic Logic 47 (1982)), and δ_N ≥ 2 (a nonzero one-variable polynomial has finitely many roots, all dividing its lowest nonzero coefficient). Whether δ_N ≥ 3 has been open, unconditionally. Over Z, δ_Z ≤ 11 (Z.-W. Sun, "Further results on Hilbert's tenth problem", Sci. China Math. 64 (2021)).

**Orbit hitting OH(G, 𝒯, k).** G is an algebraic group of one of the three kinds below and 𝒯 is a class of target subsets. Input: pairwise commuting unipotent automorphisms Φ_1, …, Φ_k of G, a point x_0 ∈ G(K) and a target V ∈ 𝒯. Question: is there n ∈ N^k with Φ_1^{n_1} ⋯ Φ_k^{n_k}(x_0) ∈ V? The dimension d is part of the input. This is the problem of Theorem 4.9(1) of Hexagon 2612.00876.

1. **Additive.** G = G_a^d over K. Aut(G_a^d) = GL_d(K) in characteristic 0. 𝒯_a = all closed subvarieties V ⊂ A^d_K, given by equations.
2. **Toric.** G = G_m^d over K. Aut(G_m^d) = GL_d(Z), acting by (x^A)_j = ∏_l x_l^{A_{jl}}. 𝒯_m = all cosets hH with h ∈ G_m^d(K) and H an algebraic subgroup. Every algebraic subgroup has the form H_Λ = {z : z^w = 1 for all w ∈ Λ} for a subgroup Λ ⊂ Z^d, and the target is given by a basis w_1, …, w_β of Λ together with h.
3. **Elliptic.** G = E^d, where E/K is an elliptic curve whose endomorphisms are all defined over K. O = End(E) is Z or an imaginary quadratic order Z + Zω. Automorphisms are matrices in GL_d(O). 𝒯_E = all translates h + ker(W) with W ∈ M_{m×d}(O) and h ∈ E^d(K).

A matrix A is unipotent if A = I + N with N nilpotent.

k_min(G, 𝒯) := min{k : OH(G, 𝒯, k) is undecidable}. Goel's Theorem 4.9(1) gives k_min ≤ 9 in all three settings, for single codimension-one subgroup targets. His Theorems 1 and 3.x give k_min ≥ 2.

### Lemma A (polynomial orbits)

Let A_1 = I + N_1, …, A_k = I + N_k be pairwise commuting unipotent d × d matrices over a commutative ring R ⊇ Z. Then

  A(n) := A_1^{n_1} ⋯ A_k^{n_k} = Σ_{|α| ≤ d−1} binom(n, α) N_1^{α_1} ⋯ N_k^{α_k}.

So every entry of A(n) is a polynomial in n of total degree ≤ d − 1 whose coefficients are R-combinations of binomial monomials. If R = Z, every entry is an integer-valued polynomial.

*Proof.* Since the N_i commute, A_i^{n_i} = Σ_j binom(n_i, j) N_i^j by the binomial theorem, and multiplying the k sums gives the displayed formula with α unrestricted. The N_i are commuting nilpotent matrices over the fraction field (or over R ⊗ Q̄; in the case R = O we use O ⊗ C). They are therefore simultaneously strictly upper triangular in some basis over an algebraically closed field: commuting operators have a common eigenvector, the eigenvalue is 0, and one inducts on the quotient. A product of d strictly upper triangular d × d matrices is 0, so the terms with |α| ≥ d vanish. ∎

### Lemma B (periodicity of integer-valued polynomials)

Let f(n) = Σ_{|α| ≤ D} c_α binom(n, α) with c_α ∈ Z, and let M ≥ 1. Then f(n + Q e_i) ≡ f(n) (mod M) for every i, where Q = M · D!.

*Proof.* It suffices to prove binom(t + M a!, a) ≡ binom(t, a) (mod M) for a ≤ D and t ∈ N, because a! divides D!. Write (t)_a = t(t−1)⋯(t−a+1) for the falling factorial. It is a polynomial in t with integer coefficients, so (t + M a!)_a ≡ (t)_a (mod M a!). Dividing by a! gives binom(t + M a!, a) − binom(t, a) ∈ M Z. ∎

### Lemma C (relation lattices are computable)

Let Γ be G_m(K) or E(K), and let g_1, …, g_r ∈ Γ be given explicitly. The relation group Rel(g) = {u ∈ Z^r : Σ u_i g_i = 0} (written multiplicatively for G_m) is computable: one obtains a Z-basis of it.

*Input.* D. Masser, "Linear relations on algebraic groups", in *New Advances in Transcendence Theory* (Cambridge 1988), gives an explicit bound on the size of a generating set of Rel(g) in terms of K, r and the heights of the g_i, for G_m and for abelian varieties. One enumerates all u up to that bound and tests each candidate relation exactly; for E this uses exact arithmetic on E(K). Goel's paper proves its own ℓ-adic-free version (Hexagon 2612.00876, "Néron–Tate relation lattices") for the abelian case. ∎

By the Smith normal form there are U ∈ GL_r(Z), an integer s and moduli M_1, …, M_s ≥ 2 such that, with L_i(u) := (Uu)_i,

  u ∈ Rel(g) ⟺ L_i(u) ≡ 0 (mod M_i) for i ≤ s, and L_i(u) = 0 for i in an explicit set J.   (★)

---

## Theorem 1 (PROVED). OH ≡ H10_N(k) in all three settings, so k_min = δ_N

**Theorem 1.** For every k ≥ 1:

(a) OH(G_a^d, 𝒯_a, k) is many-one equivalent to H10_N(k).

(b) OH(G_m^d, 𝒯_m, k) is many-one equivalent to H10_N(k).

(c) OH(E^d, 𝒯_E, k), over all pairs (E, K) with rank E(K) ≥ 1, is many-one equivalent to H10_N(k). If rank E(K) = 0 the problem is decidable.

In every case the reduction H10_N(k) → OH already uses a single codimension-one subgroup target and integer unipotent matrices. Consequently

  k_min(G_a, 𝒯_a) = k_min(G_m, 𝒯_m) = k_min(E, 𝒯_E) = δ_N ∈ {2, …, 9}.

In particular, k_min ≤ 8 if and only if H10 over N with 8 unknowns is undecidable, which would improve Matiyasevich's nine-unknown theorem. And k_min ≥ 3 if and only if two-unknown Diophantine equations over N are decidable.

*Proof of H10_N(k) → OH.* This is Goel's construction in Theorem 4.9(1) of Hexagon 2612.00876, which works verbatim for any number of variables k in place of 9. For P ∈ Z[x_1, …, x_k] of degree D, let W_D be the polynomials of degree ≤ D in k variables, with Z-basis e_α = binom(x, α), |α| ≤ D. Let T_i be the shift (T_i f)(x) = f(x + e_i). By Pascal's rule each T_i is an upper triangular unipotent integer matrix in this basis. The T_i commute, and the e_0-coordinate of T^n v_P is P(n). So in each setting a single codimension-one subgroup target turns "Φ^n(x_0) ∈ H" into "P(n) = 0":

- on G_a^d: x_0 = v_P and H = {y_0 = 0};
- on G_m^d: x_0 = (2^{(v_P)_α})_α and H = {z_0 = 1};
- on E^d: x_0 = ((v_P)_α P_0)_α with P_0 a non-torsion point and H = {Q_0 = O}.

*Proof of OH → H10_N(k), case (a).* Write Φ_i = I + N_i ∈ GL_d(K). By Lemma A, y(n) := Φ^n(x_0) = Σ_{|α|<d} binom(n, α) N^α x_0 has coordinates in K[n]. Let V = V(g_1, …, g_s) with g_j ∈ K[y], and let θ_1, …, θ_e be a Q-basis of K. Expand g_j(y(n)) = Σ_l q_{jl}(n) θ_l with q_{jl} ∈ Q[n]. For n ∈ N^k all q_{jl}(n) are rational, so g_j(y(n)) = 0 if and only if q_{jl}(n) = 0 for all l. Hence Φ^n(x_0) ∈ V if and only if P(n) := Σ_{j,l} (c q_{jl}(n))² = 0, where c clears denominators. This P lies in Z[n] and has k unknowns.

*Case (b).* Here Φ_i = A_i = I + N_i with N_i integer matrices. By Lemma A, A(n) has integer-valued polynomial entries of degree ≤ d − 1. Write c_b = h^{w_b} ∈ K^*. Then Φ^n(x_0) ∈ hH if and only if x_0^{w_b A(n)} = c_b for b = 1, …, β, that is, if and only if for each b the vector u_b(n) := (w_b A(n), −e_b) ∈ Z^{d+β} lies in Rel(x_{0,1}, …, x_{0,d}, c_1, …, c_β). By Lemma C and (★), this is a finite list of conditions of two kinds:

- polynomial equations F_ι(n) = 0, with F_ι = L_i(u_b(n)) for i ∈ J;
- congruences G_κ(n) ≡ 0 (mod M_κ).

Every F_ι and G_κ is integer-valued of degree ≤ d − 1. Let M = lcm(M_κ) and Q = M · (d−1)!. By Lemma B the truth of all the congruences depends only on n mod Q. Let 𝓡 be the set of residues r ∈ {0, …, Q−1}^k at which all congruences hold; it is computed by evaluation. Every n ∈ N^k is uniquely n = Q n' + r with n' ∈ N^k. Hence a hit exists if and only if, for some r ∈ 𝓡 and n' ∈ N^k,

  S_r(n') := Σ_ι F_ι(Q n' + r)² = 0.

This holds if and only if ∏_{r∈𝓡} S_r(n') = 0 for some n' ∈ N^k. If 𝓡 = ∅, output a fixed unsolvable instance such as x_1 + 1. The product, after clearing denominators, is one polynomial in Z[n'] with k unknowns.

*Case (c).* Write each entry of N^α in a Z-basis of O as a + bω, so that ωP means the endomorphism ω applied to P. The condition W A(n) x_0 = W h then says, row by row, Σ_{l,α} binom(n, α)(a_{lα} x_{0,l} + b_{lα} ω x_{0,l}) = (Wh)_row. This is a vector of integer-valued polynomials in n required to lie in the relation group of the finitely many explicit points x_{0,l}, ω x_{0,l}, (Wh)_row ∈ E(K). The argument of (b) applies word for word with Lemma C for E. If rank E(K) = 0, then E(K) is finite and Φ^n(x_0) ranges over the finite set E^d(K)_{tors}. The reduction then produces a periodic condition with no polynomial equations, which is decidable.

*Conclusion.* Each OH(·, ·, k) is many-one equivalent to H10_N(k), so all three thresholds equal δ_N. The bounds δ_N ≤ 9 and δ_N ≥ 2 are the classical ones quoted above. ∎

**Remarks.**
1. Since the reduction keeps k fixed and lets d vary, the threshold is insensitive to everything except the number of commuting maps. If the maps act through Z^k instead of N^k (negative powers allowed, as automorphisms permit), the same proof gives equivalence with H10_Z(k). The Z^k-threshold is therefore δ_Z ≤ 11.
2. For G_m^d and E^d with *arbitrary* subvariety targets, the orbit coordinates are exponential-polynomial in n, for example 2^{P(n)}. The argument above only gives k_min ≤ δ_N for those classes. See Open Question 2.

---

## Theorem 2 (CONDITIONAL). Two unknowns are decidable, so k_min ≥ 3

**Hypothesis (ES).** This is the effective Siegel theorem for plane curves, Alpöge (2026), as recorded in Hexagon 2612.00876, Theorem 2.3(6)(i) with F = Q and S = ∅. Let G ∈ Q[X, Y] be geometrically irreducible with X nonconstant on C = {G = 0}, of geometric genus g, with n_∞ places of the normalization at which X or Y has a pole. If 2g + n_∞ > 2, every (x, y) ∈ C(Z) satisfies an explicit height bound computable from deg G and the height of G.

**Theorem 2.** Assume (ES). Then there is an algorithm that, given finitely many polynomials in Z[x, y], decides whether they have a common zero in N² (respectively Z²). Hence H10_N(2) and H10_Z(2) are decidable, δ_N ≥ 3, and by Theorem 1

  k_min(G_a, 𝒯_a) = k_min(G_m, 𝒯_m) = k_min(E, 𝒯_E) ∈ {3, …, 9}.

Moreover, for k = 2 the return set {n ∈ N² : Φ^n(x_0) ∈ V} is effectively a finite set together with finitely many explicit families. The families are of three kinds: lines {a} × N or N × {a}; polynomial families n = (a(s/c), b(s/c)) with s in a computable union of residue classes intersected with half-lines; and Pell families given by linear recurrences indexed by residue classes.

*Proof.* Theorem 2 follows from Theorem 3's case analysis (Steps 1–4 below), with Step 3(i) applied using (ES) for every component with 2g + n_∞ > 2, whatever its genus. ∎

## Theorem 3 (PROVED, unconditional). Genus ≤ 1, and k = 2 in dimension d ≤ 4

**Theorem 3.** There is an algorithm that, given P_1, …, P_m ∈ Z[x, y] whose greatest common divisor G has the property that every geometrically irreducible component of {G = 0} has geometric genus ≤ 1, decides whether the P_j have a common zero in N² (respectively Z²). This applies in particular when deg G ≤ 3, since a geometrically irreducible plane curve of degree ≤ 3 has genus ≤ 1.

**Corollary 3.1.** For k = 2, OH is decidable on G_m^d (targets 𝒯_m) and on E^d (targets 𝒯_E) whenever d ≤ 4. On G_a^d it is decidable whenever the target is cut out by equations of degree e with e(d − 1) ≤ 3, for example affine-linear targets with d ≤ 4.

*Proof of the corollary.* In the reductions of Theorem 1(b), (c), the polynomials F_ι have degree ≤ d − 1 ≤ 3, and the substitution n = Q n' + r does not raise the degree. In 1(a) the degree is ≤ e(d − 1). Instead of summing squares, which doubles the degree, feed the system {F_ι(Qn' + r)} for each r ∈ 𝓡 to Theorem 3. ∎

*Proof of Theorem 3.*

**Step 0 (reduce to a curve).** Compute G = gcd(P_1, …, P_m) over Q and write P_j = G R_j. The common zeros are V(G) ∪ V(R_1, …, R_m). The R_j have no common factor, so V(R_1, …, R_m) is finite. It is computed by resultants, and its integral points are checked directly. If G is constant, stop. Otherwise factor G over Q and treat each Q-irreducible factor F separately.

**Step 1 (not geometrically irreducible).** Suppose F is irreducible over Q but splits over Q̄ into r ≥ 2 Galois-conjugate components. A rational point on one component lies on all of them by Galois invariance. So C(Q) lies in the finite intersection of the components, which is computable. Check its points.

**Step 2 (a constant coordinate).** If F = c(x − a), the solutions are {a} × N (respectively {a} × Z) when a ∈ N (respectively Z), and there are none otherwise. Treat F = c(y − b) symmetrically.

**Step 3 (geometrically irreducible, both coordinates nonconstant).** Let C̄ be the projective closure of C = {F = 0}, ν : C̃ → C̄ the normalization, g the genus of C̃, and Σ_∞ ⊂ C̃ the set of places over the line at infinity. Equivalently, Σ_∞ is the set of places where X or Y has a pole, so n_∞ = |Σ_∞| ≥ 1. Put U = C̃ ∖ Σ_∞. Then ν : U → C is the normalization of the affine curve C; it is finite and is an isomorphism over the smooth locus. The singular points of C are finitely many and computable, and are checked directly. Every smooth integral point of C has exactly one preimage in U, and that preimage is Q-rational. The genus, the places at infinity and their fields of definition are computable by standard effective algebraic geometry (J. R. Sendra, F. Winkler, S. Pérez-Díaz, *Rational Algebraic Curves*, Springer 2008; the same toolkit is used in our package QuadraticSystemsInThreeUnknownsAreDecidable).

(i) **g = 1, any n_∞.** By Baker–Coates (Proc. Cambridge Philos. Soc. 67 (1970)), integral points satisfy an explicit bound, so enumerate them.

(ii) **g = 0, n_∞ ≥ 3.** By Poulakis ("Points entiers sur les courbes de genre 0", Colloq. Math. 66 (1993)), integral points satisfy an explicit bound, so enumerate them. Under (ES), case (i) and this case are subsumed, and every case with g ≥ 2 is handled the same way, which gives Theorem 2.

(iii) **g = 0, n_∞ = 1.** The unique place at infinity is fixed by Galois, so it is a Q-rational point of C̃, and C̃ ≅ P¹_Q with that point at ∞. Such a parametrization is effectively computable (loc. cit.). Then U = A¹ = Spec Q[t], and X = a(t), Y = b(t) with a, b ∈ Q[t], and a nonconstant. Let L a(t) = Σ_{i≤s} λ_i t^i ∈ Z[t] with s ≥ 1 and λ_s ≠ 0. At an integral point X = m, so t is a rational root of L a(T) − L m ∈ Z[T], whose leading coefficient λ_s does not depend on m. By the rational root theorem the denominator of t divides λ_s, so t = σ/λ_s with σ ∈ Z. The integrality of a(σ/λ_s) and b(σ/λ_s) is a congruence condition on σ that is periodic modulo an explicit M (Lemma B, applied after clearing denominators). The sign conditions a(σ/λ_s) ≥ 0 and b(σ/λ_s) ≥ 0, needed for N², cut out a finite union of intervals in σ whose endpoints are computable by real root isolation. A residue class meets such a union if and only if it meets a bounded part, which is checked directly, or the union contains a half-line. This is decidable.

(iv) **g = 0, n_∞ = 2, both places rational (split).** Then C̃ ≅ P¹_Q with Σ_∞ = {0, ∞}, so U = G_m = Spec Q[t, t⁻¹], and X, Y are Laurent polynomials. Every place at infinity is a pole of X or of Y. Pick f ∈ {X, Y} with a pole at ∞ and h ∈ {X, Y} with a pole at 0 (possibly f = h).

- After scaling by L, f gives Σ_{i=−r}^{s} φ_i t^i with s ≥ 1, φ_s ≠ 0 and r ≥ 0. Then L t^r (f(t) − m) ∈ Z[t] has leading coefficient φ_s, which does not depend on m, because the m-term has degree r < r + s.
- Likewise h gives Σ_{i ≥ −r'} η_i t^i with r' ≥ 1 and η_{−r'} ≠ 0. Then L t^{r'}(h(t) − m') has constant term η_{−r'}, which does not depend on m', because the m'-term has degree r' ≥ 1.

By the rational root theorem t = p/q with q | φ_s and p | η_{−r'}. So the integral points are finite in number, and are enumerated.

(v) **g = 0, n_∞ = 2, places conjugate over a quadratic field K = Q(√D) (non-split).** Decide whether the conic C̃ has a rational point (Legendre's theorem, effective). If it has none, there are no rational points, hence no integral ones. Otherwise C̃ ≅ P¹_Q, and Σ_∞ is a conjugate pair {θ, θ̄} ⊂ P¹(K) ∖ P¹(Q). PGL_2(Q) acts transitively on K ∖ Q: if θ, θ' ∈ K ∖ Q, then θ' = aθ + b with a, b ∈ Q and a ≠ 0, because {1, θ} is a Q-basis of K. Hence U ≅ P¹ ∖ {±√D} ≅ T := {x² − D y² = 1}, explicitly. Here T(Q) ∋ (1, 0), and the closure of T has the conjugate pair (±√D : 1 : 0) at infinity. So X = A(x, y) and Y = B(x, y) with A, B ∈ Q[x, y].

U → C is finite, so x and y are integral over the image of Q[X, Y]. A monic relation exists and can be found by search, since each candidate is verified by a polynomial identity modulo x² − D y² − 1. Clearing denominators in it gives an explicit c ∈ Z_{>0} such that cx and cy are algebraic integers over Z[X, Y]. At an integral point, therefore, (X', Y') := (cx, cy) ∈ Z² and X'² − D Y'² = c².

- If D < 0 this equation has finitely many solutions, which are enumerated.
- If D > 0, all solutions are ±ξ_j ε^n with n ∈ Z, finitely many explicit ξ_j, and ε > 1 the fundamental unit of norm +1 of Z[√D]. This is the classical solution of the generalized Pell equation.

Along one family put x_n + y_n√D = ±ξ_j ε^n / c. Since ε̄ = ε⁻¹,

  u_n := A(x_n, y_n) = Σ_{|i| ≤ deg A} γ_i ε^{i n},  γ_i ∈ K.

Here u_n ∈ (1/M_A) Z for the fixed M_A = L_A c^{deg A}, where L_A is the common denominator of A's coefficients. The sequence M_A u_n is an integer sequence satisfying the monic integer recurrence with characteristic polynomial (T − 1) ∏_{i ≥ 1} (T − ε^i)(T − ε^{−i}). This polynomial has integer coefficients because ε^i + ε^{−i} ∈ Z and ε^i ε^{−i} = 1, and its constant term is ±1. Hence M_A u_n mod M_A is purely periodic in n ∈ Z with a computable period, so the integrality of A(x_n, y_n) depends only on n mod that period.

For the sign of u_n as n → +∞, let i* be the largest i with γ_i ≠ 0.

- If i* > 0, then u_n has the sign of γ_{i*} (computed in the real embedding with ε > 1) once ε^n > Σ_{i<i*} |γ_i| / |γ_{i*}|, an explicit threshold.
- If i* = 0, then u_n → γ_0 ≠ 0, and the sign stabilizes beyond an explicit threshold.
- If every γ_i = 0, then u_n = 0 for all n.

As n → −∞ the same holds with i* the smallest index. The same applies to B. So beyond an explicit |n| > n_0 every condition depends only on residue classes and the direction of n. The window |n| ≤ n_0 is checked directly, and outside it a residue class is tested by one evaluation. This is decidable.

**Step 4.** The answer is "yes" if and only if some step produced a point of N² (respectively Z²). ∎

---

## What is new relative to the sources

1. Theorem 1 answers Goel's question as far as it can be answered today. k_min is not a dynamical invariant: it equals the classical Hilbert-tenth unknown threshold δ_N, in all three of his settings simultaneously. Lowering his bound 9 is therefore equivalent to improving Matiyasevich–Jones. Both reduction directions are elementary. The new content is the reverse reduction for G_m^d and E^d through relation lattices and the periodicity Lemma B, which keeps the number of unknowns equal to k.
2. Theorem 2 moves his interval from {2, …, 9} to {3, …, 9}, using only the effective Siegel input his paper already assumes. His closing remark suggests that decidability may already fail at k = 2. That does not happen: k = 2 is decidable, and its return sets, while non-semilinear, are effectively described.
3. Theorem 3 gives an unconditional decidable regime at k = 2: ambient dimension ≤ 4 with subgroup-coset targets, or more generally return curves of genus ≤ 1. Its proof includes a self-contained treatment of the genus-0 curves with at most two places at infinity, including the positivity conditions over N.

## Enumeration-only data

None. All statements are proved by hand; no computation was used.

## Open questions

1. **δ_N = 3?** Is H10 over N (or Z) in three unknowns decidable? By Theorem 1 this is equivalent to k_min ≥ 4 in each of Goel's settings. Even under the effective Vojta- and Faltings-type inputs used in Hexagon 2612.00876, no general effective theory of integral points on surfaces is available.
2. **Exponential targets.** On G_m^d with *arbitrary* closed subvarieties as targets, the k = 2 problem asks for (m, n) ∈ N² with Σ_j c_j ∏_l x_l^{p_{jl}(m,n)} = 0. Here the p_{jl} are integer-valued polynomials and the x_l are algebraic. Is this decidable? Theorem 1 gives only k_min(G_m, all subvarieties) ≤ δ_N, and the true threshold could be smaller.
3. **Unconditional k = 2.** Is H10_N(2) decidable unconditionally? Theorem 3 handles genus ≤ 1; known effective results cover further special families, such as superelliptic curves (Baker), but not all curves of genus ≥ 2.
4. **Dimension–count trade-off.** Goel notes that undecidability holds with fixed maps in one ambient dimension d_0 = binom(9 + D_0, D_0), where D_0 is the degree of a nine-unknown universal polynomial. What is the least d for which some fixed k admits undecidable hitting with only the starting point varying? By Lemma A the orbit polynomials have degree ≤ d − 1, so by Theorem 3 any such d is at least 5 when k = 2, unconditionally.
