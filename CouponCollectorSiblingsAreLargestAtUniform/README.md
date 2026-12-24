# Equal probabilities make the coupon collector's leftovers stochastically largest

**Status.** Complete informal proof, AI-assisted, with a brute-force check script ([verify.py](verify.py)). Not formalized in Lean and not refereed. Novelty is stated only relative to the literature searches listed below.

## 1. Setting and statements

There are n ≥ 2 coupon types with probabilities p = (p_1,…,p_n), all p_i > 0, sum 1. Coupons are drawn i.i.d. from p until every type has been seen; this happens after a finite number of draws almost surely. Let N_i be the number of copies of type i drawn up to and including that last draw, and for an integer r ≥ 1 let

    U_r = #{ i : N_i ≤ r }.                                                        (1)

(The type that completes the collection has N_i = 1, so U_r ≥ 1.) U_1 is the number of *singletons*. In the "siblings" (or "brotherhood") version of the problem, where duplicates are handed down a line of siblings, U_r is the number of empty places in the album of collector r+1 at the moment the first album is full. P_p is the law under p; P_u is the law under u = (1/n,…,1/n).

**Theorem 1.** For all n ≥ 2, r ≥ 1, 1 ≤ k ≤ n and all p,

    P_p(U_r ≥ k) ≤ P_u(U_r ≥ k).                                                   (2)

For k = 1 both sides are 1. For 2 ≤ k ≤ n equality holds if and only if p = u. The right-hand side is

    P_u(U_r ≥ k) = k·C(n,k) ∫_0^∞ e^{-s} (s^r/r!) · (1 − e^{-s}E(s))^{n−k} · (e^{-s}(E(s) − 1))^{k−1} ds,   E(s) = Σ_{a=0}^r s^a/a!.   (3)

So U_r(p) ≤_st U_r(u) in the usual stochastic order, and E_p g(U_r) ≤ E_u g(U_r) for every nondecreasing g.

**Theorem 2 (r = 1, the whole history).** Let X_c be the number of types seen exactly once just after the c-th distinct type appears, c = 1,…,n (so X_n = U_1). For every coordinatewise nondecreasing f : Z^n → R,

    E_p f(X_1,…,X_n) ≤ E_u f(X_1,…,X_n).

**What makes this non-obvious.** The usual tool for "equal probabilities are extremal" is Schur-concavity (averaging two probabilities helps). It is false here. With r = 1, n = 3: P(U_1 ≥ 2) = 659/1372 ≈ 0.480 at p = (3,3,1)/7 but 3205/6174 ≈ 0.519 at p = (5,1,1)/7, although (3,3,1)/7 is obtained from (5,1,1)/7 by averaging the first two entries [replace (5,1) by (3,3)]. The uniform value is 11/18 ≈ 0.611. (Non-Schur-concavity of the *mean* was already noted by Doumas and Spektor.)

**Corollary (uses Long's limit law).** Let a_n = (log n)^r/r!. Long proved U_r/a_n → Exp(1) in law when p = u. Hence for each x > 0, sup_p P_p(U_r ≥ x·a_n) = P_u(U_r ≥ x·a_n) → e^{−x}, the supremum being over *all* p on n types.

## 2. Proof of Theorem 1

### 2.1 Poissonization and a race of deaths

Let type i arrive at the points of a Poisson process of rate p_i, independently over i. The sequence of labels is i.i.d. from p, and U_r depends only on that sequence, so we may work with this model. Almost surely all arrival times are distinct. N_i(t) is the number of arrivals of type i in [0,t]. Say type i **dies** at its (r+1)-th arrival, G_i. "Alive at t" means N_i(t) ≤ r; "seen by t" means N_i(t) ≥ 1.

The case k = 1 of (2) is trivial. Fix 2 ≤ k ≤ n and put **q = k − 1**, 1 ≤ q ≤ n − 1.

**Identity.** Let D be the time of the (n−q)-th death; just after D exactly q types are alive. Then

    { U_r ≥ k } = { all q types alive just after D have been seen by D }   a.s.

*Proof.* Let T be the completion time. T is a first arrival and D is an (r+1)-th arrival with r ≥ 1, so T ≠ D. If the q survivors have been seen by D then all types have (dead types have been seen), so T < D, so at most n−q−1 types are dead at T and U_r ≥ q+1 = k. Conversely, if U_r ≥ k, at most n−k = n−q−1 types are dead at T, so T < D and everything is seen by D. ∎

**Notation.** For s ≥ 0:

* E(s) = Σ_{a=0}^r s^a/a!, λ(s) = (s^r/r!)/E(s), κ(s) = sλ(s), Λ(s) = ∫_0^s λ = s − log E(s) (since E′ = E − s^r/r! = E(1−λ));
* ψ(s) = 1 − 1/E(s) = P(N ≥ 1 | N ≤ r) for N ~ Poisson(s).

P(G_i > t) = e^{−p_i t}E(p_i t) = e^{−Λ(p_i t)}, so G_i has hazard rate p_i λ(p_i t) at time t. Λ is continuous, strictly increasing, Λ(0) = 0 and Λ(∞) = ∞.

For a set M of m ≥ q types and t ≥ 0, condition on all of M being alive at t; let D_M be t if m = q, and the time of the (m−q)-th death in M after t if m > q; and let F_M(t) be the conditional probability that all q members of M alive just after D_M have been seen by D_M. The identity says P_p(U_r ≥ k) = F_{[n]}(0). Clearly

    F_M(t) = Π_{i∈M} ψ(p_i t)                                                     if m = q,
    F_M(t) = ∫_t^∞ e^{−(H_M(v) − H_M(t))} Σ_{i∈M} p_i λ(p_i v) F_{M∖i}(v) dv,   H_M(v) = Σ_{i∈M} Λ(p_i v),   if m > q.   (4)

For (4): given that all of M is alive at t, the first death after t occurs at time v and is that of i with density e^{−(H_M(v)−H_M(t))} p_i λ(p_i v); given this, the processes of the other types are independent and conditioned only on being alive at v.

When all rates equal 1 write Φ_m(s) for F_M(s), |M| = m. Since only the products p_i t matter, for p = u we have F_M(t) = Φ_m(t/n), and in particular P_u(U_r ≥ k) = Φ_n(0).

**Plan.** We prove F_M(t) ≤ Φ_m(p̄_M t) with p̄_M the *mean rate of the types in M* (Proposition 4). The proof compares the race with an equal-rate race whose clock is reset to the current mean rate after each death.

### 2.2 Lemma 1 (truncated Poisson facts; r ≥ 1)

(i) λ is strictly increasing on [0,∞), λ(0) = 0, 0 < λ < 1 on (0,∞).
(ii) d(s) := sλ′(s)/λ(s) is positive and strictly decreasing on (0,∞), and κ′(s) = (1+d(s))κ(s)/s.
(iii) κ is strictly convex on [0,∞), κ(0) = 0.
(iv) ψ(0) = 0, ψ is increasing and concave, 0 < ψ′ ≤ 1, ψ′ is decreasing; hence sψ′(s) ≤ ψ(s) and ψ(s)/s is nonincreasing.

*Proof.* (i) 1/λ(s) = Σ_{a=0}^r (r!/a!) s^{a−r} is strictly decreasing, and exceeds its a = r term, 1.

(ii) Let N_s be Poisson(s) conditioned to be ≤ r and μ(s) = E N_s = sE′(s)/E(s). From log λ = r log s − log r! − log E we get d = r − μ = E[r − N_s] > 0. Differentiating μ = Σ a s^a/a! / Σ s^a/a! gives sμ′(s) = Var N_s > 0, so d′ = −Var(N_s)/s < 0. The formula for κ′ is the product rule.

(iii) From κ′ = λ(1+d): κ″ = λ′(1+d) + λd′ = (λ/s)[ d(1+d) − Var N_s ]. Put X = r − N_s, so EX = d, Var X = Var N_s, and the claim κ″ > 0 reads E X² − (EX)² < EX + (EX)², i.e. E[C(X,2)] < (EX)². X has mass function f(x) proportional to s^{−x} r!/(r−x)! on {0,…,r}, with f(x+1)/f(x) = (r−x)/s decreasing, so f is log-concave. Let S(x) = P(X ≥ x). Then S(x+2)S(x) − S(x+1)² = S(x+2)f(x) − S(x+1)f(x+1) = Σ_{i≥0}[ f(x+2+i)f(x) − f(x+1+i)f(x+1) ] ≤ 0, so S(x+1)/S(x) is nonincreasing, and hence S(x+y) ≤ S(x)S(y) for x, y ≥ 0 with x+y ≤ r (and trivially when x+y > r). Counting pairs (x,y) of positive integers with x+y ≤ X gives C(X,2) = Σ_{x,y≥1} 1{X ≥ x+y}, so E C(X,2) = Σ_{x,y≥1} S(x+y) ≤ (Σ_{x≥1} S(x))² = (EX)², strictly because the pair (1,r) contributes S(r+1) = 0 < S(1)S(r).

(iv) ψ′ = E′/E² = (1−λ)/E, a product of positive decreasing functions, equal to 1 at s = 0. The rest follows from concavity and ψ(0) = 0. ∎

Two consequences of (ii), obtained by integrating d log λ/d log σ = d(σ) and d log κ/d log σ = 1 + d(σ), d decreasing: for s > 0,

    λ(σ) ≤ λ(s)(σ/s)^{d(s)}  for σ ≥ s;      κ(σ) ≤ κ(s)(σ/s)^{1+d(s)}  for 0 ≤ σ ≤ s.      (5)

### 2.3 Lemma 2 (the equal-rate race)

For Y ≥ 0 let τ_Y(s) = Λ^{−1}(Λ(s)+Y) and Ψ_Y(s) = ψ(τ_Y(s))^q. Let ξ_1, ξ_2, … be i.i.d. Exp(1), and Y_m = Σ_{i=q+1}^m ξ_i/i (Y_q = 0). For m ≥ q:

    (a) Φ_m(s) = E Ψ_{Y_m}(s);                                                    (6)
    (b) if m > q: Φ_m is continuous on [0,∞), C¹ on (0,∞), with Φ_m′(s) = mλ(s)[Φ_m(s) − Φ_{m−1}(s)];   (7)
    (c) if m > q: Φ_m(s) > Φ_{m−1}(s) for all s ≥ 0. Also 0 ≤ Φ_m ≤ 1.

*Proof.* With equal rates (4) reads Φ_m(s) = ∫_s^∞ mλ(v)e^{−m(Λ(v)−Λ(s))}Φ_{m−1}(v)dv, Φ_q = ψ^q. Substituting x = Λ(v) − Λ(s) gives Φ_m(s) = E Φ_{m−1}(Λ^{−1}(Λ(s)+ξ_m/m)); since Ψ_Y(Λ^{−1}(Λ(s)+x)) = Ψ_{Y+x}(s), (a) follows by induction. (b) Differentiate e^{−mΛ(s)}Φ_m(s) = ∫_s^∞ mλe^{−mΛ}Φ_{m−1}. (c) Ψ_Y(s) is strictly increasing in Y (q ≥ 1), and Y_m > Y_{m−1}. ∎

### 2.4 Lemma 3 (tangent inequality)

Let j ≥ q, s > 0 and −s/j ≤ y ≤ s. Then

    κ(s+jy)·[Φ_j(s) − Φ_j(s−y)] ≥ y·κ(s)·Φ_j′(s).                                  (8)

*Proof.* **Reduction to fixed Y.** Fix Y ≥ 0 and write τ = τ_Y, Ψ = Ψ_Y. From Λ(τ(σ)) = Λ(σ)+Y, τ′(σ) = λ(σ)/λ(τ(σ)), and τ(σ) ≥ σ, so by Lemma 1(i) 0 < τ′ ≤ 1. Hence

    Ψ′(σ) = q ψ(τ(σ))^{q−1} · (ψ′/λ)(τ(σ)) · λ(σ),      0 ≤ Ψ′ ≤ q  (as ψ, ψ′, τ′ ≤ 1).

By dominated convergence Φ_j′(s) = E Ψ′_{Y_j}(s). So it is enough to prove (8) with Φ_j replaced by Ψ_Y, for every Y ≥ 0 when j ≥ q+1, and for Y = 0 only when j = q. Both sides are continuous in y, so we may assume −s/j < y < s, y ≠ 0. Write d = d(s) > 0. Also σ ↦ τ(σ)/σ is nonincreasing, because στ′/τ = κ(σ)/κ(τ(σ)) ≤ 1.

**Case y = −z < 0** (0 < z < s/j; any Y ≥ 0, any j ≥ q). We must show κ(s−jz)[Ψ(s+z) − Ψ(s)] ≤ zκ(s)Ψ′(s). For σ ∈ [s, s+z], κ(s−jz) ≤ κ(s−j(σ−s)), so the left side is at most ∫_s^{s+z} κ(s−j(σ−s))Ψ′(σ)dσ, and it suffices that κ(s−j(σ−s))Ψ′(σ) ≤ κ(s)Ψ′(s). Put σ = s(1+v), 0 ≤ jv ≤ 1. Then

* λ(σ)/λ(s) ≤ (1+v)^d by (5);
* (ψ′/λ)(τ(σ)) ≤ (ψ′/λ)(τ(s)), as ψ′ is decreasing and λ increasing;
* ψ(τ(σ))/ψ(τ(s)) ≤ τ(σ)/τ(s) ≤ σ/s = 1+v, as ψ(x)/x and τ(σ)/σ are nonincreasing;
* κ(s(1−jv)) ≤ κ(s)(1−jv)^{1+d} by (5).

So the ratio of the two sides is at most (1+v)^{d+q−1}(1−jv)^{1+d} = [(1+v)(1−jv)]^d · (1+v)^{q−1}(1−jv). The first factor is ≤ 1 since j ≥ 1. The second is ≤ (1+v)^j(1−jv) ≤ e^{jv}(1−jv) ≤ 1.

**Case y > 0, Y = 0, j = q.** Now Ψ = ψ^q, and log Ψ is concave. Put η = y/s ∈ (0,1) and ℓ = sΨ′(s)/Ψ(s) = q·sψ′(s)/ψ(s) ≤ q = j. Concavity gives Ψ(s−y) ≤ Ψ(s)e^{−ℓη}, and κ(s+jy) ≥ κ(s)(1+jη) because κ(x)/x = λ(x) is increasing. With x = ℓη ≤ jη and 1 − e^{−x} ≥ x/(1+x), the left side of (8) is at least κ(s)Ψ(s)(1+jη)·x/(1+x) ≥ κ(s)Ψ(s)ℓη = yκ(s)Ψ′(s).

**Case y > 0, Y ≥ 0, j ≥ q+1** (so j ≥ 2). Put η = y/s ∈ (0,1) and ℓ = sΨ′(s)/Ψ(s) = q·[τψ′(τ)/ψ(τ)]·[κ(s)/κ(τ)] at τ = τ(s); so ℓ ≤ q ≤ j−1. The logarithmic derivative is Ψ′(σ)/Ψ(σ) = λ(σ)·q(ψ′/(ψλ))(τ(σ)), and ψ′/(ψλ) is decreasing, so for σ ≤ s it is at least λ(σ)·Ψ′(s)/(Ψ(s)λ(s)). Integrating over [s−y, s],

    log Ψ(s) − log Ψ(s−y) ≥ ℓw,   w := (Λ(s) − Λ(s−y))/(sλ(s)) = ∫_0^η λ(s(1−v))/λ(s) dv.

By convexity of κ and Lemma 1(ii), κ(s+jy) ≥ κ(s)(1+(1+d)jη). So the left side of (8) is at least κ(s)(1+(1+d)jη)Ψ(s)(1−e^{−ℓw}) ≥ κ(s)Ψ(s)·ℓ·(1+(1+d)jη)w/(1+ℓw), and we want this to be ≥ κ(s)Ψ(s)ℓη. As ℓ ≤ j−1, it suffices that (1+(1+d)jη)w ≥ η(1+(j−1)w), i.e. w(1+η+djη) ≥ η; as j ≥ 2 it suffices that

    w(1+η+2dη) ≥ η.                                                                (9)

*Lower bound for w.* Convexity of κ gives κ(s(1−v)) ≥ κ(s)(1−(1+d)v), and κ ≥ 0, so with η₀ = 1/(1+d) < 1

    λ(s(1−v))/λ(s) = κ(s(1−v))/((1−v)κ(s)) ≥ max(0, 1 − dv/(1−v)),   which is positive exactly for v < η₀.

*(9) for η ≤ η₀.* Here w ≥ g(η) := η(1−db), b = (1/η)∫_0^η v/(1−v)dv = Σ_{i≥1} η^i/(i+1) ≤ η/(2(1−η)). From η ≤ 1/(1+d) we get dη ≤ 1−η, hence db ≤ 1/2; and d ≤ (1+d)(1−η), hence db ≤ (1+d)η/2. Therefore
(1−db)(1+η+2dη) − 1 = η + 2dη(1−db) − db(1+η) ≥ η + dη − (1+d)η(1+η)/2 ≥ 0.
So g(η)(1+η+2dη) ≥ η.

*(9) for η₀ < η < 1.* Now w ≥ w₀ := g(η₀). The function h(η) = w₀(1+η+2dη) − η is affine; h(η₀) ≥ 0 by the previous step, and h(1) = 2(1+d)w₀ − 1 ≥ 0 because w₀ = ∫_0^{η₀}(1−(1+d)v)/(1−v)dv ≥ ∫_0^{η₀}(1−(1+d)v)dv = 1/(2(1+d)). So h ≥ 0 on [η₀,1]. ∎

### 2.5 Proposition 4 and the end of the proof

**Proposition 4.** For every set M of m ≥ q types and every t ≥ 0, F_M(t) ≤ Φ_m(p̄_M t), where p̄_M = (1/m)Σ_{i∈M}p_i. If m > q and the rates in M are not all equal, the inequality is strict.

*Proof.* Induction on m. For m = q, t > 0: log F_M(t) = Σ log ψ(p_i t) ≤ q log ψ(p̄_M t) as log ψ is concave (t = 0: both sides are 0).

Let m ≥ q+1 (so m ≥ 2), t > 0, u_i = p_i t, s = p̄_M t = (1/m)Σu_i, s_i = (ms−u_i)/(m−1) = p̄_{M∖i}t. The key claim is the **one-step inequality**

    mκ(s)[Φ_m(s) − Φ_{m−1}(s)] ≤ Σ_{i∈M} κ(u_i)[Φ_m(s) − Φ_{m−1}(s_i)],            (10)

strict unless all u_i are equal. Indeed, right side minus left side equals

    [Σ_i κ(u_i) − mκ(s)]·[Φ_m(s) − Φ_{m−1}(s)] + Σ_i κ(u_i)[Φ_{m−1}(s) − Φ_{m−1}(s_i)].

The first product is ≥ 0, and > 0 unless all u_i are equal, by strict convexity of κ and Lemma 2(c). For the second sum use Lemma 3 with j = m−1 ≥ q and y_i = (u_i−s)/j: then s+jy_i = u_i and s−y_i = s_i, and 0 < u_i < ms gives −s/j < y_i < s. So the i-th term is at least y_i κ(s)Φ_j′(s), and Σ y_i = 0.

Put W(t) = Φ_m(p̄_M t). By (7), tW′(t) = sΦ_m′(s) = mκ(s)[Φ_m(s) − Φ_{m−1}(s)], so dividing (10) by t,

    W′(t) ≤ Σ_{i∈M} p_i λ(p_i t)[W(t) − Φ_{m−1}(p̄_{M∖i}t)],

strictly if the rates in M are not all equal. Since H_M′(t) = Σ_i p_iλ(p_i t),

    d/dt( e^{−H_M(t)}W(t) ) ≤ −e^{−H_M(t)} Σ_i p_iλ(p_i t)Φ_{m−1}(p̄_{M∖i}t) ≤ −e^{−H_M(t)} Σ_i p_iλ(p_i t)F_{M∖i}(t),

the last step by the induction hypothesis. W is bounded and continuous on [0,∞) and H_M(t) → ∞, so integrating from t to ∞ and comparing with (4) gives e^{−H_M(t)}W(t) ≥ e^{−H_M(t)}F_M(t), strictly if the rates in M are not all equal. ∎

**Proof of Theorem 1.** For 2 ≤ k ≤ n take M = [n], t = 0 (m = n ≥ k = q+1): P_p(U_r ≥ k) = F_{[n]}(0) ≤ Φ_n(0) = P_u(U_r ≥ k), strictly unless p = u. Formula (3): with unit rates, the (n−q)-th death is at time s, is that of a given type, and leaves a given set of q seen survivors, with density e^{−s}(s^r/r!)·(1−e^{−s}E(s))^{n−1−q}·(e^{−s}(E(s)−1))^q; the number of choices is n·C(n−1,k−1) = k·C(n,k). For k = 1 the integral is that of the density of the largest death time, 1. ∎

*Remark.* Proposition 4 says more than Theorem 1: it compares any race "in progress" with the equal-rate race at the mean rate.

## 3. Proof of Theorem 2

Take r = 1 and ignore draws of types already seen twice. A state is (M,Q): M the types seen at most once, Q ⊂ M those seen exactly once. Given the state, the next relevant draw is i ∈ M with probability p_i/p(M), p(M) = Σ_M p_i. If i ∈ M∖Q (**new**) then Q becomes Q∪{i}; if i ∈ Q (**death**) the state becomes (M∖i, Q∖i). Stop when Q = M.

**Hidden labels.** Let h be the history of the pair (M,|Q|) after some number of relevant draws, ending in (M,x). *Claim:* given h, P(Q = A) = Π_{i∈A}p_i / e_x(M) for each x-subset A of M, e_x(M) being the elementary symmetric polynomial. This is true at the start (x = 0). If it is true for h, then for a new draw P(new, Q′ = A | h) = Σ_{i∈A} Π_{A∖i}p · p_i/(e_x(M)p(M)) = (x+1)Π_A p/(e_x(M)p(M)); and for the death of i, P(i dies, Q′ = A | h) = p_i²Π_A p/(e_x(M)p(M)) for A ⊂ M∖i. Both are proportional to Π_A p.

**Deaths are at least as likely as in the uniform case.** For i, j ∈ M, P(i∈Q|h) − P(j∈Q|h) = P(i∈Q, j∉Q|h) − P(j∈Q, i∉Q|h) = (p_i−p_j)e_{x−1}(M∖{i,j})/e_x(M), so P(i∈Q|h) is nondecreasing in p_i. By Chebyshev's sum inequality

    P(death | h) = Σ_{i∈M} p_i P(i∈Q|h)/p(M) ≥ (1/|M|) Σ_{i∈M} P(i∈Q|h) = x/|M|.   (11)

For p = u this is an equality.

**Comparison.** Let c types have been seen, m = n−c ≥ 1, and X_c = x. With z singletons left before the next new type, the death probability given the history is at least z/(m+z) by (11). So for 1 ≤ y ≤ x, given the history up to the c-th new type,

    P(X_{c+1} ≥ y+1 | history) = 1 − P(at least x−y+1 deaths before the next new type | history) ≤ 1 − Π_{z=y}^{x} z/(m+z) =: K_c(x, [y+1,∞)),

with equality for p = u (and X_{c+1} ≥ 1 always, X_{c+1} ≤ x+1). So, conditionally on the history, X_{c+1} ≤_st K_c(X_c,·), and under u the X_c form a Markov chain with kernels K_c. The kernel K_c(x,·) is stochastically nondecreasing in x, since the product decreases when x grows. Given a nondecreasing f = f_n, define f_c(x_1,…,x_c) = ∫f_{c+1}(x_1,…,x_c,x′)K_c(x_c,dx′). By induction downward each f_c is nondecreasing, and E_p f_{c+1}(X_1,…,X_{c+1}) ≤ E_p f_c(X_1,…,X_c). Hence E_p f(X) ≤ f_1(1) = E_u f(X). ∎

In particular the number of singletons at the moment when any fixed number c of different types has been collected is also stochastically largest for equal probabilities. For r = 1, c = n this gives a second, independent proof of (2).

*Why Theorem 1 is not proved this way for r ≥ 2.* The step-by-step comparison needs "a death now is worse than any other draw". For r ≥ 2 that fails. Take r = 2, equal rates, three unseen types, one type seen once and one seen twice. Killing the second leaves on average 1/48 more types alive at completion than advancing the first. (With T the time to see three unseen types at unit rate, the survivors among the two old types have mean E[(1+T)e^{−T}] = 25/48 after the first choice and 2E[e^{−T}] = 1/2 after the second.)

## 4. Worked example (n = 3)

r = 1. Uniform law: P_u(U_1 ≥ 2) = 11/18, P_u(U_1 ≥ 3) = 2/9, mean 11/6 = H_3.

| p | P(U_1≥2) | P(U_1≥3) = 6p_1p_2p_3 | P(U_2≥2) | P(U_2≥3) |
|---|---|---|---|---|
| (1,1,1)/3 | 11/18 = 0.6111 | 2/9 = 0.2222 | 91/108 = 0.8426 | 14/27 = 0.5185 |
| (1,2,3)/6 | 313/600 = 0.5217 | 1/6 = 0.1667 | 7901/10800 = 0.7316 | 83/216 = 0.3843 |
| (5,1,1)/7 | 3205/6174 = 0.5191 | 30/343 = 0.0875 | 153085/201684 = 0.7590 | 3270/16807 = 0.1946 |
| (3,3,1)/7 | 659/1372 = 0.4803 | 54/343 = 0.1574 | 90393/134456 = 0.6723 | 6102/16807 = 0.3631 |

For k = 3 the case r = 1 is the AM–GM inequality. For k = 2 the last two rows show that averaging two probabilities can lower the tail.

## 5. What was checked by computer (`verify.py`, one to three minutes depending on load, no failures)

Exact rational arithmetic unless marked [float].

* **A.** Inequality (2) with strictness/equality, from the Markov chain on count vectors (nothing from the proof): all integer weight vectors with entries ≤ 8 (n = 2, r ≤ 4), ≤ 6 (n = 3, r ≤ 3), in {1,2,5} (n = 4, r ≤ 2); extreme vectors such as (1,1,1,1000) for n = 4; five vectors for n = 5, r = 1.
* **B.** The death-time identity on 6000 random draw sequences, n ≤ 6, r ≤ 4, every k.
* **C.** Lemma 1 at 60 random rational points for each r ≤ 8.
* **D.** (7) and (8) for Φ_j computed by brute force, r ≤ 3, k ≤ 5, j ≤ 7; (8) for fixed Y, r ≤ 6, j ≤ 8 [float]; the last step (9) [float].
* **E.** The one-step inequality (10) and Proposition 4 at random rational points, with strictness: (10) for r = 1, m ≤ 5; r = 2, m ≤ 4; r = 3, m ≤ 3; Proposition 4 for m ≤ 4.
* **F.** Theorem 2: the hidden-label law and (11) for every history, six vectors p with n = 4, 5; the full multivariate order over *all* upper sets of paths for n = 3, 4 (four p each).
* **G.** (2) for n = 5, 6, 7 and for n = r = 4, random p [float]; formula (3) by quadrature [float].
* **H.** Evidence only, for the open questions below [float].

## 6. Related work

* C. D. Long, *Radial Transform Extremality for the Siblings of the Coupon Collector*, [arXiv:2606.31391](https://arxiv.org/abs/2606.31391) (v1, 30 June 2026). Closest result. Proves, along rays from u, monotonicity of the generating function E z^{U} (both z > 1 and 0 < z < 1) and of all binomial moments. Remark 1.2 says ordinary stochastic order is not claimed; Remark 5.6 lists the *radial* stochastic order, U_j(u+θ₂(p−u)) ≤_st U_j(u+θ₁(p−u)) for 0 ≤ θ₁ < θ₂ ≤ 1, as an open problem. **Theorem 1 settles the case θ₁ = 0 (comparison with uniform), for every p and every sibling. It does not settle θ₁ > 0.** At the uniform endpoint Theorem 1 implies the transform and moment inequalities; Long's radial statements are not implied by it.
* A. V. Doumas, S. Spektor, *Equal probabilities maximize the expected deficit in the siblings of the coupon collector*, [arXiv:2606.21591](https://arxiv.org/abs/2606.21591), and C. D. Long, *Extremality and Limit Laws for the Siblings of the Coupon Collector*, [arXiv:2606.29635](https://arxiv.org/abs/2606.29635). Both prove that E U is maximal at u (radially); the first also shows the mean is not Schur-concave; the second gives the Exp(1) limit used in the corollary.
* A. V. Doumas, V. G. Papanicolaou, *The siblings of the coupon collector*, [arXiv:1412.4346](https://arxiv.org/abs/1412.4346): asymptotics of E U for unequal probabilities; source of the conjecture about the mean.
* A. N. Myers, H. S. Wilf, *Some new aspects of the coupon collector's problem*, [arXiv:math/0304229](https://arxiv.org/abs/math/0304229): singletons for equal probabilities, mean H_n.
* E. Anceaume, Y. Busnel, E. Schulte-Geers, B. Sericola, *Optimization results for a generalized coupon collector problem*, [arXiv:1504.03878](https://arxiv.org/abs/1504.03878): a stochastic-order result for the completion *time*, a different quantity.
* Lemma 1(iii) is the convexity of overflow traffic in the Erlang loss system (λ is the Erlang B formula with r servers and offered load s); concavity of the carried load follows from A. Harel, *Convexity properties of the Erlang loss formula*, [Oper. Res. 38 (1990)](https://pubsonline.informs.org/doi/fpi/10.1287/opre.38.3.499). A short proof is included for completeness.

Searches made (web search and arXiv pages, December 2026): siblings of the coupon collector with uniform/maximized/conjecture; singletons at completion with unequal probabilities and harmonic number; siblings with "stochastic order", "stochastically dominated", "stochastically largest", "usual stochastic order"; Long follow-up on ordinary/increasing-convex order; balls into bins stopped when all bins are occupied with unequal probabilities; race of gamma variables compared at the mean rate; "deficit" and distributional domination. No proof of (2) for U_r or of Theorem 2 turned up. That is a statement about these searches, not a guarantee of novelty.

## 7. Open questions

1. **Radial order (Long's full question).** Is θ ↦ P_{u+θ(p−u)}(U_r ≥ k) nonincreasing? Equivalently (the law depends only on the ratios of the rates), does adding the same constant to every rate increase U_r stochastically? No counterexample in random tests for (n,r) = (3,1), (4,1), (5,1), (3,2), (4,2), (5,2), (3,4) (1,500 to 20,000 pairs each, extended-precision floats, exploratory code not included). The induction of Section 2 does not extend directly: the sign condition its differentiated form needs fails at intermediate steps.
2. **Partial collections for r ≥ 2.** Stop when c < n types have been seen. Is #{i : 1 ≤ N_i ≤ r} still stochastically largest at u? Theorem 2 proves it for r = 1. Random tests with n ≤ 5, r ≤ 5 (13 pairs (n,r), 3,000 vectors p each, exploratory code not included) found no counterexample.
3. **Process version for r ≥ 2**, or joint order of (U_1, U_2, …) under p and u.
