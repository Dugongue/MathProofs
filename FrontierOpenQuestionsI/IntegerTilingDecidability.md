# Decidability of periodic integer tilings (Greenfeld–Tao Question 1.11)


## Results

| # | Candidate | Source question | Status |
|---|---|---|---|
| 1 | **Decidability of integer tilings f∗a=g in Z²; explicit torsion-closure criterion for periodic integer solutions in every Zᵈ** | Greenfeld–Tao, arXiv 2505.06757, **Question 1.11** | **PROVED** (Theorem A for all d; Corollary B answers Q1.11 using GT Theorem 1.8). Written proof below, unaudited |
| 2 | Greenfeld–Tao Question 1.12 (periodicity of bounded integer solutions in Zᵈ) | same paper, Q1.12 | **PARTIAL**: reduced to "condition (∗) is necessary for bounded solvability". The dilation lemma proves part of (∗). The example f=(x−1)² shows that the rest needs boundedness |
| 3 | ReLU depth: MAX₆ with two hidden layers | Bakaev–Brunck–Hertrich–Stade–Yehudayoff 2505.14338 §6 | PARKED. No lever on lower bounds |
| 4 | Transformer expressivity questions from the Lin–Barceló survey 2509.24024 | survey §4–5 | **KILLED**. One is prior art (Yang–Strobl–Chiang–Angluin 2412.09925; Barceló et al. Thm 2). The other is equivalent to a structural AHAT-vs-TC⁰ question |
| 5 | Dimension spectra of lines in Rⁿ (Lutz–Stull 1701.04108 §5) | Lutz–Stull "future directions" | **KILLED**. The naive analogue of Thm 5 is false. The true form is pointwise effective Kakeya |
| 6 | Maker–Maker games on rank-3 hypergraphs; UnorderedQBF on 3-CNF | Galliot 2509.13819 §6 | PARKED. Long technical work either way |

---

## 1. Integer tilings: decidability and the torsion-closure criterion

### Source question

R. Greenfeld and T. Tao, *Some variants of the periodic tiling conjecture*, arXiv:2505.06757v1 (May 2025), https://arxiv.org/abs/2505.06757. In their notation ℓ(G,Z) is the set of **bounded** integer-valued functions, ℓ(G,Z)_c the finitely supported ones and ℓ(G,Z)_p the periodic ones.

> **Question 1.11.** Is there an algorithm that computes in finite time, upon any given f ∈ ℓ(Z²,Z)_c and g ∈ ℓ(Z²,Z)_p, whether there exists a ∈ ℓ(Z²,Z) such that f∗a = g?

They add: "Theorem 1.8 allows one to assume that a is periodic in the above question. However, the compactness argument from [W63] does not directly apply because we have no computable uniform bound on a."

**Theorem 1.8 (GT).** For f ∈ ℓ(Z²,Z)_c and g ∈ ℓ(Z²,Z)_p, if f∗a=g has a bounded integer solution, then it has a periodic integer solution.

So Q1.11 asks whether the existence of a periodic integer solution can be decided. The difficulty is that the needed period can exceed the period of g by an unbounded p-power factor. A p-adic tower obstruction lives there, and nothing in the problem bounds it a priori.

### Notation

- G = Zᵈ and R = Z[G] = Z[x₁^{±1},…,x_d^{±1}]. A finitely supported f is identified with Σ f(y)x^y. Put f̃(x) := f(x^{−1}), the reflection.
- For a: G→Z and a finitely supported μ, write ⟨a,μ⟩ = Σ_y a(y)μ(y). Then ⟨f∗a, μ⟩ = ⟨a, f̃·μ⟩ (direct expansion), where · is the group-ring product.
- G_N := G/NG. N-periodic functions are functions on G_N. The same identity holds on G_N with Q[G_N] and Z[G_N].
- Characters of G_N correspond to points ξ ∈ μ_N^d. An element φ ∈ Q̄[G_N] evaluates as φ(ξ) = Σ φ(y)ξ^y, and the Fourier map Q̄[G_N] → Q̄^{μ_N^d} is a ring isomorphism.
- **Torsion closure.** Let T_f ⊂ G_m^d be the Zariski closure of the torsion points of V(f̃) ⊂ G_m^d(C). By Laurent's theorem (Manin–Mumford for tori; M. Laurent, *Équations diophantiennes exponentielles*, Invent. Math. 78 (1984)), T_f is a finite union of torsion cosets ζ·T, where T is a subtorus and ζ is torsion. The union is Galois-stable, hence defined over Q.
- 𝔍 := {λ ∈ R : λ vanishes on T_f}. This is the integral vanishing ideal: 𝔍 = I_Q(T_f) ∩ R. Write 𝔍_N for its image in Z[G_N].

### Theorem A (all dimensions)

Let f ∈ R and let g: G → Z be N-periodic. The equation f∗a = g has a periodic solution a: G → Z **if and only if**

(∗) ⟨g, μ⟩ ∈ Z for every μ ∈ Q[G_N] with f̃·μ ∈ 𝔍_N.

Condition (∗) is decidable from (f, N, g).

### Corollary B (answers GT Question 1.11)

For d = 2 there is an algorithm that decides whether f∗a = g has a bounded integer solution. By GT Theorem 1.8, such a solution exists if and only if (∗) holds.

Corollary C (all d, conditional). If GT Question 1.12 has a positive answer in Zᵈ, then bounded integer solvability in Zᵈ is decidable and is characterized by (∗).

### Proof of necessity

Let a be an integer solution of period N′ with N | N′. Averaging a over the finite group NG/N′G gives a rational N-periodic solution. Hence g is orthogonal to ker(f̃ on Q[G_N]).

Fix μ ∈ Q[G_N] with f̃μ = λ̄, where λ ∈ 𝔍. Let λ′ be the image of λ in Z[G_{N′}]. If f̃(ξ) = 0 for some ξ ∈ μ_{N′}^d, then ξ is a torsion point of V(f̃), so ξ ∈ T_f and λ(ξ) = 0. Fourier inversion, followed by Galois descent, gives ν′ ∈ Q[G_{N′}] with f̃ν′ = λ′.

Let π: G_{N′} → G_N be the projection. Then f̃(π(ν′) − μ) = 0, so ⟨g, μ⟩ = ⟨g, πν′⟩ = ⟨g∘π, ν′⟩ = ⟨f∗a, ν′⟩ = ⟨a, λ′⟩ ∈ Z. ∎

### Proof of sufficiency

**Step 1 (rational solution).** Apply (∗) to every rational multiple of μ ∈ ker f̃. This gives g ⊥ ker(f̃) in Q[G_N]. With respect to ⟨·,·⟩, convolution by f on Q^{G_N} is the transpose of multiplication by f̃ on Q[G_N]. So g = f∗b for some N-periodic b with values in Q. Let D be the denominator of b.

**Step 2 (local–global).** Fix a period N′. Integer N′-periodic solutions form the solution set of a finite linear system over Z that has a rational solution. By the Smith normal form, this system is solvable over Z iff it is solvable over Z_p for every prime p. For p ∤ D, b itself is a Z_p-solution of period N. So it suffices to show that for each p | D there is some s with a Z_p-valued solution of period p^s·N. Then take N′ = N·∏_{p|D} p^{s_p}; solutions of a smaller period inflate to solutions of period N′.

**Step 3 (pairing).** Fix p | D and write N = p^e m with p ∤ m. For s ≥ e, let Λ_s := Z_p[G_{p^s m}]. Let V_s be the set of Z_p-valued functions on G_{p^s m}; the pairing identifies V_s with Hom(Λ_s, Z_p). Convolution by f on V_s is the transpose of multiplication by f̃ on Λ_s.

*Lemma 1.* Let h ∈ V_s with h ∈ f∗(V_s⊗Q). For ν ∈ Λ_s with p^k ν = f̃μ, where μ ∈ Λ_s, set [h|ν] := p^{−k}⟨h,μ⟩ mod Z_p. This value is well defined. Moreover h ∈ f∗V_s iff [h|ν] = 0 for every ν ∈ T̂_s := {ν ∈ Λ_s : p^kν ∈ f̃Λ_s for some k}.

*Proof.* Well-definedness: suppose p^kν = f̃μ and p^{k′}ν = f̃μ′. Then p^{k′}μ − p^kμ′ ∈ ker f̃, and h ⊥ ker f̃. For "⇒": if h = f∗a, then ⟨h,μ⟩ = ⟨a, f̃μ⟩ = p^k⟨a,ν⟩. For "⇐": let A be the matrix of f̃ and write A = U·diag(d_i)·W with U, W invertible over Z_p. The image of Aᵀ is Wᵀ·diag(d_i)·Z_p^n. With g′ := W^{−T}h and μ′ := Wμ, the condition applied to μ′ = e_i gives d_i | g′_i. Rational solvability gives g′_i = 0 wherever d_i = 0. ∎

*Lemma 2 (inflation).* Let π: Λ_s → Λ_e be the projection. Then [h∘π | ν]_s = [h | π(ν)]_e. (Apply π to p^kν = f̃μ.)

Hence a Z_p-solution of period p^s m exists iff [g|·]_e vanishes on π(T̂_s). The groups π(T̂_s) ⊂ T̂_e form a decreasing chain, and T̂_e/f̃Λ_e is finite, so the chain stabilizes. Therefore:

> **A Z_p-solution of some period p^s m exists ⟺ [g|·]_e vanishes on U_e := ∩_s π(T̂_s).**

**Step 4 (Iwasawa algebra).** Let Λ := lim Λ_s = Z_p[[Z_p^d]] ⊗ Z_p[(Z/m)^d]. This is a finite product of rings O_i[[X₁,…,X_d]] with O_i unramified over Z_p, so it is complete, semi-local, Noetherian and regular. Let ω_s be the kernel of Λ → Λ_s. Points of Λ are characters ξ = (p-part in the open unit polydisc) × (part in μ_m^d). Let Z_s := {ξ ∈ μ_{p^s m}^d : f̃(ξ)=0} and I_s := {λ ∈ Λ : λ(ξ)=0 for all ξ ∈ Z_s}.

*Lemma 3.* The preimage of T̂_s in Λ is I_s. Hence π(T̂_s) = (I_s + ω_e)/ω_e.

*Proof.* Λ_s[1/p] is semisimple, and its Fourier transform over Q̄_p is Q̄_p^{μ_{p^sm}^d}. So ν ∈ f̃Λ_s[1/p] iff ν vanishes on the zeros of f̃, and solvability descends to Q_p. ∎

*Lemma 4 (Chevalley–Krull).* Put J := ∩_s I_s. Then ∩_s (I_s + ω_e) = J + ω_e.

*Proof.* ⊇ is clear. Apply Chevalley's lemma to the complete local Noetherian factors of Λ/J: for each n, I_s ⊆ J + 𝔪ⁿ once s ≫ 0. So ∩_s(I_s+ω_e) ⊆ ∩_n (J + ω_e + 𝔪ⁿ). By Krull's intersection theorem, ideals of a Noetherian semi-local ring are closed in the 𝔪-adic topology, so the right side equals J + ω_e. ∎

*Lemma 5 (density).* J = 𝔍·Λ.

*Proof.* J is the vanishing ideal in Λ of Z_∞ := ∪_s Z_s. Every point of Z_∞ is a torsion point of V(f̃), so Z_∞ lies in the Λ-points of T_f. Work over O ⊇ Z_p containing the relevant roots of unity, and fix a torsion coset C = ζT ⊂ T_f. Choose a GL_d(Z) change of coordinates with T = {x_{r+1} = … = x_d = 1} and ζ_1 = … = ζ_r = 1. In the factor of Λ_O indexed by η ∈ μ_m^d, put x_j = η_j(1+X_j). Then x_j − ζ_j is a unit unless the prime-to-p part of ζ_j equals η_j. In that case it equals η_j·(X_j − (ζ_{j,p} − 1)).

So in each factor, I(C)·Λ_O is either the unit ideal or (X_j − c_j : j > r), whose quotient is O[[X₁…X_r]]. In the second case the coset's Λ-points in that disc are the points with X_j = c_j (j > r) and X₁,…,X_r arbitrary in the open disc. The points of Z_∞ among them include all points with X_i = ξ_i − 1, ξ_i ∈ μ_{p^∞} (i ≤ r).

A power series in O′[[X₁…X_r]] that vanishes on (μ_{p^∞}−1)^r is zero. This follows by induction on r, using the fact that a nonzero one-variable series has only finitely many zeros in the open disc (Weierstrass preparation). Hence I_Λ(Z_∞ ∩ C) = I(C)·Λ.

Intersecting over the finitely many cosets and using flatness of the completion R⊗Z_p → Λ gives J = (∩_C I(C))·Λ = 𝔍·Λ. The last step uses I_Z(T_f)⊗Z_p = I_{Z_p}(T_f), which holds by flatness and because the union is defined over Q. ∎

By Lemmas 3–5, **U_e = image of 𝔍 in Λ_e = 𝔍_N ⊗ Z_p**.

**Step 5.** Take λ ∈ 𝔍_N. Its image vanishes on μ_N^d ∩ V(f̃), so λ = f̃μ for some μ ∈ Q[G_N]. Then [g|λ]_e = ⟨g,μ⟩ mod Z_p, which is 0 by (∗). The pairing is Z_p-linear, so [g|·]_e vanishes on 𝔍_N⊗Z_p = U_e. Step 3 then gives a Z_p-solution for each p | D, and Step 2 finishes the proof. ∎

### Decidability of (∗)

1. Compute T_f. For d = 2 use Beukers–Smyth, *Cyclotomic points on curves* (2002). In general use Aliev–Smyth, *Solving algebraic equations in roots of unity*, Forum Math. 24 (2012), or Leroux (Math. Comp. 2012). Each component is a torsion coset {x^u = ζ^u : u ∈ L}.
2. Compute Z[x^±]-generators of 𝔍: take the Q-ideal of the union of Galois orbits of the binomial ideals (Gröbner bases over Q), then contract to Z[x^±] (Gröbner bases over Z).
3. 𝔍_N is the Z-span of the elements y·j_i (y ∈ G_N). The set M = {μ : f̃μ ∈ 𝔍_N} equals ker(f̃)⊗Q plus a computable lattice. Check that ⟨g,·⟩ vanishes on the kernel and is integral on the lattice generators.

All steps are finite. The proof does not bound the period it produces, because Chevalley's lemma is not effective. Decidability does not need that bound: once (∗) holds, a solution can be found by search.

### Sanity examples (worked by hand, no computation)

- d = 1, f = Σ_{j<p} δ_j (so f̃ ∝ Φ_p), g ≡ c, N = 1. The level-1 system pa = c needs p | c. Here 𝔍 = (Φ_p) and 𝔍_1 = pZ, so (∗) holds for every c. This is correct: any p-periodic a with sum c solves the equation. This is the tower effect that (∗) captures.
- d = 1, f = 2x − 1, g = (1,0) of period 2. V(f̃) has no torsion, so 𝔍 = R and (∗) reduces to level-2 solvability. That fails at p = 3. This is correct: the Fourier eigenvalue −3 forces a denominator 3 at every period, and no bounded solution exists either.
- f = 0: (∗) forces g = 0.

### Remarks and no-gos

- **Q1.12 reduction.** In every Zᵈ, "a bounded integer solution exists ⇒ a periodic one exists" is equivalent to "a bounded integer solution exists ⇒ (∗)". Averaging already supplies the rational part.
- **What the dilation lemma gives toward Q1.12.** GT Lemma 3.1 says f(x^r)∗a = g for r ≡ 1 mod q. Pairing a with p^Kλ = Σ f̃(x^r)ν_r exactly in R proves (∗) for λ ∈ Sat_p(f̃(x^r) : r ≡ 1 mod q). Over Q this ideal has zero set T_f, by the same torsion-coset argument applied to ξ^{1+qZ}. It is not radical in general: for f = (x−1)², 𝔍 = (x−1) but the dilation ideal is ((x−1)²). So any proof of Q1.12 must use boundedness beyond dilation (Følner averaging of first differences, as in GT §6). A counterexample in large d would need a bounded solution a that violates (∗) at some λ ∈ 𝔍 \ Sat(dilation ideal) + ω_N, which in turn needs non-reduced or embedded torsion structure in V(f̃).
- **Reusable lemma.** For any algebraic Zᵈ-module equation with periodic right-hand side, the p-adic tower obstruction is the dual of (𝔍 + ω_e)/ω_e, where 𝔍 is the vanishing ideal of the torsion closure. "Some level works" therefore reduces to a single-level test. This may transfer to the homoclinic/periodic-point questions of Schmidt and Lind–Schmidt for algebraic Zᵈ-actions.
- **No-go.** Wang compactness gives nothing here, and so does working mod p alone: over F_p every nonzero non-monomial f̃ in d ≥ 2 vanishes at prime-to-p torsion points, so mod-p periodic structure does not see the obstruction. The obstruction is integral (p-adic), not modular.

---


- **Transformers.** UHAT ⊆ AHAT with PEs is a five-line tie-break argument, but FO[Mon] ⊆ AHAT is already in Barceló et al., Thm 2. "SMAT ⊇ UHAT" is in Yang–Strobl–Chiang–Angluin (2412.09925). The unconditional "all regular TC⁰ languages are AHAT languages" needs AHAT to capture the A₅ word problem if TC⁰ = NC¹.
- **Lines in Rⁿ.** The naive Rⁿ analogue of Lutz–Stull Thm 5 using dim(a,b) is **false**. Take a = (a₁, λa₁) and b = (b₁, λb₁) with λ computable and a₁, b₁ random. Then the line lies in a computable plane, so dim ≤ 2 < 3. The correct form, using the direction dim(a), is pointwise effective Kakeya, which is stronger than Wang–Zahl.
- **ReLU MAX₆ and positional games.** Parked: there is no lever here.
