# Crossovers from the algebraic-complexity, rank and real-algebra entries

2026-12-05. Home entries #7, #10, #18, #20, #22, #24, #30.
Sources read in this repository (snapshot 2d19a81):
- #18: `PortfolioCrossoverTheoremsIII/SparseRankThree.md` (Theorem 1, Theorem 2), `ManinAIFrontiers/completion/PROOF.md`, `.../BinaryEncodedLabels.md`.
- #30: `HexagonGeometryAndProofs/ConstantRelativeBellGap.md` (Laplacian Bell bounds; exact degree diagram; linear-degree family).
- #22: `HexagonResearchExtensions/TransversalPutinar.md` (Theorems 1, 2), `BoxFacetRates.md`.
- #14: `RationalPointDecision/NormGuard.md` (opening theorem).
- #9: crosswalk statement plus `ComplementaryDeltaMatroids` (hard regime "even with a fibre member supplied").
- #26: `PortfolioCrossoverTheoremsIII/LocalRingCounting.md` (Theorem, parts 1-2).
- #11: crosswalk statement (one scalar, one sample, co-c.e.-complete identifiability; full trajectory always identifies).

Throughout, "Theorem 1 of #18" means: for every finite-presentation affine family S -> A^1_Z (or affine scheme S over Z with no parameter) one constructs, in time linear in the arithmetic-circuit size of S including the bit size of constants, a symmetric partial matrix pattern with only 0/1 observations (plus, in the family case, one observed scalar t at a symmetric pair of positions), all diagonal entries unobserved, observed off-diagonal graph of maximum degree <= 7, such that the scheme of completions cut out by the 4x4 minors is isomorphic to S over the parameter line, for all commutative rings, with all scheme structure; every completed matrix has rank 3 at every residue field and is PSD over every ordered field. I read this statement and its proof (sections 1-3) in the source. I use it as a black box; every result below inherits its written-proof status.

---

## T1. Integral identifiability of rank-three completion is co-c.e.-complete  (#18 x #11)

**Statement.** There is one fixed symmetric 0/1 pattern Pi of observed degree <= 7 with all diagonals blank and one observed integer n >= 0 such that:
1. for every n, Pi(n) has an integral rank-3 completion, computable from n;
2. the set {n : Pi(n) has exactly one integral rank-3 completion} is co-c.e.-complete (Pi^0_1-complete);
3. by contrast, for every pattern and every observed data, uniqueness of the completion over C, over R and over each Z_p or Q_p is decidable; uniqueness over Q (patterns varying) is Turing-equivalent to the complement of Hilbert's tenth problem over Q.

**Entries used.** #18 Theorem 1 (above). #11 supplies the shape: one unknown, one observation, co-c.e.-complete identifiability against a decidable "complete data" regime. DPRM (Davis-Putnam-Robinson-Matiyasevich): there is P in Z[n, w_1..w_k] with {n >= 0 : exists w in Z^k, P(n,w)=0} c.e.-complete.

**Status.** PROVED (inherits #18's written proof).

**Proof.** Let S -> A^1_Z = Spec Z[t] be the affine family with coordinates (z, w_1..w_k) and equations
  z^2 - z = 0,  (1 - z) w_i = 0 (1 <= i <= k),  z P(t, w) = 0.
It is of finite presentation. For an integer n, S_n(Z) is computed as follows. Z is a domain, so z in {0,1}. If z = 0 then w = 0 and the third equation holds; this is exactly one point. If z = 1 the second equations are empty and the third is P(n,w) = 0. Hence
  |S_n(Z)| = 1 + #{w in Z^k : P(n,w) = 0}.
Apply #18 Theorem 1 to S, getting the fixed pattern Pi with observed scalar t. A completion of Pi(n) with integer entries is a Z-point of the completion scheme lying over t = n, and the isomorphism over A^1 identifies these bijectively with S_n(Z). Part 1: the point z = w = 0 gives a completion; it is computed by the polynomial inverse of the isomorphism (all auxiliary coordinates are triangular unit-coefficient eliminations, #18 section 2). Part 2: Pi(n) has a unique integral completion iff P(n, .) has no integral zero; the latter set is Pi^0_1-complete by DPRM. Membership: the complement "there exist two distinct integral completions" is Sigma^0_1, since completions are finite integer tuples verified by evaluating 4x4 minors. Part 3: over C the completion scheme X is explicit (4x4 minors with the data substituted); "X(C) is one point" is decided by a Groebner basis of the radical (dimension 0 and vector-space dimension 1 of the coordinate ring of X_red). Over R uniqueness is a first-order sentence, decided by Tarski. Over Z_p and Q_p it is a first-order sentence of Q_p (Z_p is definable), decided by Ax-Kochen-Ershov. Over Q: by Theorem 1 with no parameter applied to the same construction with an arbitrary integral system F(w) = 0 in place of P(n,w), rational uniqueness holds iff F has no rational zero (the case analysis z in {0,1} is identical over the field Q); conversely rational uniqueness of a given pattern is the negation of an existential statement over Q ("two distinct rational completions"), hence reduces to HTP(Q). QED.

**Self-audit.** Smallest case: P = n - w^2 (so the c.e. set is the squares): Pi(4) has three completions (z=0; z=1,w=+-2), Pi(3) has one. Consistent. Weak point: none beyond #18 Theorem 1; the gadget uses only that Z is a domain and is a scheme over Z[t] of finite presentation. "Exactly rank 3" vs "rank <= 3": #18 says every completion has rank 3 at every residue field, so the two readings agree.

**Why new.** Searched this repository's 518 `completion` files for "unique completion / uniquely complet / identifiab / exactly one completion": hits are unrelated (determinantal representations, ODE identifiability, rank-two exact-rank tests). `ManinAIFrontiers/completion/PROOF.md` line 83 already has "no computable witness bound" at width three, a different statement.

**Weakest step.** Part 3 over Z_p relies on Ax-Kochen-Ershov decidability of Th(Q_p) (classical, not re-read).

---

## T2. Shortlex-first rank-three completion over a finite field is FP^NP-complete, even with a completion supplied  (#18 x #9)

**Statement.** Fix a finite field F_q, with F_q ordered so that 0 < 1 < (other elements). Input: a symmetric partial matrix over F_q; output: the lexicographically first rank-<=3 completion, the blank entries of the upper triangle read in row-major order, or "none". Then:
1. this problem is FP^NP-complete (under metric reductions), already for 0/1 patterns of observed degree <= 7 with all diagonals blank;
2. hardness persists when the instance comes with one completion supplied;
3. the decision version (existence) is NP-complete on the same class.

**Entries used.** #18 Theorem 1, applied over the ring F_q (Theorem 1 covers all commutative rings, characteristic two included). #9 supplies the transferred phenomenon: shortlex canonization in an FP^NP-complete regime that stays hard when a fibre member is supplied. Krentel's theorem (M. Krentel, The complexity of optimization problems, JCSS 36 (1988)): the lexicographically maximum satisfying assignment of a CNF is FP^NP-complete; complementing the variables gives the same for lexicographically minimum, with "unsatisfiable" as a possible output. (Not re-read in source.)

**Status.** PROVED.

**Proof.** Membership. Prefix search: for each blank position in order and each of the q values in order, ask the NP oracle whether some completion extends the current prefix with this value (certificate: the remaining entries; verification: Gaussian elimination over F_q showing rank <= 3). At most q times the number of blanks queries.

Hardness. Let phi be a 3-CNF on x_1..x_m. Form phi' on (y, x_1..x_m) with clauses (y or C_j). Lexmin satisfying assignment of phi' is: y = 0 followed by lexmin(phi) if phi is satisfiable; otherwise y = 1, x = 0. So lexmin(phi') computes lexmin(phi) or "unsatisfiable", and the assignment y = 1, x = 0 is always satisfying (this is the supplied witness for part 2).

Encode phi' as an arithmetic circuit system S over Z: an input wire for each variable with u^2 - u = 0; a negated literal 1 - u as a wire m with m + u = 1; for each clause (l_1 or l_2 or l_3 or l_4) a wire c computed by gates c = (1-l_1)(1-l_2)(1-l_3)(1-l_4) and the output test c = 0. Over a field, u^2 = u forces u in {0,1}; given input values every gate wire is uniquely determined; and c = 0 iff some literal is 1. Hence S(F_q) is in bijection with satisfying assignments of phi'. Apply #18 Theorem 1 (no parameter): a 0/1, degree <= 7, diagonal-free pattern whose F_q-completions are in bijection with S(F_q).

Order the vertices. Let vertex 1 be the anchor vertex A_1 of #18 section 1, which every completion forces to be the standard basis vector e_1 in the Gram coordinates; let vertices 2, ..., m+2 be the template vertices V_y, V_{x_1}, ..., V_{x_m} = (u, u, 1) of the input wires; order the rest arbitrarily. Position (1,1) is blank (diagonal) with forced value 1. Positions (1, j), 2 <= j <= m+2, are blank: A_1 is observed only against the initial triples and one vertex of the first chain triple, and V_u is observed only against its private frame, its comparator D, its two readouts, its successor and possibly a constant pin (#18 sections 1-3). Their value is e_1 . V_u = u, the input bit. All later entries are polynomial functions of the input bits (unique wire values, then triangular eliminations, then Gram entries). Therefore the row-major lexicographic order on completions agrees with the lexicographic order on input assignments (y, x_1, ..., x_m), and the lex-first completion encodes lexmin(phi'). The supplied completion is the image of y = 1, x = 0, computable by evaluating the circuit and the inverse isomorphism. Part 3: existence of a completion iff phi satisfiable (take phi itself, no y), and membership is clear. QED.

**Self-audit.** Smallest case: phi = (x_1) gives lexmin x_1 = 1; the pattern's entry (1,3) must equal 1 in every completion; matches. Hidden trap checked: if some (1, j) position were observed, the order argument would fail; the private-frame design of #18 makes all pins go to private frames, never to A_1, so these positions are blank. Characteristic 2: #18 proves the isomorphism over every ring; signs such as D = (1,-1,0) become (1,1,0) without harm since Theorem 1 is stated over Z.

**Why new.** Clone search for "FP^ / lexicograph / shortlex" among completion files: `FourLogspaceResults/Matrices.md` shows the rank-ONE lexicographically first completion is in logspace; nothing at rank three. Together they give a rank threshold for shortlex completion: logspace at rank one, FP^NP-complete at rank three (rank two left open here).

**Weakest step.** Krentel's theorem cited from memory; the reduction type (metric) is inherited from it.

---

## T3. Exact counts of rank-three completions over every finite local ring: #P- and C=P-completeness  (#18 x #26, #16)

**Statement.** Fix any finite commutative local ring R (for example F_q for any q, or Z/p^k, or F_q[pi]/(pi^e)). For 0/1 symmetric patterns of observed degree <= 7 with all diagonals blank:
1. counting completions over R whose 4x4 minors vanish is #P-complete under parsimonious reductions;
2. deciding whether two such patterns have the same number of completions over R is C=P-complete.
Contrast: #26 counts determinant-constrained transporters over finite local algebras, even with the nilpotency index e growing, in deterministic polynomial bit time; #16 has C=L-complete equality for its sources. So the counting tractability of #26 does not extend from orbit schemes to the general scheme class realized by rank-three completion, already at e = 1, unless #P = FP.

**Entries used.** #18 Theorem 1 over the ring R. #26 Theorem part 1-2 (read) for the contrast only. #16 (crosswalk) for the C=L/C=P contrast only.

**Status.** PROVED (the theorem); the contrast clauses are interpretive.

**Proof.** Membership in #P: a completion is a tuple of elements of the fixed finite ring R with fixed encodings; vanishing of all 4x4 minors is checked in polynomial time (there are polynomially many minors of a polynomial-size matrix; each is a fixed-size determinant over R). Each completion is one accepting path.

Hardness: use the circuit system S of T2 for a CNF phi (without y). Over a local ring the only idempotents are 0 and 1 (if u^2 = u then u(1-u) = 0 and u, 1-u are not both in the maximal ideal, so one is a unit and the other is 0). Negation wires m + u = 1 are uniquely determined; the clause wire is a product of elements of {0,1}, hence lies in {0,1}, and equals 0 iff some literal is 1. So S(R) is in bijection with satisfying assignments. #18 Theorem 1 over R makes the completion count equal |S(R)| = #SAT(phi). Parsimonious.

Part 2. Membership: equality of two #P functions is C=P by definition. Hardness: "#SAT(phi) = k" (phi, k binary) is C=P-complete. Build a CNF psi_k on b = ceil(log2(k+1)) variables expressing "the binary number y is < k" (standard comparator CNF of size O(b)); it has exactly k satisfying assignments. The two patterns from phi and psi_k have equal counts iff #SAT(phi) = k. QED.

**Self-audit.** R = Z/4: u^2 = u has solutions 0, 1 only (2^2 = 0, 3^2 = 1): correct. Non-local finite rings would add idempotents (for example Z/6 has 3, 4), which is why the theorem is stated for local rings.

**Why new.** `CohenLenstraTensorAndCurveCrossovers/CountingRankTwoCompletions.md` proves the rank-TWO count #P-complete over F_q for q >= 7 (parsimonious in characteristic >= 7). T3 is weaker in rank (three) but covers every finite local ring, including F_2..F_5 and nonreduced rings, with a uniform degree-7 pattern class, and adds C=P-completeness of count equality.

**Weakest step.** None beyond #18 Theorem 1; novelty is modest.

---

## T4. Dimension-graded ring ladder for rank-three completion; rational case reduces to #14's dimension n+2  (#18 x #14)

**Statement.** For a symmetric partial matrix with rational data let X be its rank-3 completion scheme over Q (4x4 minors), of computable dimension. Let COMPL_Q(<= n) be rational rank-3 completion restricted to instances with dim X <= n, and AFF_Q(<= n) the existence of a rational point on an affine Q-variety of dimension <= n given by integral equations.
1. AFF_Q(<= n) <=_m COMPL_Q(<= n), already on 0/1, degree <= 7, diagonal-free patterns; and COMPL_Q(<= n) <=_m AFF_Q(<= n). So the dimension-graded problems are polynomial-time many-one equivalent.
2. Given an oracle deciding rational points on smooth projective geometrically integral Q-varieties of dimension n+2, COMPL_Q(<= n) is decidable by a finite disjunction of nonadaptive queries, and every finite set of rational completions of such an instance can be listed.
3. Over Z: integral rank-3 completion of 0/1 degree-7 patterns is undecidable already when dim X <= 10; it is decidable when dim X <= 0.
4. Over R, C, Q_p, Z_p (any pattern, data in the respective ring given algebraically): decidable. Over F_q and over every fixed finite local ring: NP-complete (T2, T3).

**Entries used.** #18 Theorem 1. #14 (`RationalPointDecision/NormGuard.md`, opening theorem, read): for a number field k and n >= 0, an algorithm deciding k-points on smooth projective geometrically integral k-varieties of dimension n+2 yields algorithms deciding whether any k-variety of dimension <= n has a k-point, and computing all k-points when finite, by an effective finite disjunction of nonadaptive queries. Sun Zhi-Wei, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021): solvability over Z of a single polynomial equation in 11 unknowns is undecidable (cited, not re-read).

**Status.** PROVED (parts 1, 2, 4 inherit #18 and #14 written proofs; part 3 inherits Sun's theorem).

**Proof.** 1. Given integral equations defining an affine Q-variety V of dimension <= n, clearing denominators is unnecessary (integral by hypothesis); view them as an affine scheme over Z and apply Theorem 1 of #18. The completion scheme is isomorphic to it over Z, hence over Q, so dim X = dim V_Q <= n and X(Q) = V(Q) bijectively. Conversely X is itself an explicit affine Q-variety (after scaling the rational data, the minors have integer coefficients) of dimension <= n.
2. X_red is a Q-variety of dimension <= n with the same rational points; its equations are computable (radical). Apply #14 with k = Q.
3. Take any F in Z[w_1..w_11]; for F nonconstant, V(F) has dimension <= 10. By Sun, existence of integral zeros on this class is undecidable (the constant polynomials are trivially decidable and can be excluded). Apply Theorem 1: integral completions correspond to V(F)(Z), and dim X = dim V(F) <= 10. If dim X <= 0, X(C) is finite and computable (Groebner basis, then solve), and one checks which points are integral.
4. R: Tarski. C: Nullstellensatz/Groebner. Q_p, Z_p: Ax-Kochen-Ershov decidability of Th(Q_p). Finite rings: T2, T3. QED.

**Self-audit.** Dimension is preserved because Theorem 1 is an isomorphism of schemes, not merely a bijection of points. Edge: #14 needs a variety of dimension <= n; an empty X is trivially handled. Part 3's dimension-one case (integral points on curves) is not claimed either way: Siegel's finiteness is ineffective in general.

**Why new.** `HypothesisWorldExtensions/Arithmetic.md` proves HTP(Q) equivalence for rank-one projector feasibility in dimension three, a different problem; no file combines completion with #14's n+2 transfer or grades by completion-scheme dimension. Novelty: moderate-low; the content is the dimension bookkeeping.

**Weakest step.** Part 2 depends on #14's written proof (Poonen's Chatelet bundle input); part 3's numeric threshold 10 depends on Sun's 11-unknown theorem.

---

## T5. Zero-margin box certificates for Laplacian Bell forms, with #30's degree as a lower bound  (#22 x #30)

**Statement.** Let G be a connected graph with n >= 2 vertices and Laplacian L, and Q_box the quadratic module in R[x_1..x_n] generated by g_i = 1 - x_i^2 (the contraction relaxation of +-1 observables). Put f_gamma = gamma - x^T L x and beta_C = max over {+-1}^n of x^T L x = 4 MaxCut(G), as in #30.
1. f_gamma lies in Q_box iff gamma >= beta_C. In particular a Putinar certificate exists at zero margin, unlike the transversal-corner situation of #22, where products g_1...g_k + eps need degree Omega(eps^{-1/(2k)}) and none exists at eps = 0.
2. Writing D_box(gamma) for the least Putinar degree, for every gamma >= beta_C:
   d_Bool(gamma) <= D_box(gamma) <= D_box(beta_C) < infinity,
   where d_Bool is the Boolean sum-of-squares degree of #30.
3. Consequently D_box(beta_C) >= 2s+2 on #30's clique-plus-triangles family, and D_box(beta_C) = Omega(|V(G)|) on #30's second family. So the box certificate is finite at the exact classical optimum but its degree is linear in the number of vertices.
4. The same holds for the two-family form gamma - a^T L b on [-1,1]^{2n}.

**Entries used.** #22 Theorem 2 (read): product of k generators with independent gradients at p, plus eps, needs degree >= c eps^{-1/(2k)}; none at eps = 0. #30 (read): beta_C = 4 MaxCut; the one- and two-family minimum classical certificate degrees coincide; first family exact Boolean degree 2s+2 for beta_C <= gamma < beta_*; second family d_SoS(gamma) = Theta(|V|) for beta_C <= gamma <= beta_C + (beta_Q - beta_C)/288. Marshall's boundary Hessian theorem (M. Marshall, Representations of non-negative polynomials having finitely many zeros, Ann. Fac. Sci. Toulouse 15 (2006); also Positive Polynomials and Sums of Squares, AMS 2008, section 9.5; cited, not re-read): if Q is Archimedean, f >= 0 on K = {g >= 0}, f has finitely many zeros in K, and at each zero p the boundary Hessian condition holds, then f lies in Q. With n active generators forming local parameters t_1..t_n at p, BHC reduces to: in the expansion of f in t, the linear part is sum a_i t_i with every a_i > 0.

**Status.** PROVED, given Marshall's theorem (classical) and #30's written proof.

**Proof.** Archimedean: n - sum x_i^2 = sum g_i lies in Q_box.

Nonnegativity and zeros. On the box K = [-1,1]^n, if x has a coordinate x_i in (-1,1), then s -> (x + s e_i)^T L (x + s e_i) is a quadratic with leading coefficient L_ii = deg(i) >= 1, strictly convex, so its value at s = 0 is strictly below its value at one endpoint of the admissible s-interval. Hence the maximum of x^T L x on K is attained only at vertices, it equals beta_C, and for gamma = beta_C the zero set of f in K is the finite set of maximum-cut sign vectors. For gamma > beta_C, f > 0 on K.

Boundary Hessian condition at a maximum cut x*. Near x*, K = {g_i >= 0 for all i}, and the g_i have gradients -2 x*_i e_i, so t_i = g_i are local parameters with x_i = x*_i (1 - t_i)^{1/2}, dx_i/dt_i (0) = -x*_i / 2. Since df/dx_i = -2 (Lx)_i,
  a_i = df/dt_i (0) = x*_i (L x*)_i = deg(i) - sum_{j ~ i} x*_i x*_j = 2 cut_i(x*),
where cut_i is the number of cut edges at i. At a maximum cut, flipping i changes the cut by uncut_i - cut_i <= 0, so cut_i >= deg(i)/2 >= 1/2, hence cut_i >= 1 and a_i > 0. Marshall's theorem gives f_{beta_C} in Q_box. Only if: evaluating a certificate at a maximum-cut vertex (where every g_i = 0) gives gamma - beta_C >= 0. This proves 1.

2. Adding the constant gamma - beta_C (a square, degree 0) to a certificate for f_{beta_C} gives one for f_gamma of the same degree, so D_box is nonincreasing. If f_gamma = sigma_0 + sum sigma_i g_i with every term of degree <= D, reduce modulo the Boolean ideal (x_i^2 - 1): every g_i becomes 0, so f_gamma = sigma_0 on {+-1}^n, a Boolean sum-of-squares certificate of degree <= D in #30's convention (twice the maximal degree of a squared polynomial). Hence d_Bool(gamma) <= D_box(gamma).

3. Insert #30's values at gamma = beta_C.

4. On [-1,1]^{2n}, a^T L b <= (a^T L a + b^T L b)/2 <= beta_C because (a-b)^T L (a-b) >= 0. Equality forces a and b to be maximum-cut vertices (by the one-family argument) and a - b in ker L = R1; since a, b are sign vectors and a constant sign vector has cut 0 < MaxCut, a = b. So the zeros are the finitely many (x*, x*). The linear coefficients of f in the 2n local parameters are x*_i (L x*)_i / 2 = cut_i > 0 for both families. Marshall applies; the Boolean reduction and #30's one-family/two-family degree equality give the lower bound. QED.

**Self-audit.** Smallest case: G = K_2, L = [[1,-1],[-1,1]], beta_C = 4. Here 4 - (x_1 - x_2)^2 = 2(1 - x_1^2) + 2(1 - x_2^2) + (x_1 + x_2)^2 holds identically, an explicit degree-2 certificate in Q_box; it matches part 1. The linear coefficients at x* = (1,-1) are 2 cut_i = 2 > 0. Why #22's lower bound does not fire: #22's target is a product with no linear part at the corner; here f has strictly positive linear part in every active generator, which is the BHC regime. Hidden trap checked: a maximum-cut vertex with an isolated vertex would give a_i = 0; connectivity excludes this.

**Why new.** No repository file under `HexagonGeometryAndProofs` or `HexagonResearchExtensions` mentions Marshall or boundary Hessian. Finite convergence of Lasserre's hierarchy under strict complementarity (Nie, 2014) makes part 1 close to folklore. The new content is the sandwich in part 2 and the linear lower bound in part 3: an exact finite box certificate whose degree must be Omega(|V|).

**Weakest step.** Marshall's theorem is cited from memory; I checked the BHC hypotheses (Archimedean, finitely many zeros, n independent active generators, positive linear coefficients) against its standard statement.

---

## T6 (corollary, low novelty). ER-completeness of real rank-three completion on the degree-7 class, with automatic PSD  (#18 x #16)

**Statement.** For 0/1 symmetric patterns of observed degree <= 7 with all diagonals blank, real rank-<=3 completion is complete for the existential theory of the reals, and every real completion is automatically PSD of rank 3. Hence #16's ER-complete stationary-realization problems and this completion class are polynomial-time inter-reducible.

**Status.** PROVED; mostly KNOWN in substance. `RankTwoAndRingUniversality/PSDCompletion.md` already proves binary PSD rank-TWO completion ER-complete with free diagonals. T6 only adds the degree-7 bound and rank three.

**Proof.** Membership: quantify three real coordinates per vertex and impose the observed inner products (Gram form, valid because #18 forces every completion to be a Gram matrix in R^3). Hardness: an ETR instance (an integral polynomial system) is an arithmetic circuit of polynomial size; #18 Theorem 1 gives a pattern of linear size whose real completions correspond bijectively to real solutions; PSD comes from the Gram form over the ordered field R. Inter-reducibility with #16 is transitivity of ER-completeness. QED.

---

## Killed or abandoned (see the candidate log for one-liners)
- candidate 05 sharp rank cutoff: KNOWN (`ManinAIFrontiers/completion/PROOF.md` line 81: identity-block padding for r >= 3).
- candidate 06 #18 into #28 over Z: typecheck/barrier check. Grunewald-Segal decide GL_n(Z)-orbit problems, and #28 compiles isomorphism problems, not existence problems.
- candidate 07 #18 into TI over F_q: typecheck. TI over F_q is in NP and coAM, so it is not NP-hard unless PH collapses; also a type mismatch.
- candidate 08 Putinar blow-up for the box Bell form: barrier check. The BHC holds, so the certificate exists at zero margin; this became T5.
- candidate 09 noncommutative blow-up at beta_Q: typecheck. #30 gives a degree-2 certificate at beta_Q.
- candidate 10 det_n + eps with principal-minor generators: typecheck. det + eps is not nonnegative on the set; the diagonal restriction is #22's box theorem verbatim.
- Others: see LOG.
