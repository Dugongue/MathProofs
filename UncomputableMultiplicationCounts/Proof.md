# Counting multiplications over rings and fields: what is uncomputable, what is decidable

Informal written proofs. No computer search is used in any proof. Every claim carries a status label:
PROVED (informal, complete here) / CONDITIONAL on a named result / QUOTED (a published theorem used without re-deriving it; "from memory" where the text was not re-read) / PRIOR ART (source) / OPEN / KILLED.

## 0. Conventions

**Tensor rank.** For a commutative ring A and T in A^{a x b x c}, R_A(T) is the least r with T = sum_{t<=r} u_t (x) v_t (x) w_t, all vectors over A. For a field K this is the least number of multiplications in a bilinear program over K computing the c bilinear forms sum_{i,j} T_{ijk} x_i y_j (classical; see Shitov 2016, Sect. 3, and Buergisser–Clausen–Shokrollahi, Ch. 14).

**Symmetric rank.** For a field F and a symmetric tensor S, srank_F(S) is the least number of tensors v (x) v (x) v, v in F^n, whose span contains S (Shitov's convention: coefficients allowed). In characteristic 0 this is the Waring rank, with coefficients, of the associated cubic form.

**Commutative multiplicative complexity.** For a ring A (Z, or a field), a straight-line program over A uses inputs x_1..x_n, constants from A (free), addition, subtraction, multiplication by constants (free), and non-scalar multiplications (counted). No divisions unless stated. L_A(F) is the least number of non-scalar multiplications computing every member of the finite set F of polynomials.

**Normal form for quadratic outputs (PROVED, classical).** Let F consist of homogeneous quadratic forms with coefficients in A. Then L_A(F) is the least l for which there are A-linear forms u_1, v_1, ..., u_l, v_l with F contained in the A-span of u_1v_1, ..., u_lv_l.
*Proof.* Write every intermediate result g as g_0 + g_1 + g_2 + (higher), by homogeneous degree. Inputs and constants have g_2 = 0. A linear step acts linearly on the degree-2 parts. A product gate c = a*b has c_2 = a_0 b_2 + a_1 b_1 + a_2 b_0, with a_0, b_0 in A. By induction every g_2 lies in the A-span of the products a_1 b_1 over the product gates so far. An output f equals its own degree-2 part, so f is an A-combination of l products of A-linear forms; absorb the coefficients into the u's. The converse is immediate. QED.
Over an infinite field, allowing divisions does not lower L for quadratic outputs (Strassen, "Vermeidung von Divisionen", 1973; QUOTED from memory via BCS Ch. 7 and 14).

**(BB).** "Z is existentially (Diophantine) definable in Q." This has been claimed recently (2026). It is used below only as a named hypothesis; nothing here depends on, or vouches for, its proof.

---

## 1. What was already known

| Statement | Status |
|---|---|
| For integral domains R in S and polynomials over R, one computes a tensor T over R and r with: R_S(T) <= r iff the system has a solution in S. Hence "R_S(T) <= r" is polynomial-time equivalent to solvability over S. | PRIOR ART: Shitov, "How hard is the tensor rank?", arXiv 1611.01559, Thms 2, 3. |
| Tensor rank over Z is undecidable (answering Gonzalez–Ja'Ja' 1980, phrased there as bilinear complexity). | PRIOR ART: Shitov, Cor. 4. |
| Tensor rank over a field F is equivalent to the existential theory of F. | PRIOR ART: Schaefer–Stefankovic, "The complexity of tensor rank", arXiv 1612.04338, Thm 1.1. |
| Symmetric rank over any field F with \|F\| >= 9 admits the same reduction (rank of T plus 4.5(n^2+n)). | PRIOR ART: Shitov, Sect. 6, eq. (3). |
| Rank-three matrix completion over commutative rings R in S is equivalent to solvability over S. | PRIOR ART: Shitov, Thm 7, Cor. 12. |
| "Tensor and symmetric tensor rank over Q are undecidable." | Stated as Conjecture 13.3 by Hillar–Lim, "Most tensor problems are NP-hard", arXiv 0911.1393. They note that H10 over Q is open. |
| Multi-output commutative multiplicative complexity of bilinear forms over a field K: L_K(f_0, x_{r_1}y_{c_1}, ..., x_{r_b}y_{c_b}) = b + (minimum completion rank), where f_0 = x^T A_0 y. Hence deciding L_Q(F) <= l is equivalent to H10(Q). Every circuit-size measure over Q with free rational constants reduces to H10(Q). | PRIOR ART: earlier notes in this collection (the one on the smallest arithmetic circuit, problem 10 of a list of thirty), building on the slice substitution of Ja'Ja', Derksen and Shitov. Re-proved in Sect. 5 for completeness. |
| Over Q, conditional on a Diophantine definition of Z: a fixed format, a fixed threshold r and one moving integer entry make "R_Q(T) = r" halting-complete. The same holds for multi-output L_Q. | PRIOR ART: earlier packages in this collection (TensorHaltingThresholds, Rank.md; and the problem-10 note). |
| Tensor rank over every infinite finitely generated integral domain (Z, rings of integers O_K, F_p[t]) is Sigma_1-complete. | PRIOR ART: earlier package in this collection (MaskedMatrixMultiplicationRank, Theorem A), from Shitov with Koymans–Pagano and Demeyer. |

**Consequence (CONDITIONAL on (BB); a one-line combination of prior art).** Under (BB), H10(Q) is undecidable. So, by Shitov's Theorems 2 and 3 and Section 6, tensor rank over Q, symmetric (Waring) rank over Q, and multi-output L_Q of sets of bilinear forms are all uncomputable. In particular, Hillar–Lim Conjecture 13.3 holds under (BB). Unconditionally, each of these problems is computably equivalent to H10(Q).

The results below are the parts not found in the sources read.

---

## 2. A single fixed threshold over Z (unconditional)

**Theorem 1 (PROVED, modulo Shitov's Theorem 2 and the DPRM theorem).** There is an integer r_0 such that no algorithm decides, for T in Z^{r_0 x r_0 x r_0}, whether R_Z(T) <= r_0. For the ring of integers O_K of any number field K, the same holds in a fixed padded format N_0 x N_0 x M_0 with a fixed threshold. This part is CONDITIONAL on the QUOTED theorem of Koymans–Pagano (2024) that Z is Diophantine in O_K.

Equivalently, there is a fixed number r_0 such that no algorithm decides whether r_0 integer bilinear forms in r_0 + r_0 variables can be computed by a bilinear program over Z with r_0 multiplications.

This settles, over Z and O_K, the question whether the decidable thresholds {r : "R <= r" decidable} form a finite initial segment. Earlier variable-format reductions let the threshold grow with the instance. Over Q the corresponding statement is CONDITIONAL on (BB) and was already known (Sect. 1).

**Lemma 1.1 (padding and cores over a PID; PROVED).** Let D be a principal ideal domain.
(a) Embedding T into a larger format by zero padding does not change R_D.
(b) Let T in D^{a x b x c}. Let M_1 be the saturation in D^a of the span of the mode-1 fibres of T, and similarly M_2, M_3. Each M_i is free, of rank m_i equal to the corresponding flattening rank. In bases of the M_i, T becomes a core T' in D^{m_1 x m_2 x m_3}, with R_D(T') = R_D(T). For D = Z the core is computable from T (Hermite normal form).
(c) Without the PID hypothesis, (a) still holds for every commutative ring.
*Proof.* (a), (c): Projection onto the original coordinates sends a decomposition of the padded tensor to one of T, and conversely. (b): A saturated submodule of D^a is a direct summand, since the quotient is finitely generated and torsion-free, hence free. Let pi_1 be the projection onto M_1 along a complement, and define pi_2, pi_3 similarly. Then (pi_1 (x) pi_2 (x) pi_3)T = T. Applying the projections to any decomposition of T gives a decomposition of the same length inside M_1 (x) M_2 (x) M_3. The inclusion maps go back. QED.

For O_K, which need not be a PID, Theorem 1 is stated only in a fixed padded format N_0 x N_0 x M_0 (see the proof). The cube refinement for O_K is not claimed.

**Lemma 1.2 (bounded instances; PROVED by inspection of Shitov's construction).** Let F be a finite set of polynomials over a domain R, with one variable z among its variables. For a in R, put F_a = F together with z - a. Shitov's construction (Sect. 4, Def. 10, and Sect. 5) applied to F_a produces a tensor T_a in R^{H_a x H_a x (1+l_a)} and threshold l_a + 3, where |H_a| and l_a are bounded independently of a.
*Proof.* In Shitov's notation Gamma(F_a) = Gamma(F) together with Gamma(z - a). Order the monomials of z - a as z, then -a. Then Gamma(z - a) consists of Gamma(z) = {+-1, +-z}, Gamma(-a) = {+-1, +-a}, the partial sums {0, +-z, +-(z-a)}, and the +-x_i, already in Gamma(F). So |Gamma(F_a)| <= g := |Gamma(F)| + 9. The index set H_a consists of triples in Gamma(F_a)^3 with a coordinate equal to +-1, so |H_a| <= g^3. The number l_a of blank entries of the incomplete matrix B(F_a) is at most |H_a|^2 <= g^6. The coefficient a enters only as entries of B(F_a) (products and sums of elements of Gamma), never as a size. QED.

*Proof of Theorem 1.* By the DPRM theorem and Lagrange's four-square theorem there is a polynomial U(z, y_1, ..., y_nu) with integer coefficients such that P = {a in N : U(a, y) = 0 has a solution y in Z^nu} is undecidable. Apply Lemma 1.2 with R = S = Z and F = {U}. By Shitov's Theorem 2 (R = S = Z), a is in P iff R_Z(T_a) <= l_a + 3. Pad every T_a to the fixed format N_0 x N_0 x M_0 with N_0 = g^3 and M_0 = 1 + g^6 (Lemma 1.1(a)). The thresholds l_a + 3 take finitely many values, all at most R_max = g^6 + 3, and a -> (T_a, l_a) is computable. If "R_Z(T) <= r" were decidable on the fixed format for every r <= R_max, then P would be decidable. So for some r_0 <= R_max it is undecidable on the format N_0 x N_0 x M_0. Finally, apply Lemma 1.1(b) to any input of that format. If a flattening rank exceeds r_0 the answer is "no". Otherwise the core, padded to r_0 x r_0 x r_0, has the same rank. This reduces the fixed-format problem to the cube format r_0 x r_0 x r_0.
For O_K: by Koymans–Pagano there is a polynomial D(t, w) over Z with t in Z iff D(t, w) = 0 for some w in O_K^k. Replace U by the system {U(z, y)} together with {D(y_i, w^{(i)}) : i <= nu}, which has one equation per variable block, and use R = S = O_K, a computable domain. The rest is unchanged, in the fixed format N_0 x N_0 x M_0. QED.

**Remarks.**
- The proof does not identify r_0. It shows r_0 <= R_max for an explicit R_max depending on a fixed universal polynomial, astronomically large and not computed here. A constructive choice would follow from "R_Z(T (+) e(x)e(x)e) = R_Z(T) + 1". Over fields this is a known case of the direct-sum question (Ja'Ja'–Takche), but over Z the available argument passes through a field and fails, because R_Z and R_Q differ. OPEN.
- Lower bound: r_0 >= 2, because "R_Z(T) <= 1" is decidable. T has rank <= 1 over Z iff it has rank <= 1 over Q. Indeed T = c * u(x)v(x)w with u, v, w primitive integer vectors, and then c is an integer by Gauss's lemma applied to the content. The least r_0, and the least format, are OPEN.
- Over Q, a pencil format 2 x b x c is decidable: the rank of a pencil over an infinite field is given by its Kronecker invariants and the factorisation pattern of the invariant divisors (Grigoriev; Ja'Ja'; BCS Ch. 19; QUOTED from memory), all computable over Q. So any fixed undecidable format over Q has all three sides >= 3.

---

## 3. A single quadratic form: decidable over Q and over Z

**Theorem 2.**
(a) (PROVED) Let K be a field of characteristic not 2 and f a quadratic form over K of rank n and Witt index w. Then L_K(f) = n - w.
(b) (PROVED, using Hasse–Minkowski) L_Q(f) is computable, and L_Q(f) = max over all places v of L_{Q_v}(f).
(c) (CONDITIONAL on the QUOTED lattice facts listed in the proof) For an integral quadratic form f (integer coefficients), L_Z(f) is computable. Moreover L_Z(f) <= ell iff f is represented by the form h_ell = y_1z_1 + ... + y_ell z_ell over R and over every Z_p. Only primes p dividing 2 disc(f) need to be checked beyond the rational condition. Always L_Q(f) <= L_Z(f) <= rank(f).
(d) (PROVED) Consequently, the least number of multiplications for a single quadratic polynomial over Q (constants free) is computable. Its inhomogeneous parts are free. Any single-output undecidability theorem for multiplication counts must therefore use degree >= 3.

Examples: L_R(f) = max(n_+, n_-) and L_C(f) = ceil(n/2). Over Q, L_Q(x_1^2 + ... + x_n^2) = n. Over F_q, L = ceil(n/2), except n/2 + 1 for an even-rank nonsplit form.

*Proof of (a).* By the normal form, L_K(f) is the least ell with f = sum_{i<=ell} u_i v_i. Equivalently, f = h_ell o A for a linear map A : K^n -> K^{2 ell}, x -> (u_i(x), v_i(x)). The form h_ell is ell copies of the hyperbolic plane, ell H.
- Reduction to nondegenerate f: if r lies in the radical of the polar form, then f(r) = 0 and f(x + r) = f(x). So f factors through V/rad, and the restriction to a complement of rad has the same rank, Witt index and complexity.
- Lower bound. Let f be nondegenerate and f = h_ell o A. If Ax = 0 then f(x + y) = f(y) for all y, so x lies in the radical; hence A is injective. The image AV is a nondegenerate subspace, so ell H = f _|_ g with dim g = 2 ell - n. A totally isotropic subspace I of f _|_ g satisfies dim I <= dim(I cap V) + dim g <= w + 2 ell - n. Since ell H has Witt index ell, ell <= w + 2 ell - n, so ell >= n - w.
- Upper bound. f = wH _|_ f_an with dim f_an = n - 2w. Each hyperbolic plane yz is one product. Diagonalise f_an = sum a_i x_i^2 = sum (a_i x_i) x_i, using n - 2w products. In total w + (n - 2w) = n - w. QED.

*Proof of (b).* The rank is computable. Isotropy over Q is decidable by Hasse–Minkowski, and an isotropic vector is then found by search, so hyperbolic planes can be split off one at a time and w is computable. For the local-global formula: L_Q(f) <= ell iff f is represented by ell H over Q (proof of (a)). Representation of forms by forms over Q holds iff it holds over every Q_v (Hasse–Minkowski with Witt cancellation; QUOTED, classical). QED.

*Proof of (c).* By the normal form over Z (Sect. 0, which needs no division), L_Z(f) is the least ell with f = sum u_i v_i over Z.
- Reduction: the radical of the polar form intersected with Z^n is saturated, so after a unimodular change of variables f is a nondegenerate form in rank(f) variables. Fixing the remaining variables to 0 or substituting them shows that the complexity is unchanged.
- Hence L_Z(f) <= ell iff the even lattice (Z^n, b_f), with b_f(x, y) = f(x+y) - f(x) - f(y), is represented, necessarily injectively, by the even unimodular lattice U^ell of signature (ell, ell).
- QUOTED facts:
  - (i) a lattice represented by M locally at every place is represented by some lattice in the genus of M (O'Meara, Introduction to Quadratic Forms, Ch. X; from memory);
  - (ii) an even unimodular indefinite lattice is determined by its rank and signature (Milnor–Husemoller), so the genus of U^ell has one class;
  - (iii) representability over Z_p is decided modulo a computable power of p (Hensel-type lemma for representations; O'Meara Ch. IX, Kitaoka Ch. 5; from memory).
- Together these give the stated local-global criterion and an algorithm: test ell = L_Q(f), L_Q(f)+1, ..., up to rank(f).
- For p not dividing 2 disc(f): the lattice is unimodular at p. If V_p(f) embeds in V_p(ell H) with orthogonal complement U', then U' carries a unimodular lattice K_p, and L_p _|_ K_p is a unimodular lattice on V_p(ell H) with the right discriminant. It is therefore isometric to U^ell_p, since odd unimodular Z_p-lattices are classified by rank and discriminant. So such primes impose nothing beyond the rational condition.
- The bound L_Z(f) <= rank(f) comes from f = sum_i x_i (sum_{j>=i} a_ij x_j) in reduced variables. The bound L_Q(f) <= L_Z(f) is trivial. QED.

Whether L_Z(f) > L_Q(f) occurs for some f is OPEN. It is excluded for binary forms by Gauss's lemma: a binary form that factors over Q factors over Z.

*Proof of (d).* For f = f_2 + f_1 + f_0, compute f_2 optimally and add f_1 + f_0 for free. For the lower bound, apply the normal form to the degree-2 part, which equals f_2. With divisions, shift to a point where the denominators do not vanish; the degree-2 part after the shift is still f_2 (Strassen; QUOTED). QED.

---

## 4. Border rank over Q is decidable, for the topological notions

**Theorem 3 (PROVED).** Let T be a rational tensor.
(a) Zariski: the least r such that T lies in the Zariski closure of {rank_Q <= r} equals the complex border rank of T, and is computable.
(b) Euclidean: the least r such that T is a real limit of rational tensors of rational rank <= r equals the real border rank, and is computable.
(c) p-adic: the same holds with the Q_p-border rank, which is also computable.
*Proof.* Let phi_r be the polynomial map (u_t, v_t, w_t)_{t<=r} -> sum u_t (x) v_t (x) w_t.
- (a) Q^N is Zariski dense in affine space and phi_r is continuous, so the closure of phi_r(Q^N) contains phi_r(closure of Q^N), the whole complex image. Hence the closure is the secant variety sigma_r. Membership of a rational point in sigma_r is decided by elimination (Groebner bases).
- (b) Q^N is dense in R^N, so the real closure of phi_r(Q^N) equals the closure of phi_r(R^N). Membership of T in it is a first-order statement over R, decidable by Tarski–Seidenberg.
- (c) The same argument with Q dense in Q_p, and decidability of the theory of Q_p (Ax–Kochen–Ershov, Macintyre; QUOTED). QED.

*Caution (the claim in the problem list, half KILLED).* The algebraic notion of border rank over Q, defined by approximations over Q[eps], is different. It is not the complex border rank: a 2 x 2 x 2 rational tensor with Cayley hyperdeterminant 2 has rational algebraic border rank 3. Here "rank <= 2 in the limit" would need sqrt 2, while the Euclidean border rank is 2. Its decidability is OPEN. It is computably enumerable, and plausibly decidable relative to H10(Q) through the existential theory of Q((t)) (not checked).

---

## 5. Unconditional undecidability over rational function fields

**Lemma 5.1 (slice substitution for commutative products; PROVED, any field K).** Let A_0 be a p x q matrix over K vanishing on b blank positions (r_j, c_j), and let mr_K(A_0) be the least rank of a completion over K. For F = {x^T A_0 y, x_{r_1}y_{c_1}, ..., x_{r_b}y_{c_b}}, L_K(F) = b + mr_K(A_0).
*Proof.*
- Upper bound: compute the b monomials and the mr rank-one terms of a minimal completion; f_0 is then a linear combination.
- Lower bound: by the normal form, F lies in W = span{P_1, ..., P_m}, where P_i = u_i v_i. The b monomials are independent, so some at most m - b of the P_i span W modulo them. Thus x^T A y = sum_{i in I} alpha_i P_i for a completion A and |I| <= m - b.
- Take polar forms. That of x^T A y has matrix [[0, A], [A^T, 0]], of rank 2 rank(A). That of u v has rank <= 2. This holds in every characteristic. So rank(A) <= m - b. QED.
(This is the argument of the earlier problem-10 note; the underlying slice substitution is due to Ja'Ja', Derksen and Shitov.)

**Theorem 4 (CONDITIONAL on the QUOTED undecidability of H10 for the listed fields, with coefficients in the listed rings).** For each of the following pairs (field S, coefficient ring R), the three problems listed below are undecidable, unconditionally on the arithmetic of Q:
- (Q(t), Z[t]) and (R(t), Z[t]): Denef 1978, for K(t) with K formally real;
- (F_q(t), F_q[t]): Pheidas 1991 for odd q, Videla 1994 for even q;
- (C(t_1, t_2), Z[t_1, t_2]): Kim–Roush 1992.

The three problems, all for inputs with entries in R:
- (i) tensor rank over S;
- (ii) symmetric rank over S;
- (iii) the least number of multiplications L_S(F) needed to compute a given set F of bilinear forms, with all constants of S free.
*Proof.* (i) is Shitov's Theorem 2 with R in S. (ii) follows from Shitov's eq. (3), since |S| >= 9. (iii) follows from Shitov's Corollary 12 (completion of rank three over the commutative ring S) and Lemma 5.1. The H10 results are QUOTED from memory: Denef, Trans. AMS 242 (1978); Pheidas, Invent. Math. 103 (1991); Videla, Proc. AMS 120 (1994); Kim–Roush, J. Number Theory 42 (1992). QED.

So "the least number of multiplications is uncomputable" is already a theorem over the characteristic-zero field Q(t), with rational-polynomial constants free. Over Q itself it is equivalent to H10(Q). Over R, C and every finite field it is decidable (Sect. 7).

The fixed-threshold refinement of Theorem 1 over these fields is not claimed. It would need a parametric universal family over S in which the parameter enters as a coefficient; this was not checked against the cited proofs.

---

## 6. What remains open, with the exact obstacles

**6.1 Counting additions as well (OPEN).** Target: the least number of +, -, x gates, with constants free, is uncomputable over Q under (BB). The set {(F, s) : size(F) <= s} reduces to H10(Q) (earlier problem-10 note), so only hardness is missing. Obstacles:
- In the reduction instance (Lemma 5.1 applied to Shitov's matrix), a yes-witness uses b + 3 products. Its 6 linear forms are dense of length |H|, costing about 6|H| linear gates. A no-instance needs only b + 4 products. The gap of one multiplication is swamped unless one proves that every circuit for a no-instance needs about 5|H| linear gates.
- Lower bounds for linear gates with free rational constants of that order are not available. Morgenstern-type bounds need bounded constants.
- Padding by disjoint copies scales the multiplicative gap and the linear cost equally (KILLED as a fix).
- Making linear gates of unbounded fan-in cost 1 does not rescue the argument either. A product gate with constant terms, (c + u)(d + v), also outputs the new linear form cv + du, so product gates can stand in for linear gates.
- A proof would need either a completion problem with a gap (yes: rank 3; no: rank >= 3 + G, with G exceeding the linear-cost slack, which grows with the instance), or instances whose additive complexity is known exactly.

**6.2 Commutative products over Z (OPEN).** Is "L_Z(F) <= l" undecidable for sets F of integer bilinear forms? Shitov's integral-domain argument for tensor rank does not transfer. With integer products P_i, the span G of the blank monomials is saturated in M = Z-span{P_i}, so M = G (+) M' and f_0 = h + m' with h integral. This gives an integral completion lying in a rank-3 lattice M'. However, M' is not spanned by three products, so its elements need not have matrix rank 3. Choosing three products as a complement works over Q but makes h rational. Shitov's merging lemma (his Lemma 13) needs rank-one summands, while a commutative product has a bilinear part of rank 2. For bilinear programs over Z (that is, R_Z) undecidability is Shitov's Corollary 4.

**6.3 Single output (OPEN).** For one polynomial, Theorem 2 makes degree 2 decidable. The natural cubic f = sum_k z_k f_k(x, y) satisfies only L(F) <= 3 L(f) (Baur–Strassen, since F is the set of partial derivatives in z) and L(f) <= 2 L(F). A circuit for f may share multiplications across the z_k. No exact transfer was found.

**6.4 Least threshold and least format (OPEN).** Over Z: 2 <= r_0 <= R_max (Theorem 1). Over Q under (BB): r_0 >= 3, using the 2 x 2 x 2 hyperdeterminant square-class criterion for rank 2 (classical; QUOTED), and every side of an undecidable fixed format is >= 3 (Sect. 2).

---

## 7. Contrast: where these quantities are decidable

For each of tensor rank, symmetric rank, L_K of quadratic sets, and the full gate count, the bound "<= s" is an existential sentence over the field of constants. It ranges over finitely many circuit shapes, with the constants as unknowns.

| Field of constants | Status |
|---|---|
| finite fields | decidable (finite search; NP-complete for rank, Haastad) |
| C, algebraically closed fields, Q-bar | decidable (elimination) |
| R, real closed fields, Q-bar cap R | decidable (Tarski–Seidenberg) |
| Q_p | decidable (Ax–Kochen–Ershov, Macintyre; QUOTED) |
| number field K | equivalent to H10(K) (Shitov); OPEN |
| Q | equivalent to H10(Q); uncomputable under (BB) |
| O_K (any number field), Z, F_p[t] | rank: Sigma_1-complete (prior art); fixed threshold: Theorem 1 |
| Q(t), R(t), F_q(t), C(t_1,t_2) | rank, symmetric rank, L: undecidable (Theorem 4) |
| C(t) | OPEN (H10(C(t)) is open) |

Single quadratic forms are decidable over Q and Z (Theorem 2), so the uncomputability is a multi-output phenomenon in degree 2.

---

## 8. Killed routes

- K1. "Uncomputability of R_Q under (BB) is new." KILLED: a direct corollary of Shitov (2016). Hillar–Lim had posed it as Conjecture 13.3.
- K2. "Tensor rank over Z: a new unconditional theorem via DPRM." KILLED: Shitov, Corollary 4. Only the fixed-threshold strengthening (Theorem 1) is added here.
- K3. "Waring rank over Q is a separate problem." KILLED: Shitov, Section 6 gives the same equivalence for fields with at least 9 elements.
- K4. "Border rank over Q is decidable." Half KILLED: true for Zariski, Euclidean and p-adic closures (Theorem 3). For approximations over Q[eps] the quantity sees square classes and is OPEN.
- K5. "Single-output undecidability already for quadratic polynomials." KILLED: Theorem 2 makes this decidable over Q and, conditionally on quoted lattice facts, over Z.
- K6. "Disjoint-copy padding fixes the number of additions." KILLED (Sect. 6.1).
- K7. "Shitov's integral-domain argument gives commutative multiplicative complexity over Z." Not established (Sect. 6.2).
- K8. "A constructive r_0 over Z by adding a rank-one direct summand." Blocked: additivity of R_Z under (+) e(x)e(x)e is not available.

## 9. Weakest steps

- Theorem 1: the bound in Lemma 1.2 comes from reading Shitov's definitions of Gamma, H and B. The correctness of Shitov's Theorem 2 over Z is taken from the source, which was read in full for Lemmas 11 and 13–16.
- Theorem 2(c): rests on three quoted lattice-theoretic facts, recalled from memory.
- Theorem 4: the four H10 results are quoted from memory with their coefficient rings. The coefficient-ring hypotheses must match Shitov's requirement R in S.

## References

- Y. Shitov, How hard is the tensor rank?, arXiv:1611.01559.
- M. Schaefer, D. Stefankovic, The complexity of tensor rank, arXiv:1612.04338.
- C. Hillar, L.-H. Lim, Most tensor problems are NP-hard, arXiv:0911.1393 (J. ACM 2013).
- J. Haastad, Tensor rank is NP-complete, J. Algorithms 11 (1990) (cited through the two preceding papers; not re-read).
- P. Buergisser, M. Clausen, M. A. Shokrollahi, Algebraic Complexity Theory, Springer 1997, Ch. 7, 14, 19 (from memory).
- V. Strassen, Vermeidung von Divisionen, J. Reine Angew. Math. 264 (1973) (from memory).
- P. Koymans, C. Pagano, Hilbert's tenth problem via additive combinatorics (2024).
- J. Denef (1978); T. Pheidas (1991); C. Videla (1994); K. H. Kim, F. Roush (1992), as in Theorem 4.
- O. T. O'Meara, Introduction to Quadratic Forms; J. Milnor, D. Husemoller, Symmetric Bilinear Forms.
