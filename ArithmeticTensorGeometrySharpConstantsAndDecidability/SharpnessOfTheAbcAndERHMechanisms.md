# Exceptional scales, hidden subsets and masked digits: sharpness for the abc and ERH mechanisms

This report takes three mechanisms from Part III of "Arithmetic Tensor Geometry Done Right" and the preprints "The abc conjecture" (OpenAI, 11 December 2026) and "The extended Riemann hypothesis for Dedekind zeta functions" (OpenAI, 11 December 2026), and asks how sharp they are:

- the count of exceptional height ranges in "The abc conjecture", Theorem D;
- the hidden-position test of Chapter 15;
- the masked auxiliary digits of Chapter 16.

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1(a) | For 0 < η ≤ 1/32, at least ⌊log₂(1/η) + log₂log₂(1/η)⌋ − 2 dyadic ranges of log₂ c are exceptional at level η | PROVED | unconditional |
| 1(b) | The number of exceptional ranges E(η) is at most tow₄(10¹⁵(1 + 2(1−η)/η)) + 1 | PROVED | given "The abc conjecture", Theorem A |
| 1(c) | If c ≤ rad(abc)·exp(κ√(log rad(abc))) for all triples, then E(η) ≤ 2log₂(1/η) + 2log₂κ + 1. So E(η) is of order log(1/η), not the triple exponential of Theorem D | PROVED (conditional on the stated hypothesis) | the hypothesis SA(κ) only |
| 1(d) | "j is exceptional at level η" is decidable for rational η, unconditionally. E(η) is finite for all η exactly when abc holds. E(η) is computable given Theorem A | PROVED | (d3) given Theorem A |
| 2 | Masked digits with a threshold (Reed–Solomon) mask. Exact cut-rank gain of revealing y at every cut. Exact integrated cut-rank gain as a planar integral. Separate sites never do worse than pooling at one of the sites (threshold t = r), and pooling at the output site removes the whole digit gain | PROVED | unconditional |
| 3 | Hidden r-subset test (the general form of Problem 15.5). The test outputs D_{A∪W}(C(m,r)). The toy position tensor is exactly D_{A∪B}(C(m,r)). The test's lower bound is never above \|Ab\| log C(m,r), and it equals that value exactly when the other testers lie on the ray from b pointing away from A. In the book's equilateral configuration the test recovers half of the true cost | PROVED | Cited result 6.1 of the book ("Euclidean geometry in the asymptotic spectrum of tensors", Theorem 1.1) for the values of H |
| R | Function-field contrast: over a field of characteristic 0 no scale is exceptional. In characteristic p every scale p^n is | KNOWN (Mason; Stothers) | — |

Throughout, log is natural unless written log₂. A *triple* is (a, b, c) with a, b, c coprime positive integers and a + b = c. Put H = log c and R = log rad(abc).

---

## 1. Exceptional ranges of height

**Definitions.** For j ≥ 0 let I_j = [2^{2^j}, 2^{2^{j+1}}), so that c ∈ I_j means 2^j ≤ log₂ c < 2^{j+1}. Fix 0 < η < 1. Following "The abc conjecture", §1.3, call j *exceptional at level η* if some triple has c ∈ I_j and R ≤ (1 − η)H. Let E(η) ∈ {0, 1, …, ∞} be the number of exceptional j.

"The abc conjecture", Theorem D (announced) states that E(η) ≤ exp(exp(exp(C/η))) with C = 10¹². The paper notes that this count does not bound the indices.

### Theorem 1(a) (unconditional lower bound). PROVED.

For 0 < η ≤ 1/32,
E(η) ≥ ⌊log₂(1/η) + log₂log₂(1/η)⌋ − 2.
In particular E(η) → ∞ as η → 0.

*Proof.* For t ≥ 1 let m = 2^t and consider the triple (1, 3^m − 1, 3^m). It is coprime.

*Step 1: the 2-adic valuation.* By the lifting-the-exponent lemma for p = 2 and even n (v₂(x^n − 1) = v₂(x − 1) + v₂(x + 1) + v₂(n) − 1 for odd x), we get v₂(3^m − 1) = 1 + 2 + t − 1 = t + 2.

*Step 2: the radical.* Write b = 3^m − 1 = 2^{t+2}b' with b' odd. Then rad(b) ≤ 2b' = 2b/2^{t+2}, so rad(abc) = 3·rad(b) ≤ 6b/2^{t+2}. Since b < c,
c/rad(abc) > 2^{t+2}/6 = 2^{t+1}/3.
So the defect D_t := H − R satisfies D_t > (t + 1) log 2 − log 3.

*Step 3: the scale.* H = 2^t log 3, so log₂ c = 2^t log₂3 ∈ [2^t, 2^{t+1}), and the triple lies in I_t.

*Step 4: the level.* R ≤ (1 − η)H holds when D_t ≥ ηH. This is implied by η ≤ η_t, where
η_t := ((t + 1) log 2 − log 3)/(2^t log 3).
So every t ≥ 1 with η_t ≥ η is exceptional.

*Step 5: monotonicity.* For t ≥ 2,
η_{t+1}/η_t = ((t + 2) log 2 − log 3)/(2((t + 1) log 2 − log 3)) < 1,
because this inequality is equivalent to log 3 < t log 2. Also η₁ = log(4/3)/log 9 > 0.1309 > 1/8. Hence if t ≥ 2 and η_t ≥ η with η ≤ 1/8, then all of t' = 1, …, t are exceptional, and E(η) ≥ t.

*Step 6: the explicit choice.* Let L = log₂(1/η) ≥ 5 and T = ⌊L + log₂L⌋ − 2 ≥ 5. Then 2^T ≤ 2^{L + log₂L − 2} = L/(4η), so
η2^T log 3 ≤ (log 3/4)L < 0.275L.
Also T + 1 > L + log₂L − 2, so
(T + 1) log 2 − log 3 > 0.693(L + log₂L − 2) − 1.099.
The difference between these two lower and upper estimates is
0.418L + 0.693log₂L − 2.485,
which is positive for L ≥ 5. Hence (T + 1) log 2 − log 3 ≥ η2^T log 3, that is η_T ≥ η. Step 5 then gives E(η) ≥ T. ∎

### Theorem 1(b) (upper bound from the effective constant). PROVED given "The abc conjecture", Theorem A.

Theorem A states: for real ε > 0, with N = 1 + 1/ε, every triple satisfies c ≤ max{tow₆(10¹⁵N), rad(abc)^{1+ε}}, where tow₀(x) = x and tow_{j+1}(x) = 2^{tow_j(x)}.

**Claim.** E(η) ≤ tow₄(10¹⁵N') + 1 with N' = 1 + 2(1 − η)/η.

*Proof.* Suppose j is exceptional, witnessed by a triple with c ∈ I_j. Then c ≥ rad(abc)^{1/(1−η)} = rad(abc)^{1+ε} with ε = η/(1 − η). Apply Theorem A with ε/2, for which 1 + 2/ε = N'. Since rad(abc) ≥ 2, we have rad(abc)^{1+ε/2} < rad(abc)^{1+ε} ≤ c, so c ≤ tow₆(10¹⁵N'). Then 2^j ≤ log₂ c ≤ tow₅(10¹⁵N'), so j ≤ tow₄(10¹⁵N'). ∎

### Theorem 1(c) (the order of magnitude under a strong abc). PROVED, conditional on SA(κ).

**Hypothesis SA(κ).** Every triple satisfies c ≤ rad(abc)·exp(κ√(log rad(abc))).

The conjecture of Robert, Stewart and Tenenbaum (O. Robert, C. L. Stewart, G. Tenenbaum, "A refinement of the abc conjecture", Bull. LMS 46 (2014), Conjecture 1) implies SA(κ) for some κ: their bound has the smaller factor exp((4√3 + o(1))√(log r/log log r)), and the finitely many small radicals can be absorbed into κ.

**Claim.** Under SA(κ), E(η) ≤ 2log₂(1/η) + 2log₂κ + 1.

*Proof.* Let j be exceptional, witnessed by a triple. Then ηH ≤ H − R ≤ κ√R ≤ κ√H, so H ≤ κ²/η². Since c ∈ I_j, H ≥ 2^j log 2, so 2^j ≤ κ²/(η² log 2). This gives j ≤ 2log₂(κ/η) − log₂log 2 < 2log₂(1/η) + 2log₂κ + 0.53. Counting j from 0 gives the claim. ∎

**Consequence.** Together with 1(a): under SA(κ),
(1 − o(1)) log₂(1/η) ≤ E(η) ≤ (2 + o(1)) log₂(1/η).
The triple exponential of Theorem D is therefore far from the true size of E(η), which is logarithmic in 1/η under SA. The lower bound 1(a) is unconditional, so no bound on E(η) that stays bounded as η → 0 can hold.

### Theorem 1(d) (decision status). PROVED.

(d1) For rational η, the predicate "j is exceptional at level η" is decidable, unconditionally. Only finitely many triples have c ∈ I_j. For each one, decide R ≤ (1 − η)H, which is the same as rad(abc)^{den} ≤ c^{den − num} for η = num/den, by exact integer arithmetic.

(d2) abc holds exactly when E(η) < ∞ for every η ∈ (0, 1). If abc fails for some ε, then, as in "Arithmetic Tensor Geometry Done Right", Chapter 15, there are triples with R ≤ (1 − η)H at unboundedly many heights, with η = ε/(1 + ε), so E(η) = ∞. Conversely, abc with exponent 1 + ε bounds c whenever R ≤ (1 − η)H with ε < η/(1 − η).

(d3) Given Theorem A, η ↦ E(η) is computable on rationals: decide every j ≤ tow₄(10¹⁵N') by (d1) and count. Theorem D alone gives a bound on the number of exceptional j but no bound on where they occur. By itself it does not make E computable.

### Remark (function fields). KNOWN.

Over a field k of characteristic 0, let f + g = h with f, g, h ∈ k[t] coprime and not all constant. Put H = max deg and R = n₀(fgh) − 1, where n₀ counts distinct roots. The Mason–Stothers theorem (R. C. Mason, "Diophantine equations over function fields", 1984; W. W. Stothers 1981) gives H ≤ R. So R ≤ (1 − η)H never holds and E ≡ 0.

In characteristic p, the triple t^{p^n} + 1 = (t + 1)^{p^n} has H = p^n and R = 1, so every scale n is exceptional for every η < 1 and E ≡ ∞. The mechanism of Theorem D therefore genuinely uses the arithmetic of Z.

---

## 2. Masked digits with a threshold mask (Chapter 16)

**Setup.** Fix a prime q, integers m ≥ 0 and 1 ≤ t ≤ r ≤ q − 1, and distinct nonzero α₁, …, α_r ∈ F_q.

- *Inputs* are i = (u, v, b) with 0 ≤ u < q^m, v ∈ {0, …, q − 1} (one hidden base-q digit) and b ∈ F_q^{t−1} (masks).
- *Outputs* are y = u + q^m v and the auxiliaries c_j = v + Σ_{s=1}^{t−1} b_s α_j^s ∈ F_q for j = 1, …, r.

This is Shamir's threshold sharing of v. Problem 16.5 of the book is the case t = r = 2, and the second row of the table on p. 96 is the case t = r = 1.

**Sites.** Distinct sites s₀ (input), s_u, s_y and P₁, …, P_r (auxiliaries) are given. The value tensor is
T = Σ_i e_i^{(s₀)} ⊗ e_{u(i)}^{(s_u)} ⊗ ⊗_j e_{c_j(i)}^{(P_j)},
and T⁺ is T ⊗ e_{y(i)}^{(s_y)} taken term by term, with s_y treated as an unused site of T.

For a bipartition of the sites, let Q denote the part not containing s₀, and let r_Q(T) be the rank of the flattening of T across the bipartition (the cut rank of the book's Chapter 2).

**Lemma 2.1.** Let f_Q(i) be the tuple of output values at the sites of Q. Then r_Q(T) = #{f_Q(i) : i}. The same holds for T⁺.

*Proof.* Write T = Σ_i x_i ⊗ z_{f_Q(i)}, where x_i is the part on the s₀ side and contains e_i. Group the terms by the value w of f_Q: T = Σ_w X_w ⊗ e_w with X_w = Σ_{f_Q(i)=w} x_i. The X_w are nonzero and have disjoint supports in the e_i coordinate, so they are linearly independent. The e_w are distinct basis vectors. Hence the rank is the number of values w. ∎

### Theorem 2.2 (exact gain at every cut). PROVED.

Let J = {j : P_j ∈ Q}. Then
log r_Q(T⁺) − log r_Q(T) = [s_y ∈ Q]·( m·[s_u ∉ Q] + [|J| < t] )·log q.

*Proof.* If s_y ∉ Q, adding the site s_y does not change f_Q, so the gain is 0. Suppose s_y ∈ Q.

- *Numerator.* y determines (u, v). For fixed (u, v), the vector c_J ranges over v·1 + M_J F_q^{t−1}, where M_J = (α_j^s)_{j∈J, 1≤s≤t−1}. This set has q^{rk M_J} elements. So #(f_Q, y) = q^{m+1+rk M_J}, whether or not s_u ∈ Q.
- *Denominator.* #f_Q equals q^{m[s_u∈Q]} times #c_J, and #c_J = q^{rk[1 | M_J]}.

By Vandermonde's determinant (the α_j are distinct and nonzero), rk M_J = min(|J|, t − 1) and rk[1 | M_J] = min(|J|, t). Their difference is 1 − [|J| < t]. Subtracting the two exponents gives m[s_u ∉ Q] + [|J| < t]. Lemma 2.1 turns the counts into ranks. ∎

For general linear masks c_J = L_J v + M_J b with v ∈ F_q^k, the same argument gives the gain (k − rk[L_J | M_J] + rk M_J) log q on cuts with s_u, s_y ∈ Q. This equals log q times the number of digits of v that c_J leaves undetermined. It also answers Problem 16.1: with c = v − qb mod q², the gain is one base-q digit.

### Theorem 2.3 (integrated gain). PROVED.

Place all sites in R² and use the book's integrated cut rank J(T) = ½∫₀^π∫_R log r_{A_{θ,t'}}(T) dt' dθ (Chapter 4). Write ∆ for the normalized mean width of Definition 4.1. Then
J(T⁺) − J(T) = m log q·( ∆{s₀, s_u, s_y} − |s₀s_u| ) + Γ_t log q,
where Γ_t = ½∫₀^π λ_t(θ) dθ is defined as follows. Put x₀ = s₀·u_θ and x_y = s_y·u_θ, and let a_{(t)}(θ) be the t-th largest of the projections P_j·u_θ. If x_y > x₀, set λ_t(θ) = (x_y − max(x₀, a_{(t)}(θ)))₊. If x_y < x₀, set λ_t(θ) = (min(x₀, a'_{(t)}(θ)) − x_y)₊, where a'_{(t)} is the t-th smallest projection.

*Proof.* Integrate Theorem 2.2 over all cuts.

- *The m term.* A cut with s_y ∈ Q and s₀, s_u ∉ Q separates s_y from {s₀, s_u}. For fixed θ, the set of such thresholds has length equal to the shadow of {s₀, s_u, s_y} minus the shadow of {s₀, s_u}. Integrating and using Definition 4.1 gives the first term.
- *The digit term, x_y > x₀.* Q is the upper half-plane {x·u_θ > t'} with x₀ ≤ t' < x_y. The condition |J| < t says fewer than t auxiliary projections exceed t', that is t' ≥ a_{(t)}(θ). The case x_y < x₀ is the mirror image. ∎

### Corollary 2.4 (separate sites versus pooling). PROVED.

(i) Γ_t is nondecreasing in t, and 0 ≤ Γ_t ≤ |s₀s_y|.

(ii) *Pooling.* Put all r auxiliaries at one site P, holding the tuple, with r ≥ t. Then the digit gain is Γ^{pool}(P) = ∆{s₀, P, s_y} − |s₀P|. With P = s_y this is 0: pooling at the output site removes the digit gain at every cut.

(iii) *Separate sites with t = r.* Γ_r ≥ Γ^{pool}(P_j) for every j. The inequality is strict whenever, on a set of directions of positive measure, some threshold separates s_y and P_j from s₀ while leaving another P_{j'} on the side of s₀.

*Proof.*
(i) a_{(t)} decreases as t grows, so λ_t increases. λ_t is at most the length of the shadow of the segment s₀s_y, which integrates to |s₀s_y|.
(ii) With pooling, |J| ∈ {0, r} and |J| < t means P ∉ Q. Then apply the shadow computation from the proof of 2.3.
(iii) With t = r, the condition |J| < r means some P_{j'} ∉ Q. This is implied by P_j ∉ Q, so the integrand of Γ_r dominates that of Γ^{pool}(P_j). It is strictly larger on the cuts described. ∎

Corollary 2.4 makes the book's remark on p. 96 exact at the level of cut ranks: placing auxiliaries at separate sites lets the measurement tell which auxiliaries can be combined, while pooling them at one site can reveal v jointly and destroy the gain. It does not compute the [EG] measurement H itself (see Open question 4).

---

## 3. The hidden r-subset test (Chapter 15)

**Facts about H used.** Let H be a compatible planar measurement as in Cited result 6.1 of the book ("Euclidean geometry in the asymptotic spectrum of tensors", Theorem 1.1). The following follow from Cited result 6.1 together with Definition 5.1:

- H is monotone under restriction ⪯ and so is invariant under local invertible maps;
- H is additive under ⊗;
- H is unchanged by adjoining unused sites;
- H(D_I(d)) = ∆(I) log d for the shared label D_I(d) = Σ_{k=1}^d ⊗_{x∈I} e_k^{(x)} (the book, p. 37).

**Model.** Let A ∈ R² (the position register) and a finite tester set T ⊂ R² ∖ {A} be given. At each s ∈ T take a space V_s and vectors u_s, c_s, with u_s, c_s linearly independent for s in a nonempty set B ⊆ T and c_s = u_s ≠ 0 for s ∈ T ∖ B. Fix 1 ≤ r < m and put M = C(m, r). For an r-subset K ⊆ {1, …, m}, let σ_K^{(s)} = ⊗_{i=1}^m w_i ∈ V_s^{⊗m} with w_i = c_s if i ∈ K and w_i = u_s otherwise. The hidden r-subset tensor is
X = Σ_{|K|=r} e_K^{(A)} ⊗ ⊗_{s∈T} σ_K^{(s)}.
For r = 1 and slot tensors U = ⊗u_s, C = ⊗c_s, this is the book's tensor Σ_k e_k ⊗ U^{⊗(k−1)} ⊗ C ⊗ U^{⊗(m−k)} with rank-one U and C.

### Theorem 3. PROVED, given Cited result 6.1.

(i) X is isomorphic, by local invertible maps, to D_{A∪B}(M) ⊗ (a rank-one tensor on T ∖ B). Hence H(X) = ∆(A ∪ B) log M.

(ii) *The test.* Fix b ∈ B and a set W with b ∈ W ⊂ R² ∖ {A}. Then X ⊗ D_W(M) ⪰ D_{A∪W}(M) (with unused sites adjoined), and hence
H(X) ≥ (∆(A ∪ W) − ∆(W)) log M.
For r = 2 this answers Problem 15.5: the common label has size C(m, 2).

(iii) *Sharpness.* ∆(A ∪ W) − ∆(W) ≤ |Ab|, with equality exactly when W ∖ {b} lies on the ray {b + s(b − A) : s ≥ 0}. Hence the test bound never exceeds |Ab| log M, and when B = {b} the test bound equals H(X) exactly for such W. In the book's configuration (A, b, C at the corners of a unit equilateral triangle, W = {b, C}, B = {b}), the test gives ½ log m while H(X) = log m.

*Proof.*

(i) For s ∉ B, σ_K^{(s)} = u_s^{⊗m} does not depend on K, so it factors out as a rank-one vector. For s ∈ B, extend u_s, c_s to a basis. Then the σ_K^{(s)} are distinct basis tensors, hence linearly independent. A local map sending σ_K^{(s)} ↦ e_K, together with a left inverse, shows that X and D_{A∪B}(M) restrict to each other. The value of H follows from the facts listed above.

(ii) Choose functionals f, g on V_b with f(u_b) = 0, f(c_b) = 1 and g(u_b) = g(c_b) = 1. Such functionals exist because u_b, c_b are independent. At b, apply the map
σ ⊗ e_J ↦ ((⊗_{i∈J} f) ⊗ (⊗_{i∉J} g))(σ)·e_J,
where e_J is b's copy of the guessed subset J from the wire. At each s ∈ T ∖ {b}, apply ⊗_i g_s, where g_s is any functional with g_s(u_s) = g_s(c_s) = 1. This exists if u_s, c_s are independent, or if c_s = u_s ≠ 0. On the term with secret K, the value is Π_{i∈J}[i ∈ K] = [J ⊆ K] = [J = K], since |J| = |K|. The output is therefore Σ_K e_K^{(A)} ⊗ ⊗_{x∈W} e_K^{(x)} = D_{A∪W}(M). Monotonicity and additivity of H give the inequality.

(iii) *The inequality.* For each θ, the shadow of W ∪ {A} is the hull of the shadow I_W(θ) of W and the point A·u_θ. Its length is at most |I_W(θ)| + |A·u_θ − b·u_θ|, because b·u_θ ∈ I_W(θ). Integrating with Definition 4.1 and ½∫₀^π|cos| = 1 gives ∆(A ∪ W) ≤ ∆(W) + |Ab|.

*Equality.* Equality forces, for almost every θ (hence for every θ, by continuity), that b·u_θ is the endpoint of I_W(θ) facing A·u_θ. With v = A − b ≠ 0 this says: (w − b)·u ≤ 0 for every w ∈ W and every unit u with v·u > 0. The set of such w − b is the opposite ray {−sv : s ≥ 0}. The converse is immediate.

*The equilateral example.* ∆(ABC) − |BC| = ½ while |AB| = 1. ∎

**What this shows.** The book's toy test certifies only the detour gain g(A) = ∆(A ∪ W) − ∆(W). The tensor itself pays the full cost ∆(A ∪ B) of its position label. The gap is a factor 2 in the equilateral picture, and it closes exactly in the collinear configuration of (iii). In the real argument ("The abc conjecture", Propositions 9.3–9.4 and §§10–12), the contradiction needs only some positive multiple of log m, so the loss affects constants but not the logic.

---

## Enumeration-only data

All programs are C++ (`g++ -O2 -std=c++17`) and each runs in under a second.

- `check_t1.cpp`: for t = 1, …, 5, factored 3^{2^t} − 1 by trial division. In every case v₂ = t + 2, and the defect D_t is at least (t + 1) log 2 − log 3 (with equality to six digits for t = 4, 5, where the odd part of b is squarefree). The triple lies in I_t. For η = 2^{−e} with 5 ≤ e ≤ 60, all t ≤ ⌊L + log₂L⌋ − 2 satisfy η_t ≥ η. The family alone gives 1 to 2 more exceptional ranges than the stated bound.
- `check_t2.cpp`: q = 5, m = 1, r ≤ 3, t ≤ r. Over all 136 bipartitions, the flattening rank computed by Gaussian elimination modulo 10⁹ + 7 equals the number of distinct tuples (Lemma 2.1), and every gain equals the formula of Theorem 2.2. There were 0 mismatches.
- `check_t3.cpp`: u = e₀, c = e₀ + e₁, f = (0, 1), g = (1, 0), with m ≤ 7 and all r < m. The vectors σ_K have full rank C(m, r), and the test value is [J = K] in every case.

## Open questions

1. Is E(η) ≥ (2 − o(1)) log₂(1/η) unconditionally? This would follow from triples with defect ≥ c√H/log H in every dyadic range of H, a version of Stewart–Tijdeman (C. L. Stewart, R. Tijdeman, "On the Oesterlé–Masser conjecture", Monatsh. Math. 102 (1986)) with control of the height scale, which the pigeonhole proof does not give.
2. Can the list-length argument of "The abc conjecture", §§4 and 12, be made to give E(η) ≤ C log(1/η), or even any bound of the form exp(C/η)? Theorem 1(c) shows that log(1/η) is the truth under SA(κ).
3. Compute H(X) for the hidden-position tensor when U and C are not rank one, for instance when U is a wire. Does the test bound still lose exactly the factor ∆(A ∪ B)/g(A)?
4. Does Theorem 2.3 hold with the measurement H of Cited result 6.1 in place of the integrated cut rank J, for value tensors? Equivalently: is H(T⁺) − H(T) given by the same planar integral?

## Relation to earlier work

The repository note AnnouncedAbcCrossoverIndexAndDependencyWeb records the decidability consequences of the announced abc statements: computable rational points on curves, two-unknown equations and the walls. AxiomERHConsequences records the prime-test and tensor-isomorphism consequences of the zero-free theorem for totally real and CM fields. Neither note studies the exceptional-range count of Theorem D, the hidden-position test or the masked-digit model. Items 1–3 here are new as stated. Their ingredients are standard: the lifting-the-exponent lemma, Vandermonde's determinant, Shamir's threshold sharing and the shadow formula, Theorem 4.2 of "Arithmetic Tensor Geometry Done Right". Theorem 3(ii) with r = 2 is Problem 15.5 of the book, and Theorem 2.2 contains Problems 16.1 and 16.5.
