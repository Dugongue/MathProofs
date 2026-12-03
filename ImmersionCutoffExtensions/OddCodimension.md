# Odd codimension: the Samelson square ⟨τ_c, τ_c⟩ and complexity

For odd c, immersibility is decidable in every dimension (Manin–Weinberger, Thm 3.1). The remaining question is its complexity. An earlier heuristic predicted NP-completeness from m = 2c+2 whenever a certain quadratic coefficient ω is nonzero. This file:
- identifies ω with a Samelson product;
- computes that product for c ≤ 15;
- shows that the sphere-and-slice construction carries no hardness unless c ≡ 1 (mod 8).

## Notation
- τ_c = ∂ι_c ∈ π_{c−1}SO(c) is the clutching class of TS^c, where ∂ comes from SO(c) → SO(c+1) → S^c.
- χ: S^c → BSO(c) classifies TS^c.
- V = SO/SO(c). For odd c, π_c V = Z/2.

## 1. Reformulation (proved)

Since χ is the fibre inclusion, [χ, χ] = χ∘[ι_c, ι_c]. Hence

**⟨τ_c, τ_c⟩ = ±∂[ι_c, ι_c]**, with ∂: π_{2c−1}S^c → π_{2c−2}SO(c).

The following are equivalent:
- ⟨τ_c, τ_c⟩ = 0;
- [ι_c, ι_c] lifts to π_{2c−1}SO(c+1);
- some rank-c bundle on S^c × S^c restricts to TS^c on both axes.

The class has order ≤ 2. Characteristic classes vanish on it, and so does J: J⟨τ,τ⟩ = ±[ι_c, [ι_c, ι_c]] is both 3-torsion and 2-torsion. So deciding it needs actual homotopy-group input.

**Identification with ω.**
- A rank-c lift over a variable c-sphere is a class x ∈ π_c V = Z/2. TS^c itself is stably trivial, so the variables are these unstable lift classes.
- On a slice S^c × S^c the obstruction is xy·[j, j]_V, where j: S^c → V is the bottom cell, modulo the image of π_{2c−1}SO.
- Hence ω ≠ 0 modulo this indeterminacy ⟺ ⟨τ_c, τ_c⟩ ≠ 0.

**Lemma.** For odd c ∉ {1, 3, 7}, the kernel of suspension π_{2c−1}S^c → π_{2c}S^{c+1} is {0, [ι_c, ι_c]}. This follows from EHP.

## 2. Values for c ≤ 15

| c | ⟨τ_c, τ_c⟩ | Evidence |
|---|---|---|
| 1, 3, 7 | 0 | [ι_c, ι_c] = 0 |
| 5 | 0 | π_8 SO(5) = π_8 Sp(2) = 0 (Mimura–Toda). Not re-checked. |
| 9 | ≠ 0 | Group-order count from Kachi's tables, as quoted in [arXiv:2610.28447](https://arxiv.org/abs/2610.28447) |
| 11 | ≠ 0 | Kachi–Mukai, Math. J. Okayama Univ. 42 (2000), §3: Δ(σ_11ν_18) ≠ 0, and σ_11ν_18 = [ι_11, ι_11] by the Lemma |
| 13 | ≠ 0 | [arXiv:2610.28447](https://arxiv.org/abs/2610.28447), Prop. 9.4.9 and group orders |
| 15 | 0 | [arXiv:2610.28447](https://arxiv.org/abs/2610.28447), Prop. 13.5.1 (π_28 SO(15) = 0, 2-locally) |

**The c = 9 count.**
- π_16 SO(9) = (Z/2)^6 and π_16 SO(10) = Z/16 ⊕ (Z/2)².
- The image of p is ⟨2σ_9⟩, of order 8. So the kernel of i has order 8.
- |π_17(S^9)_{(2)}| = 2·|π^s_8| = 8.
- So ∂ is injective, and ∂[ι_9, ι_9] ≠ 0.

**Conjecture (plausible only).** ⟨τ_c, τ_c⟩ = 0 iff c ∈ {1, 3, 5, 7} or [ι_c, ι_c] is divisible by 2. For c = 15 the divisibility comes from the Kervaire class θ_3. The next tests are c = 17, 19, 21, 23 and 31.

## 3. A homogeneity obstruction (proved for the sphere-and-slice model)

On a slice S^c_a × S^c_b, write s_a, s_b ∈ π_{c−1}SO for the restrictions of the stable normal class. The obstruction to a rank-c lift is

o = x_a x_b [χ, χ] + x_a[χ, s̃_b] + x_b[s̃_a, χ] + [s̃_a, s̃_b] + (indeterminacy).

**Case c ≢ 1 (mod 8).** Here π_{c−1}SO = 0, so s_a = s_b = 0.
- Every equation is a homogeneous F₂-quadratic, with no linear or constant term.
- So x = 0 always passes.
- This holds even for c = 11 and 13, where ω ≠ 0.

Hardness would have to come from later obstruction stages, or from other cell structures.

**Case c ≡ 1 (mod 8), first case c = 9.** Constant and linear terms can appear. Suppose [ξ̃, ξ̃] or [χ, ξ̃] equals ω modulo indeterminacy, where ξ̃ lifts the generator of π_{c−1}SO. Then the equations are general inhomogeneous F₂-quadratics, which give NP-hardness (MQ). Two things are still needed:
- **open:** the Samelson products ⟨ξ̃, ξ̃⟩ and ⟨τ_9, ξ̃⟩ in π_16 SO(9);
- **open:** a surgery realisation in which the Poincaré duals add no absorbing free variables.

## Revised picture (odd c, simply connected, unary input model)

| m | Complexity |
|---|---|
| ≤ 2c−1 | P |
| 2c, 2c+1 | P (plausible) |
| ≥ 2c+2 | open. NP-hardness is possible only for c ≡ 1 (mod 8). For c ≢ 1 (mod 8) the slice construction gives nothing. |

## For review
- The identification of the obstruction with [j, j]_V modulo the image of π_{2c−1}SO.
- The reading of Kachi–Mukai's Δ(σ_11ν_18) ≠ 0.
- The quoted c = 9 data.
- The c = 5 value.
