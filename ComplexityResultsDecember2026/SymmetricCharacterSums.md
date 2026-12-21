# Supporting character-sum proof

**Status:** Informal proof for review. This excerpt contains the character-sum lemmas used by the rank-evasiveness result.

# Symmetric and alternating matrices over F_2: character sums by rank, full degree of rank functions, and the measures of rank thresholds

All matrices are over F_2. Sym_n is the space of symmetric n x n matrices (input: the upper triangle with the diagonal, N = n(n+1)/2 bits); Alt_n is the space of alternating matrices (symmetric, zero diagonal; input: the strict upper triangle, N = n(n-1)/2 bits; equivalently a graph on [n]). For A in Sym_n, d(A) is its diagonal, w(A) the number of ones among the N input bits, and A is *alternating* iff d(A) = 0, *non-alternating* otherwise. x^T A x = <d(A), x> for every x. Every alternating matrix has even rank. N_p := p(p+1)/2. [a, b]_q is the Gaussian binomial (0 if b < 0 or b > a). The functions studied are

- SYMRANK_{<=r}(A) = [rank A <= r] on Sym_n (0 <= r <= n-1); SYMSING_n = SYMRANK_{<=n-1};
- ALTRANK_{<=2t}(A) = [rank A <= 2t] on Alt_n (0 <= 2t <= n-2); ALTSING_n = ALTRANK_{<=n-2} (n even);
- more generally phi(rank A), and on Sym_n also phi(rank A, type of A).

Measures as usual (s, bs, C with sides 0 and 1, D, deg). 

Known context, one clause: the sums of item 1 are the eigenvalues of the association scheme of symmetric bilinear forms in characteristic 2, whose dual is the scheme of quadratic forms, and those of item 2 are the eigenvalues of the alternating forms scheme (known: Delsarte and Goethals 1975 for alternating forms; Egawa, and K.-U. Schmidt, for symmetric and quadratic forms). The proofs below are self-contained and use only bordering by one row and column.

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
- In all cases the top stratum gives the full-rank signed count: S_n = F(n) = ε_n 2^{floor(n^2/4)}; for example for n = 2m, S_{2m} = -λ Ψ_{m-1} = ±(-1)^m 2^{m^2}.

*Proof.* Theorem 3 with the invariants just listed, Theorem 2(c) for A_{2r}(n,m) = Ψ_r(m) (also for n odd) and 4^r P_r(2m,m) = Ψ_r(m+1). ∎

Example n = 6 (λ = 8): (S^A_k, S^N_k) for k = 0..6: (1,–), (–,7), (-21,-7), (–,-140), (84,140), (–,448), (-64,-448). n = 5: (1,–), (–,-1), (-5,-15), (–,20), (4,60), (–,-64).
