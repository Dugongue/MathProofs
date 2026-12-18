# Integral and rational tensor problems: decidable isomorphism, non-computable rank witnesses

## Headline

Over Q and over Z, tensor isomorphism is decidable in every format. For Q this was already proved by Sarkisyan in 1982, which closes the question left open in Grochow–Qiao Part I, Remark 3.4. Our new result is the other side of the boundary. In one fixed format, deciding "rank at most r" is Σ⁰₁-complete over Q (also over Z and over every ring of integers O_K). The same holds for the Waring rank, with coefficients, of rational cubic forms in a fixed number of variables. The undecidable instances form a single one-parameter family whose entries are polynomials in the parameter. As a consequence, the smallest witness height is bounded by a computable function for isomorphism, and is exponential in the cases we checked. For fixed-format rank and restriction, no computable function bounds it.

Status: informal write-up for review, not independently audited. The structural idea is Shitov's (the Z case at fixed r was noted by Shitov in 2025); new here are the fixed-format polynomial-family form, the rational and cubic-form cases (which use the Bhargava–Burungale theorem that Z is Diophantine in Q), and the computable versus non-computable witness-height dichotomy. Decidability of TI over Q is due to Sarkisyan (1982).

## Results

| # | Statement | Status |
|---|---|---|
| 0 | TI over Q, and every orbit problem of a rational representation of an explicit Q-group, is decidable, with a witness produced. This includes algebra isomorphism over Q, cubic and degree-d form equivalence over Q, and every GQ-complete problem over Q. It settles the question in Grochow–Qiao Part I, Remark 3.4 | PROVED (known: Sarkisyan 1982; recorded as a correction) |
| 1 | There are fixed n₁,n₂,n₃,r and T(c) ∈ Z[c]^{n₁×n₂×n₃} such that {c ∈ N : rank_Q T(c) ≤ r} is Σ⁰₁-complete. The same holds with Q replaced by Z or by O_K, each with its own family | PROVED (Q: uses Z Diophantine in Q; O_K: uses Koymans–Pagano) |
| 2 | There are a fixed N, a fixed r, and a cubic form f_c ∈ Z[c][X₁..X_N] such that {c : f_c = Σ_{i≤r} λ_i ℓ_i³ with λ_i ∈ Q and ℓ_i rational linear forms} is Σ⁰₁-complete | PROVED (uses Z Diophantine in Q) |
| 3 | Tensor restriction over Q, Z or O_K (does S restrict to T?) is undecidable already for one fixed pair of formats | PROVED (corollary of 1) |
| 4 | Witness-height dichotomy. For TI over Z and over Q, the maximal minimal witness height H_TI(s) is a computable function of the input size s. It is ≥ 2^{Ω(s^{1/3})} for ordinary rational TI, and ≥ 2^{Ω(s)} for a fixed-format integral orbit problem. For rank ≤ r in the format of Result 1, over Q or Z, the decomposition height is bounded by no computable function | PROVED |
| 5 | Smallest format or threshold r at which rank over Q becomes undecidable; decidability of rank_Q ≤ 3 | OPEN |

---

## 0. Rational tensor isomorphism is decidable (known)

**Statement.** Let G be an explicitly given linear algebraic group over Q, and let ρ be an explicitly given rational representation of G on Q^m. There is an algorithm which, given x,y ∈ Q^m, decides whether some g ∈ G(Q) has x·ρ(g) = y, and finds such a g when one exists. This is R. A. Sarkisyan, *Algorithmic questions for linear algebraic groups I*, Math. USSR Sb. 41 (1982), Theorem 4.1, building on Sarkisyan, *A problem of equality for Galois cohomology*, Algebra and Logic 19 (1980). Isomorphism of finite-dimensional Q-algebras is decidable by Sarkisyan, *… II*, Math. USSR Sb. 41 (1982), Theorem 8.1. We rely on these as quoted in M. Šimková, *Rational homotopy equivalence: an algorithmic approach*, arXiv 2512.21182, Theorem 4.3 and Corollary 4.4. We did not see the original papers.

**Consequence.** Ordinary d-tensor isomorphism over Q is the orbit problem for G = GL_{n₁}×…×GL_{n_d} on Q^{n₁}⊗…⊗Q^{n_d}, so it is decidable. Each problem that Grochow–Qiao prove TI-complete over Q is itself an orbit problem of this kind: algebra isomorphism, cubic form equivalence, alternating and symmetric matrix space isometry, and so on. Each is therefore decidable directly, with no reduction needed.

Grochow–Qiao, *On the complexity of isomorphism problems for tensors, groups, and polynomials I* (arXiv 1907.00309), Remark 3.4 says: "When the input is over Q and we ask for equivalence over Q, it is unknown whether these problems are even decidable." Sarkisyan's theorem answers this. Our own list of open problems should drop "TI over Q: decidability". The complexity question remains, and we know no elementary or primitive-recursive bound for Sarkisyan's procedure.

The mechanism is Galois cohomology. The transporter from x to y is a torsor under the stabiliser H. Because H¹(Q, GL_n) = 1, rational orbits inside one geometric orbit correspond to H¹(Q, H). Deciding whether a class in H¹(Q,H) is trivial is effective for every linear algebraic group: reduce to the identity component, then to the reductive quotient, then through simply connected groups (Kneser–Harder–Chernousov Hasse principle) to tori (Tate–Nakayama duality, finite Ш). This explains why isomorphism, unlike rank (Section 1), cannot encode Hilbert's tenth problem over Q, even though that problem is undecidable.

---

## 1. Fixed-format rank over Q, Z and O_K encodes every r.e. set

### Inputs

- **(M) Matiyasevich.** There is a fixed polynomial P ∈ Z[c, x₁,…,x_m] such that 𝒦 = {c ∈ N : ∃x ∈ N^m, P(c,x) = 0} is Σ⁰₁-complete. In particular 𝒦 is not recursive.
- **(BB) Bhargava–Burungale, arXiv 2611.16130** (treated as established). There is a fixed polynomial D ∈ Z[t, w₁,…,w_k] such that for t ∈ Q we have t ∈ Z ⟺ ∃w ∈ Q^k with D(t,w) = 0. Rational coefficients are cleared by scaling.
- **(KP) Koymans–Pagano** (Hilbert's tenth problem via additive combinatorics, 2024). For every number field K, Z is Diophantine in O_K.
- **(Sh) Shitov, *How hard is the tensor rank?*, arXiv 1611.01559.**
  - Definition 10 constructs an incomplete matrix B(F) from a finite family F of polynomials over a ring R.
  - Corollary 12: for every commutative ring S ⊇ R, B(F) has a completion of rank 3 over S iff F has a common zero in S.
  - Section 5 builds a tensor T(B) ∈ R^{H×H×{0,…,ℓ}}. Here ℓ is the number of unspecified (∗) entries of B. Slice 0 is B with each ∗ replaced by 0, and slice t is the matrix unit at the t-th ∗.
  - Lemmas 14–16: for every integral domain S ⊇ R, rank_S T(B) ≤ ℓ+3 iff B has a rank-3 completion over S.

### Theorem 1

Let 𝔖 be Z, Q or O_K. There are integers n₁,n₂,n₃,r and an array T(c) with entries in Z[c] such that

  {c ∈ N : rank_𝔖 T(c) ≤ r} = 𝒦.

In particular, rank ≤ r for n₁×n₂×n₃ tensors over 𝔖 with integer entries is undecidable.

### Proof

**Step 1: a parametrised system.** Put the parameter into a single linear equation. Introduce a new unknown y and set

  F_c = { P*(y, ·) , y − c },

where P* is a fixed polynomial with integer coefficients, independent of c, chosen as follows.

- For 𝔖 = Z: substitute x_j = Σ_{i=1}^4 s_{ji}², so P*(y,s) = P(y, Σ s_{1i}², …). By Lagrange's four-square theorem, F_c has a zero in Z iff c ∈ 𝒦.
- For 𝔖 = Q: also adjoin the equations D(s_{ji}, w_{ji}) = 0 for all j,i. These force every s_{ji} to be an integer. Joining them into one polynomial by a sum of squares is not needed, because Shitov's construction takes a finite family. F_c has a zero in Q iff c ∈ 𝒦.
- For O_K: do the same with the KP definition of Z in O_K.

In every case F_c = F⁰ ∪ {y − c}, where F⁰ is a fixed finite family in Z[y, z₁,…,z_N]. The parameter c occurs only as the constant term of y − c.

**Step 2: the shape of B(F_c) is constant for large c.** This is Lemma A below.

**Step 3.** For c ≥ c₀, the tensor T(B(F_c)) has the constant format |H|×|H|×(ℓ+1), and its entries are polynomials in c. By (Sh) Lemmas 14–16 and Corollary 12, with R = Z and S = 𝔖 (an integral domain containing Z), rank_𝔖 T ≤ ℓ+3 iff F_c has a zero in 𝔖, iff c ∈ 𝒦.

Replace c by c + c₀, which is a polynomial substitution. This gives T(c) with {c : rank ≤ r} = 𝒦 − c₀ := {c ∈ N : c + c₀ ∈ 𝒦}, where r = ℓ+3. The set 𝒦 − c₀ is Σ⁰₁-complete, because c ↦ c + c₀ many-one reduces 𝒦 − c₀ to 𝒦 and, up to the finitely many values below c₀, conversely. To get exactly 𝒦, run the construction with the Σ⁰₁-complete set 𝒦' = {c + c₀ : c ∈ 𝒦}. It is Diophantine via P(c − c₀, x) together with "c − c₀ ∈ N", which four squares express. ∎

### Lemma A (shape stabilisation)

There is a computable c₀ such that for all integers c ≥ c₀ the following hold:

- the index set H of B(F_c) is in a fixed bijection with a set H_formal;
- the set of ∗-positions is fixed;
- every specified entry is the evaluation at c of a fixed polynomial in Z[c].

### Proof of Lemma A

Run Shitov's construction formally over the ring R' = Z[γ], with γ an indeterminate standing for c. The label set is

  Λ_formal = Λ(F⁰) ∪ Λ(y − γ) ∪ {±z_i, ±y},

where Λ(y − γ) = {±1, ±γ, ±y, 0, ±(y − γ)}. Every element is a polynomial of degree at most 1 in γ.

**(i) Labels stay distinct.** Specialising γ ↦ c can merge two formal labels only if their difference, a nonzero element of Z[γ][y,z] of γ-degree ≤ 1, vanishes at γ = c. Each nonzero difference has a nonzero coefficient that is a polynomial of degree ≤ 1 in γ, so it vanishes for at most one c. There are finitely many pairs, so for c beyond a computable bound the specialisation is injective on Λ_formal.

**(ii) H is fixed.** H is the set of triples having a coordinate equal to ±1. This set is fixed by (i): the only constants that depend on γ are ±γ, which differ from ±1 once c ≥ 2.

**(iii) Constancy of ψ is fixed.** For u,v ∈ H, ψ(u,v) = u·v ∈ Z[γ][y,z] has γ-degree ≤ 2. "ψ(u,v) is constant" means every non-constant coefficient vanishes. Each such coefficient is a polynomial in γ that is either identically zero or has at most two roots. So for large c, ψ(u,v)|_{γ=c} is constant iff ψ(u,v) is constant in Z[γ][y,z].

**(iv) Membership in F_c is fixed.** Similarly, "ψ(u,v) = f for some f ∈ F_c" is, coefficientwise, either an identity in γ or true for finitely many c.

**Conclusion.** Let c₀ exceed every root and bound found in (i)–(iv). For c ≥ c₀ the three-way classification of each entry of B(F_c) is the formal one: constant entry, zero entry (ψ ∈ F_c), or ∗. The constant entries are ψ(u,v) ∈ Z[γ] evaluated at c. ∎

**Remark.** For Z with a fixed threshold r, the conclusion was observed informally in Shitov, *Several remarks on tensor rank computation*, Pacific J. Math. 334 (2025), Remark 3.4, using bounded-variable universal Diophantine polynomials and r of order 10¹⁰. Fixed r implies fixed format: after Gaussian elimination, rank ≤ r reduces to (r+1)×(r+1)×(r+1) blocks. The cases new here are Q and O_K, and the formulation as one fixed format with one polynomial family whose sublevel set is exactly a complete r.e. set. Over R and C, rank ≤ r for fixed format is decidable (Tarski). So among fields used in practice, Q is the first where fixed-format rank is undecidable. Q also has decidable isomorphism (Result 0).

---

## 2. Waring rank of rational cubic forms in a fixed number of variables

**Input (Sh, Section 6).** For a tensor T ∈ F^{n×n×n} over a field F with |F| ≥ 9, Shitov builds a symmetric tensor 𝒯(S(T)) ∈ F^{H'×H'×H'} with |H'| = 3n + 3n(n+1)/2 (Definitions 17–18), and proves equation (3):

  srank_F 𝒯(S(T)) = rank_F T + 4.5(n² + n).

The construction copies the entries of T into fixed positions and adds fixed 0/1 unit slices. Here srank_F means the least s such that 𝒯 lies in the span of s tensors v⊗v⊗v with v ∈ F^{H'}.

**Theorem 2.** Take T(c) from Theorem 1 for 𝔖 = Q, padded with zero slices to n×n×n. Padding does not change rank. Let f_c be the cubic form of the symmetric tensor 𝒯(S(T(c))) in N = |H'| variables; this is a bijection in characteristic 0. Then f_c ∈ Z[c][X₁,…,X_N], and

  {c : f_c = Σ_{i=1}^{r+4.5(n²+n)} λ_i ℓ_i³ with λ_i ∈ Q, ℓ_i ∈ Q[X] linear} = 𝒦

up to the shift handled as in Theorem 1.

**Proof.** Apply (3) with F = Q, which has |Q| ≥ 9. Under the correspondence f ↔ symmetric tensor, symmetric rank over Q is exactly the least number of terms λ ℓ³. Each λ_i is needed because Q has no cube roots in general. The entries of 𝒯(S(T(c))) are entries of T(c) or constants, so they are polynomials in c, and the number of variables N is fixed. ∎

A plain sum of cubes, without the λ_i, is a different and open question. Over Q we have λℓ³ = λ(ℓ)³, and λ is a sum of three rational cubes (Ryley), but the resulting rank shift is not uniform, so we do not claim that version.

---

## 3. Restriction is undecidable in fixed formats

A tensor T has rank ≤ r over 𝔖 iff the unit tensor ⟨r⟩ = Σ_{i≤r} e_i⊗e_i⊗e_i restricts to T. That is, T = (A⊗B⊗C)⟨r⟩ for some matrices A, B, C over 𝔖, not necessarily invertible.

**Corollary 3.** For the fixed formats r×r×r and n₁×n₂×n₃ of Theorem 1, deciding whether ⟨r⟩ restricts to a given integer tensor is undecidable over Q, Z and O_K. By Result 0 and Grunewald–Segal (Annals 1980), the corresponding group-orbit problem, isomorphism, is decidable over Q and Z. ∎

---

## 4. Witness-height dichotomy

### Definitions

The *height* of a rational matrix or tuple is the largest bit length of an entry written in lowest terms. For a decision problem Π with explicit witnesses, define H_Π(s) as the maximum, over YES-instances of bit size ≤ s, of the minimum height of a witness.

- For TI the witnesses are isomorphism triples (A,B,C).
- For rank ≤ r they are the r triples of vectors in a decomposition.

### Theorem 4

(a) For TI over Q and over Z, in any format and also uniformly over all formats, H_TI is a computable function.

(b) For ordinary TI over Q, H_TI(s) ≥ 2^{Ω(s^{1/3})}. For integral equivalence of binary quadratic forms, a fixed-format GL₂(Z) orbit problem, H(s) ≥ 2^{Ω(s)}.

(c) Fix the format and r from Theorem 1 with 𝔖 = Q or Z. For every computable f, H_rank(s) > f(s) for infinitely many s.

### Proof

**(a)** Compute H_TI(s) as follows. List the finitely many instances of size ≤ s. Decide each one: over Q by Result 0, over Z by Grunewald–Segal's algorithm for the arithmetic group GL_{n₁}(Z)×GL_{n₂}(Z)×GL_{n₃}(Z). For each YES-instance, enumerate candidate triples by increasing height and check each by exact arithmetic. This search halts because a witness exists. Return the largest minimal height found.

**(b) Rational ordinary TI.** We use the repository note RationalWitnessHeight in HigherOrderUniversality, statement "every isotopy … output-side matrix S has a coefficient of bit length at least 2^{n−1}". The two tensors are the multiplication tensors of A₁ and A₂ there. They have side O(n) and entries bounded independently of n, so the input size is s = Θ(n³). Hence H ≥ 2^{n−1} = 2^{Ω(s^{1/3})}.

We re-checked the key steps of that note:
- the only rank-one lines are the coordinate squares;
- hence the transporter is monomial;
- the scalar recursion gives s_{x_n}/s_u = (c/c')^{2^n};
- a unital algebra isomorphism is recovered from an isotopy via w = S(1).

We found no error.

**(b) Integral binary forms.** We use the repository note IntegralWitnessHeight in HigherOrderUniversality. The forms x² − 2M²y² and M²x² − 2y² with M = 3^n have input size O(n). Every integral isometry between them has an entry of bit length Ω(3^n). So H ≥ 2^{Ω(s)} for this fixed-format integral orbit problem, which is decidable by Grunewald–Segal. That note also carries the bound over to cup-product cubics, which are fixed-format symmetric 3×3×3 tensors under the diagonal GL₃(Z) action. We do not claim the bound for ordinary three-group integral TI in fixed format.

**(c)** Suppose H_rank(s) ≤ f(s) for all large s, with f computable. Then rank ≤ r is decidable: search all decompositions of height ≤ f(s), a finite set, and check each. That contradicts Theorem 1. ∎

**Reading.** For integral and rational tensors, isomorphism has witnesses that are exponentially large in the worst case but computably bounded. Rank and restriction in a single fixed format have witnesses that no computable function bounds. Both kinds of witness are explicit. The dividing line is group action versus semigroup action: orbit problems are controlled by Galois cohomology or reduction theory, while semigroup problems encode Hilbert's tenth problem.

---

## What is new relative to the sources

- **Result 0.** Not new: it is Sarkisyan 1982. New here is pointing out that it settles Grochow–Qiao I, Remark 3.4, and our own entry "TI over Q decidability".
- **Result 1.** New for Q and O_K; Z at fixed r is in Shitov 2025, Remark 3.4. New in every case: one fixed format, one polynomial family in c, and the sublevel set equal to a complete r.e. set (Lemma A).
- **Result 2.** New: undecidability of rational Waring rank, with coefficients, for cubic forms in a fixed number of variables. Shitov 2016 gives only NP-hardness of symmetric rank over Q.
- **Result 3.** New as stated: undecidable restriction against decidable isomorphism at fixed formats, over Q and Z.
- **Result 4.** New: the computable versus non-computable witness-height dichotomy, combining Results 0–1 with the repository notes RationalWitnessHeight and IntegralWitnessHeight.

## Enumeration-only data

None. No programs were run.

## Open questions

1. What is the least r, and the least format, for which rank ≤ r over Q is undecidable? Is rank_Q ≤ 3 decidable? For 3×3×3 tensors, generic rank-3 decompositions are unique, which makes this case plausible to decide by Galois descent. Non-identifiable loci bring in genuine Diophantine sets.
2. Does Sarkisyan's algorithm, or any algorithm for TI over Q, run in elementary time? Is H_TI over Q bounded by 2^{2^{poly(s)}}?
3. Is ordinary integral TI in a fixed format witness-exponential, extending Result 4(b) from the diagonal action to three independent groups?
4. Is fixed-format border rank over Q, defined by Q-rational one-parameter degenerations, undecidable?
5. Decidability of TI over Q(t) and over F_q(t), where Hilbert's tenth problem is undecidable. The stabiliser torsor argument behind Result 0 does not obviously extend.
