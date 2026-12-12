# Witt rings of totally imaginary number fields have decidable Diophantine problem

**Status: written proof, not independently audited.**

## Summary

For a totally imaginary number field K, I³ = 0 in W(K), so every element is uniquely ε + ⟨⟨a⟩⟩ + ι with ε ∈ {0, 1}, a a square class and ι ∈ I² ≅ Br_2(K), and the ring operations are explicit in Hilbert symbols. An earlier package reduced D(W(K)) to systems of Hilbert-symbol equations Σ b_ij(z_i, z_j) + Σ(z_i, d_i) = e in Br_2(K) and left their decidability open, because Hilbert reciprocity couples the auxiliary primes.

This package settles it. Choose S (dyadic places, constants, odd S-class number). Every square class is z = s·Π α_q^{σ_q} with s an S-unit class and α_q a generator of q^h. A solution is then encoded by a finite **configuration**: S-unit parts, a set of auxiliary primes each with a label (which unknowns it divides, its local class at S), and the Legendre bits between auxiliary primes. Hilbert reciprocity becomes the linear constraint f_qq′ + f_q′q = ⟨τ_q, τ_q′⟩_S, and the local condition at each auxiliary prime becomes an F_2-linear equation in the bits. Chebotarev (in K(√O_S^×, √α_q′)) realises every admissible configuration by actual primes, using that the S-units form a maximal isotropic subspace of ⊕_{v∈S} K_v^×/2. A **pumping lemma** shows that three primes with the same label can be reduced to one, so it suffices to search configurations with every label used at most twice: a finite search.

## Main theorems

1. **Theorem 4.1.** A Hilbert-symbol system over a totally imaginary K is solvable iff an admissible configuration exists (local equations at S, reciprocity on bits, linear equations at auxiliary primes).
2. **Lemma 4.2 (pumping).** Three auxiliary primes with equal labels can be replaced by one.
3. **Theorem 4.4.** For every totally imaginary number field K, D(W(K)) is decidable.
4. **Corollary 5.1 (flip).** For a number field K, D(W(K)) is decidable iff K has no real place, and Σ⁰₁-complete otherwise.

## What changed versus earlier packages

- GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations, Remark 5.3 (OPEN: is D(W(K)) decidable for totally imaginary K?): answered yes, and its conjectured dichotomy is now a theorem.
- The Witt ring row of the decidability tables (W(K): real Σ⁰₁-complete, totally imaginary open) becomes: totally imaginary decidable.

## Open questions

1. The existential theory of W(K) with inequations, K totally imaginary (the configuration method should extend; not written).
2. The full first-order theory of W(K), K totally imaginary.
3. Complexity of D(W(K)) (the algorithm is exponential in |S| and the number of unknowns).

## Credits

Witt rings of global fields: Witt, Pfister, Arason, Milnor–Husemoller, Lam. Hilbert reciprocity, Chebotarev density, class field theory. This result does not use (★) (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971); the companion package for real places does not use it either.
