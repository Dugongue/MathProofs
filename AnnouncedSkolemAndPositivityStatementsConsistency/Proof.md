# The announced Skolem and positivity statements: exact content, redundancy, and consistency with known hardness

Written proof, not independently audited. Conditional results depend on statements announced without proof.

Source: L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. We read the
statement files `SkolemProblem.lean`, `SkolemPositivity.lean`, `EffectiveSubspace.lean`, `EffectiveRidout.lean`.
All of them end in `sorry`; no proofs are public.

## 0. What the statements say (definition fidelity)

**Sequences.** `recSeq N c u0` is the integer sequence with initial values u0(0..N−1) and
u(k+N) = Σ_{i<N} c_i u(k+N−1−i). No hypothesis on the characteristic polynomial: degenerate sequences, repeated roots
and the root 0 are all allowed. `listRecurrence a init` is the same object indexed by lists.

**SkolemProblem.Statement** is the conjunction of:

1. `SkolemDecidable`: the set of pairs of integer lists (c, u0) whose sequence has a zero is computable.
2. `SkolemZeroSet`: a computable map returns, for each sequence, a finite list of zeros and a finite list of
   progressions (a, P), such that the zero set is exactly the finite list together with {k ≥ a : k ≡ a mod P}.
3. `skolemBound_explicit`: if |c_i|, |u0_i| ≤ M and the order is N, and the sequence has a zero, then it has one at
   k ≤ skolemExplicit(N, M), an explicit tower-type function (with 2^2^tower 4 (2N + N! + 440) inside).
4. `computable_skolemExplicit`.
5. `positivityDecision`: positivity (u_m ≥ 0 for all m) is decidable for **simple** sequences (separable
   characteristic polynomial with nonzero constant term).
6. `skolemZerosPeriodic_explicit`: beyond index skolemExplicit(N, M) the zero set is periodic with period
   skolemPeriod(N) = ((2·N!)^(N!+1))!.
7. `positivity_explicit`: for simple sequences of order k with coefficients and initial values bounded by H, with
   N = signsExplicit(k, H) = 2↑…(seven exponentials)…(k! + H + 490): (a) ultimately nonnegative ⇒ nonnegative from N
   on; (b) nonnegative on [0, N] ⇒ nonnegative everywhere.

**SkolemPositivity.Statement** works with the "class forms": for L = skolemPeriod(k) and each r < L,
u(Lm + r) = Σ_i Q_i(m) β_i^m with distinct nonzero β_i and nonzero polynomials Q_i. Dominant modulus ρ = max |β_i|;
dominantPart(x, m) = Re Σ_{|β_i| = ρ} Q_i(x) β_i^m; dominantDegree D = max degree over dominant roots;
dominantLead(m) = Re Σ_{dominant} coeff_D(Q_i) β_i^m; dominantCount = Σ_{dominant} (deg Q_i + 1).
A class is *Stable* if dominantPart(x, m) ≥ 0 for all x ≥ X and all m; *Oscillating* if dominantLead(m) < 0 for
some m; *Critical(c)* if, for unit complex numbers l, z and reals A > 0, 0 < |B| < cA, C,

  dominantPart(x, m) = ρ^m [ (Ax + C)(1 − Re(l^m/z)) + B·Im(l^m/z) ];

*Tame* if Stable, Oscillating, dominantCount ≤ 5, dominantCount = 7, or (dominantCount = 6 and not Critical(7)).
The statement claims: existence and size of class forms; an effective threshold after which sign u(Lm + r) =
sign dominantPart(m, m) (`SignThresholdEffective`, for **all** nonzero-constant-term sequences, simple or not);
effective dichotomies and decision procedures for positivity and ultimate positivity on Stable ∪ Oscillating, on
Tame, and on simple-dominant classes (D = 0); full decision at order ≤ 5; and decision of positivity and ultimate
positivity for all simple sequences.

**EffectiveSubspace.Statement.** For a number field K, linear forms L_1, …, L_R ∈ K^r (r ≥ 2), a finite set T of
finite places, a choice at each infinite place and each place of T of r linearly independent forms among the L's,
and x ∈ K^r ∖ {0} with

  Π_{w | ∞} Π_i (|L_{i,w}(x)|_w / |x|_w)^{mult w} · Π_{v ∈ T} Π_i |L_{i,v}(x)|_v / |x|_v ≤ H_K(x)^{−(r + 1/(n+1))}

and h(x) > singleBound(r, R, [K:Q], n)·(1 + h(L) + log|disc K| + Σ_{v∈T} log Nv), there is y ∈ K^r ∖ {0} with y·x = 0
and h(y) ≤ 4^r (r+1)^2 (1 + h(L)). Forms and points are over the same field K.

## 1. Every explicit-threshold clause is equivalent to an algorithm

**Lemma 1.1 (finitely many instances).** For fixed (N, M) there are finitely many sequences with order N and
|c_i|, |u0_i| ≤ M; likewise for (k, H) in the positivity clauses. Hence:

- a function B(N, M) satisfying `SkolemBound` always exists (take, for each of the finitely many sequences with a
  zero, its first zero, and maximise); the content of `skolemBound_explicit ∧ computable_skolemExplicit` is that a
  *computable* such B exists, which is equivalent to `SkolemDecidable` (given decidability, compute B(N, M) by
  deciding each of the finitely many instances and searching for the first zero of those that have one);
- in the same way `PositivityFiniteWith N` holds for some N, trivially; with N computable it is equivalent to
  decidability of positivity for simple sequences; and `SignThresholdEffective` is equivalent to an algorithm that
  outputs, for each sequence, an index after which the sign of each class equals the sign of its dominant part.

*Proof.* Finiteness is clear since every term is determined by (c, u0). The equivalences are the two maximisation
arguments just given. ∎

So the explicit functions are certificates of an algorithm, not additional arithmetic content. Their only extra
information is a primitive-recursive running-time bound.

**Lemma 1.2 (internal redundancy).**
(a) `skolemBound_explicit` ∧ computability ⇒ `SkolemDecidable` (compute u_0, …, u_B).
(b) `skolemZerosPeriodic_explicit` ∧ computability ⇒ `SkolemZeroSet`: list the zeros up to B = skolemExplicit(N, M);
for each residue class r mod P = skolemPeriod(N), evaluate u at the unique k ∈ (B, B + P] with k ≡ r; if it is 0,
output the progression (k, P). By periodicity this is exactly the zero set beyond B.
(c) `skolemZerosPeriodic_explicit` ⇒ first zero ≤ B + P (weaker than `skolemBound_explicit` by the additive P).
(d) `PositivityFiniteWith signsExplicit` ⇒ `positivityDecision` (check the first N + 1 terms).
(e) `simpleListDominant` is immediate: for a simple sequence every Q_i is constant, so D = 0.
So SkolemProblem.Statement is equivalent to items 3, 6, 7 together with the trivial computability of the explicit
functions. ∎

## 2. Which parts are already known

| Clause | Status before the announcement |
|---|---|
| `ClassFormExists`, `ClassFormCount` | KNOWN (exponential-polynomial representation of a linear recurrence; Σ(deg Q_i + 1) ≤ order) |
| non-degeneracy of the classes mod skolemPeriod(k) | KNOWN, elementary: a ratio of two roots that is a root of unity lies in the splitting field (degree ≤ k!), so its order n satisfies φ(n) ≤ k! and n ≤ (2·k!)^(k!+1); hence n divides skolemPeriod(k) |
| `simpleListDominant` | KNOWN, trivial |
| `PositivityOrderFive` | KNOWN: Ouaknine–Worrell, *Positivity problems for low-order linear recurrence sequences*, SODA 2014 (arXiv:1307.2779) |
| `ultimatePositivitySimple` | KNOWN: Ouaknine–Worrell, *Ultimate positivity is decidable for simple linear recurrence sequences*, ICALP 2014 (arXiv:1309.1914) |
| `positivitySimple` | KNOWN only for order ≤ 9 (Ouaknine–Worrell, arXiv:1309.1550); new in general |
| `SkolemDecidable` | KNOWN only for order ≤ 4 (Mignotte–Shorey–Tijdeman; Vereshchagin), and for simple sequences conditionally on the Skolem conjecture and the p-adic Schanuel conjecture (Bilu, Luca, Nieuwveld, Ouaknine, Purser, Worrell 2022); new in general |
| `SignThresholdEffective` | the non-effective version is KNOWN (Evertse; van der Poorten–Schlickewei growth theorem); effective version new |

## 3. The tame classes: what "Tame" actually adds

Fix a class form with dominant modulus ρ and write l_i = β_i/ρ for dominant β_i.

**Fact 3.1.** Distinct class roots never have a root-of-unity ratio (Section 2, non-degeneracy). In particular at most
one dominant root is real (two real roots of equal modulus have ratio −1), and for a non-real dominant β_i the
number l_i is not a root of unity (otherwise β_i/β̄_i would be one). By uniqueness of the representation and
reality of u, the conjugate of a dominant root is dominant with conjugate polynomial.

Let Λ be the set of dominant roots with deg Q_i = D (the leading set).

**Lemma 3.2.**
(a) If Λ contains no real root, the class is Oscillating.
(b) If Λ = {real root} and D ≥ 1, the class is Stable or Oscillating.
(c) If Λ contains the real root and at least one conjugate pair, then dominantCount ≥ 3(D + 1).

*Proof.* (a) dominantLead(m)/ρ^m = Σ_{i∈Λ} c_i l_i^m, a real-valued sum over a conjugation-stable set of distinct
unit numbers l_i ≠ 1 with nonzero c_i. Its Cesàro mean is 0 (each (1/M)Σ_{m<M} l_i^m → 0 since l_i ≠ 1), and it is
not identically 0 (Vandermonde). A real sequence with mean 0 that is not identically 0 takes a negative value.
(b) dominantLead(m) = c·β^m with c real. If β < 0 or c < 0 it is negative for some m. If β > 0 and c > 0, then
ρ^{−m}·dominantPart(x, m) ≥ c x^D − C' x^{D−1} uniformly in m (the other dominant terms have unit-modulus
exponentials and degree < D), which is ≥ 0 for x large: Stable.
(c) The real root contributes D + 1 and each member of a pair D + 1. ∎

**Proposition 3.3 (shape of the residue).** Let the class be neither Stable, nor Oscillating, nor simple-dominant
(D = 0). Then dominantCount ≥ 6, and dominantCount ∈ {6, 7} forces dominantCount = 6, D = 1, the dominant roots
are exactly one positive real root ρ and one conjugate pair ρl, ρl̄, all with polynomials of degree 1, and

  ρ^{−m} dominantPart(x, m) = (Ax − p)(1 − cos t_m) + E − B' sin t_m,  t_m := arg(l^m/z),

with A > 0, unit z, real p, E, B'. In particular dominantCount ≤ 5 and dominantCount = 7 never occur in the residue.

*Proof.* By Lemma 3.2 and D ≥ 1, Λ must contain the real root and a pair, so count ≥ 3(D + 1) ≥ 6. If count ≤ 7 then
D = 1 and Λ uses 6 units of count. Count 7 would need one more unit from a non-leading dominant root: a real one is
excluded by Fact 3.1 and a pair contributes an even number. So count = 6 and there is nothing else. If the real
root were negative, choose the parity of m making its leading term negative; l² is not a root of unity, so the pair
term 2Re(c l^m) is ≤ 0 for some m of that parity and the class is Oscillating. So the real root is ρ > 0. Write the
leading coefficient as ρ^m(a + 2Re(c l^m)). As {l^m} is dense on the circle, a < 2|c| gives Oscillating and
a > 2|c| gives Stable (the x-coefficient is ≥ a − 2|c| > 0 and the rest is bounded). So a = 2|c|; with
c = |c|e^{iψ} and z := −e^{−iψ}, a + 2Re(c l^m) = a(1 − Re(l^m/z)). The degree-0 part b + 2Re(d l^m), rewritten in
t_m, is b + p cos t_m − B' sin t_m for reals p, B'; set A = a, E = b + p. ∎

The Critical(c) shape is exactly the case E = 0, B := −B' ≠ 0 (with C = −p).

**Lemma 3.4 (three-gap lemma).** Let θ be irrational with continued-fraction denominators q_k. For every k, every
open arc of R/Z of length > ‖q_kθ‖ contains {mθ} for some 1 ≤ m < q_{k+1} + q_k; and ‖q_kθ‖ < 1/q_{k+1}.

*Proof.* Three-distance theorem: the q_{k+1} + q_k − 1 points {mθ}, 1 ≤ m < q_{k+1} + q_k, cut the circle into gaps of
the two lengths ‖q_kθ‖ and ‖q_{k+1}θ‖. ∎

**Proposition 3.5 (the constant 7 is 2π rounded up).** Let the class have the residual shape of Proposition 3.3.
(i) If E < 0, or if E = 0 and |B| > 2πA, then u(Lm + r) < 0 for infinitely many m.
(ii) If E > 0 the class is Stable; if E = 0 and B = 0 it is Stable.
Consequently every Tame class outside Stable ∪ Oscillating ∪ {D = 0} is negative infinitely often, by an
elementary argument (three-gap theorem, plus Baker's theorem in the case E = 0); the decision for such classes is the constant answer "not positive, not ultimately positive",
and the effective second threshold N' of `ClassDichotomyWith` is obtained by search.

*Proof.* Put K_m = Am − p > 0 for m large and f(t) = K_m(1 − cos t) + E − B' sin t. Then u(Lm + r) =
ρ^m f(t_m) + O(m^k ρ'^m) with ρ' < ρ. Write θ = arg(l)/2π (irrational by Fact 3.1) and t_m = 2π({mθ − φ}) for a
fixed φ.

(ii) If E > 0, min_t [K(1 − cos t) − B' sin t] = −O(1/K), so for x large dominantPart(x, m) ≥ ρ^m E/2 for all m. If
E = B' = 0 then f ≥ 0 once K > 0.

(i), case E = 0, B := −B' ≠ 0. Using 1 − cos t = 2 sin²(t/2), sin t = 2 sin(t/2) cos(t/2):
f(t) = 2 sin(t/2)[K sin(t/2) + B cos(t/2)], which for |t| < π is negative exactly on the one-sided interval between
0 and −2 arctan(B/K), of length ~ 2|B|/(Am) radians, i.e. ~ κ/m turns with κ = |B|/(πA). If |B| > 2πA then κ > 2.
Fix δ > 0 small. Take k large, N := q_{k+1} + q_k − 1 < 2q_{k+1}, and let J be the arc of points at (signed, on the
negative side) distance between δκ/N and (1 − δ)κ/N from φ. Its length (1 − 2δ)κ/N > (1 − 2δ)κ/(2q_{k+1}) exceeds
1/q_{k+1} > ‖q_kθ‖ for δ small, because κ > 2. By Lemma 3.4 some m ≤ N has {mθ − φ} ∈ J. Since m ≤ N, its distance d
lies in (δκ/N, (1 − δ)κ/m), so t_m is inside the negativity interval for K_m with a relative margin δ, giving
|K_m sin(t_m/2) + B cos(t_m/2)| ≫ δ|B| and |sin(t_m/2)| ≫ d ≥ δκ/N; hence f(t_m) ≤ −c δ²/N. To beat the error term
O(m^k (ρ'/ρ)^m) we need m not too small compared with N: by Baker's theorem (l, z are algebraic, so d = ‖mθ − φ‖ is
a nonzero linear form in logarithms; d = 0 happens for at most one m) d ≥ m^{−C} effectively, and d < 1/q_{k+1} < 2/N,
so m ≥ (N/2)^{1/C}; then the error is exp(−c N^{1/C}) ≪ δ²/N. Letting k → ∞ gives infinitely many distinct m
(the distances are positive and tend to 0).

(i), case E < 0. Choose m with ‖mθ − φ‖ < 1/q_{k+1} and m < 2q_{k+1} (Lemma 3.4 applied to an interval around φ);
then K_m t_m² = O(1/m) → 0 and B' sin t_m = O(1/m), so f(t_m) → E < 0.

Finally, the dominantCount = 6 classes that are not Critical(7) and not in Stable ∪ Oscillating ∪ {D = 0} have
E ≠ 0, or E = 0 with B = 0 (Stable), or E = 0 with |B| ≥ 7A > 2πA. ∎

**Consequences for the announced statement.**
- The cut "|B| < 7A" is consistent with known hardness: the Ouaknine–Worrell order-6 hard instances have three double
  dominant roots ρ, ρl, ρl̄, i.e. exactly the residual shape with E = 0, where the question is whether {mθ − φ} enters
  a one-sided window of size κ/m infinitely often. For κ > 2 it always does (Lemma 3.4), so the hard region is
  0 < |B| ≤ 2πA, strictly inside the excluded region 0 < |B| < 7A. Seven is the least integer above 2π ≈ 6.283.
- `PositivityTame` adds no arithmetic content beyond `PositivityStableOrOscillating` ∧ `PositivitySimpleDominant`:
  its extra classes are elementary or Baker-level (Proposition 3.5) or lie in those two families. (Its decision procedures also
  allow different class types inside one sequence; that is bookkeeping.)
- The interval 2π < |B|/A < 7 is decided unconditionally (answer "not positive").
- Within Stable ∪ Oscillating, Oscillating classes are elementary (negative on a set of positive density, since the
  leading term is negative on an open subset of the orbit closure), and the Stable classes of Lemma 3.2(b) and
  Proposition 3.5(ii) with E > 0 have dominant part ≥ c·ρ^m, so their threshold is elementary. Only the Stable classes
  with E = 0, B = 0 need a lower bound for |t_m|, which Baker's theorem on linear forms in logarithms supplies
  effectively.

So the deep content of SkolemPositivity is `PositivitySimpleDominant` and `positivitySimple` (and
`SignThresholdEffective`); everything about non-simple dominant parts that is claimed is elementary or Baker-level.

## 4. The deep clauses are known consequences of an effective subspace theorem

**Proposition 4.1 (KNOWN-IMPLICATION; conditional use of EffectiveSubspace.lean).** Assume the Lean statement
`EffectiveSubspace.Statement`. Then:
(a) every non-degenerate solution of an S-unit equation x_1 + … + x_n = 0 (x_i ∈ O_S^*, K any number field) has
effectively bounded height, and the full solution set is effectively described;
(b) for a non-degenerate integer recurrence, the zeros are effectively bounded; hence `SkolemDecidable`,
`SkolemZeroSet` and a computable version of `skolemZerosPeriodic`;
(c) effective growth: for a non-degenerate recurrence w_m whose characteristic roots all have modulus ρ, and any
η > 0, |w_m| ≥ ρ^m e^{−ηm} for m ≥ m_0(η, w) with m_0 computable; hence `SignThresholdEffective`;
(d) `positivitySimple`.

*Proof sketch, with the points where the Lean form matters.*
(a) Take r = n − 1 coordinates x_1, …, x_{n−1}, x_n = −(x_1 + … + x_{n−1}). At each place v of S (infinite places and
the places in T), drop the coordinate x_{i_v} of largest v-adic size among x_1, …, x_n and use the remaining n − 1
coordinate forms (any n − 1 of X_1, …, X_{n−1}, X_1 + … + X_{n−1} are independent, so the frame condition holds).
Then the v-term is ≍ |x_1⋯x_n|_v/|x|_v^n, the product formula gives Π_{v∈S}|x_1⋯x_n|_v = 1, and the left side is
≤ c·H_K(x)^{−n} = c·H_K(x)^{−(r+1)} ≤ H_K(x)^{−(r+1/2)} once h(x) is large. So every large solution lies in a
hyperplane of height ≤ 4^r(r+1)²(1 + h(L)); these hyperplanes form an explicit finite list (Northcott in K). On each
hyperplane the equation becomes a shorter linear equation (or a degenerate one), and one inducts on n exactly as in
the standard derivation of the finiteness of non-degenerate solutions from the subspace theorem (Evertse–Győry,
*Unit equations in Diophantine number theory*, 2015, Ch. 6), now with every step effective.
(b) For u_m = Σ P_i(m) α_i^m non-degenerate, apply the same argument to the vector (m^j α_i^m)_{i,j}: these
coordinates are S-units up to the factor m^j, whose contribution outside S and inside S is e^{O(log m)}, while the
height of the projective point grows ≥ c·m (some ratio α_i/α_j is not a root of unity). So the left side is
≤ m^{O(1)} H^{−(r+1)} ≤ H^{−(r+1/2)} for m large. A zero with a vanishing sub-sum is handled by the partition into
minimal vanishing sub-sums, each non-degenerate. Degenerate sequences split into non-degenerate classes modulo
skolemPeriod.
(c) The same argument applied to the inequality |w_m| < ρ^m e^{−ηm} (one form w_m = Σ coordinates small at one
archimedean place) gives effectiveness of the Evertse / van der Poorten–Schlickewei growth theorem; then
u(Lm + r) = dominantPart + O(m^k ρ'^m) with ρ' < ρ gives the sign threshold.
(d) For simple sequences, after (c) the sign of each class for m ≥ m_0 equals the sign of ρ^m F(l_1^m, …, l_s^m) with
F a real-linear function on a torus; Ouaknine–Worrell (ICALP 2014) decide whether F ≥ 0 on the orbit closure
(Masser's relations, Kronecker, Tarski); finitely many m with F(l^m) = 0 are found by (b); and the first m_0 terms are
checked directly. ∎

**Remark 4.2 (forms over K suffice).** The Lean statement allows only forms with coefficients in the same field K as
the points. This still gives effective Roth and Ridout for real algebraic α ∉ Q: take K the Galois closure of Q(α),
put all conjugate forms X − α^σ Y in the list, and at each place w of K choose the conjugate form whose w-adic value
at (p, q) ∈ Q² is |p − αq|. Then the left side is the [K:Q]-th power of the classical Roth quantity and
H_K = H_Q^{[K:Q]}, so the inequalities match. For r = 2 the hyperplane alternative cannot occur (a hyperplane y·x = 0
in K² determines x projectively, so h(x) = h(y) ≤ 144(1 + h(L)), contradicting the lower bound on h(x)); the
statement is then a pure height bound. This is consistent with `EffectiveRidout.lean`, which is the case K = Q,
r = 2.

## 5. Consistency with lower bounds

- Skolem is NP-hard (Blondel–Portier 2002). The announced bound gives a non-elementary but primitive-recursive
  algorithm; no tension.
- Positivity for non-simple sequences of order 6 would compute Diophantine approximation types of a class of
  transcendental numbers (Ouaknine–Worrell 2014). The announcement does not claim this; it excludes exactly the
  hard shape (Section 3). The order-5 clause is the known theorem.
- Positivity ⇒ Skolem for simple sequences (u_m ≠ 0 for all m iff u_m² − 1 ≥ 0, and u² − 1 is simple). The
  announcement claims both; consistent.
- No announced clause about recurrences contradicts any result we know.

## 6. Weakest steps

1. Proposition 4.1(a)–(c): the induction from the "large solutions lie in small hyperplanes" form to the full
   effective solution is standard but written here only as a sketch; the one point to check is that each hyperplane
   reduction stays inside the hypotheses of the Lean statement (frames of independent forms over K, finite T).
2. Proposition 3.5: the bookkeeping of the δ-margins and of K_m = Am − p for small m; only large m matter.
3. Fact 3.1 relies on the class modulus being skolemPeriod(k), as in the Lean definitions.
