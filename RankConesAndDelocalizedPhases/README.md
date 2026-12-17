# Rank cones and random operators: delocalized phases with universal convex geometry

This note combines two preprints:

- **[AB]** S. Liu, Y. Shi, Z. Zhang, *Absolutely Continuous Spectrum for the Anderson–Bernoulli Model at Large Disorder and Quantum Percolation in High Dimensions*, [hexagon:2612.03331v2](https://hexagonmath.org/2612.03331v2), together with the [extensions note](https://github.com/Dugongue/MathProofs/blob/main/AndersonBernoulliLargeDisorderExtensions/README.md);
- **[RC]** D. Ganz, *Universality and Strict Positivity in Linear Rank Cones*, [hexagon:2612.03089v1](https://hexagonmath.org/2612.03089v1).

**Status.** Written proofs, not independently audited. Neither preprint has been checked here. [RC] is labelled as not checked by any human, and the authors of [AB] claim only a partial understanding of their proof. Each theorem lists what it depends on. Novelty has not been searched, and nothing is formalized in Lean.

**What each side contributes.** In Theorems 1–8 the undecidability is carried by the rule that defines the potential, and any effectively closed set could be fed into that rule. What [RC] adds is one fixed convex set with universal slices, certificates that are linear rank inequalities, and the definability consequences. What [AB] adds is the spectral switch. Theorems 9 and 10 go the other way and use random operators to produce points of the rank cone.

## Inputs

**From [AB].** H = 2d − A + λω on ℓ²(ℤᵈ), with ω_x i.i.d. fair bits, d ≥ d₀ and a fixed rational λ ≥ 2√(2d)·a\*.

- **(AB1)** Almost surely H has nonzero absolutely continuous (a.c.) spectrum. [AB, Theorem 1.1]
- **(AB2)** For percolation, with L = −A/√(2d) on the open sites and f₀ the a.c. density at the origin: P(f₀(E) ≥ γ/(1+d) | 0 open) ≥ 1 − ξ_d for a.e. E in a set I∞ ⊂ I ⊂ (−∞,0) with |I∞| ≥ |I|/2, and ξ_d → 0. [AB, Corollary 1.4]
- **(N)** Let u_x be i.i.d. uniform on [0,1], independent of ω. There is an integer K_d such that for every K ≥ K_d and λ ≥ 0, almost surely H + Ku is pure point. [Extensions note, Theorem 4(b)] This is a fractional-moment argument and does not depend on [AB].

**From [RC].** Fix m ≥ 1. There are a number N, an integer rank form δ ≥ 0 on the closed linear rank cone C_N, and a compact convex set P\* ⊂ [0,1]^{m+2}, the image under rational readouts (x,y,z) of the face {δ = 0} of the normalized base.

- **(RC1)** For every closed convex K ⊂ [0,1]^m, the empty set included, some a ∈ [0,1] has K = {z : (a, a², z) ∈ P\*}. If K is effectively closed, a rational a is computable from a program listing its complement. [RC, Theorem 1.1, (13.3)]
- **(RC2)** P\* = ⋂ₙ Pₙ for a computable decreasing sequence of rational polytopes Pₙ. [RC, Proposition 16.1]
- **(RC3)** If a rational affine ℓ is nonnegative on Pₙ, one can compute an integer L ≥ 0 such that the homogenized form ℓ(x,y,z) + Lδ is nonnegative on all of C_N. [RC, Theorem 16.2]
- **(RC4)** For rational affine f in three variables (m = 1), "min f > 0 on P\*" is Σ⁰₁-complete and "min f ≥ 0 on P\*" is Π⁰₂-complete. [RC, Theorem 17.3]

## The model

For p ∈ [0,1]^{m+2} put

H_p = H + W_p,  W_p(x) = K_d · u_x · 1{p ∉ P_{n(x)}},  n(x) = max(1, |x|₁).

For rational p, the potential at x is computed from x, ω_x and u_x by one fixed program, uniformly in p.

**Switch lemma.** Almost surely, simultaneously for all p ∈ [0,1]^{m+2}:

- if p ∈ P\*, then H_p = H, so H_p has nonzero a.c. spectrum;
- if p ∉ P\*, then H_p has no a.c. spectrum.

**Proof.** If p ∈ P\*, then p ∈ Pₙ for all n and W_p = 0. Use (AB1).

If p ∉ P\*, let n₀ be the least n with p ∉ Pₙ. By nesting, W_p(x) = K_d u_x whenever |x|₁ ≥ n₀, so H_p differs from H + K_d u only on a finite set. That difference has finite rank, so by Kato–Rosenblum the a.c. parts of the two operators are unitarily equivalent. By (N) there is none.

Only countably many operators occur, one for each n₀ together with H itself. The exceptional null sets therefore combine into one. ∎

Absence of a.c. spectrum is all that is claimed off P\*. Pure point spectrum need not survive a finite-rank change.

## Theorems

### Theorem 1 (universal phase diagram)

*Depends on AB1, RC1, RC2.* The delocalized phase {p : H_p has a.c. spectrum} is almost surely equal to the fixed compact convex set P\*. Its slices at the points (a, a²) realize every closed convex subset of [0,1]^m.

**Proof.** Combine the switch lemma with (RC1). ∎

So every closed convex set is the delocalized phase of a random Schrödinger family θ ↦ H_{(a,a²,θ)}, where only the one real number a depends on the set.

### Theorem 2 (localization is certified by rank inequalities)

*Depends on AB1, RC2, RC3.* Almost surely, for all p, H_p has a.c. spectrum if and only if ℓ(p) ≥ 0 for every rational affine ℓ such that ℓ(x,y,z) + Lδ ≥ 0 on C_N for some integer L ≥ 0.

Thus a single valid linear rank inequality witnesses each failure of delocalization.

**Proof.** Suppose p ∈ P\* and ℓ + Lδ ≥ 0 on C_N. On the face δ = 0 this gives ℓ ≥ 0 on P\*, so ℓ(p) ≥ 0. Conversely, if p ∉ P\*, then p ∉ Pₙ for some n. If Pₙ is nonempty, strict separation followed by a small rational change gives a rational affine ℓ ≥ 0 on Pₙ with ℓ(p) < 0, and (RC3) supplies L. No Pₙ is empty, since P\* is nonempty. Apply the switch lemma. ∎

### Theorem 3 (undecidability)

*Depends on AB1, RC1, RC2.* For rational p, the problem "does H_p almost surely have a.c. spectrum?" is Π⁰₁-complete, and so undecidable. This holds already on the points p = (a, a², ½, …, ½).

**Proof.** By the switch lemma the question is whether p ∈ P\*, that is, p ∈ Pₙ for all n, which is Π⁰₁. For hardness, given a computation, list no boxes until it halts and then list a box covering the cube. The set K is the cube if the computation runs forever and empty otherwise. Take the rational a from (RC1). Then p ∈ P\* exactly when the computation never halts. ∎

### Theorem 4 (no computable finite-size criterion)

*Depends on RC1, RC2.* No computable function R of rational points p satisfies: whenever p ∉ P\*, the potential of H_p differs from that of H, with probability one, somewhere in the ball of radius R(p).

**Proof.** The first radius where they differ is at most max(1, n₀), with n₀ as in the switch lemma. If R existed, then p ∉ P\* would hold if and only if p ∉ Pₙ for some n ≤ max(1, R(p)), by nesting. That is decidable, contradicting the hardness argument in Theorem 3, which at this step uses only (RC1). ∎

So samples on arbitrarily large balls can look exactly delocalized, with no computable bound on how far one must look.

### Theorem 5 (noncomputable critical points)

*Depends on AB1, RC1, RC2.* Let m = 1. For every b ∈ [0,1] there is a such that, almost surely, H_{(a,a²,θ)} has a.c. spectrum exactly for θ ≤ b. If b is upper semicomputable, a can be taken rational. In particular there is a rational a, and so a computable family of random operators, whose critical point b is a noncomputable real.

**Proof.** Apply Theorem 1 to K = [0,b]. If bₙ is a computable sequence of rationals decreasing to b, the boxes (bₙ, 2) list the complement of K, so (RC1) gives a rational a. Noncomputable upper semicomputable reals exist, for example 1 − Σ_{j∈S} 2·3^{−j−1} with S the halting set. ∎

### Theorem 6 (layered operators reach the second level)

*Depends on AB1, RC2, RC4.* To a rational affine form f in three variables one can computably assign a random operator H^f on ℓ²(ℤᵈ × ℕ), with no hopping between layers, such that almost surely

H^f has no a.c. spectrum ⇔ f ≥ 0 on P\*.

Hence absence of a.c. spectrum is Π⁰₂-complete for this family, and its presence is Σ⁰₂-complete.

**Proof.** On layer j ≥ 1 use H plus the potential K_d u_x 1{f + 2^{−j} > 0 on P_{n(x)}}, where the test is made at the finitely many rational vertices. By compactness and (RC2), the test succeeds for some n, and then for all larger n, exactly when f + 2^{−j} > 0 on P\*. As in the switch lemma, layer j then has no a.c. spectrum almost surely, and otherwise it equals H and has some. A countable direct sum has no a.c. spectrum if and only if no summand does. This means f + 2^{−j} > 0 on P\* for all j, that is, f ≥ 0 on P\*. Apply (RC4). ∎

### Theorem 7 (the phase diagram defines the integers)

*Depends on AB1, RC1, RC2.* For m = 2, the expansion of the ordered real field by the phase diagram {p : H_p almost surely has a.c. spectrum} defines ℕ without parameters. Its theory is undecidable, and the phase diagram is not definable in any o-minimal expansion of the real field.

**Proof.** The phase diagram is P\* by Theorem 1. Let S = {0} ∪ {1/n : n ≥ 1}, and let K be the convex hull of {(t, t²) : t ∈ S}. Then K is compact, and (t, t²) ∈ K if and only if t ∈ S, by strict convexity of t². It is effectively closed, since S is and K is a computable convex hull of it. Take the rational a from (RC1). Then

t ∈ S ⇔ (a, a², t, t²) ∈ P\*.

Since a is rational, this needs no parameters. Reciprocals of the positive elements of S, together with 0, give ℕ. An o-minimal structure cannot define an infinite discrete set. ∎

### Theorem 8 (unprovable delocalization)

*Depends on AB1, RC1, RC2 for truth; unprovability needs only RC1, RC2 to be provable in T.* Let T be a consistent, computably axiomatized theory extending ZFC that proves (RC1) and (RC2). One can compute a rational p such that H_p almost surely has a.c. spectrum, but T does not prove it.

**Proof.** Let the computation in Theorem 3 search for a contradiction in T, and let p be the resulting point. As T is consistent, the search never halts, so p ∈ P\* and H_p = H, which has a.c. spectrum by (AB1).

T proves that if the search halts, then p ∉ P\* and H_p has no a.c. spectrum. This step uses only (N), Kato–Rosenblum, (RC1) and (RC2). If T also proved that H_p has a.c. spectrum, it would prove that the search never halts, which is its own consistency. That contradicts Gödel's second incompleteness theorem. ∎

### Theorem 9 (random local matrices give points of the rank cone)

*Independent of both preprints.* Let F be any field, and let B₁, …, B_M be random matrices indexed by ℤᵈ, with finite blocks over F. Suppose they have finite range R and that their entries are given by a translation-equivariant rule depending on finitely many nearby values of an i.i.d. field. Let X_i^{(n)} be the column space of B_i compressed to a box of side n. Then for every S ⊂ {1, …, M}, almost surely

n^{−d} dim Σ_{i∈S} X_i^{(n)} → ρ(S),

with ρ deterministic. The vector ρ lies in the closed rank cone C_M(F), so every linear rank inequality valid over F, such as Ingleton's, holds for these densities.

**Proof.** The dimension is the rank of the block matrix [B_i]_{i∈S} compressed to the box. Cut the box into boxes of side k, up to O(k n^{d−1}) leftover sites. Deleting all entries that join different small boxes changes only rows within distance R of their boundaries, so the rank changes by at most C(n/k)ᵈ k^{d−1} + C k n^{d−1}. The remaining rank is the sum of the ranks of the small boxes. These are bounded, identically distributed and finitely dependent, so the law of large numbers applies. Hence the upper and lower limits of n^{−d} times the rank differ by at most 2C/k almost surely, for every k. So the limit exists, and it is deterministic. Each normalized vector lies in the cone, which is closed. ∎

### Theorem 10 (a spectral bound on rank densities of percolation)

*Depends on AB2.* Let O be the open sites, and L_n the compression of L to the open sites of a box of side n. For q real let ρ₀ = ½ be the density of open sites, and let ρ_q be the density of rank(L_n − q). Then for every finite set Q of reals,

Σ_{q∈Q} (ρ₀ − ρ_q) ≤ ½ − (1 − ξ_d)·γ|I| / (2(1+d)).

**Proof.** The densities ρ_q exist by Theorem 9, applied over ℝ to 1_O(L − q)1_O. Moreover ρ₀ − ρ_q is the limiting density of dim ker(L_n − q). Almost surely the normalized eigenvalue counting measures of L_n converge weakly to E[ν₀], where ν₀ is the spectral measure at the origin, taken as 0 if the origin is closed. Since Q is closed, portmanteau gives Σ_{q∈Q}(ρ₀ − ρ_q) ≤ E[ν₀(Q)]. The right side is at most the total mass ½ minus the expected a.c. mass.

By the symmetry of ν₀ under E ↦ −E, the expected a.c. mass is at least 2·½·∫_{I∞} E[f₀(E) | 0 open] dE ≥ |I∞|(1 − ξ_d)γ/(1+d) ≥ (1 − ξ_d)γ|I|/(2(1+d)). ∎

This is a linear constraint on rank densities that comes from spectral theory, not from a rank inequality valid for all arrangements. It does not by itself detect delocalization: a continuous part of the density of states would give a gap even in a localized phase.

### Theorem 11 (stationary version)

*Depends on AB1, RC2.* Let g(p) = Σₙ 2^{−n} min(1, dist(p, Pₙ)), a computable function that vanishes exactly on P\*. For the stationary operators H + s·g(p)·u with s ≥ 0:

- if p ∈ P\*, the operator has a.c. spectrum almost surely for every s;
- if p ∉ P\*, it is almost surely pure point for each s ≥ K_d / g(p).

So for rational p, the question "is there a.c. spectrum for every noise strength s?" is Π⁰₁-complete. Here the potential is i.i.d., with a computable single-site law.

**Proof.** If p ∈ P\*, the noise is zero, so use (AB1). Otherwise s·g(p) ≥ K_d and (N) applies. The complexity follows as in Theorem 3, using (RC1) for hardness. ∎

## Conjectural targets

- **A. One fixed noise strength.** In Theorem 11, replace "for every s" by s = 1. This needs a sharp threshold in the noise amplitude, which is target C of the extensions note.
- **B. Local arrangements on the universal face.** Decide whether a vector ρ from Theorem 9 can lie, after normalization, on the face {δ = 0}. A positive answer would give a statistically homogeneous model of the [RC] construction. The dimension budget there halves at each depth, which suggests a hierarchical rather than a homogeneous model.
- **C. Noncomputable mobility edges.** Theorem 5 gives a noncomputable critical parameter. Find a computable ergodic potential for which the boundary in energy between a.c. and pure point spectrum is noncomputable.
- **D. Direct use of the four-form problem.** [RC, Corollary 1.3] concerns forms on the full cone. Build the potential from finite arrangements violating H ≥ ητ, instead of from the polytopes Pₙ. The obstacle is that the resulting noise decays at no computable rate, so Kato–Rosenblum does not apply.
