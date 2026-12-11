# Mazur's Program B is effective under the announced statements, modulo small modular curves

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 33 (Serre uniformity) with 14 (effective Mordell, over ℚ), with 20 (effective Faltings, over fields of degree ≤ d), and with 23 (uniform Mordell count, for per-field counts). The derivations are proved. Lemma 5 is unconditional.

## Question

Mazur's Program B asks for the classification of all Galois images ρ_E(G_K) of elliptic curves over a given field. Over ℚ, Zywina and Rouse–Sutherland–Zureick-Brown reduced it, for non-CM curves, to finitely many unresolved modular curves (the non-split Cartan family among them) plus uniformity. What does the conjunction of the 41 statements leave of Program B, over ℚ and uniformly over fields of degree ≤ d?

## Setting

Fix d. S = S(d) = {ℓ ≤ c·d⁴} (33). By UniformAdelicGaloisIndexOverFieldsOfBoundedDegree, for non-CM E/K with [K:ℚ] ≤ d:
- G' = G'_S × ∏_{ℓ∉S} SL₂(ℤ_ℓ);
- the full image is determined by the **S-adic image** G_S together with an abelian entanglement datum between G_S and the determinant at primes outside S;
- [GL₂(ℤ_S) : G_S] ≤ I_S(d).

The S-adic image is the non-abelian content of Program B. We classify it.

𝓗_d = {open H ⊆ GL₂(ℤ_S) : −1 ∈ H, [ℤ_S^* : det H] ≤ d, [GL₂(ℤ_S):H] ≤ 2I_S(d)}, up to conjugacy. It is finite, since GL₂(ℤ_S) is topologically finitely generated, and computable when I_S(d) is.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Over ℚ.** There is an algorithm that outputs 𝓗_1, and for every H ∈ 𝓗_1 with g(X_H) ≥ 2 the finite set X_H(ℚ). Hence the finite set 𝒮 of pairs (j, H) with j ∈ ℚ non-CM, ±ρ_{E_j,S}(G_ℚ) = H and g(X_H) ≥ 2 is computable. Every other non-CM j ∈ ℚ has S-adic image H with g(X_H) ≤ 1. The genus-0 cells are decidable (Hasse–Minkowski plus Hilbert irreducibility). The remaining open part of Program B over ℚ is exactly a Mordell–Weil computation on finitely many explicit genus-one modular curves: rank, generators, and the images of rational points under finitely many covering maps | PROVED given 33 + 14 |
| Thm 2 | **Over fields of degree ≤ d.** Call H rigid if [PSL₂(ℤ):Γ_H] > (1600/7)·d. For rigid H, all closed points of degree ≤ d over F_H on X_H have computable height. So the set 𝒮_d^{rig} of non-CM j of degree ≤ d whose S-adic image over some field of degree ≤ d is a rigid H, is finite and computable. For non-rigid H, which are modular curves of index ≤ (1600/7)d, a list independent of I_S(d), points of W_e off abelian translates still have computable height. Points on translates x + B reduce to the Mordell–Weil group B(F_H) | PROVED given 33 + 20 |
| Thm 3 | **Uniform sporadic count per field.** For every number field K of degree ≤ d: #{j ∈ K non-CM : ±ρ_{E,S}(G_K) = H for some H with g(X_H) ≥ 2} ≤ M(d) := Σ_{H∈𝓗_d, g(X_H)≥2} G(g(X_H) + d), where G is the bound of 23 (ack(11, ·)) | PROVED given 33 + 23 (M(d) exists); computable given 33 + 20 + 23 |
| Cor 4 | Over ℚ: the exceptional j-invariants with sporadic image form an explicit finite set, including every non-split Cartan level ℓ^k at every prime | PROVED given 33 + 14 |
| Lemma 5 | (unconditional) If [PSL₂(ℤ):Γ_H] > (1600/7)d and e ≤ d, then W_e(X_H) contains no translate of a positive-dimensional abelian subvariety. If moreover e < gon(X_H), then Sym^e X_H → W_e is injective | PROVED |

## Why the statements are needed jointly

- **33** makes S finite. Without it, Program B has infinitely many primes at which the image might be small, and no finite list 𝓗_d exists.
- **14** (over ℚ) and **20** (over degree d) turn the finiteness of points on genus ≥ 2 curves, resp. of bounded-degree points on curves of large gonality, into computable sets. 20 is necessary for d ≥ 2: 14 bounds heights over a fixed field K in terms of log|D_K|, and the fields of degree ≤ d are infinitely many. 20 is applied over the fixed field F_H to W_e ⊆ Pic^e, which covers all fields of degree ≤ d at once.
- **23** gives per-field counts on curves that may have infinitely many points of degree d in total, i.e. non-rigid curves of genus ≥ 2. Neither 20 nor 14 gives a count uniform in K there.

## What is not reached

- Ranks of the explicit genus-one modular curves (Thm 1) and of the abelian subvarieties B inside non-rigid W_e (Thm 2). None of the 41 statements computes Mordell–Weil ranks; this is the same rank barrier found in TwoUnknownEquationsAlongTheSubringAxis.
- The abelian entanglement datum (Serre-curve type) is not classified here. Over ℚ it is governed by the field ℚ(√Δ) and the cyclotomic fields; its full description is in Zywina's work (cited by name).

## Prior art

D. Zywina, possible images and indices over ℚ (arXiv 1508.07663; 2206.14959, cited by name); J. Rouse, A. Sutherland, D. Zureick-Brown, ℓ-adic images over ℚ (cited by name); B. Mazur, Program B; D. Abramovich (gonality, arXiv alg-geom/9609012, Thm 0.1, opened); G. Faltings; G. Frey. Over ℚ the reduction "Program B = uniformity + rational points on finitely many modular curves" is Zywina's. New here: the reduction runs over every field of bounded degree, the uniformity input and the effectivity input are supplied by 33 and 14/20, and the residual is identified as Mordell–Weil only.

## Open questions

1. Decide the genus-one cells over ℚ for the explicit list. This needs ranks, so it lies outside the conjunction; conditional on BSD it is a finite computation.
2. For the non-rigid H, is the set of e ≤ d for which W_e(X_H) actually contains an abelian translate computable from the Hecke decomposition of J_H?
3. A sharp form of M(d). The present bound is a tower.

## Credits

L. Alpöge and coauthor, announced statements (December 2026, statement files only). B. Mazur; D. Zywina; J. Rouse, A. Sutherland, D. Zureick-Brown; D. Abramovich; J. Harris; G. Faltings; G. Frey; D. Lombardo; J.-P. Serre. Packages of this collection: UniformAdelicGaloisIndexOverFieldsOfBoundedDegree, TwoUnknownEquationsAlongTheSubringAxis.

Proofs: [Proof.md](Proof.md).
