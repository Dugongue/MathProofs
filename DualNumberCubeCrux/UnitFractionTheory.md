# The visible theory of the dual-number cube: Egyptian fractions with affine links decide the positive-existential theory of (Q; +, squares)

**Setting.** The *visible theory* of the dual-number cube has as universe the nonzero integers (register values) and contains, among others, the relations

- (E) every linear relation among reciprocals, a_1/x_1 + ... + a_k/x_k = a_0, with integer constants (intermediate sums may be arbitrary rationals);
- (A) every binary affine relation βx + αy = c.

All of these are definable in PAIR(T) for T = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x (slope dictionary: register values are denominators of unit-numerator slopes; label-0 hyperedges add slopes; affine links are single hyperedges). Throughout, "the fragment E+A" means the existential theory of (Z∖{0}; all relations (E), all relations (A)). It is a fragment of the visible theory, so every reduction *to* E+A is a reduction to PAIR(T).

**Headline.**

1. (PROVED) The positive-existential theory of (Q; 0, 1, +, Sq), Sq = the set of rational squares, reduces to E+A by a disjunctive truth-table reduction. No coprimality, divisibility, rigid piece or reader is used.
2. (PROVED, a corollary of 1) The elliptic barrier already lives in E+A: deciding E+A computes the rank of every elliptic curve over Q with full rational 2-torsion. It also decides whether any split hyperelliptic curve y² = ∏(x − e_i) has a rational point with y ≠ 0. Reciprocal linear arithmetic without affine links is decidable, so the affine links alone cause the jump.
3. (CONDITIONAL) If Büchi's problem has a positive answer over Q, then Hilbert's tenth problem over Q reduces to E+A, hence to PAIR(T). By a theorem of Vojta, as reported in the literature, this follows from the Bombieri–Lang conjecture for surfaces. So under Bombieri–Lang: if H10(Q) is undecidable, so is PAIR(T).
4. (PROVED) Coprime multiplication of registers implies c.e.-completeness inside the visible theory, with one Egyptian identity in place of Robinson's identity. This settles the open implication in form 7 of the crux list (exact signs; the version up to sign is a sketch).
5. (PROVED, a meta-result) No algebraic obstruction to a bypass exists. Over Q, without integrality, the same language defines inversion through SL₂(Z), hence multiplication. Any proof that E+A (or the visible theory) cannot define addition must use integrality of the denominators.
6. No bypass (thick addition or multiplication on values) was found. Every candidate reduces to one of the known crux forms. The candidates and their reductions are listed in §6.

---

## 1. Reciprocal coordinates and the homogeneous form of (E)

**Lemma 1.1 (inhomogeneous equations add only constants).** Let Σ_{i=1}^k a_i/x_i = a_0 with a_0 ≠ 0. Every solution has some |x_i| ≤ C, with C computable from the a_i. Hence the solution set is a finite union of sets obtained by fixing some x_i to constants and imposing a homogeneous system on the rest.

*Proof.* |1/x_i| ≤ 1, so |a_0| ≤ Σ|a_i|·max|1/x_i|, giving max|1/x_i| ≥ |a_0|/Σ|a_i|. Fix that coordinate to one of finitely many values and recurse on k. A system of several equations is handled the same way. Pick a rational form φ equal to 1 on the affine solution space whenever the space does not contain 0. This is the descent step of reciprocal linear arithmetic. ∎

**Lemma 1.2 (parametrisation).** Let V ⊂ Q^k be a linear subspace, V = ℓ(Q^{d}) for integral linear forms ℓ = (ℓ_1, ..., ℓ_k). Then (1/x_1, ..., 1/x_k) ∈ V with x_i ∈ Z∖{0} iff there are u ∈ Z^d and M ∈ Z∖{0} with x_i ℓ_i(u) = M for all i. Equivalently, x_i = M/ℓ_i(u) with M a common multiple of the nonzero numbers ℓ_i(u).

*Proof.* Clear denominators in r = 1/x ∈ V. ∎

So the fragment E+A asks for integral points on intersections of Egyptian hyperplanes (in reciprocal coordinates) with binary affine relations (in value coordinates). An affine relation βx_i + αx_j = c reads M(βℓ_j + αℓ_i) = cℓ_iℓ_j in the parameters. It is homogeneous only when c = 0.

**Squares in E+A (PROVED).** For squarefree e:

x ∈ e·Z² ∖ {0}  ⟺  ∃ values j, n, n', m:  n = 2j − 1,  n' = n + 2,  1/n − 1/n' = 2/m,  m = 4ex − 1.

*Proof.* n, n' are odd, hence nonzero, and 1/n − 1/n' = 2/(nn') forces m = nn' = 4j² − 1. Then 4ex − 1 = 4j² − 1, i.e. ex = j². Since e is squarefree and e | j², we get e | j and x = e(j/e)². Conversely, take j = √(ex) ≠ 0. ∎
*Check.* e = −1, x = −324: j = 18, n = 35, n' = 37, m = 1295 = 4·324 − 1, and 1/35 − 1/37 = 2/1295 ✓.

---

## 2. The projective lemma

**Lemma 2.1.** Let V = ℓ(Q^{d}) ⊂ Q^{k+1}, with coordinates indexed 0..k, and let t_0, ..., t_k be squarefree integers. Consider the E+A instance I(V, t): values x_0, ..., x_k, Egyptian equations saying (1/x_0, ..., 1/x_k) ∈ V, and x_i ∈ t_i Z² for every i (by §1). Then

I(V, t) is solvable  ⟺  ∃ w ∈ V with all w_i ≠ 0 and w_i/w_0 ∈ t_0 t_i · Q*² for i = 1..k.

*Proof.* (⟹) Put w = (1/x_i)_i ∈ V. Then w_i/w_0 = x_0/x_i ∈ (t_0Z²)(t_iZ²)^{-1} ⊂ t_0t_iQ*².
(⟸) Scale w to an integral vector and write w = ℓ(u). Put P = ∏_j w_j (a nonzero integer) and M = t_0 w_0 P². Then x_i := M/w_i is an integer, since w_i | P. Its square class is that of t_0 w_0 w_i, i.e. t_0 · t_0 t_i = t_i. So x_i ∈ t_i Z². Finally (1/x_i) = w/M ∈ V. ∎

The point is that square-class conditions are invariant under rescaling, so the hidden common multiple M is harmless. Conditions that do change under rescaling (an actual squaring map on reciprocals, for example) do not pass to the projective level. See §5.

---

## 3. Main theorem

**Theorem 3.1 (PROVED).** There is a computable map sending each positive-existential sentence φ of (Q; 0, 1, +, Sq) to finitely many E+A instances I_1, ..., I_r such that φ holds iff some I_j is solvable.

*Proof.* Write φ in disjunctive form. Each disjunct is ∃z ∈ Q^k: Az = b ∧ ⋀_{i ∈ I} Sq(z_i), with rational A and b. Homogenise: W = {(z_0, z) : Az = b z_0} ⊂ Q^{k+1}. A solution is a point of W with z_0 = 1 and z_i ∈ Q² for i ∈ I. Projectively this is w ∈ W, w_0 ≠ 0, w_iw_0 ∈ Q² ∪ {0}. Guess the set Z ⊆ I of indices with w_i = 0 and add these equations to W. Project W onto the coordinates {0} ∪ (I∖Z); call the image W′. Coordinates outside I are unconstrained, and the projection eliminates them. Now we need w ∈ W′ with w_0 ≠ 0, w_i ≠ 0 and w_i/w_0 ∈ Q*² for i ∈ I∖Z. By Lemma 2.1 with all t_i = 1 this is the solvability of I(W′, 1). The Egyptian equations of W′ have rational coefficients; clearing denominators gives integer constants. ∎

**Numeric checks of Lemma 2.1 in the elliptic case** (two instances, residues not ±1; see §4 for the instance). E: y² = x³ − 36x, e = (0, 6, −6), point (−3, 9). Then x − e_i = (−3, −9, 3), so s = (−3, −1, 3) and w = (1, −3, −9, 3), P = 81, M = 6561. Values: x_0 = 6561 = 81², x_1 = −2187 = −3·27², x_2 = −729 = −27², x_3 = 2187 = 3·27². Equations: 1/x_1 − 1/x_2 = 2/2187 = 6/x_0 ✓, and 1/x_1 − 1/x_3 = −2/2187 = −6/x_0 ✓.
E: y² = x³ − 25x, point (−4, 6). Then x − e_i = (−4, −9, 1), s = (−1, −1, 1), w = (1, −4, −9, 1), M = 1296. Values: x_0 = 36², x_1 = −18², x_2 = −12², x_3 = 36². Equations: 1/x_1 − 1/x_2 = 5/1296 = 5/x_0 ✓, and 1/x_1 − 1/x_3 = −5/1296 ✓.

---

## 4. Consequences

**Corollary 4.1 (barrier in E+A, PROVED).** Let E: y² = (x − e_1)(x − e_2)(x − e_3), with distinct integers e_i. For s = (s_1, s_2, s_3) in the finite 2-descent set S_E, the instance

values x_0, x_1, x_2, x_3;  1/x_1 − 1/x_2 = (e_2 − e_1)/x_0;  1/x_1 − 1/x_3 = (e_3 − e_1)/x_0;  x_0 ∈ Z²,  x_i ∈ s_iZ²

is solvable iff s = δ_2(P) for some P ∈ E(Q) ∖ E[2].
*Proof.* Here V = {(Z, X − e_1Z, X − e_2Z, X − e_3Z)}. By Lemma 2.1, solvability is equivalent to x := X/Z ≠ e_i with x − e_i ∈ s_iQ*² for all i. Then ∏(x − e_i) is a nonzero square because s_1s_2s_3 is a square, and P = (x, y) is the required point. The converse is the same computation. ∎
δ_2(E[2]) is explicit, and E(Q) ≠ E[2] can be detected by computing torsion. So |δ_2(E(Q))| = 2^{rank+2} is computable from E+A. In particular a decision procedure for E+A decides the congruent number problem (e = (0, n, −n)). This removes from the earlier barrier the rigid piece, the readers, the sign ε and the coprimality gadget.

**Corollary 4.2 (PROVED).** E+A decides whether a split hyperelliptic curve y² = ∏_{i=1}^{k}(x − e_i) has a rational point with y ≠ 0. Take the finitely many square-class vectors s with s_i | 2∏_{j≠i}(e_i − e_j) and ∏ s_i a square, and apply Lemma 2.1 with V = {(Z, X − e_iZ)}. For genus ≥ 2 no algorithm is known (Faltings gives finiteness, not an algorithm). More generally E+A decides rational solvability of systems of linear equations in nonzero squares, which includes all smooth intersections of diagonal quadrics.

**Corollary 4.3 (CONDITIONAL).** Büchi's problem over Q asks for M such that every sequence a_0, ..., a_{M−1} of rational squares with second differences 2 has the form a_n = (z + n)². If it has a positive answer, then

y = x²  ⟺  ∃ a_0, ..., a_{M−1} ∈ Sq:  a_{n+1} − 2a_n + a_{n−1} = 2,  a_1 − a_0 = 2x + 1,  y = a_0

is a positive-existential definition of squaring in (Q; +, Sq). Then 2xy = (x+y)² − x² − y² defines multiplication, so Hilbert's tenth problem over Q reduces to E+A (Theorem 3.1), and hence to PAIR(T).
*Status of the hypothesis.* Vojta (Contemp. Math. 270, 2000) derived Büchi's problem with M = 8 from the Bombieri–Lang conjecture for surfaces. That the proof covers Q and number fields is stated in the survey literature (Pasten–Pheidas–Vidaux 2010; Vidaux). I have read only secondary statements of Vojta's theorem. I have not checked whether his conclusion allows finitely many exceptional sequences, which would make the definition above non-uniform.
*Reading.* Under Bombieri–Lang, a decision procedure for PAIR(T) would decide H10(Q). Equivalently: Bombieri–Lang plus undecidability of H10(Q) imply that PAIR(T) is undecidable.

**What this does not give.** Unconditional undecidability. Over Z, Büchi's problem would make (Z; +, Sq) undecidable, and Xiao (arXiv 2412.16740, unrefereed) claims this unconditionally with five terms. The E+A fragment does not reach Z, however. Linear relations among square values over Z need ternary addition of values, which is the missing primitive. The Egyptian relations supply addition only projectively, up to the hidden scale M.

---

## 5. The exact missing piece for multiplication of slopes

**Proposition 5.1 (PROVED).** Let σ(ρ) = ρ/(1 + ρ) and τ(ρ) = ρ + 1. On the set U of unit fractions, σ is the affine link n ↦ n + 1, and τ is a linear relation. As Möbius maps, τσ^{-1}τ = [[0,1],[−1,0]]: ρ ↦ −1/ρ. Hence in any structure containing (Q; +) and the graph of σ on all of Q, inversion is definable. Then 1/x − 1/(x+1) = 1/(x² + x) gives squaring, and multiplication follows. With the integer predicate on slopes (available in the cube) one gets the existential theory of (Q; +, ×, Z), which contains H10(Z). So "σ on every slope" implies c.e.-completeness. This is the lower-unipotent form of the crux.

In E+A, σ applies only to unit fractions, and τ(1/n) = (n+1)/n is a unit fraction only for n = ±1. So the composite is blocked exactly by integrality.

**Corollary 5.2 (meta, PROVED).** Drop integrality and let the variables of an E+A system range over Q, with x_i = 1/ρ_i for nonzero rational ρ_i. Then Proposition 5.1 shows that the language defines every relation definable in (Q; +, ×). So any variety over Q is, up to projection, cut out by Egyptian-affine equations. Consequently no Zariski-density, dimension or derivative argument can show that E+A fails to define addition on values. A proof of impossibility has to be arithmetic (integrality of denominators). One example of a killed algebraic statement: a *single* Egyptian relation F(x) + G(y) + H(z) = 0 with no auxiliary values never contains a Zariski-dense subset of {z = x + y} or {z = xy}. Applying ∂_x∂_y gives H″ = 0, respectively (wH′)′ = 0, and either forces H to be constant. This shows that auxiliaries are essential, and nothing more.

**Answer to "what is missing for multiplication of slopes."** Exactly one of the equivalent forms: σ on non-unit slopes (the lower unipotent on free vertices), inversion of a slope, or a scale-dependent relation that survives the passage to the projective level. Theorem 3.1 shows that scale-invariant conditions (square classes) pass freely. So in the rational picture multiplication is needed only through squaring, and Büchi's problem over Q replaces it, conditionally.

**Several frames.** One frame gives a rational point of P¹, and square-class conditions on its readers give the curves of Corollary 4.2. A homogeneous affine tie between readers of two frames, Q_1(p_1,q_1) = αQ_2(p_2,q_2) with primitive pairs, is not a rational-point condition: it fixes the representatives, so it is a height condition. A pair of ties gives f(x_1) = g(x_2) for ratios f, g of split quadratics, plus such a height condition. Theorem 3.1 shows the frames are not needed for the rational-point content. A linear subspace of reciprocals already provides every projective linear space, with arbitrary square classes on its coordinates.

---

## 6. Bypass candidates (kill-first)

| # | Candidate | Verdict |
|---|---|---|
| B1 | Thick + or × from one Egyptian relation on three values | KILLED (§5, derivative identity) |
| B2 | Hidden parameters of 1/x + 1/y = 1/z made visible: (x, y, z) = (a(a+b), b(a+b), ab) after normalisation, a = gcd(x, z), b = gcd(y, z) | KILLED as a bypass: it needs "g = gcd(x, z)", i.e. divisibility by a value, which is crux form 3 |
| B3 | Inhomogeneous Egyptian equations as a source of divisibility among hidden linear forms | KILLED: Lemma 1.1, they only fix coordinates to constants |
| B4 | Divisibility relation t² ∣ w − λt with μ = 0: w = t(λ + kt), and 1/t − λ/w = k/(λ + kt) is definable; its inverse is t + λ/k | KILLED as a bypass: k becomes visible only by inverting a non-unit slope, which is σ on non-unit fractions (Prop. 5.1) |
| B5 | Two D-relations on one w with moduli t, t′: w = tt′ + μ needs t′ ≡ λ (mod t) and t ≡ λ′ (mod t′) | KILLED: only boundedly many pairs for λ = λ′ = 1; in general thin |
| B6 | Robinson's identity on values | needs visible multiplication; not new |
| B7 | Thickness of four-term relations as a test | the (x, y)-projection of 1/x + 1/y = 1/z + 1/w is all of Z² (z = x, w = y), so projection thickness is not a valid kill test for Egyptian relations; one must test the graph itself |
| B8 | Coprime multiplication {(a, b, ab) : gcd(a, b) = 1} | not constructed. If available: c.e.-complete (§7) |
| B9 | Barrier inside E+A | SURVIVES, PROVED (Cor. 4.1), strengthened to Theorem 3.1 |

Count for B2. The solutions of 1/x + 1/y = 1/z with |x|, |y| ≤ N are d·(a(a+b), b(a+b), ab), and there are O(N^{1+ε}) of them. Thin.

---

## 7. Coprime multiplication implies undecidability inside the visible theory

**Proposition 7.1 (PROVED for exact signs).** Suppose the visible theory defines CM = {(a, b, ab) : gcd(a, b) = 1}. Then it defines addition on nonzero integers, and PAIR(T) is c.e.-complete.

*Proof.* (i) *Coprime addition.* Let gcd(a, b) = 1 and a + b ≠ 0. Then s = a + b iff there are s, P, Q, W with gcd(a, s) = gcd(b, s) = 1 (coprimality gadget), (a, s, P), (b, s, Q), (a, b, W) ∈ CM, and 1/P + 1/Q = 1/W (E). Indeed the last equation reads (a + b)/(abs) = 1/(ab), i.e. s = a + b. Conversely, s = a + b satisfies gcd(a, s) = gcd(b, s) = gcd(a, b) = 1.
(ii) *Addition.* z = x + y iff there are t, s, r with gcd(x, t) = 1, s = x + t, gcd(r, t) = 1, y = r + t, gcd(s, r) = 1, z = s + r, each sum taken by (i). A suitable t exists by the Chinese remainder theorem. For primes p | xy take t ≢ 0, and for primes p | x + y take t ≢ −x (mod p). The two conditions coincide when p divides both x + y and xy, and t can also be chosen so that t, s, r ≠ 0. Then gcd(s, r) = gcd(x + t, y − t) = gcd(x + t, x + y) = 1.
(iii) Squaring m + 1 = (n + 1)² is in E+A, and 2xy = (x + y)² − x² − y² gives multiplication. Shifting all variables to be ≥ 1, as in the cross-sort argument for reciprocal arithmetic, makes Hilbert's tenth problem reducible. ∎

*Up to sign (SKETCH).* If only w = ±ab is available, (i) gives s ∈ {±a ± b}. Imposing the same relation at (a + 1, b, s + 1), with the coprimality side conditions arranged by the same CRT shifting, excludes the wrong signs except for |a|, |b| ≤ 1. I have not written out the case analysis in full.

---

## 8. Literature (how each item was read)

1. **Reciprocal linear arithmetic** (Egyptian equations with integer unknowns, no affine links) is decidable. This was proved earlier in this series with an Ax–Kochen–Ershov step, and Lemma 1.1 is its descent step. No external source on the decidability of unit-fraction systems was found in two targeted searches.
2. **Büchi's problem; Vojta.** Vojta, *Diagonal quadratic forms and Hilbert's tenth problem*, Contemp. Math. 270 (2000) 261–274: Bombieri–Lang for surfaces implies Büchi's problem with M = 8. The survey literature states that the proof works over Q and number fields. *Secondary statements only* (survey abstract, Vidaux's survey snippet, Xiao's introduction). Implication here: Corollary 4.3.
3. **Xiao, arXiv 2412.16740 (v3, 2025).** Claims an unconditional positive answer to Büchi's problem over Z with five terms. With Büchi's argument this gives undecidability of integer solvability of systems of diagonal quadratic forms. *Abstract read; unrefereed.* Implication: none directly. Our fragment reaches only the rational version (§4).
4. **Pasten, Pheidas, Vidaux, A survey on Büchi's problem**, Zap. Nauchn. Sem. POMI 377 (2010). *Abstract and a secondary summary.* Rational analogue of the problem: open unconditionally, as far as I found.
5. **Lipshitz (1978); Bel'tyukov (1976).** ∃Th(Z; +, |) is decidable. Lipshitz (1977/78): undecidable over real-quadratic rings. *Secondary.* Implication: the visible theory has neither + nor general | on values, so no direct reduction. The divisibility relation D gives only congruences modulo squares of values with a fixed offset.
6. **Starchak, ISSAC 2021.** Positive-existential quantifier elimination for ⟨Z; 1, +, ⊥⟩. *Secondary.* Coprimality with addition stays decidable, so (C) is not the source of hardness.
7. **Robinson's question; Woods; Richard.** (N; S, ⊥) and (Z; S, |) define arithmetic in *first-order* logic (Richard, JSL 1985 and later; Woods' thesis 1981, conditional on the Erdős–Woods conjecture in the ⊥ case). *Secondary summaries (Cégielski's papers).* Implication: none for existential definability, which is what PAIR(T) needs. Existential (Z; S, ⊥) is decidable by item 6.
8. **Michel, Arch. Math. Logic 46 (2007) 123–148**, *Computational complexity of logical theories of one successor and another unary function.* From the bibliographic record and a search snippet: the theory of (N; x+1, x^c) is decidable. *Abstract not seen.* Implication: affine maps plus squaring on values alone are tame. The hardness of E+A comes from (E) together with (A).
9. **Khangheshlaghi, Tent, arXiv 2503.02121.** The Farey graph has an axiomatised ω-stable theory of Morley rank ω. *Abstract read.* Implication: the pure Farey graph (the hidden layer without slope addition) is tame. All hardness comes from coupling it with addition of slopes.
10. **Martínez-Ranero, arXiv 2611.05687.** Multiplication is positive-existentially definable in (O_{K,S}; +, |) iff the unit group is infinite. *Abstract (earlier reading).* Implication: none, because it needs + on the main sort.
11. **Cornelissen–Zahidi, arXiv math/0412473.** Conditional definitions of Z in Q with few universal quantifiers. *Abstract read.* Not relevant to existential reductions here.
12. **Manin–Weinberger, arXiv 2007.10632.** Undecidability of integer bilinear systems. *Search snippet.* By Lemma 1.2, E+A is a bilinear system x_iℓ_i(u) = M with no linear equation linking the x-sort to the u-sort. Undecidability of general bilinear systems uses such links, and these links are exactly the cross-sort relation EQ.

**Sandwich.**
RLA (decidable) ⊊ E+A ≤ visible theory ≤ PAIR(T) ≤ c.e.
∃⁺Th(Q; +, Sq) ≤ E+A, which contains rank computation for full-2-torsion curves and rational points on split hyperelliptic curves.
Under Bombieri–Lang (Vojta): H10(Q) ≤ E+A.
No known undecidable theory was reduced to E+A unconditionally.

---

## ESTABLISHED
- Theorem 3.1: ∃⁺Th(Q; 0, 1, +, Sq) reduces to Egyptian-fraction equations with binary affine links (E+A), hence to PAIR(T).
- Corollary 4.1: the elliptic barrier holds already for E+A, with a four-value instance checked numerically on y² = x³ − 36x and y² = x³ − 25x.
- Corollary 4.2: E+A decides rational points on split hyperelliptic curves and on intersections of diagonal quadrics.
- Proposition 7.1: coprime multiplication implies c.e.-completeness, via the identity 1/(as) + 1/(bs) = 1/(ab) ⟺ s = a + b.
- Proposition 5.1 and Corollary 5.2: σ on all slopes implies c.e.-completeness; over Q the language is universal, so any impossibility proof must be arithmetic.
- Lemma 1.1, Lemma 1.2, and the squares gadget inside E+A.

## KILLED
- B1–B5, B7 of §6. Every value-level bypass tried reduces to crux form 3 (divisibility by a value) or form 6 (σ on non-unit slopes).
- "Projection thickness" as a kill test for multi-term Egyptian relations.
- "The barrier needs a rigid piece": it does not.

## SURVIVES
- Thick addition or multiplication on values in the visible theory: neither found nor refuted.
- Unconditional reduction of H10(Q), or of any known undecidable problem, to PAIR(T).
- Whether ∃⁺Th(Q; +, Sq) is equivalent to H10(Q) unconditionally (this is the rational Büchi problem).

## NEXT
1. Make Corollary 4.3 unconditional for a weaker target. Any positive-existential definition of x ↦ x² in (Q; +, Sq) together with the extra visible relations (coprimality, D, readers) would do. These relations are not scale-invariant, so first find which of them survive the projective passage of Lemma 2.1.
2. Check Vojta's statement in the original: does it cover Q, and does it allow finitely many exceptional sequences?
3. Look for an integral, not projective, use of (E): a system whose hidden scale M is pinned by an affine relation with c ≠ 0, so that the linear relations among squares become integral. This is where Xiao's Z-result would apply.

## Weakest steps
- Corollary 4.3 depends on Vojta's theorem as reported in secondary sources, and on uniformity (no exceptional sequences).
- Theorem 3.1 is a disjunctive truth-table reduction (it guesses zero coordinates), not a many-one reduction to a single instance.
- The definability of (E) and (A) in PAIR(T) is taken from the slope dictionary and was not re-derived here.
- Proposition 7.1 up to sign is a sketch.
