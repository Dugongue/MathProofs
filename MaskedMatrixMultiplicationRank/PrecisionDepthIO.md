# S3: precision and locality axes of bilinear-algorithm synthesis (2026-12-05)

> **Later corrections.**
> - **T1 is prior art.** NP-hardness at bounded coefficients already follows from Håstad's Lemma 2 with Hillar–Lim, even with B = 1 ([AuditOfPrecisionResults](AuditOfPrecisionResults.md)). The NP-membership step has a repairable gap.
> - T4 holds after the fix to step 5 given in the audit (ε = 2^{-(p+c)/g}); the bound is tight for W.


Pure maths, no computation. Papers read:
- Shitov, *How hard is the tensor rank?*, arXiv 1611.01559: Thm 2, Thm 3, Cor 4, Cor 5, Obs 8, Lemmas 11, 13–16. Read in source.
- Bläser–Ikenmeyer–Lysikov–Pandey–Schreyer (BILPS), arXiv 1911.02534: introduction, pp. 1–3. Read in source.
- Bläser–Ikenmeyer–Jindal–Lysikov (BIJL18), ECCC TR18-064: Thm 3 statement (border completion rank NP-hard over any field). Statement read, proof not read.
- Schaefer–Cardinal–Miltzow, *The ∃R compendium*, arXiv 2407.18006: §2.1, Lemma 2.9 (Bürgisser–Cucker H-elimination), entries A17, A26, A28, A37. Read in source. The original Bürgisser–Cucker 2009 was not read.
- Papp–Wattenhofer, arXiv 2005.08609: oneshot red-blue pebbling is in NP and NP-hard; Demaine–Liu base red-blue pebbling is PSPACE-complete (as cited there). Read in source.
- Hackbusch, *A note on nonclosed tensor formats*, Vietnam J. Math. 48 (2020) 621–631: §4. Read in source.
- Hackbusch, *Minimal divergence for border rank-2 tensor approximation*, LAMA 70 (2022), and the 2024 MIS preprint on border rank 3. Search abstracts only.
- [mem] = cited from memory, not read: Alder (algebraic = topological border rank over C); Bochnak–Coste–Roy (curve selection; Puiseux expansion at infinity of one-variable semialgebraic functions); van den Dries 1985 (decidability of (R,<,+,·,2^Z)); Koiran–Cosnard–Garzon 1994 (PAM reachability).

Earlier repository results checked first ([PhaseDiagramsOfTensorProblems](https://github.com/Dugongue/MathProofs/tree/main/PhaseDiagramsOfTensorProblems)): rank is FPT in r over F_q, R, C, and border rank over F_q is decidable via Anscombe–Fehm. The public repository has no hit for "border rank", "precision exponent", "pebbl" or "Bini" in `*.md` files.

Notation. T is a 3-tensor with rational entries. R_K is rank and R̲_K is border rank. R_h(T) ≤ r means that Σ_{i≤r} a_i(ε)⊗b_i(ε)⊗c_i(ε) = ε^h T + O(ε^{h+1}) over K[ε]; this is a Bini APA of error degree h. ‖·‖ is the entrywise max norm.

---

## 0. The tally correction (S3-c11)

The proposed barrier needs one qualifier.
- **Unary n.** L = {(1^n, r) : R(⟨n,n,n⟩) ≤ r} is polynomial-time equivalent to the tally set {1^n 0 1^r : r ≥ R(⟨n,n,n⟩)}, because R(⟨n,n,n⟩) ≤ n³ makes every r > n³ a trivial yes. By Mahaney, L NP-complete implies P = NP.
- **Binary n.** The language is not sparse. NP-membership fails, since a witness has size about n² = 2^{2|n|}. The natural class is NE/NEXP, and NEXP-hardness of such a succinct family is not barred by Mahaney.
- Consequence: the phase diagram must be built on structured input families, which is what follows.

---

## 1. Precision axis, exact side: hardness does not move (S3-c5, PROVED)

**Theorem 1.** Let Z ⊆ S ⊆ C be a ring and B ≥ 192. Let BRank_S(B) be the problem: given (T, r), are there a_i, b_i, c_i ∈ S^n with all entries of absolute value ≤ B and Σ_{i≤r} a_i⊗b_i⊗c_i = T?
1. BRank_S(B) is NP-hard, via one instance family that does not depend on S or B.
2. For S = Z, and for S = 2^{-β}Z (fixed-point with β fractional bits), BRank_S(B) with B in binary is NP-complete.
3. With B = ∞, rank over Z is RE-complete.
4. With B = ∞: rank over R is ∃R-complete; rank over C is equivalent to ETh(C) (Hilbert's Nullstellensatz); rank over Q is equivalent to H10(Q), whose decidability is open.

**Proof.**

Hardness, step 1. Given a 3-CNF φ, let F_φ be Shitov's system (Obs. 8): y_i² − y_i = 0 for each variable, and for each clause y_i + y_j + y_k − y_iy_j − y_iy_k − y_jy_k + y_iy_jy_k − 1 = 0 (or y_u + y_v − 1 = 0). Every coefficient is in {0, ±1}. Over C the first equations force y ∈ {0,1}^n, so F_φ has a complex solution iff φ is satisfiable.

Hardness, step 2. Let T = T(B(F_φ)) and r = ℓ + 3 be Shitov's tensor (Thm 2, §5). It is computed in polynomial time and is independent of S.
- **φ unsatisfiable.** F_φ has no solution in C, so R_C(T) > r by Thm 2 with S = C. Hence there is no decomposition of length r over any ring S ⊆ C, with or without a bound.
- **φ satisfiable.** Take the Boolean solution ξ. Lemma 15 writes T = B₀ + Σ_t S_t.
  - B₀ = W(ξ)⊗e₀ = Σ_{j≤3} u_j⊗u_j⊗e₀, where u_j is row j of U(ξ).
  - The entries of U(ξ) are values at ξ of the elements of Shitov's set Σ(F): ±1, ±α, ±(partial monomials), ±(partial sums of f), ±x_i. At a Boolean point with coefficients α ∈ {±1} and at most 8 monomials per polynomial, each has absolute value ≤ 8.
  - S_t = e_{i_t}⊗e_{j_t}⊗(e_t − W(ξ)(i_t|j_t) e₀). Its entries are bounded by |W(ξ)| ≤ 3·8² = 192.
  - So the yes-witness lies in Z with entries ≤ 192.

Membership. For S = Z or 2^{-β}Z with entries ≤ B, a witness has r·Σn_j·O(log B + β) bits. Here r ≤ n₁n₂ without loss of generality, since the rank never exceeds that. So the problem is in NP.

RE-completeness. Rank over Z is c.e. by search. It is RE-hard by Shitov Cor 4: H10 reduces to it via Thm 2.

Item 4. Shitov Thm 3 with S = R, C, Q gives these equivalences; "R ∃R-complete" is compendium A26. ∎

**Reading.** On the exact side the precision slider never moves the hardness boundary. The same tensors are hard at every precision b = log B ≥ 8 and in every coefficient ring between Z and C. Precision moves only the upper bound:
- NP for any finite b;
- RE-complete for b = ∞ over Z;
- ∃R for b = ∞ over R.

**Weakest step.** The entry bound 192 is my own arithmetic on Shitov's construction; any polynomial bound gives the same theorem. The tensor itself is Shitov's.

---

## 2. Border rank placement (S3-c1, S3-c2, S3-c3)

**Theorem 2 (PROVED; essentially known).** For rational T, with r in the input, R̲_C(T) ≤ r is in ∃R. So is R̲_R(T) ≤ r, where Euclidean and algebraic border rank over R coincide.

**Proof.**
1. Let φ_r(x) = Σ_{i≤r} a_i⊗b_i⊗c_i, a polynomial map on R^N (for C, on R^{2N} via real and imaginary parts). Over C, Zariski closure equals Euclidean closure for the constructible set im φ_r. Algebraic border rank equals topological border rank over C (Alder [mem]).
2. Over R: if T lies in the Euclidean closure of the semialgebraic set im φ_r, curve selection gives a Nash curve in im φ_r tending to T. Its Puiseux expansion, with ε = t^{1/q}, gives factors in R((ε)) whose sum is T + O(ε). Multiplying by ε^{3N} and truncating gives an R[ε]-APA. The converse is immediate. [BCR, mem]
3. Then T ∈ cl(im φ_r) ⇔ (Hδ>0)(∃x) ‖φ_r(x) − T‖² < δ. Here "for all δ > 0" and "for all sufficiently small δ" agree, because the inner condition is monotone in δ.
4. Bürgisser–Cucker (compendium Lemma 2.9) eliminate a leading H-quantifier in polynomial time and preserve the quantifier pattern. This gives an existential formula. ∎

Prior art. BILPS show that orbit-closure containment is ∃R-complete (compendium A28), and border rank is the case t' = unit tensor ⟨r⟩. Theorem 2 is therefore a direct corollary of known results. It is included here for the diagram.

**Hardness: OPEN.** BILPS p. 1 and compendium A26 (2024) both say the complexity of border rank is unknown.

**S3-c1 KILLED: Shitov's family does not transfer to border rank.**
- The rank lower bound rests on Ja'Ja'–Derksen: rank T = ℓ + min_V rank(S₀ − V) when ℓ slices are independent matrix units.
- Its border analogue is false. Take S₀ = [[0,1],[1,0]] with the single matrix-unit slice E₁₁. Then min_λ rank [[λ,1],[1,0]] = 2, so the rank is 3. But the slice span is {[[a,b],[b,0]]}, which is W, and W has border rank 2.
- So Shitov's no-instances may have border rank ≤ ℓ + 3.

**Structured border hardness does exist.** BIJL18 Thm 3: over any field, border completion rank (closure of {A₀ + Σλ_iA_i of rank ≤ r}) is NP-hard. On the border face, the masked/partial-matrix family is therefore the honest NP-hard family, while general border rank is open.

**Theorem 3 (S3-c3, PROVED; small extension of an earlier repository result).** For fixed r, R̲_C ≤ r and Euclidean R̲_R ≤ r are decidable in polynomial time.
- R̲(T) ≤ r forces every flattening to have rank ≤ r.
- Projecting each mode onto its flattening image is a restriction, and including back is another restriction. So T and its r×r×r core have equal border rank.
- σ_r ⊂ C^{r×r×r} is a fixed variety defined over Q (elimination). Its real counterpart, the closure of a Q-semialgebraic set, is a fixed Q-semialgebraic set.
- Evaluating the fixed defining conditions on a rational core takes polynomial time. ∎
- So any hardness of border rank lives only at r = ω, exactly as for rank.

**Fixed-degree APA (S3-c4, OPEN).**
- R_h(T) ≤ r is a polynomial system of size poly(n, r, h), so it is in ETh(K): ∃R for R, HN for C.
- h = 0 is NP-hard (Shitov Cor 5).
- For each fixed h ≥ 1, NP-hardness is OPEN; the Derksen route dies by S3-c1.

**Over F_q:** border rank is decidable (earlier repository result, via Anscombe–Fehm). **Over Z or Q:** decidability of algebraic border rank is not settled here.

---

## 3. Precision exponent: the honest "boundary shift" (S3-c6, S3-c7, S3-c8)

Let K_B = {Σ_{i≤r} a_i⊗b_i⊗c_i : entries of a_i, b_i, c_i real with |·| ≤ B}; work over C by passing to real and imaginary parts. Let A(T, r, b, p) mean dist(T, K_{2^b}) ≤ 2^{-p}, and b_min(p) = min{b : A(T,r,b,p)}.

**Theorem 4 (PROVED).** Exactly one of the following holds.
- (i) R(T) ≤ r. Then b_min(p) = O(1).
- (ii) R̲(T) ≤ r < R(T). Then b_min(p) = κp + O(1) for a rational κ = κ(T,r) > 0.
- (iii) R̲(T) > r. Then A fails for all p > p₀(T) and every b.

Moreover, if Σ a_i(ε)⊗b_i(ε)⊗c_i(ε) = ε^h T + ε^{h+g}E(ε) with E(0) ≠ 0, then κ ≤ h/(3g).

**Proof.**
1. f(B) = dist(T, K_B) is a one-variable semialgebraic, nonincreasing function. Each K_B is compact.
2. If f(B₀) = 0 for some B₀, then T ∈ K_{B₀}, which is case (i). Conversely, (i) gives f(B₀) = 0 for B₀ = the maximal entry of an exact decomposition.
3. If f(B) > 0 for all B and f → 0, then T lies in the closure of the rank-≤ r set without being in it, which is case (ii) (Theorem 2, step 2). In that case f(B) = cB^{-α}(1 + o(1)) with α ∈ Q_{>0} (Puiseux at infinity [BCR, mem]). Solving f(2^b) ≤ 2^{-p} gives b_min = p/α + O(1).
4. If f stays above a positive limit, T is outside the closure, which is case (iii).
5. Bound on κ. Put ε = 2^{-(p+c)} and scale each factor by ε^{-h/3}. The entries are ≤ M ε^{-h/3} and the error is ≤ M' ε^g. Choosing c makes the error ≤ 2^{-p}, so b ≤ (h/(3g))p + O(1). ∎

**κ(W,2) = 1/6 (S3-c8; PROVED, not new).** W = e₁e₁e₂ + e₁e₂e₁ + e₂e₁e₁.
- **Upper bound.** [(e₁+te₂)^{⊗3} − (e₁−te₂)^{⊗3}]/(2t) = W + t²e₂^{⊗3}. With balanced factors, the entries are B ≈ (2t)^{-1/3} and the error is t² ≈ B^{-6}/4.
- **Lower bound.** Let S = Σ_{i=1,2} u_i⊗v_i⊗w_i with ‖S − W‖ ≤ δ ≤ δ₀.
  - The mode-3 slices satisfy S₁ ≈ X = [[0,1],[1,0]] and S₂ ≈ Y = E₁₁, each within 2δ. So S₁ is invertible, which forces w_{11}, w_{21} ≠ 0.
  - M = S₁^{-1}S₂ is within Cδ of XY = [[0,0],[1,0]]. So tr M and det M are both O(δ), and the eigenvalues λ_i = w_{i2}/w_{i1} have |λ_i| ≤ C'√δ.
  - λ₁ ≠ λ₂: if they were equal, M would be scalar, since M is diagonalizable as V^{-T}ΛV^T.
  - Eliminating the second term gives w_{11}u₁v₁^T = (λ₂S₁ − S₂)/(λ₂ − λ₁). Its norm is ≥ (1 − O(√δ))/(2C'√δ).
  - So some rank-one term has norm ≥ cδ^{-1/2}, i.e. entries B ≥ c'δ^{-1/6}.
  - The argument works verbatim over C. ∎
- This is Hackbusch's 2020 question (§4.1.1: is the central-difference rate optimal for W?). He proved it himself in LAMA 70 (2022), and proved ε^{-1/3} for border rank 3 in a 2024 preprint. **So S3-c8 is prior art.** The proof above is independent and short.
- **S3-c7 KILLED.** κ is not h/3: W has h = 1 and κ = 1/6 < 1/3. The gap g matters.

**S3-c9 Gap membership (PROVED) and hardness (CONDITIONAL).** GapApprox(T, r, b, p), with b and p in unary:
- YES if A(T, r, b, p+1); NO if not A(T, r, b+1, p).
- **In NP.** Round each coefficient to the grid 2^{-q} with q = 2b + p + ⌈log₂ 6r⌉ + 1. Each rank-one term moves by ≤ 3·2^{2b+1}·2^{-q}, so the r terms together move by ≤ 2^{-p-1}. The total error is then ≤ 2^{-p}, and the entries are ≤ 2^{b+1}. The witness has poly(n, r, b, p) bits.
- So finite precision moves the membership side from ∃R (exact over R) down to NP. This is the precise sense in which the concept's "boundary shift" is real.
- **Hardness of the gap version.** CONDITIONAL on a robust Shitov reduction: an approximate, bounded-coefficient decomposition must yield an approximate solution of F_φ. Approximate Boolean solutions of F_φ with bounded entries round to exact ones, so the system side is robust. The tensor side (Lemmas 11, 13, 16: exact orthogonality and linear dependence) is not proved robust.
- With p in binary the gap is irrelevant: A(T, r, log 192, p = 2^{poly}) is NP-hard by Theorem 1 plus the Vorobjov–Grigoriev separation bound (compendium §2.1), and A with b, p in binary is in ∃R (2^{-p} is built by repeated squaring).

---

## 4. Undecidability on the precision axis (S3-c10: concept claim KILLED; decidability PROVED)

**Theorem 5.** Fix any of the following precision models, a straight-line shape bound (≤ r products and ≤ L additions), an input domain and an error tolerance. Then "is there a solver in the class correct on all inputs?" is decidable.
- (a) Fixed-point numbers with bounded range. The model is finite, so the problem is decidable and in NP when everything is in unary.
- (b) Exact real or complex coefficients. The question is a ∃∀ sentence over (R, +, ·, <) (Tarski); it is in ∃R when correctness is the tensor identity.
- (c) b-bit-mantissa floating point with unbounded exponent and round-to-nearest. The float set {m·2^e : |m| < 2^b, e ∈ Z} and the rounding map (∃y ∈ F ∀z ∈ F, |x − y| ≤ |x − z|, plus the tie rule) are definable in (R, <, +, ·, 2^Z). That theory is decidable (van den Dries 1985 [mem]).

**Proof.** In each case the synthesis question is a single sentence of a decidable theory. The shape bound makes the program a finite object with parameters. ∎

**Where undecidability does occur.**
- (i) Unbounded integrality: S = Z, B = ∞ is RE-complete (Theorem 1). This is the ring axis, not the precision axis.
- (ii) Unbounded iteration: reachability for piecewise-affine maps in dimension 2 is undecidable (Koiran–Cosnard–Garzon [mem]). That is verification of a fixed iterated map, not finite synthesis; with a bounded number of steps, PAM reachability is semilinear and decidable.

So "low precision ⇒ undecidable" is false for finite synthesis.

---

## 5. Depth and I/O axes (S3-c12 to S3-c15)

**Depth (unbounded fan-in): KILLED as an axis.** Every bilinear algorithm is depth 3: linear, product, linear.

**Theorem 6 (fan-in 2; PROVED).** A rank-r bilinear algorithm has depth ≤ d iff max(⌈log₂ max|supp a_i|⌉, ⌈log₂ max|supp b_i|⌉) + 1 + ⌈log₂ max_k |supp C_{k,·}|⌉ ≤ d. Here C is the r-column output matrix whose columns are the c_i.
- **Proof.** A fan-in-2 sum of s terms needs depth exactly ⌈log₂ s⌉; scalars are free. ∎
- **Hardness.** "Rank ≤ r and depth ≤ d" is NP-hard for d ≥ d₀(T) = 2⌈log₂(n·r)⌉ + 1, since every support is at most n or r. The Shitov family meets this bound.
- **Constant d.** This is constant-support rank. OPEN; s = 1 is in P, since the rank then equals the support size.

**I/O axis (PROVED except where marked).** SYN(T, r, M, Q) asks: is there a rank-≤ r algorithm with fan-in-2 additions and a red-blue pebbling with M red pebbles and ≤ Q I/O? Coefficients are over F_q or bounded Z.
- **Oneshot (no recomputation).** NP-complete for M ≥ 3 and Q ≥ Q₀(T) = 3·(number of DAG nodes of the Shitov witness).
  - Membership: guess the algorithm and the schedule; oneshot schedules are polynomial (Papp–Wattenhofer, §3).
  - Hardness: Shitov's yes-witnesses meet the bounds with the naive load–compute–store schedule, and no-instances fail rank.
- **With recomputation.** In PSPACE: NP^{PSPACE} = PSPACE, and red-blue pebbling is in PSPACE (Demaine–Liu). PSPACE-hardness is OPEN. Bilinear DAGs are 3-layer modulo addition trees, while Demaine–Liu's gadgets need deep DAGs.
- **Over Z with B = ∞.** RE-complete under the same up-cone conditions.

**Up-cone law (replaces "triple points"; PROVED).**
- One instance family (Shitov's, from 3-SAT or from H10) is hard at every point of the cone B ≥ 192, d ≥ d₀, M ≥ 3, Q ≥ Q₀.
- Its yes-witnesses satisfy all the secondary constraints, and its no-instances fail the rank constraint alone.
- Hence, within the cone, the cells of the (R, b, d/Q) diagram differ only in their upper bound:
  - NP-complete: finite b, oneshot or Q = ∞;
  - NP-hard, in PSPACE: finite b, recomputation;
  - ∃R-complete: exact over R;
  - ETh(C): exact over C;
  - RE-complete: exact over Z.
- A "triple point" exists only as a meeting of three membership classes, over Z: NP-c (b < ∞, oneshot), NP-hard ⊆ PSPACE (b < ∞, recomputation), RE-c (b = ∞).
- No point has three distinct hardness phases. Outside the cone (B < 192, constant d, Q < Q₀) the diagram is OPEN.
- The general padding/up-cone principle is already in [ComplexityPhaseDiagrams](https://github.com/Dugongue/MathProofs/tree/main/ComplexityPhaseDiagrams). The new content is the instantiation on the precision, depth and I/O axes, with one family.

---

## Novelty and weakest steps

- **Theorem 1.** New as stated: the precision-independence of rank hardness, with an explicit bound of 192. It is a direct reading of Shitov. Weakest step: my bound arithmetic.
- **Theorem 2.** Corollary of BILPS and Bürgisser–Cucker; not new.
- **Theorem 3.** Easy extension of an earlier repository result.
- **Theorem 4.** Trichotomy with rational κ and the h/(3g) bound. Not found in the literature; Hackbusch treats r = 2, 3 rates. Weakest step: Puiseux at infinity, cited [mem], standard.
- **κ(W,2).** Prior art (Hackbusch 2022).
- **Theorem 5(c).** Rests on van den Dries [mem], not read.
- **Gap hardness.** CONDITIONAL on a robust Shitov reduction.
- **Open:** fixed-h APA hardness; border-rank hardness; PSPACE-hardness with recomputation; constant-depth rank.
