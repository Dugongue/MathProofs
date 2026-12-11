# Repaired Manin statement for cubic hypersurfaces with 4 ≤ n ≤ 8: diagonal cases proved; the conditional cases are not discharged; the nonary case reduced to a Hessian-layer bound

## 0. Setting

**The source statement.** We work with the Left to Solve statement `wp-manin-conjecture` (author @whiteblueman), repaired as **RM**:
- n ≥ 2;
- Gs is a *finite* set of homogeneous polynomials;
- in **RM-strict**, ρ = rank Pic(X); in **RM-weak**, ρ is existential.

The hypotheses are those of the file:
- (H1) F ∈ Q[x_0, …, x_n] is homogeneous of degree d with 1 ≤ d ≤ n;
- (H2) X = {F = 0} ⊂ P^n is smooth by the Jacobian criterion over C;
- (H3) Zariski density: every homogeneous G that vanishes at every primitive integer zero of F vanishes on X(C).

The conclusion is that countFn F Gs e (B) ~ c·B·(log B)^{ρ−1} with c > 0 and e = n + 1 − d.

**This package.** Throughout, d = 3, and m = n + 1 ≥ 5 is the number of variables. Then e = n − 2 = m − 3. After clearing denominators we may take F ∈ Z[x]. This changes neither X nor countFn.

**Notation.**
- |x| is the max-norm.
- N(P) = #{x ∈ Z^m ∖ {0} : F(x) = 0, |x| ≤ P}.
- N*(P) is the same count restricted to primitive x.
- With Gs = ∅, countFn F ∅ e (B) = N*(B^{1/e})/2.
- For a box ℬ ⊂ R^m, N(P, ℬ) = #{x ∈ Z^m : F(x) = 0, x ∈ Pℬ}.
- For a weight w ∈ C_c^∞(R^m), N_w(P) = Σ_{F(x)=0} w(x/P).
- H(x) = det(∂²F/∂x_i∂x_j) is the Hessian, a form of degree 3m − 6 ≥ 9.
- 𝔖 is the singular series and J(ℬ) the singular integral (the real density of the cone F = 0 in ℬ, as defined below).

## 1. Preliminary lemmas

**Lemma 1.1 (density gives a rational point).** Under (H3), with n ≥ 1, F has a primitive integer zero.

*Proof.* Suppose not. Then the constant G = 1, homogeneous of degree 0, vanishes at every primitive integer zero, vacuously. By (H3) it vanishes on X(C). But X(C) ≠ ∅, since a form of positive degree in at least two variables has a nonzero complex zero. So 1 = 0, a contradiction. ∎

**Lemma 1.2 (Picard rank).** If n ≥ 4 and (H2) holds, then rank Pic(X) = 1.

*Proof.* By Grothendieck–Lefschetz (SGA 2, XII, Cor. 3.7), Pic(X_{Q̄}) = Z·O(1) when dim X ≥ 3. By the Hochschild–Serre sequence and Hilbert 90 (H^1(Gal, Q̄^×) = 0), the map Pic(X) → Pic(X_{Q̄}) is injective. Its image contains O(1), which is defined over Q. So Pic(X) ≅ Z. ∎

In the gap region 4 ≤ n ≤ 8, RM-strict therefore asks exactly for countFn ~ c·B with c > 0.

**Lemma 1.3 (from boxes to the Lean counting function).** Let m ≥ 5. Suppose N(P) = A·P^{m−3} + o(P^{m−3}) as P → ∞, with A > 0. Then, with Gs = ∅,

  countFn F ∅ (m−3) (B) ~ (A / (2ζ(m−3)))·B.

Consequently:
- RM-strict holds for F with ρ = 1 = rank Pic(X) (Lemma 1.2).
- RM-weak holds for F with exactly ρ ∈ {0, 1}, the value 0 entering only through the truncation 0 − 1 = 0 in N.
- No ρ ≥ 2 works with Gs = ∅. (For a nonempty finite Gs the count changes by the points on a proper subvariety. This can be of the same order, for instance for planes on cubic fourfolds; see §6. We only need Gs = ∅.)

*Proof.*
1. Every nonzero integer x is uniquely k·y with k ≥ 1 and y primitive. So N(P) = Σ_{k≥1} N*(P/k), and by Möbius inversion N*(P) = Σ_{k≥1} μ(k)·N(P/k), a finite sum because N(Q) = 0 for Q < 1.
2. The hypothesis gives a constant C with N(Q) ≤ C·Q^{m−3} for all Q ≥ 1. Hence |μ(k)·N(P/k)|/P^{m−3} ≤ C·k^{−(m−3)}, and this is summable because m − 3 ≥ 2.
3. For fixed k, N(P/k)/P^{m−3} → A·k^{−(m−3)}. By dominated convergence (over k), N*(P)/P^{m−3} → A·Σ_k μ(k)·k^{−(m−3)} = A/ζ(m−3).
4. Finally, maxNorm(v)^e ≤ B if and only if maxNorm(v) ≤ B^{1/e}. So countFn(B) = N*(B^{1/e})/2 ~ (A/(2ζ(m−3)))·B.
5. Since (log B)^0 = 1, this is the RM conclusion with ρ ∈ {0, 1}.
6. For ρ ≥ 2 the ratio countFn(B)/(c·B·(log B)^{ρ−1}) tends to 0, not 1. ∎

**Lemma 1.4 (positivity of the Hardy–Littlewood constant).** Assume (H2), (H3) and m ≥ 5. Let ℬ = [−1, 1]^m.

(a) J(ℬ) > 0. Here J(ℬ) = lim_{η→0} (2η)^{−1}·vol{x ∈ ℬ : |F(x)| < η}; the limit exists and equals ∫_{ℬ ∩ {F=0}} dσ/|∇F|.

(b) Every local density σ_p = lim_k p^{−k(m−1)}·#{x mod p^k : F(x) ≡ 0} is positive.

(c) If 𝔖 = Π_p σ_p converges absolutely, meaning Σ_p |σ_p − 1| < ∞, then 𝔖 > 0.

*Proof.*
(a) Take a primitive integer zero x_0 (Lemma 1.1) and put a = x_0/(2|x_0|), which lies in the interior of ℬ. Since ∇F(a) ≠ 0 by (H2), near a the set {F = 0} is a smooth hypersurface with |∇F| bounded above and below. So the coarea formula gives a positive contribution to the limit. All contributions are nonnegative.

(b) Let i be an index with ∂_iF(x_0) ≠ 0, and let p^τ ∥ ∂_iF(x_0). By Hensel's lemma (the version with p^{2τ+1}), every y ≡ x_0 (mod p^{2τ+1}) lifts in the x_i-coordinate to zeros modulo every p^k. This gives at least p^{(k−2τ−1)(m−1)} zeros modulo p^k, so σ_p ≥ p^{−(2τ+1)(m−1)} > 0.

(c) A convergent product of positive factors with Σ|σ_p − 1| < ∞ is positive. ∎

## 2. Diagonal cubics: RM-strict for n ≥ 7, unconditionally

**Theorem 2.1 (regime: the specific family of diagonal F, any n ≥ 7).** Let n ≥ 7 and F = Σ_{i=0}^{n} a_i x_i^3 with a_i ∈ Q^×, and assume (H3). Then (H1) and (H2) hold, and RM-strict holds with:
- Gs = ∅;
- ρ = 1 = rank Pic(X);
- c = 𝔖·J([−1,1]^{n+1}) / (2ζ(n−2)) > 0.

RM-weak holds with ρ ∈ {0, 1}, and with no other ρ.

The new case relative to the general circle-method range (n ≥ 9) is the pair n = 7, 8 for diagonal forms:
- n = 7: diagonal cubic sixfolds, 8 variables;
- n = 8: diagonal cubic sevenfolds, 9 variables.

*Inputs.*

(I1) **Box asymptotic for diagonal cubics.** Let F be diagonal in m variables and ℬ any box. Then
- N(P, ℬ) = 𝔖·J(ℬ)·P^{m−3} + O(P^{m−3−δ}) for m ≥ 9, and
- N(P, ℬ) = 𝔖·J(ℬ)·P^{m−3} + O(P^{m−3}(log P)^{−δ}) for m = 8.

This is stated, for arbitrary diagonal cubic forms with nonzero integer coefficients and arbitrary boxes, in Heath-Brown, *The circle method and diagonal cubic forms*, Phil. Trans. R. Soc. Lond. A 356 (1998), 673–699, §1, eqs. (2)–(3). There:
- the case m ≥ 9 is attributed to the Hardy–Littlewood method (Hua's inequality ∫_0^1 |f|^8 ≪ P^{5+ε} together with Weyl's inequality on the minor arcs);
- the case m = 8 is attributed to the techniques of Vaughan, *On Waring's problem for cubes*, J. reine angew. Math. 365 (1986), 122–170.

For m = 8 the argument is as follows.
- The count is ∫_0^1 Π_i f(a_iα)·dα, with f(β) = Σ_{x ∈ Pℐ_i} e(βx³).
- The major arcs give 𝔖·J·P^5 + o(P^5) by the standard analysis.
- On the minor arcs, Hölder's inequality reduces the problem to ∫_𝔪 |f(a_iα)|^8 dα = o(P^5). This is Vaughan's minor-arc estimate after the substitution β = a_iα, which maps the minor arcs at level Q into minor arcs at level Q/|a_i|, because a major-arc approximation |a_iα − b/q| ≤ Q/(qP³) gives |α − b/(a_iq)| ≤ Q/(|a_i|qP³) with denominator ≤ |a_i|Q.

We use (I1) as a cited theorem. We did not re-derive Vaughan's estimate.

(I2) **Absolute convergence of 𝔖.** Write
- A(q) = q^{−m} Σ_{(a,q)=1} Π_i S(q, a·a_i), where S(q, b) = Σ_{x mod q} e(bx³/q).

Then σ_p = Σ_{k≥0} A(p^k), and we bound the terms as follows.
- For p ∤ 3·Π a_i and p ∤ b, the Weil bound for the cubic Gauss sum gives |S(p, b)| ≤ 2√p. Hence |A(p)| ≤ p^{−m}·p·(2√p)^m = 2^m·p^{1−m/2} ≤ 2^m·p^{−3} for m ≥ 8.
- For k ≥ 2, Hua's bound S(p^k, b) ≪ p^{2k/3}, valid for p ∤ b, gives |A(p^k)| ≪ p^{k(1−m/3)} ≤ p^{−5k/3}.

So Σ_p |σ_p − 1| < ∞ over the primes p ∤ 3Π a_i. Each of the finitely many remaining σ_p is finite, as a limit of bounded quantities, and positive by Lemma 1.4(b).

*Proof of Theorem 2.1.*
1. (H1) holds since 3 ≤ n.
2. For (H2): ∇F = (3a_i x_i²) vanishes only at x = 0.
3. By (I1) with ℬ = [−1, 1]^m, N(P) = A·P^{m−3} + o(P^{m−3}), where A = 𝔖·J(ℬ). Removing x = 0 changes nothing.
4. By Lemma 1.4 and (I2), A > 0.
5. Lemma 1.3 then gives the claims, with rank Pic = 1 by Lemma 1.2. ∎

**Remark (n = 6, diagonal, 7 variables).** By Vaughan, *On Waring's problem for cubes II*, J. London Math. Soc. (2) 39 (1989), 205–218, N(P) ≫ P^4 whenever 𝔖 > 0. No matching upper bound N(P) ≪ P^4 is known; Hua's inequality gives only P^{4+ε}. So even RM-weak is open here. Hooley's method yields the asymptotic conditionally (§4).

## 3. General nonary cubics (n = 8): what is missing is exactly a Hessian-layer bound

**Hooley's input.** Write Hooley's nonary asymptotic as (Ho9). The source is C. Hooley, *On nonary cubic forms I, II, III*, J. reine angew. Math. 386 (1988) 32–98; 415 (1991) 95–165; 456 (1994) 53–63. The statement as reported in Rydin Myerson, *Systems of cubic forms in many variables*, arXiv 1701.03901, §1, is:

> for nonsingular F in m = 9 variables and a box ℬ that **contains no point at which H vanishes**, N(P, ℬ) = 𝔖·J(ℬ)·P^6 + o(P^6), unconditionally.

The same paper reports the version for m = 8 with error O(P^{5−δ}), conditional on a Riemann hypothesis for modified Hasse–Weil L-functions (Hooley, *On octonary cubic forms*, Proc. London Math. Soc. (3) 109 (2014) 241–281; *II*, Bull. London Math. Soc. 47 (2015) 85–94).

The Lean count uses the full box [−1, 1]^m. This box contains 0, where H vanishes, and in general it meets the real Hessian locus of the cone at nonzero points. So (Ho9) does **not** directly give RM at n = 8. We isolate exactly what is missing.

**Definitions.**
- C_R = {x ∈ R^m ∖ {0} : F(x) = 0}, the real cone. It is a smooth (m−1)-manifold by (H2).
- Σ = C_R ∩ {H = 0}.
- For ε > 0, let
  L_ε(P) = #{x ∈ Z^m ∖ {0} : F(x) = 0, |x| ≤ P, dist(x/|x|, Σ/|·|) < ε}.
  This counts the points whose direction is within ε of a Hessian-degenerate real direction.
- **Hessian-layer bound (HL):** lim_{ε→0} limsup_{P→∞} L_ε(P)/P^{m−3} = 0.

**Lemma 3.1.** If (H2) holds and C_R ≠ ∅, then Σ has measure zero for the Leray measure dσ/|∇F| on C_R. Hence J_ε := the Leray measure of {x ∈ ℬ ∩ C_R : dist(x/|x|, Σ/|·|) < ε} tends to 0 as ε → 0.

*Proof.*
1. X is a smooth hypersurface of dimension n − 1 ≥ 1 (n ≥ 2), hence irreducible.
2. H does not vanish identically on X. Hooley [nonary I, Lemma 1] shows that there are real zeros with H ≠ 0 whenever F has a nonsingular real zero; Grimmelt–Sawin, arXiv 2204.09396, §2, use the same lemma.
3. Suppose H vanished on a nonempty open subset of the real-analytic manifold C_R. Its Zariski closure has dimension m − 1 and lies in the irreducible cone {F = 0}, so it is the whole cone. Then H would vanish on X, which is impossible.
4. So Σ ∩ (each component) is a proper real-analytic subset, and has measure zero.
5. The last claim follows by dominated convergence, since the ε-neighbourhoods decrease to Σ. ∎

**Theorem 3.2 (regime: fixed (n, d) = (8, 3), any F satisfying (H1)–(H3)).** Assume (Ho9) in the localized form:
- (Ho9′) for every nonzero real zero a of F with H(a) ≠ 0, there is r(a) > 0 such that N(P, ℬ) = 𝔖·J(ℬ)·P^6 + o(P^6) for every box ℬ contained in the ball B(a, r(a)).

Then the following are equivalent:
- (i) RM-strict holds for F with Gs = ∅ and the Hardy–Littlewood constant, that is, countFn(B) ~ 𝔖·J([−1,1]^9)·B/(2ζ(6));
- (ii) (HL) holds for F.

In particular, (HL) implies RM-strict and RM-weak at n = 8 for this F.

*Proof.*

Step 1: N(P) on the region away from Σ. Fix ε > 0, and let K_ε be the compact set of x ∈ [−1,1]^9 with |x| ≥ ε and dist(x/|x|, Σ/|·|) ≥ ε.
- Cover the real zeros in K_ε by finitely many small boxes inside balls B(a_j, r(a_j)) with H(a_j) ≠ 0.
- Cover the points of K_ε that are not zeros of F by boxes on which F has no real zero. Such boxes contain no integer zero of F at scale P, since F(x) = 0 implies F(x/P) = 0.
- Subdivide into a finite union of boxes with disjoint interiors (the subdivision of a finite union of boxes into boxes is elementary).
- Box boundaries meet the cone in Leray-null sets, so the boundary terms cost o(P^6) once the boxes are refined. Concretely, the count on a boundary face is controlled by the neighbouring boxes from above and below.

Summing (Ho9′) over the boxes gives
  N(P; K_ε) = 𝔖·J(K_ε)·P^6 + o_ε(P^6).

Step 2: the small-norm part. Use (Ho9′) on one fixed box-cover of the shell 1/2 ≤ |x| ≤ 1 away from Σ, at the scales P/2^k. For Q ≥ Q_0(ε), the shell count at scale Q is at most (𝔖·J + 1)·Q^6, and the scales Q < Q_0(ε) contribute O_ε(1) points each. So the points with |x| ≤ εP and direction away from Σ number at most (𝔖J + 1)·Σ_{2^k ≥ 1/ε} (P/2^k)^6 + O_ε(log P) = O(ε^6 P^6) + O_ε(log P). Points with direction near Σ are counted by L_ε.

Step 3: (ii) ⇒ (i).
- N(P) = N(P; K_ε) + O(ε^6 P^6) + L_ε(P).
- Divide by P^6, let P → ∞, then ε → 0.
- Lemma 3.1 gives J(K_ε) → J([−1,1]^9), and (HL) kills the L_ε term.
- So N(P) ~ 𝔖·J·P^6, with 𝔖·J > 0 by Lemma 1.4 (𝔖 converges absolutely for m = 9; this is part of Hooley's analysis).
- Lemma 1.3 finishes.

Step 4: (i) ⇒ (ii).
- From (i) and Lemma 1.3 (read backwards through Möbius: N(P) = Σ_k N*(P/k)), N(P) ~ 𝔖·J·P^6.
- Then L_ε(P) ≤ N(P) − N(P; K_ε) + O(ε^6 P^6). So limsup L_ε/P^6 ≤ 𝔖·(J − J(K_ε)) + O(ε^6), which tends to 0. ∎

**What (HL) would need.** An upper bound of the right order, o(1)·P^6, for integer zeros in a conical neighbourhood of the real Hessian locus. Hooley's method does not give it, because the stationary-phase analysis of the singular-integral transforms I_q(c) uses H(a) ≠ 0. Trivial slicing gives only P^{7+1/3+ε}, via Bombieri–Pila on the fibres. We found no source proving (HL) for any non-diagonal nonary cubic.

For diagonal F, (HL) is a consequence of Theorem 2.1, since there the full-box asymptotic is known. This is consistent with Theorem 3.2: Vaughan's method uses one-variable Weyl sums and never meets H = 6^m·Π a_i·Π x_i.

## 4. The conditional results and whether anything we treat as established discharges them

| result | variables m (n = m − 1) | what is assumed | type and degree of the L-functions |
|---|---|---|---|
| Hooley, *Octonary I, II* (2014, 2015) | 8 (n = 7), any smooth F, box avoiding Hessian zeros | for c with F*(c) ≠ 0 (F* the dual form): meromorphic continuation, functional equation, and RH for the modified L(s, V_c), where V_c = X ∩ {c·x = 0} | V_c is a smooth cubic fivefold; H^5 has Hodge numbers h^{3,2} = h^{2,3} = 21, so degree 42, weight 5 |
| Hooley, *On Waring's problem*, Acta Math. 157 (1986); Heath-Brown 1998, Hypothesis HW_n | 7, 8 diagonal (n = 6, 7) | continuation, functional equation with sign ±1, zeros on the critical line, for Λ(c; s) of hyperplane sections | for the six-variable sum of cubes the sections are cubic threefolds: degree 10 = b_3, weight 3; this is the L-function of the 5-dimensional intermediate Jacobian (Clemens–Griffiths) |
| V. Y. Wang, arXiv 2108.03398 (2021) | 6 diagonal (n = 5) | HW for L(s, V_c) and tensor L-functions; random-matrix mean values of 1/L; a quantitative square-free sieve; a Krasner-type local bound | cubic threefold sections, as above, plus derived L-functions |
| Grimmelt–Sawin, arXiv 2204.09396, Remark 2 (suggestion only) | 6 variables, with a square | continuation and RH | double covers of P^4, local factors of degree 16 |

**Theorem 4.1 (no discharge).** None of the following inputs, all treated as established in this repository, implies any hypothesis in the table:
- Bhargava–Burungale (Z is Diophantine in Q);
- ETH false;
- VP ≠ VNP;
- NL = UL;
- RH and GRH for Dirichlet L-functions (the GRH formalisation we rely on covers exactly RH and Dirichlet L-functions, and no Dedekind, Hecke, Artin or motivic L-functions);
- Alpöge et al.'s announced abc and Vojta theorems;
- the Cogentic and OpenAI 11-24 results.

So no new unconditional RM case arises in 4 ≤ n ≤ 8 from this route.

*Proof (by inspection of what each input asserts).*

1. The table's hypotheses concern L-functions of degree 10 or 42 (or 16) attached to motives of weight 3 or 5. Every one of them first requires **meromorphic continuation and a functional equation**. For degree 10, these are the L-functions of abelian fivefolds over Q, the intermediate Jacobians of the cubic threefolds V_c, which descend to Q (Murre; Achter–Casalaina-Martin–Vial). For degree 42, they are L-functions of abelian 21-folds: H^5 of a cubic fivefold has level one, so its motive is a Tate twist of H^1 of the intermediate Jacobian, an abelian variety of dimension 21 (Collino). Automorphy of a general abelian variety over Q of dimension ≥ 3 is not known. None of our inputs asserts it.

2. RH for Dirichlet L-functions concerns degree-1 L-functions. A Riemann hypothesis for a degree-d L-function is not implied by RH for degree-1 L-functions, even assuming automorphy: the zeros of L(s, π) for cuspidal π on GL_d with d ≥ 2 are not zeros of Dirichlet L-functions. So the Dirichlet input does not reach part 3 of HW.

3. The remaining inputs concern undecidability or Diophantine definability (BB), complexity classes (ETH, VP ≠ VNP, NL = UL, Cogentic, OpenAI 11-24), or height inequalities for points on curves and integral points (abc, Vojta). None of them is a statement about analytic continuation or about zeros of L-functions of degree ≥ 2. ∎

**Corollary 4.2 (conditional cases, regime fixed (n, d)).**
- Under HW for degree-42 L-functions of cubic fivefolds over Q, and (HL) for F, RM-strict holds for every smooth F at n = 7. The proof is that of Theorem 3.2, with Hooley's octonary theorem in place of (Ho9) and m = 8, so e = 5 and ζ(5).
- Under HW_6 as in Heath-Brown 1998, RM-strict holds for diagonal F at n = 6. There no Hessian layer arises, since the diagonal analysis is over full boxes.

*Proof.* As in Theorems 2.1 and 3.2. For m = 7 the absolute convergence of 𝔖 still holds: |A(p)| ≪ p^{1−7/2} = p^{−5/2}, and A(p^k) ≪ p^{k(1−7/3)} = p^{−4k/3}. ∎

## 5. The exact status for d = 3

Region R_3 (cubics) is classified below. "Known" means unconditional and in the RM box form.

| n (m = n+1) | general smooth F | diagonal F |
|---|---|---|
| 3 (4) | open, the cubic surface case; the general case has been open since 1989 | open (lines force Gs ≠ ∅; under HW_4, Heath-Brown 1998 Thm 2 gives only O(P^{3/2+ε}) points off the lines, against the predicted P(log P)^{ρ−1}) |
| 4 (5) | open; no unconditional or conditional asymptotic | open |
| 5 (6) | open | conditional on Wang's hypotheses (1)–(4), localized away from the Hessian; planes must go into Gs |
| 6 (7) | open | lower bound ≫ B only (Vaughan 1989); asymptotic conditional on HW (Cor. 4.2) |
| 7 (8) | conditional on degree-42 HW **and** (HL) (Cor. 4.2) | **RM-strict holds** (Thm 2.1, via Vaughan 1986) |
| 8 (9) | **RM-strict ⇔ (HL)**, given Hooley's localized theorem (Thm 3.2); (HL) open | **RM-strict holds** (Thm 2.1) |
| ≥ 9 (≥ 10) | holds (Heath-Brown 1983, with the weight-transfer caveat (W) recorded in the RepairedManinHoldsInCircleMethodRange package) | holds |

So the exact open region for cubics is:
- general F: 3 ≤ n ≤ 8, with n = 8 reduced to (HL) and n = 7 to HW plus (HL);
- diagonal F: 3 ≤ n ≤ 6.

## 6. Fidelity remarks specific to cubics

1. **ρ = 0.** In RM-weak, ρ = 0 is indistinguishable from ρ = 1, because ρ − 1 truncates to 0 in N. This is harmless for n ≥ 4, where rank Pic = 1 anyway.

2. **Planes and lines need Gs.** For diagonal F at n = 5 (Fermat-type cubic fourfolds), each rational plane contributes ≍ P^3 points. This is the same order as the main term P^3, so the Manin count needs U to omit the planes. A finite Gs suffices, since there are finitely many planes. The same holds for lines on cubic surfaces (n = 3). The repaired statement allows this, and the original infinite-Gs statement over-allows it.

3. **Constant.** Lemma 1.3 gives c = 𝔖·J/(2ζ(n−2)). The factor 1/2 is the sign identification ±v, and 1/ζ(n−2) comes from primitivity. With the max-norm height, this matches Peyre's constant for the anticanonical height H_∞(x) = |x|^{n−2}: here α(X) = 1 and β(X) = 1 because rank Pic = 1 and Br(X)/Br(Q) = 0 for n ≥ 4. We have not re-derived the Tamagawa normalization, and RM only asks for some c > 0.

## 7. References

- D. R. Heath-Brown, Cubic forms in ten variables, Proc. London Math. Soc. (3) 47 (1983) 225–257.
- D. R. Heath-Brown, The circle method and diagonal cubic forms, Phil. Trans. R. Soc. Lond. A 356 (1998) 673–699.
- C. Hooley, On Waring's problem, Acta Math. 157 (1986) 49–97.
- C. Hooley, On nonary cubic forms I–III, J. reine angew. Math. 386 (1988), 415 (1991), 456 (1994).
- C. Hooley, On octonary cubic forms, Proc. London Math. Soc. (3) 109 (2014) 241–281; II, Bull. London Math. Soc. 47 (2015) 85–94.
- R. C. Vaughan, On Waring's problem for cubes, J. reine angew. Math. 365 (1986) 122–170; II, J. London Math. Soc. (2) 39 (1989) 205–218.
- S. L. Rydin Myerson, Systems of cubic forms in many variables, arXiv 1701.03901.
- V. Y. Wang, Approaching cubic Diophantine statistics via mean-value L-function conjectures of random matrix theory type, arXiv 2108.03398.
- L. Grimmelt and W. Sawin, Representation of squares by nonsingular cubic forms, arXiv 2204.09396.
- A. Grothendieck, SGA 2, Exp. XII.
- H. Clemens and P. Griffiths (1972); A. Collino (1986); J. Murre (1972); J. Achter, S. Casalaina-Martin and C. Vial (2019), on intermediate Jacobians and their descent.
- E. Peyre, Hauteurs et mesures de Tamagawa sur les variétés de Fano, Duke Math. J. 79 (1995).
