# Proof: shift compactness is not a classification dividing line

## 0. Conventions

A structure A in a finite language of rings with named constants gives the structure (A^ℕ, σ) of sequences:
- operations act coordinatewise;
- constants are diagonal;
- σ is the left shift.

A system Φ over (A^ℕ, σ) has a window form φ(x̄_0, …, x̄_r) (2612.00734, Lemma "window form"). Its finite stage χ_{Φ,K} is the conjunction ⋀_{k ≤ K} φ(x̄_k, …, x̄_{k+r}).

For a complete theory T, Stage(T) is the set of Φ such that every χ_{Φ,K} is consistent with T. Since χ_{Φ,K} is an existential sentence over ∅, this does not depend on the model. HT(M^ℕ, σ) ⊆ Stage(Th M), and M has **CAP** if equality holds.

## 1. Theorem 1

This is in 2612.00734:
- HT(ℝ^ℕ, σ) is Σ¹₁-complete (Theorem seqR).
- For an ℵ₁-saturated R* ≡ ℝ, the cap theorem (case (b)) gives HT(R*^ℕ, σ) = Stage(RCF) ∈ Π⁰₁.

Any property Q of complete theories takes the same value on ℝ and R*, while the level differs. So no Q is equivalent to the level, and the stable / NIP / IP conjecture fails in particular. ∎

## 2. Theorem 2: F₂^ℕ

Let B = F₂^ℕ with coordinatewise ring operations.

**Compact.** B carries the product topology, which is compact Hausdorff, and the ring operations are continuous. So CAP holds by the cap theorem (case (a)), since HT(B) = HT(F₂) is decidable. Indeed, the diagonal F₂ → B and the projections B → F₂ are ring homomorphisms, so they transport solutions in both directions.

**IP.** In the ring language, B is a Boolean algebra (x ∧ y = xy, ¬x = 1 + x). The formula φ(x; y) := "xy ≠ 0" has the independence property. Take a_i = e_i, the i-th idempotent. For S ⊆ {1, …, n}, take b_S = Σ_{i ∈ S} e_i. Then a_i b_S ≠ 0 ⇔ i ∈ S. So Th(B) is not NIP, hence unstable.

**Decidable level.** An element X of B^ℕ is a function (k, j) ↦ X(k)(j) ∈ F₂. The ring operations act pointwise in (k, j), constants are constant, and (σX)(k)(j) = X(k+1)(j). So a system Φ holds for X iff, for every j, the slice X_j = (X(k)(j))_k solves Φ over (F₂^ℕ, σ).

Hence Φ is solvable over (B^ℕ, σ) iff it is solvable over (F₂^ℕ, σ):
- given one solution over (F₂^ℕ, σ), use it in every slice;
- given a solution over (B^ℕ, σ), take any slice.

The latter problem is decidable by 2612.00734 Prop. finite. ∎

The other rows of the table are quoted from 2612.00734, together with the standard facts:
- finite structures are stable;
- ACF is ω-stable;
- Th(ℤ_p) is NIP, being interpretable in the NIP field ℚ_p, and unstable, since the valuation divisibility preorder has infinite chains;
- RCF is o-minimal.

## 3. Theorem 3: finite-rank value groups

Let R be real closed. Let O = {x : |x| ≤ n for some n} be its natural valuation ring and v: R^× → Γ_R the associated valuation. Infinite elements x have v(x) < 0. Two negative values γ and δ lie in different archimedean classes when |δ| ≥ n|γ| for every n.

The rank of Γ_R is the number of nontrivial convex subgroups. When finite, it equals the number of archimedean classes of nonzero elements.

**The system Φ_r** (r ≥ 0). Write "a ≥ b" for "∃w: a − b = w²", which is valid in every real closed field. The unknown sequences are c, u_1, …, u_{r+1}, z_1, …, z_r and the square witnesses. The equations are:
- σc = c + 1 and c ≥ 0;
- σu_i = u_i for all i;
- u_1 ≥ c;
- for 1 ≤ i ≤ r: σz_i = z_i·u_i, z_i ≥ 1 and u_{i+1} ≥ z_i.

(For r = 0 this is c ≥ 0, σc = c + 1, u_1 ≥ c, which is the real-gap system of 2612.00734 up to notation.)

**Stages are solvable in ℚ, hence consistent with RCF.** For the stage K, the indices are 0, …, K+1. Put:
- c_k = k;
- u_1 = K + 2;
- z_{1,k} = u_1^k and u_2 = u_1^{K+2};
- inductively z_{i,k} = u_i^k and u_{i+1} = u_i^{K+2}.

All the inequalities hold for k ≤ K + 1, with square witnesses in ℝ_alg ⊆ R. So Φ_r ∈ Stage(RCF).

**No solution in R^ℕ when rank Γ_R ≤ r.** Suppose a solution exists.
1. The u_i are constants. Since c_k = c_0 + k ≥ 0 gives c_0 ≥ 0, we get u_1 ≥ k for all k, so u_1 is infinite and v(u_1) < 0.
2. z_{1,0} ≥ 1 and z_{1,k} = z_{1,0}·u_1^k ≥ u_1^k (using u_1 > 1). Hence u_2 ≥ u_1^k for all k. Then v(u_2) ≤ k·v(u_1) for all k, so |v(u_2)| ≥ k|v(u_1)| for all k, and v(u_2) lies in a strictly larger archimedean class than v(u_1).
3. Inductively, v(u_1), …, v(u_{r+1}) lie in r + 1 distinct archimedean classes of negative elements of Γ_R. So rank Γ_R ≥ r + 1, a contradiction.

So if rank Γ_R = r < ∞, then Φ_r ∈ Stage(RCF) ∖ HT(R^ℕ, σ), and R fails CAP. ∎

**Corollaries.**
- ℝ and ℝ_alg have Γ = 0.
- The real closure of ℚ(t), with t > ℚ, has Γ ≅ ℚ of rank 1, and so does the Hahn field ℝ((t^ℚ)).
- If tr.deg(R/ℚ) = d < ∞, then rank Γ_R ≤ rational rank Γ_R ≤ d by Abhyankar's inequality. The residue field is algebraic over ℚ, and the rational rank is bounded by the transcendence degree.

So every such R fails CAP.

## 4. Theorem 4: a countable CAP model

Let R* be an ℵ₁-saturated real closed field. For each of the countably many Φ ∈ Stage(RCF), choose a solution X^Φ ∈ (R*^ℕ)^{m_Φ}; one exists by the cap theorem. The set of all entries of all X^Φ, including square witnesses, is countable.

By downward Löwenheim–Skolem there is a countable R ≺ R* containing all of them. Then:
- every Φ ∈ Stage(RCF) has its chosen solution in R^ℕ (the equations are coordinatewise, so they hold in R);
- every Φ ∉ Stage(RCF) has no solution even in R*, hence none in R.

So HT(R^ℕ, σ) = Stage(RCF). By Theorem 3, Γ_R has infinite rank. ∎

## 5. Remark on the converse of Theorem 3

Infinite rank of Γ_R is necessary for CAP, and it is unlikely to be sufficient. Stage(RCF) can encode cuts, through real-register simulations, beyond the value-group skeleton, and a field with infinite-rank value group but a small residue field might omit them. This is left open.
