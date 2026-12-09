# TBE-OP-4673 & TBE-OP-4674: Homotopically Unstable Points in Metric Spaces (Audit)

## 1. Verdict
**`OPEN / BLOCKED`** — Both Lean 4 statements faithfully formalize W. Kuperberg's Houston Problem 26 (1995, p. 372), with no vacuity or formalization bug. We establish their exact logical equivalence in Lean, prove the reverse direction `(B) → (A)` in every metric space, refute Kuperberg's intermediate condition `(A+)` on a non-locally-compact $\ell^2$ space satisfying `(B)`, and isolate the non-compact global homotopy obstruction.

---

## 2. Exact Lean 4 Statements & Audit

In `lean/TopologyByExample/OpenProblems/HoustonAndNadlerContinua.lean` (lines 457–462, 908–922):
```lean
abbrev IsHomotopicallyUnstableAt {X Y : Type} [TopologicalSpace X] [MetricSpace Y]
    (f : X → Y) (a : X) : Prop :=
  Continuous f ∧ ∀ ε : ℝ, 0 < ε →
    ∃ H : X × unitInterval → Y, Continuous H ∧
      (∀ x, H (x, 0) = f x) ∧ (∀ x t, dist (f x) (H (x, t)) < ε) ∧
      ∀ x, H (x, 1) ≠ f a

def KuperbergHomotopicallyUnstableHomotopyCharacterizationMetric : Prop :=
  ∀ (M : Type) [MetricSpace M] (a : M),
    IsHomotopicallyUnstableAt (id : M → M) a ↔
      ∃ H : M × unitInterval → M, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
        ∀ (x : M) (t : unitInterval), 0 < (t : ℝ) → H (x, t) ≠ a

def KuperbergHomotopicallyUnstableRetractionCharacterizationMetric : Prop :=
  ∀ (M : Type) [MetricSpace M] (a : M),
    IsHomotopicallyUnstableAt (id : M → M) a ↔
      ∃ r : M × unitInterval → M, Continuous r ∧ (∀ x : M, r (x, 0) = x) ∧
        ∀ p : M × unitInterval, r p = a ↔ p = (a, 0)
```

1. **Metric independence & locality:** Both sides `(A)` and `(B)` are purely local topological invariants of `(M, a)`, independent of the compatible metric (via multiplying `t` by a continuous cutoff `ψ : M → [0, 1]` with `ψ ≡ 1` on `B(a, ε)` and `ψ ≡ 0` outside `B(a, 2ε)`).
2. **Exact equivalence of TBE-OP-4673 and TBE-OP-4674:** Given `∀ x, r (x, 0) = x`, the condition `∀ p, r p = a ↔ p = (a, 0)` is logically identical to `∀ x t, 0 < (t : ℝ) → r (x, t) ≠ a`.

---

## 3. Mathematical Results & Exact Obstructions

### 3.1. Reverse direction `(B) → (A)` holds in EVERY metric space
*Proof.* Given `H : M × [0, 1] → M` continuous with `H(x, 0) = x` and `H(x, t) ≠ a` for all `t > 0`, fix `ε > 0`. For each `x ∈ M`, continuity at `(x, 0)` gives an open neighborhood `U_x ∋ x` and `δ_x ∈ (0, 1]` such that `d(y, H(y, s)) < ε` on `U_x × [0, δ_x]`. By paracompactness of metric spaces, take a locally finite partition of unity `{ψ_i}` subordinate to `{U_x}` (`supp(ψ_i) ⊂ U_{x_i}`) and set `φ(x) := ∑_i ψ_i(x) δ_{x_i} ∈ (0, 1]`. Then `H_ε(x, t) := H(x, φ(x) t)` satisfies `H_ε(x, 0) = x`, `d(x, H_ε(x, t)) < ε`, and `H_ε(x, 1) = H(x, φ(x)) ≠ a`. $\blacksquare$

### 3.2. Why Kuperberg's 1971 splicing proof breaks without local compactness
Define the strengthened condition **(A+)**: for every `ε > 0`, there is an `ε`-homotopy `H_ε` from `id` with `a ∉ cl(H_ε(M, 1))`.
- Kuperberg's 1971 splicing argument proves `(A+) → (B)` in **every** metric space; local compactness is used solely for `(A) → (A+)`.
- However, **(A+) is strictly stronger than (B)** in general metric spaces. On
  $$M = \bigcup_{n=1}^{\infty} T_n \subset \ell^2, \qquad T_n = \mathrm{conv}\!\left(0, \tfrac{1}{n} e_0, e_n\right), \quad a = 0,$$
  `(A+)` fails (for any `ε ∈ (0, 1/2)` and large `n`, `H_ε([0, e_n], 1)` must cross the attaching edge `(0, (1/n)e_0]`, so `0 ∈ cl(H_ε(M, 1))`), yet `(B)` holds via the continuous homotopy
  $$H(x, t) = \begin{cases} x & u \ge t, \\ \bigl(1 - 2(1 - \tfrac{u}{t})\bigr)x + 2(1 - \tfrac{u}{t})\max(y, \min(t, \tfrac{1}{n})) e_0 & \tfrac{t}{2} \le u \le t, \\ \max\!\bigl(y,\; (1 - \tfrac{2u}{t})t + \tfrac{2u}{t}\min(t, \tfrac{1}{n})\bigr) e_0 & 0 \le u \le \tfrac{t}{2}, \end{cases}$$
  for `x = y e_0 + u e_n ∈ T_n`, `t > 0`, and `H(x, 0) = x`.

### 3.3. Counterexample obstruction
Condition `(A)` already implies every compactly supported consequence of `(B)` (injectivity of `i_*` on all `π_n` and `H_n`, and deformation of `M \ B(a, ε)` into `M \ {a}` inside `M \ {a}` via a map extending to `M` for every `ε > 0`), so any counterexample must exhibit a genuinely non-compact global homotopy obstruction.
