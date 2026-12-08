# The logical strength of abc, and what it provably cannot decide

**Status: conditional on the abc conjecture, in the form named in each statement (explicit,
effective, ineffective, or uniform over number fields); informal, not independently audited.**
Nothing here adjudicates any claimed proof of abc. Statements marked *unconditional* use no form
of abc.

This package places the abc conjecture itself inside the arithmetical hierarchy, characterises the
gap between ineffective and effective abc by one function, and proves the barriers that limit what
any form of abc can decide. It is the logic-side companion to the field and function-field packages
`UniformABCCurvesNumberFieldsAndTowers` and `MasonStothersWorldFunctionFieldComparison`.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1.1 | Explicit abc (any fixed provably total constant function, e.g. Baker's 2004 shape) is a Π⁰₁ sentence; effective abc with a named algorithm is Π⁰₂; "some computable constant exists" is Σ⁰₃; ineffective abc and the uniform number-field form are Π⁰₃ | none | proved, unconditional |
| 1.2 | Baker's explicit inequality is decidable triple by triple, because equality never occurs (Lindemann) | none | proved, unconditional |
| 2.1 | The exception-bound function m(ε) = max{c : c > rad(abc)^{1+ε}} is total and limit computable (≤_T 0′) | ineffective abc | proved |
| 2.2 | Effective abc ⟺ m is computable ⟺ m is dominated by a computable function. No intermediate status exists: one computable bound gives the exact exceptional sets | ineffective abc | proved |
| 2.3 | Under ineffective abc but not effective abc, 0 < deg(m) ≤ 0′; m is the single oracle that makes every abc height argument effective | ineffective abc | proved (upper bound); exact degree open |
| 3.1 | Soundness barrier: no form of abc can prove decidable any problem that is provably at least as hard as H10(ℤ), unless that form of abc is false | any form | proved |
| 3.2 | Decidable ⟺ computable search bound, for every Σ⁰₁ family; abc decides exactly the families on which it yields a computable search bound | none / any form | proved |
| 3.3 | Finite-fold barrier: under effective abc, any finite-fold Diophantine representation of a non-computable r.e. set has its undecidability carried entirely by fibres of dimension ≥ 2, each with finitely many integral points, not uniformly computable | effective abc | proved (the existence of finite-fold representations is open) |
| 4.1 | Level-drop table: what each form of abc does to Σ⁰₁ existence, Σ⁰₂ finiteness, Δ⁰₂ listing, Π⁰₂ and Σ¹₁ rows of the compactness placement law | per row | proved per row |
| 4.2 | Fermat–Catalan finiteness problem: Σ⁰₂ a priori, trivial (always "finite") under ineffective abc, and the solution sets are computable under effective abc | ineffective / effective abc | proved from Darmon–Granville style estimate |

Throughout, a *triple* is (a, b, c) with a, b, c positive integers, gcd(a, b) = 1 and a + b = c, and
rad(n) is the product of the distinct primes dividing n.

## 1. The forms of abc and their arithmetical levels

**Forms.**

- **Ineffective abc.** For every rational ε > 0 there is C with c ≤ C · rad(abc)^{1+ε} for every triple.
- **Effective abc with algorithm e.** The e-th partial computable function φ_e is total on rationals
  ε > 0, and c ≤ φ_e(ε) · rad(abc)^{1+ε} for every ε and every triple.
- **Effective abc (existential).** Some e makes the previous statement true.
- **Explicit abc with constant function C.** C is a fixed function given by an explicit term, provably
  total in the base theory (for instance elementary), and c ≤ C(ε) · rad(abc)^{1+ε} for every ε and
  triple. Baker's explicit shape (2004), c < (6/5) · N · (log N)^ω / ω! with N = rad(abc) and ω the
  number of distinct primes of abc, is a single sentence of this kind.
- **Uniform abc over number fields (Vojta's form).** For every d ≥ 1 and ε > 0 there is C such that for
  every number field K with [K : ℚ] ≤ d and every a, b, c ∈ K^× with a + b = c,
  h(a : b : c) ≤ (1 + ε)(N_K(a, b, c) + d_K) + C. Here h is the absolute logarithmic height,
  N_K(a, b, c) = [K:ℚ]^{-1} Σ log 𝐍𝔭 over the primes 𝔭 at which the valuations of a, b, c are not all
  equal, and d_K = log|D_K| / [K:ℚ] is the logarithmic root discriminant.

**Lemma 1.0 (exception form).** Ineffective abc is equivalent to: for every ε > 0 the set
E_ε = {triples with c > rad(abc)^{1+ε}} is finite.

*Proof.* If c ≤ C rad^{1+ε/2} for all triples and (a,b,c) ∈ E_ε, then rad^{1+ε} < C rad^{1+ε/2}, so
rad < C^{2/ε}, and then c ≤ C · C^{(2/ε)(1+ε/2)}; there are finitely many triples with c bounded.
Conversely, if E_ε is finite take C = max(1, max{c : (a,b,c) ∈ E_ε}). ∎

**Theorem 1.1 (levels; unconditional).**

1. Explicit abc with constant function C is Π⁰₁.
2. Effective abc with algorithm e is Π⁰₂, and Π⁰₁ over any base theory that proves φ_e total.
3. Effective abc (existential) is Σ⁰₃.
4. Ineffective abc is Π⁰₃, and so is the uniform number-field form.

*Proof.* Write ε = u/v. The relation c^v ≤ C^v rad(abc)^{u+v} between integers is decidable, so the
matrix of (1) is decidable and (1) is ∀ε ∀(a,b,c) of a decidable relation. In (2) the clause
"φ_e is total" is Π⁰₂ and the inequality clause is Π⁰₁ once totality is granted. (3) is ∃e of a
Π⁰₂ sentence. (4) is ∀ε ∃C ∀(a,b,c) with a decidable matrix. For the number-field form, encode K by a
minimal polynomial and a, b, c as polynomials in a root. Then h, N_K and d_K are uniformly computable
reals, and "x ≤ y" between computable reals is Π⁰₁. Hence for fixed (d, ε, C) the statement is
∀K ∀(a,b,c) of a Π⁰₁ relation, that is Π⁰₁, and the whole form is ∀d ∀ε ∃C Π⁰₁ = Π⁰₃. ∎

**Proposition 1.2 (Baker's shape is decidable instance by instance; unconditional).** For each
triple, the comparison c < (6/5) N (log N)^ω / ω! can be decided.

*Proof.* N = rad(abc) ≥ 2, so log N is transcendental (Lindemann: e^α is transcendental for algebraic
α ≠ 0). The right-hand side is a nonconstant polynomial in log N with rational coefficients, so it
is never equal to the integer c. Compute both sides to increasing precision until they separate. ∎

**Consequences of the levels (folklore, recorded for use below).** A Π⁰₁ sentence that is not
refutable in a Σ⁰₁-complete theory is true. So if any explicit form of abc is independent of ZFC, it
is true. No such conclusion holds for the Π⁰₃ ineffective form. By Łoś's theorem every Π⁰₁ form holds
with the *same standard constants* in every ultrapower of ℤ. This is the Diophantine-lattice transfer
law (`930e733`, Law IV): ultrapowers are pp-embeddings, and the explicit forms travel along them.

## 2. One function measures the gap between ineffective and effective abc

Assume ineffective abc. Define, for rational ε > 0,

m(ε) = max{ c : (a, b, c) ∈ E_ε }   (m(ε) = 0 if E_ε is empty).

**Theorem 2.1 (conditional on ineffective abc).** m is total and limit computable, hence m ≤_T 0′.

*Proof.* Totality is Lemma 1.0. Let m_s(ε) be the maximum of c over triples in E_ε with c ≤ s. Then
m_s(ε) is computable, nondecreasing in s, and constant from s = m(ε) on. By Shoenfield's limit lemma,
m ≤_T 0′. ∎

**Theorem 2.2 (conditional on ineffective abc).** The following are equivalent.

1. Effective abc holds (for some algorithm e).
2. m is dominated by a computable function.
3. m is computable.

*Proof.* (1 ⇒ 2): the computation in Lemma 1.0, with C = φ_e(ε/2), gives the computable bound
m(ε) ≤ φ_e(ε/2)^{1 + (2/ε)(1+ε/2)}. (2 ⇒ 3): if m ≤ g with g computable, then m(ε) is the largest c ≤ g(ε)
over triples in E_ε, a finite search. (3 ⇒ 1): take C(ε) = max(1, m(ε)). For a triple outside E_ε,
c ≤ rad^{1+ε}; for a triple inside, c ≤ m(ε). ∎

So there is no intermediate state between "abc with an unknown constant" and "abc with exactly
computable exceptional sets": a single computable upper bound on m already gives every E_ε exactly.

**Theorem 2.3 (conditional on ineffective abc).** Every abc height argument becomes an algorithm
relative to the oracle m. In particular the Elkies reduction (effective abc ⇒ effective Mordell via
Belyi maps) shows that, under the uniform number-field form, the map X ↦ X(K) on curves of genus ≥ 2
over number fields is computable from the analogous function m_unif(d, ε). If ineffective abc holds
but effective abc fails, then 0 < deg(m) ≤ 0′.

*Proof.* Elkies's argument (and its number-field versions by Elkies and by van Frankenhuijsen) is
uniform: it computes from the curve a Belyi map and a height bound that is a computable function of
the abc constants. Replacing the constants by m (Theorem 2.2, 3 ⇒ 1, run relative to the oracle)
gives the relative algorithm. The degree bounds are Theorems 2.1 and 2.2. ∎

*Remark.* Unconditionally X(K) is already computable from 0′ (Faltings: finiteness; then ask 0′
whether a point outside the current list exists). So under ineffective abc alone, abc lowers no
Turing degree of a curve problem. What it adds is that the single function m of one rational variable
suffices as the oracle.

## 3. Barriers

**Theorem 3.1 (soundness barrier).** Let T be an r.e. theory containing elementary arithmetic. By
Gaifman–Dimitracopoulos, MRDP is provable there, so T proves that H10(ℤ) is undecidable. Let S be
any problem such that T proves "S ≥_T H10(ℤ)". Let A be one of the forms of abc.

1. If T + A proves "S is decidable", then T proves ¬A.
2. If A is explicit (Π⁰₁) and T is Σ⁰₁-sound, then A is false: there is a finite counterexample.
3. If A is effective with algorithm e (Π⁰₂) and T is Σ⁰₂-sound, then A is false.

*Proof.* T + A proves both "S is decidable" and "S is undecidable", so T ⊢ ¬A. In case 2, ¬A is Σ⁰₁
and T is Σ⁰₁-sound, so ¬A is true; a true Σ⁰₁ sentence has a witness, here a triple violating the
explicit inequality. Case 3 is the same one level up. ∎

**Applied to the programme's tables.** Every row recorded as Σ⁰₁-complete over ℤ lies outside the
reach of every form of abc. These rows are H10(ℤ), the integer read-out structure I₂ = (ℤ², +, C) and
(ℕ, ·, Pow) (`2eb5f05`), and B-systems with a hyperboloid constraint (`0732197`). They also include
every transmitted wall ≡_m Th_∃⁰(ℤ) (`0eeaddc`, `33720e7`). Rows proved Σ⁰₁-complete only from an
additional hypothesis H inherit the barrier relative to H. The main case is H = "ℤ is Diophantine in
ℚ" (announced). Then H10(ℚ), H10(k(t)) for number fields k, and H10 of every field between ℚ and
ℚ((t)) (`6b99cfd`, `62fe6c4`) cannot be decided by abc unless abc or H fails.

**Proposition 3.2 (search bounds; unconditional).** For a Σ⁰₁ family S = {f : ∃x P(f, x)} with P
decidable, the following are equivalent: S is decidable; there is a computable B such that every
f ∈ S has a witness x with ‖x‖ ≤ B(f).

*Proof.* If S is decidable, let B(f) be the norm of the least witness when f ∈ S and 0 otherwise.
Conversely, bounded search decides S. ∎

So the deciding power of any form of abc is exactly its power to produce computable search bounds.
Every known route from abc to decidability (Elkies–Belyi for curves, Szpiro and conductor bounds,
Fermat–Catalan, Pillai, Erdős–Woods) produces such a bound.

**Theorem 3.3 (finite-fold barrier; conditional on effective abc).** Let W be an r.e. set that is
not computable. Suppose W = {a ∈ ℕ : ∃x ∈ ℤ^n, P(a, x) = 0} with every fibre
V_a = {P(a, ·) = 0} having only finitely many integral points (a finite-fold representation). Then:

1. the integral points of the fibres are not uniformly computable;
2. the set A₁ = {a : dim V_a ≤ 1} is computable, and W ∩ A₁ is computable;
3. hence W ∩ (ℕ ∖ A₁) is not computable. The undecidability is carried by fibres of dimension ≥ 2,
   each with finitely many integral points, whose integral points are not uniformly computable.

*Proof.* (1) If the integral points were uniformly computable, W would be computable. (2) The dimension
of V_a is computable by elimination. For a fibre of dimension ≤ 1, compute its one-dimensional
components over ℚ̄ (components not defined over ℚ carry their integral points inside the finite
intersection with their conjugates; isolated points are explicit). On each affine curve component U
the integral points are computable. Write g for the genus of the smooth projective model and s for the
number of points at infinity over ℚ̄. If g ≥ 2, the points are computable under effective abc
(Elkies). If g = 1 and s ≥ 1, or g = 0 and s ≥ 3, Baker's method computes them unconditionally. If
g = 0 and s ≤ 2, the curve is a twisted form of 𝔸¹ or 𝔾_m, and the integral points reduce to
polynomial values or to norm-form (Pell-type) equations. Both are classically decidable for existence,
and when finite they are effectively bounded. So existence in a fibre over A₁ is decidable. (3)
follows from (2), since W is not computable. ∎

*Comment.* Whether finite-fold (or single-fold) Diophantine representations of non-computable sets
exist is an open question of Davis, Matiyasevich and Robinson (1976). Theorem 3.3 shows that under
effective abc a positive answer forces infinitely many surfaces or higher-dimensional varieties with
finitely many but non-uniformly-computable integral points. Under effective Lang–Vojta for integral
points those fibres would further have to avoid log general type in a uniform way (special-core law,
`46e6077`). In that sense the open DMR question and the effective Lang–Vojta programme pull in opposite
directions, and abc alone localises the tension to dimension ≥ 2.

## 4. Level drops in the placement table

The compactness placement law (`aa8f85e`) sorts problems by the witness structure: Σ⁰₁ existence,
Π⁰₁ finite character, Π⁰₂ uncoupled blocks, Σ⁰₂ σ-compact, Σ¹₁ coupled. The table below records what
each form of abc can do to a family at each level. "Drop" means a proof, from the named form, that the
family sits at the lower level.

| Problem shape | Level a priori | Ineffective abc | Effective abc |
|---|---|---|---|
| Existence of a solution (H10-type) | Σ⁰₁ | no degree drop is possible: every Σ⁰₁ set is ≤_T 0′, and Theorem 2.3 shows ineffective abc only relocates the oracle to m | Δ⁰₁ exactly on families with an abc search bound (curve layer, Fermat–Catalan, Pillai, Thue–Mahler with varying S); never on rows ≥ H10(ℤ) (Thm 3.1) |
| Finiteness of the solution set | Σ⁰₂ (Σ⁰₂-complete for all Diophantine equations, Davis 1972) | drops to "always finite", hence decidable, on families where abc implies finiteness (Thm 4.2) | no further change |
| Listing / counting a finite solution set | Δ⁰₂ | stays Δ⁰₂, computable from m | Δ⁰₁ |
| Uncoupled infinite systems, countable products | Π⁰₂ | none: the Π⁰₂-completeness proofs of `930e733` use Pell-type and finite-field coding, which carry no radical constraint | none |
| Coupled infinite systems over ℝ, ℚ | Σ¹₁ | none (soundness barrier, one level up: an arithmetic axiom cannot prove a Σ¹₁-complete set arithmetic) | none |
| Infinite systems over *ℝ, *ℚ, compact ℤ_p (Π⁰₁ / Π⁰₂ rows) | Π⁰₁, Π⁰₂ | none | none |

**Theorem 4.2 (Fermat–Catalan as a level drop).** Fix nonzero integers A, B, C. Let
FC(A,B,C) be the set of (x, y, z, p, q, r) with x, y, z pairwise coprime, |x|, |y|, |z| ≥ 2, p, q, r ≥ 2,
1/p + 1/q + 1/r < 1, and A x^p + B y^q = C z^r. Then:

1. (unconditional) "FC(A,B,C) is finite" is a Σ⁰₂ property of (A, B, C);
2. (ineffective abc) FC(A,B,C) is finite for every (A, B, C), so the finiteness problem is trivial;
3. (effective abc) FC(A,B,C) is computable uniformly in (A, B, C), so its emptiness is decidable.

*Proof.* (1) "∃N ∀ solutions, all coordinates ≤ N" is Σ⁰₂. For (2) and (3), let
H = max(|A x^p|, |B y^q|, |C z^r|). After dividing the three terms by their common gcd, which divides a
fixed number built from A, B, C because x, y, z are pairwise coprime, apply abc with ε. The radical is
at most |ABC| · |xyz|. Since |x| ≤ (H/|A|)^{1/p} and similarly for y and z, and since
1/p + 1/q + 1/r ≤ 41/42 under the constraint, we get H ≪_{ε,A,B,C} H^{(41/42)(1+ε)}. Taking ε = 1/84
bounds H by a constant H₀(A, B, C). That gives finitely many (x, y, z), and the exponents are then
bounded because |x|, |y|, |z| ≥ 2. Under effective abc, H₀ is computable from A, B, C. ∎

This is the abc argument of Darmon–Granville (1995) and of the Fermat–Catalan literature. It is
included only to give one clean row where abc moves a Σ⁰₂ problem.

## What abc cannot reach (summary)

1. Any problem provably ≥_T H10(ℤ): all Σ⁰₁-complete rows of the programme (Thm 3.1).
2. Any Π⁰₂-complete or Σ¹₁-complete infinite problem (Thm 3.1, one level up).
3. Under ineffective abc alone, no Turing degree of a Σ⁰₁ problem is lowered below 0′ by an abc
   argument unless m is computable (Thms 2.2, 2.3).
4. Fibres of dimension ≥ 2 in a finite-fold universal family, should one exist (Thm 3.3).

## Open questions

1. Is ineffective abc equivalent, over PA, to a Π⁰₂ sentence? (It is Π⁰₃ as written. No reduction is
   known, and the exception form does not supply one.)
2. If ineffective abc holds and effective abc fails, is deg(m) = 0′, or can it be intermediate?
3. Does the existence of a finite-fold representation of a non-computable set contradict effective
   Lang–Vojta for integral points, outright and without extra uniformity?
4. Which Σ⁰₂ rows of the programme's tables beyond Fermat–Catalan drop under ineffective abc?

## Credits

N. D. Elkies, *ABC implies Mordell* (1991). E. Bombieri, *Roth's theorem and the abc conjecture*
(1994). M. van Frankenhuijsen, on abc over number fields and Mordell. P. Vojta, *A more general abc
conjecture* (1998) and *Diophantine approximations and value distribution theory* (1987). A. Baker,
*Experiments on the abc-conjecture* (2004). H. Darmon and A. Granville, *On the equations z^m = F(x, y)
and A x^p + B y^q = C z^r* (1995). M. Davis, *On the number of solutions of Diophantine equations*
(1972). M. Davis, Yu. Matiyasevich, J. Robinson, *Hilbert's tenth problem: positive aspects of a
negative solution* (1976). H. Gaifman and C. Dimitracopoulos (MRDP in bounded arithmetic with
exponentiation, 1982). J. Shoenfield (limit lemma). G. Faltings (1983). A. Baker (linear forms in
logarithms). F. Lindemann (1882). Of the programme's packages, the compactness placement law, the
lattice transfer laws, the read-out ignition law, the channels law and the special-core law are cited
by short commit hash. What is new here is the characterisation of effectiveness by the single
function m, the finite-fold dimension barrier, and the placement of the abc forms against those laws.
