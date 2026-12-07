# The core: NP formulas as equations, in S¹₂

> **Status.** Informal written proofs, self-checked, for review. Part of [Bounded arithmetic proves NP = D](README.md).

Facts about S¹₂ in §1.1 are standard and cited from memory (Buss, *Bounded Arithmetic*, 1986).

The arithmetic follows the Lean proof in [ShortProofNPEqualsD](../ShortProofNPEqualsD/README.md). Five things had to change for S¹₂:

| Lean proof | here |
|---|---|
| (1+X)^T as a polynomial of degree T | a truncated series with coefficients C(T,j), j small, built by repeated squaring (§4.1) |
| primes dividing the long number M | gcds; M turns out to be a product of small primes (§6.1) |
| primes dividing B | only small divisors of B are considered (§5.1) |
| Turing machine tableau | a direct elimination of sharply bounded ∀ by packing (§7.3) |
| one guard number | one guard per nested sharply bounded ∀, so that the cost stays linear in each guard (§7) |

## 0. Results

|x| is binary length. Variables range over N. "Polynomial in lengths" always means a fixed polynomial with natural coefficients, which we take monotone.

**Definition.** A *guarded system of height h* is an integer polynomial G(x⃗; V₁,W₁,…,V_h,W_h; w⃗). It *represents* φ(x⃗) if there are polynomials Λ₁,…,Λ_h,Λ such that S¹₂ proves, for all x⃗, V⃗, W⃗:

- **(S)** if G(x⃗,V⃗,W⃗,w⃗) = 0 and |W_l| < V_l for all l, then φ(x⃗);
- **(E)** if φ(x⃗), and for l = 1,…,h
 |W_l| ≥ Λ_l(|x⃗|, |V₁|,|W₁|,…,|V_{l−1}|,|W_{l−1}|) · (|V_l|+1),
 then there are w⃗ with G(x⃗,V⃗,W⃗,w⃗) = 0, each of length at most Λ(|x⃗|,|V⃗|,|W⃗|).

In (S) the w⃗ are arbitrary, with no bound.

**Theorem 1.** Every Σᵇ₁ formula is represented by a guarded system.

**Theorem 2 (bounded form).** For every Σᵇ₁ formula φ(x) there are an integer polynomial F and a term t with S¹₂ ⊢ φ(x) ↔ ∃w⃗ ≤ t(x) F(x,w⃗) = 0.

**Theorem 3 (unbounded form).** Suppose D(V,W,r⃗) is an existential polynomial condition such that S¹₂ proves
- (G1) D(V,W,r⃗) → |W| < V;
- (G2) ∀y ∃V,W,r⃗: D(V,W,r⃗) and |W| ≥ |y|·(|V|+1).

Then for every Σᵇ₁ formula φ there are polynomials p, q with S¹₂ ⊢ φ(x) ↔ ∃y⃗ p(x,y⃗) = q(x,y⃗).

Such a D exists: take the system D of [Window.md](Window.md) and add V ≥ 256. There |W| ≤ (|V|+2)² < V, which is (G1); and |W| ≥ |V|²/32, which gives (G2) when |V| ≥ 64(|y|+1). So the conclusion of Theorem 3 holds; it is Theorem 1 of the README.

*Proof of Theorem 3 from Theorem 1.* The equation says: G(x,V⃗,W⃗,w⃗) = 0 and D(V_l,W_l,r⃗_l) for l ≤ h. Soundness: (G1) gives |W_l| < V_l, and (S) applies. Existence: assume φ(x). Choose (V₁,W₁), then (V₂,W₂), and so on: at step l apply (G2) to a y with |y| ≥ Λ_l(|x|,|V₁|,…,|W_{l−1}|). Then (E) gives w⃗. ∎

*Proof of Theorem 2 from Theorem 1.* Let y = x+κ, with κ a standard constant chosen below. The equation says: V₁ = … = V_h = x+κ and G(x,V⃗,W⃗,w⃗) = 0, with W⃗ and w⃗ unknown. If φ(x), put W_l = 2^{E_l}, E_l = Λ_l(…)·(|V_l|+1), for l = 1,…,h in turn, and take w⃗ from (E). As x ≤ y and V_l = y, all unknowns have length at most π(|y|), where π is a polynomial that does *not* depend on κ. Fix a term τ with π(|y|) < |τ(y)| ≤ π′(|y|), π′ a polynomial, and only now choose κ with π′(|y|) < y for all y ≥ κ. S¹₂ proves such an inequality. Put t(x) = τ(x+κ). So existence holds. Soundness: if all unknowns are ≤ t(x), then |W_l| ≤ |τ(y)| ≤ π′(|y|) < y = V_l, and (S) gives φ(x). ∎

The rest of this file proves Theorem 1.

## 1. Working in S¹₂

### 1.1 What is used

- (F1) Polynomial-time functions are definable, with their recursive definitions; polynomial-time predicates are Δᵇ₁.
- (F2) Length induction (LIND) and least-number principle up to a length, for polynomial-time predicates. In this file *all inductions are LIND on polynomial-time predicates*.
- (F3) Replacement for Σᵇ₁: if ∀i<m ∃w ≤ s R(i,w), m a length and R polynomial time, then some coded sequence (w_i)_{i<m} has ∀i<m R(i,w_i). It is used once (§7.3).

A number m is **small** if m ≤ |a| for some a. Small numbers are closed under polynomials (by #), and 2^m exists for small m. If m is small, sums and products of polynomial-time sequences of length m exist. Their usual laws (distributivity, exchange of sums, splitting off a term) are proved by LIND on m. A formula whose quantifiers are bounded by small numbers, over polynomial-time relations, is polynomial time, so full induction up to small numbers is available for it. Hence ordinary elementary arithmetic of small numbers (prime divisors, factorisation), and counting and the pigeonhole principle for sets of small numbers, are available.

A polynomial of small degree is coded by its coefficients. Sums, products, derivatives, evaluation and composition are polynomial time, and their laws (ring laws, Leibniz rule, chain rule, "evaluation is a ring homomorphism") are identities between finite sums, proved by LIND on the degree. Integers are coded as signed numbers. For small K let A_K = Z[X]/(X^K), coded by K coefficients. The derivative maps A_K to A_{K−1}; if X | Z in A_K, composition Q ↦ Q(Z) is a ring homomorphism Z[X] → A_K and (Q(Z))′ = Q′(Z)Z′ in A_{K−1}. Evaluation at X = B is a ring homomorphism A_K → Z/B^K.

### 1.2 Divisibility

The Euclidean algorithm takes at most 2|b|+1 steps, so S¹₂ proves Bézout: gcd(a,b) = ua+vb. Hence, for numbers of any size:
1. gcd(a,b) = 1 and a | bc imply a | c.
2. gcd(a,b) = gcd(a,c) = 1 imply gcd(a,bc) = 1. By LIND the same holds for products of small length and for small powers.
3. If a and b are coprime and both divide c, then ab | c. By LIND the same holds for pairwise coprime families of small length.
4. If a | xy, then a | gcd(a,x)·gcd(a,y). (Multiply ua+vx by u′a+v′y.) By LIND, a | ∏_{i<m} x_i implies a | ∏_{i<m} gcd(a,x_i), m small.

### 1.3 Diophantine conditions

We write systems of conditions; each is an existential polynomial condition over N:
- a ≤ b: ∃z a+z = b. a < b likewise. No four squares are used.
- a ≡ b mod m: ∃z,z′ a+mz = b+mz′. One can take z, z′ ≤ a+b.
- Coprime(a,b), for a,b ≥ 1: ∃u,v ua = vb+1. One can take u ≤ b, v ≤ a.
- A conjunction of equations is a sum of squares over Z; a disjunction is a product.

Auxiliary unknowns introduced in this way have length linear in the lengths present.

## 2. Powers

Let C ≥ 4, u₀ = 0, u₁ = 1, u_{j+2} = Cu_{j+1} − u_j for small j. By LIND on j:
- (C−1)u_j ≤ u_{j+1}, hence (C−1)^j ≤ u_{j+1} ≤ C^j. [Step: u_{j+2} = (C−1)u_{j+1} + (u_{j+1}−u_j).]
- u_j ≡ j mod C−2, as C ≡ 2.
- u_j² + u_{j+1}² = Cu_ju_{j+1} + 1.
- For g ≥ 1 and m = Cg−g²−1 ≥ 1: u_{j+1} + (g−C)u_j ≡ g^j mod m. [Values 1, g at j = 0, 1; step: C·g^{j+1} − g^j = g^j(Cg−1) ≡ g^{j+2}.]

**Lemma 2.1.** If C ≥ 4, s < t and s²+t² = Cst+1, then (s,t) = (u_j,u_{j+1}) for some j < |t|.

*Proof.* If s > 0, put s′ = Cs−t. Then ts′ = s²−1, so 0 ≤ s′ < s (as 0 ≤ s²−1 < st). Also s′² − Cs′s + s² = −ts′+s² = 1. So (s′,s) is again such a pair; and t = Cs−s′ > 2s. Iterate (s_i,t_i) ↦ (Cs_i−t_i, s_i) as long as s_i > 0. This is a polynomial-time sequence: t_{i+1} = s_i < t_i/2, so |t_i| ≤ |t|−i by LIND. As t_i ≥ 1, the iteration stops with s_j = 0 for some j < |t|. Then t_j² = 1 and (s_j,t_j) = (u₀,u₁). Going back, LIND on r ≤ j gives (s_{j−r},t_{j−r}) = (u_r,u_{r+1}): s_{i} = t_{i+1} and t_i = Cs_i − s_{i+1}. ∎

**Gadget POW(g,e,y)**, for g ≥ 1, with guards V, W. Unknowns s₀,t₀,s,t,A,m. Put c = g+e+5.
- (a) s₀ < t₀, s₀²+t₀² = cs₀t₀+1, s₀ ≡ e mod c−2;
- (b) A = t₀+g²+y+e+V+10, s < t, s²+t² = Ast+1, s ≡ e mod A−2;
- (c) m+g²+1 = Ag, t+gs ≡ As+y mod m;
- (d) t ≤ W.

**Lemma 2.2 (soundness).** If POW(g,e,y) holds and |W| < V, then e is small and y = g^e.

*Proof.* By Lemma 2.1 the first pair has a small index i, and i ≡ e mod c−2. As e < c−2, e is the remainder of i, so e ≤ i. So e is small, and t₀ = u_{i+1} ≥ (c−1)^i ≥ g^e. The second pair has an index j < |t| ≤ |W| < V < A−2, and j ≡ e mod A−2, e < A−2. So j = e. Now t+(g−A)s ≡ g^e mod m and (c) give y ≡ g^e mod m. Finally m = g(A−g)−1 ≥ A−g−1 > t₀+y ≥ max(g^e,y) (as g² ≥ g). So y = g^e. ∎

**Lemma 2.3 (existence).** There is a polynomial λ such that: if e is small, g ≥ 1, y = g^e and |W| ≥ λ(|g|,e)·(|V|+1), then POW(g,e,y) has a solution of length polynomial in |g|, e, |V|.

*Proof.* Take index e in both places. Then t₀ ≤ c^e, so |A| ≤ λ₁(|g|,e)+|V|, and t = u_{e+1} ≤ A^e has length at most e(λ₁+|V|)+1. ∎

**This is the only place where V and W occur.** All later gadgets are finite systems of POW conditions, with the same V and W, and of polynomial conditions without V, W. So if in the intended solution of such a system all bases g and exponents e satisfy |g|, e ≤ L, then it exists as soon as |W| ≥ λ(L,L)·(|V|+1). We call a gadget **sound** if S¹₂ proves its meaning from |W| < V, and **complete** if, whenever its meaning holds and the exponent-like arguments U are small, the intended solution exists with |g|, e (and hence all lengths, except those of the POW unknowns) polynomial in U and the lengths of the other arguments, *not depending on V and W*.

## 3. Padé sequences

### 3.1 Central coefficients

For small n let cen(a,c,n) be the coefficient of X^n in f = ((X+a)(X+c))^n.

**Gadget CEN(a,c,n;p).** y = ((1+a)(1+c))^n, R = y+1, ρ = R^n, Z = ((R+a)(R+c))^n, Z = (hR+p)ρ+l, p < R, l < ρ.

Sound and complete for p = cen(a,c,n): all coefficients of f are ≤ f(1) = y < R, so Z = f(R) has them as its digits in base R. (n is small by POW.)

### 3.2 The recurrence

For integers e, β let P₀ = 1, P₁ = e, S₀ = 0, S₁ = 2β, and let both satisfy
 x_{n+2} = (2n+3)e·x_{n+1} − (n+1)²β²·x_n.  (R)
Write P_n(a,b), S_n(a,b) for e = 2a+b, β = b.

**Lemma 3.1.** n!·cen(a,a+b,n) = P_n(a,b).

*Proof.* Let h = (X+a)(X+a+b) = X²+eX+μ, with e²−4μ = b², c_n = [X^n]h^n, d_n = [X^{n+1}]h^n. From (h^{n+1})′ = (n+1)(2X+e)h^n, at X^n: c_{n+1} = 2[X^{n−1}]h^n + ec_n. From h^{n+1} = h·h^n: c_{n+1} = μd_n+ec_n+[X^{n−1}]h^n. Eliminating, c_{n+1} = ec_n+2μd_n. From the derivative at X^{n+1}: (n+2)d_{n+1} = (n+1)(2c_n+ed_n). So
(n+2)c_{n+2} = (n+2)ec_{n+1} + 2μ(n+1)(2c_n+ed_n) = (2n+3)ec_{n+1} − (n+1)(e²−4μ)c_n,
using 2μd_n = c_{n+1}−ec_n. Multiply by (n+1)!: n!c_n satisfies (R). It starts with 1, e. LIND on n. ∎

**Lemma 3.2.** (i) P_nS_{n+1} − P_{n+1}S_n = 2(n!)²β^{2n+1}. (ii) For a, b ≥ 1: P_n(a,b) > 0, S_n(a,b) ≥ 0, aS_n ≤ bP_n.

*Proof.* (i) LIND: 2β at n = 0, and each step multiplies by (n+1)²β². (ii) If x satisfies (R), e ≥ β ≥ 0, x₀ ≥ 0 and x₁ ≥ βx₀, then x_n ≥ 0 and x_{n+1} ≥ (n+1)βx_n, by LIND: x_{n+2} ≥ (2n+3)βx_{n+1} − (n+1)β·x_{n+1} = (n+2)βx_{n+1}. Apply this to P, S and bP−aS; the last starts with b, b². ∎

### 3.3 Pinning the numerator

**Lemma 3.3.** Let N ≥ 1 be small, a, b ≥ 1, p = cen(a,a+b,N), p′ = cen(a,a+b,N−1), and suppose
 Np′q = Npq′ + 2Lb^{2N−1}, aq ≤ bLp, L ≤ ℓ, N! ≤ ℓ, 2ℓ³b^{2N} < a.
Then N!·q = L·S_N(a,b).

*Proof.* Put F = N!, S = S_N, S⁻ = S_{N−1}. So P_N = Fp, P_{N−1} = (N−1)!p′. Lemma 3.2(i) with n = N−1, divided by (N−1)! and multiplied by N, says
 N(p′S − p·NS⁻) = 2Fb^{2N−1}.  (∗)
Let x = Fq−LS, x′ = Fq′−LNS⁻. Subtracting L·(∗) from F times the hypothesis, p′x = px′. Multiply (∗) by x: 2Fb^{2N−1}x = Np(x′S − NS⁻x), so p | 2Fb^{2N−1}x. Now 0 ≤ aFq ≤ FLbp, and 0 ≤ aLS ≤ LbP_N = FLbp, so a|x| ≤ FLbp. Hence a·2Fb^{2N−1}|x| ≤ 2F²Lb^{2N}p ≤ 2ℓ³b^{2N}p < ap. So |2Fb^{2N−1}x| < p, and therefore x = 0. ∎

**Lemma 3.4.** L = N!, q = S_N(a,b), q′ = N·S_{N−1}(a,b) satisfy the equation and aq ≤ bLp. (By (∗) and Lemma 3.2(ii).)

## 4. The logarithm modulo B^k

### 4.1 The series f_T

Let K be small and T of any size. Define f_T ∈ A_K by binary recursion: f₀ = 1, f_{2T} = f_T², f_{2T+1} = (1+X)f_T². By LIND on |T|: f_T has natural coefficients c_j with c₀ = 1 and, for T ≥ 1, c_j ≤ T^j. [(j+1)T^j ≤ (2T)^j, and (2T)^j+(2T)^{j−1} ≤ (2T+1)^j for j ≥ 1.] So the recursion runs in polynomial time. Also by LIND on |T|:
 (1+X)f_T′ = T·f_T in A_{K−1}.  (D)
[If (D) holds for T, then (1+X)(f²)′ = 2ff′(1+X) = 2Tf²; and (1+X)((1+X)u)′ = (1+X)u+(1+X)·(1+X)u′ = (T′+1)(1+X)u if (1+X)u′ = T′u.]

Comparing coefficients, (j+1)c_{j+1} = (T−j)c_j, so by LIND on j
 j!·c_j = T(T−1)⋯(T−j+1).  (B)
We *define* C(T,j) = c_j. By (B) it does not depend on K. This is how S¹₂ gets integrality of binomial coefficients of long numbers; there is no induction on T. For small T, (1+X)^T has (D) too, so its coefficients satisfy (B) and it equals f_T.

### 4.2 The identity

Let N ≥ 1 be small, P = P_N(1,X), S = S_N(1,X) ∈ Z[X]; that is, e = 2+X, β = X.

**Lemma 4.1.** (1+X)(S′P−SP′) = P² − (N!)²X^{2N}.

*Proof.* Write P_n, S_n for P_n(1,X), S_n(1,X). By simultaneous LIND on n:
- (a) 2(1+X)P′_{n+1} = (n+1)P_{n+1} + (n+1)²XP_n;
- (b) 2(1+X)XP′_n = nXP_n + (2n+1)(2+X)P_n − P_{n+1};
- (c) 2(1+X)S′_{n+1} = (n+1)S_{n+1} + (n+1)²XS_n + 2P_{n+1};
- (d) 2(1+X)XS′_n = nXS_n + (2n+1)(2+X)S_n − S_{n+1} + 2XP_n.

At n = 0 these read 2+2X = (2+X)+X; 0 = (2+X)−(2+X); 4+4X = 2X+2(2+X); 0 = −2X+2X.

(b) at n+1: by (R), (2n+3)(2+X)P_{n+1}−P_{n+2} = (n+1)²X²P_n, so (b) at n+1 is X times (a) at n. In the same way (d) at n+1 is X times (c) at n.

(a) at n+1: differentiate (R), multiply by 2(1+X), and insert (a) and (b) at n. The result is
(2n+3)[2(1+X)P_{n+1} + (2+X)((n+1)P_{n+1}+(n+1)²XP_n)] − (n+1)²[4X(1+X)P_n + X(nXP_n+(2n+1)(2+X)P_n−P_{n+1})].
The claim is that this equals (n+2)P_{n+2}+(n+2)²XP_{n+1} = (n+2)[(2n+3)(2+X)P_{n+1}−(n+1)²X²P_n]+(n+2)²XP_{n+1}. Coefficient of P_{n+1}, difference: (2n+3)[2+2X−(2+X)] + X[(n+1)²−(n+2)²] = 0. Coefficient of P_n divided by (n+1)²: (2n+3)(2+X)X − 4X−4X² − nX² − (2n+1)(2+X)X = −(n+2)X², on both sides.

(c) at n+1 is the same computation for S, with the extra terms (2n+3)(2+X)·2P_{n+1} − (n+1)²X·2XP_n = 2P_{n+2}.

Now with N = n+1, by (a), (c) and Lemma 3.2(i): 2(1+X)(S′P−SP′) = 2P² + (n+1)²X(P_{n+1}S_n−S_{n+1}P_n) = 2P² − 2(n+1)²(n!)²X^{2n+2}. ∎

Constant terms: let o_N = ∏_{i<N} 2(2i+1). By (R), P(0) = o_N and S(0) = 0; then Lemma 4.1 at X = 0 gives S′(0) = o_N.

**Lemma 4.2.** Let K = 2N+1, Z = f_T−1 ∈ A_K. Then S(Z)·P = T·S·P(Z) in A_K.

*Proof.* Let Φ = S(Z)P − T·S·P(Z) and Γ = P·P(Z). Then X | Z, Φ(0) = 0, Γ(0) = o_N² ≠ 0. By direct computation
 Φ′Γ−ΦΓ′ = P²·[S(Z)′P(Z) − S(Z)P(Z)′] − T·P(Z)²·[S′P−SP′].
Multiply by 1+X, in A_{2N}. By (D), (1+X)Z′ = T(1+Z); so by the chain rule and Lemma 4.1 with Z substituted, the first part becomes T·P²(P(Z)² − (N!)²Z^{2N}). The second becomes T·P(Z)²(P² − (N!)²X^{2N}). The difference is T(N!)²(X^{2N}P(Z)² − Z^{2N}P²) = 0 in A_{2N}. As 1+X is a unit, Φ′Γ−ΦΓ′ = 0 in A_{2N}. If Φ ≠ 0, let j be least with Φ_j ≠ 0; so 1 ≤ j ≤ 2N, and the coefficient of X^{j−1} in Φ′Γ−ΦΓ′ is jΦ_jΓ(0) ≠ 0, a contradiction. ∎

**Lemma 4.3.** Let gcd(o_N,B) = 1, B | b, 1 ≤ k ≤ 2N+1. Then
 S(b)P(B) ≡ T·S(B)P(b) mod B^k ⟺ 1+b ≡ f_T(B) mod B^k.

*Proof.* Let z = f_T(B)−1. So B | z, and S(z)P(B) ≡ T·S(B)P(z) mod B^k by Lemma 4.2. (⇐) Then b ≡ z mod B^k. (⇒) We get P(B)[S(b)P(z)−S(z)P(b)] ≡ T·S(B)[P(b)P(z)−P(z)P(b)] = 0, and P(B) ≡ o_N mod B is a unit mod B^k. So S(b)P(z) ≡ S(z)P(b) mod B^k. The polynomial S(Y)P(Y′)−S(Y′)P(Y) is (Y−Y′)·E(Y,Y′) with E(0,0) = S′(0)P(0) = o_N². As b, z ≡ 0 mod B, E(b,z) ≡ o_N² mod B is a unit. So b ≡ z mod B^k. ∎

## 5. Binomial coefficients

### 5.1 No small divisors

**Lemma 5.1.** Let N = 2^τ be small, g even, B = g^N+1. Then gcd(r,B) = 1 for 1 ≤ r ≤ 2N.

*Proof.* Otherwise some small prime q ≤ 2N divides B (the least divisor > 1 of the small number gcd(r,B)). B is odd, so q is odd. g^N ≡ −1 mod q and g^{2N} ≡ 1. Let d ≤ 2N be least ≥ 1 with g^d ≡ 1 mod q. Then d divides 2N = 2^{τ+1} but not N. So d = 2N. So g⁰,…,g^{2N−1} are distinct nonzero residues mod q, whence 2N ≤ q−1, a contradiction. ∎

### 5.2 The gadget

**Gadget BIN(T,U,Q;x,ε).** Meaning: T,U,Q ≥ 1, U is small, x = C(T,U), and ε ≡ Σ_{j≤U} C(T,j) mod Q. Conditions:
1. N = 2^τ, U ≤ N, N = N₁+1; g = 2Q(T+N); B = g^N+1; β = B^U; D = βB; ℓ = N^N; a = D^{2N+4}+1;
2. L ≤ ℓ, Coprime(L,B); B | b, 1 ≤ b, 1+b < D;
3. p = cen(a,a+B,N), p′ = cen(a,a+B,N₁), Np′q = Npq′+2LB^{2N₁+1}, aq ≤ BLp;
4. ϖ = cen(a,a+b,N), ϖ′ = cen(a,a+b,N₁), Nϖ′r = Nϖr′+2Lb^{2N₁+1}, ar ≤ bLϖ;
5. rp ≡ T·qϖ mod D;
6. 1+b = xβ+λ, λ < β, ε ≡ 1+b mod Q.

**Lemma 5.2.** BIN is sound.

*Proof.* By POW, N (an exponent) and U are small. ℓ = N^N < B ≤ D, so for b* ∈ {B,b}, b* ≤ D, we have 2ℓ³b*^{2N} ≤ D^{2N+4} < a, and N! ≤ ℓ. By Lemma 3.3, N!q = L·S_N(a,B) and N!r = L·S_N(a,b). By Lemma 3.1, N!p = P_N(a,B) and N!ϖ = P_N(a,b). Multiply 5 by (N!)² and cancel L, which is coprime to D = B^{U+1}:
 S_N(a,b)P_N(a,B) ≡ T·S_N(a,B)P_N(a,b) mod D.
As a ≡ 1 mod D, a may be replaced by 1. By Lemma 5.1 all factors of o_N are prime to B. As U+1 ≤ 2N+1, Lemma 4.3 gives 1+b ≡ f_T(B) mod B^{U+1}. For j ≤ U, C(T,j) ≤ T^U ≤ g^N < B. So Σ_{j≤U}C(T,j)B^j < B^{U+1} is the remainder of f_T(B), and 1+b equals it. So x = C(T,U) by 6, and as B ≡ 1 mod Q, ε ≡ Σ_{j≤U} C(T,j) mod Q. ∎

**Lemma 5.3.** BIN is complete.

*Proof.* Let τ = |U|, b = Σ_{1≤j≤U} C(T,j)B^j ≥ TB. L = N! is prime to B by Lemma 5.1. Take q, q′, r, r′ from Lemma 3.4. Lemma 4.3 (⇐) gives S_N(a,b)P_N(a,B) ≡ T·S_N(a,B)P_N(a,b) mod D; this is N!·rp ≡ N!·T·qϖ, and N! is a unit mod D. The other conditions are clear. All bases have length polynomial in U, |T|, |Q|. ∎

### 5.3 Factorials

**Gadget FACT(U;F)**, U ≥ 1: σ = U^U, T₀ = (σ+1)U²+1, BIN(T₀,U,1;x,0), Θ = T₀^U, xF ≤ Θ < x(F+1).

Sound and complete for F = U!: by (B), xU! = ∏_{i<U}(T₀−i) ≤ T₀^U, and by LIND ∏_{i<U}(T₀−i) ≥ T₀^U−U²T₀^{U−1}. So U!·x ≥ T₀^{U−1}(T₀−U²) > U!·U²T₀^{U−1}, as T₀ > (U!+1)U². So 0 ≤ Θ−xU! ≤ U²T₀^{U−1} < x.

## 6. Bitwise inclusion

α ⊆ β: every bit of α is a bit of β. This is a polynomial-time predicate.

**Gadget SUB(α,β).** Let k = 4U². Conditions:
- (A) U ≥ 2, M ≥ 1, FACT(U;F), Coprime(M,F), μ = M^k, Q = μ²; T′ ≥ 1, BIN(T′,U,1;x′,0), Q | x′, M | T′+U; P = T′+U;
- (B) T ≥ 1, BIN(T,U,Q;x,E), Q | x;
- (C) 2H+1 ≡ P^{2U} mod Q, H ≥ 1. Let SUM(G;σ) abbreviate: ∃Y: Y·P^k ≡ G·H^{2U}·μ mod Q, Y < μ, 2^{2U}Y ≤ σμ < 2^{2U}Y+μ;
- (D) s² ≡ s, s′² ≡ s′, ss′ ≡ s mod Q; ν+1 = 2^n; SUM(1;n), SUM(E;ν), SUM(sE;α), SUM(s′E;β).

### 6.1 Structure of M

Assume (A). U is small (it is an exponent). We show: **M is a product of distinct primes in (U,2U)**, so M has a small set 𝒫 of prime factors, |𝒫| < U, and they are small.

By (B) of §4.1, M | Q | U!·x′ = ∏_{i<U}(T′−i). Let m_i = gcd(M,T′−i), i < U. By 1.2(4), M | ∏m_i. If i ≠ j, gcd(m_i,m_j) divides i−j, hence U!, and it divides M; so it is 1. By 1.2(3), ∏m_i | M. So M = ∏_{i<U} m_i. Now m_i divides T′−i and T′+U, hence i+U; so m_i is small, m_i < 2U. No divisor d of M has 1 < d ≤ U, since it would divide U!. Let m_i > 1. Then m_i > U, and i+U < 2U < 2m_i gives **m_i = i+U**. A proper divisor of m_i greater than 1 would be at most m_i/2 < U; so m_i is prime. The m_i > 1 are distinct, as the i are. Put 𝒫 = {m_i : m_i > 1}. All p ∈ 𝒫 are odd, as U ≥ 2. ∎

Consequence (by 1.2(3)): numbers that agree mod p^e for all p ∈ 𝒫 agree mod M^e, e small.

### 6.2 Rows

**Lemma 6.1.** Let p ∈ 𝒫, T ≥ 1, Q | C(T,U). Then T ≡ i mod p^{2k} for exactly one i < U, and Σ_{j≤U}C(T,j) ≡ 2^i mod p^{2k}.

*Proof.* p^{2k} | Q | ∏_{i<U}(T−i). As p > U, p divides at most one factor. The other factors are prime to p, hence to p^{2k}, so there is exactly one such factor T−i, and p^{2k} divides it. For j ≤ U < p, j! is a unit mod p^{2k}, and (B) gives j!C(T,j) ≡ j!C(i,j). So C(T,j) ≡ C(i,j). Finally Σ_{j≤U}C(i,j) is the value of (1+X)^i at 1. ∎

For T′: T′ ≡ i, and p | T′+U gives p | i+U. As 0 < i+U < 2p, i+U = p. So **P ≡ p mod p^{2k}**. For T: **E ≡ 2^{i_p} mod p^{2k}** with i_p < U.

**Lemma 6.2.** Let G ≡ g_p mod p^{2k}, 0 ≤ g_p < 2^U, for all p ∈ 𝒫. Then SUM(G;σ) holds if and only if σ = Σ_p g_p.

*Proof.* Let h_p = (p^{2U}−1)/2 and Y* = Σ_p g_ph_p^{2U}(M/p)^k.

*Congruence.* 2H+1 ≡ P^{2U} ≡ p^{2U} gives H ≡ h_p mod p^{2k}. The congruence for Y holds mod Q if and only if for all p: Y·p^k ≡ g_ph_p^{2U}·p^k(M/p)^k mod p^{2k}, that is, Y ≡ g_ph_p^{2U}(M/p)^k mod p^k. The right side is ≡ Y* mod p^k, as p | M/q for q ≠ p. So it holds if and only if Y ≡ Y* mod μ.

*Size.* 2^{2U}h_p^{2U} = (p^{2U}−1)^{2U}, which is at most p^k and at least p^k − 2U·p^{k−2U} (Bernoulli, by LIND; k = (2U)²). So
 μΣg_p − Σ_p g_p·2U·p^{−2U}·μ ≤ 2^{2U}Y* ≤ μΣg_p.
We have U·g_p·2U < 2U²·2^U < 9^U ≤ p^{2U} (the middle step for U ≥ 2 by LIND). So each error term is < μ/U, and their sum is < μ, as |𝒫| < U. (If 𝒫 is empty, Y* = 0 and μ = 1.) Hence μΣg_p lies in [2^{2U}Y*, 2^{2U}Y*+μ). Also Σg_p < U·2^U ≤ 2^{2U}, so Y* < μ.

So Y must be Y*, and σ = Σg_p is the only multiple of μ, divided by μ, in that half-open interval. ∎

### 6.3 Soundness

**Lemma 6.3.** SUB is sound: it implies α ⊆ β.

*Proof.* By Lemma 6.2, SUM(1;n) gives n = |𝒫|, and SUM(E;ν) gives Σ_p 2^{i_p} = 2^n−1.

*The i_p are 0,…,n−1, each once.* Let n ≥ 1, c_j = #{p : i_p = j}, d₀ = c₀, d_{j+1} = c_{j+1}+⌊d_j/2⌋. By LIND on j, Σ_i c_i2^i = Σ_{i<j}(d_i mod 2)2^i + d_j2^j + Σ_{i>j}c_i2^i. So d_j mod 2 is the j-th bit of 2^n−1, and d_j is odd for j < n. Then
 n = Σ_j c_j ≥ Σ_{j<n}c_j = d₀+Σ_{1≤j<n}(d_j−(d_{j−1}−1)/2) = d_{n−1}+Σ_{j<n−1}(d_j+1)/2 ≥ n.
So equality holds: all d_j = 1 (j < n), hence c_j = 1 for j < n, and c_j = 0 for j ≥ n.

s(s−1) ≡ 0 mod p^{2k} and p divides at most one of s, s−1. So s ≡ s_p ∈ {0,1} mod p^{2k}; likewise s′ ≡ s′_p. By Lemma 6.2, α = Σs_p2^{i_p} and β = Σs′_p2^{i_p}. As the i_p are distinct, s_p and s′_p are the bits of α and β at i_p, and there are no other bits. ss′ ≡ s gives s_ps′_p = s_p. So α ⊆ β. ∎

### 6.4 Completeness

**Lemma 6.4.** For every small n there is U ≥ 2, U polynomial in n, with at least n primes in (U,2U).

*Proof.* n = 0 is trivial. Let n ≥ 1, J = 2|n|+8, m = 2^J. Suppose no U = 2^j, 1 ≤ j ≤ J, works. Every prime ≤ 2m is 2 or lies in some (2^j,2^{j+1}), 1 ≤ j ≤ J. So π(2m) ≤ 1+J(n−1). All numbers here are small. Let C = C(2m,m).
- 4^m ≤ 2mC: by LIND from (m+1)C(2m+2,m+1) = 2(2m+1)C(2m,m).
- Let p ≤ 2m be prime. By LIND on m, the exponent of p in m! is Σ_{j≥1}⌊m/p^j⌋, since p^j | m+1 exactly if ⌊(m+1)/p^j⌋ = ⌊m/p^j⌋+1. So the exponent of p in C is Σ_j(⌊2m/p^j⌋−2⌊m/p^j⌋), at most the number of j with p^j ≤ 2m. So the p-part of C is ≤ 2m.
- C has no other prime factors: let C′ be C divided by all its p-parts, p ≤ 2m. For r ≤ 2m, gcd(C′,r) = 1, since a prime divisor of it would be ≤ 2m. So C′ is prime to (2m)!, which it divides; C′ = 1.

So 2^{2m} ≤ 2mC ≤ (2m)^{1+π(2m)}, that is, 2m ≤ (J+1)(2+J(n−1)) ≤ (J+1)Jn < (2|n|+9)²·2^{|n|}. But 2m = 512·4^{|n|}, and (2l+9)² ≤ 512·2^l for all l. Contradiction. ∎

**Lemma 6.5.** SUB is complete: if α ⊆ β, it has a solution with bases and exponents polynomial in |β|.

*Proof.* Let n = |β|, so α, β < 2^n. Take U and primes p₀ < … < p_{n−1} in (U,2U) (so n < U), M = ∏p_j, Q = M^{2k}. By the Chinese remainder theorem (constructive from Bézout, LIND on n), there are T, T′ ∈ [1,2Q] and s, s′ with T′ ≡ p_j−U, T ≡ j, s ≡ (bit j of α), s′ ≡ (bit j of β) mod p_j^{2k}. M is prime to U!, as each p_j is a prime > U. As T′ is congruent to i = p_j−U < U, p_j^{2k} divides U!·C(T′,U), hence C(T′,U); so Q | C(T′,U). Likewise Q | C(T,U). M | T′+U. H exists as Q is odd. So 𝒫 = {p_j}, and the values in the rows are P ≡ p_j, E ≡ 2^j (Lemma 6.1 and after it). Lemma 6.2 gives the four sums, and s² ≡ s, s′² ≡ s′, ss′ ≡ s hold in each row. ∎

## 7. Σᵇ₁ formulas: proof of Theorem 1

In negation normal form, Σᵇ₁ formulas are built from literals by ∧, ∨, ∃y ≤ t and ∀i ≤ |t|. We go by (external) induction on the formula. Height may be increased by unused guards, so in ∧ and ∨ both parts may share the same V⃗, W⃗; the Λ_l add up.

### 7.1 Literals, ∃

For each function symbol the graph is represented with height 1:
- z = x+y, xy, Sx, 0: no gadget. z = ⌊x/2⌋: x = 2z or x = 2z+1.
- z = |x|: (x = 0 and z = 0), or ∃u: POW(2,z,u), u ≤ 2x, x < u.
- z = x#y: POW(2,|x|·|y|,z).

Graphs of terms are obtained by composing, with the intermediate values as unknowns; their lengths are polynomial in |x⃗|, provably in S¹₂. Literals are then equations and inequalities between term values; s ≠ t is s < t or t < s. ∃y ≤ t(x⃗) φ: make y an unknown; |y| ≤ |t(x⃗)| is polynomial in |x⃗|.

### 7.2 ∧, ∨

Sum of squares and product.

### 7.3 Sharply bounded ∀

Let ψ(x⃗,i) be represented by G with height h ≥ 1. We represent ∀i ≤ |t(x⃗)| ψ(x⃗,i) with height h+1. The number m = |t(x⃗)|+1 is an unknown, defined as in 7.1 with guards V₁,W₁. It is small, and m ≥ 1.

By adding unknowns for intermediate results, we write G(x⃗,i,V⃗,W⃗,w⃗) = 0 as a system in variables v₁,…,v_r over N, among them x⃗, i, V⃗, W⃗, w⃗, with equations of the forms v_a = 1, v_a+v_b = v_c, v_av_b = v_c. The new variables have length polynomial in the others.

Here V⃗, W⃗ are V₁,…,W_h; they are the same for all i. **All gadgets below use the new guards V_{h+1}, W_{h+1}.**

Idea: for all i < m at once, write the values v_{a,i} as digits of a word Z_a in base X. Sums are sums of words. For products write one factor in base X and the other in base X^{m+1}; in the product of the words all pairs (i,j) get separate digits, and the diagonal i = j can be cut out by inclusions.

Conditions:
- **Bases.** κ ≥ 1, θ = 2^κ, m < θ, X = θ², Y₀ = X, Y₁ = X^{m+1}, Y₂ = X·Y₁ = X^{m+2}; for e = 0,1,2: (Y_e−1)ρ_e+1 = Y_e^m. So ρ_e = Σ_{i<m}Y_e^i.
- **Words.** For each a ≤ r three unknowns Z_a = Z_a⁰, Z_a¹, Z_a², with SUB(Z_a^e, (θ−1)ρ_e) for e = 0,1,2, and Z_a ≡ Z_a^e mod Y_e−X for e = 1,2.
- **Parameters.** If v_a is one of x⃗, V⃗, W⃗: v_a < θ and Z_a = v_a·ρ₀. If v_a = 1 is an equation: Z_a = ρ₀. If v_a is i: (X−1)Z_a+ρ₀+X^m = mX^m+1.
- **Sums.** For v_a+v_b = v_c: Z_a+Z_b = Z_c.
- **Products.** For v_av_b = v_c: Z_a·Z_b¹ = Z_c²+O, SUB(O,O*), where O*+(X−1)ρ₂+1 = Y₂^m.

**Soundness.** Assume the conditions, and |W_l| < V_l for l ≤ h+1. All powers of two involved are true powers with small exponents.
- *Digits.* Z_a^e ⊆ (θ−1)ρ_e, where Y_e is a power of two, Y_e > θ, and θ−1 is a block of κ ones. So Z_a^e = Σ_{i<m}z^e_{a,i}Y_e^i with z^e_{a,i} < θ. Modulo Y_e−X this is Σz^e_{a,i}X^i. So for e = 1,2, Σz⁰_{a,i}X^i and Σz^e_{a,i}X^i are congruent mod Y_e−X. Both are < X^m < Y_e−X (as X ≥ 4, m ≥ 1). So they are equal, and z^e_{a,i} = z⁰_{a,i} =: z_{a,i}.
- *Parameters.* If v_a is a parameter, z_{a,i} = v_a for all i, as v_a < θ < X. If v_a is i: (X−1)·Σ_{i<m}iX^i = (m−1)X^m−(ρ₀−1), so Z_a = Σ_{i<m} iX^i. As i < m < θ < X, its digits are z_{a,i} = i.
- *Sums.* z_{a,i}+z_{b,i} ≤ 2θ−2 < X, so there are no carries, and z_{a,i}+z_{b,i} = z_{c,i}.
- *Products.* Z_aZ_b¹ = Σ_{i,j<m}z_{a,i}z_{b,j}X^{i+(m+1)j}. Every coefficient is ≤ (θ−1)² < X. The exponents are distinct (as i < m+1), and < m(m+2). So these are the base-X digits. The digit at position l(m+2) = l+(m+1)l, l < m, is z_{a,l}z_{b,l}. On the other side, the base-X digits of (X−1)ρ₂ are X−1 at the positions l(m+2), l < m, and 0 elsewhere; those of O* are complementary. As Z_c² ⊆ (θ−1)ρ₂ ⊆ (X−1)ρ₂ and O ⊆ O*, the sum Z_c²+O has no carries, and its digit at l(m+2) is z_{c,l}. So z_{a,l}z_{b,l} = z_{c,l}.

So for every i < m the numbers v_a = z_{a,i} solve the system for x⃗, i, V⃗, W⃗. Hence G(x⃗,i,V⃗,W⃗,w⃗_i) = 0 for the corresponding digits w⃗_i. As |W_l| < V_l for l ≤ h, (S) for ψ gives ψ(x⃗,i).

**Existence.** Assume ∀i<m ψ(x⃗,i), and the inequalities of (E) for l ≤ h+1, with Λ_l for l ≤ h those of ψ, with the length of i bounded by that of m, plus those needed for m. By (E) for ψ, for every i < m there is w⃗_i, of length ≤ Λ, with G(x⃗,i,V⃗,W⃗,w⃗_i) = 0. By replacement (F3) there is a sequence (w⃗_i)_{i<m}. Let κ exceed the lengths of all values v_{a,i}, of all parameters and of m. Let Z_a^e = Σ_i v_{a,i}Y_e^i. All conditions hold, with O the rest of the digits of Z_aZ_b¹. These words have length polynomial in |x⃗|, |V₁|,…,|W_h|. By Lemmas 2.3 and 6.5, all POW and SUB conditions are solvable if |W_{h+1}| ≥ Λ_{h+1}(|x⃗|,|V₁|,…,|W_h|)·(|V_{h+1}|+1) for a suitable polynomial Λ_{h+1}. Here it matters that all bases and exponents at this level do not depend on V_{h+1}, W_{h+1}. This is (E). ∎

This proves Theorem 1, and with it Theorems 2 and 3.

## 8. Inductions used

| where | formula | on | length |
|---|---|---|---|
| §2 | equations for u_j; the descent sequence | j, i | e; \|t\| |
| §3 | recurrences, positivity | n | N |
| §4.1 | f_T: bounds and (D); then (B) | bits of T; j | \|T\|; U |
| §4.2 | (a)–(d), identities of coded polynomials | n | N |
| §4.2 | least j with Φ_j ≠ 0 | j | 2N+1 |
| §5–6 | products, gcds and CRT over small families; counting | small numbers | poly(U) |
| §6.4 | (2m)! and C(2m,m), m small | m | poly(n) |
| §7.3 | finite sums; **replacement for "∃w G = 0"** | i | m |

All are LIND for polynomial-time predicates, except the last, which is Σᵇ₁ replacement. No weak pigeonhole principle, no T¹₂, no S²₂ is used. No long number is factored.

**Base theory (remark; uses Buss's theorem that S¹₂ is ∀Σᵇ₁-conservative over PV).** Soundness in Theorem 2 is a ∀Σᵇ₁ statement; so is existence if φ is strict, ∃y ≤ t θ with θ polynomial time. So for strict φ, the theory PV proves Theorem 2.
