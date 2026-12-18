# Strong multiplicity one fails for thin exceptional sets

## Headline

For every degree d ≥ 7 and every integer D ∈ {0, 2, 3, 4, ...} there are arbitrarily many distinct primitive entire members of the Selberg class S, of degree d and with one common functional equation, whose Euler factors are all equal to one and the same polynomial factor of local degree D at every prime outside a set E of primes with Σ_{p∈E} 1/p < ∞. Consequently strong multiplicity one fails in S for exceptional sets of density zero (it is known to hold for exceptional sets of size ≪ x^{1/2−δ}), the degree is not determined by the Euler factors off a thin set, the local degree is unrelated to the degree, and the matrices of leading prime-sum coefficients realised by distinct primitive functions of one fixed degree d ≥ 7 are exactly the positive semidefinite Hermitian matrices.

## Results

| No. | Statement | Status |
|---|---|---|
| 1 | Gu's prescription theorem holds with any generic local degree D ∈ {0,2,3,...} in place of d | PROVED (given Gu, Theorem 2.1 and its proof; unrefereed) |
| 2 | Thin-set failure of strong multiplicity one: distinct primitive F_1,...,F_m of degree d, same functional equation, identical Euler factors (of local degree D) outside E, Σ_E 1/p < ∞, #E(x) ≤ (1+o(1))x/(log x)^2 | PROVED (given Theorem 1) |
| 2.1 | Degree is not determined off thin sets: primitive F, G of degrees d ≠ d′ (both ≥ 7) with F_p = G_p = 1 for every prime p ∉ E | PROVED (given Theorem 1) |
| 2.2 | A primitive member of S of positive degree can have Euler product supported on a thin set of primes (F_p = 1 for p ∉ E) | PROVED (given Theorem 1) |
| 3 | Fixed-degree matrix characterisation: for d ≥ 7, D ≥ d, the leading prime-sum matrices of m distinct primitive degree-d functions with unit-root polynomial Euler products of local degree ≤ D are exactly K_{D,m}; over all D, exactly the PSD Hermitian matrices (real PSD for real coefficients) | PROVED (given Theorem 1) |
| 4a | Rigidity below 1/2: if Σ_n \|b_F(n) − b_G(n)\| n^{−σ_0} < ∞ for some σ_0 < 1/2, then F = G | PROVED |
| 4b | Sharpness up to the interval [1/2, 1]: F ≠ G (even of different degrees) with Σ_n \|b_F(n) − b_G(n)\| n^{−1} < ∞ | PROVED (given Theorem 1) |
| 4c | Same with exponent 3/5: F, G of degrees 25 and 26 with Σ_n \|b_F(n) − b_G(n)\| n^{−3/5} < ∞ | CONDITIONAL (GRH for Dirichlet L-functions, including RH for ζ, used in Gu, Lemma 10.1) |
| 5 | No invariant computed from Euler factors off a thin set detects primitivity, number of primitive factors, multiplicities or degree; in every integer degree D ≥ 14 there are a primitive F and a product F′ = P_1P_2 of distinct primitives with F_p = F′_p = 1 off a thin set | PROVED (given Theorem 1) |
| 6 | Status table of the classical consequences of orthogonality (unique factorisation, strong multiplicity one, Artin, non-vanishing on Re s = 1, Rankin–Selberg pole, orthogonality in degrees ≤ 6) | survey of what 1–5 settle; items marked individually |

Throughout, "unrefereed December 2026 preprint" refers to: Q. Gu, "Counterexamples to Selberg's orthogonality conjectures", Zenodo record 25302608, latest version (cited as [Gu]). Gu's numbering: Theorem 1.1 (pair G_±), Theorem 1.2 (matrix range for local degree d), Theorem 1.3 (twists), Theorem 2.1 (prescription), Proposition 3.1 (bound for products), Lemma 3.2 (Mellin criterion), Lemma 4.1 (signs), Lemma 5.1 (interpolation weights), Propositions 5.2–5.3, Proposition 6.3 (fixed point), Proposition 7.1 (primitivity), Theorem 8.1 (twisted prescription), Lemma 10.1 (character sums over primes), Theorem 14.1 (absolute convergence). The other two December 2026 preprints of the cluster (Hexagon 2612.03803, real degrees; Hexagon 2612.03876, a GRH counterexample in S) are not used in any proof below; neither discusses multiplicity one, local degree or factorisation.

Other inputs: K. Soundararajan, "Strong multiplicity one for the Selberg class", arXiv math/0210299 (Canad. Math. Bull. 2004) [Sou]; M. Farmer, "Strong multiplicity one for the Selberg class", arXiv 2101.02771 [Far]; J. Kaczorowski and A. Perelli, "Twists by Dirichlet characters and polynomial Euler products of L-functions" I and II, arXiv 2303.02417 and 2303.02420 [KP-I], [KP-II]; J. B. Conrey and A. Ghosh, Duke Math. J. 72 (1993) [CG]; M. R. Murty, Bull. AMS 31 (1994) [Mur]; L. Guth and J. Maynard, Ann. of Math. 203 (2026) (used inside [Gu], Section 4).

## Conventions

S is the Selberg class in Booker's form as recalled in [Gu, Section 2]: F(s) = Σ a_F(n) n^{−s}, Ramanujan bound, (s−1)^m F entire of finite order, functional equation Λ_F(s) = Q^s Π Γ(λ_j s + μ_j) F(s) = ω \overline{Λ_F(1 − \bar s)}, degree d_F = 2Σλ_j, and log F(s) = Σ_{n} b_F(n) n^{−s} with b_F supported on prime powers and b_F(p^k) ≪ p^{kθ}, θ < 1/2. Primitive means primitive in all of S. For a prime p, F_p denotes the Euler factor. A unit-root polynomial Euler factor of local degree D is F_p(s) = Π_{ν=1}^{D} (1 − α_{p,ν} p^{−s})^{−1} with |α_{p,ν}| = 1; then |b_F(p^k)| ≤ D/k and |a_F(p)| ≤ D. ⟨F,G⟩_x = Σ_{p≤x} a_F(p) \overline{a_G(p)}/p.

The thin set. Following [Gu, Section 4.1], B_0 is the set of primes p ≥ 3 at which ⌊Σ_{3≤q≤p} 1/log q⌋ increases. Then Σ_{p∈B_0} 1/p < ∞ [Gu, (4.4)] and #(B_0 ∩ [1,x]) ≤ 1 + Σ_{3≤q≤x} 1/log q = (1+o(1)) x/(log x)^2 by the prime number theorem.

The local polynomial. For D ≥ 2, ξ ∈ C with |ξ| = 1 and 0 ≤ r < D put h = ⌊D/2⌋, e = D − 2h, u = (r − e)/(2h), u_i = u + (1 − |u|)(2i − h − 1)/(2h) (1 ≤ i ≤ h), and

R^{(D)}_{rξ}(Z) = (1 − ξZ)^e Π_{i=1}^{h} (1 − 2u_iξZ + ξ^2Z^2).

The u_i are distinct points of (−1, 1) with mean u, so the D roots are simple and of modulus one (the quadratic factor has reciprocal roots ξ(u_i ± i(1−u_i^2)^{1/2})), and the linear coefficient of 1/R is ξ(e + 2hu) = rξ. For D = d this is Gu's R_T. For D = 0 put R^{(0)} ≡ 1 (and only r = 0 is allowed). D = 1 is excluded because one unit root cannot have trace of modulus < 1.

---

## 1. Gu's prescription theorem with generic local degree

**Theorem 1 (PROVED, given [Gu]).** Fix integers d ≥ 7, m ≥ 1 and D ∈ {0, 2, 3, ...}, and complex functions v_1, ..., v_m on the primes with |v_j(p)| ≤ 1 (for D = 0 only t = 0 below). There are an integer L, Y = L^{d/2}, signs ε_p ∈ {±1}, and pairwise distinct primitive entire functions F_{j,t} ∈ S (1 ≤ j ≤ m, t ∈ C, |t| ≤ D) of degree d, all with the functional equation

Λ(s) = (L^2/π)^{ds/2} Γ(ds/2) F(s) = \overline{Λ(1 − \bar s)},

such that:
1. for p > Y with p ∉ B_0, the Euler factor of F_{j,t} is 1/R^{(D)}_{T_p}(ε_p p^{−s}) with T_p = t v_j(p)(1 − 1/log p) (with Gu's choice of the phase ξ: ξ = e^{iϑ}v_j(p)/|v_j(p)| where t = |t|e^{iϑ}, ξ = 1 if v_j(p) = 0);
2. for 2 < p ≤ Y the Euler factor is (1 − (ε_p p^{−s})^d)^{−1}; at p = 2 it is 1/R^{(d)}_{T_2}(ε_2 2^{−s}) with T_2 = (j + t/(4 max(D,d)))/(m+1); for p ∈ B_0, p > Y, it is 1/P_{c_p}(p^{−s}) with P_c(Z) = (1 − cZ/2)^2 − Z^{d−2}(Z − \bar c/2)^2 and |c_p| ≤ (log p)^{−3};
3. Σ_p |a_F(p)\overline{a_G(p)} − t\bar u v_j(p)\overline{v_l(p)}| / p < ∞ for F = F_{j,t}, G = F_{l,u}.

All local roots have modulus one; real t and v_j give real coefficients.

*Proof.* For D = d this is [Gu, Theorem 2.1] together with the explicit description of the construction in [Gu, Section 4] (the final function is a_c = A ∗ B_c, where A has the stated factors off B_0 and B_c has factor 1 off B_0 [Gu, Section 4.1–4.3]). For general D we replace R^{(d)}_{T_p} by R^{(D)}_{T_p} at the primes p > Y outside B_0 and check every place where the factors of A enter Gu's argument. They enter only through the following, and none uses that the local degree of A equals d:

- *Coefficient bounds* [Gu, Section 4.4]: |A_0(n)| + |b_0(n)| ≪_{D,η} n^η and the same for Lipschitz constants in (r_0, ϑ). For unit roots of local degree D the coefficient of order l of 1/R is at most binom(l+D−1, D−1) and of R at most binom(D, l); the Lipschitz argument is the one in [Gu] with 2D in place of 2d. For D = 0, A is supported on Y-smooth d-th powers (times powers of 2) and the bounds are trivial.
- *Lemma 4.1 (signs).* Its proof uses only the bound just stated, the kernel bounds (4.6) for Ω (which depend on the degree d of the functional equation, not on A), and a moment computation over random signs. Constants now depend on D; Gu fixes L first and then chooses signs, and all later estimates are uniform over the signs satisfying the lemma [Gu, end of Section 4 and Section 6.2]. For D = 0 the three estimates of the lemma hold for every choice of signs, since Σ_{n∈I_M}|A(n)| ≪ M^{1/d+ε}.
- *Sections 5–6* (interpolation operator D, error operator E, recovery, fixed point) use A and its inverse b only through Lemma 4.1, through |A(m)| ≪ m^{ε_0}, and through Σ_m |b(m)| m^{−1−δ} ≪ 1. The majorants h, u of Section 6.1 involve only the factors on B_0.
- *Lemma 3.2 (Mellin criterion)* needs only the coefficient and Euler product axioms, which hold because all local roots have modulus one (Ramanujan bound as after [Gu, (2.3)], with the local degree max(D,d) in place of d).
- *Proposition 7.1 (primitivity)* uses the master identity [Gu, (6.4)], Lemma 4.1 (through (7.1)) and Proposition 3.1; the latter depends only on the degree d of the functional equation and the Conrey–Ghosh degree bound.
- *Proof of Theorem 2.1* (distinctness and item 3): distinctness comes from the coefficient ε_2T_2 at 2, unchanged. Off B_0 and above Y the common sign cancels in a_F(p)\overline{a_G(p)}, giving t\bar u v_j\bar v_l(1 − 1/log p)^2; at the remaining primes |a(p)| ≤ max(D,d) and Σ_{B_0}1/p < ∞.

The value at 2 uses |T_2| < 1 ≤ d, so the factor at 2 is Gu's degree-d factor. The only change at 2 is 4 max(D,d) in place of Gu's 4d, which keeps |t/(4 max(D,d))| ≤ 1/4 when |t| ≤ D > d, so Gu's distinctness argument and his bound |j + t/(4d)| ≥ 3/4 (used for Lipschitz constants) go through unchanged. ∎

*Remark.* Gu's restriction "local degree = d" in (1.1) of [Gu] is a choice made for the theorem statements, not a requirement of the method. Theorem 1 is used below only through items 1–3.

---

## 2. Strong multiplicity one fails for thin exceptional sets

**Theorem 2 (PROVED, given Theorem 1).** Let d ≥ 7, m ≥ 1 and D ∈ {0, 2, 3, ...}, and let r be a real number with 0 ≤ r < D (r = 0 if D = 0). There are a finite set of primes P_0 and pairwise distinct primitive entire F_1, ..., F_m ∈ S of degree d, with real coefficients and one common functional equation, such that for every prime p ∉ E := P_0 ∪ B_0 all F_j have the same Euler factor, namely 1/R^{(D)}_{T_p}(ε_p p^{−s}) with T_p = r(1 − 1/log p) and a sign ε_p independent of j (a unit-root polynomial factor of local degree exactly D; for D = 0 the factor is 1). Here

Σ_{p∈E} 1/p < ∞,  #{p ≤ x : p ∈ E} ≤ (1 + o(1)) x/(log x)^2.

*Proof.* Apply Theorem 1 with v_1 = ... = v_m ≡ 1 and t = r (real, |t| < D). Put F_j = F_{j,r} and P_0 = {p ≤ Y}. By item 1, for p > Y, p ∉ B_0, the factor of F_j is 1/R^{(D)}_{T_p}(ε_p p^{−s}) with T_p = r(1 − 1/log p), ξ = 1, independent of j, and the sign ε_p is common to all j. The F_j are distinct, primitive, entire, of degree d, with the common functional equation of Theorem 1, and real. The two bounds on E are those for B_0 recorded in the Conventions. ∎

(The traces at p ∉ E are ε_p r(1 − 1/log p); what matters is that the Euler factor is the same for all j.)

**Corollary 2.0 (thin-set strong multiplicity one fails).** There are F ≠ G in S, primitive, entire, with the same functional equation, such that F_p = G_p (hence a_F(p^k) = a_G(p^k) for all k) for every prime outside a set E with Σ_E 1/p < ∞ and #E(x) ≪ x/(log x)^2.

*Context.* Murty and Murty proved strong multiplicity one when a_F(p) = a_G(p) and a_F(p^2) = a_G(p^2) for all but finitely many p; Soundararajan [Sou, Theorem] proved: if a_F(p) = a_G(p) for p ∉ E with #E(x) ≪ x^{1/2−δ}, then d_F = d_G, and F = G under a weak average condition on a_F(p^2) − a_G(p^2); Farmer [Far, Theorem 1.1] weakened the p^2 condition. In Corollary 2.0 the p^2 (indeed all p^k) coefficients agree off E, so every hypothesis of these theorems except the size of E is satisfied. Hence:

> The largest admissible exceptional sets for strong multiplicity one in S lie between x^{1/2−δ} (sufficient, [Sou], [Far]) and x/(log x)^2 (insufficient, Corollary 2.0). In particular, unlike for cuspidal automorphic representations, agreement of all Euler factors on a set of primes of density one does not determine a member of S.

**Corollary 2.1 (degree is not determined off thin sets; PROVED).** For any integers d ≠ d′, both ≥ 7, there are primitive entire F, G ∈ S with d_F = d, d_G = d′ and F_p = G_p = 1 for every prime p outside a set E with Σ_E 1/p < ∞ and #E(x) ≪ x/(log x)^2.

*Proof.* Apply Theorem 2 with D = 0 in degree d and in degree d′; take E to be the union of the two exceptional sets (B_0 together with two finite sets). No common choice of signs is needed because the factor 1 is unaffected by Z ↦ ε_pZ. ∎

This contrasts with the first assertion of [Sou, Theorem] (d_F = d_G when E ≪ x^{1/2−δ}).

**Corollary 2.2 (thin prime support; PROVED).** For every d ≥ 7 there is a primitive entire F ∈ S of degree d whose Euler product is supported on a set of primes E with Σ_E 1/p < ∞ (F_p = 1 for p ∉ E). For such F, log F(s) converges absolutely on Re s ≥ 1 (since Σ_{p∈E}Σ_k (d/k)p^{−k} < ∞), so F has no zero and no pole on Re s ≥ 1, |log F| is bounded there, Σ_{p≤x}|a_F(p)|^2/p = O(1), and the formal Rankin–Selberg product L(s, F × \bar F) = Π_p Π_{ν,μ}(1 − α_{p,ν}\bar α_{p,μ}p^{−s})^{−1} is holomorphic and non-zero at s = 1 (no pole).

**Corollary 2.3 (local degree is unrelated to degree; PROVED).** For every d ≥ 7 and every D ∈ {0, 2, 3, ...} there is a primitive entire F ∈ S of degree d with a polynomial Euler product whose local degree equals D at all primes outside a thin set E. For degree 2, Kaczorowski and Perelli [KP-I, Theorem 4] proved local degree exactly 2 at all large p under twist-regularity hypotheses; Corollary 2.3 shows that in degree ≥ 7 some hypothesis of this kind is indispensable for any analogous statement.

---

## 3. Which prime-sum matrices occur in a fixed degree

For D ≥ 1 and m ≥ 1 let K_{D,m} = \overline{conv}{ww^* : w ∈ C^m, |w_j| ≤ D} (Gu's notation), and K^R_{D,m} the real analogue.

**Theorem 3 (PROVED, given Theorem 1).** Let d ≥ 7, D ≥ d and m ≥ 1. A Hermitian m×m matrix M satisfies

(⟨F_j, F_l⟩_x)_{j,l} = M log log x + O(1)   (3.1)

for some distinct primitive entire F_1, ..., F_m ∈ S of degree d with unit-root polynomial Euler products of local degree ≤ D at every prime, if and only if M ∈ K_{D,m}. One may take all F_j with one functional equation; with real coefficients the same holds with K^R_{D,m}. Consequently, for every d ≥ 7 the set of matrices M occurring in (3.1) for distinct primitive degree-d members of S with unit-root polynomial Euler products is exactly the cone of positive semidefinite Hermitian matrices (real symmetric PSD for real coefficients).

*Proof.* Necessity: |a_{F_j}(p)| ≤ D, so the matrix in (3.1) divided by Σ_{p≤x}1/p is a convex combination of w(p)w(p)^* with w(p) in the closed polydisc of radius D; let x → ∞ (Mertens). Sufficiency: repeat Gu's proof of his Theorem 1.2 [Gu, Section 2.1] verbatim with D in place of d: choose vectors w_n in the polydisc of radius D greedily so that E_n = Σ_{k≤n}(w_kw_k^* − M) satisfies ‖E_n‖ ≪ √n, set v_j(p_n) = (w_n)_j/D, apply Theorem 1 (local degree D at p > Y outside B_0, which is allowed since D ≥ d ≥ 7 ≥ 2) with t = D and take F_j = F_{j,D}. All local degrees are ≤ D (degree D off B_0 ∪ [2,Y], degree d ≤ D elsewhere). Item 3 of Theorem 1 and partial summation give (3.1). For the last sentence: necessity of PSD is the limit of averages of ww^*; conversely, if M = QQ^*, M is the average of the outer products of the columns of √m Q, so M ∈ K_{D,m} as soon as D ≥ max(d, √m max|Q_{jl}|). ∎

*Comment.* Gu shows that every PSD matrix occurs if the common degree is allowed to grow, and that in degree d with local degree d the set is K_{d,m}. Theorem 3 shows that the governing parameter is the local degree, not the degree: already in degree 7 every PSD matrix occurs. In particular sup{n_F : F ∈ S primitive, d_F = 7} = ∞ for the diagonal coefficient n_F (Selberg's conjectures would give n_F ≤ d_F^2 for every F, since F = Π P_i^{e_i} with Σ e_i d_{P_i} = d_F and d_{P_i} ≥ 1).

---

## 4. Rigidity under power-saving closeness: threshold in [1/2, 1]

Say F, G ∈ S are *σ_0-close* if Σ_{n≥2} |b_F(n) − b_G(n)| n^{−σ_0} < ∞.

**Theorem 4a (PROVED).** If F, G ∈ S are σ_0-close for some σ_0 < 1/2, then F = G.

*Proof.* Put H = F/G = exp(Σ (b_F − b_G)(n) n^{−s}). Writing H(s) = Σ c(n) n^{−s}, we have Σ|c(n)|n^{−σ} ≤ exp(Σ|b_F − b_G|(n) n^{−σ}) < ∞ and |H(s)| ≥ exp(−Σ|b_F−b_G|(n)n^{−σ}) for Re s ≥ σ_0. So H and 1/H are holomorphic and bounded on Re s ≥ σ_0, and c is multiplicative (H is the exponential of a series supported on prime powers).

Step 1 (Stirling). For F ∈ S and fixed σ, as |t| → ∞,

|F(σ + it)| = (q_F |t|^{d_F})^{1/2 − σ} (1 + o(1)) |F(1 − σ + it)|,  q_F = Q^2 Π_j λ_j^{2λ_j}.

Indeed F(s) = ω Q^{1−2s} [Π Γ(λ_j(1−s) + \bar μ_j)/Π Γ(λ_j s + μ_j)] \bar F(1 − s) with |\bar F(1−s)| = |F(1 − σ + it)|, and |Γ(x + iy)| = (2π)^{1/2}|y|^{x−1/2}e^{−π|y|/2}(1 + o(1)) gives the ratio (λ_j|t|)^{λ_j(1−2σ)}(1 + o(1)) for each j (the exponential factors coincide because the imaginary parts of the two arguments have equal modulus). As an identity of meromorphic functions, H(s)·(gamma ratio for G)/(gamma ratio for F) = (ω_F/ω_G)(Q_F/Q_G)^{1−2s}\bar H(1 − s), so for σ_0 < σ < 1 − σ_0 and |t| large

|H(σ + it)| = (q_F/q_G)^{1/2−σ} |t|^{(d_F − d_G)(1/2−σ)} (1 + o(1)) |H(1 − σ + it)|.   (4.1)

Step 2 (degrees). Take σ ∈ (σ_0, 1/2). Both H(σ+it) and H(1−σ+it) are bounded above and below, so (4.1) forces d_F = d_G.

Step 3 (mean values). For σ ∈ (σ_0, 1 − σ_0), absolute convergence gives lim_{T→∞} (2T)^{−1}∫_{−T}^{T}|H(σ+it)|^2 dt = Σ_n |c(n)|^2 n^{−2σ}. With d_F = d_G and K := q_F/q_G, (4.1) and boundedness give, for all σ in this interval,

Σ_n |c(n)|^2 n^{−2σ} = K^{1−2σ} Σ_n |c(n)|^2 n^{−2(1−σ)}.

Put y = 1 − 2σ ∈ (−η, η), η = 1 − 2σ_0 > 0, and w_n = |c(n)|^2/n. Then Σ_n w_n e^{y log n} = Σ_n w_n e^{y(log K − log n)} for |y| < η. The left side is the moment generating function of the finite positive measure μ = Σ w_n δ_{log n}, the right side that of its image under x ↦ log K − x; both are finite on an open interval containing 0, so the measures coincide. Since μ has an atom at 0 (w_1 = 1), it has an atom at log K, so K is a positive integer, and supp μ ⊂ (−∞, log K], i.e. c(n) = 0 for n > K. Thus H is a Dirichlet polynomial with multiplicative coefficients: H(s) = Π_{p≤K} h_p(p^{−s}) with polynomials h_p, h_p(0) = 1.

Step 4. The hypothesis is symmetric in F and G, so 1/H = Π_p g_p(p^{−s}) with polynomials g_p. Multiplicativity gives h_p g_p = 1 as power series, hence h_p = g_p = 1 and H = 1. ∎

*Corollary 4a.1.* If F, G ∈ S have unit-root polynomial Euler products of bounded local degree and F_p = G_p for all p outside a set E with #E(x) ≪ x^{1/2−δ}, then F = G. (Take σ_0 ∈ (1/2 − δ, 1/2): Σ_{p∈E}Σ_k (2D/k) p^{−kσ_0} < ∞.) This is the full-local-factor analogue of [Sou]; it is consistent with, and complementary to, Corollary 2.0.

**Theorem 4b (PROVED, given Theorem 1).** There are primitive F ≠ G in S, of degrees 7 and 8, which are 1-close. *Proof.* Corollary 2.1: b_F − b_G is supported on prime powers of primes in E, with |b_F(p^k)| + |b_G(p^k)| ≤ 16/k, and Σ_{p∈E}Σ_k (16/k)p^{−k} ≤ 32 Σ_{p∈E} 1/p < ∞. ∎ Same-degree 1-close pairs with a common functional equation come from Corollary 2.0.

**Theorem 4c (CONDITIONAL on GRH for all Dirichlet L-functions, including RH for ζ).** There are primitive F ≠ G in S of degrees 25 and 26 which are 3/5-close.

*Proof.* [Gu, Theorem 14.1] gives, for each d ≥ 25, a primitive F ∈ S of degree d with local factors 1/P^*_{a(p)}(p^{−s}) of local degree d with unit roots and |a(p)| ≪ p^{−0.4}(log p)^{−3}. Then Σ_p|b(p)|p^{−3/5} ≪ Σ_p 1/(p(log p)^3) < ∞ and Σ_pΣ_{k≥2}(d/k)p^{−3k/5} < ∞. Take F of degree 25, G of degree 26 and use |b_F − b_G| ≤ |b_F| + |b_G|. The theorem of Gu depends on his Lemma 10.1, which uses non-vanishing of all Dirichlet L-functions in Re s > 1/2 (announced by Alpöge and by Liu in 2026), hence the condition. ∎

**Summary of Section 4.** Let σ* be the infimum of σ_0 for which two distinct members of S can be σ_0-close. Then 1/2 ≤ σ* ≤ 1 unconditionally, and σ* ≤ 3/5 under GRH for Dirichlet L-functions; the same bounds hold for the threshold at which the degree stops being determined. The exact value of σ* is open (Question Q2).

---

## 5. Factorisation invariants are invisible off thin sets

**Theorem 5 (PROVED, given Theorem 1).** Let E be a thin set as in Theorem 2 (enlarged by finitely many primes as needed). For every integer D ≥ 7 there is a primitive entire F ∈ S of degree D with F_p = 1 for p ∉ E; and for every decomposition D = d_1 + ... + d_r with all d_i ≥ 7 and every choice of multiplicities, there is a product F′ = Π P_i^{e_i} of distinct primitive entire P_i of degrees d_i (Σe_id_i = D) with F′_p = 1 for p ∉ E. Consequently, no quantity determined by the Euler factors at primes outside a set with Σ1/p < ∞ (in particular the prime sums ⟨F, F⟩_x, the pole order of the formal Rankin–Selberg product at s = 1, the asymptotics of Σ_{p≤x} a_F(p) log p, any density statement about a_F(p)) can detect whether a member of S is primitive, how many primitive factors it has, their multiplicities, or its degree.

*Proof.* Theorem 2 with D = 0 in degree D (for F) and in degrees d_i (for the P_i, with distinct j to ensure distinctness when degrees repeat), and Corollary 2.1 for the union of exceptional sets. Products of functions with factor 1 off E have factor 1 off E. ∎

*Meaning for the Conrey–Ghosh deduction.* [CG, Proposition 4.4] derives unique factorisation from orthogonality by reading off the multiplicities e_i from ⟨F, P_i⟩_x. Theorem 5 shows that this mechanism cannot be rescued by any weaker statement about prime coefficients that ignores a set of primes with Σ1/p < ∞ (for instance by orthogonality "on a set of primes of density one").

---

## 6. Status of the consequences of orthogonality

| Consequence (source of the conditional proof) | Status after Gu and Theorems 1–5 |
|---|---|
| Selberg's diagonal/mixed orthogonality, d ≥ 7 | false [Gu, Theorems 1.1, 1.2]; the occurring matrices in fixed degree d ≥ 7 are all PSD matrices (Theorem 3) |
| Orthogonality in degrees 2 ≤ d ≤ 6 | OPEN. Degree 1 holds by the Kaczorowski–Perelli classification; no elements in 1 < d < 2 (Kaczorowski–Perelli). Gu's method stops at d = 7 because its kernel estimate [Gu, (4.6), (5.4)] needs B_d = ⌊(d−1)/2⌋ ≥ 3 and Proposition 3.1 needs the exponents checked there "already at d = 7"; nothing in Theorems 1–5 reaches d ≤ 6 |
| Unique factorisation into primitives (Conrey–Ghosh) | OPEN. Its standard proof cannot be repaired by prime data off thin sets (Theorem 5); see Q1 for the obstruction to a counterexample by Gu's method |
| Strong multiplicity one (Murty–Murty; Kaczorowski–Perelli; Soundararajan; Farmer) | finite exceptional sets: OPEN in general (true with p^2 information, [Sou], [Far]; true for full local factors, Corollary 4a.1); density-zero exceptional sets: FALSE (Corollary 2.0); power-saving closeness: true below 1/2, false at 1, false at 3/5 under Dirichlet GRH (Theorem 4) |
| Degree determined by a_F(p) off small sets ([Sou], first part) | false for sets with Σ1/p < ∞ (Corollary 2.1) |
| Artin's conjecture from orthogonality (Murty [Mur, Theorem 3.1]) | the implication becomes vacuous; no counterexample possible from these methods (Artin L-functions have fixed Euler products). The deduction would survive if orthogonality held for the primitive factors in S of the finitely many Hecke L-functions in a Brauer decomposition; whether those factors can be Gu-type functions is OPEN |
| Non-vanishing on Re s = 1 and the prime number theorem for S (Kaczorowski–Perelli, under normality) | not refuted: the thin-support functions of Corollary 2.2 satisfy both trivially. Whether some F ∈ S vanishes on Re s = 1 is OPEN (Q3) |
| Rankin–Selberg structure (pole of L(s, F×\bar F) at 1) | false: no pole for Corollary 2.2 functions; natural boundary on Re s = 1 for suitable pairs [Gu, Corollary 2.2] |

---

## What is new relative to the sources

- Theorem 1: Gu states and proves his prescription theorem only with local degree equal to the degree; the observation and verification that the proof allows any generic local degree D ∈ {0,2,3,...} is new.
- Theorem 2 / Corollary 2.0: Gu does not discuss strong multiplicity one; the identical-Euler-factor property off B_0 is implicit in his construction but not stated. The comparison with [Sou], [Far] (threshold between x^{1/2−δ} and x/(log x)^2) is new.
- Corollary 2.1: new (degree not determined off thin sets; needs D = 0).
- Corollaries 2.2, 2.3: new (thin prime support; arbitrary local degree in fixed degree).
- Theorem 3: new; Gu's Theorem 1.2 is the case D = d, and his PSD remark needs growing degree.
- Theorem 4a: elementary and close in spirit to classical strong multiplicity one arguments; we did not find this σ_0-closeness form stated. Theorems 4b, 4c: new.
- Theorem 5: new as stated (Gu notes diagonal coefficient 0 occurs; the statement that local factors equal 1 off a thin set for primitive and composite functions alike is new).
- Section 6: the identification that Gu's Theorems 1.3, 8.1 and 14.1 depend on GRH for Dirichlet L-functions (through Lemma 10.1), while Theorems 1.1, 1.2, 2.1 do not, is a reading of [Gu], not a new theorem.

## Enumeration-only data

Programs beside this report (C++, g++ -O2 -std=c++17).

- check1.cpp: for D = 2,...,60 and 200 random targets T = rξ (0 ≤ r < D) each (11,800 cases), the explicit Satake parameters of R^{(D)}_T have modulus one to 3.3·10^{−16}, sum equal to T to 3.6·10^{−14}, and minimum pairwise separation 9.6·10^{−4} (simple roots).
- check2.cpp: the thin set B_0. #B_0(x) = 6233, 44473, 333480 at x = 10^6, 10^7, 10^8, against x/(log x)^2 = 5239, 38492, 294706 (ratios 1.19, 1.16, 1.13, decreasing as expected from Σ_{p≤x}1/log p ~ x/(log x)^2 (1 + 2/log x + ...)); Σ_{p∈B_0, p≤x} 1/p = 0.6351, 0.6455, 0.6532.

## Open questions

- **Q1 (unique factorisation).** Do there exist distinct primitive P_1, P_2, Q_1, Q_2 ∈ S with P_1P_2 = Q_1Q_2 and {P_1,P_2} ≠ {Q_1,Q_2}? A Gu-type construction would need four half-products E_X, E_Y, E_Z, E_W of unit-root Euler factors with P_1 = E_XE_Y, P_2 = E_ZE_W, Q_1 = E_XE_Z, Q_2 = E_YE_W all entire with functional equations. The obstruction: at each prime the four prime coefficients satisfy a_{P_1} + a_{P_2} = a_{Q_1} + a_{Q_2}, so the interpolation unknowns span only three of the four directions, while four families of test identities (one per function) must hold; the fourth is implied only up to the holomorphy of P_1P_2/Q_1. Whether Gu's contraction can be run on this coupled system is open.
- **Q2 (closeness threshold).** Determine σ* of Section 4; in particular, are there distinct σ_0-close members of S for some σ_0 < 3/5 unconditionally, or for σ_0 arbitrarily close to 1/2?
- **Q3 (non-vanishing).** Is there F ∈ S with F(1 + it_0) = 0? Any Gu-type construction must produce Σ_p a_F(p)p^{−1−it_0} → −∞ while Gu's random signs (Lemma 4.1) force cancellation in the prime coefficients; thin-support constructions are zero-free on Re s ≥ 1.
- **Q4 (exceptional-set threshold).** Let κ* be the infimum of κ such that some F ≠ G in S have identical Euler factors outside a set E with #E(x) ≪ x^κ. Then κ* ∈ [1/2, 1] by Corollaries 4a.1 and 2.0. Is κ* < 1? The interpolation in [Gu, Section 5] uses samples of density (log x)^{−2}; sparser sampling sets would lower the upper bound.
- **Q5 (small degree).** For 2 ≤ d ≤ 6: is Selberg's orthogonality true in S? Can the local degree of a polynomial Euler product exceed the degree? Is every PSD matrix realised?
