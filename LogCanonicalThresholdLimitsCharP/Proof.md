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

## 4. Thresholds at non-closed points of varieties (characteristic-free)

For a regular scheme X, an ideal a and a point x ∈ X (not necessarily closed), lct_x(X, a) := lct(Spec O_{X,x}, a_x) = inf A(E)/ord_E(a) over divisors E over X whose centre contains x in its closure.

**Lemma 5 (threshold formula).** Let π: Y → X be a log principalization of a on a regular excellent scheme X, with a·O_Y = O_Y(−Σ N_j E_j) and Supp ∪ Exc = ∪ E_j snc. Set A_j = 1 + ord_{E_j} K_{Y/X}. Then for every x ∈ X,

lct_x(X, a) = min { A_j/N_j : N_j > 0, x ∈ π(E_j) }.

*Proof.* Base change to Spec O_{X,x} is a log principalization of a_x. Localization preserves regularity and the snc condition, and the Jacobian ideal defining K_{Y/X} commutes with flat base change. Its divisors are the E_j that meet π⁻¹(Spec O_{X,x}). Since π(E_j) is closed, E_j meets this set iff π(E_j) contains a generization of x, iff x ∈ π(E_j). The formula for a log principalization of a regular local scheme is 2612.00684 Lemma 3.3. It is the usual computation: every divisor over an snc pair with coefficients ≤ 1 has log discrepancy ≥ 0, which is proved by blowing up centres (characteristic-free). ∎

**Proposition 6 (generic point = general closed point).** Let X be smooth of finite type over K algebraically closed of characteristic p, and assume a log principalization of a exists on X (true for dim X ≤ 2 classically, and for all dimensions under Theorem B(iii)). Let Z ⊆ X be an irreducible closed subset with generic point η. Then there is a dense open Z° ⊆ Z such that lct_x(X, a) = lct_η(X, a) for every x ∈ Z°.

*Proof.* Let Z° = Z ∖ ∪{ π(E_j) : η ∉ π(E_j) }. This is a finite union of closed sets not containing η, so Z° is dense open in Z. For x ∈ Z°, {j : x ∈ π(E_j)} = {j : η ∈ π(E_j)}. Indeed, η ∈ π(E_j) implies Z ⊆ π(E_j) ∋ x, and the reverse inclusion holds by the choice of Z°. Apply Lemma 5. ∎

So in characteristic p generic smoothness is *not* needed on varieties. The characteristic-0 step "restrict to a general closed point of the centre" works verbatim once a principalization exists.

**Corollary 7.** Let S be a regular local ring that is a localization of a finitely generated K-algebra, with residue field κ, h = dim S, e = trdeg_K κ, and 0 ≠ b ⊆ m_S. Assume principalization in dimension h + e. Then lct_S(b) ∈ T_{h+e,p}. In particular, for a finitely generated field L ⊃ K of transcendence degree e, the threshold at an L-rational point of any ideal on A^h_L lies in T_{h+e,p}.

*Proof.* S = O_{X,x} for a point x of a finite-type K-scheme. The regular locus is open, so shrink X to be smooth; then dim X = h + e. Take Z = closure of x and apply Proposition 6: lct_S(b) = lct_y(X, b) for closed points y ∈ Z°. ∎

**Corollary 8 (algebraic power series).** Under LP_{n,p}, the thresholds of nonzero ideals of the henselization K⟨x₁, …, x_n⟩ (algebraic power series) form exactly T_{n,p}.

*Proof.* An ideal of K⟨x⟩ is the germ at a point u of an ideal on an étale neighbourhood (U, u) → (A^n, 0). U is a smooth variety, so its threshold is in T_{n,p}; the threshold is the same for the germ and its completion (Proposition 2). Conversely, a germ on a smooth variety becomes, in étale coordinates, an ideal of K⟨x⟩ with the same completion. ∎

## 5. Height reduction for formal thresholds

**Proposition 9.** Assume LP_{n,p}. Let 0 ≠ a ⊆ m ⊂ R = K[[x₁, …, x_n]] and c = lct_R(a) > 0. Suppose some divisor computing c has centre a prime P of height 1 or of height n. Then c ∈ T_{n,p}.

*Proof.* Height n: the centre is the closed point, and §3 of the first version (repeated here) applies. For d with d·ord_E(m) ≥ ord_E(a), we have c ≤ lct(a + m^d) ≤ A(E)/ord_E(a + m^d) = c, so c = lct_R(a + m^d) = lct_0(A^n, b_d) ∈ T_{n,p} by 2612.00684 Lemma 3.6. Height 1: R is a UFD, so P = (f), and R_P is a DVR. The only divisor centred at the closed point of R_P is P itself, with A = 1, so c = 1/N with N = ord_P(a) ≥ 1. Also 1/N = lct_0(A^n, (x₁^N)). ∎

**Theorem 10.** T^for_{2,p} = T_{2,p}, unconditionally. More precisely, T_{1,p} and T_{2,p} are closed, and every threshold of an ideal of K[[x, y]] is the threshold of a polynomial ideal.

*Proof.* For n ≤ 2, LP_{n,p} holds classically. Ideals on regular excellent two-dimensional schemes are principalized by blowing up closed points, and the total transform is then made snc by further point blowups; this is embedded resolution of curves on regular surfaces (Zariski, Abhyankar, Lipman; Cossart–Jannsen–Saito for the excellent case). In dimension 2 every prime is of height 1 or 2, so Proposition 9 gives T^for_{2,p} ⊆ T_{2,p}. The other inclusion is Proposition 2. Closedness: closure(T_{2,p}) = T^for_{2,p} by Theorem 3; that step uses 2612.00684 Theorem 1.3. For a route independent of 2612.00684, see Theorem 11. ∎

## 6. The two-dimensional set explicitly

Let M_2 be the set of thresholds of monomial ideals of K[x, y]. By the toric log resolution (characteristic-free), lct(a) = 1/t(a), where t(a) = min{ s : (s, s) ∈ conv(exponents of a) + R²_{≥0} }. M_2 does not depend on the field.

**Theorem 11.** For every prime p, T_{2,p} = M_2 ∪ {0}, and this set is closed. Consequently T_{2,p} is the same set for all p, and it equals the set of thresholds of formal ideals in two variables.

*Proof.* Equality. Let c = lct_0(A, a) with A a smooth surface over K algebraically closed of characteristic p. If c is computed by a non-exceptional prime divisor C on a log resolution, then c = 1/ord_C(a) = lct(x^N) ∈ M_2. Otherwise, by Ishii (arXiv:1905.12792, Theorem 1.5) every exceptional divisor computing c is obtained by a weighted blowup, and c = lct_0(A²_K, a*) for a monomial ideal a*, so c ∈ M_2. Conversely M_2 ⊆ T_{2,p}.

Closedness, by elementary means. Let c_i ∈ M_2, c_i → c > 0, and t_i = 1/c_i ≤ T. The point (t_i, t_i) lies on the boundary of a Newton polyhedron P_i. If it is a vertex or lies on an unbounded edge, then t_i is an integer and c_i = 1/N_i. Bounded N_i take finitely many values, so the limit is attained. Otherwise it lies inside a compact edge from u = (a, b) to v = (a′, b′), lattice points with a < t_i < a′ and b > t_i > b′. Then a, b′ ≤ T, so we may pass to a subsequence where a and b′ are constant. Write X = b − a and Y = a′ − a. Along the edge,

t_i = a + X·Y / (X + Y + (a − b′)).

If b and a′ stay bounded, there are finitely many values. If b → ∞ with a′ fixed, t_i → a′, so c = 1/a′ ∈ M_2. The symmetric case gives 1/b′. If both b and a′ → ∞, then X·Y/(X + Y + T) → ∞, contradicting t_i ≤ T. Finally 0 ∈ T_{2,p} by convention. ∎

Ishii's paper also gives ACC for this set (Corollary 1.7 there), so we claim nothing new about ACC in dimension 2.

## 7. Where the general case stands

By Proposition 9, closedness of T_{n,p} (n ≥ 3) can fail only through a formal ideal a whose threshold is computed *only* by divisors with centre P of height h, 2 ≤ h ≤ n − 1. We record the reduction and the precise obstruction.

(a) *Normalization.* Let A = R/P and L = Frac A. Then [L : L^p] = p^{e}, e = n − h (Kunz; K perfect). Choose z₁, …, z_e ∈ m_A whose differentials form a basis of Ω_L. The dx_i span Ω_L, so z can be taken among the coordinates x_i. Perturb z_i by λ g^p, with λ ∈ K general and g avoiding the relevant minimal primes; this does not change dz_i or the linear parts, and makes z a system of parameters of A. Then R = K[[z, y]] with y the other coordinates, A is finite over K[[z]], and L/K((z)) is finite *separable*.

(b) *Algebraization in y.* A = K[[z]][ȳ] (complete Nakayama), so P_B := P ∩ K[[z]][y] satisfies P = P_B R, and K[[z]][y]_{P_B} → R_P is flat, local, with trivial residue extension. They have the same completion. Truncating at the closed point of R_P (the computing divisor is centred there), we get c = lct of a P_B-primary ideal b of K[[z]][y]_{P_B}. After inverting K[[z]] ∖ 0, c = lct of an ideal of M[y] at a closed point with residue field L, where M = K((z)). After the separable (hence regular) base change to the separable closure, it is the threshold at a rational point of an ideal of M^s[y].

(c) *Obstruction.* If the coefficients of b could be taken in a finitely generated field F ⊂ M^s with M^s/F separable, Corollary 7 would finish: c ∈ T_{h + trdeg F, p}, and trdeg F = e because separability forces p-degree(F) ≤ p-degree(M^s) = e. But a finitely generated F containing a coefficient transcendental over K(z) has p-degree > e, so M^s/F is never separable then. Inseparable base change can change thresholds. Example: over K(t), lct_0(y₁^p + t y₂^p) = 2/p, computed by one blowup of the origin with regular strict transform; over K(t)^{1/p} it is 1/p. So the remaining question is whether thresholds over M = K((z₁,…,z_e)) with transcendental coefficients are already thresholds of polynomial ideals in n = h + e variables. In the example the answer depends only on whether a coefficient is a p-th power in M, a "differential" condition that polynomial coefficients can imitate. We have no general argument, and Artin approximation does not apply to such conditions.

