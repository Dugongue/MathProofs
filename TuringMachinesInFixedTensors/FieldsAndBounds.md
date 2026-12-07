# Other fields, bounded chains, and reductions modulo primes

> **Note added after a literature check.** Lemma B0: Poonen (JEMS 2009, Rem. 1.2(c)) records that R. Robinson's reduction from affine to homogeneous equations over Q extends to number fields with a real place. That argument was not obtained. Lemma B0 is the R₀(t) analogue of the compactification theorem t:compact of hexagon:2612.00619 and of that reduction; only the completeness proof over R₀(t) should be read as specific to this chapter. The unary (NP) half of Theorem D has its group-theoretic core in Myasnikov–Nikolaev–Ushakov (arXiv:1302.5671): bounded membership in a fixed finitely generated subgroup of F₂ × F₂ is NP-complete.

## Summary

1. Over every computable infinite field, "does a nondegenerate symmetric tensor have a K-isotropic 2-plane" is many-one equivalent to "does a projective scheme have a K-point" (Thm A). So the field question is exactly an affine-to-projective question.
2. Unconditional undecidability over R(t), R_alg(t) and R0(t) for R0 ⊂ R real closed (Thm B), by a sphere compactification over R0(t) plus Denef. Over number fields it is equivalent to H10(k), by Poonen 2009 (Thm C). Over global function fields it is conditional on Poonen's hypothesis (Thm A plus §11 of Poonen 2009). Q(t), C(t1,t2) and Q_p(t) stay OPEN, with the natural methods killed.
3. On ONE fixed smooth hypersurface over Q, with marks given as words: line-chain connectivity with ≤ L lines is NP-complete for L in unary, NEXP-complete for L in binary, and c.e.-complete with no bound (Thm D). This parallels the table of the BitBoundedPairings package. Bounded junction height: in P for B in unary, in PSPACE for B in binary (Thm E).
4. Modulo good primes, the least chain length λ_p(w) of the paper's t:lines hypersurface is Θ(log m(p)) for every negative word, where m(p) is the order of P mod p. The upper bound holds uniformly in w and uses Salehi Golsefidy–Varjú expansion (squarefree m(p)); unconditionally λ_p ≤ 2m(p)^6 (Thm F). Positive words have bounded λ_p.
5. Kills: integral/unimodular planes over Z or O_k collapse to Q; Z/p^k is finite; "NP-complete at fixed order over F_q" is false as stated (Chevalley–Warning makes N > d(d+1)/2 trivial); the stand-alone C-theorem is t:lines(2) restated, and Mikhailova 1958 already has the same shape.

Conventions. A degree-d hypersurface V(F) ⊂ P^N_K is the symmetric tensor F. A K-line is a 2-dimensional K-subspace U ≤ K^{N+1} with F|_U ≡ 0 as a polynomial. In characteristic 0 or > d this is a totally isotropic 2-plane of the symmetric multilinear form. In characteristic p ≤ d (relevant for function fields, since d ≫ 0) only the polynomial reading is meant. Smooth means geometrically smooth (equivalently, the polar map has no zero over K̄ when char ∤ d). "Input over K0" means the coefficients are listed in a computable field K0 ⊆ K.

## 2. Results

### Theorem A (lines = projective points, every infinite field)

Let K0 be an infinite computable field (computable arithmetic and equality) and K ⊇ K0 any extension. Fix r ≥ 1. Define:
- PROJ_{K0}(K): input homogeneous polynomials over K0; question: does the projective scheme they cut out have a K-point?
- LINE^r_{K0}(K): input a smooth hypersurface H over K0; question: does H contain a K-rational linear r-space?

Then PROJ_{K0}(K) ≡_m LINE^r_{K0}(K) under computable many-one reductions, uniformly in r. Smoothness of the input is decidable, so the promise is harmless.

**Status: PROVED MODULO the paper's Theorem t:fano with its §2.3 r-plane addendum and the effective selection argument in the proof of t:h10lines.** That argument is field-agnostic, as checked below.

*Proof.* (LINE ≤ PROJ.) From H compute F_r(H) ⊂ Gr(r+1,N+1) by the identity-minor charts. On each chart substitute the universal (r+1)-row matrix into F and take all coefficients. The Plücker embedding gives a projective scheme over K0 whose K-points are the K-rational r-spaces in H.

(PROJ ≤ LINE.) Given W ⊂ P^n_{K0}, form S = (W × P^r) embedded by L^a ⊠ O(1), a = 2. Append an isolated K0-point p0 in a disjoint block, as in the proof of t:h10lines, which shows that this does not change the r-space scheme. By t:fano (any infinite field) and §2.3, for some N and all d ≫ 0 there is a smooth H_d ⊃ S over K0 with F_1(H_d) = F_1(S) and F_r(H_d) = W as K0-schemes. Base change to K preserves these scheme identities, so H_d has a K-rational r-space iff W(K) ≠ ∅.

H_d is found by the dovetailed search of the t:h10lines proof. Its ingredients are:
- enumerate degrees and forms in the ideal of S with coefficients in K0, using computable elimination;
- test smoothness over K̄0 by Gröbner bases on the Jacobian ideal;
- test equality of the binary-coefficient ideals of S and of the candidate on each Grassmannian chart, by Gröbner membership both ways.

All of this needs only computable arithmetic in K0. Existence of a passing member is t:fano over the infinite field K0, which supplies a K0-rational member. ∎

Remarks.
- Theorem A says nothing about which problem is hard. It moves the whole field question to PROJ.
- For K0 = K = Q, PROJ(Q) ≡ H10(Q) by the paper's t:compact (or R. Robinson; see Poonen 2009 Rem. 1.2(c)).

### Lemma B0 (sphere compactification over R0(t))

Let R0 ⊆ R be a real closed field, K = R0(t), and K0 ∈ {Q(t), R0(t)} with K0 ⊆ K. There is an algorithm that takes an affine V ⊂ A^s_{K0} and outputs a projective W ⊂ P^{s+3}_{K0} with W(K) ≠ ∅ ⟺ V(K) ≠ ∅.

**Status: PROVED.**

*Construction.* Put a = 4(t²+2)/(t²+1) ∈ Q(t). Use coordinates [b0 : y1..ys : z : c1 : c2]. The equations are
- (B) Σ y_i² + z² + c1² + c2² = b0²;
- for each defining polynomial f_k of V, of degree e_k, the form E_k := (b0² − a z²)^{e_k} f_k( y b0 / (b0² − a z²) ). Each monomial of w-degree j contributes (y b0)^j (b0² − a z²)^{e_k−j}, so E_k is homogeneous of degree 2e_k.

*Soundness.* K is formally real.
- If b0 = 0, then (B) makes a sum of squares vanish, so every coordinate is 0. Hence there is no K-point with b0 = 0.
- Normalise b0 = 1. Then 1 − a z² ≠ 0: otherwise a = z^{−2} would be a square in K. But (t²+2)(t²+1) is squarefree in R0[t], and a = 4(t²+2)(t²+1)/(t²+1)², so a is not a square in R0(t).
- So w := y/(1 − a z²) is defined, E_k gives (1 − a z²)^{e_k} f_k(w) = 0, and w ∈ V(K).

*Completeness.* Let w ∈ V(K). Regard elements of K as rational functions on the circle P¹(R).
1. Put z0 = ½·((t²+1)/(t²+2))^{1/2}. It is real-analytic and positive on P¹(R); at ∞ it is analytic in s = 1/t. It satisfies a·z0² ≡ 1 and z0² < 1/4. Its Taylor coefficients at points of P¹(R0) lie in R0, because z0 is algebraic over R0(t) and R0 is real closed.
2. Let P ⊂ P¹(R0) be the real poles of the w_i, with maximal order m. Choose π ∈ R0(t), regular on P¹(R), vanishing to order ≥ m at each point of P and nowhere else on P¹(R). To fix this, always put ∞ into P. Then take π = ∏_{p∈P finite}(t−p)^m·(t²+1)^{−k} with 2k − m·#(P∖{∞}) ≥ m. It vanishes to order ≥ m at ∞, to order exactly m at the finite points of P, and nowhere else on P¹(R).
3. Hermite interpolation (after a Möbius change of variable over Q putting P in an affine chart) gives z1 ∈ R0(t), regular on P¹(R), whose jets at every p ∈ P agree with those of z0 up to the order of π at p. Then ψ := (z0 − z1)/π is continuous on P¹(R).
4. The algebra of R0-rational functions regular on P¹(R) contains (t²−1)/(t²+1) and 2t/(t²+1), so it separates points of the circle. By Stone–Weierstrass, with R0 dense in R, it is uniformly dense in C(P¹(R)). Choose h in it with sup|ψ − h| ≤ η, and put z = z1 + πh.
5. Then z0 − z = π(ψ − h), and g_i := (1 − a z²) w_i = a(z0 + z)(ψ − h)·(π w_i). Here πw_i is continuous on the circle, because the zeros of π cancel the poles of w_i. So sup|g_i| ≤ Cη with C independent of η ≤ 1, and each g_i is a rational function without real poles.
6. R := 1 − z² − Σ g_i² is regular on P¹(R) and ≥ 1 − (½ + O(η))² − O(η²) > 0 for small η. A rational function over a real closed field that is ≥ 0 at every real point is a sum of two squares in R0(t): factor numerator times denominator into real linear-squared and positive-quadratic factors.
7. Write R = c1² + c2² and set y = g, b0 = 1. This is a K-point of W. ∎

The construction of W is explicit, and its coefficients lie in Q(t) ⊆ K0. The lift is not effective, and need not be: soundness and completeness are statements about K-points only. No heights are claimed (compare t:compact (3)).

### Theorem B (unconditional undecidability over real rational function fields)

Let R0 ⊆ R be real closed (e.g. R0 = R_alg, which gives a computable field, or R0 = R with inputs over Q(t)), and K = R0(t). The problem "given a smooth projective hypersurface over Q(t) (equivalently over Z[t]), does it contain a K-line" is undecidable. Equivalently: given a nondegenerate symmetric tensor over Z[t], does it have a totally isotropic 2-plane over R0(t)? The same holds for r-planes for every fixed r. In fact LINE_{Q(t)}(R0(t)) ≡_m H10(R0(t)) with Z[t]-coefficients.

**Status: PROVED MODULO Denef, Trans. AMS 242 (1978) 391–399:** H10 for k(t) with coefficients in Z[t] is undecidable for every formally real field k. Denef's PDF was blocked from download. The statement was read in Moret-Bailly, arXiv math/0409103, Theorem 1.1(2) and Remark 1.3. The proof also uses Theorem A and Lemma B0.

*Proof.* Let V be the input polynomial system over Z[t]. Lemma B0 gives W over Q(t). Theorem A with K0 = Q(t) gives H. The reverse direction is the "lines ≤ PROJ" half of Theorem A. Then pass PROJ ≤ H10, combining equations by sums of squares (K is formally real) and handling the projective charts with separate variable tuples, as in the paper. ∎

Novelty check. The paper's remark after t:compact notes that the √2 trick fails over real fields containing √2. Lemma B0 replaces the constant √2 by the non-square function a(t), and replaces the dyadic approximation by Hermite interpolation plus Stone–Weierstrass. No statement of this kind about lines or projective points over R(t) was found; there were two web searches and Poonen's survey of the affine/projective question (Poonen 2009 §1). Treat it as new but small.

### Theorem C (number fields)

For every number field k, LINE(k) ≡_m H10(k), and likewise for r-planes. Hence isotropic-plane existence for nondegenerate symmetric tensors over k is undecidable if and only if H10(k) is.

**Status: PROVED MODULO Poonen, "Existence of rational points on smooth projective varieties", JEMS 2009 (arXiv 0712.1782, source read),** Theorem "T:cover" with its effectivity section: for projective X ⊇ U over a number field there is a computable projective Y with π(Y(k)) = U(k). The proof also uses Theorem A. The undecidability is CONDITIONAL on H10(k) being undecidable, which is open for every number field. For k = Q this repository takes the result of Bhargava–Burungale as given.

*Proof.* H10(k) ≤ PROJ(k): take X the closure of V and U = V; then Y(k) ≠ ∅ ⟺ V(k) ≠ ∅, and Y is computable. Then apply Theorem A. ∎

### Theorem A′ (global function fields, conditional)

For every global function field K, LINE(K) ≡_m PROJ(K) (Theorem A). PROJ(K) is known undecidable only CONDITIONALLY, for char K ≠ 2:
- the hypothesis is that Colliot-Thélène–Sansuc–Swinnerton-Dyer's Châtelet-surface Hasse principle holds over K (Poonen 2009 §11);
- given it, H10(K), which is undecidable by Pheidas / Shlapentokh / Videla / Eisenträger, reduces to PROJ(K).

So LINE(K) is undecidable under that hypothesis. **Status: CONDITIONAL.** Two direct attempts were killed (§3, C1.5).

### Theorem D (bounded line chains on one fixed hypersurface)

Fix D ≥ 1. There are a smooth hypersurface H/Q of geometric Picard rank one, a rational point o, and a map w ↦ v_w with the following properties.
- Words w index rational points v_w. The point is presented by its Mordell–Weil coordinates: integer matrices of O(|w|) bits, equivalently by w itself.
- BCHAIN_un: given w and L in unary, is o joined to v_w by a chain of ≤ L lines in H? This is NP-complete.
- BCHAIN_bin: the same with L in binary. This is NEXP-complete.
- CHAIN (no bound) is c.e.-complete.
- All three answers are unchanged over every characteristic-zero extension field and for chains of curves of degree ≤ D.

**Status: PROVED MODULO:**
- Sapir–Birget–Rips, Ann. Math. 156 (2002), Thm 1.3 (arXiv source, lines 325–338): for a language accepted by a Turing machine with time T, T⁴ superadditive, there is a finitely presented group with Dehn function ≍ T⁴ and a linear-time K with u ∈ L ⟺ K(u) = 1;
- Nies–Sorbi, as in the paper;
- the paper's §26 construction and t:stacks;
- the standard van Kampen lemma below.

*Construction.*
- Let G1 come from SBR applied to a nondeterministic machine for an NP-complete language, with time n^c. Then Dehn(G1) ≍ n^{4c}.
- Let G2 come from SBR applied to a machine for a NEXP-complete language, with time 2^{n^c}. Then Dehn(G2) ≍ 2^{4n^c}.
- Let G3 be the Nies–Sorbi group.
- Put G = G1 ∗ G2 ∗ G3, with the concatenated presentation. A word in the generators of one factor is trivial in G iff it is trivial in that factor. The Dehn function of each factor bounds the area needed for its own words.

Run the construction of t:lines with this G: Mikhailova Γ ≤ F×F, faithful ρ : F → SL2(Z), action on A = E⁸, the graph family S, then t:stacks with degree bound D. The proof of t:lines(1),(2) uses only finite presentability of G; part (3) is not needed here.

*Chains are words.* The paper proves the following facts.
- Every line of H lies in S.
- Distinct lines meet only at axis vertices.
- The lines through a vertex are its graph edges.
- Over every characteristic-zero field the same holds, and degree ≤ D curves are lines.

So a chain of k lines from o to a left vertex v is a walk of length k in the bipartite graph. It exists with k ≤ 2s iff v = h·b for a product h of s transitions g′⁻¹g with g, g′ ∈ 𝒢 = {1} ∪ gens(Γ)^{±1}. The orbit map is injective. Hence o ~_{≤2s} v_w ⟺ (w,1) ∈ B_s := (𝒢⁻¹𝒢)^s. Each Γ-generator γ is a transition (g′ = 1, g = γ), so ℓ_Γ((w,1)) ≤ s ⟹ (w,1) ∈ B_s. Conversely every transition has Γ-length ≤ 2.

*Upper bounds.*
- BCHAIN_un ∈ NP: guess ≤ L/2 transitions, multiply in F×F with free reduction, and compare with (w,1). Polynomial time.
- BCHAIN_bin ∈ NEXP: the same guess has length ≤ L/2 = 2^{O(input)}.
- CHAIN is c.e.

*Van Kampen lemma (standard; Lyndon–Schupp Ch. V).* If w = 1 in ⟨X | R⟩ with a van Kampen diagram of area A, and ρ0 = max relator length, then w =_F ∏_{i=1}^{A} u_i r_i^{±1} u_i⁻¹ with |u_i| ≤ |w| + ρ0·A. Take the u_i as tree paths in a maximal tree of the diagram's 1-skeleton; that skeleton has ≤ |w| + ρ0·A edges.

*Lower bounds.*
- NP-hardness: let u be an instance of the NP-complete language and w = K(u), a G1-word with |w| = O(|u|).
  - If u is in the language, then w = 1 in G1 with area A ≤ C|w|^{4c}.
  - By the lemma, (w,1) = ∏ (u_i,u_i)(r_i^{±1},1)(u_i,u_i)⁻¹ in F×F. This has Γ-length ≤ A(2|w| + 2ρ0A + 1) =: s(|u|), a polynomial.
  - Output (w, L = 2s(|u|)) with L in unary. If u is not in the language, then τ(w) ≠ 1 and no chain exists at all, by Mikhailova's identity (eq:member).
- NEXP-hardness: the same with G2, where s(|u|) = 2^{poly(|u|)} and L is written in binary.
- c.e.-hardness: G3, as in the paper. ∎

Remarks.
1. Encoding matters.
   - If v_w is given by its explicit rational coordinates, its size is exp(Θ(|w|)), because heights of kP grow like k² and matrix entries grow like c^{|w|}. The reduction above is then exponential.
   - With explicit coordinates the problem is still in NP: recover the Mordell–Weil coordinates by an elliptic discrete log, which is polynomial in the explicit size since k ≲ √height. Hardness is OPEN (C3.3).
2. A chain of L lines has junctions of height up to exp(O(L)). Explicit-coordinate certificates are therefore exponentially long, while word certificates are polynomial.
3. The parallel with `BitBoundedPairings` is exact in shape: NP with the budget in unary, NEXP in binary, c.e. unbounded. Here the mechanism is group-theoretic (Dehn functions), not CRT histograms.

### Theorem E (bounded junction height)

Let H be as in Theorem D, or as in the paper's t:lines. Measure junction height by the Néron–Tate height on A = E⁸ in units of ĥ(P). This is the positive definite integral quadratic form Q(M) in the Mordell–Weil coordinates M of the junction, and it differs from any naive projective height by O(1) plus a linear term.

HCHAIN asks: given w and B, is there a chain from o to v_w all of whose junctions have height ≤ B?
- With B in unary, HCHAIN ∈ P.
- With B in binary, HCHAIN ∈ PSPACE.

**Status: PROVED** (upper bounds). Lower bounds are OPEN.

*Proof.* Junctions are orbit vertices M·b with Q(M) ≤ B, hence with all entries ≤ C√B. The reachability graph restricted to such vertices has ≤ (2C√B+1)^{16} vertices. Its edges come from the finitely many automorphisms in 𝒢 and are computable.
- B unary: BFS on a polynomial-size graph.
- B binary: vertex names have O(log B) bits, so reachability is in NSPACE(poly) = PSPACE (Savitch). ∎

### Theorem F (chain lengths modulo good primes)

Let H, o, v_w be those of the paper's t:lines (Nies–Sorbi group). Let m(p) be the order of P mod p in E(F_p), and λ_p(w) the least number of F̄_p-lines in a chain from ō to v̄_w on H_{F_p}. There are N′ and constants c, C > 0 such that for every prime p ∤ N′:
1. λ_p(w) is the distance from b̄ to (w,1)b̄ in the orbit graph of Γ acting on A(F_p). This is ≤ 2·|Γ_{m(p)}| ≤ 2 m(p)⁶ for every w.
2. If τ(w) = 1, then λ_p(w) ≤ λ_Q(w) < ∞.
3. If τ(w) ≠ 1, then λ_p(w) ≥ c·log m(p) − O(|w|), and λ_p(w) → ∞ as p → ∞.
4. Uniformly in w, λ_p(w) ≤ C·log m(p) whenever m(p) is squarefree with all prime factors ≥ q1 (q1 from SGV).

Consequently, for negative w, λ_p(w) ≍ log m(p) along those primes, while over Q no chain exists.

**Status:** (1)–(3) PROVED. (4) PROVED MODULO Salehi Golsefidy–Varjú, "Expansion in perfect groups", GAFA 2012 (arXiv 1108.4900, arXiv source, abstract and Thm 1). The paper's Theorem t:lines is used throughout.

*Proof.*

(1) The equality F_1(H) = F_1(S) of closed subschemes of the Grassmannian over Q spreads out to Z[1/N′]. So does the closed immersion ⊔_g A → Gr, x ↦ line(x, gx), and the containment of S in H. Hence for p ∤ N′ the F̄_p-lines on H_p are exactly the joining lines of x̄ and gx̄, and two of them meet only at vertices (the block argument is characteristic-free).

The orbit of b̄ lies in A(F_p). Its frame entries lie in ⟨P̄⟩ ≅ Z/m. So the action factors faithfully through Γ_m := image of Γ in SL2(Z/m)², acting freely on the orbit. A shortest path visits each vertex at most once, which gives the bound. Also |Γ_m| ≤ |SL2(Z/m)|² ≤ m⁶.

(2) Reduce the rational chain.

(3) A chain of ≤ 2s lines gives γ ∈ Γ of Γ-length ≤ 2s with ρ×ρ(γ) ≡ (ρ(w), I) mod m. Since τ(w) ≠ 1, γ ≠ (w,1) by eq:member, and ρ is faithful. So some entry difference is a nonzero integer of absolute value ≤ (2λ0)^{2s} + (2λ0)^{|w|}, divisible by m; here λ0 is the maximal entry of the generator images. This gives the bound. Moreover m(p) → ∞, because for each fixed m only the finitely many primes dividing denominators of jP, j ≤ m, have m(p) ≤ m.

(4) The Zariski closure of Γ ⊂ GL4 is SL2 × SL2:
- ρ(F) is free non-abelian, hence Zariski dense in SL2;
- ρ(ker τ) is a nontrivial normal subgroup of ρ(F), so its closure is an infinite normal subgroup of SL2, hence all of SL2; thus Γ ⊇ (ker τ, 1) has closure containing SL2 × 1;
- the diagonal generators then give all of SL2 × SL2.

SL2 × SL2 is perfect, so by SGV the Cayley graphs Cay(Γ_m, S_Γ) form expanders for squarefree m with large prime factors. Their diameter is O(log |Γ_m|) = O(log m). Because G has no finite quotient, (ker τ, 1) maps onto H_m × 1 (paper, proof of (3)), so Γ_m = H_m × H_m ∋ (ρ(w), 1). Hence the distance is ≤ 2·diam. ∎

Decision problem. MODCHAIN asks: given (w, p, L) with p in binary and L in unary, is λ_p(w) ≤ L? It is in NP: guess transitions and check (γ − (w,1))·frame = O by scalar multiplication on E(F_p). Its hardness is OPEN; it amounts to finding short words in Cayley graphs of SL2(Z/m)². Under (4) it is trivially YES once L ≥ C log m(p).

### Proposition G (decidable side, routine; no novelty claimed)

1. K algebraically closed: LINE is decidable (Nullstellensatz on the Grassmannian charts). The answer is always YES when d ≤ 2N−3 (classical incidence count; e.g. Harris, Algebraic Geometry, Thm 12.8).
2. K real closed: decidable (Tarski). K = Q_p: decidable (Ax–Kochen–Ershov).
3. K = F_q: decidable, and in NP for dense input (witness: two vectors; check F(su+tv) ≡ 0). The answer is always YES when N > d(d+1)/2.
   *Proof.* Chevalley gives a point p ∈ H(F_q), since N+1 > d. Write F(p + tv) = Σ_{i=1}^d t^i F_i(v). Restricted to a complement V′ ≅ F_q^N of p, the forms F_i have total degree d(d+1)/2 < N. By Chevalley–Warning they have a common nonzero zero v, and span(p, v) ⊂ H. ∎
   So for fixed d (fixed tensor order) and fixed q the problem is finite. NP-hardness needs d → ∞; the dense regime d ≈ √(2N) is OPEN.
4. Lines on complete intersections of quadrics (input: a list of quadratic forms) are NP-complete over every finite field and NP-hard over every field.
   *Proof.* Given 3SAT, write the solution set as a homogeneous quadratic system Σ in (x0, x): clause equations homogenized by x0, plus x_i² = x_i x0. Over every field, x0 = 0 forces x = 0, so the projective solutions are Boolean points with x0 = 1. Add a coordinate y that does not appear. The cone X = V(Σ) ⊂ P(x0, x, y) over the finite Boolean set has vertex e_y, and its lines are exactly the joins of e_y with points of Sol. So X contains a line ⟺ the formula is satisfiable. ∎
   Over Q and R a single quartic V(Σ_k G_k²) has the same real/rational lines, so LINE is NP-hard there. That hypersurface is singular. NP-hardness for smooth inputs in polynomial time is OPEN, because the t:fano selection is exhaustive and the degree needed is ~dim P.

## 3. Candidates set aside

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C1.3 | Q(t) via sphere + non-square denominator | DEAD (method) | K1 | A witness with a pole at rational p forces the specialised decoding-pole locus to have a Q-point at p. For a fixed non-square a(t) that happens only on a thin set of p (Hilbert irreducibility). LINE(Q(t)) itself OPEN, although H10(Q(t)) is undecidable (Moret-Bailly Cor. 1.4). |
| C1.4 | C(t1,t2), f.g. fields over C, via a uniform projective cover of A¹ | DEAD (method) | K0 | Poonen 2009 Prop. "P:function fields over C" (read): no W → P¹ with π(W(k)) = A¹(k). |
| C1.5a | F_q(t) via universal anisotropic forms (C₂) | DEAD | K2 | The boundary needs an anisotropic form, so ≤ e² variables (Tsen–Lang). A universal subform needs ≥ e² variables, so the total exceeds e². |
| C1.5b | F_q(t) via a quadric surface / hermitian pencil decoder | DEAD | K1 | f(w) = −det(h1 − w h0) must be a norm for all w, but its leading coefficient −det h0 is a local non-norm at some place; take w large there. |
| C1.7 | NP-complete at fixed order d over F_q | DEAD as stated | K2 | N > d(d+1)/2 is always YES; the remainder is finite. |
| C2.1 | integral/unimodular isotropic planes over Z, O_k | DEAD | K1 | Saturation: Gr(Z) = Gr(Q), and F_1(H) is closed. Same problem as over Q (over O_k only a Steinitz-class decoration is added). |
| C2.2 | lines over Z/p^k | DEAD | K1 | Finite; nothing beyond Prop. G(3). |
| C4.1 | stand-alone "fixed complex tensor: each length-L layer constructible over Q (so Tarski-decidable on Q-points), the union c.e.-complete" | DEAD as new | K0 | This is t:lines(2) restated. The same shape is Mikhailova's 1958 undecidable orbit membership for a fixed f.g. subgroup of SL4(Z) acting on A¹⁶_C with rational marks. Two web searches found no other prior art. What t:lines adds is that the relation is intrinsic to H (no chosen automorphisms). |
| C3.3 | NP-hardness with explicit-coordinate marks | OPEN | K2 | Marks have exponential size; the reduction is exponential. |

## 4. Open questions, ranked

1. **LINE over Q(t)** (H10(Q(t)) is undecidable unconditionally). This needs an affine-to-projective reduction over Q(t), i.e. a decoder whose pole locus has Q(p)-points at every real algebraic p, or a projective Diophantine model of Z in Q(t) (Denef's self-twist curve gives the group 2𝓔(K) ≅ Z projectively; multiplication is the affine part). Highest value: it would give the first unconditional result over a field finitely generated over Q.
2. **LINE over C(t1,t2) / Q_p(t)** (H10 undecidable by Kim–Roush, Eisenträger, Moret-Bailly). Poonen's Prop. rules out the uniform A¹-cover over C-function fields; is PROJ(C(t1,t2)) even undecidable?
3. **Global function fields unconditionally**: PROJ(F_q(t)) without CTSSD. Note: the paper's t:fano works there, but in characteristic p ≤ d the tensor reading is only polynomial.
4. **Hardness for smooth input tensors** over F_q (dense, d ≈ √(2N)) and over R (∃R-completeness), with a polynomial-time smoothing step replacing the exhaustive t:fano search.
5. **HCHAIN with B binary**: PSPACE-hard? This would need a group with PSPACE-hard space-bounded (filling-length) word problem, transported through ρ with height ≍ log-norm.
6. **MODCHAIN hardness** and the expansion bound for non-squarefree m(p) (Bourgain–Varjú-type results for SL2 × SL2 at arbitrary moduli).

