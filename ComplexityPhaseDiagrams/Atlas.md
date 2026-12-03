# The atlas of multi-parameter complexity phase diagrams (2026-12-03)

Informal only. Status tags: KNOWN (cite) / PROVED (here) / PLAUSIBLE / KILLED / OPEN.
"(recall)" = cited from memory, not re-checked against the paper during writing; verify before relying on it.
Sources checked during writing: Skopenkov arXiv 2008.00492 (gap claim in FWZ); Shitov arXiv 1611.01559 and Schaefer–Štefankovič arXiv 1612.04338 (tensor rank = ∃Th(ring)); Molloy–Reed near-Δ colouring (via secondary citation).
Legend in diagrams: `P` polytime, `N` NP-complete (or NP-hard, decidable), `U` undecidable / c.e.-complete, `?` open, `T` trivial (always yes), `#` #P-hard / NP-hard to approximate, `R` ∃R-complete.

---------------------------------------------------------------------
## D1. Smooth immersion of closed m-manifolds in R^{m+c} (ours)
Knobs: m, c (parity), b_1, category, target. Source: [ImmersionCutoffExtensions](../ImmersionCutoffExtensions/README.md).

Even c, slice at fixed c, rows m, columns b_1 (orientable, Euclidean target):

```
 m \ b_1      0        1        2        ...     >= s0
 <= 2c-1      P        P        P                 P
 2c           dec      dec      dec               dec        (exact class open)
 2c+1         dec      N-hard   ?  (2 quadratics) ...  U
 >= 2c+2      U        U        U                 U
```
Category knob (TOP): for c >= 6 and m <= 5c/2 - 5 the U region disappears (decidable), so the TOP diagram has its U boundary pushed from m = 2c+2 to at least m = 5c/2 - 4. PL codim 2: dec m <= 4, U m >= 5.
Odd c: complexity open (Samelson product data; no hardness unless c ≡ 1 mod 8).
Lines: m = 2c+2 (slope 2), m = 5c/2 - 5 (slope 5/2, TOP), embeddings with boundary m = 3c+3 (slope 3), Manin–Weinberger m = 10c+1 (slope 10).
Order parameter: cup square e^2 = p_{c/2} (quadratic). b_1 counts the number of simultaneous integral quadratic equations.

## D2. Hilbert's tenth problem, (degree d, number of variables n), over N (KNOWN; Jones 1982, Matiyasevich, Siegel, Manders–Adleman, Sun)
```
 n \ d     1     2        3     4     8     12   ...  2668  ~1e45
 1         P     P        P     P     P     P         P     P      (one-variable: rational root test)
 2         P     dec      ?     ?     ?     ?         ?     ?
 3..8      P     dec/N    ?     ?     ?     ?         ?     ?
 9         P     dec/N    ?     ?     ?     ?    ...  ?     U
 19        P     dec/N    ?     ?     ?     ?         U     U
 38        P     dec/N    ?     ?     U     U         U     U
 58        P     dec/N    ?     U     U     U         U     U
```
- d = 1: over Z, linear Diophantine systems are in P (Smith normal form). Over N this column is integer programming, which is NP-complete. KNOWN. (Correction: the table's d = 1 column is the Z answer.)
- d = 2: decidable (Siegel 1972; Grunewald–Segal for one equation), NP-hard already for a x^2 + b y = c (Manders–Adleman 1978). KNOWN. NP membership of one general quadratic in many variables: OPEN (same gap as our D1 b_1=1).
- d = 3: decidability OPEN for every n >= 2 (n = 2 is a question on cubic curves; general n open).
- d = 4: U with 58 variables (Jones 1982 table (recall): (4,58),(8,38),(12,32),(16,29),(20,28),(24,26),(28,25),(36,24),(96,21),(2668,19),(2e5,14),(6.6e43,13),(1.3e44,12),(4.6e44,11),(8.6e44,10),(1.6e45,9)). Over Z: 11 unknowns (Sun 2021). 
- Systems of quadratics, r equations: r = 1 dec; r = 2 OPEN; r >= r0 U (some fixed r0; any degree-4 universal equation unfolds to a fixed-size quadratic system). This "r-axis" is exactly the b_1 axis of D1.
Shape: P column | thin N column | open column | U region with a hyperbola-like frontier (log d against n).

## D3. (k,s)-SAT: exactly k distinct literals per clause, each variable in at most s clauses (KNOWN; Tovey 1984, Kratochvíl–Savický–Tuza 1993, Gebauer–Szabó–Tardos 2011)
```
 s \ k    2    3    4    5    ...  k
 <= f(k)  P    T    T    T         T      (always satisfiable)
 > f(k)   P    N    N    N         N
 f(3)=3, f(4)=4, f(k) = (1+o(1)) 2^{k+1}/(e k)
```
- Sharp dichotomy for every k >= 3: T for s <= f(k), NP-complete from s = f(k)+1 (KST). KNOWN.
- The location f(k) is unknown for k >= 5, but there is NO unknown phase: an instance of "boundary position unknown, phase structure known". The boundary is exponential (Lovász Local Lemma is tight; GST).

## D4. Random k-SAT, (k, clause density α) and (2+p)-SAT, (p, α) (KNOWN; Cheeseman–Kanefsky–Taylor 1991, Mitchell–Selman–Levesque 1992, Monasson–Zecchina–Kirkpatrick–Selman–Troyansky 1999, Achlioptas–Kirousis–Kranakis–Krizanc 2001, Achlioptas–Coja-Oghlan 2008, Coja-Oghlan 2010, Ding–Sly–Sun 2015)
```
 α (k large):  0 ---- easy (algorithms) ---- ~2^k ln k / k ---- clustered/shattered, no known poly algorithm ---- 2^k ln2 - (1+ln2)/2 ---- UNSAT whp
```
- Satisfiability threshold α_s(k) = 2^k ln 2 − (1+ln 2)/2 + o_k(1) (DSS). Algorithmic barrier ≈ 2^k ln k / k (shattering, A–CO; Fix algorithm reaches it, CO). Hard band in between: average-case, not worst-case.
- (2+p)-SAT: threshold α = 1/(1−p) for p <= 2/5 (AKKK), continuous transition; for p > 2/5 discontinuous with exponential resolution cost. p_c ≈ 2/5 is a TRICRITICAL POINT (Monasson et al. Nature 1999). Literal triple-like point in the complexity literature, 27 years old. Credit them.
- Easy–hard–easy along α: re-entrant, because α is not an inclusion knob.

## D5. Graph k-colouring, (k, max degree Δ) (KNOWN; Brooks 1941, Garey–Johnson–Stockmeyer 1976, Emden-Weinert–Hougardy–Kreuter 1998, Molloy–Reed 2001/2014)
```
 k \ Δ   2    3    4    5    6   ...  Δ large
 2       P    P    P    P    P        P
 3       T    P(B) N    N    N        N
 4       T    T    P(B) N    N        N
 ...                                  N up to k = Δ - k_Δ - 1
 k>=Δ+1  T    ...                     P for k >= Δ - k_Δ   (k_Δ ≈ √Δ: largest t with (t+1)(t+2) <= Δ)
```
(B) = Brooks line k = Δ (P: only K_{Δ+1} obstructs, Δ >= 3).
- Boundary at large Δ: Δ − k ≈ √Δ. NONLINEAR (square-root law). Exact for Δ >= Δ0 (Molloy–Reed; hardness side EHK (recall)).

## D6. Graph k-colouring on a surface of Euler genus g (KNOWN + OPEN)
```
 k \ g    0 (plane)        >= 1
 3        N (GJS)          N
 4        T (4CT)          ?   (4-colourability of toroidal/fixed-surface graphs, recall: open)
 5        T                P (Thomassen 1997: finitely many 6-critical graphs per surface)
 >= H(g)  T                T (Heawood / Ringel–Youngs)
```
- Along k at g = 0: P(k=2), N(k=3), T(k>=4): re-entrant easy–hard–easy (k is not an inclusion knob).
- The open cell (4, g>=1) is sandwiched between N (k=3) and P (k=5), and between T (g=0) and the unknown. Classic "unknown sandwiched" cell.

## D7. Embeddability EMBED_{k→d} of simplicial k-complexes in R^d (KNOWN, one dispute; Matoušek–Tancer–Wagner 2011, Čadek–Krčál–Vokřínek 2017, MSTW 2018, de Mesmay–Rieck–Sedgwick–Tancer 2020, Filakovský–Wagner–Zhechev SODA 2020, Skopenkov arXiv 2008.00492)
```
 d \ k   1    2      3       4      5      6      7  ...
 2       P    -      
 3       P    N,dec  N,dec
 4       P    ?      N       N
 5       P    P      N?      U      U
 6       P    P      P       N/U?   U      U
 7       P    P      P       P      ?(5,7) U      U
 ...     P for 2d >= 3(k+1) (metastable range)      U just below (FWZ, k >= 5)
```
- P in the metastable range 2d >= 3k+3, d >= 3 (CKV; MTW for codim). KNOWN.
- U for codimension 0 and 1 with d >= 5 (MTW via Novikov). KNOWN.
- FWZ: U for almost all (k,d) outside the metastable range; Skopenkov (2008.00492) claims a gap for codimension > 1. Status DISPUTED (we have not checked whether a fix exists).
- Low-dimensional cells: d = 3 decidable and NP-hard (MSTW, dMRST); (2,4) decidability OPEN.
- In (m,c) = (k, d−k) coordinates the P boundary is m = 2c − 3, slope 2, parallel to D1's lines.

## D8. Extension of maps A→Y over X ⊇ A, Y (d−1)-connected (KNOWN; Čadek–Krčál–Matoušek–Vokřínek–Wagner 2013/14)
```
 dim X:   <= 2d-2     2d-1        2d (d even)    2d (d odd)
          P           dec (recall) U              ? (recall)
```
- U at dim X = 2d for d even: the obstruction is the Hopf/Whitehead quadratic form, Diophantine. Parity of d plays the role of the parity of c in D1. Line slope 2 again.

## D9. Tensor rank, (order t, ground ring R) (KNOWN; Håstad 1990, Shitov 2016, Schaefer–Štefankovič 2016)
```
 t \ R    F_q     Q             R       C        Z
 2        P       P             P       P        P (Smith form)
 >= 3     N       ≡ ∃Th(Q)      R       ≡ ∃Th(C) U
```
- Row t >= 3 is "rank = existential theory of the ring" (Shitov; S–Š). So the second axis is a pure order parameter: the column decides the phase, the row only switches the problem on.
- Q cell: OPEN in the literature; undecidable if Z is Diophantine in Q (conditional; not established in the literature).
- P directly adjacent to U at (t = 2 → 3, Z): NO NP band.

## D10. Small universal Turing machines, (states, symbols) (KNOWN, recall; Rogozhin 1996, Neary–Woods 2009, Kudlek 1996, Pavlotskaya; survey Margenstern 2000 "Frontier between decidability and undecidability")
```
 symbols \ states   2     3     4     5     6    ...  9    15
 2                  D     D     ?     ?     ?         ?    U
 3                  D     ?     ?     ?     ?         U
 4                  D?    ?     ?     ?     U
 5                  ?     ?     ?     U
 6                  ?     ?     U
 9                  ?     U
 18                 U
```
- U (standard universality) at (15,2),(9,3),(6,4),(5,5),(4,6),(3,9),(2,18) (recall). Decidable halting at (2,2),(3,2),(2,3),(2,4)? (recall). Wide open band.
- Frontier is a HYPERBOLA (states × symbols ≈ const), as in D2 and D11.
- The open band is populated by Collatz-type problems (BB(6) contains Antihydra, a Collatz-like question; bbchallenge 2024 settled BB(5)).

## D11. Post correspondence and matrix mortality (KNOWN, recall)
- PCP(n pairs): n = 1 trivial, n = 2 decidable (Ehrenfeucht–Karhumäki–Rozenberg 1982), n = 3, 4 OPEN, n >= 5 U (Neary 2015).
- Mortality (dimension n, number of matrices k): k = 1 decidable; n = 2 OPEN; 3×3 with 6 matrices U (Cassaigne–Halava–Harju–Nicolas 2014); 2 matrices U in dimension ~15 (same). Hyperbolic frontier n vs k again.

## D12. Group presentations (KNOWN + OPEN)
- Worst case, number of relators r: r = 1 word problem solvable (Magnus 1932); r = 2 OPEN; fixed small r U (Borisov 1969; Collins 1986) (recall exact counts).
- Small cancellation, continuous knob λ: C'(λ) with λ <= 1/6 solvable in linear time (Dehn algorithm, hyperbolic). Whether there is a critical λ_c < 1/2 above which the word problem can be U: not known to us; OPEN to us (K0 not done).
- Random groups, Gromov density model (k, density δ): δ < 1/2 infinite hyperbolic (word problem linear time), δ > 1/2 trivial or Z/2 whp (Gromov 1993; Ollivier 2005). Sharp transition at 1/2; property (T) appears at δ > 1/3 (Żuk). A true thermodynamic phase diagram, both phases decidable.

## D13. Approximate counting, hard-core model (Δ, fugacity λ) (KNOWN; Weitz 2006; Sly 2010; Sly–Sun 2014; Galanis–Štefankovič–Vigoda 2016)
```
 λ < λ_c(Δ) = (Δ-1)^{Δ-1}/(Δ-2)^Δ  : FPTAS (P)
 λ > λ_c(Δ)                         : no FPRAS unless NP = RP (#)
```
- The computational boundary is EXACTLY the uniqueness threshold of the Gibbs measure on the infinite Δ-regular tree. λ_c(Δ) ~ e/Δ: nonlinear. Same for antiferromagnetic 2-spin systems (Sinclair–Srivastava–Thurley, Li–Lu–Yin). Complex λ: hardness outside a cardioid-type region (Peters–Regts; Bezáková–Galanis–Goldberg–Štefankovič). Treated in [ProblemsAsDials.md](ProblemsAsDials.md); listed here for the cross-diagram laws.

## D14. Inference phase diagrams (KNOWN; Decelle–Krzakala–Moore–Zdeborová 2011; Zdeborová–Krzakala 2016 review)
- Planted SBM with q groups vs SNR: impossible / hard / easy. Hard band exists only for q >= 5 (q <= 4 continuous, no hard band). The hard band opens at a tricritical-type point where a continuous transition becomes first order. Exact analogue of D4 (2+p)-SAT at p = 2/5.

---------------------------------------------------------------------
## Cross-diagram laws (with verdicts)

L1. "Boundaries are linear in the knobs." KILLED. Counterexamples: D5 (Δ − k ≈ √Δ), D3 (s ≈ 2^{k+1}/ek), D13 (λ_c ~ e/Δ), D2/D10/D11 (hyperbolic frontiers).
L1'. Refinement: boundaries are linear exactly when the knobs are DIMENSIONS and the mechanism is a connectivity range (Freudenthal / Blakers–Massey / Haefliger metastable): D1 (m = 2c+2, 5c/2 − 5, 3c+3), D7 (2d = 3k+3), D8 (dim X = 2d). PLAUSIBLE. Slopes are small rationals: 2 = first quadratic operation (cup square / Whitehead product), 3 = triple (Massey / Haefliger–Weber deleted product), 5/2 TOP. Conjecture: slope = degree of the first nonlinear cohomology operation the obstruction theory reaches. PLAUSIBLE, not proved.
L1''. When the knobs are SIZES of an encoding (variables, degree, states, symbols, matrices, pairs), the undecidability frontier is a hyperbola-type curve "capacity(knob1, knob2) ≥ const", e.g. n·log d in D2, states × symbols in D10. KNOWN observation (Margenstern 2000 survey names "the frontier"); our contribution only the cross-family comparison. PLAUSIBLE.

L2. "A thin NP band sits between P and U." KILLED as general: D9 (Z column: P→U directly), D10/D11 (no hard decidable band known), D12 (one-relator decidable, no NP layer reported). 
L2'. TRUE in the Diophantine families: D2 (d=1 P, d=2 N, d=3 ?, d=4 U), D1 (b_1 = 0 P-ish, 1 N, 2 ?, s0 U), D9 over Q, D8. In all these the N layer is "one quadratic equation" (Manders–Adleman), the ? layer is "two quadratics / one cubic", the U layer is "a system of quadratics = degree 4". PLAUSIBLE as a law; PROVED as a description for D1 and D2 (D1 reduces to D2 by our written proofs). Universal staircase: P | N (one quadratic) | ? (two quadratics or one cubic) | U.

L3. "Unknown regions are sandwiched between two known phases." PROVED for monotone (inclusion) knobs: if increasing a knob enlarges the instance set, complexity is monotone along it, so known-easy sets are down-sets and known-hard sets are up-sets; the unknown region is their complement, a band between them. Every open cell in D1, D2, D6, D7, D10, D11, D12 sits so. Not a deep law: it is order theory. See [FrameworkAndLaws.md](FrameworkAndLaws.md).
L3'. Re-entrance (easy–hard–easy) occurs only along non-inclusion knobs: D4 (α), D6 (k at g=0: P,N,T), D5 (k at fixed Δ: P,N,P,T). PROVED (contrapositive of L3).

L4. "Triple points." In worst-case diagrams a point where three phases meet is rare; what occurs is a corner where a P line, an N line and the U region approach with an open cell at the corner (D1 at (2c+1, b_1 = 2), D2 at (d=3), D6 at (4, g=1)). KNOWN genuine tricritical points exist only in average-case / statistical diagrams (D4 p = 2/5, D14 q between 4 and 5). Empirical law: at the worst-case "triple point" sits an OPEN problem, not a point. PLAUSIBLE (6/6 diagrams with three phases).

L5. "Parity switches." The quadratic obstruction exists only in even (co)dimension: D1 (c even), D8 (d even), odd c open in D1 with a mod-8 refinement. KNOWN mechanism (graded commutativity: x^2 = −x^2 for odd degree), PLAUSIBLE as a universal knob in homotopy-theoretic diagrams.

L6. "Open cells are number theory." D1 (pairs of quadratics), D2 (cubics), D9 (∃Th(Q)), D10 (Collatz-type). Counterexamples: D6 (4-colouring on torus), D7 ((2,4) embedding), D12 (two relators). KILLED as universal; holds in 4/7.

L7. "Boundary position may be unknown while phase structure is known" (D3 f(k), D5 small Δ). Distinct from unknown phase. KNOWN in each case; worth recording as a separate kind of ignorance.

L8. "The phase is decided by one column/order parameter" (D9: ∃Th(ring); D1: e^2 = p; D13: tree uniqueness). See [ProjectionAndOrderParameters.md](ProjectionAndOrderParameters.md).

## Three strongest greater truths
1. Diophantine staircase: every diagram whose hardness comes from integral algebra has the same 4-step shape P | NP (one quadratic) | open (two quadratics / one cubic) | undecidable (quadratic systems), and our immersion diagram is a literal pullback of the H10 (degree, number of equations) diagram along b_1 = number of quadratic equations.
2. Dimension knobs give linear boundaries whose slopes are degrees of the first nonlinear operation (2 for cup square / Whitehead, 3 for triple products); size knobs give hyperbolic capacity frontiers; combinatorial-density knobs give exponential or square-root boundaries tied to the Local Lemma or to tree uniqueness.
3. Worst-case diagrams have no true triple points: where three phases would meet sits an open problem. Genuine tricritical points (hard band opening) are known only in average-case diagrams ((2+p)-SAT p = 2/5; SBM q = 5).

## Best next thread
Test L1' quantitatively: predict the next slope. If the Massey triple product is the next nonlinear operation, the "two-quadratics" open cell of D1 should be bypassed at slope 3 (m ~ 3c), matching EmbeddingsWithBoundary's 3c+3. Concretely: is closed-manifold immersion at m = 2c+1, b_1 = 2 decidable iff pairs of quadratics are, and does a cubic (triple-product) encoding give U on a line of slope 3 for closed manifolds? That would turn the atlas law into a theorem in one family.

## Verdicts
L1 KILLED. L1' PLAUSIBLE. L1'' PLAUSIBLE (prior art Margenstern). L2 KILLED. L2' PLAUSIBLE (description PROVED for D1, D2). L3 PROVED (trivial). L3' PROVED. L4 PLAUSIBLE (worst-case) / KNOWN (average-case tricritical points, Monasson et al., DKMZ). L5 PLAUSIBLE. L6 KILLED as universal. L7 KNOWN. D7 codim>1 boundary DISPUTED (Skopenkov). D9 Q-cell conditional on Z being Diophantine in Q.
