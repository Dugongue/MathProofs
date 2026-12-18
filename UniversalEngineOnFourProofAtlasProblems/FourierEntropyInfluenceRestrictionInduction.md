# The restriction-induction approach to the Fourier Entropy-Influence Conjecture: an exact equivalence, and a negative answer to Han's Question 3.1

**Status of the ProofAtlas problem (rank 299, Fourier Entropy-Influence Conjecture):** the problem remains open. We prove that the one-variable "key inequality" of the restriction-induction approach is equivalent to FEI, with constants differing by at most 4. We also prove that the stronger inequality proposed as a sufficient condition (Han, Question 3.1; González–MacManus–Pereyra, inequality (3)/(23)) is false for every choice of splitting variable, already for monotone read-once functions. As a by-product, FEI holds with constant 4 + 2‖f̂‖₁.

## Results

| # | Statement (one line) | Status | Inputs |
|---|---|---|---|
| 1 | Split identity: H(f) − ½(H(f⁺)+H(f⁻)) = JS(p⁺,p⁻) + H(X_m ∣ X_{−m}) | PROVED | chain rule for entropy |
| 2 | Jensen–Shannon term ≤ 4·I_m(f) | PROVED | h(x) ≥ 4x(1−x) |
| 3 | Conditional-bit term ≤ 2·E_m(f), where E_m = Σ_{S∌m} ∣f̂(S) f̂(S∪m)∣ | PROVED | h(x) ≤ 2√(x(1−x)) |
| 4 | Σ_m D_m(f) ≤ H(f) + 4I(f). Hence K_FEI ≤ K_split ≤ K_FEI + 4, and the same holds in every restriction-closed class | PROVED | 1, 2, Han's inequality for entropy |
| 5 | D_m(f) ≤ 4I_m(f) + 2E_m(f) for every f and every m | PROVED | 1, 2, 3 |
| 6 | H(f) ≤ (4 + 2‖f̂‖₁)·I(f) for every Boolean f | PROVED | 5, restriction induction |
| 7 | Composition law: K_m(F∘g) = K_i(F) + K_m(g) when the inner functions are balanced and unate | PROVED | read-once Fourier formula |
| 8 | For g = x_b x_c ∨ x_c x_d ∨ x_d x_a and f_t = g^{∘t} (n = 4^t variables), min_m E_m/I_m = t/2 = ¼·log₂ n. Han's Question 3.1 therefore has a negative answer, even for monotone read-once functions | PROVED | 7, explicit spectrum of g |
| 9 | For the same f_t: H/I = 6(1 − (2/3)^t) < 6, and some variable satisfies the key inequality with constant 10 | PROVED | 4, entropy composition |
| 10 | Symmetric thresholds at n/2 + √n have min_m E_m/I_m = Θ(log n) | OPEN (numerical evidence only) | — |

---

## 0. Definitions and conventions

Let f : {−1,1}ⁿ → {−1,1}. For S ⊆ [n] write χ_S(x) = ∏_{i∈S} x_i and f̂(S) = E_x[f(x)χ_S(x)], with x uniform. By Parseval, Σ_S f̂(S)² = 1, so the **spectral distribution** P_f(S) = f̂(S)² is a probability distribution on subsets of [n]. All logarithms are to base 2.

- **Fourier entropy:** H(f) = Σ_S f̂(S)² log(1/f̂(S)²), with 0·log(1/0) = 0. This is the Shannon entropy of P_f.
- **Influences:** I_m(f) = Pr_x[f(x) ≠ f(x^{⊕m})] = Σ_{S∋m} f̂(S)², where x^{⊕m} is x with coordinate m flipped. The total influence is I(f) = Σ_m I_m(f) = Σ_S |S| f̂(S)².
- **FEI** (Friedgut–Kalai): there is a universal K with H(f) ≤ K·I(f) for all Boolean f. Write K_FEI ∈ [6.454784, ∞] for the least such K. The lower bound is due to R. Hod, *Improved lower bounds for the Fourier entropy/influence conjecture via lexicographic functions*, arXiv:1711.00762.
- **Restrictions:** f^±(y) = f(y with x_m = ±1), Boolean functions of the other n − 1 variables. For S ⊆ [n]∖{m},
  f̂^±(S) = f̂(S) ± f̂(S∪{m}).  (0.1)
  Hence I_m(f) = ¼ Σ_{S∌m} (f̂⁺(S) − f̂⁻(S))².
- **Split drop:** D_m(f) = H(f) − ½(H(f⁺) + H(f⁻)).
- **Han's quantity:** E_m(f) = Σ_{S ⊆ [n]∖{m}} |f̂(S) f̂(S∪{m})|, and K_m(f) = E_m(f)/I_m(f) when I_m(f) > 0. By (0.1), Σ_{S∌m} |f̂⁺(S)² − f̂⁻(S)²| = 4E_m(f) and Σ_{S∌m} (f̂⁺(S) − f̂⁻(S))² = 4I_m(f). So inequality (3)/(23) of González–MacManus–Pereyra with constant K says exactly K_m(f) ≤ K.
- **Binary entropy:** h(x) = x log(1/x) + (1−x) log(1/(1−x)). The **Jensen–Shannon divergence** of distributions p, q is JS(p,q) = H((p+q)/2) − ½H(p) − ½H(q).
- **Unate:** f is unate if, for each i, f is monotone non-decreasing or monotone non-increasing in x_i. Monotone functions are unate.
- **Read-once composition:** for F on k variables and g_1, …, g_k on pairwise disjoint blocks of variables B_1, …, B_k, put (F∘(g_1,…,g_k))(x) = F(g_1(x^{B_1}), …, g_k(x^{B_k})). The function g^{∘t} is defined by g^{∘1} = g and g^{∘t} = g^{∘(t−1)}∘(g,…,g) on 4^t variables when g has 4 variables.

**Two facts used repeatedly.**

**(F1)** I(f) = I_m(f) + ½(I(f⁺) + I(f⁻)). For j ≠ m, I_j(f) = Pr[f(x) ≠ f(x^{⊕j})], and conditioning on x_m = ±1 gives I_j(f) = ½(I_j(f⁺) + I_j(f⁻)). Summing over j ≠ m gives the identity.

**(F2) Restriction induction** (this is Ansatz 1.1 of González–MacManus–Pereyra, proved here for completeness). Let A be a class of Boolean functions closed under restriction of a variable to ±1, and suppose every f ∈ A that depends on at least one variable has some m with D_m(f) ≤ K·I_m(f). Then H(f) ≤ K·I(f) for all f ∈ A.

*Proof.* Induct on the number of relevant variables. A constant has H = I = 0. Variables that f does not depend on can be deleted without changing H or I. Otherwise pick the good m. Then H(f) = D_m + ½(H(f⁺)+H(f⁻)) ≤ K·I_m + ½K(I(f⁺)+I(f⁻)) = K·I(f), by the induction hypothesis and (F1). ∎

---

## 1. The split identity (PROVED)

**Proposition 1.** Let S be distributed according to P_f, let X_i = 1[i ∈ S], and let p^± be the spectral distributions of f^±. Then

D_m(f) = JS(p⁺, p⁻) + H(X_m ∣ X_{[n]∖{m}}).

*Proof.* The variable S is in bijection with the pair (S∖{m}, X_m). By the chain rule, H(f) = H(S) = H(S∖{m}) + H(X_m ∣ S∖{m}), and S∖{m} determines X_{[n]∖{m}}. For S′ ⊆ [n]∖{m}, (0.1) gives

Pr[S∖{m} = S′] = f̂(S′)² + f̂(S′∪{m})² = ½(f̂⁺(S′)² + f̂⁻(S′)²) = ½(p⁺(S′) + p⁻(S′)).

So S∖{m} has distribution (p⁺+p⁻)/2, and H(S∖{m}) − ½H(p⁺) − ½H(p⁻) = JS(p⁺, p⁻). ∎

Explicitly, H(X_m ∣ X_{−m}) = Σ_{S′} w(S′) h(β(S′)), where w(S′) = f̂(S′)² + f̂(S′∪{m})² and β(S′) = f̂(S′∪{m})²/w(S′). González–MacManus–Pereyra's (22) (their Appendix B) is an equivalent rewriting. The split into a JS part and a conditional-bit part is what the next two lemmas use.

## 2. The Jensen–Shannon part is at most 4I_m (PROVED)

**Lemma 2.** For 0 ≤ x ≤ 1, h(x) ≥ 4x(1−x).

*Proof.* Let φ(x) = h(x) − 4x(1−x). Then φ(0) = φ(½) = 0, φ′(½) = 0, φ is symmetric about ½, and φ″(x) = 8 − 1/(x(1−x) ln 2). The derivative φ″ is increasing on (0, ½] and changes sign once, at x₀ ∈ (0, ½) where x₀(1−x₀) = 1/(8 ln 2) ≈ 0.180. On [x₀, ½], φ is convex with φ′(½) = 0, so φ′ ≤ 0 there and φ ≥ φ(½) = 0. On [0, x₀], φ is concave with φ(0) = 0 and φ(x₀) ≥ 0, so φ ≥ 0. Symmetry covers [½, 1]. ∎

**Lemma 2′.** For every Boolean f and every m, JS(p⁺, p⁻) ≤ 4I_m(f).

*Proof.* For S ⊆ [n]∖{m} write a = f̂⁺(S), b = f̂⁻(S) and r = (a²+b²)/2. Skip S if a = b = 0. With x = a²/(a²+b²), the contribution of S to JS is

½a² log(a²/r) + ½b² log(b²/r) = r·[x log(2x) + (1−x) log(2(1−x))] = r·(1 − h(x)).

By Lemma 2, 1 − h(x) ≤ 1 − 4x(1−x) = (1−2x)² = ((a²−b²)/(a²+b²))². So the contribution is at most

(a²−b²)²/(2(a²+b²)) = (a−b)²·(a+b)²/(2(a²+b²)) ≤ (a−b)²,

using (a+b)² ≤ 2(a²+b²). Summing over S gives JS ≤ Σ_S (f̂⁺(S) − f̂⁻(S))² = 4I_m(f). ∎

## 3. The conditional-bit part is at most 2E_m (PROVED)

**Lemma 3.** For 0 ≤ x ≤ 1, h(x) ≤ 2√(x(1−x)).

*Proof.* Jensen's inequality for the concave log gives h(x) = 2[x log(1/√x) + (1−x) log(1/√(1−x))] ≤ 2 log(√x + √(1−x)) = log(1+u), where u = 2√(x(1−x)) ∈ [0,1]. The function log₂(1+u) is concave and agrees with u at u = 0 and u = 1, so log₂(1+u) ≤ u on [0,1]. ∎

**Lemma 3′.** H(X_m ∣ X_{−m}) ≤ 2E_m(f).

*Proof.* By Lemma 3, w·h(β) ≤ 2√((wβ)(w(1−β))) = 2|f̂(S′∪{m})|·|f̂(S′)|. Sum over S′. ∎

## 4. The key inequality is equivalent to FEI (PROVED)

For a class A of Boolean functions closed under restrictions, let K_split(A) be the least K such that every f ∈ A depending on at least one variable has some m with D_m(f) ≤ K·I_m(f). Let K_FEI(A) = sup_{f∈A, I(f)>0} H(f)/I(f).

**Theorem 4.**
(a) For every Boolean f, Σ_m D_m(f) ≤ H(f) + 4I(f).
(b) If f is non-constant, then some m with I_m(f) > 0 satisfies D_m(f) ≤ (H(f)/I(f) + 4)·I_m(f). Indeed, choosing m with probability I_m/I gives E[D_m/I_m] ≤ H/I + 4, so by Markov's inequality, D_m ≤ 2(H/I+4)·I_m with probability at least ½.
(c) For every restriction-closed class A, K_FEI(A) ≤ K_split(A) ≤ K_FEI(A) + 4. In particular, for A = all Boolean functions, 6.454784 < K_split and FEI ⟺ K_split < ∞.

*Proof.* (a) By Proposition 1 and Lemma 2′, D_m ≤ 4I_m + H(X_m ∣ X_{−m}). For any random vector (X_1, …, X_n), Σ_m H(X_m ∣ X_{−m}) ≤ Σ_m H(X_m ∣ X_1, …, X_{m−1}) = H(X), because conditioning on more variables does not increase entropy. Here H(X) = H(S) = H(f).
(b) If I_m = 0, then f⁺ = f⁻, so p⁺ = p⁻ and X_m ≡ 0, which gives D_m = 0. The minimum of the ratios D_m/I_m over m with I_m > 0 is therefore at most (Σ_m D_m)/(Σ_m I_m) ≤ (H + 4I)/I. The probabilistic form is the same computation, using D_m ≥ 0 from Proposition 1.
(c) The left inequality is (F2). For the right one, if K_FEI(A) < ∞, apply (b) to f ∈ A, using H(f)/I(f) ≤ K_FEI(A). The lower bound on K_split comes from Hod (arXiv:1711.00762). ∎

So, for the class of all Boolean functions or any restriction-closed subclass (monotone functions, read-once formulas, decision trees of bounded depth, and so on), the GMP/Han inductive programme based on (1) = (21) = (22) loses nothing. Proving the key inequality is exactly as hard as FEI, up to the additive constant 4. The choice of variable can be made randomly in proportion to influence.

## 5. A clean sufficient condition, and FEI with constant 4 + 2‖f̂‖₁ (PROVED)

**Theorem 5.** For every Boolean f and every m, D_m(f) ≤ 4I_m(f) + 2E_m(f). Consequently, if every f in a restriction-closed class A has some m with E_m(f) ≤ c·I_m(f), then H ≤ (4 + 2c)·I on A.

*Proof.* Proposition 1 together with Lemmas 2′ and 3′, then (F2). ∎

Han (arXiv:2312.08271, Question 3.1) states the qualitative form of this implication. Theorem 5 gives the explicit constant 4 + 2c.

**Corollary 6.** For every Boolean f, H(f) ≤ (4 + 2‖f̂‖₁)·I(f), where ‖f̂‖₁ = Σ_S |f̂(S)|.

*Proof.* Let D_m f(y) = ½(f(y, x_m=1) − f(y, x_m=−1)) ∈ {0, ±1}. For S ∌ m, f̂(S∪{m}) = E[D_m f · χ_S], so |f̂(S∪{m})| ≤ E|D_m f| = I_m(f). Hence E_m(f) ≤ I_m(f)·Σ_{S∌m}|f̂(S)| ≤ ‖f̂‖₁·I_m(f) for every m. The class B_L = {f : ‖f̂‖₁ ≤ L} is restriction-closed, since by (0.1) ‖f̂^±‖₁ ≤ Σ_{S∌m}(|f̂(S)| + |f̂(S∪{m})|) = ‖f̂‖₁. Apply Theorem 5 with c = L. ∎

*Remark.* The folklore granularity bound gives FEI with constant O(log s) for Fourier sparsity s. Corollary 6 is incomparable with it. For AND_k, s = 2^k while ‖f̂‖₁ < 3, so Corollary 6 gives the constant 10 uniformly in k.

## 6. Composition law for Han's ratio (PROVED)

**Theorem 7.** Let F be Boolean on k variables, each relevant. Let g_1, …, g_k be Boolean on disjoint blocks B_1, …, B_k, each balanced (ĝ_i(∅) = 0) and depending on all its variables. Let f = F∘(g_1, …, g_k), and let m ∈ B_i. Then I_m(f) = I_i(F)·I_m(g_i) and

K_m(f) = (|ĝ_i({m})|/I_m(g_i))·K_i(F) + K_m(g_i).

If g_i is unate, then |ĝ_i({m})| = I_m(g_i), and so K_m(f) = K_i(F) + K_m(g_i).

*Proof.* Substituting g_j = Σ_{T≠∅} ĝ_j(T)χ_T into F = Σ_U F̂(U)∏_{j∈U} z_j and expanding, which is legitimate because the blocks are disjoint, gives, for S = ⋃_j S_j with S_j ⊆ B_j,

f̂(S) = F̂(U)·∏_{j∈U} ĝ_j(S_j), where U = {j : S_j ≠ ∅}.  (6.1)

Here balancedness is used: a block with S_j = ∅ can only come from j ∉ U. Because each g_j is Boolean and balanced, Σ_{T≠∅} ĝ_j(T)² = 1.

*Influence.* I_m(f) = Σ_{S∋m} f̂(S)² = Σ_{U∋i} F̂(U)²·Σ_{T∋m} ĝ_i(T)²·∏_{j∈U∖{i}} 1 = I_i(F)·I_m(g_i).

*Han's sum.* Split the pairs (S, S∪{m}) with S ∌ m according to S_i.
- If S_i ≠ ∅, then U is unchanged, and the pair contributes F̂(U)²·|ĝ_i(S_i) ĝ_i(S_i∪{m})|·∏_{j∈U∖{i}} ĝ_j(S_j)². Summing over the other blocks and over U ∋ i gives I_i(F)·E_m(g_i). Here E_m(g_i) has no S_i = ∅ term because ĝ_i(∅) = 0.
- If S_i = ∅, then i ∉ U, and S∪{m} has index set U∪{i} with block i equal to {m}. The pair contributes |F̂(U) F̂(U∪{i})|·|ĝ_i({m})|·∏_{j∈U} ĝ_j(S_j)². Summing gives |ĝ_i({m})|·E_i(F).

So E_m(f) = I_i(F)·E_m(g_i) + |ĝ_i({m})|·E_i(F). Dividing by I_m(f) = I_i(F) I_m(g_i) gives the formula.

*Unate case.* D_m g_i has constant sign, so |ĝ_i({m})| = |E[D_m g_i]| = E|D_m g_i| = I_m(g_i). ∎

## 7. Han's Question 3.1 has a negative answer (PROVED)

Han (*A new bound for the Fourier-Entropy-Influence conjecture*, Combinatorica 45 (2025), arXiv:2312.08271, Question 3.1) asks whether there is a universal c such that every Boolean f has some k with Σ_{S∌k} |f̂(S) f̂(S∪{k})| ≤ c·I_k(f). González–MacManus–Pereyra (arXiv:2606.00246, inequality (3)/(23) and Section 5.1) show that this fails for one particular splitting variable of a monotone family. They state that they could not prove (21) or (22) for Boolean or monotone functions.

Let g on variables (a, b, c, d) be the monotone function that equals −1 ("true", where an input −1 also counts as true) exactly when x_b x_c ∨ x_c x_d ∨ x_d x_a holds. These are the edges of the path b–c–d–a.

**Lemma 8a (spectrum of g).** g is balanced. Its nonzero Fourier coefficients, up to sign, are:
- |ĝ({c})| = |ĝ({d})| = ½;
- |ĝ(T)| = ¼ for T ∈ {{a}, {b}, {a,c}, {b,c}, {a,d}, {b,d}, {a,c,d}, {b,c,d}}.

*Check by hand.* Write y_i = (1 − x_i)/2 ∈ {0,1} for "x_i is true". By inclusion–exclusion, the indicator of g being true is G = y_b y_c + y_c y_d + y_a y_d − y_b y_c y_d − y_a y_c y_d, and g = 1 − 2G. Substituting y_i = (1−x_i)/2 and collecting terms gives the coefficients listed (with signs ĝ(a) = ĝ(b) = ¼, ĝ(c) = ĝ(d) = ½, ĝ(ac) = ĝ(bd) = ¼, ĝ(bc) = ĝ(ad) = ĝ(acd) = ĝ(bcd) = −¼ in the convention true = −1). Parseval holds: 2·¼ + 8·(1/16) = 1. The constant term is 1 − 2·E[G] = 1 − 2(¼+¼+¼−⅛−⅛) = 0. g has exactly 8 true points out of 16.

**Lemma 8b.** I_a = I_b = ¼, I_c = I_d = ½, I(g) = 3/2, H(g) = 3. Also E_a = E_b = E_c = E_d = ¼, so K_a = K_b = 1 and K_c = K_d = ½.

*Check by hand.* For example, E_a = |ĝ(c)ĝ(ac)| + |ĝ(d)ĝ(ad)| = ⅛ + ⅛, because every other pair (S, S∪{a}) has a zero factor: (∅,a), (b,ab), (bc,abc), (bd,abd), (cd,acd), (bcd,abcd). Similarly E_c = |ĝ(a)ĝ(ac)| + |ĝ(b)ĝ(bc)| + |ĝ(ad)ĝ(acd)| + |ĝ(bd)ĝ(bcd)| = 4/16. The influences are Σ_{T∋m} ĝ(T)². The entropy is H(g) = 2·¼·2 + 8·(1/16)·4 = 3.

**Theorem 8.** Let f_t = g^{∘t}, on n = 4^t variables. Then f_t is monotone, balanced and read-once, and for every variable m,

E_m(f_t) ≥ (t/2)·I_m(f_t) = (log₂ n / 4)·I_m(f_t),

with equality when every level of m's position in the composition tree is an inner path vertex c or d. Hence, for every c > 0, the function f_t with t > 2c violates Han's inequality, and GMP's inequality (23) with constant c, at **every** splitting variable. Question 3.1 has a negative answer, even restricted to monotone read-once functions.

*Proof.* Induct on t with Theorem 7, taking F = f_{t−1} and all g_i = g. Here g is balanced and unate, and f_{t−1} depends on all its variables because every I_m is positive. Then K_m(f_t) = K_i(f_{t−1}) + K_{m′}(g) ≥ (t−1)/2 + ½, using min K(g) = ½ from Lemma 8b. Equality propagates along inner positions. Monotonicity and balancedness are preserved by composition: E[f_t] = F̂(∅) evaluated at balanced inputs, which is E[f_{t−1}] = 0. ∎

**Corollary 9 (the separation is real).** For f_t:
(i) I(f_t) = (3/2)^t and H(f_t) = 6((3/2)^t − 1), so H/I = 6(1 − (2/3)^t) < 6;
(ii) some variable satisfies the key inequality D_m ≤ 10·I_m (Theorem 4(b));
(iii) yet min_m K_m(f_t) = t/2 → ∞.

*Proof of (i).* For balanced inner functions, (6.1) says that the spectral distribution of F∘(g,…,g) is obtained by drawing U ~ P_F and then independent S_j ~ P_g for j ∈ U. Hence H(F∘g) = H(F) + Σ_U F̂(U)²·|U|·H(g) = H(F) + I(F)·H(g), and I(F∘g) = I(F)·I(g). With H(g) = 3 and I(g) = 3/2 this gives H_t = H_{t−1} + 3(3/2)^{t−1}, so H_t = 6((3/2)^t − 1). This entropy-composition identity for balanced inner functions is the case of O'Donnell–Tan's composition theorem used here (R. O'Donnell, L.-Y. Tan, *A composition theorem for the Fourier Entropy-Influence conjecture*, ICALP 2013, arXiv:1304.1347). The proof above is self-contained.

(ii) follows from Theorem 4(b). ∎

So the stronger condition (3)/(23) is strictly more demanding than FEI. Within any class containing {f_t}, which includes monotone functions, read-once formulas, and logarithmic-depth decision trees, it cannot serve as the inductive step of Ansatz 1.1. The weaker (21) can always serve, by Theorem 4.

Note also that min_m K_m(f_t) = (t/2) = (1/2)·log_{3/2} I(f_t). Any bound of the form "some m has K_m ≤ C·log(2 + I(f))" would be sharp up to the constant on this family.

---

## Enumeration-only data

These figures come from computation (C++ programs beside this report: split_ratio.cpp, sym_han.cpp, mono_search.cpp, check_items.cpp). None of the general statements above depends on them.

- **Exhaustive search, max over f of min_m D_m/I_m** (f depending on all n variables): 4 for n = 2 (AND₂); 4.8677 for n = 3; 4.7422 for n = 4. Simulated annealing on n = 6 and n = 7 found nothing above 4.93. Theorem 4 bounds this quantity by K_FEI + 4.
- **Checks of Lemma 2′, Theorem 4(a) and Theorem 5:** 2,700 random, sparse and noisy-threshold functions with n ≤ 10 showed no violation. Proposition 1's identity held to 10⁻⁹.
- **g∘g (16 variables):** computed K_m ∈ {1, 1.5, 2}, exactly as predicted by Theorem 7. H = 7.5 and I = 2.25, as predicted by Corollary 9.
- **Monotone search:** among balanced monotone functions depending on all variables, the maximum of min_m K_m is ½ on 4 variables (attained by the g above and by its relabellings) and ⅔ on 5 variables. Composing the 5-variable example would give min_m K_m ≥ (2/3)·log₅ n ≈ 0.287·log₂ n, versus 0.25·log₂ n for g.
- **Symmetric thresholds** f = −1 iff #{i : x_i = −1} ≥ t, computed with exact integer Krawtchouk sums:
  - t = n/2 (n even): K_m = 1.000000 for n = 20, 40, …, 440.
  - t = n/2 + ⌊√n⌋: K_m = 2.00 (n = 20), 2.10 (40), 2.22 (80), 2.37 (160), 2.51 (320), 2.58 (440). This is consistent with Θ(log n) growth, which a Hermite heuristic predicts. It is unproved; see item 10.

## Open questions

1. **Can the additive 4 be removed?** Is K_split = K_FEI for all Boolean functions, or for monotone functions? Theorem 4 gives K_FEI ≤ K_split ≤ K_FEI + 4.
2. **Item 10.** Prove that the symmetric threshold at n/2 + √n has min_m E_m/I_m = Θ(log n). This needs Plancherel–Rotach-type Krawtchouk asymptotics up to level ≍ n. The numbers above support it.
3. **Logarithmic form of Han's question.** Does every Boolean f have a variable m with E_m(f) ≤ C(1 + log(1 + I(f)))·I_m(f)? Theorem 8 shows this would be best possible. Combined with Theorem 5, it would give an inductive proof of an entropy bound of order I·log I. The induction needs care, because I(f^±) can be as large as 2I(f).
4. Is Corollary 6 improvable to H ≤ O(log(2 + ‖f̂‖₁))·I? The trivial bound H ≤ 2 log ‖f̂‖₁ does not control the regime I → 0.

## Relation to earlier work

The induction on restrictions and the key inequality (1)/(21) are from M. J. González, P. MacManus, M. C. Pereyra, *Further evidence towards the Fourier Entropy-Influence conjecture*, arXiv:2606.00246 (Ansatz 1.1, Corollaries 4.2–4.3, Section 5.1), and X. Han, *A new bound for the Fourier-Entropy-Influence conjecture*, Combinatorica 45 (2025), arXiv:2312.08271 (Remark 3.1, Question 3.1). GMP show that (3) fails for one specific splitting variable and ask for classes where the induction works.

To our knowledge, three things here are new:
- the converse direction (Theorem 4: FEI on a class implies the key inequality on that class with constant +4, with the variable chosen proportional to influence);
- the explicit constant in Han's implication (Theorem 5) and the spectral-norm corollary (Corollary 6);
- the composition law (Theorem 7) and the resulting negative answer to Han's Question 3.1 at every variable (Theorem 8).

Corollary 9(i) is a special case of O'Donnell–Tan's composition theorem. The lower bound 6.454784 on K_FEI is Hod's (arXiv:1711.00762).

The method follows the pointwise strategy of the Universal Engine (repository MathProofs, folders UniversalEnginePointwise, Signed and Concentration notes). A global entropy inequality is reduced to a two-variable inequality for each signed coefficient pair (f̂(S), f̂(S∪{m})). The exact signed pairing is kept rather than estimating the two restrictions separately, and extremizers are then searched for under the resulting constraint (Section 7). The restriction induction is a decision tree in the sense of UniversalEngineDiscovery, and Theorem 4(b) gives a randomized optimal query rule. The composition law of Section 6 is a quantified transfer through read-once substitution.
