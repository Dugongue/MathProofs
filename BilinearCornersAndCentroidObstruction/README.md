# Rank-one slices, Manin's Proposition 7.7 and Remark 7.10(2), and the centroid obstruction of Remark 7.11

**Status.** Informal, not independently audited. Elementary linear algebra plus Manin's own embeddings; the parameters ρ_1, σ_1 are those of [QuantitativeBilinear.md](../ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md).

**Problems addressed.** F. Manin, *Rational homotopy type and computability*, arXiv:2007.10632, §7:
- Proposition 7.7 and Remark 7.10(2). These are the two "explicit" special cases of Conjecture 7.2, in which Q-DIFF embeds linearly. Here they get an intrinsic description in terms of B ⊗ Q, with a bound on unknowns and rows that does not depend on m, n, p.
- Remark 7.11, the heuristic "the more independent coordinates in the image of B, the likelier one is to find a direction in which the rank is low … full rank in every direction … may be the most difficult situation". This is made precise as a theorem.

Conjecture 7.2 itself is proved in the repository ([BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md)). What is at stake here is which B admit the *direct* Manin embedding, with explicit bounds on unknowns, and which B need the full arithmetic of a number ring (Koymans–Pagano).

## Setting

View B ⊗ Q as a tensor in Q^m ⊗ Q^n ⊗ Q^p. It has three kinds of slices:
- λ∘B for λ ∈ (Q^p)*, an m × n matrix;
- B(e, ·): Q^n → Q^p for e ∈ Q^m;
- B(·, f): Q^m → Q^p for f ∈ Q^n.

ρ(B) and σ(B) are the least number of unknown pairs, respectively of rows, for which Q-BLIN(B) is undecidable. ρ_1 and σ_1 are these numbers for Q-DIFF.

## Results

**Theorem 1 (intrinsic forms).**
- (a) Manin's Proposition 7.7 applies iff B ⊗ Q has a rank-one slice in the third slot (some rational λ with rank λ∘B = 1).
- (b) Manin's Remark 7.10(2) applies iff there are e ∈ Q^m and f ∈ Q^n with B(e,f) ≠ 0 such that both B(e,·) and B(·,f) have rank one. Call this a *rank-one pair*.

**Theorem 2 (uniform bounds).** If B has a rank-one slice in the third slot, Manin's reduction preserves both the number of unknown pairs and the number of rows. So ρ(B) ≤ ρ_1 and σ(B) ≤ σ_1, uniformly in m, n, p. With the cited bound ρ_1 ≤ 2002, every such B is undecidable with at most 2002 unknown pairs. If B has a rank-one pair, ρ(B) ≤ max(m,n) + ρ_1 (repository, §5 of QuantitativeBilinear.md).

**Theorem 3 (centroid obstruction; Remark 7.11 made precise).** Suppose B ⊗ Q is K-bilinear for a number field K of degree d ≥ 2. That is, K acts on Q^m, Q^n and Q^p with B(αu,v) = B(u,αv) = αB(u,v). Then every slice in every slot has rank divisible by d. So B has neither a rank-one slice in the third slot nor a rank-one pair. This covers all multiplication laws B_{O_K} of number rings (K ≠ Q) and all their tensor products A ⊗ B from Remark 7.10(1). It also covers every B obtained from a K-bilinear map by restriction of scalars.

**Theorem 4 (geometric count behind the heuristic).** Over Q̄, let the third-slot slices span a space of dimension p. If p ≥ (m − 1)(n − 1) + 1, a rank-≤1 slice exists over Q̄. If the rank-≤1 slices form a single Q̄-point of P(Q^p), that point is rational and Proposition 7.7 applies. The K-bilinear case is exactly the failure mode: for B_{O_K} with K quadratic, there are two Galois-conjugate rank-one directions and no rational one.

## Corollaries

- Manin's Grassmannian examples (§8; Gr̃_k(R^n) with k = n/2 even, t = k/2). For t odd, ρ ≤ ρ_1. For t even, ρ ≤ max(m,n) + ρ_1. Both bounds are explicit; no number-ring arithmetic is needed.
- The CP²#CP² example (§8) is K-bilinear with K = Q(i), so by Theorem 3 it lies outside both explicit embeddings. Its undecidability genuinely needs H10 over Z[i] (Denef for quadratic rings, cited by name).

## Prior art

Manin's Proposition 7.7, Remark 7.10(2) and Remark 7.11. The repository's [QuantitativeBilinear.md](../ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md) proves ρ ≤ max(m,n) + ρ_1 for rank-one corners and notes that B_{O_K} has none. Theorem 3 gives the general reason. The slice language is the standard language of tensor rank. We do not claim novelty for the linear algebra, only for its use to separate the explicit cases of Conjecture 7.2 from those that need number-ring arithmetic.

## Open questions

1. Does a single rank-one slice in the first slot (B(e,·) of rank one, with no partner f) already give a linear embedding of Q-DIFF?
2. Is the existence of a rational rank-one third-slot slice decidable from B in general? It is a rational-point question on a determinantal variety. It is decidable when the Q̄-locus is finite.
3. Exact ρ(B) is out of reach in general: deciding ρ ≥ k + 2 for p = 1 and k ≥ 8 decides sums of three cubes (repository). The p = 2 double-hypersurface case of image recursiveness (Proposition T3 there) remains open; this package does not change it.
4. For K-bilinear B, is ρ(B) bounded by an explicit function of d alone? This needs an explicit-length Diophantine definition of Z in O_K.

## Credits

F. Manin (arXiv:2007.10632); repository packages cited above.
