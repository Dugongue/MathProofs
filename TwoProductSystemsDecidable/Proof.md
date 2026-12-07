# Two product constraints: integer solvability is decidable

Informal written proofs, self-checked, not independently audited. No computer search is used in any proof; every numerical check below is a hand computation shown in full.

Status labels: PROVED-informal / CONDITIONAL on X / OPEN / KILLED / HEURISTIC / QUOTED (source; whether re-read).

This folder settles the residual case left OPEN in folder MultiplicativeComplexityThresholds (Theorem 4(d), the cubic surface family (★)), and with it the problem H_2. The argument is elementary. We do not claim it is new; we have not found it in the literature we checked.

## 0. Setting

- **H_n.** Input: a linear system over Z and n constraints l·l' = l'' with l, l', l'' integer affine forms in the unknowns. Question: is there an integer solution? (Folder BilinearUsesAndIsotopes, Part 1.)
- **Q_k.** Input: k integer polynomials of degree ≤ 2. Question: is there a common integer zero?
- **Lemma 1.6 of BilinearUsesAndIsotopes** (QUOTED from the repository, re-read). Every H_n instance is computably equivalent to a finite disjunction of instances of the form: y ranges over Z^s, the 2n arguments (a_i(y), b_i(y)) are affine in y and the map y ↦ (a_1, b_1, …, a_n, b_n) is injective (so s ≤ 2n), and e ≤ n independent rational linear combinations of the products a_ib_i equal rational affine functions of y. The number e is the **exact rank** of the instance.

Call an instance **full** if e = n and s = 2n. Then the 2n arguments are independent affine coordinates on a coset of a full-rank lattice in Q^{2n}, and, inverting the n × n matrix of combinations, the instance reads

 a_i b_i = l_i(a_1, b_1, …, a_n, b_n)  (i = 1, …, n), (a, b) ∈ L,

with l_i rational affine and L a coset of a full-rank sublattice of Z^{2n}.

## 1. The shift-and-bound lemma

**Lemma 1 (full instances drop one product).** A full H_n instance is computably equivalent to a finite disjunction of H_{n−1} instances. **PROVED-informal.**

*Proof.*
*Step 1 (shift).* Write l_i = α_i a_i + β_i b_i + (terms in the other 2n − 2 arguments) + const. Since a_ib_i − α_ia_i − β_ib_i = (a_i − β_i)(b_i − α_i) − α_iβ_i, the rational shift A_i = a_i − β_i, B_i = b_i − α_i turns constraint i into A_iB_i = λ_i, where λ_i is a rational affine function of the arguments of the *other* constraints. Shifting A_i, B_i changes the other λ_j only in their constant terms. So, in the shifted coordinates,

 A_iB_i = λ_i(A_j, B_j : j ≠ i)  (i = 1, …, n).

Each shifted coordinate ranges over a coset of (1/D)Z for a fixed D (D clears all denominators), so there is an explicit ε > 0 with |x| ≥ ε for every nonzero value x of any shifted coordinate.

*Step 2 (zero factor).* If some A_i or B_i vanishes, add that linear equation; constraint i becomes the linear equation λ_i = 0. What is left is an H_{n−1} instance. There are 2n such cases.

*Step 3 (bound).* Otherwise every A_i, B_i is nonzero. Put M_i = max(|A_i|, |B_i|) and m_i = min(|A_i|, |B_i|). Let c_0 bound the constants and c_1 the coefficients of all λ_i in absolute value. Then

 m_iM_i = |λ_i| ≤ c_0 + 2c_1 Σ_{j≠i} M_j.

Pick i with M_i maximal. Then m_iM_i ≤ c_0 + 2c_1(n − 1)M_i, and since M_i ≥ ε,

 m_i ≤ 2c_1(n − 1) + c_0/ε =: β.

So some argument (A_i or B_i, for some i) takes one of the finitely many values in its coset of (1/D)Z that lie in [−β, β]. Fixing it at such a value θ turns constraint i into the linear equation θ·(other factor) = λ_i, and leaves an H_{n−1} instance.

All cases together are a finite, computable disjunction of H_{n−1} instances (clear denominators to make the affine forms integral). Conversely each disjunct implies the original instance. □

The proof is the familiar size argument for systems like ab = c + d, cd = a + b. Two remarks. Step 1 is what makes it work: after the shift, no product depends on its own arguments. And only the largest product needs to be controlled.

## 2. H_2 is decidable

**Theorem 2.** H_2 is decidable. **PROVED-informal**, given the classical results quoted in (a) and (b).

*Proof.* By Lemma 1.6 an instance is a finite disjunction of instances with s ≤ 4 and e ≤ 2.
(a) e ≤ 1: congruences only, or a single quadratic equation in at most 4 unknowns. That is decidable by Siegel's theorem as made effective by Grunewald and Segal (QUOTED; not re-read; used already in folder MultiplicativeComplexityThresholds, Theorem 4(a)).
(b) e = 2, s ≤ 3: two quadrics in at most three unknowns. The solution set is a curve of genus ≤ 1, a finite set, or contains a surface on which the system is one quadric or linear. Integral points on curves of genus 0 and 1 are decidable (genus 0 classical; genus 1 Baker–Coates; QUOTED, not re-read; folder MultiplicativeComplexityThresholds, Theorem 4(b)).
(c) e = 2, s = 4: the instance is full. Lemma 1 reduces it to finitely many H_1 instances. H_1 is decidable by an elementary argument (BilinearUsesAndIsotopes, Theorem 1.7(a)). □

So the least undecidable level satisfies **3 ≤ m*(H) ≤ 107** (the upper bound is CONDITIONAL on the preprint universal system used in folder MultiplicativeComplexityThresholds).

**Corollary 3.** Full H_3 instances (e = 3, s = 6) are decidable. **PROVED-informal** (Lemma 1, then Theorem 2). More generally, full H_n reduces to H_{n−1}. So any hardness in H_3 sits in instances with linearly dependent arguments (s ≤ 5) or with fewer exact combinations (e ≤ 2).

## 3. The cubic surface family (★)

In folder MultiplicativeComplexityThresholds the residual case of H_2 was put in the form

 (★) PQT = γT² + δT + uP + vQ + d, γuv ≠ 0, (P, Q, T) ≡ (P_0, Q_0, T_0) (mod m).

It was listed as OPEN, with reasons why standard methods seem not to apply. Here is the direct treatment.

**The hidden second product.** Put W := PQ − γT − δ (an integer). Then TW = PQT − γT² − δT, so (★) is equivalent to the H_2 system

 PQ = γT + W + δ, TW = uP + vQ + d.

Writing (★) as a single cubic hides the product TW. The two products have the shape of Lemma 1: each one equals an affine form in the arguments of the other.

**Theorem 4 (explicit bound for (★)). PROVED-informal.** Every integer solution of (★) satisfies T = 0, or W = 0, or

 min(|P|, |Q|) ≤ B := (|γ| + 1)(|u| + |v|) + √((|γ| + 1)|d| + |δ|).

*Proof.* If T ≠ 0 and W ≠ 0 then |T|, |W| ≤ |TW| = |uP + vQ + d|. So |PQ| ≤ |γ||T| + |W| + |δ| ≤ K(|u||P| + |v||Q| + |d|) + |δ| with K = |γ| + 1. If 0 < |P| ≤ |Q|, divide by |Q| and use |Q| ≥ |P|: |P| ≤ K(|u| + |v|) + (K|d| + |δ|)/|P|. Then x ≤ a + b/x implies x ≤ a + √b. The case |Q| < |P| is symmetric, and P = 0 or Q = 0 satisfies the bound trivially. □

**Algorithm.** The fibre P = π (π ≠ 0) is the hyperbola

 (πT − v)(πW − γv) = G(π), G(π) := uπ³ + dπ² + δvπ + γv².

*Check:* the left side is π²TW − γvπT − πvW + γv². Here π²TW = π²(uπ + vQ + d) = uπ³ + dπ² + πv(πQ), and πQ = γT + W + δ. So the left side equals uπ³ + dπ² + πv(γT + W + δ) − γvπT − πvW + γv² = uπ³ + dπ² + δvπ + γv² = G(π). The fibre Q = ρ is the same with u, v exchanged: H(ρ) := vρ³ + dρ² + δuρ + γu².

To decide (★):
- T = 0: the line uP + vQ + d = 0 with congruences (linear).
- W = 0: uP + vQ + d = 0, γT = PQ − δ. P is free in a residue class, Q is affine in P and T is quadratic in P: a polynomial congruence in one parameter, decided on residues.
- For each π ≡ P_0 (mod m) with |π| ≤ B: if π = 0, the parabola vQ = −(γT² + δT + d) with congruences. If G(π) ≠ 0, the finitely many factorisations of G(π). If G(π) = 0, two lines πT = v or πW = γv, each linear.
- Likewise for each ρ ≡ Q_0 with |ρ| ≤ B, using H(ρ).

**Theorem 5 (integral points are not Zariski dense). PROVED-informal.** Let U be the surface (★) over Z. Then U(Z) is the union of:
- the integral points on the curves Λ_T = {T = 0}, Λ_W = {W = 0}, Λ_P = {P = 0}, Λ_Q = {Q = 0};
- the integral points on the lines L1(τ) = {T = τ, P = v/τ}, L2(τ) = {T = τ, Q = u/τ}, L3(τ) = {P = v/τ, (v/τ)Q = γT + δ + γτ} and L4(τ) = {Q = u/τ, (u/τ)P = γT + δ + γτ}, for the rational roots τ of E(τ) = γτ³ + δτ² + dτ + uv;
- a finite, effectively computable set.

These curves are exactly the curves on U that are isomorphic to A¹ over Q.

*Proof.* By Theorem 4, a solution off Λ_T ∪ Λ_W lies on one of finitely many fibres P = π or Q = ρ. A fibre with π ≠ 0 and G(π) ≠ 0 is a hyperbola with nonzero right side, which has finitely many integral points. G(π) = 0 happens exactly when π = v/τ for a root τ of E, because E(v/π) = vG(π)/π³. Then the fibre splits into L1(τ) ∪ L3(τ), and similarly Q-fibres split into L2 ∪ L4. Substituting shows that the four lines lie on U exactly when E(τ) = 0. For the last sentence: a curve isomorphic to A¹ has polynomial coordinates P(s), Q(s), T(s). If none is constant, comparing degrees forces deg T = deg P + deg Q; then TT' = (uP + vQ + d)/γ, where T' = W/γ is the other root of the quadratic in T, forces T' ≡ 0, so the curve is Λ_W. If a coordinate is constant, the curve lies in a fibre, and the A¹-components of fibres are the curves listed. □

**What this corrects (KILLED).**
1. *"No fibration argument applies."* The fibres are finite, and Theorem 4 shows that only boundedly many fibres carry points off two explicit curves.
2. *The random-divisor heuristic.* That heuristic says: expect about Σ_τ d(E(τ))/|τ| ≍ (log N)² solutions of height ≤ N, so infinitely many for every locally solvable instance, "as for sums of three cubes". It is false for (★). Its mistake is to treat the event (πT − v) | E(T) as random with probability about 1/|πT|. In fact π³E(T) ≡ vG(π) modulo πT − v, a constant. So for fixed π the event forces |πT − v| ≤ |vG(π)| (unless G(π) = 0). Theorem 5 shows that the solutions off the special curves are finite. The analogy with three cubes is KILLED.
3. *Vieta descent.* It was not needed. The decisive coordinate is W = γT', the other root of the quadratic in T. With T and W in hand, the problem is a pair of products of independent coordinates.

**Geometry (for orientation only; computed by hand once, not re-checked, not used in any proof).** The closure of (★) in P³ is a cubic surface. It has A₁ singularities at [1:0:0:0] and [0:1:0:0] (local equation QT − uW_0² + … and PT − vW_0² + …, where W_0 is the homogenising coordinate). The boundary at infinity is a triangle of lines. On the minimal resolution the boundary is a cycle of five rational curves with self-intersections (−1, −2, −1, −1, −2), and D² = 3. So U is an affine log Calabi–Yau surface with maximal boundary (charge 12 − D² − 5 = 4). It has four conic fibrations, T, W, P, Q, all with split hyperbolas as general fibres. Over C, (★) has the monomial shape of the Painlevé IV monodromy cubic x₁x₂x₃ + x₁² + (linear) = 0, a cubic with one square term, in the list of van der Put and Saito (QUOTED; table re-read; the exact parameter match was not checked).

## 4. The test family F_n: decided, and the integral Hasse principle fails

 F_n: PQT = T² + P + Q + n, P ≡ Q ≡ T ≡ 2 (mod 5).

**Local solvability. PROVED-informal.** F_n has a solution in Z_p for all p, satisfying the congruence, if and only if 5 | n. *Proof.* Reducing mod 5 gives 8 ≡ 8 + n, so 5 | n is necessary. If 5 | n: for Q, T ∈ 2 + 5Z_5 we have QT − 1 ≡ 3, a unit, so P = (T² + Q + n)/(QT − 1) ∈ Z_5, and P ≡ (4 + 2)/3 = 2. For p ≠ 5 take T = 0 and P = −Q − n. Real points are clear. □

**Decision for F_n. PROVED-informal.** Here W = PQ − T ≡ 2 (mod 5), so |T|, |W| ≥ 2, and |PQ| = |T + W| ≤ |TW| = |P + Q + n|. With 2 ≤ |P| ≤ |Q| this gives (|P| − 2)|P| ≤ |n|. So, using the P ↔ Q symmetry, every solution has P = k with k ≡ 2 (mod 5) and |k|(|k| − 2) ≤ |n|. Then

 (kT − 1)(kW − 1) = G(k) = k³ + nk² + 1,

where both factors are ≡ 2k − 1 (mod 5k), and Q = (T + W)/k must be an integer ≡ 2 (mod 5).

**Hand table** (k = 2 needs both factors ≡ 3 mod 10; k = −3 needs both ≡ 8 mod 15; k = 7 needs both ≡ 13 mod 35):

| n | admissible k | G(k) | result |
|---|---|---|---|
| −10 | 2, −3 | −31; −116 = −2²·29 | divisors of −31 are ≡ 1, 9 (mod 10); divisors of 116 are ≡ ±1, ±2, ±4 (mod 15), never 8: **no solution** |
| −5 | 2, −3 | −11; −71 | ≡ 1, 9 (mod 10); ±1, ±71 ≡ 1, 14, 11, 4 (mod 15): **no solution** |
| 0 | 2 | 9 = 3·3 | T = W = 2, Q = 2: (P, Q, T) = (2, 2, 2); check 8 = 4 + 2 + 2 + 0 |
| 5 | 2, −3 | 29; 19 | ≡ 1, 9 (mod 10); ±1, ±19 ≡ 1, 14, 4, 11 (mod 15): **no solution** |
| 10 | 2, −3 | 49 = (−7)(−7) | −7 ≡ 3 (mod 10): T = W = −3, Q = −3; check 2·(−3)·(−3) = 18 = 9 + 2 − 3 + 10 |
| 15 | 2, −3 | 69 = 3·23 | T = 2, W = 12, Q = 7; check 28 = 4 + 2 + 7 + 15 |
| 20 | 2, −3 | 154 = (−7)(−22) at k = −3 | T = 2, W = 7, Q = −3; check (−3)(−3)(2) = 18 = 4 − 3 − 3 + 20 |
| 25 | 2, −3 | 109; 199 (both prime) | ≡ 1, 9 (mod 10); 1, 4, 14, 11 (mod 15): **no solution** |
| 30 | 2, −3 | 129 = 3·43 | T = 2, W = 22, Q = 12; check 48 = 4 + 2 + 12 + 30 |
| 35 | 2, −3, 7 | 149; 289 = 17²; 2059 = 29·71 | ≡ 1, 9 (mod 10); 1, 2, 4, 14, 13, 11 (mod 15); 1, 29, 34, 6 (mod 35): **no solution** |

(Rows with a solution show one solution only. Primality of 11, 19, 29, 31, 71, 109, 149, 199 is by trial division up to the square root.)

**Corollary 6. PROVED-informal.** F_n is locally solvable everywhere for n ∈ {−10, −5, 5, 25, 35} but has no integer solution. So the integral Hasse principle with congruence conditions fails for (★), already for |n| ≤ 35.

Whether these failures are explained by a Brauer–Manin obstruction is **OPEN**. A partial computation (CONDITIONAL on Pic(U_Q̄) being generated by the classes ℓ_i = [L1(τ_i)] with the single relation ℓ_1 + ℓ_2 + ℓ_3 = 0, which follows from div(X) = Σ L1(τ_i) for X = TP − v and the fibre relations, and on U having no nonconstant units) gives Br_1(U)/Br_0 ≅ H¹(Q, Pic U_Q̄). That group is Z/3 when E is irreducible with cyclic Galois group, and 0 in the other cases. For n = 5 and n = 25, E(T) = T³ + nT + 1 is irreducible with discriminant −4n³ − 27 < 0, so its Galois group is S₃ and the algebraic part would be trivial. The transcendental part was not computed. Since (★) is decidable, this question is now about arithmetic, not decidability.

## 5. Neighbouring strata of Q_2

**Proposition 7 (binary-form strata). PROVED-informal.** Consider Q_2 instances in four unknowns (on a lattice coset) of the form B_1(p, q) + λ_1(p, q, r, t) = 0, B_2(r, t) + λ_2(p, q, r, t) = 0, with B_1, B_2 nondegenerate binary quadratic forms and λ_i affine. If each B_i is split over Q (a product of two rational linear forms) or definite, the instance is decidable.

*Proof.* Complete squares or factor, and shift rationally to remove from λ_1 the p, q terms and from λ_2 the r, t terms. A split form gives |p'|, |q'| ≤ |λ_1|/ε unless a factor vanishes (then one quadric remains, decided by Grunewald–Segal). A definite form gives |p|, |q| ≪ |λ_1|^{1/2}. Chaining the two inequalities as in Lemma 1 bounds min(|p'|, |q'|), or bounds p and q outright in the definite case. Fixing a bounded coordinate leaves one quadratic equation. □

**Residual (OPEN).** At least one B_i is indefinite and anisotropic over Q, for example pq = λ_1(r, t), r² − 2t² = λ_2(p, q). The bound fails: |r² − 2t²| ≤ C(|r| + |t|) holds for all lattice points in a strip around the line r = √2 t. This "product × Pell" shape costs 3 products, so it lies in H_3.

## 6. Q_2 in general

**Map (statuses as labelled).**
- N ≤ 3 unknowns (after Lemma 0.1 of MultiplicativeComplexityThresholds removes linear equations): curves of genus ≤ 1, finite sets, or a single quadric. Decidable (QUOTED: Baker–Coates, genus-0 algorithms, Grunewald–Segal).
- N = 4, both quadratic parts split of rank ≤ 2: this is H_2. Decidable (Theorem 2).
- N = 4, binary-form strata of Proposition 7: decidable when both forms are split or definite. The product × Pell residual is OPEN.
- N = 4, Markoff-type surfaces (for instance w = xy, x² + y² + z² − wz = k): decidable by Vieta descent to finitely many fundamental solutions (QUOTED, classical; congruences are handled because orbits are finite mod m).
- N = 4, general pencils: affine del Pezzo surfaces of degree 4 minus their anticanonical boundary at infinity (log K3). **OPEN.** The integral Hasse principle fails in general, and the Brauer–Manin obstruction is not the only one (Harpaz, arXiv:1511.01285, abstract re-read: his log K3 surfaces with trivial geometric Picard group, complements of a 5-cycle of (−1)-curves in a quintic del Pezzo surface, have non-dense integral points and obstructions beyond Brauer–Manin; Lyczak, arXiv:2005.14013, abstract re-read). Corollary 6 gives elementary examples of the failure.
- Large N, nonsingular leading pencil: **decidable on an explicit generic stratum**, CONDITIONAL on Birch's theorem in its inhomogeneous form (homogeneous statement re-read in Myerson, arXiv:1512.06003, Theorem 1.1, quoting Birch, Proc. Roy. Soc. A 265 (1962); the extension to polynomials with given leading forms is standard, QUOTED, not re-read).

 **Theorem 8.** Let f_1, f_2 ∈ Z[x_1, …, x_N] have quadratic parts F_1, F_2. Let W ⊂ P^{N−1} be the locus where the Jacobian of (F_1, F_2) has rank < 2. Assume:
 (i) N − 1 − dim W > 12 (Birch's condition for R = 2, d = 2);
 (ii) V = {f_1 = f_2 = 0} ⊂ A^N_Q is smooth;
 (iii) either some real combination of F_1, F_2 is definite, or F_1 = F_2 = 0 has a nonsingular real zero.
 Then integer solvability is decidable on this stratum, and conditions (i)–(iii) are computable (elimination, Gröbner bases, Tarski–Seidenberg).

 *Proof sketch.* If a real combination is definite, V(R) is bounded: enumerate. Otherwise Birch's asymptotic N(P) = 𝔍𝔖P^{N−4} + o(P^{N−4}) holds in a box around a nonsingular real zero of the cone, with 𝔍 > 0. Then 𝔖 > 0 if and only if every σ_p > 0. Since V is smooth, σ_p > 0 if and only if V(Z_p) ≠ ∅. By the absolute convergence in Birch's proof, σ_p > 0 for all p beyond an effective bound. For the finitely many remaining p, Hensel's lemma reduces the question to a finite search mod p^k. So: integer point ⇔ all local points ⇔ a finite computation. (The effectivity of the bound on p rests on the explicit constants in Birch's method: CONDITIONAL in that sense.)

- **Why genericity cannot reach H_2.** For H_2 the leading forms are F_1 = pq and F_2 = rt in four unknowns. Their Jacobian (q, p, 0, 0; 0, 0, t, r) has rank < 2 exactly on the two lines {p = q = 0} and {r = t = 0}, so dim W = 1 and N − 1 − dim W = 2, far below 13. The pencil λpq + μrt has two members of rank 2: it is the most degenerate stratum. H_2 was decided by the opposite mechanism. Products of independent coordinates force one factor to be small (Lemma 1), whereas the circle method needs high rank everywhere in the pencil.
- Between these: 5 ≤ N ≤ 12 general pencils, and degenerate pencils with members of rank 3 or 4, are **OPEN** in general.

## 7. Recognised open problems at low levels

**Proposition 9. PROVED-informal (reductions).**
(a) **Sums of three cubes lie in H_4** (this improves the bound H_5 of folder BilinearUsesAndIsotopes, Theorem 1.7(c)). With σ = x + y + z, products p_1 = σ·σ, p_2 = σ·p_1, p_3 = (x + y)·(y + z), p_4 = p_3·(z + x), and the linear row p_2 − 3p_4 = k. This works by the identity (x + y + z)³ − 3(x + y)(y + z)(z + x) = x³ + y³ + z³. *Check:* (x+y)(y+z)(z+x) = σe_2 − e_3 and σ³ = Σx³ + 3σe_2 − 3e_3. Sums of three cubes also lie in Q_3: m = x² − xy + y², c = z², (x + y)m + zc = k.
(b) **The congruent number problem lies in H_4 and in Q_3.** n is congruent if and only if X² + nY² = Z² and X² − nY² = W² have an integer solution with Y ≠ 0 (classical: x² ± n both rational squares; QUOTED, standard). H_4: Y = (2a − 1)(3b − 1) (nonvanishing, Lemma 0.6 of MultiplicativeComplexityThresholds), S = Y·Y, (Z − X)(Z + X) = nS, (X − W)(X + W) = nS. Q_3: the two quadrics plus Y = (2a − 1)(3b − 1). Its decidability is open unconditionally. Tunnell's criterion decides it assuming the Birch–Swinnerton-Dyer conjecture for the curves y² = x³ − n²x (QUOTED).
(c) **Markoff-type equations lie in H_3:** x² + y² + z² − xyz = p_2 + p_3 − 2p_1 with p_1 = y·z, p_2 = x·(x − p_1), p_3 = (y + z)·(y + z). They are decidable (Vieta descent; QUOTED, classical). Mordell curves y² = x³ + k also lie in H_3 (x·x, x·x², y·y) and are decidable (Baker; QUOTED).
(d) **Egyptian fractions are not candidates.** 4xyz = n(xy + yz + zx) is 2 products (p_1 = xy, p_2 = z(4p_1 − nx − ny), row p_2 = np_1). With signs allowed it is always solvable (for n ≡ 1 mod 4, m = (n − 1)/4: 4/n = 1/(m + 1) + 1/(m(m + 1)) − 1/(nm); for n ≡ 3 mod 4 and even n there are similar identities). With positivity each instance is a finite search (the smallest denominator is ≤ 3n/4). So Erdős–Straus is a "is the answer always yes" question, not an undecided decision problem.

So the frontier is now:

 H_1, H_2 decidable; H_3 OPEN, with no recognised open problem known inside it; H_4 contains sums of three cubes and congruent numbers.

Whether three cubes or congruent numbers fit in H_3, or in Q_2, is **OPEN**.

## 8. Consequences for other folders

- MultiplicativeComplexityThresholds, Theorem 4(d) (OPEN) is superseded by Theorems 2 and 4 here, and its §5 gap becomes 3 ≤ m*(H) ≤ 107. Its "why standard methods fail" items 4–5 and the "integral Hasse principle" item should be read together with Section 3: the size method applies once W is restored.
- BilinearUsesAndIsotopes, Theorem 1.7(d) (H_2 OPEN) is now decidable. Theorem 1.9(c) ("ONE_k(B) for k ≥ 2 requires deciding H_2") no longer marks a barrier. For maps with subrank 2 (quaternion orders, the cross product), ONE_1 is bounded below only by a decidable problem, and its status is OPEN with no known hardness.
- Theorem 1.7(c) there: three cubes now in H_4 (Proposition 9(a)).
- The topological translation (C_c ≡ Q_c) is unaffected: C_2 = Q_2 contains H_2, which is decidable, but Q_2 itself remains OPEN at N = 4.

## 9. Sources

- Repository folders MultiplicativeComplexityThresholds (§0, §2 re-read) and BilinearUsesAndIsotopes (Part 1, Lemma 1.6 and Theorems 1.7–1.9 re-read).
- C. L. Siegel (1972); F. Grunewald, D. Segal, Math. Proc. Camb. Phil. Soc. 89 (1981): single quadratic equations (QUOTED, not re-read).
- A. Baker, J. Coates, Proc. Camb. Phil. Soc. 67 (1970): integral points on genus 1 curves (QUOTED, not re-read).
- B. J. Birch, *Forms in many variables*, Proc. Roy. Soc. A 265 (1962), through the statement in S. L. R. Myerson, *Quadratic forms and systems of forms in many variables*, arXiv:1512.06003, Theorem 1.1 and Theorem 1.2 (re-read).
- Y. Harpaz, *Geometry and arithmetic of certain log K3 surfaces*, arXiv:1511.01285 (abstract re-read).
- J. Lyczak, *Order 5 Brauer–Manin obstructions to the integral Hasse principle on log K3 surfaces*, arXiv:2005.14013 (abstract re-read).
- M. van der Put, M.-H. Saito, *Moduli spaces for linear differential equations and the Painlevé equations*, Ann. Inst. Fourier 59 (2009), arXiv:0902.1702 (table of monodromy cubics re-read).
- J. Tunnell, Invent. Math. 72 (1983) (QUOTED, not re-read).
