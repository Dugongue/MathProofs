# Two-unknown families with genus ≥ 2 fibres have bounded ambiguity

## 0. Setting

Fix U ∈ Z[x₁, …, x_r, y₁, y₂] and let S_U = {x̄ ∈ N^r : ∃ (y₁, y₂) ∈ Z² with U(x̄, y₁, y₂) = 0}. The fibre over x̄ is the affine plane curve C_x̄ = {U(x̄, ·, ·) = 0}. The input size is n = Σ_i ℓ(x_i).

This note asks how the counting classes of [ParsimoniousDiophantineRepresentationsOfNP](../ParsimoniousDiophantineRepresentationsOfNP/) interact with the geometry of a *fixed-shape* family. For all representations, counting and geometry are independent (that package, Proposition 4). For a fixed shape with two unknowns and fibres of genus ≥ 2, two announced theorems force a bounded witness count.

**Announced statements used** (announced December 2026, full proofs not yet public; this note treats them as proved and names each one). The exact Lean statements were read.

- **UniformMordellCountSharp, `Count`.** For every number field F and every smooth, proper, geometrically integral curve C over F of genus g ≥ 2, #C(F) ≤ ack(11, g + [F:Q] + 5). Over Q this is a constant B(g) = ack(11, g + 6), independent of the curve and of the Mordell–Weil rank.
- **MordellPlaneCurves.** Let G ∈ K[y₁, y₂] (K a number field) have total degree ≤ δ, be irreducible over Q̄, and define a curve of geometric genus ≥ 2. Let η bound the absolute log heights of its coefficients. Then every K-point (y₁, y₂) of G = 0 satisfies max(h(y₁), h(y₂)) ≤ (15δ[K:Q])^{2·10⁹[K:Q]}(1 + η + log|disc K|) + (15δ[K:Q])^{4·10^{16}[K:Q]}.

## 1. The theorem

**Hypothesis (H).** For every x̄ ∈ N^r, U(x̄, y₁, y₂) is irreducible over Q̄ as a polynomial in (y₁, y₂), and the curve it defines has geometric genus ≥ 2.

For r = 1 it is enough to assume this for the generic fibre, i.e. over the algebraic closure of Q(x). Irreducibility and the geometric genus are then constant on a nonempty Zariski-open set of the x-line, which misses only finitely many x. This is generic smoothness applied to a resolution of the total surface (Hartshorne III.10.7). The finitely many exceptional inputs are handled by a table.

Let δ = deg_y U, g_max = (δ − 1)(δ − 2)/2 and c(U) = ack(11, g_max + 6) + g_max.

**Theorem G (PROVED from announced UniformMordellCountSharp and MordellPlaneCurves).** Under (H):

1. For every x̄, the fibre has at most c(U) rational points, hence at most c(U) integral points.
2. There is a constant A = A(U) such that every rational point of every fibre has max(h(y₁), h(y₂)) ≤ A·(1 + n). In particular every integral point has |y_i| ≤ 2^{A'(1+n)}.
3. Hence S_U ∈ UP_{≤c(U)} ⊆ FewP ⊆ SPP ∩ ⊕P, and S_U ∈ DTIME(2^{O(n)}).
4. If S_U is NP-hard under polynomial-time many-one reductions, then NP = UP_{≤c(U)}, so NP ⊆ SPP.

*Proof.*

(1) Fix x̄ and let C° = C_x̄, an affine plane curve of degree d ≤ δ, irreducible over Q̄, of geometric genus g ∈ [2, g_max]. Let C̃ be the normalisation of its projective closure. It is a smooth, proper, geometrically integral curve over Q (geometrically integral because C° is irreducible over Q̄), of genus g. Each nonsingular point of C° has exactly one preimage in C̃, and that preimage is rational when the point is. An irreducible plane curve of degree d has at most (d − 1)(d − 2)/2 ≤ g_max singular points. So #C°(Q) ≤ #C̃(Q) + g_max ≤ ack(11, g + 6) + g_max ≤ c(U). (ack is increasing in its second argument.)

(2) Apply MordellPlaneCurves with K = Q, so [K:Q] = 1 and log|disc| = 0, and with G = U(x̄, ·, ·). Each coefficient of G is an integer polynomial in x̄, so its absolute value is at most H·∏(x_i + 1)^{D}, with H and D depending on U only. Hence η ≤ log H + D·Σ log(x_i + 1) = O(1 + n). The bound is then affine in η with constants depending only on δ. For an integer y ≠ 0, h(y) = log|y|.

(3) The machine guesses (y₁, y₂) with |y_i| ≤ 2^{A'(1+n)} (signs included) and checks U = 0. By (1) it has at most c(U) accepting paths, and by (2) every point is found. The inclusion FewP ⊆ SPP is Köbler–Schöning–Torán (1992), and FewP ⊆ ⊕P is Cai–Hemachandra (1990); both are KNOWN. Exhaustive search over the box gives the time bound.

(4) UP_{≤k} is closed under polynomial-time many-one reductions: compose the reduction with the machine. ∎

## 2. Reading

- **Contrast with genus 0 (KNOWN).** Manders–Adleman (1978) proved that {(α, β, γ) : ∃ y, z ∈ N, αy² + βz = γ} is NP-complete. This is a three-parameter family of rational curves with one place at infinity (a parabola). Fibres of genus 0 therefore allow NP-hardness, while fibres of genus ≥ 2 do not, unless NP has constant ambiguity.
- **Genus 1: OPEN.** No uniform bound on integral points of genus-1 fibres is available. The counts are controlled by Mordell–Weil ranks, which can grow with x̄. We did not decide whether a two-unknown genus-1 family can be NP-hard.
- **More unknowns.** The fibre of an m-unknown family over C is a hypersurface of dimension m − 1. The uniform Bombieri–Lang statement (UniformBombieriLang, `Count`) bounds points only when *every* subvariety is of general type. Families with m ≥ 3 can carry rational or elliptic curves in their fibres, and NP = D needs many unknowns. So Theorem G does not extend to general representations. The geometry-free counting results of ParsimoniousDiophantineRepresentationsOfNP show that no count-based constraint survives over all representations.
- **The hypothesis is about all fibres.** Theorem G constrains fixed-shape families, not sets. A set in UP_{≤c} may or may not have such a representation; whether every set in UP has a two-unknown representation with genus ≥ 2 fibres is OPEN, and it would in particular require two-unknown representations, a question open since Matiyasevich.

## 3. Self-check

- **Rational versus integral.** The bound in (1) counts rational points, which is stronger than needed. The height bound in (2) is stated for points over K, which covers integral points.
- **Uniformity in x̄.** The constants come only from the degree δ (count) and from (δ, H, D) (height). The rank never enters, because the announced count is rank-free.
- **Field.** Everything is over Q. Irreducibility over Q̄ is needed both for geometric integrality of C̃ and for the hypothesis of MordellPlaneCurves.
- **Weakest step.** The dependence on the two announced statements, whose proofs are not public. Among the proved steps, the weakest is the generic-to-all-fibres reduction for r = 1, which uses standard but uncited-in-detail facts about families of curves. For r ≥ 2 we avoid it by assuming (H) for all fibres.
