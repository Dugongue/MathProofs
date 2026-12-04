# Manin's Conjecture 7.2: a frame lemma, a re-derived proof, and the sharp extension threshold

**Status.** Written proofs, not independently audited.

The base result, a proof of Manin's Conjecture 7.2, is already in this repository: [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md). This file adds three things.

1. A second proof of the frame-normalisation lemma. It uses a Noetherian chain in a Hom-module instead of the determinant estimate of the existing proof.
2. A self-contained re-derivation of Conjecture 7.2 built on that lemma.
3. The sharp topological threshold, obtained by combining Manin's Theorem 8.1 with the proof of Conjecture 7.2. (An earlier version of this file described a "correction" to Theorem 8.1. That was mistaken: Manin's choice of the dual basis in Lemma 8.5 already makes the pairing map onto. See the remark below.)

An audit note on the existing finite-image dichotomy over finitely generated rings is at the end.

## Source

F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. (2023), [arXiv:2007.10632, §7](https://arxiv.org/html/2007.10632#S7). Conjecture 7.2 reads:

> "For any nonzero bilinear map B : Z^m × Z^n → Z^p, the solvability in the integers of a system of equations of the form Σ_{i,j} a_ij^(q) B(u_i, v_j) = c_q … is undecidable."

Manin proves the case p = 1, and the case where some functional L∘B has rank 1 (Prop. 7.7, Thm 7.9, Rem. 7.10). In his Introduction he describes undecidability of the extension problem just above the threshold of his Theorem A as a "conjectural converse".

**Credit.**
- The arithmetic input is Koymans–Pagano, [arXiv:2412.01768](https://arxiv.org/abs/2412.01768), J. Amer. Math. Soc. 40 (2027), 195–234 (online 2026), Theorem 1.1: Hilbert's tenth problem has a negative answer for every infinite finitely generated commutative ring. Alpöge–Bhargava–Ho–Shnidman (Invent. Math. 243, 2026) proved the case of rings of integers independently.
- Garreta–Miasnikov–Ovchinnikov, [arXiv:1805.02573](https://arxiv.org/abs/1805.02573), Theorem 3.10, already e-interpret a ring of scalars in the multisorted structure of a bilinear map. Together with Koymans–Pagano, that gives undecidability in a richer language, one that allows constants in every sort and additive equations among the unknowns.
- Manin's equations (Q-BLIN) allow neither of these. The frame lemma below removes that gap. It is the only ingredient not already in those sources.

## Theorem 1 (Conjecture 7.2)

For every nonzero bilinear B : U = Z^m × V = Z^n → W = Z^p, solvability of Q-BLIN(B) systems is c.e.-complete. In particular it is undecidable.

### Step 0: radicals

Let U₀ = {u : B(u,V) = 0}. It is the kernel of a map into a torsion-free group, so it is saturated and U/U₀ is free. The same holds for V₀. B induces B̄ on U/U₀ × V/V₀.

Every Q-BLIN system has the same solvability for B and for B̄. Solutions project from U, V to the quotients. Going the other way, a solution in the quotients lifts by choosing integral representatives independently for each unknown.

From now on both radicals are zero, and U, V ≠ 0 because B ≠ 0.

### Step 1: frames (the frame lemma)

Fix bases e_i of U and f_j of V, and put c_ij = B(e_i, f_j). Add frame unknowns a_i ∈ U and b_j ∈ V with the equations

  B(a_i, b_j) = c_ij  for all i, j.

Each is a one-term row with a constant right side, so it is legal Q-BLIN syntax.

**Lemma.** In every solution, a_i = P e_i and b_j = Q f_j for automorphisms P of U and Q of V with B(Pu, Qv) = B(u, v).

*Proof.*
1. Define P and Q on the bases. By bilinearity, B(Pu, Qv) = B(u, v) for all u, v.
2. Both maps are injective. If Pu = 0, then B(u, v) = B(Pu, Qv) = 0 for all v, so u = 0 because the left radical is zero. The same argument works for Q.
3. Let Φ : U → Hom(V, W), u ↦ B(u, ·). It is injective. Put J = Φ(U), and define D(φ) = φ ∘ Q on the free module Hom(V, W).
4. D is injective. If φ ∘ Q = 0, then φ vanishes on QV. QV has finite index in V because Q is injective on a lattice of full rank. Since W is torsion-free, φ = 0.
5. Step 1 gives Φ(Pu) ∘ Q = Φ(u), that is, D Φ(Pu) = Φ(u). So J ⊆ D(Φ(PU)) ⊆ D(J). Applying D repeatedly gives J ⊆ D(J) ⊆ D²(J) ⊆ ⋯.
6. Hom(V, W) is Noetherian, so D^k J = D^{k+1} J for some k. Cancelling the injective D^k gives J = D(J). Then D(J) = J ⊆ D(Φ(PU)) ⊆ D(J), so D(Φ(PU)) = D(J). Injectivity of D gives Φ(PU) = J = Φ(U), and injectivity of Φ gives PU = U.
7. The symmetric argument, with the roles of U and V exchanged, gives QV = V. ∎

Now replace every U-unknown u by P⁻¹u and every V-unknown v by Q⁻¹v. Every row is preserved, so we may assume the frames are the bases. Conversely, setting the frames equal to the bases is always allowed.

### Step 2: linear syntax for free

With the frames normalised, a linear relation x + y = z among U-unknowns is equivalent to the rows

  B(x, b_j) + B(y, b_j) − B(z, b_j) = 0  for all j,

because the left radical is zero. Likewise x = Σ k_i e_i is equivalent to the rows B(x, b_j) = Σ_i k_i c_ij. The same holds on the V side.

### Step 3: interpreting the centre of the adjoint ring

Let 𝒜 = {(L, R) ∈ End U × End V : B(Lu, v) = B(u, Rv)}, with product (L, R)(L′, R′) = (LL′, R′R). The projection 𝒜 → End U is injective because the radicals are zero.

Let C be the centre of 𝒜. It is commutative and unital, and finite free over Z. It is infinite because 1 has infinite order.

Encode an element T = (L, R) by unknowns l_i = L e_i and r_j = R f_j, and impose:
- **adjointness:** B(l_i, b_j) − B(a_i, r_j) = 0;
- **centrality:** for each element (E_k, F_k) of a fixed Z-basis of 𝒜,
  Σ_{i′} (E_k)_{i′i} B(l_{i′}, b_j) = Σ_{j′} (F_k)_{j′j} B(l_i, b_{j′}).
  This uses B(E_k l, f) = B(l, F_k f). It is enough to check the L-parts, because the projection is injective;
- **products:** T_c = T_a T_b is encoded by B(l^b_i, r^a_j) = B(l^c_i, b_j);
- **sums and constants:** these come from Step 2.

After normalisation, every solution decodes to a solution of the polynomial system over C. Conversely, a solution over C gives an assignment in which the frames are the bases.

### Step 4: arithmetic

By Koymans–Pagano Theorem 1.1, Hilbert's tenth problem over C is undecidable. Constants of C can be compiled by Step 3, so it does not matter which coefficient convention is used for polynomial systems over C. Hence the halting problem many-one reduces to Q-BLIN(B). The upper bound holds because solvability is c.e.: enumerate integral assignments. ∎

**Remark.** If some residue field of C ⊗ Q is Q itself, then the Matiyasevich–Robinson–Davis–Putnam theorem is enough in place of Koymans–Pagano. The deep input is needed only when every residue field is a proper extension of Q, which is the case of Manin's Remark 7.11.

## Theorem 2 (sharp threshold)

Let Y be a simply connected finite complex.
- If Y is rationally an H-space, extension of maps into Y is decidable (Manin, Theorem A).
- Otherwise, let r be the degree of the first relation among indecomposables in H*(Y; Q). Then extension into Y is decidable on pairs (X, A) with relative cohomological dimension at most r − 1, by Manin's Theorem A. It is c.e.-complete on pairs with dim X = cd = r, by Manin's Theorem 8.1 and Theorem 1.

**Identification of r.** Let d₀ be the least degree with ∂V^{d₀} ≠ 0 in the minimal model. Then r = d₀ + 1. In degrees ≤ d₀ the cohomology is free on V^{<d₀} ⊕ ker(∂|V^{d₀}). The image ∂V^{d₀} consists of decomposable elements, and these give the first relations, in degree d₀ + 1.

**Remark on Theorem 8.1 (retraction of an earlier claim).** An earlier version of this file said Theorem 8.1 needs repair because the pairing map π_d(Y) → Z^p might not be onto. That is wrong. In Lemma 8.5 Manin takes the basis of V^d dual to a basis of π_d(Y)/torsion. Integrality of B_Y requires that same choice, and with it the map is onto. Theorem 8.1 therefore applies as stated, and combined with Theorem 1 it gives c.e.-completeness of extension into Y at dimension r. ∎

Two minor reading notes on Theorem 8.1. Both are cosmetic and affect nothing above.
- When ρ₁π_{d₁}(Y) has torsion, "Z-basis" should be read on the torsion-free quotient.
- The condition "H_n(X, A) = 0 for n > d" should read n > d + 1.

**Uniform scaling in Lemma 8.4.** Manin's Lemma 8.4 needs a fix to make its scaling uniform: as written, maintaining a rational homotopy to the scaled lift would allow constants depending on the variable classes. The fix: when D(V^{<d}) = 0, every lower-cell obstruction is torsion for every partial lift, so pinch-multiplying a variable slot by torsion orders kills it, and the constants depend only on Y and the sphere degrees (see [ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md §6](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md), Lemma F8.4 with B = pt). An independent uniform route, lifting a multiplication map, is in [ManinTop20/ManinOpenQuestions.md](../ManinTop20/ManinOpenQuestions.md), lines 36–46. Theorem 2 uses Lemma 8.4 in this uniform form.

**Prior work to credit.** The interpretation of the center ring (Step 3) is in substance Garreta–Miasnikov–Ovchinnikov (arXiv:1805.02573, Thm 3.6, Thm 3.10, Lemma 4.1), which works in a language with constants. The first-order version goes back to Myasnikov (1990). Catli–Myasnikov (arXiv:2610.22719) state the combination with Koymans–Pagano for nilpotent groups. What is new here is the frame lemma, which reduces to Manin's constant-free, linear-free syntax. Duchin–Liang–Shapiro (arXiv:1401.2471, Thm 4) use frame-like rows with group constants. For B equal to multiplication on O_K, the center is O_K itself, so Conjecture 7.2 is equivalent to the Denef–Lipshitz conjecture (via Manin Prop. 7.5). The deep input from Koymans–Pagano, or independently Alpöge–Bhargava–Ho–Shnidman, is therefore genuinely needed.

## Audit note: the finite-image dichotomy over finitely generated rings

The theorem in [PortfolioTop30/ManinExtensions.md §1](../PortfolioTop30/ManinExtensions.md) says the following. Let R be a commutative ring finitely generated over Z, and fix an R-bilinear B on finitely generated modules. Then raw solvability is decidable exactly when ⟨B(U, V)⟩ is finite.

That proof was re-checked line by line, and no error was found. Two parts were checked in particular:
- the domain-case normalisation, which is the chain U ⊆ A⁻¹U ⊆ A⁻²U ⊆ ⋯ ⊆ c⁻¹U together with Noetherianity;
- the prime-support reduction, which picks a minimal prime 𝔭 with R/𝔭 infinite and uses t = s′su, which kills 𝔭·I so that tI is torsion-free over R/𝔭.

The write-up is terse. One expository improvement is to spell out the identity Φ(A^{-k}u) = Φ(u) ∘ D^k where it is used. That identity comes from B(A^k x, D^k v) = B(x, v). The theorem is not restated here.

## Not included

The following are not claimed here:
- the effective (uniform-in-Y) arithmetic search;
- the full audits of the boundary-degree, two-term and local-promise extensions in [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §§2–4.

Those still have open expository gaps.
