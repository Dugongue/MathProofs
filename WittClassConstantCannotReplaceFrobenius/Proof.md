# Proofs

Conventions. `W(R)` is the ring of **big** Witt vectors of a commutative ring `R`, indexed by all `n ≥ 1`. The ghost map is `gh : W(R) → Rᴺ`, `w ↦ (w_n)_{n≥1}`, a ring homomorphism where the target has coordinatewise operations. For `R = Z` (torsion-free) `gh` is injective, and its image is the set of **Dwork-admissible** sequences

  `D = { (x_n)_{n≥1} ∈ Zᴺ : x_{pᵏm} ≡ x_{pᵏ⁻¹m} (mod pᵏ) for all primes p, k ≥ 1, m ≥ 1 }`.

(Dwork's lemma; standard.) Thus `(W(Z), +, ·) ≅ (D, +, ·)` with coordinatewise ring operations, and we work in `D` throughout. For `a ∈ W(Z)` we write `a_n` for its `n`-th ghost coordinate. We call `a` **computable** if `n ↦ a_n` is a computable function `N → Z`.

`H10(W(Z), a)` denotes the set of finite polynomial systems `P_i(X₁,…,X_r) = 0` (`1 ≤ i ≤ s`) with coefficients in the subring `Z[a] ⊆ W(Z)` that have a solution `X̄ ∈ W(Z)ʳ`.

---

## Theorem A (coordinate-locality)

*Let `t(X₁,…,X_r)` be any term of the ring language with constants drawn from a set `C ⊆ W(Z)`. For `X̄ ∈ Dʳ` and every index `n`, the value `t(X̄)` has `n`-th ghost coordinate*

  `t(X̄)_n = t̄( (X₁)_n, …, (X_r)_n )`,

*where `t̄` is the same term read over `Z` with each constant `c ∈ C` replaced by its scalar `c_n ∈ Z`. In particular `t(X̄)_n` depends only on the index-`n` coordinates `(X₁)_n,…,(X_r)_n` and `(c_n)_{c∈C}`.*

**Proof.** Induction on the term. Variables and constants: `(X_j)_n` and `c_n` are by definition the `n`-th coordinates. Sum and product: the ring operations in `D` are coordinatewise, so `(u+v)_n = u_n + v_n` and `(u·v)_n = u_n · v_n`. Hence the `n`-th coordinate of any term is obtained by evaluating the term over `Z` on the `n`-th coordinates. ∎

**Corollary A′.** A system `P_i(X̄) = 0` (`i ≤ s`) with constants in `Z[a]` holds at `X̄ ∈ Dʳ` **iff** for every index `n`, the integer tuple `X̄[n] := ((X₁)_n,…,(X_r)_n)` satisfies the **fibre system** `P_i(·, a_n) = 0` over `Z`. Thus

  `H10(W(Z), a)` is solvable `⇔` `∃ (X̄) ∈ Dʳ  ∀n  P_i(X̄[n], a_n) = 0  (∀i).`

The only coupling between distinct indices is membership of each `X_j` in `D` (the Dwork congruences).

---

## Theorem B (operators are the index shift)

*On ghost coordinates, Frobenius and Verschiebung act by reindexing:*

  `(F_m w)_n = w_{mn}`,     `(V_m w)_n = m · w_{n/m}` if `m | n`, else `0`.

*Consequently `F_m` reads coordinate `mn` into coordinate `n`, and `V_m` writes coordinate `n/m` (scaled) into coordinate `n`. No ring term in variables and constants induces a non-identity index map: by Theorem A each coordinate of a ring term is a function of the same-index coordinates only.*

**Proof.** The ghost identities for `F_m, V_m` are standard in Witt-vector theory (`gh_n ∘ F_m = gh_{mn}`, and `gh_n ∘ V_m = m·gh_{n/m}` on multiples of `m`, `0` otherwise). The second clause is Theorem A: a ring term's `n`-th coordinate is `t̄` applied to `n`-th coordinates, i.e. the identity index map. ∎

This is the exact dividing line. The companion `Σ¹₁` constructions use `F_2` to realise the successor `k ↦ k+1` along the chain `n = 1,2,4,8,…`: the term `F_2 X` lets one *equate* coordinate `2n` of `X` with coordinate `n` of another term, which is what threads a DPRM computation through the Dwork tower. Theorem B says this threading is impossible without an operator.

---

## Corollary C1 (a named element gives a Dwork-coherent product, no shift)

*For every fixed `a ∈ W(Z)`, `H10(W(Z), a)` is the solvability of a Dwork-coherent product of the integer fibres `(Z, a_n)`: solvable iff one can choose `X̄ ∈ Dʳ` meeting each fibre system `P_i(·, a_n)=0`. No instance of this problem contains the index shift `n ↦ mn`; hence the `Σ¹₁` mechanism of the operator case is unavailable to a named element.*

**Proof.** Immediate from Corollary A′ and Theorem B. The fibre systems are indexed by `n` and the equations at index `n` involve only `X̄[n]` and the scalar `a_n`; the sole inter-index link is Dwork-admissibility of each `X_j`. A term expressing "coordinate `mn` of `X_j`" does not exist (Theorem B), so the successor-along-`1,2,4,8,…` that the operator provides cannot be written. ∎

---

## Corollary C2 (hardness and an arithmetical upper bound)

*(i) `H10(W(Z), a)` is `Σ⁰₁`-hard for every `a` (indeed already undecidable).*

*(ii) Call a system **coordinate-finite** (for the given `a`) if every fibre system `P_i(·, a_n) = 0` has a uniformly bounded finite integer solution set, `|S_n| ≤ B < ∞`. Then for `a` computable, solvability of a coordinate-finite system is arithmetical — decidable within `Π⁰₂` — hence not `Σ¹₁`.*

**Proof.** (i) The diagonal `Δ : Z → D`, `m ↦ (m,m,m,…)`, is a ring embedding (constant sequences are Dwork-admissible and closed under `+,·`). Restricting the variables to `Δ(Z)` (which is positive-existentially cut out, e.g. by `F_2 X = X` in the enriched language, or simply witnessed by the companion `Prop 1`) reduces `H10(Z)` to `H10(W(Z), a)` with `a` any constant from `Z`; `H10(Z)` is `Σ⁰₁`-complete (DPRM). Hence `Σ⁰₁`-hard and undecidable.

(ii) By Corollary A′, a solution is a choice `(X̄[n])_n` with `X̄[n] ∈ S_n` for every `n` and each coordinate-sequence `X_j = ((X_j)_n)_n` Dwork-admissible. Build a tree `T`: a node at level `N` is a tuple `(X̄[1],…,X̄[N])` with `X̄[n] ∈ S_n` for `n ≤ N` and satisfying every Dwork congruence `x_{pᵏm} ≡ x_{pᵏ⁻¹m} (mod pᵏ)` among indices `≤ N`. Children extend by a choice of `X̄[N+1] ∈ S_{N+1}` consistent with the finitely many congruences linking `N+1` to smaller indices. Because `a` is computable and each `S_n` is finite and computable (roots of the fibre system, bounded by `B`), `T` is a recursive, finitely-branching (`≤ Bʳ`-ary) tree. A solution is exactly an infinite path through `T`. By König's lemma a finitely-branching recursive tree has an infinite path iff it is infinite, and "`T` is infinite" is the `Π⁰₂` statement `∀N ∃` node at level `N`; the leftmost path is then `Δ⁰₂`. So solvability is `Π⁰₂`, arithmetical, strictly below `Σ¹₁`. ∎

The `Σ¹₁`-completeness of the operator case does **not** contradict (ii): there the branching is *unbounded* (the operator forces free integers `δ_k` of arbitrary size at each level, i.e. `S_n` effectively infinite and index-shifted), so the tree is infinitely branching and Kleene's `Σ¹₁`-completeness applies. The bound `B` fails precisely because the operator reads across indices.

---

## Theorem D (the Fermat class is a fixed Teichmüller element)

*For the Teichmüller lift `[a] ∈ W(Z)` one has `gh_n([a]) = aⁿ`. Hence for every `m ∈ Z` the Fermat class specialised at `x = m` is*

  `K(m) := [1+m] − [m] − [1] ∈ W(Z)`,     `gh_n(K(m)) = (1+m)ⁿ − mⁿ − 1 = B_n(m)`,

*a fixed element with computable ghost sequence. Therefore Corollaries C1 and C2 apply with `a = K(m)`: naming `K(m)` keeps `H10(W(Z), K(m))` coordinate-local, `Σ⁰₁`-complete, and (on coordinate-finite systems) arithmetical. It cannot reach `Σ¹₁`.*

**Proof.** `gh_n([a]) = aⁿ` is the defining property of Teichmüller elements in the big Witt ring (the multiplicative section `a ↦ [a]` has ghost `aⁿ`). The ghost map is additive, so `gh_n([1+m]−[m]−[1]) = (1+m)ⁿ − mⁿ − 1ⁿ = B_n(m)`, matching the specialisation at `x=m` of the stated ghost components of `K`. The sequence `n ↦ B_n(m)` is manifestly computable. The complexity statements are Corollaries C1–C2 at `a = K(m)`. ∎

**Remark (universal `x`).** Over `W(Z[x])` the same argument runs with the coefficient ring `Z[x]`: `K` is a fixed element, ring operations are coordinatewise on ghosts, and no ring term in variables and the constant `K` reads a shifted index. The conclusion (no `Σ¹₁` via the shift) is unchanged; only the fibres become `(Z[x], B_n(x))`.

---

## Observation E (invariants of `K` are orthogonal to complexity)

Two features of `K` might be hoped to raise complexity; neither can, by Theorem A.

1. **`Θ_p(K) ≠ 0` and the non-decomposable defect `Δ_{q,l}`** are properties of the single element `K` (a cohomology class, resp. a cross-prime coupling of its coordinates). Complexity of `H10` is a property of *index interaction* between variables (Theorem B), so any invariant of one fixed element is complexity-inert: in Corollary A′ the element enters only through its scalars `a_n` in the fibre systems.

2. **The Fibonacci coefficients.** The E-realisation satisfies `E(K)(x) = 1 + x³/(1 − x − x²) = 1 + Σ_{m≥3} F_{m−2} xᵐ`. The generating function is **rational**, so `(F_m)` is a linear recurrence, hence a `k`-automatic / `2`-regular sequence with a finite-state structure and polynomial growth of state. Encoding an ill-founded recursive tree requires a sequence of unbounded descriptive complexity (Kleene); a rational/automatic sequence is far too tame and defines only decidable (eventually periodic, in each residue tower) predicates. So even the "shift-flavoured" Fibonacci data inside `K` cannot drive the `Σ¹₁` construction. ∎

---

## Summary

The complexity of Diophantine problems over `W(Z)` lives on the index shift supplied by `F_m`/`V_m` (Theorems A, B). A named element, being coordinate-local, yields only a Dwork-coherent product of integer fibres (Cor C1), which is `Σ⁰₁`-complete and — for nondegenerate systems — arithmetical (Cor C2). The Fermat class is a fixed Teichmüller combination `[1+m]−[m]−[1]` (Thm D); its distinguishing invariants `Θ_p(K)`, `Δ_{q,l}`, and its Fibonacci E-realisation are all complexity-inert (Obs E). Hence the answer to the motivating question is definitive: **naming the class does not reach `Σ¹₁`; only the operator does.**
