# Without x^{log x}: MRDP is not provable

> **Status.** Informal written proofs, self-checked, for review. Part of [Bounded arithmetic proves NP = D](README.md).

Classical theorems are cited from memory. The method is Pollett's; see "Prior work" in the README.

n = |x|. "T proves MRDP": for each bounded formula φ of arithmetic there are polynomials p, q with natural coefficients and T ⊢ φ(x) ↔ ∃y p = q.

Let **S** be the set of functions f on N (several arguments) such that
- |f(x)| ≤ c·|x| + c for some c (linear growth), and
- f is computable in polynomial time and, simultaneously, space n^{1−ε} for some ε > 0.

S is closed under composition: recompute the inner function whenever one of its bits is needed. The time stays polynomial, the space is the maximum up to a constant, and the smaller ε survives up to an arbitrarily small loss. All linear-growth logspace functions are in S: +, ∸, ·, ⌊x/y⌋, |x|, 2^{|x|}, ⌊x/2^y⌋, bit, bitwise and/or, bit counting, and ⌊j-th real root⌋ of a polynomial of fixed degree (TC⁰, cited: Jeřábek 1404.7435 and Hesse–Allender–Barrington).

Let **T_S** be the set of *all* universal sentences true in N, in the language with a symbol for every f ∈ S.

**Theorem 7.** T_S does not prove MRDP. Hence no subtheory of T_S proves MRDP.

*Proof.* Suppose T_S ⊢ MRDP.

(1) *Every Δ₀ set X has a decision procedure in S.* Apply MRDP to X and to its complement: T_S ⊢ x∈X ↔ ∃y p=q and T_S ⊢ x∉X ↔ ∃y p′=q′. So T_S ⊢ ∀x∃y (p=q ∨ p′=q′). T_S is universal, so by Herbrand finitely many terms t₁,…,t_r give a witness. Terms are in S. N is a model of T_S, so x ∈ X iff p(x,t_j(x)) = q(x,t_j(x)) for some j.

(2) *Every Δ₀ set is in NTIME(n^{1+o(1)}).* By (1), x ∈ X iff p=q has a solution of O(n) bits. Guess it and check, with fast multiplication. The exponent does not depend on X.

(3) Let A = {(M, x, 1^t) : the nondeterministic machine M accepts x within t steps}, coded so that A ∈ NTIME(n^{1+o(1)}); after padding by a factor n^{o(1)}, A ∈ NTIME(n) ⊆ LINH = Δ₀ (Wrathall, cited). By (1), A is decidable in polynomial time and space n^{1−ε}, for one fixed ε > 0.

(4) Choose 0 < δ < ε and, by the nondeterministic time hierarchy (Seiferas–Fischer–Meyer, cited), L ∈ NTIME(n^{1+δ}) \ NTIME(n^{1+δ/2}). Membership x ∈ L is the question (M_L, x, 1^t) ∈ A with a padded input of length n^{1+δ+o(1)}, whose bits are computable on the fly. So L is decidable in polynomial time and space n^{(1+δ)(1−ε)+o(1)}. As δ < ε, the exponent is at most 1−ε² + o(1) < 1.

(5) By Nepomnjaščij's theorem (cited), sets decidable in polynomial time and space n^{1−ε′} are Δ₀. So L is Δ₀, and by (2) L ∈ NTIME(n^{1+o(1)}). This contradicts (4). ∎

**What T_S contains.**
- Every true ∀-sentence with matrix decidable in S: unsolvability of every unsolvable Diophantine equation, Con(ZFC) if true, and so on. So the failure of MRDP here is not a lack of true universal facts, but a lack of search.
- Every true ∀x∃y θ with a witness function in S.
- **IOpen**. For an open formula with parameters, a place where induction breaks is next to the floor of a root of one of finitely many polynomials.
- Length induction, length minimization and (linear-length) comprehension for sharply bounded formulas of logspace functions. The bounded search over i ≤ |x| is again logspace.

**What it does not contain:** #; value induction for sharply bounded formulas (binary search stores n bits); Σᵇ₁ induction of any kind beyond constant length.

**Model form (proved).** There are models M, N of T_S, M a subsemiring of N, a Δ₀ formula φ and a ∈ M with M ⊨ φ(a), N ⊨ ¬φ(a). *Proof.* Otherwise every Δ₀ formula is preserved upwards under embeddings of semirings between models of T_S. By the preservation theorem (Łoś–Tarski for the L_ar-reduct) it is T_S-equivalent to an existential L_ar formula, which over T_S is one equation ∃y p = q. That is MRDP, against Theorem 7. ∎

**Where the argument stops.** Two ingredients: witnesses in small space, and linear growth. With # added, (2) fails: only a polynomial n^{c} with c depending on X is left. Then T ⊢ MRDP gives just NP ⊆ C, where C is the witnessing class. For VTC⁰-type theories with # this is NP ⊆ TC⁰, for PV₁ it is P = NP. Neither is refuted. Without # but with polynomial-time witnesses, T ⊢ MRDP gives P = NP and P ⊄ LINH (same proof); not refuted.
