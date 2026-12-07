# Part 3. Constant divisors: what a bounded number of operations cannot do (2026-12-06)

**Status.** Informal proofs, checked by hand by the author only; nothing is machine-checked. Theorems 2 and 4 are proved completely and elementarily. Theorem 5 is proved modulo the cited algorithms of Lenstra and Barvinok, which were not re-read in this work. The general case (products of two computed values) is **open**; §5 says exactly where it is stuck.

Notation: x ∈ [0, 2^n) is the input; s₂(x) is its binary digit sum; t(x) = (−1)^{s₂(x)} is Thue–Morse; ν₂(j) is the 2-adic valuation; {a} = a − ⌊a⌋ ∈ [0,1).

## 1. Definitions

A *constant-divisor program* is a straight-line program in the input x whose operations are u+v, u−v, u·v and ⌊u/c⌋, where c is a nonzero integer constant (that is, a value that does not depend on x). Constants are arbitrary integers, of any length. u mod c counts as one floor.

It is *linear* if in every product u·v at least one factor does not depend on x. In that case every product is "integer constant times value". Write s for the number of floor operations whose argument depends on x. Additions, subtractions and constant multiplications are free and unbounded in number.

Every constant-divisor program with k operations is a bracket (generalised) polynomial in x with rational coefficients, of degree ≤ 2^k and with ≤ k brackets: ⌊u/c⌋ = u/c − {u/c}. This is the setting of the problem statement. Linear programs are the degree-1 case.

## 2. Kill-first: the multiplication trick with long constants

Attempt. Copy x n times: X = x·Σ_{i<n} 2^{i(L−1)} with L > n+1. Bit i of copy i then sits at position iL. Now sum the bits at positions ≡ 0 mod L.

Why it dies. Summing positions in one residue class needs the mask "AND Σ2^{iL}", that is, one floor in every field. The available floors act globally.
- X mod (2^L−1) is just x·const mod (2^L−1): one bracket of x, which carries no digit information.
- ⌊X/2⌋ drops the low bit of each field into the guard bit of the field below. Separating those again is the same mask.

On *spread* input z = Σ x_i 2^{iL}, parity is (z mod (2^L−1)) mod 2: four linear operations. So for binary input the whole difficulty is spreading. Theorem 2 shows that spreading, and indeed parity, is impossible for linear programs with few floors. For nonlinear programs no trick was found, and none is excluded (§5).

## 3. Linear programs: normal form

**Lemma 1 (normal form).** Let P be linear with floors z_w = ⌊u_w/c_w⌋, w = 1..s, in program order. We may take c_w ≥ 1, since ⌊u/c⌋ = ⌊(−u)/|c|⌋ for c < 0. Put Ψ_w(x) = {u_w(x)/c_w}. There are rationals θ_w, κ_w, ν_{w,w'} (w' < w), ρ, κ, ν_w, depending only on P and not on x, with

 u_w(x)/c_w = θ_w x + κ_w − Σ_{w'<w} ν_{w,w'} Ψ_{w'}(x),  out(x) = ρx + κ − Σ_w ν_w Ψ_w(x),

for every integer x.

*Proof.* Induction along the program. Every value computed before floor w is a_v x + b_v + Σ_{w'<w} e_{v,w'} z_{w'} with integer a, b, e. This form is closed under +, − and integer constant multiples. Substitute z_{w'} = u_{w'}/c_{w'} − Ψ_{w'} and the inductive expression for u_{w'}/c_{w'}. ∎

**Positions.** For p ≥ 0 define R_w(p) ∈ [0,1) recursively by

 R_w(p) = { θ_w 2^p − Σ_{w'<w} ν_{w,w'} R_{w'}(p) }.

**Lemma 2.** Let p ≠ p', g = 2^{p'} − 2^p and δ_w = R_w(p') − R_w(p). Then θ_w g − Σ_{w'<w} ν_{w,w'} δ_{w'} − δ_w ∈ Z for every w.

*Proof.* The left side equals [θ_w2^{p'} − Σν R_{w'}(p')] − [θ_w2^p − Σν R_{w'}(p)] − (R_w(p') − R_w(p)). Each bracket minus its R_w is an integer, by the definition of R_w. ∎

**Lemma 3 (few breaks along a progression).** Let y, g ∈ Z, J ≥ 2, and let δ_w be reals with δ_w ≡ θ_w g − Σ_{w'<w}ν_{w,w'}δ_{w'} (mod 1) and |δ_w|(J−1) < 1 for all w. Then there is a set B ⊆ {0,…,J−2} with |B| ≤ 2^s − 1 such that on every maximal integer interval I ⊆ [0, J−1] not cut by B (j ∈ B cuts between j and j+1), each j ↦ Ψ_w(y+jg) and j ↦ out(y+jg) is an affine function of j.

*Proof.* Let B_w be the set of j ≤ J−2 with Ψ_{w'}(y+(j+1)g) ≠ Ψ_{w'}(y+jg) + δ_{w'} for some w' ≤ w; B_0 = ∅. We show |B_w| ≤ 2|B_{w−1}| + 1.

Let I = [a,b] be a maximal interval not cut by B_{w−1}. For w' < w and j ∈ I, Ψ_{w'}(y+jg) = Ψ_{w'}(y+ag) + (j−a)δ_{w'}. By Lemma 1,

 u_w(y+jg)/c_w − u_w(y+ag)/c_w = (j−a)(θ_w g − Σν_{w,w'}δ_{w'}) = (j−a)(δ_w + N)

with N ∈ Z. Taking fractional parts, Ψ_w(y+jg) = {φ(j−a)}, where φ(i) = Ψ_w(y+ag) + iδ_w. The function φ is monotone, φ(0) ∈ [0,1), and |φ(b−a) − φ(0)| < 1. So ⌊φ⌋ takes at most two consecutive values on [0, b−a] and changes at most once. A new element of B_w in I is exactly a change of ⌊φ⌋. Hence I contributes at most one element. There are at most |B_{w−1}| + 1 intervals I.

So |B_s| ≤ 2^s − 1. Off B = B_s, every Ψ_w moves by its constant δ_w, so it is affine on each interval, and so is out by Lemma 1. ∎

## 4. Main theorem for linear programs

**Lemma 4 (Thue–Morse along anti-diagonal progressions).** Let w ≥ 2 and p, p' ≥ 0 with |p − p'| ≥ w+1 and max(p,p') + w ≤ n−1. Put g = 2^{p'} − 2^p and J = 2^w. Let y < 2^n be any integer whose bits at positions p..p+w are 1 at p+w and 0 elsewhere, and whose bits at p'..p'+w−1 are 0.

Then for 0 ≤ j < J, y + jg ∈ [0, 2^n), and

 t(y+jg) = −t(y)·(−1)^{w+1−ν₂(j)}  (1 ≤ j < J).

The sequence j ↦ t(y+jg) has at least J/2 sign changes on [1, J−1]. For distinct such y the sets {y + jg : j < J} are disjoint.

*Proof.* y + jg has block p' equal to j < 2^w, so no carry leaves the block. Its block p equals 2^w − j ≥ 1, so no borrow leaves the block. All other bits are those of y.

So s₂(y+jg) = s₂(y) − 1 + s₂(j) + s₂(2^w − j). For 1 ≤ j < 2^w, 2^w − j is the w-bit complement of j−1, so s₂(2^w−j) = w − s₂(j−1). Also s₂(j) − s₂(j−1) = 1 − ν₂(j). This gives the formula.

Sign changes: of j, j+1 (with 1 ≤ j ≤ J−2) exactly one is even, call it e. The sign changes iff ν₂(e) is odd. Each even e ∈ [2, J−2] with ν₂(e) odd gives the two changes (e−1,e) and (e,e+1), and distinct e give distinct pairs. The e with ν₂(e) = 1 number 2^{w−2}. So there are ≥ 2^{w−1} = J/2 changes.

Disjointness: the bits outside the two blocks never change and distinguish different y. ∎

**Theorem 2.** Let P be a linear constant-divisor program with s floors whose arguments depend on x. Arbitrarily many other operations and arbitrary integer constants are allowed, all possibly depending on n. Suppose P is 0/1-valued on [0,2^n), or, more generally, takes one value on even-weight and another on odd-weight x.

(a) If n ≥ (s+3)(2^{s(s+2)} + 1), then P does not compute the parity of the binary digits of x on [0, 2^n).

(b) If n ≥ (s+4)(2^{s(s+3)} + 1), then P differs from parity on at least 2^{n−s−7} inputs x < 2^n.

Consequently every linear constant-divisor program computing parity on [0,2^n) has at least (1/2)√(log₂ n) floors for all large n, hence at least that many operations.

*Proof.* Take w = s+2 in (a) and w = s+3 in (b), and put J = 2^w. Let M = ⌊n/(w+1)⌋ and use the positions p_i = i(w+1), 0 ≤ i < M. The hypothesis gives M > 2^{ws} = J^s.

Cut [0,1)^s into J^s half-open boxes of side 1/J. By pigeonhole two positions p ≠ p' have R(p), R(p') in the same box. Then |δ_w| < 1/J for all w, where δ_w = R_w(p') − R_w(p). By Lemma 2 the δ_w satisfy the congruences of Lemma 3, with g = 2^{p'} − 2^p and (J−1)|δ_w| < 1. The positions are ≥ w+1 apart, and p + w ≤ M(w+1) − 1 ≤ n−1.

Let y be as in Lemma 4. By Lemma 3, j ↦ out(y+jg) is affine on each of at most 2^s intervals separated by at most 2^s − 1 cuts. An affine function taking only two values on ≥ 3 consecutive integers is constant. So out changes value only at cuts, plus at most once inside each interval of length 2. That is at most (2^s − 1) + 2^s = 2^{s+1} − 1 changes on [0, J−1].

(a) With w = s+2, Lemma 4 forces ≥ J/2 = 2^{s+1} changes if out agrees with parity on the progression. Contradiction.

(b) With w = s+3, if out disagrees with parity at E points of the progression, then 2^{s+2} ≤ (2^{s+1} − 1) + 2E, so E ≥ 2^s. The y of Lemma 4 range over 2^{n−(2w+1)} = 2^{n−2s−7} disjoint progressions, and Lemmas 3 and 4 hold for every one of them with the same g and δ. Total ≥ 2^{n−s−7}.

The consequence: if s < (1/2)√(log₂ n), then (s+3)(2^{s(s+2)}+1) < n for large n. ∎

*Remarks.*
1. Nothing is assumed about the size of the constants or the number of non-floor operations, so the result is uniform in n-dependent constants in the strongest sense. Only the number of floors counts.
2. The only property of the target used is "≥ cJ changes along the progressions y + j(2^{p'}−2^p)". Any target with that property falls the same way: Rudin–Shapiro after suitable padding bits, and plausibly inner product of the two halves with random free bits. These were not checked.
3. Theorem 2(b) is a constant-error statement (agreement ≤ 1 − 2^{−s−7}), not a correlation bound 1/2 + o(1). Upgrading it means bounding the carry-parity sums Σ_u (−1)^{carries(u, m−u)} along the other anti-diagonals. This was not done.

**Corollary 3 (Target B, linear class).** For parity on binary input, linear programs need between (1/2)√(log₂ n) floors (Theorem 2) and n+1 floors: bit j = ⌊x/2^j⌋ − 2⌊x/2^{j+1}⌋, then sum, then one more floor. On spread input they need 4 operations. The true threshold for the linear class is open; the √log comes only from the pigeonhole in dimension s and is probably far from the truth.

For general constant-divisor programs the upper bound is O(log n) (squarings plus the product formula Σ_{j<2^m}X^jY^{2^m−1−j} = Π_{i<m}(X^{2^i}+Y^{2^i}), replacing the division by Y−X in Lemma 6 of BoundedIntegerOperations). No lower bound beyond the trivial one is proved.

## 5. Theorem 4 (restatement for the reader) and Target C

**Theorem 4.** The same as Theorem 2. It answers the open item of BoundedIntegerOperations negatively for the linear subclass: a bounded number of operations, with constant divisors and no product of two x-dependent values, cannot compute parity, hence not TC⁰.

**Theorem 5 (Target C for the linear class; given Lenstra 1983 and Barvinok 1994).** For linear programs with s floors and constants of N bits:
- ROOT is decidable in deterministic time poly(n, N) for each fixed s;
- for 0/1 programs, the exact number #{x < 2^n : P(x) = 1} is computable in deterministic time poly(n, N) for each fixed s.

*Proof.* The floor values are uniquely determined integers z_w(x) with c_w z_w ≤ u_w(x,z) ≤ c_w z_w + c_w − 1, where u_w is an integer affine form in (x, z_1..z_{w−1}) whose coefficients have O(kN) bits. So x ↦ (x, z(x)) is a bijection from [0,2^n) onto the integer points of a rational polyhedron Q ⊂ R^{s+1} with 2s+2 inequalities. The output is an integer affine form o(x,z).

ROOT is integer feasibility of Q ∩ {o = 0} in fixed dimension (Lenstra). SUM is the number of integer points of Q ∩ {o = 1} (Barvinok). ∎

So the linear class has an exact polynomial-time SUM. That is far beyond "nontrivial".

It yields **no** new NEXP lower bound by transfer. The Williams reduction needs closure under substituting variables for input bits, and a bit projection is not affine in x: it costs n floors in this class (compare Part 1's c_π). Directly, Theorem 2 already gives an explicit function in P outside the class with s < (1/2)√log n. Structure-versus-randomness is not needed for the linear class, because fixed-dimension geometry of numbers does it exactly. For the nonlinear class no algorithm was found.

## 6. The general (nonlinear) case: exactly where it stops

Target A for programs with products of x-dependent values remains **OPEN**. Two routes were examined.

**(i) Progression method (§4) with degree.** Along y + jg, a degree-D program becomes, between breaks, a polynomial in j. Counting breaks needs, for every floor argument, the coefficients of j^1..j^D to be within η/J^i of an integer-valued polynomial, simultaneously for all floors.

For a quadratic argument αx², the j-coefficients are 2αyg and αg². The first depends on the base y. The second, for g = Σσ_i2^{p_i}, contains cross terms α2^{p_i+p_{i'}}. A pigeonhole on single positions no longer suffices, and with g = 2^{p'} − 2^p one gets αg² ≈ 2S − C (singles S, pairs C, after Ramsey for pairs), which need not vanish.

The missing lemma is a **finitary polynomial IP-recurrence along FS(±2^p), with the Thue–Morse sign pattern along the progression still forced to change often**. Qualitative IP polynomial recurrence exists (Bergelson–Furstenberg–McCutcheon 1996; not read). The finitary version with explicit bounds, together with control of the base y (an inhomogeneous condition ‖2αgy‖ small), was not achieved. If it were, the expected outcome is a lower bound of tower or log* type in n.

**(ii) Correlation route.** Write a bounded GP as F(g(n)Γ): Bergelson–Leibman, as quoted in Byszewski–Konieczny Thm 1.14. That statement is qualitative and does not say that the nilmanifold depends only on the shape of the GP. Then:
- apply the Green–Tao factorization (0709.3562, Thm 1.19: g = εg'γ with M₀ ≤ M ≤ M₀^{O_{A,m,d}(1)}, g' totally M^{−A}-equidistributed in a rational subnilmanifold, γ periodic with period ≤ M);
- approximate the piecewise-polynomial F by Lipschitz functions off a neighbourhood of semialgebraic boundaries, with neighbourhood measure ≤ C δ^{1/deg} uniformly in the coefficients by Carbery–Wright and Markov;
- bound the Lipschitz part by Konieczny's ||t||_{U^{s}[N]} = O(N^{−c(s)}) through the converse inverse theorem.

Three steps are unproved here: uniformity of the nilmanifold in the coefficients, a quantitative converse-inverse inequality with explicit dependence, and the treatment of orbit pieces lying *inside* a boundary (exact rational degeneracies). With known bounds this route would give correlation ≤ (log N)^{−c_k} = n^{−c_k}, never 2^{−Ω(n)}. So it cannot reach the 2^{−o(n)} level in the problem statement either.

## 7. Target D: what fails at degree log N

- **Savings.** Weyl/Vinogradov savings for degree-d phases on [N] are N^{−c/d²} at best. The Green–Tao factorization constants are polynomial in M₀ with exponents depending on (m,d) at least exponentially. Both are vacuous at d ≍ log N = n. This is precisely the degree that one division by Y−X produces (Lemma 6 of BoundedIntegerOperations: ⌊Y^{Δ+1}/(Y−X)⌋ = Σ_{j≤Δ}X^jY^{Δ−j} with Δ = poly(n)), and that O(log n) squarings produce with constant divisors.
- **Γ and Ψ.** For the specific polynomials of BoundedIntegerOperations, no equidistribution statement survives, for structural rather than quantitative reasons. Γ(N') mod D' always lies in the set of 2^{K'} CRT codes Σ_l c_l ε_l, c ∈ {0,1}^{K'}, and Ψ(x) mod E in the analogous set of codes ⌊q^fε_{q,r}/m⌋. So {Γ(X)/D'} is supported on a structured finite set: maximally non-equidistributed by design. The construction works through exact Chinese-remainder algebra, which is invisible to analytic equidistribution. Any "minor arc" argument has nothing to act on there.

## 8. Barrier check

No separation of NEXP from anything is claimed. Theorem 2 is a lower bound for parity against a weak class. That class cannot compute pseudorandom functions: by Theorem 5 its counting problem is in P, and its sets are lattice-point sets of fixed-dimension polyhedra. So the natural-proofs barrier does not apply, just as for AC⁰-parity. Relativization and algebrization are irrelevant to a concrete combinatorial lower bound. The property used (many sign changes along the progressions y + j(2^{p'}−2^p)) is constructive and large, as expected.

## 9. Cited, and how much was read

- Konieczny, *Gowers norms for the Thue–Morse and Rudin–Shapiro sequences*, Ann. Inst. Fourier 69 (2019), arXiv 1611.09985: Theorem A and the whole of Section 2 read. ||t||_{U^s[N]} = O(N^{−c(s)}); c(s) comes from a spectral gap and is not explicit. Theorem B (Rudin–Shapiro) statement read.
- Byszewski–Konieczny, arXiv 1610.03900: abstract, introduction (Theorems A–D), Theorem 1.14 (Bergelson–Leibman) and Theorem 1.16 (Leibman) statements read.
- Green–Tao, *The quantitative behaviour of polynomial orbits on nilmanifolds*, arXiv 0709.3562: Theorems 1.16 and 1.19 statements and the surrounding examples read. Proofs not read.
- Byszewski–Konieczny–Müllner arXiv 2002.09509: downloaded, not read.
- Ajtai arXiv 1306.0153: abstract read (RAM lower bound (log log n)^{1/2} for a different operation set, with bitwise operations).
- Mansour–Schieber–Tiwari, SICOMP 20 (1991): abstract only (computation trees with constants {0,1}; a different, uniform model).
- Adamczewski–Konieczny arXiv 2203.10814 (bracket words): search snippet only.
- Gelfond 1968 (uniform linear-phase bound for t): not used in any proof; cited only through Konieczny.
- Lenstra 1983, Barvinok 1994: standard statements, not re-read.


**Prior art for Theorem 2.** The qualitative fact that the Thue–Morse set is not Presburger-definable (Cobham–Semenov) and Byszewski–Konieczny's results concern one fixed infinite object. Searches found no finitary bound uniform in n-dependent constants. Novelty is not claimed beyond "not found"; it may be folklore in the RAM lower-bound literature (Ben-Amram–Galil, Brodnik–Miltersen–Munro were not checked in full text).

## 10. Not proved

- Target A for nonlinear constant-divisor programs, exact or correlational (§6).
- A correlation bound 1/2 + o(1) for the linear class (only agreement ≤ 1 − 2^{−s−7}).
- Any lower bound beyond √log n floors for the linear class, or beyond the trivial one for the general class.
- Any NEXP consequence.

## 11. Weakest step

Lemma 3's induction, in particular that a break at level w' < w leaves the slope of Ψ_w unchanged. It does: the slope δ_w is determined mod 1 by g and the δ_{w'} alone (Lemma 2), so only the starting value jumps. This is what gives the clean count 2^s − 1. It was checked twice by hand, and on x mod 2 (δ = 0 for p, p' ≥ 1), but nowhere else.
