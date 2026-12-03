# Coboundary repair with a prescribed boundary

This crosses the abelian cochain stage of the [fixed-target extension project](https://github.com/Dugongue/MathProofs/tree/c567291d6350135b5868309f0d02d0060c9da2df/UniformTargetCompilerCP2) with the bounded-degree coboundary-expander theorem in [OpenAI's comparator](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean).

**Theorem.** Let \(X\) be a pure \(d\)-dimensional finite simplicial complex with each vertex in at most \(\Delta\) top faces. Use \(\mathbb F_2\) cochains and the ambient weighted support norm. Let \(1\le k<d\) and suppose \(X\) has degree-\(k\) coboundary expansion constant \(\varepsilon>0\). Let \(A\) be a union of vertex-disjoint full simplices of \(X\). For every prescribed cocycle \(b\in Z^k(A)\) and every \(k\)-cochain \(f\) with \(f|_A=b\), there is a cocycle \(y\in Z^k(X)\) with \(y|_A=b\) such that
\[
 \|y-f\|_k\ \le\ \frac{\Delta(d+1-k)-1}{\varepsilon}\|\delta f\|_{k+1}.
\]
Thus the same family of local parity checks tests distance to an affine space of global extensions, with a uniform constant even when a positive fraction of top simplices carry prescribed values.

**Proof.** Coboundary expansion provides \(z\in B^k(X)\) with \(\|z-f\|_k\le\varepsilon^{-1}\|\delta f\|_{k+1}\). Write \(e=z-f\). Its restriction to \(A\) is a cocycle. On each simplex of \(A\) choose an apex \(p\). For a \((k-1)\)-face \(\tau\), put \(u(\tau)=0\) if \(p\in\tau\) and \(u(\tau)=e(\tau\cup\{p\})\) otherwise. On a \(k\)-face containing \(p\), only its opposite facet contributes to \(\delta u\). On a \(k\)-face missing \(p\), the equality \(\delta u=e|_A\) follows from the cocycle equation on the cone over that face. These formulas apply also to components of dimension less than \(k\). Every nonzero entry of \(u\) comes from a distinct nonzero \(k\)-face of \(e|_A\). Extend \(u\) by zero to \(X\).

Write \(B=\Delta(d+1-k)\). Use the common degree-\(k\) weight denominator \(\binom{d+1}{k+1}|X_d|\). The sum of the weight numerators of all \(k\)-faces containing a fixed \((k-1)\)-face \(\tau\) counts pairs \((\sigma,T)\) with \(\tau\subset\sigma\subset T\), \(\dim \sigma=k\), and \(T\) a top face. Each top face containing \(\tau\) contributes \(d+1-k\) pairs, so the sum is at most \(B\). For each nonzero entry \(u(\tau)\), the charged face \(\sigma_0=\tau\cup\{p\}\) lies in \(A\) and has weight numerator \(a\ge1\). Only \(k\)-faces outside \(A\) can contribute to the residual. Their total numerator over cofaces of \(\tau\) is at most \(B-a\le (B-1)a\). The charged faces are distinct. Consequently the outside norm of \(\delta u\) is at most \((B-1)\|e|_A\|_k\), using the ambient weights on the restriction.

Set \(y=z-\delta u\). It has the prescribed restriction and zero coboundary. Since \(y-f\) vanishes on \(A\),
\[
 \|y-f\|_k\le\|e|_{X\setminus A}\|_k+(B-1)\|e|_A\|_k\le (B-1)\|e\|_k.
\]
Here the outside restriction in the norm means the entries on the \(k\)-faces outside \(A\), and \(B\ge2\) because \(k<d\). This proves the bound.

**Families and relative cohomology.** In the theorem of OpenAI, for every fixed \(d\ge3\), the number of vertices grows with one uniform \(\Delta\) and a common positive lower bound for \(\varepsilon\). A top face intersects at most \((d+1)(\Delta-1)\) other top faces. Greedy packing therefore gives at least \(|X_d|/[1+(d+1)(\Delta-1)]\) disjoint top faces to mark. For \(2\le k<d\) the result is also a genuine relative coboundary expansion bound, with ambient weights: \(H^{k-1}(A)=0\) and \(H^k(X)=0\) imply \(H^k(X,A)=0\) by the relative cohomology sequence. At \(k=1\) with \(m\) nonempty marked components, \(H^1(X,A)\cong\mathbb F_2^{m-1}\), since \(X\) is connected and \(H^1(X)=0\). In degree one the conclusion concerns distance to the affine set of extensions, and for zero boundary values it concerns distance to relative cocycles.

For this top-face marking the constant can be improved to
\[
 \varepsilon^{-1}\max\!\left\{1,\;(\Delta-1)(d+1-k)\frac{k+1}{d+1}\right\}.
\]
Every \(\tau\) in the support of the primitive belongs to its marked top simplex. All \(d+1-k\) cofaces contributed by that top simplex are internal, so its total outside weight numerator is at most \((\Delta-1)(d+1-k)\). The primitive has one nonzero entry for each nonzero \(k\)-face of the boundary error containing the apex. A uniformly chosen apex of its marked simplex belongs to a given such face with probability \((k+1)/(d+1)\). Choose an apex on each simplex attaining the average bound or better. The weighted error on the marked faces is at least their unweighted support divided by the common denominator. Substituting in the outside norm estimate yields the displayed constant.

Lean checks the general additive repair step. The sharper constant from counting outside cofaces, the cone construction, the family specialization and the cohomology calculation have written proofs. The theorem concerns the abelian obstruction stage of extension.

## Lean component

The declarations below passed an independent Lean 4.33.0 kernel and transitive axiom check. The check covers the additive cochain repair theorem.

- Mathproof.RelativeCochainRepair.exists_repair

```lean
import Mathlib.Tactic

/-!
# Repair of an approximate cocycle with a fixed restriction

The ambient repair moves to a cocycle. A correction from the previous
cochain degree restores the prescribed restriction without creating syndrome.
-/

namespace Mathproof.RelativeCochainRepair

variable {A B C D E : Type*}
variable [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
variable [AddCommGroup D] [AddCommGroup E]

theorem exists_repair
    (d₀ : A →+ B) (d₁ : B →+ C) (r : B →+ D) (δ : D →+ E)
    (w : B → ℝ) (v : C → ℝ) (K L : ℝ)
    (complex : ∀ a, d₁ (d₀ a) = 0)
    (restricts_closed : ∀ z, d₁ z = 0 → δ (r z) = 0)
    (triangle : ∀ x y, w (x + y) ≤ w x + w y)
    (neg : ∀ x, w (-x) = w x)
    (ambient : ∀ f, ∃ z, d₁ z = 0 ∧ w (z - f) ≤ K * v (d₁ f))
    (boundary : ∀ e, δ (r e) = 0 →
      ∃ a, r (d₀ a) = r e ∧ w (d₀ a) ≤ L * w e)
    (hL : 0 ≤ L)
    (f : B) (hf : δ (r f) = 0) :
    ∃ y, d₁ y = 0 ∧ r y = r f ∧ w (y - f) ≤ (1 + L) * K * v (d₁ f) := by
  obtain ⟨z, hz, hdist⟩ := ambient f
  have he : δ (r (z - f)) = 0 := by
    simp [restricts_closed z hz, hf]
  obtain ⟨a, ha, hcost⟩ := boundary (z - f) he
  refine ⟨z - d₀ a, ?_, ?_, ?_⟩
  · simp [hz, complex a]
  · rw [map_sub, ha, map_sub]
    abel
  · have hrew : z - d₀ a - f = (z - f) + -(d₀ a) := by abel
    rw [hrew]
    calc
      w ((z - f) + -(d₀ a)) ≤ w (z - f) + w (-(d₀ a)) := triangle _ _
      _ ≤ (1 + L) * w (z - f) := by rw [neg]; linarith
      _ ≤ (1 + L) * (K * v (d₁ f)) :=
        mul_le_mul_of_nonneg_left hdist (by linarith)
      _ = (1 + L) * K * v (d₁ f) := (mul_assoc _ _ _).symm

end Mathproof.RelativeCochainRepair

#print axioms Mathproof.RelativeCochainRepair.exists_repair
```
