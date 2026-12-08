# Proofs: sum-product expanders in number fields of bounded degree

Announced input: `ErdosSzemeredi.lean` (L. Alpöge and coauthor, announced statements, December 2026,
alpo.ge/statements_only.tar.gz; full proof not yet public). Everything below that uses it is labelled PROVED in the
sense "proved from the named announced statement plus cited literature".

## 0. Exact reading of the announced statement

Write tower(0, x) = x, tower(h+1, x) = 2^tower(h, x). For a finite set A in a field, hA and A^(h) are the h-fold sum
and product sets.

`ThreeSets` (= `SumProductWith` with N₀(d, n) = tower(9, 10⁹(n+1)² + d)): for all d, n, every number field K with
[K : Q] ≤ d, all nonempty finite A, B, C ⊂ K with 0 ∉ A and 0 ∉ C, and every integer N with |A|, |B|, |C| ≤ N and
N ≥ N₀(d, n):

    |A + B| > |A|·|B|·N^(−1/(n+1))   or   |A·C| > |A|·|C|·N^(−1/(n+1)).

`ManyTerms` (= `ManyFoldWith` with c(h, d, n) = tower(9, 10⁹h⁴(n+1)² + d + 1)): for all h ≥ 2, d, n, every K with
[K : Q] ≤ d and every nonempty finite A ⊂ K:

    |A|^(h − 1/(n+1)) ≤ c(h, d, n) · max(|hA|, |A^(h)|).

Points of fidelity. (a) Only number fields of degree at most d; the threshold and the constant grow with d. Nothing is
asserted over R or C. (b) The set B may contain 0, A and C may not. (c) N is any number dominating the three sizes;
larger N only weakens both alternatives, so the binding case is N = max(|A|, |B|, |C|). (d) The exponent loss is
ε = 1/(n+1) for an arbitrary n, so every ε > 0 of the form 1/(n+1) is available, with an explicit threshold. (e) The
statement is asymmetric: the additive partner B and the multiplicative partner C are unrelated sets. All results
below use (e).

Throughout ε = 1/(n+1), N₀ = N₀(d, n), K is a number field of degree at most d, and A* := A \ {0}.

## 1. The dichotomy

**Lemma 1 (universal expansion).** Let A ⊂ K be finite, 0 ∉ A, |A| ≥ N₀.

(a) If |A·A| ≤ |A|^(2−ε), then |A + X| > |A|^(1−ε)·|X| for every nonempty X ⊂ K with |X| ≤ |A|.

(b) If |A + A| ≤ |A|^(2−ε), then |A·Y| > |A|^(1−ε)·|Y| for every nonempty Y ⊂ K \ {0} with |Y| ≤ |A|.

(c) More generally, for X of any size: if |A·A| ≤ |A|²·M^(−ε) with M = max(|A|, |X|), then |A + X| > |A|·|X|·M^(−ε).

*Proof.* (a) Apply `ThreeSets` to (A, B, C) = (A, X, A) with N = |A| ≥ N₀. The second alternative reads
|AA| > |A|^(2−ε), excluded by hypothesis; the first is the claim. (b) Apply it to (A, A, Y) with N = |A|. (c) Apply it
to (A, X, A) with N = M. ∎

So every finite A ⊂ K* with |A| ≥ N₀ is multiplicatively near-Sidon (|AA| > |A|^(2−ε)), or additively near-Sidon
(|A+A| > |A|^(2−ε)), or both; and if it fails either property it expands every set of size ≤ |A| in the other
operation by the near-maximal factor |A|^(1−ε). Compare the known unconditional "few sums, many products" bound
|AA| ≫ |A|²/log|A| when |A+A| ≪ |A| (Solymosi; Erdős problem #818): Lemma 1(b) allows doubling up to |A|^(1−ε) and an
arbitrary second set.

## 2. Expanders

**Theorem 2.** Let A ⊂ K be finite with m := |A*| ≥ max(N₀, 2). Then

1. |A + A·A| > m^(2−2ε);
2. |A(A + A)| > m^(2−2ε) and |A(A − A)| > m^(2−2ε);
3. |(A + A)(A + A)| > m^(2−2ε) and |(A − A)(A − A)| > (|A| − 1)^(2−2ε) when |A| − 1 ≥ max(N₀, 2);
4. |A + A/A| > m^(2−2ε) (here A/A := A*·(A*)⁻¹).

All of these are trivially at most |A|³ (or |A|⁴), and the exponent 2 is the correct one: for A = {1, …, m} each set
has size m^(2−o(1)) at most (e.g. A + AA ⊂ [1, m² + m], and A(A+A) ⊂ [1, 2m²]).

*Proof.* Replacing A by A* only shrinks the left-hand sides, so assume 0 ∉ A and |A| = m. We repeatedly use: from
x^(1+ε) > m² it follows x > m^(2/(1+ε)) ≥ m^(2−2ε), because 2/(1+ε) ≥ 2 − 2ε.

1. Apply `ThreeSets` to (A, B, C) = (A, AA, A) with N = |AA| (≥ m ≥ N₀; all three sizes are ≤ |AA|). Either
   |A + AA| > m·|AA|·|AA|^(−ε) = m·|AA|^(1−ε) ≥ m^(2−ε); or |AA| > m²·|AA|^(−ε), whence |AA| > m^(2−2ε), and then
   |A + AA| ≥ |a + AA| = |AA| > m^(2−2ε).
2. Let S = A + A and C = S \ {0}, so N := |C| ≥ |S| − 1 ≥ 2m − 2 ≥ m (as m ≥ 2). Apply `ThreeSets` to (A, A, C) with
   this N. Either |A + A| > m²N^(−ε) ≥ m²|S|^(−ε), so |S| > m^(2−2ε) and |A(A + A)| ≥ |a·S| = |S|; or
   |A·C| > m·N^(1−ε) ≥ m^(2−ε). The difference version is the same with B = −A and S = A − A.
3. For (A + A)(A + A): fix a₀ ∈ A and put A′ = (A + a₀) \ {0} ⊂ A + A, |A′| ≥ |A| − 1 =: m′ (here we need m′ ≥ N₀).
   Note A′ + A′ ⊂ A + A + 2a₀, so |A′ + A′| ≤ |A + A|. Apply `ThreeSets` to (A′, A′, C) with C = (A + A) \ {0} and
   N = |C| ≥ m′. Either |A′ + A′| > m′²N^(−ε), forcing |A + A| ≥ |A′ + A′| > m′^(2−2ε) (as N ≤ |A + A|), and then
   |(A + A)(A + A)| ≥ |s·(A + A)| = |A + A| for some s ∈ (A + A) \ {0}; or |A′·C| > m′N^(1−ε) ≥ m′^(2−ε), and
   A′·C ⊂ (A + A)(A + A). For (A − A)(A − A): A′ = (A − a₀) \ {0} ⊂ A − A satisfies A′ − A′ = A − A minus nothing
   essential (A′ − A′ ⊂ A − A), and part 2 (difference version) applied to A′ gives |A′(A′ − A′)| > m′^(2−2ε) with
   A′(A′ − A′) ⊂ (A − A)(A − A).
4. Apply `ThreeSets` to (A, A/A, A⁻¹) with N = |A/A| (A⁻¹ avoids 0, |A⁻¹| = m ≤ N). Either
   |A + A/A| > m·|A/A|^(1−ε) ≥ m^(2−ε); or |A·A⁻¹| = |A/A| > m²|A/A|^(−ε), so |A/A| > m^(2−2ε) and
   |A + A/A| ≥ |A/A|. ∎

**Theorem 3 (shifts).** Let A ⊂ K be finite with |A| ≥ N₀. Then, with β := (|A| − 1)²·|A|^(−ε),

    max(|A + A|, |A(A + 1)|) > β,   max(|A + A|, |(A + 1)(A + 1)|) > β,
    max(|A − A|, |A(A + 1)|) > β,   max(|A − A|, |(A + 1)(A + 1)|) > β.

*Proof.* Put A₁ = (A + 1) \ {0} and A₀ = A \ {0}; both have size ≥ |A| − 1 and at most |A|. Apply `ThreeSets` with
N = |A| to (A₁, ±A₁, A₀) and to (A₁, ±A₁, A₁). The first alternative gives |A₁ ± A₁| > β, and A₁ ± A₁ lies in a
translate of A ± A; the second gives |A₁A₀| > β or |A₁A₁| > β, and A₁A₀ ⊂ (A + 1)A, A₁A₁ ⊂ (A + 1)(A + 1). ∎

The single-set statements |A(A + 1)| ≥ |A|^(2−ε) and max(|AA|, |(A + 1)(A + 1)|) ≥ |A|^(2−ε) do NOT follow by this
method: both A and A + 1 are universal additive expanders when |AA| is small (Lemma 1(a) is translation invariant), so
`ThreeSets` gives no information when A is additively near-Sidon. They remain OPEN in bounded degree (Section 4).

## 3. Many-fold sums and products

**Corollary 4.** For every h ≥ 2 and ε = 1/(n+1), every finite A ⊂ Z (indeed in any K of degree ≤ d) satisfies
max(|hA|, |A^(h)|) ≥ |A|^(h−ε)/c(h, d, n). For d = 1 this is the Erdős–Szemerédi conjecture in its h-fold form
(Erdős problem #52 asks the case h = 2 over Z, and Erdős and Szemerédi also asked the h-fold form). This is a direct
restatement of `ManyTerms`: KNOWN-IMPLICATION.

## 4. Consistency with the 2026 counterexamples, and the degree window

Bloom, Sawin, Schildkraut and Zhelezov (arXiv 2605.28781, May 2026) disproved the sum-product conjecture over R.
Their Lemma 4.1: there is an absolute c > 0 such that for every totally real K of degree d ≥ 2 with discriminant Δ_K
and all X, Y ≥ 2 there is A ⊂ O_K with

    (cXY)^d / (Y Δ_K^(3/2)) ≤ |A| ≤ (XY/c)^d,   |AA| ≤ c^(−d) Y^(1−d) Δ_K² |A|²,   |A + A| ≤ (e^Y/c)^d Δ_K^(1/2) |A|,

and (Martinet) there are infinitely many d with a totally real K of degree d and Δ_K ≤ C^d.

**Proposition 5 (the threshold must grow at least exponentially in d).** There are absolute n₁ and C₁ such that for
infinitely many d and every n ≥ n₁, any function N₀′(d, n) for which `SumProductWith N₀′` holds (even restricted to
A = B = C) satisfies N₀′(d, n) > 2^(d(n+1)) / C₁^d. In particular no threshold independent of d can exist, and the
announced statement is necessarily confined to bounded degree.

*Proof.* Take K as in Martinet's theorem (Δ_K ≤ C^d) and fix Y = Y₀ := 4C²/c. Then
c^(−d)Y₀^(1−d)Δ_K² ≤ Y₀·(C²/(cY₀))^d = Y₀·4^(−d) ≤ 2^(−d) for d ≥ log₂Y₀. For every X ≥ 2 the set A of Lemma 4.1 then
has |AA| ≤ 2^(−d)|A|² and |A + A| ≤ C₂^d|A| with C₂ := C^(1/2)e^(Y₀)/c, and its size lies in [L(X), U(X)] with
L(X) = (cXY₀)^d/(Y₀Δ_K^(3/2)), U(X)/L(X) = c^(−2d)Y₀Δ_K^(3/2) ≤ C₃^d and L(X + 1)/L(X) = (1 + 1/X)^d ≤ 2^d. Hence for every
T ≥ L(2) there is such an A with T ≤ |A| ≤ (2C₃)^d T. Put T = 2^(d(n+1))/(2C₃)^d, so |A| ≤ 2^(d(n+1)), i.e.
|A|^(ε) ≤ 2^d and therefore |AA| ≤ 2^(−d)|A|² ≤ |A|^(2−ε). Also |A + A| ≤ C₂^d|A| ≤ |A|^(2−ε) as soon as
C₂^d ≤ T^(1−ε), which holds for n ≥ n₁ (T ≥ 2^(d(n+1)/2) once n + 1 ≥ 2 log₂(2C₃), and then
T^(1−ε) ≥ 2^(dn/2) ≥ C₂^d for n large). With N = |A| both alternatives of `ThreeSets` for (A, A, A) fail, so
N₀′(d, n) > |A| ≥ T. ∎

The announced threshold tower(9, 10⁹(n+1)² + d) is far above 2^(d(n+1)): no conflict. The same lemma shows that at a
fixed degree d the Bloom–Sawin–Schildkraut–Zhelezov sets save only a factor bounded in terms of d over the trivial
bound once X → ∞ with Y fixed, and at most a power of log|A| if Y is allowed to grow (the sumset bound costs e^(Yd)),
which is consistent with Theorem 2 and Lemma 1.

**Corollary 6 (degree window).** Read as a statement about a set A of algebraic numbers and the degree d of the field
it generates: the announced statement gives max(|A + A|, |AA|) > |A|^(2−ε) whenever
|A| ≥ tower(9, 10⁹(n+1)² + d), i.e. whenever d ≤ log₂^(9)|A| − 10⁹(n+1)² (nine-fold iterated logarithm); Proposition 5
gives sets with max(|A + A|, |AA|) ≤ |A|^(2−ε) and d ≍ ε·log₂|A| (for ε below an absolute constant). The true
transition degree for exponent 2 − ε lies between these two. OPEN.

The same picture holds for A + AA: Roche-Newton, Schildkraut and Warren (arXiv 2606.24583, June 2026) construct
A ⊂ R (algebraic integers of growing degree) with |AA + A + A| ≤ |A|^(2−c); Shakan showed |AA + A| ≥ |A|² for
integers. Theorem 2.1 fills in every number field of bounded degree (where Shakan's 1-separation argument is not
available, e.g. A ⊂ Z[√2] ⊂ R): the expanding exponent of xy + z is 2 over every number field of bounded degree and
strictly less than 2 over R. In their construction at fixed degree the saving is again only polylogarithmic,
consistent with Theorem 2.

The graph version of the conjecture (Erdős problem #808) is false (Alon, Ruzsa, Solymosi); `ThreeSets` concerns
complete bipartite sum and product sets only, and the complete bipartite pieces of a graph with n^(5/3) edges have
|A₁||A₂| far below n^(4/3) (Kővári–Sós–Turán), so there is no interaction.

## 5. Self-check (adversarial)

- Quantifiers: every application names (A, B, C, N), checks 0 ∉ A, 0 ∉ C, the size bounds and N ≥ N₀. In Theorem 2.2
  N = |C| could be smaller than |A + A| by one; both alternatives were bounded using N ≤ |A + A| or N ≥ m in the right
  direction.
- Field: all sets lie in one number field of degree ≤ d (the field generated by A is the relevant one; A + AA etc. lie
  in it).
- No effectivity beyond the explicit N₀ is used.
- Weakest step: Proposition 5's bookkeeping of the absolute constants in Lemma 4.1 of the cited paper (we only need
  their shape, which the paper states explicitly); everything else is a one-line application of the announced
  statement.
