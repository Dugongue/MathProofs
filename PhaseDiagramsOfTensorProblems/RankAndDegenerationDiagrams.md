# Phase diagrams of tensor rank, border rank and degeneration

**Summary.** We treat tensor rank problems as points of a parameter space with these knobs:
- tensor order t;
- the rank bound r, either fixed or part of the input;
- the ground field K;
- the notion of rank: exact, border, or asymptotic.

We then apply the general laws of complexity phase diagrams to this space: monotonicity along padding axes, finite bases over well-quasi-orders, slice determination of algebraic boundaries, and the impossibility of critical points for discrete labels. The main findings are as follows.
- Over finite fields, the reals and the complex numbers, the hard phase of rank is the single corner "order 3, rank bound in the input". Every fixed rank bound is fixed-parameter tractable.
- On 2×2×2 tensors, one order parameter controls all three notions of rank: the square class of Cayley's hyperdeterminant. Exact rank cuts at "nonzero square", border rank at "square", and asymptotic rank does not see it at all.
- Asymptotic rank is independent of the field.
- More strongly, the asymptotic restriction preorder over K cannot see anything that becomes trivial over the algebraic closure. Every Galois twist is invisible to the asymptotic spectrum.
- An equivariant version of the slice theorem shows that some rank boundaries are fixed by symmetry alone. Examples are Cayley's hyperdeterminant and Strassen's degree-9 equation for 3×3×3 border rank 4.
- Over a finite field, border rank is decidable (Anscombe–Fehm), and the error degree is computably bounded; no explicit bound is known.

**Status.** Written proofs. Results 4, 5, 6, 10 and 11 were independently re-checked and corrected (see Audit notes at the end). References marked † are cited from memory and were not re-checked against the source, except where the Audit notes say otherwise.

## Conventions

- K is a field and K̄ its algebraic closure.
- R_K is the tensor rank over K.
- R̲_K is the algebraic border rank over K: approximations over K[ε], with the target at the lowest power of ε.
- R̃_K(T) = lim_n R_K(T^{⊗n})^{1/n} is the asymptotic rank. The limit exists and equals the infimum by Fekete's lemma.
- ⟨r⟩ is the unit tensor of rank r.
- W = e₁⊗e₁⊗e₂ + e₁⊗e₂⊗e₁ + e₂⊗e₁⊗e₁.
- For a 2×2×2 tensor with slices T₁, T₂, write det(xT₁+yT₂) = ax² + bxy + cy², and Det = b² − 4ac (Cayley's hyperdeterminant).
- S ≤ T denotes restriction and S ⊴ T denotes degeneration (orbit-closure inclusion).

## Results

### 1. Padding lemma (PROVED, confidence 97%)

For every field K, every order t ≥ 2 and every t-tensor T:
- R_K(T ⊕ ⟨1⟩) = R_K(T) + 1;
- R_K(T ⊗ e) = R_K(T), where T ⊗ e appends a mode of size one.

*Proof.* Write T + e₁⊗…⊗e_t = Σ_{i≤s} v_i^1⊗…⊗v_i^t. Let λ_i be the new-coordinate component of v_i^1, and let π be the projection killing the new coordinates.
- Contracting mode 1 against the new coordinate gives Σλ_i v_i^2⊗…⊗v_i^t = e₂⊗…⊗e_t. So some λ_s ≠ 0.
- Put M_i = π(v_i^2⊗…⊗v_i^t). Then Σλ_iM_i = 0, so M_s = −Σ_{i<s}(λ_i/λ_s)M_i.
- Projecting the whole decomposition gives T = Σ_{i<s}[π(v_i^1) − (λ_i/λ_s)π(v_s^1)]⊗M_i, of length s − 1.

The second identity follows by contracting the size-one mode. ∎

This is a special case of the JaJa–Takche direct-sum theorem†. Here it serves as a padding move.

### 2. The (order, rank bound, field) diagram (PROVED except where marked; confidence 90%)

Let Rank_{K,t,r} be the problem: given a t-tensor of any format, decide whether R_K ≤ r. Here r ∈ ℕ ∪ {ω}, and ω means that r is part of the input.

(a) **Monotonicity.** By Result 1, Rank_{K,t,r} reduces to Rank_{K,t,r+1} and to Rank_{K,t+1,r}. The padding moves span the positive orthant, so the diagram is monotone on a well-quasi-order. By Dickson's lemma, every phase is determined by finitely many minimal corners.

(b) **Concision.** A tensor of rank ≤ r can be compressed, over K, to a core with every side ≤ r and the same rank. Over ℤ the same holds using saturated sublattices: a saturated sublattice is a direct summand, and projecting onto it along a complement fixes T.

(c) **Finite fields (fixed q), ℝ and ℂ.**
- Every fixed (t, r) is in P, and in fact fixed-parameter tractable in r.
- Over ℂ, the rank-≤r cores form a constructible set defined over ℚ (Chevalley). Over ℝ they form a semialgebraic set defined over ℚ (Tarski–Seidenberg). Over F_q the core space is finite.
- So membership of a rational or finite-field core is the evaluation of a fixed formula.
- With t ≥ 3 and r = ω the problem is NP-hard (Håstad†; Schaefer–Štefankovič and Shitov† for ℝ and ℂ).
- So the hard phase is exactly the up-cone of the corner (3, ω). **No finite rank bound is hard.**

(d) **ℚ and ℤ.**
- Rank ≤ 1 and rank ≤ 2 are decidable. For rank 1 the factors can be taken rational (over ℤ, use primitive vectors and Gauss's lemma). For rank 2, see Result 4.
- More generally, R_ℚ ≤ r is decidable whenever the complex variety of length-r decompositions is finite. Compute the finitely many algebraic decompositions and test them for rationality (or integrality).
- Rank ≤ 3 over ℚ is decidable at sketch level (confidence 75%). A concise 3×3×3 core of complex rank 3 has a unique decomposition (Kruskal). The pencil cores are of finite orbit type, but this case is not written out.

(e) **Shape over ℚ and ℤ.** By (a), the decidable rank bounds form a down-set {r < r*} with r* ≥ 3. Whether r* is finite is open. Known rank-universality reductions encode coefficients by straight-line programs, so r grows with the coefficient size. They therefore give hardness only at r = ω.

**Consequence.** Rank is fixed-parameter tractable in r over finite fields, ℝ and ℂ. So the "defect-order" heuristic, under which each additional defect costs a factor of n and the problem is W[1]-hard in the number of defects, does not apply to the rank dial.

### 3. Exact versus border rank on one format (PROVED, confidence 95%; content classical)

(a) Rank is monotone under restriction, and border rank is monotone under degeneration. Rank is not monotone under degeneration: W ⊴ ⟨2⟩, yet R_K(W) = 3 over every field. The slice span of W contains only one rank-one line, while rank 2 would need two.

(b) Fix an infinite field K, an integer r ≥ 2, and a format of order ≥ 3 whose sides are all ≥ r. Then {R_K ≤ r} is not Zariski-closed:
- W ⊕ ⟨r−2⟩ is a limit, defined over ℤ, of tensors of rank ≤ r;
- by Result 1 its rank is r + 1.

(c) Over ℂ, and over ℝ in the Euclidean topology, border rank is the lower-semicontinuous envelope of rank. So the exact diagram is a non-closed constructible stratification, and the border diagram is its closed regularisation.

### 4. The 2×2×2 field ladder (PROVED, confidence 92%; finite-field counts checked by computer)

Let char K ≠ 2 and let T be a concise 2×2×2 tensor over K.

1. R_K(T) = 2 if Det(T) is a nonzero square in K, and R_K(T) = 3 otherwise. The maximal rank of 2×2×2 tensors is 3 over every field.
2. R̲_K(T) = 2 if Det(T) ∈ K² (zero included), and R̲_K(T) = 3 otherwise.

   2′. (Any characteristic.) For any field K and any concise 2×2×2 tensor T, if R̲_K(T) ≤ 2 then the det form q_T(x,y) = det(xT₁ + yT₂) has a K-rational root in ℙ¹. Hence a nonsplit tensor (q_T irreducible over K) has R̲_K = 3 in every characteristic.
3. R̃_K(T) = 2.
4. The concise orbits over K are:
   - W (Det = 0);
   - the split orbit (Det a nonzero square);
   - one nonsplit orbit for each quadratic extension K(√Det).
5. Counts over F_q hold for every q. In characteristic 2, replace the square class by the Artin–Schreier class.
   - #W = q(q−1)³(q+1)³;
   - #split = q³(q−1)²(q+1)³/2;
   - #nonsplit = q³(q−1)⁴(q+1)/2.

   The rank-3 fraction tends to 1/2.

   A brute-force rank census for q = 2, 3, 4, 5 matches these formulas and the criterion exactly. For q = 5 it gives ranks 0, 1, 2, 3 with counts 1, 864, 224640, 165120.
6. Over ℚ the topology matters. A rational T with Det = 2 is a Euclidean limit of rational rank-2 tensors, but its algebraic border rank over ℚ is 3.

*Proof.*
- **Key identity.** Det(g·T) = (det g₁ det g₂ det g₃)² Det(T) and Det(⟨2⟩) = 1. Hence Det of a sum of two rank-one tensors is the square of the product of three 2×2 determinants. This is a polynomial identity over ℤ.
- **Part 1, the square case.** If Det = δ² ≠ 0, the det form has two distinct roots in K. At each root, xT₁ + yT₂ has rank 1, and these two matrices span the slice space. Conversely, rank 2 forces Det to be a nonzero square by the key identity.
- **Part 1, upper bound 3.** The slice space S contains an invertible matrix. Its annihilator S^⊥ is 2-dimensional. If every element of S^⊥ were singular, they would share a kernel or an image, and then all of S would be singular. So pick A ∈ S^⊥ invertible. The rank-one matrices in the hyperplane A^⊥ ⊃ S form a smooth conic ≅ ℙ¹_K. Three of its K-points span A^⊥, so S lies in the span of three rank-one matrices.
- **Part 4.**
  - *Det = 0.* The double root of the det form is rational. Normalising T₁ = I leaves T₂ nilpotent and nonzero, which gives W.
  - *Det ≠ 0 a non-square.* T = x + x̄ with x a rank-one tensor over L = K(√Det). Any two such tensors over the same L are related by mode maps that commute with Gal(L/K), so the maps are defined over K.
- **Part 2.**
  - *Det ∈ K².* W has border rank 2 via ((e₁+εe₂)^{⊗3} − e₁^{⊗3})/ε, and square Det gives rank 2.
  - *Det ∉ K².* Suppose an approximation of length 2 over K[ε] equals ε^hT + O(ε^{h+1}). Its Det is ε^{4h}(Det T + O(ε)), and by the key identity it is a square. So Det T + O(ε) is a square in K[[ε]]. Hence Det T is a square in K.
- **Part 2′.** Let Σ_{i≤2} a_i⊗b_i⊗c_i = ε^hT + O(ε^{h+1}) over K[ε]. Then U = ε^{−h}Σ has rank ≤ 2 over K((ε)), integral entries, and U ≡ T mod ε. U is concise, because flattening ranks can only drop under reduction. So U ≅ ⟨2⟩ over K((ε)), and q_U has a root in ℙ¹(K((ε))). Normalise the root to a primitive pair in K[[ε]] and reduce mod ε. This gives a root of q_T in ℙ¹(K).
- **Part 3.** Over K̄ the tensor is ⟨2⟩ or W, both of asymptotic rank 2. Result 5 transfers this to K, and the flattening bound gives ≥ 2.
- **Part 5.** Orbit–stabiliser. The stabiliser orders are q²(q−1)³ for W, 2(q−1)⁴ for the split orbit, and 2(q²−1)² for the nonsplit orbit.
- **Part 6.** Rational decompositions are dense in real ones. ∎

**Reading.**
- One order parameter, the square class of Det, gives three different cuts.
- The density of rank 3 is 0 over ℂ, 1 − π/4 over ℝ for Gaussian entries (Bergqvist†), and tends to 1/2 over F_q.
- Exact and algebraic border rank over K are invariant under automorphisms of K. For a tensor over a real number field F ⊂ ℝ, however, the real rank is not invariant under the Galois conjugates (other real embeddings) of F:
  - with slices I and [[0,1],[c,0]] we get Det = 4c;
  - so c = √2 gives real rank 2, while its conjugate c = −√2 gives real rank 3;
  - the rank over F itself is 3 in both cases.
- The count formulas in part 5 were confirmed independently for q = 2, 3, 4, 5, 7, 8, 9. The orbit classification over F_q is likely classical in finite geometry; its literature status was not checked.

### 5. Asymptotic rank does not depend on the field (PROVED, confidence 92%)

**Theorem.** For every field K, every algebraically closed Ω ⊇ K, and every tensor T over K, R̃_K(T) = R̃_Ω(T).

*Proof.*
- **Trace lemma.** Let L/K be finite with basis ω_j, and let λ: L → K be K-linear with λ(1) = 1. Applying λ entrywise to an L-decomposition of a K-tensor maps each rank-one term onto a restriction of τ_{L/K} = (λ(ω_jω_kω_l)). Hence R_K(T) ≤ R_K(τ_{L/K})·R_L(T).
- **Descent to K̄.** By the Nullstellensatz, R_Ω = R_{K̄} on tensors over K̄.
- **Fix m first.** An optimal decomposition of T^{⊗m} lives over some finite L_m. Its k-th power is an L_m-decomposition of T^{⊗mk}. Tracing it down to K costs a constant independent of k. Letting k → ∞ gives R̃_K(T) ≤ R_Ω(T^{⊗m})^{1/m}. Now take the infimum over m. ∎

**Consequences.**
- R̃_ℝ = R̃_ℂ on real tensors. Since R̃_ℂ is invariant under Aut(ℂ), asymptotic rank restores the Galois symmetry that exact real rank breaks (Result 4).
- Each coarser notion of rank depends less on the field:
  - exact rank depends on the field;
  - algebraic border rank still detects square classes;
  - Euclidean border rank detects only whether the field is real or complex;
  - asymptotic rank depends only on the algebraic closure.
- The argument is Schönhage's proof that ω depends only on the characteristic†, applied to an arbitrary tensor. The statement is Bürgisser–Clausen–Shokrollahi, Prop. 15.17; the proof above is the standard one.

### 6. Galois blindness of the asymptotic preorder (PROVED, confidence 85%)

**Theorem.** Let S, T be tensors over K. If S lies in the orbit closure of T over K̄, then S is asymptotically restricted by T over K. Quantitatively:
- S^{⊗n} ≤_K ⟨N_n⟩ ⊠ T^{⊗n} with N_n = O(n log²n);
- if S ≅ T over a degree-d extension, then S^{⊗n} ≤_K ⟨d²⟩ ⊠ T^{⊗n} for all n.

Hence every point of the asymptotic spectrum of K-tensors is constant on K̄-isomorphism classes and monotone under K̄-degeneration.

*Proof.*
- **Restriction version of the trace lemma.** If S = (A⊗B⊗C)X with maps over L, and S and X are over K, then S ≤_K τ_{L/K} ⊠ X. To see this, expand A = ΣA_jω_j and apply λ.
- **Isomorphisms.** S^{⊗n} = g^{⊗n}T^{⊗n}, and g^{⊗n} is still defined over L. So the overhead is a constant.
- **Degenerations.**
  - Over K̄, degenerations are realised by curves†: g(ε)T = ε^eS + O(ε^{e+1}), with g(ε) defined over some finite extension.
  - Taking n-th tensor powers and extracting the coefficient of ε^{ne} by interpolation at O(n) points gives a restriction S^{⊗n} ≤ ⟨O(n)⟩ ⊠ T^{⊗n} over an extension of degree O(log n). The logarithmic degree is needed only for finite K.
  - Tracing down costs O(log²n).
- Spectral points are monotone, multiplicative and normalised, so f(S) ≤ f(T). ∎

**What it rules out.** No invariant derived from the asymptotic spectrum can separate tensors that become isomorphic over a finite extension. This covers asymptotic rank and subrank, the quantum functionals, and the support functionals. For example, the split and nonsplit 2×2×2 tensors are asymptotically equivalent, although they have different rank and border rank. Asymptotic methods therefore cannot decide tensor isomorphism over non-closed fields beyond the geometry over K̄. Exact and ε-adic (border) invariants are not blind in this way (Result 4).

**Credit.** The qualitative statement follows from two facts: every point of the asymptotic spectrum over K extends uniquely to any field extension (Strassen 1988, Thm 3.10), and spectral points are monotone under degeneration over K̄. What is added here is the explicit restriction S^{⊗n} ≤_K ⟨N_n⟩ ⊠ T^{⊗n}, with N_n = O(n) for infinite K and O(n log² n) for finite K, together with the constant ⟨d²⟩ for a degree-d twist.

### 7. Equivariant slice theorem: symmetry fixes rank boundaries (PROVED, confidence 88%; examples use cited invariant theory)

**Theorem.** Let a connected group G act linearly. Let a phase boundary be an irreducible G-stable hypersurface V(f) of degree d. Over ℝ, assume in addition that its real points are Zariski-dense. Then:
- f is a semi-invariant of some character χ;
- if the degree-d semi-invariants of weight χ span a space of dimension k, then at most k − 1 generic line slices determine f;
- if k = 1, no slice is needed.

*Proof.* Run the line-slice argument inside the k-dimensional space. A candidate h that vanishes on V(f) is divisible by f, so it is proportional to f. Hence while the candidate space is too large, its base locus meets V(f) in codimension ≥ 2, and a generic line avoids it. ∎

**Examples.**
- **2×2×2.** The SL₂³-invariant ring is generated by Det†. So the real rank-2/rank-3 boundary is forced to be Det = 0 with zero slices. The plain line-slice bound would be 494.
- **3×3×3.** The SL₃³-invariant ring is polynomial on generators of degrees 6, 9 and 12†.
  - The border-rank-4 hypersurface σ₄ has degree 9 (Strassen†). So its equation is the degree-9 generator, forced with zero slices.
  - The hyperdeterminant has degree 36. It lies in a 7-dimensional space of invariants, so 6 generic lines determine it.
- **Real 2×n×n pencils.** The typical ranks are {n, n+1}†. The boundary is the discriminant of det(xA+yB). It is forced for n = 2, 3, and determined by one slice for n = 4.

### 8. Codimension and visibility (PROVED, confidence 85%)

(a) Generic lines miss every boundary of codimension ≥ 2. Over ℂ, the secant varieties σ_r have codimension ≥ 2 except in hypersurface cases. So line slices do not see complex border-rank boundaries in general, nor the rank-jump strata inside them.

(b) Suppose X is irreducible of codimension c and its ideal is generated in degree ≤ D. Then X is determined by at most dim S_D − dim I(X)_D generic slices by c-planes. The argument is the same as in Result 7.

(c) Over ℝ, the typical ranks form an interval (Blekherman–Teitler†). Walls between consecutive typical ranks have codimension 1, so they are visible to lines. Over ℂ the diagram is thin: one generic rank, and every other stratum lies in lower dimension. So real exact-rank diagrams are thick and line-visible, while complex border-rank diagrams are thin and need plane slices of matching codimension.

### 9. Finite bases for orbit diagrams (PROVED, confidence 95%; classification cited)

(a) For a fixed format over ℂ, the degeneration poset of GL-orbits is a well-quasi-order iff the format has finitely many orbits.
- Strict degeneration lowers orbit dimension, so orbits of equal dimension form an antichain.
- For 3-tensors the finite-type formats are (1,b,c), (2,2,c) and (2,3,c), up to permutation†. For 2×4×4 pencils, the cross-ratio gives an explicit infinite antichain.

(b) For invariants constant on orbits, with constructible level sets and finitely many values, Noetherian induction gives a finite stratification. One generic-point evaluation per stratum certifies the diagram. Constructibility replaces the well-quasi-order for algebraic diagrams.

### 10. A Landau law for tensor invariants (PROVED, confidence 85%; one cited input)

(a) Let ψ take finitely many values on a disk, and suppose its discontinuity set is an arc ending at the centre. The slit disk is connected and ψ is locally constant on it, so the two sides of the arc carry the same value. Hence no liquid–gas-type endpoint can occur between two open phases. The argument needs only countably many values: a continuous map from a connected set into a countable subset of ℝ is constant. It therefore applies on any real two-parameter family of tensors to:
- rank, border rank and degeneration depth;
- orbit type on finite-type formats;
- asymptotic rank and asymptotic subrank over ℂ, which take only countably many values (Blatter–Draisma–Rupniewski).

(b) A format has only finitely many moment polytopes of orbit closures (Walter–Doran–Gross–Christandl†). The quantum functionals depend only on the moment polytope, so they take finitely many values on each format. Hence the quantum-functional diagram of a format has no critical points.

(c) A critical endpoint needs a degeneration-monotone invariant that varies continuously along a family of boundary orbits.
- Asymptotic rank and asymptotic subrank do not qualify. Over ℂ they take countably many values (Blatter–Draisma–Rupniewski).
- Asymptotic rank also has Zariski-closed sublevel sets and well-ordered values (Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam).
- So no standard asymptotic invariant produces a critical endpoint.
- Assuming ω > 2, the asymptotic spectrum is strictly larger than the quantum functionals: F^θ(⟨n,n,n⟩) = n², while R̃(⟨n,n,n⟩) = n^ω. This does not create continuous variation.
- Whether asymptotic rank takes finitely many values on each format is open.

### 11. Border rank over finite fields is decidable (PROVED, confidence 90%)

Over F_q, with r part of the input:
- exact rank is decidable, indeed in NP, and NP-complete for order 3 (Håstad);
- algebraic border rank ≤ r is decidable. It is equivalent to an existential sentence over the valued field F_q((t)): there exist a_i, b_i, c_i with v(Σ a_i⊗b_i⊗c_i − T) > 0 coordinatewise. The existential theory of F_q((t)) in the language of valued fields, with no constant for t, is decidable (Anscombe–Fehm, Cor. 7.5);
- consequently the least approximation (error) degree is bounded by a computable function H(q, r). To compute it, take the maximum, over the finitely many cores in F_q^{r×r×r} with border rank ≤ r, of the least error degree, each found by finite search. No explicit bound is known;
- border rank over F_q differs from border rank over F̄_q: the nonsplit 2×2×2 tensor has border rank 3 over F_q in every characteristic (Result 4, part 2′).

*Proof.*
- **Equivalence.** An F_q[ε]-approximation of order h gives U = ε^{−h}Σ, of rank ≤ r over F_q((ε)), with U ≡ T mod ε. Conversely, given such a U, clear denominators by t^{3N} and truncate at degree 3N; coefficients above that degree do not affect ε^0, …, ε^{3N}.
- **Language.** The scaling ε^{−h} is absorbed into the quantified vectors, so no constant for t is needed. The F_q-entries of T can be named through an existentially quantified generator of F_q. Border rank is invariant under Frobenius, so the choice of conjugate is irrelevant.
- **Error degree.** Cores have side ≤ r because border rank is at least every flattening rank. For each core with border rank ≤ r, the search for the least error degree terminates. ∎

Bounds of Lehmkuhl–Lickteig type on the approximation order concern algebraically closed fields. They do not by themselves bound approximations with coefficients in F_q[ε].

**Reading.** Approximation does not change decidability over F_q. What remains open is the size of H(q, r).

## Dependencies

- Results 1, 3, 4(1, 2, 2′, 4–6) and 9(a) are self-contained.
- Result 2 uses Chevalley, Tarski–Seidenberg and cited hardness results.
- Results 5 and 6 use the Nullstellensatz, Fekete's lemma, Strassen's spectral theorem, and the curve realisation of degenerations over algebraically closed fields†.
- Result 7 uses cited invariant rings.
- Result 10 uses finiteness of entanglement polytopes†, countability of asymptotic-rank values (Blatter–Draisma–Rupniewski) and Zariski-closedness of their sublevel sets (Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam). Its conditional clause assumes ω > 2.
- Result 11 uses decidability of the existential theory of F_q((t)) (Anscombe–Fehm) and Result 4, part 2′.

## No-gos

- **Degeneration depth has no critical points.** It is integer-valued and strictly monotone (Result 10). The same holds for any countably-valued invariant, including asymptotic rank and asymptotic subrank over ℂ.
- **Finite bases fail beyond finite type.** Over a fixed format, finite-basis certification of orbit diagrams fails exactly when there are infinitely many orbits (Result 9).
- **Generic line slices miss complex border rank.** They cannot recover complex border-rank boundaries of codimension ≥ 2 (Result 8).
- **Asymptotic invariants cannot separate Galois twists** (Result 6; in substance Strassen 1988, Thm 3.10).
- **Unbounded-degree extensions** have no uniform trace constant. They are handled only by fixing the tensor power first (Result 5).
- **Rank-universality reductions with straight-line coefficients** give no undecidability at a fixed rank bound over ℚ or ℤ (Result 2(e)).
- **The defect-order heuristic does not apply to the rank dial** (Result 2).
- **The padding lemma for border rank is open.** The projection proof does not survive limits.

## Open questions

1. Is there a fixed r for which R_ℚ ≤ r (or R_ℤ ≤ r) is undecidable? This would need a rank-universality gadget that carries coefficients as tensor entries.
2. What is the least a for which rank of a×n×n tensors, with r in the input, is NP-hard? Pencils (a = 2) are in P†. By Dickson's lemma this is the only corner of the format diagram.
3. Is R̲(T ⊕ ⟨1⟩) = R̲(T) + 1?
4. Is restriction on tensors over a finite field a well-quasi-order?
5. Does asymptotic rank take finitely many values on each format? Countability is known. Finiteness would follow from irreducibility of its sublevel sets.
6. Is there an explicit bound (for example primitive recursive, or polynomial in r) on the error degree for border rank over F_q? A computable bound exists (Result 11).
7. For each format, is the number of tensors of rank ≤ r over F_q a polynomial in q? For 2×2×2 it is, with the same polynomials in odd and even characteristic.

## Audit notes

An independent check of Results 4, 5, 6, 10 and 11 led to these changes.
- **Result 11 (corrected).** The earlier version said border rank over F_q was only computably enumerable, and decidable only conditionally (via Denef–Schoutens, which needs a constant for t). That was wrong. The problem is an existential sentence of the valued field F_q((t)) without such a constant, and Anscombe–Fehm (Algebra & Number Theory 10, 2016; arXiv 1501.04522) prove that theory decidable unconditionally. The "approximation inverts computability" reading is withdrawn. Former open question 6 is answered (a computable bound exists) and now asks for an explicit bound.
- **Result 4.** Added part 2′, a proof valid in every characteristic. Part 2 had been proved only for characteristic ≠ 2, while Result 11 needs it for even q. Reworded the Galois remark, since ℝ has no nontrivial automorphisms. The F_q count formulas were re-confirmed by an independent exhaustive computation for q = 2, 3, 4, 5, 7, 8, 9.
- **Result 5.** Credited as Bürgisser–Clausen–Shokrollahi, Prop. 15.17, instead of "likely folklore".
- **Result 6.** Credited to Strassen 1988, Thm 3.10, for the qualitative statement. The explicit restriction cost is what is added here.
- **Result 10.**
  - Part (a) now needs only countably many values, and orbit type is restricted to finite-type formats (Result 9 shows it is infinitely valued otherwise).
  - Part (c) no longer names asymptotic rank and subrank as candidates for critical points, since they take countably many values over ℂ (Blatter–Draisma–Rupniewski, arXiv 2212.12219; see also Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam, arXiv 2411.15789).
  - Open question 5 was revised accordingly.
- **Former open question 8** (asymptotic subrank over K versus K̄) was removed. Equality is Strassen 1988, Thm 3.10. It also follows from Result 6 with Strassen duality.
