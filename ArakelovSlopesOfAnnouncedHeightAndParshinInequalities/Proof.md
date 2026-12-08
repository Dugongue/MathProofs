# Proofs

Sources (announced by L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public):

- HeightConjecture.lean. `StableHeightWith C`: for every n and every abelian variety A/K of dimension g with good reduction outside S,

      h_st(A) ≤ (g/2 + 1/(n+1)) · (Σ_{w∈S} log Nw + log|D_K|)/[K:Q] + ack(28, g + n + [K:Q] + 5).

  Here h_st is `stableHeight` of a regular top-form model. `SlopeSharp`: for every K, g ≥ 1, a < g/2 and C there is A/K of dimension g, with a good-reduction set S, such that h_st(A) > a·(Σ_S log Nw + log|D_K|)/[K:Q] + C. `AllVarietiesOccurInFamilies`: the regular models are exactly the scalar multiples of one invariant top form.
- BogomolovMiyaokaYau.lean, `ComputableBounds` (Parshin's arithmetic BMY). For a stable model of a genus-g ≥ 2 curve, with κ = ω² and δ = Σ (thickness of nodes)·log Nl, both per [E:Q] after base change:

      κ ≤ (2g − 2 + ε)Δ + (1 + ε)Σ_l min(2g − 2, 3ν_l) log Nl + A,
      δ ≤ (4g + 2 + ε)(Δ + Σ_{bad l} log Nl) + A,

  with Δ = log|D_F| and A computable from (g, [F:Q], ε).

*Reading of `stableHeight`.* DegreeBelow measures the covolume of the Néron (or semiabelian) lattice of top forms against the L²-norm ∫|ω|² at the complex places. Scaling ω cancels by the product formula. So `stableHeight` = h_st(A) + c(g), with c(g) a normalisation constant (powers of 2 and π) depending only on g. Every statement below absorbs such constants into C.

## 1. Theorem 1 (SlopeSharp holds unconditionally)

**Theorem 1.** The clause `SlopeSharp` of HeightConjecture is a theorem.

*Proof.* Let c_k = 3^(2^k), b_k = c_k − 1, a = 1. For k ≥ 1, 2^(k+2) | b_k (induction on 3^(2^(k+1)) − 1 = (3^(2^k) − 1)(3^(2^k) + 1)), so

    rad(a b_k c_k) ≤ 3·b_k/2^(k+1) < c_k.

Let E_k: y² = x(x − 1)(x + b_k), the Frey curve. Its bad primes divide 2·b_k·c_k, so log N_{S_k} ≤ log 2 + log rad(b_k c_k) < log c_k + log 2.

Write j = 2^8(a² + ab + b²)³/(abc)². Since a, b, c are pairwise coprime, gcd(a² + ab + b², abc) = 1, so the reduced numerator is ≥ (a² + ab + b²)³/2^8 ≥ (3/4)³b_k^6/2^8. Hence h(j) ≥ 6 log c_k − O(1). Silverman's comparison (*Heights and elliptic curves*, Prop. 2.1) gives |h_st(E) − h(j)/12| ≤ (1/2)log(1 + h(j)) + O(1). Therefore

    h_st(E_k) ≥ (1/2) log c_k − O(log log c_k).

Now fix K, g, a < g/2 and C. Put A_k = (E_k ×_Q K)^g. The stable height is invariant under base change and additive under products, so h_st(A_k) = g·h_st(E_k) (up to c(g)). A_k has good reduction outside the set S'_k of places above S_k, and

    Σ_{w∈S'_k} log Nw ≤ [K:Q]·log N_{S_k}.

So the right-hand side of SlopeSharp is ≤ max(a, 0)·(log c_k + log 2 + log|D_K|/[K:Q]) + C. Since g/2 − max(a, 0) > 0, the difference g·h_st(E_k) − (right-hand side) ≥ (g/2 − max(a,0))·log c_k − O(log log c_k) − O_K(1) tends to ∞. ∎

So the announced slope g/2 is exactly the threshold: it cannot be lowered, and products of Frey curves already reach it. (Masser's elliptic curves with |Δ| ≥ N^6·exp(c√(log N)/log log N) give the same conclusion for g = 1.)

## 2. Proposition 2 (the three slopes satisfy Noether's identity, and the function-field analogues are theorems)

Function-field analogues. Let f: X → B be a non-isotrivial semistable fibration of genus-g curves over a curve of genus b, with s singular fibres, and put L = 2b − 2 + s. Then:

- (Arakelov inequality; Faltings, Viehweg–Zuo) deg f_*ω ≤ (g/2)·L, with equality characterising Shimura curves (Viehweg–Zuo, Möller).
- (Noether) 12 deg f_*ω = K²_{X/B} + δ.
- (Slope inequality; Xiao, Cornalba–Harris) K² ≥ (4(g − 1)/g)·deg f_*ω.

Hence δ = 12 deg f_*ω − K² ≤ (12 − 4(g − 1)/g)·(g/2)·L = (4g + 2)·L. Together with the canonical class inequality K² ≤ (2g − 2)·L (Tan; Liu), **every announced slope (g/2 for heights, 2g − 2 for ω², 4g + 2 for δ) is the exact number-field transcription of a function-field theorem**, and the slopes satisfy

    12 · (g/2) = 6g = (2g − 2) + (4g + 2),

the slope form of Noether's formula. Arithmetically, the Faltings–Moret-Bailly Noether formula reads

    12 h_F(J_C) = ω² + δ_fin + Σ_σ δ_Fal(C_σ) − 4g[K:Q] log 2π.

So BMY's two bounds imply HeightConjecture's slope g/2 for Jacobians, except for the archimedean Faltings delta term. That term is bounded below (Wilms: δ_Fal > −2g log 2π^4) but not above in terms of the conductor. **This is the only gap between the two announcements in the Jacobian case.** We neither close nor exploit it.

## 3. Proposition 3 (isogenies, polylogarithmic in the conductor)

**Prop 3.** Assume StableHeightWith. If A, A' are isogenous abelian varieties of dimension g over K with good reduction outside S, there is an isogeny A → A' of degree at most

    κ = ((14g)^(64g²)·[K:Q]·max(H, log[K:Q], 1)²)^(2^10 g³),   H = (g/2 + 1)(log N_S + log|D_K|)/[K:Q] + ack(28, g + [K:Q] + 5).

So κ is polylogarithmic in N_S. The isogeny class of A contains at most κ^(2g+1) K-isomorphism classes.

*Proof.* Gaudron–Rémond's isogeny theorem bounds the minimal degree by the displayed function of the stable Faltings height, which StableHeightWith (n = 1) bounds by H. Each member of the class is A/G for a finite subgroup G of order ≤ κ. A has at most n^(2g) subgroups of order n, which gives the count. ∎

Unconditionally the Faltings height is not bounded by any function of N_S that is polynomial in log N_S: that is Frey's conjecture. So both bounds are new as stated, though they are formal consequences of the height bound (KNOWN-IMPLICATION in shape).

## 4. Remarks (KNOWN-IMPLICATION)

- HeightConjecture at g = 1 applied to Frey curves gives abc over K with exponent 1 + O(1/n) on the radical and on the root discriminant (Frey). This is consistent with Masser's theorem that exponent exactly 1 on the root discriminant fails, because the announced exponent is 1 + 2/(n + 1) > 1.
- HeightConjecture + the Kodaira–Parshin construction ⇒ effective Mordell; HeightConjecture + theta-height comparison (Pazuki) ⇒ effective Shafarevich for abelian varieties. Both are classical routes.

## 5. Self-check

- *Weakest step.* The identification of the Lean `stableHeight` with the stable Faltings height up to a constant depending only on g, and its additivity on products. Both are standard for the Faltings height; only an additive constant could differ, and it is absorbed.
- *Quantifier check for SlopeSharp.* S is existential in the Lean clause, and we take the true bad set. a may be negative, which is handled by max(a, 0).
- *Not claimed.* The arithmetic sharpness of the BMY slopes 2g − 2 and 4g + 2 for g ≥ 2 (OPEN). The function-field analogue of 4g + 2 is attained only when Arakelov and slope equality hold together.
