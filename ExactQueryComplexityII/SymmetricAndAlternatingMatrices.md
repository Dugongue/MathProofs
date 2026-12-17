# Symmetric and alternating matrices over F_2: character sums by rank, full degree of rank functions, and the measures of rank thresholds

All matrices are over F_2. Sym_n is the space of symmetric n x n matrices (input: the upper triangle with the diagonal, N = n(n+1)/2 bits); Alt_n is the space of alternating matrices (symmetric, zero diagonal; input: the strict upper triangle, N = n(n-1)/2 bits; equivalently a graph on [n]). For A in Sym_n, d(A) is its diagonal, w(A) the number of ones among the N input bits, and A is *alternating* iff d(A) = 0, *non-alternating* otherwise. x^T A x = <d(A), x> for every x. Every alternating matrix has even rank. N_p := p(p+1)/2. [a, b]_q is the Gaussian binomial (0 if b < 0 or b > a). The functions studied are

- SYMRANK_{<=r}(A) = [rank A <= r] on Sym_n (0 <= r <= n-1); SYMSING_n = SYMRANK_{<=n-1};
- ALTRANK_{<=2t}(A) = [rank A <= 2t] on Alt_n (0 <= 2t <= n-2); ALTSING_n = ALTRANK_{<=n-2} (n even);
- more generally phi(rank A), and on Sym_n also phi(rank A, type of A).

Measures as usual (s, bs, C with sides 0 and 1, D, deg). The companion package ExactQueryComplexity (file MatricesOverF2) is cited as "MF2, item k".

Known context, one clause: the sums of item 1 are the eigenvalues of the association scheme of symmetric bilinear forms in characteristic 2, whose dual is the scheme of quadratic forms, and those of item 2 are the eigenvalues of the alternating forms scheme (known: Delsarte and Goethals 1975 for alternating forms; Egawa, and K.-U. Schmidt, for symmetric and quadratic forms). The proofs below are self-contained and use only bordering by one row and column.

## Results table

| # | Statement | Status |
|---|---|---|
| 1 | Pairing <Q, A> = Σ_{i<=j} q_ij a_ij between quadratic forms and symmetric matrices is GL_n-invariant; one-row bordering lemmas; five exact recursions (Z), (P), (H), (aZ), (aH) for the partial sums Π_K(Q) = Σ_{rank A <= K} (-1)^{<Q,A>} | PROVED |
| 2 | Alternating sums: for B alternating of rank 2m, the partial sums satisfy A_{2r}(n,m) = 4^r P_r(n-2,m-1) and a radical recursion; for B of maximal rank (m = floor(n/2), e.g. B = all-ones off the diagonal, sign = (-1)^{#edges}): P_h = (-1)^h 4^{C(h,2)} [m,h]_4 and Σ_{h<=r} P_h = (-1)^r 4^{C(r+1,2)} [m-1,r]_4 | PROVED (general m: the known Delsarte–Goethals closed form, checked) |
| 3 | General quadratic form Q (polar rank 2m, radical R of dimension ρ, λ(Q) = Σ_x (-1)^{Q(x)}): Π_{2r+1}(Q) = λ(Q) A_{2r}(n,m); Π_{2r}(Q) = 4^r P_r(n-1,m) if Q|_R != 0, = 2^ρ A_{2r}(n,m) - (2^ρ - 1) 4^r P_r(n-1,m) if Q|_R = 0; alternating part of each stratum = P_h(n,m). The Arf invariant enters only through λ, i.e. only the odd partial sums | PROVED |
| 4 | Q_0 (sign (-1)^{w(A)}): explicit Π_K and stratum sums, split by type, for every n, in five cases by n mod 8; recovers MF2 item 11 | PROVED |
| 5 | General m x n matrices: every nonconstant phi(rank) has deg = mn and s = mn (evasive) | PROVED |
| 6 | Alternating input: every nonconstant phi(rank) has deg = N (hence is evasive) | PROVED |
| 7 | Symmetric input, phi(rank): n ≡ 2 (mod 4): every nonconstant phi has deg = N. n ≡ 1 (mod 4): deg phi∘rank < N iff phi(2h) = phi(2h+1) for all h. n ≡ 4 (mod 8): [rank = n/2] has deg < N. n ≡ 0, 3 (mod 4): deg = N unless a specific 2-adic coincidence occurs | PROVED, except: the full classification for n ≡ 0, 3 (mod 4) is PARTIAL (conjecture: only [rank = n/2] and its complement, n ≡ 4 mod 8; verified n <= 20) |
| 8 | Symmetric input, phi(rank, type): exact linear relations among the stratum sums (S^N_{2h-1} + S^N_{2h} = 0 for n even; S_{2h} + S_{2h+1} = 0 for n ≡ 1 mod 4; a sporadic relation for n ≡ 3 mod 4), giving explicit non-full-degree functions | PROVED (relations); classification enumeration-only |
| 9 | Sensitivity of [rank <= r] at a symmetric input of rank r: exact formula in terms of the kernel labels and the vector z with Az = d(A); realizability of every label/z pattern | PROVED |
| 10 | s_1(SYMRANK_{<=r}) = max_μ [μ(n+1-μ) + E_L(μ)], L = 2^{n-r} - 1; it equals N iff n <= 2^{n-r+1} - 2 | PROVED |
| 11 | s_1(SYMSING_n) = floor((n+1)^2/3). So the formula N - n + 2, which fits the enumerated values for n <= 5 in the companion package, fails from n = 6 on (16 versus 17) | PROVED |
| 12 | Evasiveness: if phi(k) != phi(k+1) = phi(k+2) and n <= 2^{n-k+1} - 2, then s(phi∘rank) = N on Sym_n. Consequently every non-full-degree function found in item 7 except some with n ≡ 1 (mod 4) is evasive; [rank = n/2] (n ≡ 4 mod 8) is evasive with deg < N | PROVED; evasiveness of the remaining pair-constant functions for n ≡ 1 (mod 4), n >= 9, OPEN |
| 13 | s_1(ALTRANK_{<=2t}) = Turán number t(n, 2^{n-2t} - 1); = N iff n <= 2^{n-2t} - 1 | PROVED |
| 14 | SYMRANK_{<=r}, zero side: s_0 = N_{r+1}; bs_0 = N_{r+1} + floor((r+2)/3) if r is even and r <= n-2, else N_{r+1}; C_0 = N_{r+2} - 2 if r is even and r <= n-2, else N_{r+1} | PROVED |
| 15 | ALTRANK_{<=2t}, zero side: s_0 = bs_0 = C_0 = C(2t+2, 2) | PROVED |
| 16 | ALTSING_n: C_1 <= N - C(ceil(n/3), 2); hence s_1 = bs_1 = C_1 = 5 for n = 4; the bound is attained for n = 6 (C_1 = 14) | PARTIAL (upper bound proved; equality for all n open) |

---

## 1. The pairing and the bordering recursions

**Quadratic forms.** A quadratic form on F_2^n is Q(x) = Σ_{i<=j} q_ij x_i x_j. Its polar form B_Q(x,y) = Q(x+y) + Q(x) + Q(y) is alternating, of even rank 2m; R = rad B_Q has dimension ρ = n - 2m, and Q|_R is linear. Classical facts used: (i) Q is equivalent (Q ~ Q∘g, g in GL_n) to exactly one of: N_+ ⊕ 0^ρ, N_- ⊕ 0^ρ (when Q|_R = 0; N_± nondegenerate on F_2^{2m} of Arf invariant 0, 1; N_- needs m >= 1), or H^m ⊕ x^2 ⊕ 0^{ρ-1} (when Q|_R != 0; "parabolic"); here H = x_1x_2, E = x_1x_2 + x_1 + x_2, N_+ = H^m, N_- = H^{m-1} ⊥ E. (ii) λ(Q) := Σ_x (-1)^{Q(x)} = 0 if Q|_R != 0 and (-1)^{Arf} 2^{n-m} otherwise.

**Pairing.** <Q, A> = Σ_{i<=j} q_ij a_ij for A in Sym_n. If q is any matrix with x^T q x = Q(x), then <Q, A> = tr(q^T A): two such q differ by an alternating s, and tr(s A) = 2 Σ_{k<l} s_kl a_kl = 0. Hence

**Lemma 1.1.** <Q∘g, A> = <Q, g A g^T> for g in GL_n. Since A -> gAg^T preserves rank and type, the sums S_k(Q) = Σ_{rank A = k}(-1)^{<Q,A>}, their alternating and non-alternating parts S^A_k, S^N_k, and Π_K(Q) = Σ_{k<=K} S_k(Q) depend only on the equivalence class of Q. For alternating A, <Q, A> = Σ_{i<j} q_ij a_ij depends only on B_Q; so S^A_{2h}(Q) = P_h(n, m), where for an alternating B of rank 2m we put P_h(n,m) = Σ_{A in Alt_n, rank 2h}(-1)^{<B,A>} and A_{2r}(n,m) = Σ_{h<=r} P_h(n,m). Note <Q, uu^T> = Q(u) and <Q, uv^T + vu^T> = B_Q(u,v).

**Lemma 1.2 (bordering).** Let A = [[A', b],[b^T, c]] with A' in Sym_{n-1} of rank k'. If b is not in col A', then rank A = k'+2 for both values of c. If b = A'y, then y^T A' y does not depend on the choice of y, and rank A = k' for c = y^T A' y and k'+1 for the other value. For A' alternating and c = 0: rank A = k' if b in col A', k'+2 otherwise.

*Proof.* If b = A'y, congruence by [[I, y],[0, 1]] turns A into [[A', 0],[0, c + y^T A' y]] (characteristic 2). Changing y by z in ker A' changes y^T A' y by z^T A' z = 0. If b is not in col A' = (ker A')^⊥, the rows (A', b) have rank k'+1 and the last row (b^T, c) is not in their span (that would put b in col A'), so rank A = k'+2. In the alternating case y^T A' y = 0. ∎

**Lemma 1.3.** For A' of rank k', y -> y^T A' y = <d(A'), y> is a linear functional vanishing on ker A'; hence Σ over b in col A' (b = A'y) of (-1)^{y^T A' y} equals 2^{k'} [A' alternating].

**Lemma 1.4 (the five recursions).** Let Q' be a form on F_2^{n-1}, Q'' on F_2^{n-2}, B', B'' alternating, and Π^A_K the alternating partial sums. For every K (with Π_K = 0 for K < 0):

- (Z) Π_K(Q' ⊕ 0) = 2^K Π_K(Q') + (2^n - 2^K) Π_{K-2}(Q').
- (P) Π_K(Q' ⊕ x_n^2) = 2^K S^A_K(Q') (which is 0 for K odd).
- (H) Π_K(Q'' ⊥ x_{n-1}x_n) = 2^K (Π_K(Q'') - Π_{K-2}(Q'')).
- (aZ) Π^A_K(B' ⊕ 0) = 2^K Π^A_K(B') + (2^{n-1} - 2^K) Π^A_{K-2}(B').
- (aH) Π^A_K(B'' ⊥ (e_{n-1} ∧ e_n)) = 2^K S^A_K(B'').

*Proof.* Border by the last row and column and sum over (b, c) for fixed A' using Lemma 1.2.
(Z): the sign depends on A' only; an A' of rank k' has 2^{k'} borderings of rank k', 2^{k'} of rank k'+1 and 2^n - 2^{k'+1} of rank k'+2. So Π_K = 2^n Π'_{K-2} + 2^K S'_{K-1} + 2^K S'_K, which is the formula.
(P): the sign gains (-1)^c. For b not in col A' the two values of c cancel. For b = A'y the value c = y^TA'y (rank k') and the other value (rank k'+1) carry opposite signs; by Lemma 1.3 the sum over b is 2^{k'}[A' alternating]. So A' contributes 2^{k'}([k' <= K] - [k'+1 <= K]) (-1)^{<Q',A'>} [A' alternating], nonzero only for k' = K.
(H): write Q = Q' + x_{n-1}x_n with Q' = Q'' ⊕ 0 on the first n-1 coordinates; then <Q, A> = <Q', A'> + b_{n-1}. Σ_{b in col A'}(-1)^{b_{n-1}} = 2^{k'}[A' e_{n-1} = 0] and the sum over b not in col A' is its negative. So only A' = A'' ⊕ [0] contribute, with 2^{k''} at ranks k'' and k''+1 and -2^{k''+1} at rank k''+2; the contributions to Π_K cancel unless k'' in {K-1, K}, leaving 2^K(S''_K + S''_{K-1}).
(aZ), (aH): the same computations in Alt_n, where c = 0 and the possible ranks are k' and k'+2. ∎

## 2. Alternating forms

Put Ψ_r(m) = (-1)^r 4^{C(r+1,2)} [m-1, r]_4 (so Ψ_0 = 1 and Ψ_r(m) = 0 for r >= m >= 1).

**Theorem 2.** (a) For m >= 1, A_{2r}(n,m) = 4^r P_r(n-2, m-1). (b) For 2m <= n-1, (aZ) holds with Π^A = A. (c) If m = floor(n/2) (B of maximal rank; for instance B = J + I, i.e. the sign (-1)^{number of edges}), then

P_h(n,m) = (-1)^h 4^{C(h,2)} [m, h]_4,  A_{2r}(n,m) = Ψ_r(m) = (-1)^r 4^{C(r+1,2)} [m-1, r]_4.

(d) For general m the recursions (a), (b) together with P_h(n,0) = #{A in Alt_n of rank 2h} determine P_h(n,m); the closed form is the generalized Krawtchouk number of Delsarte and Goethals (known): P_h(n,i) = Σ_j (-1)^{h-j} 4^{C(h-j,2)} [M-j, M-h]_4 [M-i, j]_4 c^j, M = floor(n/2), c = 2^{n(n-1)/(2M)}.

*Proof.* (a) is (aH) since every alternating B of rank 2m >= 2 is equivalent to B'' ⊥ (e_{n-1} ∧ e_n). (c) For n = 2m, by induction on m: A_{2r}(2m,m) = 4^r P_r(2m-2,m-1) = 4^r (-1)^r 4^{C(r,2)} [m-1,r]_4 = Ψ_r(m), and P_h = Ψ_h - Ψ_{h-1} = (-1)^h 4^{C(h,2)} (4^h [m-1,h]_4 + [m-1,h-1]_4) = (-1)^h 4^{C(h,2)} [m,h]_4 by the q-Pascal rule. For n = 2m+1, B ~ B' ⊕ 0 with B' of rank 2m on F_2^{2m}; by (aZ), A_{2r}(2m+1,m) = 4^r Ψ_r + (4^m - 4^r) Ψ_{r-1}. From Ψ_r/Ψ_{r-1} = -4^r(4^{m-r}-1)/(4^r-1) we get (4^r - 1)Ψ_r = -(4^m - 4^r)Ψ_{r-1}, so this equals Ψ_r(m). (d) The formula was compared with exhaustive enumeration for all n <= 8 and all m (no mismatch). ∎

Useful identities (from the proof): Ψ_r(m) = 4^r P_r(2m-2, m-1) and Ψ_r(m+1) = 4^r P_r(2m, m); v_2(Ψ_r(m)) = r(r+1) for 0 <= r <= m-1, since a Gaussian binomial at q = 4 is ≡ 1 (mod 4).

## 3. The general character sum

**Theorem 3.** Let Q have polar rank 2m, radical R of dimension ρ = n - 2m. Then for all r >= 0:

1. Π_{2r+1}(Q) = λ(Q) · A_{2r}(n, m).
2. If Q|_R != 0: Π_{2r}(Q) = 4^r P_r(n-1, m). If Q|_R = 0 and ρ >= 1: Π_{2r}(Q) = 2^ρ A_{2r}(n,m) - (2^ρ - 1) 4^r P_r(n-1, m). If ρ = 0: Π_{2r}(Q) = A_{2r}(n,m).
3. S^A_{2h}(Q) = P_h(n, m); S^N_k = S_k - S^A_k, S_k = Π_k - Π_{k-1}.

So S_k(Q) and its split by type depend on Q only through (n, m), the type of Q|_R, and λ(Q) (that is, the Arf invariant, which matters only when Q|_R = 0 and only in the odd partial sums).

*Proof.* (3) is Lemma 1.1. (1) by induction on n. For n = 0 both sides are 1 (r = 0) or 0. If Q|_R != 0, write Q ~ Q' ⊕ x^2; by (P) the odd partial sums vanish, and λ(Q) = 0. If ρ >= 1 and Q|_R = 0, write Q ~ Q' ⊕ 0 with Q' of the same polar rank on F_2^{n-1}; by (Z), induction and (aZ):
Π_{2r+1}(Q) = λ(Q')[2^{2r+1} A_{2r}(n-1,m) + (2^n - 2^{2r+1}) A_{2r-2}(n-1,m)] = 2λ(Q') A_{2r}(n,m) = λ(Q) A_{2r}(n,m).
If ρ = 0 and Q ~ Q'' ⊥ H (every nondegenerate form except E on F_2^2): by (H), induction and Theorem 2(a),
Π_{2r+1}(Q) = 2^{2r+1} λ(Q'')(A_{2r} - A_{2r-2})(n-2, m-1) = 2λ(Q'') 4^r P_r(n-2,m-1) = λ(Q) A_{2r}(n,m).
For E (n = 2): Π_0, Π_1, Π_2 = 1, -2, 0 (the rank-one matrices vv^T have <E, vv^T> = E(v) = 1 for all three v != 0), and λ(E) = -2.
(2) First, for Q|_R = 0 the even partial sums do not depend on the Arf invariant: for nondegenerate Q this follows from (H) by induction on m, the bases being H and E, both with (Π_0, Π_2) = (1, 0); and (Z) expresses even partial sums of Q' ⊕ 0 through even partial sums of Q'. Second, fix an alternating B of rank 2m and sum over the 2^n quadratic forms with polar form B (they are Q_1 + ℓ, ℓ linear, and <ℓ, A> = <ℓ, d(A)>): Σ_ℓ Π_K(Q_1 + ℓ) = 2^n Π^A_K(B) = 2^n A_K(n,m). Exactly 2^{n-ρ} of these forms vanish on R, and the others are all equivalent to H^m ⊕ x^2 ⊕ 0^{ρ-1}, for which (P) gives Π_{2r} = 4^r S^A_{2r} = 4^r P_r(n-1, m). Solving gives the formula. For ρ = 0 all 2^n forms are nondegenerate. ∎

Check: the predicted S^A_k and S^N_k for every equivalence class of Q agree with exhaustive enumeration over Sym_n for all n <= 7 (2^28 matrices at n = 7).

Two by-products. (i) With Q = 0: #{A in Sym_n : rank A <= 2r+1} = 2^n #{A in Alt_n : rank A <= 2r} (known count identity). (ii) S_k(Q) as a function of Q is the eigenvalue of the rank-k class; item 3 shows that on the odd ranks it detects the Arf invariant and on the even partial sums only the radical type.

## 4. The sign (-1)^{w(A)}

w(A) = <Q_0, A> with Q_0(x) = Σ_{i<=j} x_i x_j, which equals 1 iff |x| ≡ 1, 2 (mod 4). Its polar matrix is J + I: invertible for n even ((J+I)^2 = I), with radical <1> for n odd. λ(Q_0) = Σ_w C(n,w) Re((1+i) i^w) = Re((1+i)^{n+1}), and Q_0(1) = 1 iff n ≡ 1, 2 (mod 4). Hence, with m = floor(n/2):

- n ≡ 0, 6 (mod 8): Q_0 nondegenerate, λ = +2^m; n ≡ 2, 4 (mod 8): nondegenerate, λ = -2^m;
- n ≡ 1 (mod 4): parabolic (Q_0|_R != 0), λ = 0;
- n ≡ 3 (mod 8): Q_0 ~ N_- ⊕ 0, λ = -2^{m+1}; n ≡ 7 (mod 8): Q_0 ~ N_+ ⊕ 0, λ = +2^{m+1}.

**Theorem 4.** Write Ψ_r = Ψ_r(m), Ψ^+_r = Ψ_r(m+1). The partial sums Π_K = Σ_{rank A <= K} (-1)^{w(A)} are:

| n | Π_{2r} | Π_{2r+1} |
|---|---|---|
| even | Ψ_r | λ Ψ_r, λ = ±2^m as above |
| ≡ 1 (mod 4) | Ψ^+_r = 4^r P_r(2m,m) | 0 |
| ≡ 3 (mod 4) | 2Ψ_r - Ψ^+_r = (-1)^r 4^{C(r+1,2)} (2[m-1,r]_4 - [m,r]_4) | λ Ψ_r, λ = ±2^{m+1} as above |

The alternating part of every stratum is S^A_{2h} = (-1)^h 4^{C(h,2)} [m,h]_4 (the polar form J + I has maximal rank). Explicitly:

- n even: S_{2h+1} = S^N_{2h+1} = (λ - 1)Ψ_h; S^N_{2h} = (1 - λ)Ψ_{h-1} = -S^N_{2h-1} (h >= 1).
- n ≡ 1 (mod 4): S_{2h} = 4^h P_h(2m,m), S_{2h+1} = -S_{2h}, S^N_{2h} = (4^h - 1) P_h(2m,m).
- In all cases the top stratum gives MF2 item 11: S_n = F(n) = ε_n 2^{floor(n^2/4)}; for example for n = 2m, S_{2m} = -λ Ψ_{m-1} = ±(-1)^m 2^{m^2}.

*Proof.* Theorem 3 with the invariants just listed, Theorem 2(c) for A_{2r}(n,m) = Ψ_r(m) (also for n odd) and 4^r P_r(2m,m) = Ψ_r(m+1). ∎

Example n = 6 (λ = 8): (S^A_k, S^N_k) for k = 0..6: (1,–), (–,7), (-21,-7), (–,-140), (84,140), (–,448), (-64,-448). n = 5: (1,–), (–,-1), (-5,-15), (–,20), (4,60), (–,-64).

## 5. Full degree of functions of the rank

Recall deg f = N iff the signed count X(f) = Σ_{f=1} (-1)^{|x|} != 0. For f = phi(rank), Abel summation gives

X = Σ_{K=0}^{top-1} δ_K Π_K,  δ_K = phi(K) - phi(K+1),

because the full sum Π_top (all matrices) is 0 for a nonzero character. The nonzero δ_K alternate in sign.

**Theorem 5 (m x n matrices).** Every nonconstant phi(rank) on m x n matrices has deg = mn and s = mn; in particular it is evasive.

*Proof.* Here Π_r = 2^r N(m-1,n-1,r) (MF2 item 2), with 2-adic valuation r + C(r,2) = C(r+1,2) for 0 <= r <= min(m,n)-1 (MF2 item 2: N(a,b,r) = 2^{C(r,2)}·odd). These are pairwise distinct, so the term of X with the smallest r having δ_r != 0 has a valuation not shared by any other term, and X != 0. For s: choose r with phi(r) != phi(r+1); the witness A of MF2 item 4 has rank r and every flip gives rank r+1. ∎

**Theorem 6 (alternating input).** Every nonconstant phi(rank) on Alt_n has deg = N; hence it is evasive.

*Proof.* Π_{2r} = Ψ_r(m) (Theorem 2(c) with the sign (-1)^{#edges}), of valuation r(r+1), pairwise distinct for 0 <= r <= m-1. As above. ∎

**Theorem 7 (symmetric input, functions of the rank).**
(a) n ≡ 1 (mod 4): deg phi∘rank = N iff phi(2h) != phi(2h+1) for some h. So exactly 2^{(n+1)/2} - 2 nonconstant phi have deg < N, among them [rank <= r] for every odd r.
(b) n ≡ 2 (mod 4): every nonconstant phi has deg = N.
(c) n ≡ 4 (mod 8): S_{n/2} = 0, so [rank = n/2] and its complement have deg < N. For n ≡ 0 (mod 8), S_{n/2} != 0.
(d) n ≡ 0, 3 (mod 4): put v_{2r} = r(r+1) and v_{2r+1} = μ + r(r+1), μ = m for n even, μ = m+1 for n ≡ 3. Then X != 0 unless the smallest K with δ_K != 0 is odd, K = 2b+1, and the smallest even K with δ_K != 0 is 2a with (a-b)(a+b+1) = μ.

*Proof.* (a) Π_odd = 0 and Π_{2r} = Ψ_r(m+1) has valuation r(r+1), distinct for 0 <= r <= m; so X = Σ_r δ_{2r} Ψ_r(m+1) vanishes iff all δ_{2r} = 0. (b), (d): by Theorem 4 the valuations of Π_K (K <= n-1) are v_K (for n ≡ 3, the bracket 2[m-1,r]_4 - [m,r]_4 is odd: for 1 <= r <= m-1 it is (2-4^r)[m-1,r]_4 - [m-1,r-1]_4, and for r = m it is -1). Within each parity the v_K increase, so the minimum over {K : δ_K != 0} is attained twice only if v_{2a} = v_{2b+1}, i.e. r(r+1) differences: (a-b)(a+b+1) = μ, which forces a > b, so the first nonzero δ is at the odd index. For n ≡ 2 (mod 4), μ = m is odd, while (a-b) and (a+b+1) have opposite parities, so the product is even: no coincidence, X != 0. (c) With m = n/2 even and r = m/2: Ψ_r/Ψ_{r-1} = -4^r(4^{m-r} - 1)/(4^r - 1) = -2^m exactly, so S_m = Π_m - Π_{m-1} = Ψ_r - λΨ_{r-1} = (-2^m - λ)Ψ_{r-1}, which is 0 for λ = -2^m (n ≡ 4 mod 8) and -2^{m+1}Ψ_{r-1} != 0 for λ = +2^m. ∎

The coincidence in (d) does occur (it is what makes (c) work), so (d) is not a complete classification. Exhaustive evaluation of X with the closed forms for every phi and every n <= 20 finds no further zeros (see the enumeration section).

**Theorem 8 (symmetric input, functions of rank and type).** The strata are A_0 (zero matrix), N_k (non-alternating of rank k, 1 <= k <= n) and A_{2h} (alternating of rank 2h >= 2). Exact relations:
(i) Σ_h S^A_{2h} = 0 for n >= 1 ([A alternating] is an AND of n bits);
(ii) n even: S^N_{2h-1} + S^N_{2h} = 0 for 1 <= h <= n/2;
(iii) n ≡ 1 (mod 4): S_{2h} + S_{2h+1} = 0;
(iv) n ≡ 4 (mod 8): S^A_{n/2} + S^N_{n/2} = 0;
(v) n = 2m+1 ≡ 3 (mod 4): Σ_{k=1}^{m-1} S^N_k + Σ_{h >= (m+3)/2} S^A_{2h} = 0.
Each relation gives a function of (rank, type) with deg < N (for example, for n even, [A non-alternating and rank A in {2h-1, 2h}]).

*Proof.* (ii)–(iv) are Theorem 4 and 7(c). (v): with r = (m-1)/2 the left side is Π_{2r} - Ψ_r(m) - Ψ_{r+1}(m) (the alternating partial sums are Ψ, and the total alternating sum is 0). By Theorem 4, Π_{2r} = 2Ψ_r - 4^r(Ψ_r - Ψ_{r-1}), so the claim is Ψ_r - Ψ_{r+1} = 4^r(Ψ_r - Ψ_{r-1}), i.e. 1 + ρ_{r+1} = 4^r(1 + 1/ρ_r) with ρ_j = (4^m - 4^j)/(4^j - 1). The left side is (4^m - 1)/(4^{r+1} - 1), the right side 4^r(4^m - 1)/(4^m - 4^r); they agree iff r + 1 = m - r. ∎

## 6. Sensitivity of symmetric rank thresholds at 1-inputs

**Lemma 9.1 (flip formula).** For A in Sym_n, flipping the input (i,i) changes det A by det A[{i}^c], and flipping (i,j), i < j, changes it by det A[{i,j}^c] (principal minors).

*Proof.* As a polynomial in the n^2 entries, det is multilinear. The off-diagonal flip changes the entries (i,j) and (j,i); the two first-order terms are the equal cofactors C_ij = C_ji and cancel; the second-order term is the minor with rows {i,j} and columns {j,i} deleted, the principal minor on {i,j}^c. ∎

**Theorem 9 (structure at a rank-k input).** Let A in Sym_n have rank k and kernel K of dimension c = n - k, with basis κ_1..κ_c; the label of a vertex v is ℓ(v) = (κ_1(v), ..., κ_c(v)) in F_2^c. Since d(A) is orthogonal to K (κ^T A κ = <d(A), κ> = 0) and col A = K^⊥, there is z with Az = d(A), unique modulo K. Then the flips and the resulting ranks are:

- (i,i): rank k+1 iff ℓ(i) != 0; otherwise rank <= k.
- (i,j) with ℓ(i), ℓ(j) linearly independent: rank k+2.
- (i,j) with ℓ(i) = 0 != ℓ(j): rank k + z_i (z_i is well defined because e_i is in col A).
- (i,j) with ℓ(i) = ℓ(j) != 0: rank k + (z_i + z_j) (well defined).
- (i,j) with ℓ(i) = ℓ(j) = 0: rank <= k.

At a rank-k input whose kernel labels lie in F_2^c, a flip raises the rank only in these cases; at an input of rank k-1 only off-diagonal flips with independent labels (in F_2^{c+1}) raise the rank, to k+1.

*Proof.* Diagonal: rank(A + e_ie_i^T) = k+1 iff e_i is not in col A = K^⊥ iff ℓ(i) != 0. Independent labels: then span(e_i, e_j) meets col A only in 0, and for symmetric matrices rank(A + E) = rank A + rank E iff the column spaces meet trivially (Marsaglia–Styan, known), so the rank is k+2. If e_i, e_j are both in col A, col(A + E) ⊆ col A. Remaining cases: rank(A + XCX^T) = rank [[A, X],[X^T, C]] - 2 for X = [e_i, e_j], C = [[0,1],[1,0]] (Schur complement of the invertible C). Border A first by the vector not in col A (rank k+2) and then by the other one, using Lemma 1.2: the second vector lies in the column space of the first bordered matrix, and the corner comparison gives rank k+2 + [x^T A x = 1] for the bordered matrix, where Ax = e_i (case ℓ(i) = 0) or Ax = e_i + e_j (case ℓ(i) = ℓ(j)). Finally x^T A x = <d(A), x> = <Az, x> = <z, Ax>. ∎

**Lemma 9.2 (realizability).** For every c-dimensional subspace K of F_2^n (k = n - c >= 1) and every z not in K there is A in Sym_n with ker A = K and Az ≡ d(A) (mod K). Every assignment of labels in F_2^c whose values span F_2^c is the label map of some K.

*Proof.* A corresponds to a nondegenerate symmetric form β on W = F_2^n/K, and the class of z to its characteristic vector u_β (β(u_β, y) = β(y,y) for all y). For β = I this is the all-ones vector; GL(W) acts transitively on nonzero vectors and moves characteristic vectors along, so every nonzero class occurs. Labels: K is the column space of the n x c matrix whose rows are the labels. ∎

**Theorem 10.** For 0 <= r <= n-1 let L = 2^{n-r} - 1 and, for 0 <= μ <= n, E_L(μ) = Σ_{x<y} n_x n_y + Σ_x floor(n_x^2/4), where (n_x) is the most balanced partition of μ into min(L, μ) parts. Then

s_1(SYMRANK_{<=r}) = max_{0<=μ<=n} [ μ(n+1-μ) + E_L(μ) ].

It equals N iff n <= 2L, i.e. n <= 2^{n-r+1} - 2; then s = bs = C = D = N.

*Proof.* Upper bound at rank-r inputs: by Theorem 9, with μ vertices of nonzero label (classes of sizes n_x over the L nonzero labels) and n_0 = n - μ of zero label, the number of sensitive bits is μ + Σ_{x<y} n_x n_y + μ·#{i : ℓ(i) = 0, z_i = 1} + Σ_x #{pairs in class x with z_i != z_j} <= μ + μ(n-μ) + Σ_{x<y} n_xn_y + Σ_x floor(n_x^2/4). Writing the last two sums as μ^2/2 - Σ_x h(n_x) with h(j) = j^2/2 - floor(j^2/4), whose increments 1/2, 1/2, 3/2, 3/2, 5/2, ... are nondecreasing (and h(0) = 0, so h is superadditive), the maximum over partitions into at most L parts is the balanced one into min(L, μ) parts. Inputs of rank r-1: by Theorem 9 their sensitive bits are pairs with independent labels λ(i), λ(j) in F_2^{c+1}. Project along a nonzero w (π: F_2^{c+1} -> F_2^c, kernel <w>) to labels μ' = π∘λ, and take z = 1 on the vertices with μ'-label 0 and, inside each μ'-class, z = 0 on λ-label y and z = 1 on λ-label y + w. Every pair counted for the rank-(r-1) input is counted in the rank-r expression for (μ', z) (cross-class pairs, pairs inside a μ'-class with different λ, and pairs with a λ-label w vertex), and the configuration is realizable by Lemma 9.2. So rank-(r-1) inputs never do better. Ranks <= r-2 have no sensitive bits. Lower bound: take the optimal μ and partition, labels = distinct nonzero vectors of F_2^c including a basis (min(L, μ) >= c at the optimum), z = 1 on zero-label vertices and alternating 0/1 inside each class; realize by Lemma 9.2; all counted bits are sensitive. For "= N": all bits are sensitive iff μ = n and every class has size <= 2 (a class of size 3 loses a pair), i.e. n <= 2L. Then s_1 = N forces s = bs = C = D = N. ∎

The rank-r construction and the formula were checked by direct flipping for all n <= 11 and all r, and the maximum over all inputs by exhaustive enumeration for n <= 6.

**Theorem 11.** s_1(SYMSING_n) = floor((n+1)^2/3) for n >= 1. A maximiser: A = L(P_κ) ⊕ I_{n-κ}, where L(P_κ) is the Laplacian mod 2 of a path on κ vertices (diagonal = degree parity) and κ = the integer nearest to 2(n+1)/3.

*Proof.* Theorem 10 with r = n-1, L = 1: the value is max_κ [κ(n+1-κ) + floor(κ^2/4)] = max_κ [κ(n+1) - ceil(3κ^2/4)]. This is <= (n+1)^2/3 by the square (√3 κ/2 - (n+1)/√3)^2 >= 0, hence <= floor((n+1)^2/3); writing n+1 = 3t + e, κ = 2t (e = 0, 1) or κ = 2t+1 (e = 1, 2) attains it. For the explicit matrix: the path Laplacian has kernel exactly <1_K> (the even-cut condition at an endpoint propagates along the path), z = indicator of every second path vertex plus 1 on the identity block solves Az = d(A) (each path vertex has all its neighbours on the other side), so all vertices outside K have z = 1 and the path is split floor(κ/2) : ceil(κ/2). Checked by direct flipping for all n <= 40. ∎

So the formula s_1 = N - n + 2, which fits the values 3, 5, 8, 12 enumerated for n = 2..5 in the companion package, fails from n = 6 on: s_1(SYMSING_6) = 16 (exhaustive enumeration confirms 16), s_1(SYMSING_7) = 21, and s_1 ~ (2/3)N.

**Theorem 12 (evasiveness).** If phi(k) != phi(k+1) = phi(k+2) (k+2 <= n) and n <= 2^{n-k+1} - 2, then phi∘rank on Sym_n has s = N, hence is evasive.

*Proof.* With c = n - k, give the n vertices nonzero labels in F_2^c, each used at most twice and spanning, and z differing on each pair of equal labels; realize by Lemma 9.2. By Theorem 9 every flip goes to rank k+1 or k+2. ∎

Consequences. Every phi with deg = N is evasive. [rank = n/2] for n ≡ 4 (mod 8) has deg < N (Theorem 7(c)) but is evasive (k = n/2: n <= 2^{n/2+1} - 2). For n ≡ 1 (mod 4) the pair-constant phi of Theorem 7(a) are evasive as soon as one jump phi(2h+1) != phi(2h+2) has n <= 2^{n-2h} - 2; this covers all of them for n = 5, but not, for example, [rank <= n-2] for n >= 9 (there s_0 = N_{n-1} and s_1 < N, so no single input is fully sensitive). Their evasiveness is open. SYMRANK_{<=r} with n ≡ 1 (mod 4), r odd, has deg < N and is evasive when n <= 2^{n-r+1} - 2 (e.g. n = 5, r = 1, 3: deg 14, D = 15).

## 7. Alternating thresholds and the zero sides

**Theorem 13.** For 0 <= 2t <= n-2, s_1(ALTRANK_{<=2t}) = t(n, 2^{n-2t} - 1), the number of edges of the balanced complete (2^{n-2t}-1)-partite graph on n vertices. It equals N iff n <= 2^{n-2t} - 1, and then the function has s = bs = C = D = N.

*Proof.* Only rank-2t inputs can be sensitive (a flip changes the rank by -2, 0 or 2). At such A with kernel labels in F_2^c (c = n - 2t), rank(A + E_ij) = 2t+2 iff span(e_i, e_j) ∩ col A = 0 (Marsaglia–Styan; otherwise the rank is < 2t+2, hence <= 2t) iff ℓ(i), ℓ(j) are independent. The number of such pairs is the number of edges of a complete multipartite graph with at most 2^c - 1 parts, maximised by Turán's theorem; every spanning labelling is the kernel of some alternating form of rank 2t (a nondegenerate alternating form exists on the even-dimensional quotient). This recovers floor(n^2/3) for ALTSING_n (MF2 item 12). ∎

**Theorem 14 (symmetric zero side).** For SYMRANK_{<=r}:
s_0 = N_{r+1};
bs_0 = N_{r+1} + floor((r+2)/3) if r is even and r <= n-2, and N_{r+1} otherwise;
C_0 = N_{r+2} - 2 if r is even and r <= n-2, and N_{r+1} otherwise.

*Proof.* Two facts. (F1) A symmetric matrix of rank ρ has an invertible principal ρ x ρ submatrix (known). (F2) An invertible symmetric B of size p >= 1 has an invertible principal submatrix of size p-1 or p-2: with C = B^{-1}, Jacobi's identity det B[T∖S] = det B · det C[S] gives size p-1 if some C_ii = 1; otherwise C is alternating and invertible, some C_ij = 1, and det C[{i,j}] = 1 gives size p-2. Iterating, every 0-input (rank >= r+1) has an invertible principal submatrix A[T] with |T| = r+1, or else one with |T| = r+2 whose inverse has zero diagonal; in the second case A[T] is itself alternating (the inverse of an alternating invertible matrix is alternating), so r+2 is even.

Inputs of the first kind: every sensitive flip or block must touch the N_{r+1} variables of T, so s, bs <= N_{r+1}, and fixing those variables certifies rank >= r+1. Inputs of the second kind: a sensitive block must lower rank A[T] from r+2 to <= r. A single diagonal flip keeps B = A[T] invertible (det changes by det B · C_ii = 0); two diagonal flips i, j give rank >= r+1 (the kernel of I + C(e_ie_i^T + e_je_j^T) lies in span(Ce_i, Ce_j) and is cut out by [[1, C_ij],[C_ij, 1]] != 0). So each block contains an off-diagonal variable of T or at least three diagonal ones: bs <= C(r+2,2) + floor((r+2)/3), and single flips only the off-diagonal ones: s <= C(r+2,2) = N_{r+1}. For a certificate, pick a, b with C_ab = 1; the (r+1)-minor of B with row a and column b deleted is C_ba det B = 1, and it involves every variable of T except (a,a) and (b,b): C <= N_{r+2} - 2.

Lower bounds. A = I_{r+1} ⊕ 0: every flip inside the first block makes it singular (MF2 item 10), so s_0 >= N_{r+1}. For r even, r+2 <= n: A = K_{r+2} ⊕ 0 with K_{2p} = J + I (inverse J + I, so all C_ij = 1): every off-diagonal variable of T is sensitive (det B[T∖{i,j}] = C_ij), and flipping three diagonal entries of T gives three equal all-ones rows, rank <= r. So bs_0 >= C(r+2,2) + floor((r+2)/3); and a certificate must fix every off-diagonal variable of T and all but at most two diagonal ones, so C_0 >= N_{r+2} - 2 (two free diagonal entries are harmless by the computation above, and variables outside T never matter since rank A >= rank A[T]). ∎

Checks: n = 4, 5, r = 2: s_0, bs_0, C_0 = 6, 7, 8 (exhaustive).

**Theorem 15 (alternating zero side).** For ALTRANK_{<=2t}, s_0 = bs_0 = C_0 = C(2t+2, 2).

*Proof.* Every alternating A of rank >= 2t+2 has an invertible principal alternating submatrix of size exactly 2t+2 ((F1) and the alternating case of (F2), which steps down by 2). Fixing its C(2t+2,2) variables certifies; any sensitive block must touch them. At K_{2t+2} ⊕ 0 every one of them is sensitive (Pf(B + E_ij) = Pf B + Pf B · (B^{-1})_ij = 0). ∎

**Theorem 16 (ALTSING, one side).** C_1(ALTSING_n) <= N - C(ceil(n/3), 2). Hence for n = 4, s_1 = bs_1 = C_1 = 5.

*Proof.* A singular alternating A (n even) has a kernel of dimension >= 2; the three nonzero vectors of a 2-dimensional subspace of it have supports summing to at most 2n, so some kernel vector k has |supp k| <= floor(2n/3). Fixing every variable meeting supp k certifies singularity: for any X supported on pairs outside supp k, (A + X)k = Xk = 0. The free variables are the C(n - |supp k|, 2) >= C(ceil(n/3), 2) pairs outside supp k. ∎

For n = 6 the bound 14 is attained (exhaustive). Status PARTIAL: whether C_1(ALTSING_n) = N - C(ceil(n/3),2) for all even n is open; s_1 = floor(n^2/3) <= bs_1 <= C_1. Also C_1(SYMSING_n) <= N - 1 for n >= 3 (because s_1 < N), with equality for n = 3, 4, 5 by enumeration.

---

## Enumeration-only data

- Stratum sums S^A_k, S^N_k for every equivalence class of quadratic forms, n <= 7 (Sym_7 has 2^28 elements), and the alternating sums P_h(n,m) for n <= 8: all agree with Theorems 2–4 (Delsarte–Goethals formula included).
- Functions phi(rank) on Sym_n with vanishing signed count, n <= 20 (evaluated with the closed forms): n ≡ 1 (mod 4): exactly the 2^{(n+1)/2} - 2 pair-constant phi; n ≡ 4 (mod 8): exactly [rank = n/2] and its complement; all other n: none.
- Functions phi(rank, type) with vanishing signed count, counts for n = 1..14: 0, 2, 2, 10, 8, 14, 4, 30, 32, 62, 4, 190, 128, 254. For n ≡ 2, 6 (mod 8) and n ≡ 0 (mod 8) these are exactly the nontrivial unions of the atoms {N_{2h-1}, N_{2h}} and {all A-strata} (2^{n/2+1} - 2); for n ≡ 1 (mod 4) the unions of {A_{2h}, N_{2h}, N_{2h+1}} plus the two type indicators; for n ≡ 3 (mod 4), n >= 7, the four sets generated by Theorem 8 (i), (v).
- Sym_n, f = [rank <= r]: s_0 and s_1 for all r, n <= 6 (exhaustive) agree with Theorems 10, 14. bs and C (exhaustive over orbit representatives):

| n | r | s_0 | s_1 | bs_0 | bs_1 | C_0 | C_1 |
|---|---|---|---|---|---|---|---|
| 4 | 2 | 6 | 10 | 7 | 10 | 8 | 10 |
| 4 | 3 | 10 | 8 | 10 | 9 | 10 | 9 |
| 5 | 2 | 6 | 15 | 7 | 15 | 8 | 15 |
| 5 | 3 | 10 | 15 | 10 | 15 | 10 | 15 |
| 5 | 4 | 15 | 12 | 15 | 13 | 15 | 14 |

- SYMSING_n (s_1, bs_1, C_1): n = 3: (5, 5, 5); n = 4: (8, 9, 9); n = 5: (12, 13, 14); s_1(SYMSING_6) = 16.
- ALTSING_n (s_1, bs_1, C_1): n = 4: (5, 5, 5); n = 6: (12, 13, 14). Alt_n, [rank <= 2t]: s_0, s_1 for n <= 7 agree with Theorems 13, 15.
- Non-full-degree but evasive: Sym_5, [rank <= 1] and [rank <= 3]: deg = 14, D = 15. Sym_4, [rank = 2]: deg = 9, D = 10, s_1 = 10.

## Open questions

1. Complete the classification of Theorem 7 for n ≡ 0, 3 (mod 4): is [rank = n/2] (n ≡ 4 mod 8) the only nonconstant phi(rank) on Sym_n with deg < N? Equivalently, can Σ_K δ_K Π_K vanish when the leading 2-adic terms of an odd and an even index coincide (Theorem 7(d))? Verified for n <= 20.
2. Are the pair-constant functions of rank on Sym_n, n ≡ 1 (mod 4), all evasive? The first open case is [rank <= 7] on Sym_9 (N = 45), where neither side is fully sensitive.
3. bs_1 and C_1 of SYMSING_n and of SYMRANK_{<=r} when s_1 < N; bs_1 of ALTSING_n; is C_1(ALTSING_n) = N - C(ceil(n/3), 2)?
4. A closed classification of the (rank, type) functions with deg < N on Sym_n (data above suggests they are generated by the relations of Theorem 8).
5. deg (exact value, not only < N) of SYMRANK_{<=r} for n ≡ 1 (mod 4), r odd (deg = N - 1 for n = 5, r = 1, 3).
