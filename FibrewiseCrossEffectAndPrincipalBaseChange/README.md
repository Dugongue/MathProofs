# Fibrewise lifting past d_f: the cross-effect test and principal base change

**Status.** Informal, not independently audited. Proofs in [Proof.md](Proof.md). Theorem 1 is proved modulo the repository's fibrewise action FD-4.4 and the two-variable form of its scaling lemma FD-3.6(i) ([FibrewiseLifting.md §7.2](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md)). Theorems 2 and 3 use only standard obstruction theory and the Moore–Postnikov algorithm of Čadek–Krčál–Vokřínek (arXiv:1307.6444, Theorem 3.3 and Proposition 3.7, opened). The general fibrewise threshold remains a conjecture.

**Problem addressed.** F. Manin, *Rational homotopy type and computability* ([arXiv:2007.10632v3](https://arxiv.org/abs/2007.10632)), §1.4. For a fibration p: Y → B, Manin's guess is that lifting-extension becomes undecidable exactly at r_f = d_f + 1, where d_f is the first degree in which the relative minimal model is not affine-linear. The repository has the decidable side for cd ≤ d_f (Theorem D) and the hard side at d_f + 1 under hypotheses (F1)–(F4). It also retracts the general guess, citing a fibration with d_f = 11 that is decidable on all inputs, whose write-up was not public. This package publishes that example in a general form and identifies what replaces d_f.

## Theorems

Let p: Y → B be a fibration of simply connected spaces of finite type with simply connected fibre and B finite, with Moore–Postnikov stages P_n, k-invariants k_{n+1}, and fibrewise group E⁰ (the integral realisation of the linear part of the relative model) acting on P_n by act: E⁰ ×_B P_n → P_n (FD-4.4).

**Definition (cross effect).** For d = d_f(p), the *cross effect* of k_d is the class

  Δ²k_d(a, b, y) = k_d(act(a + b, y)) − k_d(act(a, y)) − k_d(act(b, y)) + k_d(y)

in H^{d+1}(E⁰ ×_B E⁰ ×_B P_{d−1}, fat wedge; π_d F), where the fat wedge is (o ×_B E⁰ ∪ E⁰ ×_B o) ×_B P_{d−1}. Rationally it is the class of the *second-order cross terms* of the nonlinear part of Dv, v ∈ V^d, under the substitution v ↦ s v_a + s v_b + v. It vanishes rationally when every V-quadratic term of Dv is a coboundary in the two-variable model, e.g. when its coefficient is D-exact.

**Theorem 1 (cross-effect test at d_f + 1).** If Δ²k_d is rationally zero, then lifting-extension through p is decidable for cd(X, A) ≤ d_f + 1. More precisely, there is r ≥ 1, found by search, such that for each orbit representative e of [X, P_{d−1}]_g and each γ ∈ Γ_g/rΓ_g, the map β ↦ o(act(rβ, act(γ, e))) − o(act(γ, e)) is a group homomorphism Γ_g → H^{d+1}(X, A; π_d F). A lift exists iff −o(act(γ, e)) lies in its image for some (e, γ), which is a Smith-normal-form test.

**Theorem 2 (principal base change).** Let G be SU(n) or Sp(n), or more generally a compact simply connected Lie group whose integral cohomology is an exterior algebra on transgressive (hence primitive) classes. Let ν: Q → B be a principal G-bundle over a finite simply connected complex, and p₂: Y → Q a fibration whose fibre F is a simply connected finite complex. Suppose

  (V) H^k(G × Q, 1 × Q; π_k(BAut₁F) ⊗ ℚ) = 0 for all k ≤ dim G + dim Q + 1.

If lifting-extension through p₂ is decidable on all inputs (e.g. d_f(p₂) = ∞, by Theorem D), then lifting-extension through p = ν ∘ p₂ is decidable on all inputs, whatever d_f(p) is.

**Theorem 3 (the d_f = 11 example and a family).** Let k ≥ 1 and m ≥ 5 odd with m ≠ 4k + 5. Let ν: S^{4k+3} → ℍP^k be the quaternionic Hopf bundle and n = 4k + 3 + m. Let κ: S^{4k+3} × S^m → S^n be the collapse of the (n − 1)-skeleton, and Y the pullback along κ of the unit tangent bundle of S^n. Then p: Y → S^{4k+3} × S^m → S^{4k+3} → ℍP^k is a map of closed simply connected manifolds, and lifting-extension through p is decidable on all inputs. For k = 1, m = 5 this is the fibration E²³ → S⁴, with relative model Λ(b₄, e₇) ⊗ Λ(h₃, u₅, w₁₁), Dh = b, Du = 0, Dw = 2(bh − e)u. Here d_f = 11, yet it is decidable at cd = 12 and in every dimension. So r_f = d_f + 1 fails, and the repository's retraction is now backed by a published example. Its cross effect vanishes (b h_a u_b = D(h h_a u_b)), so Theorem 1 also decides it at cd = 12.

## Corollaries

- **Manin's threshold guess r_f = d_f + 1 is false in general.** It fails already for maps between closed simply connected manifolds with rational H-space fibre.
- **What d_f measures, and what it does not.** d_f detects nonlinearity of the relative model. Hardness at d_f + 1 needs a bilinear term that survives the fibrewise action, i.e. a nonzero cross effect. Under (F1), untwisted below d_f, the two coincide: a V-quadratic monomial in Dv has nonzero cross effect (Remark 4 in Proof.md). So the repository's Theorem F is consistent with Theorem 1. Twisting below d_f (Dh = b above) can make the nonlinear term a coboundary of the fibrewise model and so remove it.

**Conjecture (fibrewise threshold).** Define d_× (p) as the least degree d for which the scaled cross effect of k_d, computed on the stages where the fibrewise action extends, is rationally nonzero. The conjecture is that lifting-extension through p is decidable for cd ≤ d_×, and c.e.-complete at cd = d_× + 1 for suitable instances. Evidence: Theorem F (where d_× = d_f), Theorems 1–3 (where d_× > d_f), and the earlier manuscript's Conjecture HM (rational fibrewise Hopf–Mal'cev structure). E²³ is a rational fibrewise Mal'cev space, and Theorem 3 makes it decidable in every dimension. This package proves the conjecture's decidable half only at the first stage (cd ≤ d_f + 1, Theorem 1) and for principal base changes (Theorem 2).

## Prior art

- **F. Manin** (§1.4, the question and the guess r_f = d_f + 1). **H. Epelbaum** ([arXiv:2406.07788](https://arxiv.org/abs/2406.07788), Theorem 5.1, opened): lifting with A = ∅ is decidable when the relative model is linear through dim X.
- **Repository.** [FibrewiseLifting.md](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md): Theorem D and the inductive orbit algorithm, FD-3.6 and FD-4.4, Theorems F/F′ under (F1)–(F4), and §8, which retracts the general r_f = d_f + 1 claim. The E²³ example and its all-dimensions argument (S³-torsor of lifts, the 24th-power trick through π₁₅S¹² = ℤ/24) are from an earlier unpublished manuscript of this project. They are published here in the generality of Theorem 2, where the specific stem π₁₅S¹² is replaced by the rational vanishing (V).
- **Čadek–Krčál–Vokřínek** (arXiv:1307.6444, Theorem 3.3, Addendum 3.4, Proposition 3.7, opened): Moore–Postnikov towers with effective homology, used for the finite fibres of the map d in Theorem 2.

## Open questions

- The hard side at d_f + 1 when there is twisting below d_f and the cross effect is nonzero. The repository's Lemma R needs a formal source, and the detection lemma fails in general (earlier manuscript).
- Theorem 1 beyond the first nonlinear stage. With Δ² = 0 the obstruction is additive in a but depends on y, so the fibrewise action does not lift to P_d and the induction does not continue.
- Theorem 2 for non-simply-connected G (e.g. U(n), where [X, U(n)] has a free H¹-part) and for fibrewise group actions that are not principal.
- Whether d_× is computable from a relative minimal model.
- Complexity: is LIFT(p) in NP for E²³ (question of the earlier manuscript)?

## Credits

F. Manin (the question). H. Epelbaum. M. Čadek, M. Krčál, L. Vokřínek, M. Filakovský (effective Moore–Postnikov towers). J. Stasheff (classification of fibrations, cited by name).
