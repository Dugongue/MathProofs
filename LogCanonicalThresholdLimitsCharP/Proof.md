# Proofs

Notation as in the README. R = K[[x₁,…,x_n]], m = (x). Numbered references "Prop. 2.3" etc. are to hexagon:2612.00684.

Inputs from 2612.00684 (all read):
- **Prop. 2.3** (uniform truncation, characteristic-free, uses Zhu's restriction inequality): for a germ (X, x) smooth of dimension n, 0 ≤ lct_x(a + m_x^d) − lct_x(a) ≤ n/d.
- **Lemma 2.4**: lct_x(a + m_x^d) = lct_0(A^n_K, b_d), where b_d ⊂ K[x] is the polynomial ideal with (x)^d ⊆ b_d whose image mod (x)^d is the image of a under étale coordinates.
- **Lemma 3.3** (under LP(ii)): lct_R(a) is a finite minimum of ratios A(E_j)/N_j over the divisors of one log principalization; in particular rational.
- **Lemma 3.6** (under LP(i)): if (x)^d ⊆ b ⊆ (x) in K[x], then lct_0(A^n_K, b) = lct_R(bR).
- **Cor. 3.7** (under LP): 0 ≤ lct_R(a + m^d) − lct_R(a) ≤ n/d.
- **Thm. 1.3** (under LP): every convergent sequence c_i → c > 0 in T_{n,p} has c = lct_R(a) for some K and some 0 ≠ a ⊆ m.

## 1. Theorem B(iii) implies LP_{n,p}

B(iii) (overview, Theorem B(iii)): X reduced, Noetherian, quasi-excellent, all residue fields F-finite, I an ideal, U = X ∖ (V(I) ∪ Sing X). Then π = π₁π₂ (blowup of I, then a blowup over X ∖ U) is proper, W is regular, I·O_W is an effective Cartier divisor, π⁻¹(X ∖ U) is an snc divisor, and π is an isomorphism over U.

Let X be regular integral (a smooth K-variety, or Spec R) and a ≠ 0. Then Sing X = ∅ and U = X ∖ V(a) is dense, so π is proper birational and an isomorphism over X ∖ V(a). Write a·O_W = O_W(−F). Every exceptional prime divisor lies over V(a), so lies in π⁻¹(V(a)); Supp F = π⁻¹(V(a)) set-theoretically. Hence Supp F ∪ Exc(π) = π⁻¹(V(a)), which is snc. That is Definition 1.1 of 2612.00684.

Hypotheses of B(iii): a smooth variety over a perfect (in particular algebraically closed) field is excellent with F-finite residue fields; R is excellent (complete local) and F-finite with F-finite residue fields because K is perfect (Prop. 3.8: the monomials x^α, α ∈ {0,…,p−1}^n, form a basis of R over R^p). ∎

## 2. Germs versus completions

**Proposition 2.** Under LP_{n,p}, for a germ (X, x, a) as in T_{n,p} with completion â ⊂ R (via étale coordinates, Ô_{X,x} ≅ R), lct_x(X, a) = lct_R(â). Hence T_{n,p} ⊆ T^for_{n,p}.

*Proof.* For each d, Lemma 2.4 gives lct_x(a + m_x^d) = lct_0(A^n, b_d), and b_d R = â + m^d because both are the inverse image in R of the same ideal of R/m^d = O_{X,x}/m_x^d. Lemma 3.6 gives lct_0(A^n, b_d) = lct_R(â + m^d). So the two sequences a_d := lct_x(a + m_x^d) and lct_R(â + m^d) coincide. By Prop. 2.3 the first tends to lct_x(a), by Cor. 3.7 the second tends to lct_R(â). ∎

## 3. The closure

**Theorem 3.** Under LP_{n,p}, closure(T_{n,p}) = T^for_{n,p}, and T^for_{n,p} ⊆ Q.

*Proof.* (⊆) Let c be a limit of c_i ∈ T_{n,p}. If c = 0 it lies in T^for by definition. If c > 0, Thm. 1.3 gives c = lct_R(a) with 0 ≠ a ⊆ m, so c ∈ T^for.

(⊇) Let c = lct_R(a), 0 ≠ a ⊆ m. For each d, let b_d ⊂ K[x] be the inverse image of the image of a in R/m^d = K[x]/(x)^d. Then (x)^d ⊆ b_d ⊆ (x) and b_d R = a + m^d, so by Lemma 3.6, lct_R(a + m^d) = lct_0(A^n_K, b_d) ∈ T_{n,p}. By Cor. 3.7 these tend to c. Also 0 = lim lct_0(A^n, (x)^d) = lim n/d (computed by one blowup of the origin), so 0 ∈ closure(T_{n,p}) (and 0 ∈ T_{n,p} by convention).

Rationality: Lemma 3.3. ∎

**Corollary 4.** Under LP_{n,p}, the set of accumulation points of T_{n,p} is contained in Q and every element of T^for_{n,p} is a limit of thresholds of m-primary polynomial ideals at the origin of A^n.

## 4. Why closedness of T_{n,p} itself is left open

In characteristic 0, de Fernex–Mustaţă show T_n is closed. In our setting, let c = lct_R(a) be computed by a divisor E on a log principalization. If the centre of E is the closed point (ord_E(m) > 0), then for d with d·ord_E(m) ≥ ord_E(a),

c ≤ lct_R(a + m^d) ≤ A(E)/ord_E(a + m^d) = A(E)/ord_E(a) = c,

so c = lct_0(A^n, b_d) ∈ T_{n,p}. If every computing divisor has non-closed centre, this fails (example n = 2, a = (x₁): lct = 1, lct(a + m^d) = lct(x₁, x₂^d) = 1 + 1/d). In that case c is the threshold of a at a non-closed point P of Spec R, i.e. of an ideal in a regular local ring with imperfect residue field κ(P); passing to a closed point of the centre needs a generic-smoothness argument that is not available here. This is the precise remaining gap.
