# Ineffective abc decides squarefree values: a drop below NP without effectivity

Status: **conditional on the abc conjecture over Q in its ineffective form, through Granville's theorem on squarefree values. No effectivity is used. The degree ≤ 3 statements are unconditional. The reductions in Theorem 3 are unconditional. Informal, not independently audited.**

## The point

In the earlier abc complexity packages, abc lowers complexity only through height bounds. A height bound turns a search into a bounded one, so it needs effective abc, and it gives NP (or P when the witness set is lacunary), never coNP. Those packages also record that ineffective abc puts none of their languages in any class.

Here is a natural language where **ineffective** abc gives a complete decision procedure, and the class drops to **NP ∩ coNP** and, on the main part, to **P**. The abc input is not a height bound. It is a lower bound on a count: Granville's theorem that, assuming abc, a polynomial takes squarefree values with the density predicted by local conditions. A positive density decides existence without bounding the least witness. In the vocabulary of the abc decision-barrier package, the conditional proof places the language in the computable class and below. It does not do so by making the witness search terminate.

## The language

SQFV = { f ∈ Z[x] : f(n) is squarefree for some integer n }. The input is the coefficient list in binary, so deg f is at most the input length. SQFV_prim is the same with f primitive (content 1) and nonconstant.

SQUAREFREE = { m ∈ Z : m is squarefree }. It is in NP ∩ coNP, with the prime factorisation (with Pratt certificates) as certificate either way. It is not known to be in P.

Unconditionally SQFV is computably enumerable: search n and test f(n). For degree ≤ 3 the local criterion below is known to be correct (quadratics classically; cubics by Erdős, with Hooley's asymptotic). For degree ≥ 4 we know of no unconditional decision procedure.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Local criterion: for a primitive squarefree polynomial f (no repeated irreducible factor) of degree d ≥ 1, the local density c_f = ∏_p (1 − ω_f(p)/p²) is positive iff for every prime p ≤ d some n mod p² has p² ∤ f(n). This is checkable in time polynomial in the input | PROVED, unconditional |
| 2 | Under abc (ineffective), SQFV restricted to primitive squarefree polynomials is in **P** | PROVED from Granville's theorem |
| 3 | Under abc (ineffective), SQFV_prim ≡_T SQUAREFREE (polynomial-time Turing equivalence), hence SQFV_prim ∈ NP ∩ coNP. The reduction SQUAREFREE ≤ SQFV_prim is unconditional | PROVED (one direction conditional) |
| 4 | Unconditionally, items 2–3 hold for degree ≤ 3 | PROVED from Erdős–Hooley |
| 5 | The search problem (output some n with f(n) squarefree) is not placed in polynomial time by ineffective abc; any bound on the least n needs an effective error term | observation |
| 6 | Multivariable version: under abc, the same holds for primitive squarefree f ∈ Z[x_1, …, x_k] given densely, via Poonen's theorem | sketch |

## Theorem 1 (the local criterion)

Let ω_f(p) = #{n mod p² : p² | f(n)}. For a squarefree polynomial f ∈ Z[x] (no repeated irreducible factor over Q) and a prime p not dividing lc(f)·disc(f), Hensel's lemma gives ω_f(p) ≤ d. So the product converges, and c_f > 0 iff ω_f(p) < p² for every p.

If p > d and ω_f(p) = p², then f vanishes as a function on Z/p, and having degree < p it is zero mod p, so f = p·g. Then g vanishes as a function on Z/p, so likewise g ≡ 0 mod p, and p² divides the content. For primitive f this is impossible. So only primes p ≤ d need checking, each by evaluating f at p² ≤ d² residues mod p². Everything is polynomial in the input. ∎

## Theorem 2 (P under ineffective abc)

**Granville (1998).** Assume abc. If f ∈ Z[x] has no repeated factor, then #{n ≤ N : f(n) squarefree} ∼ c_f N.

So for primitive squarefree f, f ∈ SQFV iff c_f > 0. If c_f > 0 there are infinitely many squarefree values. If c_f = 0 some p² divides every value. Theorem 1 decides c_f > 0 in polynomial time, and testing whether f is squarefree (gcd(f, f′) = 1) is polynomial. ∎

No algorithm here searches for a witness. The answer is correct under abc whatever the abc constants are, so ineffective abc suffices.

## Theorem 3 (the general primitive case is exactly as hard as SQUAREFREE)

*SQFV_prim ≤_T SQUAREFREE under abc.* Compute the squarefree factorisation f = ∏ g_i^{i} over Z (polynomial time). If some g_i with i ≥ 2 is nonconstant, then f(n) squarefree forces g_i(n) = ±1. So n is an integer root of g_i − 1 or g_i + 1: at most 2·deg g_i candidates, found in polynomial time (rational-root finding via factorisation over Q). Query SQUAREFREE on f(n) for each candidate. Otherwise f is squarefree (primitive, so constant repeated factors do not occur), and Theorem 2 applies.

*SQUAREFREE ≤ SQFV_prim, unconditionally.* For odd m put f_m(x) = (2x − 1)²·((m − 4)x + 4). This is primitive because gcd(m − 4, 4) = 1. Since (2x − 1)² divides f_m, a squarefree value needs 2n − 1 = ±1, so n ∈ {0, 1}. Now f_m(0) = 4 is not squarefree and f_m(1) = m. So f_m ∈ SQFV_prim iff m is squarefree. Even m reduces to odd m: m is squarefree iff 4 ∤ m and m/2 is. ∎

So under abc SQFV_prim sits in NP ∩ coNP, a class below anything a height bound gives. Its residual hardness is exactly the hardness of recognising squarefree integers. That hardness enters only through the finitely many forced arguments of a non-squarefree polynomial.

## Theorem 4 (unconditional range)

For deg f ≤ 3, Granville's asymptotic is a theorem: classical for degree ≤ 2, Erdős for existence in degree 3, Hooley for the cubic asymptotic. So Theorems 2 and 3 hold unconditionally for degree ≤ 3. In Theorem 3, the candidate step only ever invokes the degree of the squarefree part.

## Observation 5 (decision versus search)

Under ineffective abc the decision problem is in P, but nothing bounds the least n with f(n) squarefree. Granville's asymptotic carries an ineffective error term. So this is a case where the conditional complexity of decision and of search come apart. An effective form of abc would give an effective error term, and with it a bound on the least witness, which we have not computed.

## Sketch 6 (several variables)

Poonen (2003) proved, assuming abc, that the squarefree values of a squarefree f ∈ Z[x_1, …, x_k] have the density given by the local product. As in Theorem 1, a prime p > total degree contributes a full local obstruction only when p² divides the content. Small primes are checked by testing whether f vanishes identically as a function on (Z/p²)^k, which is polynomial in the dense input size. We have not written out the details of this last step.

## How this sits next to the abc map

- The abc decision-barrier package locates conditional decidability by arithmetic level. This example shows that the class reached can be NP ∩ coNP without effectivity, as long as the abc input is a density statement.
- The lacunarity law of DividingLinesOfComplexityUnderABC lists the routes by which abc lowers complexity. This is a third route besides height bounds and lacunarity: **existence by density**. It yields coNP, which height bounds never do.

## Open questions

1. Does effective abc give a polynomial bound on the least n with f(n) squarefree, putting the search problem in polynomial time?
2. Is there an unconditional decision procedure for SQFV in degree 4, even without complexity bounds?
3. Which other abc density theorems (powerful values, values with large radical, k-free values of multivariable polynomials) give decision procedures under ineffective abc, and in which classes?

## Credits

Squarefree values under abc: A. Granville; several variables: B. Poonen. Unconditional cases: P. Erdős and C. Hooley (cubics), with earlier classical work on quadratics. Pratt certificates: V. Pratt. Factorisation of polynomials over Q: A. K. Lenstra, H. W. Lenstra, L. Lovász. The abc conjecture: D. Masser and J. Oesterlé. Companion packages in this repository: EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, DividingLinesOfComplexityUnderABC, ABCLogicalStrengthAndDecisionBarrier.
