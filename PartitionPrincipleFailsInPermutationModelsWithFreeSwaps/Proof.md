# Proofs

Status: written proof, not independently audited.

## 0. Definitions and conventions

Work in ZF (Part I) or in ZFA with a permutation model (Part II).

- **PP (partition principle).** If there is a surjection X → Y, then there is an injection Y → X.
- **PP_Ord.** PP restricted to targets that are ordinals: if X maps onto an ordinal λ, then λ injects into X.
- **AC_WO.** Every family of nonempty sets indexed by a well-orderable set has a choice function.
- **ℵ(E)** (Hartogs number): the least ordinal that does not inject into E. It exists in ZF.
- **ℵ\*(E)** (Lindenbaum number): the least ordinal that is not the image of E under a surjection (with ∅ counted as the image of ∅ only). It exists in ZF, and ℵ(E) ≤ ℵ\*(E) for nonempty E.
- **[Z]^n**: the set of n-element subsets of Z. **Z^n_inj**: the set of injective n-tuples from Z.

Permutation models follow Jech, *The Axiom of Choice*, Ch. 4. A ground model U of ZFA + AC has a set of atoms A. G is a group of permutations of A acting on U by ∈-recursion. F is a normal filter of subgroups of G. M is the class of hereditarily symmetric objects. Facts used:

- (P1) For x ∈ M, sym(x) = {π ∈ G : πx = x} belongs to F.
- (P2) π acts componentwise: π{x,y} = {πx, πy} and π(x_1,…,x_n) = (πx_1,…,πx_n).
- (P3) If Z ∈ M, then every finite subset and every finite tuple of elements of Z is in M. Hence [Z]^n and Z^n computed in M are the ambient ones, and so is the map Z^n_inj → [Z]^n, (z_1,…,z_n) ↦ {z_1,…,z_n}. Its stabilizer contains sym(Z).
- (P4) A function in M is a function in U. In particular, an injection in M is an injection in U.

## Part I. ZF consequences of PP (known; self-contained proofs)

### Theorem 1 (Pelc 1978). ZF + PP_Ord ⊢ AC_WO.

*Proof.* It suffices to show, by induction on the ordinal κ, the following claim: every family (X_α)_{α<κ} of nonempty sets has a choice function. Well-orderable index sets reduce to this by transporting along a well-order.

For γ ≤ κ put C_γ = ∏_{α<γ} X_α. By the induction hypothesis, C_γ ≠ ∅ for every γ < κ.

- *κ = 0.* The empty function is a choice function.
- *κ = γ + 1.* Take c ∈ C_γ and x ∈ X_γ. These are two existential instantiations, not a choice over a family. Then c ∪ {(γ, x)} ∈ C_κ.
- *κ a limit.* Define ordinals λ_γ for γ < κ by recursion:

  E_γ = {(β, c, η) : β < γ, c ∈ C_β, η < λ_β}, λ_γ = ℵ(E_γ).

  Here E_γ is determined by (λ_β)_{β<γ}. The sets E_γ increase with γ, so the λ_γ do too, and λ_0 = ℵ(∅) = 1. Put D = ⋃_{γ<κ} E_γ and λ = sup_{γ<κ} λ_γ. The map D → λ, (β, c, η) ↦ η, is onto. Given η < λ, choose β < κ with η < λ_β. Since C_β ≠ ∅, some (β, c, η) ∈ D, and only one witness is needed.

  By PP_Ord there is an injection g : λ → D. Fix α < κ. Then α + 1 < κ. Suppose every g(ξ) had first coordinate ≤ α. Then g would map λ into E_{α+1}. Since λ ≥ λ_{α+1} = ℵ(E_{α+1}), the restriction g↾λ_{α+1} would inject ℵ(E_{α+1}) into E_{α+1}, which is impossible.

  So let ξ_α be the least ξ < λ such that g(ξ) = (β, c, η) with β > α, and write g(ξ_α) = (β_α, c_α, η_α). Put F(α) = c_α(α). Then F(α) ∈ X_α because α < β_α and c_α ∈ C_{β_α}. The function F is defined outright from g, with no further choices, so F is a choice function. ∎

### Corollary 2. ZF + PP proves all of the following.

(a) AC_ω, hence every infinite set is Dedekind-infinite.

(b) ℵ(X) = ℵ\*(X) for every nonempty X. If X ↠ α, then α ↪ X.

(c) κ⁺ ↪ P(κ) for every infinite well-ordered cardinal κ; in particular ω₁ ↪ ℝ. Proof: P(κ × κ) ↠ κ⁺. Send a well-order of a subset of κ to its order type, and send everything else to 0. Then apply PP and use |P(κ × κ)| = |P(κ)|.

(d) ¬AD. Under AD every uncountable set of reals has a perfect subset (Davis), and ℝ is not well-orderable. An injected copy of ω₁ in ℝ would therefore contain a perfect set of size 2^ℵ₀, which would make ℝ well-orderable.

Also known, but not reproved here: PP ⇒ DC (Pincus, in Pelc 1978, Theorem 7), and PP ⇒ CSB (dual Cantor–Bernstein; Banaschewski–Moore 1990).

### Remark 3 (the exact gap). In ZF, (∀κ) DC_κ ⇔ AC.

This holds because DC_κ ⇒ W_κ (Jech, Theorem 8.1(b)), where W_κ says every X satisfies |X| ≤ κ or κ ≤ |X|. Taking κ = ℵ(X) in W_κ forces |X| ≤ ℵ(X). Since PP ⇒ DC_ω is known, **PP ⇒ AC is equivalent to PP ⇒ DC_κ for all κ**. The first unknown rung is DC_{ω₁}. This is a restatement and is not claimed as new.

## Part II. A no-go for permutation models

### Definition 4 (free swap condition T_n(Z)).

Let M be a permutation model, Z ∈ M and n ≥ 2. T_n(Z) holds if for every H ∈ F there are:

- an n-element set s ⊆ Z, and
- σ ∈ H with σ[s] = s and σz ≠ z for every z ∈ s,

such that for every c ⊆ Z ∖ s with |c| ≤ n there is π ∈ H that fixes c pointwise and satisfies π[s] ≠ s.

### Theorem 5. If T_n(Z) holds for some Z ∈ M and n ≥ 2, then in M there is no injection [Z]^n → Z^n. Consequently M ⊨ ¬PP, witnessed by the surjection Z^n_inj ↠ [Z]^n of (P3).

*Proof.* Suppose f ∈ M is an injection [Z]^n → Z^n. Let H = sym(f) ∩ sym(Z), which is in F by (P1). Take s and σ as in T_n(Z) for this H, and write f(s) = (c_1, …, c_n).

Since σ ∈ sym(f), (P2) gives f(σ[s]) = σ(f(s)). Since σ[s] = s, this reads (c_1, …, c_n) = (σc_1, …, σc_n). So σ fixes every c_i. But σ fixes no point of s, so c_i ∉ s for every i. Hence c := {c_1, …, c_n} ⊆ Z ∖ s and |c| ≤ n.

By T_n(Z) there is π ∈ H fixing c pointwise with π[s] ≠ s. Since π ∈ sym(f), f(π[s]) = π(f(s)) = (πc_1, …, πc_n) = f(s). Also π[s] ∈ [Z]^n because π ∈ sym(Z). Then f takes the same value at the two different arguments s and π[s], so f is not injective, a contradiction. By (P4) this holds in M as well. The surjection Z^n_inj ↠ [Z]^n is in M by (P3), so PP fails in M. ∎

### Lemma 6 (sufficient conditions on the atoms). T_2(A) holds in each of the following cases.

(i) **Ideal-support models.** G = Sym(A) and F is generated by the groups fix(E) = {π : π↾E = id}, for E in a normal ideal I of subsets of A that contains the finite sets and does not contain A.

(ii) **Partition-support models.** G = Sym(A) and F is generated by the groups fix(P) = {π : π[p] = p for every p ∈ P}, for P ranging over a family of partitions of A. Each such partition must have a block with at least 5 atoms.

*Proof.*

(i) Let H ∈ F. Then H ⊇ fix(E) for some E ∈ I. The set A ∖ E is infinite, since otherwise A = E ∪ (finite) ∈ I. Take distinct z, w ∈ A ∖ E, s = {z, w} and σ = (z w) ∈ fix(E). Given c ⊆ A ∖ s with |c| ≤ 2, take z′ ∈ A ∖ (E ∪ s ∪ c) and π = (z z′). Then π ∈ fix(E) ⊆ H, π fixes c pointwise, and π[s] = {z′, w} ≠ s.

(ii) Let H ⊇ fix(P), and let B be a block of P with |B| ≥ 5. Take distinct z, w ∈ B, s = {z, w} and σ = (z w). Given c with |c| ≤ 2 disjoint from s, take z′ ∈ B ∖ (s ∪ c), which exists because |B| ≥ 5, and π = (z z′). Both σ and π preserve every block of P, so they lie in fix(P) ⊆ H. ∎

### Corollary 7. PP fails in all four of the following models.

- The basic Fraenkel model V_F: countable A, finite supports.
- The countable-support Fraenkel model V_F+: |A| = ℵ₁, countable supports.
- Bruce's finite partition model V_p: countable A, finite partitions. Some block is infinite.
- The Bruce–Banerjee countable partition model V_p+, for every uncountable |A| = κ: countable partitions. Some block is uncountable.

In each of them there is no injection [A]² → A², although A²_inj maps onto [A]².

*Significance.*

- In V_F and V_p, PP already fails through Corollary 2(a), because A is Dedekind-finite there.
- In V_F+, and in V_p+ for κ < ℵ_{ω₁}, both AC_WO and DC hold (arXiv 2610.29752, Corollary 10.1 and Table 1). Also ℵ(A) = ℵ\*(A) = ω₁ there. So none of the consequences PP ⇒ AC_WO, PP ⇒ DC, ℵ = ℵ\* or PP ⇒ CSB-type statements recorded in the literature refutes PP in these models. Theorem 5 does.
- V_p+ fails DC_{ω₁}, but PP ⇒ DC_{ω₁} is not known, so that failure does not settle PP there either.

### Corollary 8 (necessary condition). Let M be a permutation model with M ⊨ PP + ¬AC. Then for every Z ∈ M and every n ≥ 2, T_n(Z) fails.

In particular, neither G nor the filter can be of the types in Lemma 6. By Part I, M must also satisfy AC_WO and DC, and ℵ(X) = ℵ\*(X) for all X. All four standard models in Table 1 of arXiv 2610.29752 are therefore excluded as candidates for PP + ¬AC.

### Remark 9 (what the no-go does not reach).

- Theorem 5 is blind to models whose subgroups act rigidly on finite sets, such as Mostowski's ordered model. There, A is linearly ordered and {a, b} ↦ (min, max) injects [A]² into A². That model fails PP for another reason, since A is Dedekind-finite.
- We do not prove that PP fails in every permutation model of ¬AC.
- For ZF symmetric extensions, Theorem 5 has no automatic analogue. The statement "no injection [Z]^n → Z^n" is boundable, so each model above transfers by Jech–Sochor to a ZF model of ¬PP. That is the uninteresting direction.
