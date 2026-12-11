# Diagonal padding dichotomy: definitions, statements, proofs

## 0. Setting and inputs

Throughout, k ≥ 2 and s ≥ 1 are integers, a_1,…,a_s are nonzero integers, and

  D(x) = a_1x_1^k + … + a_sx_s^k.

**Pad(D).** The class of equations P(y) + D(x) = 0, where m ≥ 0 and P ∈ ℤ[y_1,…,y_m] is arbitrary; the y and x variables are disjoint. H10(Pad(D)) is the set of such P (coded as integers) for which the equation has a solution (y,x) ∈ ℤ^{m+s}.

**Universality.** D is *universal over* a field F ∈ {ℝ, ℚ_p} if every nonzero element of F is a value D(x), x ∈ F^s. Over ℝ this holds iff k is odd or the a_i do not all have the same sign. D is *everywhere universal* if it is universal over ℝ and over ℚ_p for every prime p.

**Weyl sums.** e(z) = exp(2πiz). For an interval I ⊂ ℝ put f_I(γ) = Σ_{x∈I∩ℤ} e(γx^k).

**Mean-value input MV(t).** Let t ≥ 2k be an even integer. MV(t) is the statement: for every C ≥ 1 and ε > 0, uniformly for intervals I ⊆ [−CP, CP],

  ∫_0^1 |f_I(γ)|^t dγ ≪_{k,C,ε} P^{t−k+ε}.

The integral counts solutions of x_1^k+…+x_{t/2}^k = y_1^k+…+y_{t/2}^k with all variables in I, so it is at most the count with all variables in [−CP,CP]. MV(t) is known in these cases.

- **t = 2k, k ≥ 3 (Hypothesis K\*).** Davidson–Wooley (Hexagon 2612.01182, Theorem 4.3), applied with coefficients +1 (k times) and −1 (k times), target 0 and box [−CP,CP], give the count ≪ P^{k+2/d} for every d ≥ 2, assuming the weak Bombieri–Lang conjecture over ℚ. Their footnote 1 checks that the qualitative Bombieri–Lang theorem announced by Alpöge et al. contains weak Bombieri–Lang over ℚ. We use that announced theorem as a named input, exactly as in Hexagon 2612.01182. The implied constant is ineffective.
- **t = 2k = 4, k = 2.** Unconditional: x_1²+x_2² = y_1²+y_2² with |x_i|,|y_i| ≤ CP has O(P^{2+ε}) solutions, by the divisor bound applied to (x_1−y_1)(x_1+y_1) = (y_2−x_2)(y_2+x_2), with the solutions where both sides vanish counted separately (O(P²)).
- **t = 2^k.** Hua's lemma (Vaughan, *The Hardy–Littlewood method*, Lemma 2.5), unconditional.
- **t = k(k+1).** The Vinogradov mean value theorem (Bourgain–Demeter–Guth) and the standard transfer to the diagonal moment give ∫|f|^{k(k+1)} ≪ P^{k²+ε}, unconditional.

We say that D is **in range** if s ≥ 2k+1 and MV(t) holds for some even t ≥ 2k with s ≥ t+1. So D is in range when (i) k ≥ 3 and s ≥ 2k+1, by the announced theorem; (ii) k = 2 and s ≥ 5, unconditionally; (iii) s ≥ min(2^k, k(k+1)) + 1, unconditionally.

**Notation.** A := k·|a_1⋯a_s|. For q ≥ 1 and a ∈ ℤ, S(q,a) = Σ_{x mod q} e(ax^k/q).

## 1. Gauss sums and the singular series

**Lemma 1.1 (classical).** (i) If (a,q) = 1 then |S(q,a)| ≤ C_k q^{1−1/k} (Vaughan, Theorem 4.2). (ii) If p ∤ k and p ∤ a then |S(p,a)| ≤ (k−1)√p (Weil); S(p^t,a) = p^{t−1} for 2 ≤ t ≤ k; and S(p^t,a) = p^{k−1}S(p^{t−k},a) for t > k (Vaughan, Lemma 4.4, with τ = 0, γ = 1).

For n ∈ ℤ and q ≥ 1 put

  A_n(q) = q^{−s} Σ_{a mod q, (a,q)=1} Π_{i=1}^s S(q, a a_i) · e(−an/q).

**Lemma 1.2.** If s ≥ 2k+1 then |A_n(q)| ≤ C_1 q^{−1−1/k}, with C_1 = C_1(k, a) independent of n.

*Proof.* For (a,q) = 1, a a_i/q = a'/q' in lowest terms with q' = q/(q,a_i) ≥ q/|a_i|, and q^{−1}S(q,a a_i) = q'^{−1}S(q',a'). By Lemma 1.1(i), |q^{−1}S(q,a a_i)| ≤ C_k (q/|a_i|)^{−1/k}. Summing over at most q values of a gives |A_n(q)| ≤ C q^{1−s/k} ≤ C q^{−1−1/k}. ∎

**Lemma 1.3.** If p ∤ A then Σ_{t≥1} |A_n(p^t)| ≤ 2(k−1)^s p^{−1−1/k} for every n.

*Proof.* Put g(t) = max_{p∤c} |p^{−t}S(p^t,c)|. Lemma 1.1(ii) gives g(1) ≤ (k−1)p^{−1/2} ≤ (k−1)p^{−1/k}, g(t) = p^{−1} ≤ p^{−t/k} for 2 ≤ t ≤ k, and g(t) ≤ p^{−1}g(t−k) for t > k. By induction g(t) ≤ (k−1)p^{−t/k} for all t ≥ 1. Since p ∤ a_i, the residues a a_i are prime to p, so |A_n(p^t)| ≤ p^t g(t)^s ≤ (k−1)^s p^{−t(s−k)/k} ≤ (k−1)^s p^{−t(1+1/k)}. Sum the geometric series. ∎

**Definition.** p_1 = p_1(k,s) is the least integer with 2(k−1)^s p^{−1−1/k} ≤ 1/2 for all p > p_1. **S(D)** is the set of primes p with p | A or p ≤ p_1. It is finite and computable from (k, a).

**Lemma 1.4 (local densities).** Let s ≥ 2k+1. For each prime p the series σ_p(n) = Σ_{t≥0} A_n(p^t) converges, and σ_p(n) = lim_{t→∞} p^{t(1−s)} #{x mod p^t : D(x) ≡ n (mod p^t)}. Moreover:
(a) if D(x) = n has a nonsingular solution in ℤ_p^s, then σ_p(n) > 0;
(b) if σ_p(n) > 0, then n ∈ D(ℤ_p^s);
(c) if p ∉ S(D), then σ_p(n) ≥ 1/2 for every n ∈ ℤ;
(d) 𝔖(n) := Σ_{q≥1} A_n(q) converges absolutely and equals Π_p σ_p(n). If σ_p(n) > 0 for every p ∈ S(D), then 𝔖(n) > 0.

*Proof.* The identity for σ_p and the Euler product are the standard multiplicativity of A_n (Vaughan, Lemmas 2.11 and 2.12; the proofs there use only orthogonality and the Chinese remainder theorem and hold verbatim for arbitrary nonzero coefficients). (a) is Hensel's lemma: a nonsingular solution mod p^{2δ+1}, where δ is the valuation of a nonvanishing partial derivative, lifts to at least p^{(t−2δ−1)(s−1)} solutions mod p^t. (b) If σ_p(n) > 0, then D(x) ≡ n has solutions mod p^t for every t, and compactness of ℤ_p^s gives a solution. (c) is Lemma 1.3 and the definition of p_1, since A_n(1) = 1. (d) Absolute convergence follows from Lemma 1.2. For p ∉ S(D) the factor σ_p(n) lies in [1 − 2(k−1)^s p^{−1−1/k}, 1 + 2(k−1)^s p^{−1−1/k}] with lower end ≥ 1/2, and Σ_p p^{−1−1/k} < ∞, so the product over p ∉ S(D) is positive. ∎

**Remark 1.5.** For p ∉ S(D), Lemma 1.4(b),(c) put every integer in D(ℤ_p^s). This set is closed and ℤ is dense in ℤ_p, so D(ℤ_p^s) = ℤ_p.

## 2. The localized circle method

**Theorem 2.1.** Let D be in range, with t as in §0. Let ξ ∈ ℝ^s satisfy D(ξ) = 0 and ξ_j ≠ 0 for all j. Put η = min_j |ξ_j|/2 and B = Π_j [ξ_j − η, ξ_j + η]. For n ∈ ℤ let N_n(P) = #{x ∈ ℤ^s ∩ P·B : D(x) = n}. Then, as P → ∞ with n fixed,

  N_n(P) = 𝔖(n) · J · P^{s−k} + o(P^{s−k}),

where J = J(D,ξ) > 0.

*Proof.* Put I_j = P·[ξ_j − η, ξ_j + η]. These intervals lie in [−CP, CP] with C = 2 max|ξ_j| and avoid 0. Write f_j(γ) = f_{I_j}(γ). By orthogonality N_n(P) = ∫_0^1 Π_j f_j(a_jα) e(−nα) dα.

*Arcs.* Fix 0 < δ < 1/5 and Q = P^δ. The major arcs 𝔐 are the sets {α : |α − b/q| ≤ QP^{−k}} with 1 ≤ q ≤ Q and (b,q) = 1. For large P they are disjoint and have total measure ≪ Q³P^{−k}. Let 𝔪 = [0,1) \ 𝔐.

*Minor arcs.* Let α ∈ 𝔪 and γ = a_{t+1}α; here s ≥ t+1. Put Q' = Q/|a_{t+1}|. By Dirichlet there are coprime c, q with 1 ≤ q ≤ P^k/Q' and |qγ − c| ≤ Q'P^{−k}. If q ≤ Q', then |α − c/(a_{t+1}q)| ≤ Q'P^{−k}/(|a_{t+1}|q) ≤ QP^{−k}, and the denominator of c/(a_{t+1}q) in lowest terms is at most |a_{t+1}|Q' = Q. So α ∈ 𝔐, a contradiction. Hence Q' < q ≤ P^k/Q', and Weyl's inequality (Vaughan, Lemma 2.4; applied to an interval as a difference of two initial segments, and to a negative interval after x ↦ −x) gives |f_{t+1}(γ)| ≪ P^{1−τ} with τ = 2^{1−k}δ/2. By Hölder and the measure-preserving substitution γ = a_jα,

  ∫_0^1 Π_{j≤t} |f_j(a_jα)| dα ≤ Π_{j≤t} (∫_0^1 |f_j(γ)|^t dγ)^{1/t} ≪ P^{t−k+ε}.

Bounding the factors with j > t+1 trivially by O(P), we get ∫_𝔪 |Π_j f_j(a_jα)| dα ≪ P^{s−t−1} · P^{1−τ} · P^{t−k+ε} = o(P^{s−k}).

*Major arcs.* On the arc about b/q write α = b/q + β. Then a_jα = a_jb/q + a_jβ, and Vaughan's Theorem 4.1, applied to each interval as a difference of two initial segments, gives

  f_j(a_jα) = q^{−1}S(q, a_jb) v_j(a_jβ) + O(Q^{1/2+ε}(1 + P^k|β|)^{1/2}),  v_j(θ) = ∫_{I_j} e(θu^k) du.

The error is O(P^{2δ}) on 𝔐. Replacing the product of s factors, each O(P), by the product of the main terms costs O(P^{s−1+2δ}) pointwise, hence O(P^{s−k−1+5δ}) = o(P^{s−k}) after integration over 𝔐. The main-term integral equals

  Σ_{q≤Q} A_n(q) · ∫_{|β|≤QP^{−k}} Π_j v_j(a_jβ) e(−nβ) dβ.

Substituting u = Pu', v_j(θ) = P w_j(P^kθ) with w_j(φ) = ∫_{ξ_j−η}^{ξ_j+η} e(φu^k) du. On that interval u^k is monotone and |d(u^k)/du| ≥ k(|ξ_j|/2)^{k−1}, so the first-derivative test gives |w_j(φ)| ≤ c_j min(1, |φ|^{−1}). Hence the β-integral equals P^{s−k} ∫_{|φ|≤Q} Π_j w_j(a_jφ) e(−nφ/P^k) dφ. As P → ∞ this tends to J := ∫_ℝ Π_j w_j(a_jφ) dφ by dominated convergence: the integrand is O(min(1,|φ|^{−s})) and s ≥ 2, and |e(−nφ/P^k) − 1| ≤ 2π|n|QP^{−k} → 0. By Lemma 1.2, Σ_{q>Q} |A_n(q)| → 0. So the major arcs contribute 𝔖(n)JP^{s−k} + o(P^{s−k}).

*Positivity of J.* By the Fourier inversion argument of the singular integral (Vaughan, §2.6, or Davenport, *Analytic methods*, Ch. 6),

  J = lim_{ε→0} (2ε)^{−1} vol{u ∈ B : |D(u)| < ε}.

At ξ, ∂D/∂u_j = k a_j ξ_j^{k−1} ≠ 0, so {D = 0} ∩ B contains a smooth hypersurface piece through the interior point ξ, and by the coarea formula the limit equals ∫_{{D=0}∩B} dσ/|∇D| > 0. ∎

**Lemma 2.2.** If D is universal over ℝ, there is ξ ∈ ℝ^s with D(ξ) = 0 and all ξ_j ≠ 0 (s ≥ 2).

*Proof.* If k is odd, take ξ_2,…,ξ_s nonzero with T = Σ_{j≥2} a_jξ_j^k ≠ 0, and ξ_1 = (−T/a_1)^{1/k} (real k-th root), which is nonzero. If k is even and, say, a_1 > 0 > a_2, take ξ_j = 1 for j ≥ 3 and T = Σ_{j≥3} a_j, then ξ_1 > 0 with a_1ξ_1^k + T > 0, and ξ_2 = ((a_1ξ_1^k + T)/(−a_2))^{1/k} > 0. ∎

## 3. The integral Hasse principle

**Theorem 1.** Let D be in range and universal over ℝ. For n ∈ ℤ the following are equivalent: (i) n ∈ D(ℤ^s); (ii) n ∈ D(ℤ_p^s) for every prime p; (iii) n ∈ D(ℤ_p^s) for every p ∈ S(D).

*Proof.* (i) ⇒ (ii) ⇒ (iii) is trivial. Assume (iii). If n = 0, take x = 0. If n ≠ 0, every solution of D(x) = n in ℤ_p^s has some x_j ≠ 0 and is therefore nonsingular, since ∂D/∂x_j = k a_j x_j^{k−1} ≠ 0. Lemma 1.4(a) gives σ_p(n) > 0 for p ∈ S(D), so 𝔖(n) > 0 by Lemma 1.4(d). Take ξ from Lemma 2.2. Theorem 2.1 gives N_n(P) ≫ P^{s−k} > 0 for large P. ∎

## 4. Local universality

**Lemma 4.1.** D(ℚ_p^s) \ {0} is a union of cosets of (ℚ_p^×)^k. This holds because D(wx) = w^kD(x).

**Lemma 4.2.** If D is universal over ℚ_p, there is N with p^Nℤ_p ⊆ D(ℤ_p^s), and D(ℤ_p^s) is an open subset of ℤ_p.

*Proof.* The group ℚ_p^×/(ℚ_p^×)^k is finite. For each class choose c_τ = D(x_τ) with x_τ ∈ ℤ_p^s; scaling x_τ by a power of p keeps it in the same class. Put N = max_τ v_p(c_τ). Let 0 ≠ n ∈ p^Nℤ_p, lying in class τ. Then n = c_τw^k with w ∈ ℚ_p^×, and v_p(w) = (v_p(n) − v_p(c_τ))/k ≥ 0, so n = D(wx_τ) with wx_τ ∈ ℤ_p^s. Thus p^Nℤ_p ⊆ D(ℤ_p^s). Every nonzero value is taken at a nonsingular point (§3), and the p-adic implicit function theorem shows that the image of a neighbourhood of a nonsingular point contains a neighbourhood of the value. So D(ℤ_p^s) \ {0} is open, and 0 is interior. ∎

**Lemma 4.3.** If p ∤ A and s > k, then D is isotropic, hence universal, over ℚ_p.

*Proof.* The reduction of D mod p has unit coefficients, so it is a form of degree k in s > k variables over 𝔽_p. By Chevalley–Warning it has a nontrivial zero, at which some x_j is a unit. Since p ∤ k a_j, the partial derivative there is a unit, and Hensel's lemma gives a nonsingular zero over ℤ_p. The implicit function theorem then gives a neighbourhood U of 0 in ℚ_p inside D(ℚ_p^s). For c ∈ ℚ_p^× we have c p^{kM} ∈ U for large M, and c = D(p^{−M}x). ∎

**Lemma 4.4.** Given (k, a), it is decidable whether D is everywhere universal.

*Proof.* Over ℝ: check k odd or both signs. Over ℚ_p: by Lemma 4.3 only p | A need checking. For such p, compute representatives c of the finitely many classes of ℚ_p^×/(ℚ_p^×)^k, namely p^r u with 0 ≤ r < k and u running over ℤ_p^×/(ℤ_p^×)^k, which can be computed modulo p^{2v_p(k)+1}. Then decide each sentence ∃x D(x) = c over ℚ_p. The elementary theory of ℚ_p is decidable (Ax–Kochen, Ershov). ∎

## 5. The dichotomy

**Theorem 2 (case a).** Let D be in range and everywhere universal. Then P(y) + D(x) = 0 has a solution in ℤ^{m+s} iff it has a solution in ℤ_p^{m+s} for every p ∈ S(D). Consequently H10(Pad(D)) is decidable, uniformly in P, and uniformly in D given S(D).

*Proof.* "Only if" is trivial. Assume local solvability at each p ∈ S(D). For p ∈ S(D) put O_p = {y ∈ ℤ_p^m : −P(y) ∈ D(ℤ_p^s)}. It is the preimage under a continuous map of a set that is open by Lemma 4.2, so it is open, and it is nonempty by hypothesis. Choose y_p ∈ O_p and e_p with y_p + p^{e_p}ℤ_p^m ⊆ O_p. By the Chinese remainder theorem there is y ∈ ℤ^m with y ≡ y_p (mod p^{e_p}) for all p ∈ S(D). Then n := −P(y) ∈ ℤ lies in D(ℤ_p^s) for every p ∈ S(D). D is universal over ℝ, so Theorem 1 gives x ∈ ℤ^s with D(x) = n.

*Decidability.* S(D) is computable (§1). For each p ∈ S(D), solvability of the single equation P(y) + D(x) = 0 over ℤ_p is an existential sentence over ℚ_p, since ℤ_p is definable, and it is decidable by Ax–Kochen–Ershov. ∎

**Theorem 3 (case b, unconditional).** If D is not everywhere universal, then H10 ≤_m H10(Pad(D)), for every k ≥ 2 and every s ≥ 1. Hence H10(Pad(D)) is Σ⁰₁-complete.

*Proof.* *Real failure:* k is even and all a_i have the same sign ε. Map P to the equation D(x) + ε·P(y)^k = 0, which lies in Pad(D). Both terms have sign ε or vanish, so a solution forces D(x) = 0 and P(y) = 0. Conversely, if P(y_0) = 0 then (y_0, 0) is a solution.
*p-adic failure:* some class c(ℚ_p^×)^k is disjoint from D(ℚ_p^s). Classes are open in ℚ_p^× and ℤ \ {0} is dense in ℚ_p, so we may take c ∈ ℤ \ {0}. Map P to D(x) − c·P(y)^k = 0. If P(y) ≠ 0, then c·P(y)^k lies in the class of c, which by Lemma 4.1 meets no nonzero value of D over ℚ_p, hence none over ℤ. So every solution has P(y) = 0, and then x = 0 works. In both cases the equation is solvable iff P has an integer zero. H10 is Σ⁰₁-complete (Matiyasevich; Davis–Putnam–Robinson), and H10(Pad(D)) is c.e. ∎

**Theorem 4 (the criterion is decidable).** By Lemma 4.4, given (k, a) one decides which of Theorems 2 and 3 applies, whenever D is in range. Outside the range (s ≤ 2k without a usable mean value), Theorem 3 still settles every non-universal D.

## 6. Corollaries

**Corollary 6.1.** Let D be in range. It is decidable whether a_1x_1^k + … + a_sx_s^k = n has an integer solution, uniformly in n.
*Proof.* If D is universal over ℝ, use Theorem 1: test n ∈ D(ℤ_p^s) for p ∈ S(D), each a decidable sentence over ℚ_p. If not, D is definite and the solutions are bounded by |n|, so finite search decides. ∎

**Corollary 6.2.** Let D be in range. It is decidable whether D(ℤ^s) = ℤ. This holds iff D is indefinite (or k is odd) and D(ℤ_p^s) = ℤ_p for every p ∈ S(D).
*Proof.* By Theorem 1 and Remark 1.5, D(ℤ^s) = ℤ ∩ ∩_{p∈S(D)} D(ℤ_p^s). The condition "D(ℤ_p^s) ⊇ ℤ_p" is the sentence ∀n ∈ ℤ_p ∃x ∈ ℤ_p^s D(x) = n over ℚ_p, which is decidable. ∎

**Corollary 6.3.** Let U(y,t) ∈ ℤ[y,t] be any polynomial, for instance a universal one with {t : ∃y U(y,t) = 0} = W a prescribed c.e. set. For D in range and everywhere universal, the set W_D = {t ∈ ℤ : ∃y,x U(y,t) + D(x) = 0} is computable. For D not everywhere universal and c as in Theorem 3, {t : ∃y,x D(x) − cU(y,t)^k = 0} = W.

Thus adding 2k+1 (under the announced input) or min(2^k, k(k+1))+1 (unconditionally) fresh k-th powers destroys universality exactly when the added diagonal block is universal over every completion.

**Example 6.4.** k = 4, D = x_1^4 − x_2^4 + x_3^4 + … + x_9^4 (s = 9 = 2k+1). The pair a_1 = −a_2 makes D isotropic, hence universal, over every ℚ_p, and D is indefinite. So Pad(D) is decidable under the announced input. Yet D(ℤ^9) ≠ ℤ: fourth powers are 0 or 1 mod 16, and with eight plus signs and one minus sign the residues mod 16 reachable with an odd root are −1,…,8. So n ≡ 9,…,14 (mod 16) would need all roots even, hence 16 | n, which is impossible. The decision for P(y) + D(x) = 0 is therefore a genuine p-adic test on P, not "always solvable".

**Example 6.5.** D = x_1^4 + … + x_9^4 is definite, so Pad(D) is Σ⁰₁-complete (Theorem 3, real failure). The indefinite form D = x² + y² − 3z² is anisotropic over ℚ_3: x² + y² ≡ 0 (mod 3) forces 3 | x, y, hence 3 | z. An anisotropic ternary quadratic form over ℚ_p misses one square class, so D is not universal over ℚ_3, and Pad(D) is Σ⁰₁-complete. Padding by an indefinite ternary quadratic form can therefore preserve undecidability, while padding by any indefinite diagonal quadratic form in at least 5 variables, which is isotropic at every p, makes the problem decidable unconditionally.

## 7. Thresholds

| k | s for Theorems 1–2 under the announced input | unconditional s (this package) |
|---|---|---|
| 2 | 5 | 5 |
| 3 | 7 | 9 (Hua) |
| 4 | 9 | 17 (Hua) |
| 5 | 11 | 31 (Hua and Vinogradov) |
| k large | 2k+1 | k(k+1)+1 |

Finer unconditional ranges from the modern theory of the asymptotic formula in Waring's problem (about k² − k + O(√k)) can be substituted in §2 wherever a mean value of the shape MV(t) is available. We have not tracked these.

## 8. What was checked in Hexagon 2612.01182

We read §§2–4 of 2612.01182. The arithmetic input is used only through Proposition 2.1, which gives uniformity in families from weak Bombieri–Lang via Abramovich's fibered power theorem and Lang map; Lemma 2.3 shows that non-general-type subvarieties of bounded degree lie in a proper closed subset. Proposition 3.1 shows that the lifted hypersurfaces Y_{c,n} are of general type with canonical singularities. Lemma 4.1 is the double-counting bound off a hypersurface. Theorem 4.3 handles arbitrary coefficients in ℚ^×, through the dimension bound dim W ≤ k−1 for the exceptional set. We checked the logic of each step. We did not re-derive the cited geometry: Siu's invariance of plurigenera, Abramovich's theorems, and the klt computation for the weighted blow-up. Our only use is Theorem 4.3 with coefficients ±1 and target 0.
