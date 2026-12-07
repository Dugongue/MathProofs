# Proofs

k ⊂ C finitely generated, k̄ its algebraic closure in C, ℓ a prime. X a hyper-Kähler fourfold over k.

## Input statements

- (H1) hexagon:2612.00691, Theorem 1.1: b₂(X(C)) ≥ 5 + b₃/4 ≥ 5. [not checked]
- (H2) hexagon:2612.00691, Corollary 1.2: X(C) is deformation equivalent to S^[2] or to Kum₂(A). [not checked; also uses the author's earlier paper]
- (A) André (Math. Ann. 1996), as stated by Floccari, arXiv:1904.06238, Theorem 1.3: for a hyper-Kähler variety with b₂ > 3, the motivic Mumford–Tate conjecture in codimension 1 holds. The hypothesis b₂ > 3 is used to have non-trivial deformations for the Kuga–Satake construction in families (Floccari §1.1).
- (F) Floccari, Theorem 1.2: if b₂(X) > 3 and the even Künneth components of the André motive of X are abelian, the Mumford–Tate conjecture holds for X in every codimension; in particular the Hodge and Tate conjectures for X are equivalent.
- (S) Soldatenkov (cited in Floccari §1.3): the André motives of hyper-Kähler varieties of K3^[m] and Kum_m deformation type are abelian. André motives of deformation-equivalent hyper-Kähler varieties: abelianity is a property of the deformation type in Soldatenkov's theorem (it is stated for all varieties of the given type).

## 1. Codimension one

By (H1), b₂(X) ≥ 5 > 3, so (A) applies: the motivic Mumford–Tate conjecture in codimension 1 holds for X. The motivic Mumford–Tate conjecture in codimension 1 implies the Mumford–Tate conjecture for H²(X) (the motivic Galois group sits between both groups; see Floccari §2). Tate for divisors: after a finite extension k'/k, the Zariski closure of the image of Gal(k̄/k') on H²_ét(X_k̄, Q_ℓ(1)) is connected and equals MT(H²) ⊗ Q_ℓ, so its invariants are the ℓ-adic images of the Hodge classes in H²(X(C), Q(1)), which are classes of divisors by the Lefschetz (1,1) theorem; these divisors are defined over a finite extension of k. A Gal(k̄/k)-invariant Tate class is then a Q-combination of divisor classes, and averaging over the finite Galois orbit of these divisors (trace) gives a divisor defined over k with the same class. This is the Tate conjecture for divisors, which is also the statement of André 1996. ∎

## 2. Shafarevich-type finiteness

André 1996 proves a Shafarevich-type finiteness statement for hyper-Kähler varieties over number fields with b₂ > 3 (in his formulation, with a fixed polarisation type; we use it only as stated there). By (H1) its hypothesis b₂ > 3 holds for all hyper-Kähler fourfolds. ∎ (Citation-level corollary; we did not re-read André's precise hypotheses, so the statement is "André's theorem, whatever its exact form, now covers every fourfold".)

## 3. All codimensions

By (H2), X(C) is of K3^[2] or Kum₂ deformation type. By (S) its André motive is abelian (all Künneth components). By (H1), b₂ > 3. So (F) applies: the Mumford–Tate conjecture holds in every codimension and Hodge ⇔ Tate for X. ∎

## 4. Numerical invariants

For S^[2]: b₂ = 23, b₃ = 0, e = 324. For Kum₂(A): b₂ = 7, b₃ = 8, e = 108. These are deformation invariants. They agree with the relations of 2612.00691, Lemma 2.2: e = 48 + 12b₂ − 3b₃ (48 + 276 = 324; 48 + 84 − 24 = 108) and b₄ = 46 + 10b₂ − b₃ (276 and 108). ∎

## Kills

- Cone conjecture. Amerik–Verbitsky, arXiv:1408.3892: the automorphism group acts on the faces of the Kähler cone with finitely many orbits whenever b₂ ≠ 5. Their sequel arXiv:1604.03927, Remark 1.5, states that it removes the assumption b₂ ≠ 5. So the cone conjecture is already known for all hyper-Kähler manifolds; 2612.00691 adds nothing.
- Kobayashi pseudometric. Kamenova–Lu–Verbitsky, arXiv:1308.5667: vanishing for b₂ ≥ 13 assuming SYZ for all deformations. Among fourfolds only K3^[2] type has b₂ ≥ 13, and they already treat Hilbert schemes of K3 surfaces. Kummer type (b₂ = 7) is not reached.
