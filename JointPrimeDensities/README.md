# Exact prime densities from a quadratic cutoff

**Status.** Written argument. The cutoff is conditional on the extended Riemann hypothesis (ERH) for Dedekind zeta functions. No verification of ERH or priority claim is intended.

Fix finitely many integral polynomial systems in parameters a and unknowns y, allowing separate unknowns for each system. At each prime p record the string of yes/no answers to existence of solutions over the prime field. Put k equal to one plus the total binary length of a.

1. Every string has a natural density among primes. Its denominator divides a constant depending only on the systems. A string of density zero occurs only finitely often.
2. Under ERH, answers at primes up to **Ck²** determine the entire joint distribution exactly by a weighted sum and rounding. The procedure tolerates arbitrary corruption of a sufficiently small fixed fraction of the answers. It runs in deterministic polynomial time in k for each fixed collection.
3. In particular, given two inputs to a fixed partial matrix pattern, we can tell from these small primes whether the two sets of primes admitting rank-at-most-r completion differ infinitely often, and compute the density of disagreements.

The cutoff concerns densities. For instance ax=1 fails just at p=a when a is prime, potentially far beyond the cutoff. We give existence constants per family, with no practical numerical sieve bound or uniform complexity assertion for variable systems.

The [ERH theorem claimed in OpenAI family 384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex), dated December 11 and [released December 12, 2026](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md), would supply exactly our analytic input. It gives a separate proposed route to the hypothesis previously used in [the zero-dimensional real-place test](https://github.com/Dugongue/MathProofs/tree/e1a7876/ModPSolvabilityRealPlaceAndFunctionRingNullstellensatz). Here singular and positive-dimensional fibres are allowed. We recover all joint densities without Artin holomorphy or abc.

## 1. Finite sets controlling the fibres

For each fixed system there is a bound M such that for every a there is a finite Galois set T over ℚ of size ≤ M. Outside exceptional primes with sum of log p at most O(k), solvability is equivalent to Frobenius fixing an element of T. Fields associated to orbits of tuples of bounded length have bounded degrees and log absolute discriminants O(k).

To see uniformity, work on parameter space over ℚ, starting at the generic point of each irreducible component. Partition the reduced geometric generic fibre into disjoint nonempty geometrically irreducible locally closed pieces. Remove from each irreducible component its intersections with the others and repeat on the closed remainder of smaller dimension. This is Galois equivariant. An empty fibre gives an empty list.

The pieces are defined over a finite Galois extension of the function field. On a nonempty affine open spread this extension to a finite étale Galois cover and spread the labelled pieces over it. Shrink so they still partition every geometric fibre, are permuted as prescribed, and are geometrically irreducible and nonempty. Failures of coverage, equivariance and disjointness project to constructible sets missing the generic point by Chevalley's theorem. Geometric irreducibility and nonemptiness persist on an open by [generic geometric irreducibility](https://stacks.math.columbia.edu/tag/0553) and constructibility of the image. Shrinking can be made invariant by intersecting finitely many translates. Noetherian induction on the complement gives a finite stratification. All these finite data spread over ℤ after inverting a fixed integer, since constructible failure sets with empty characteristic-zero fibre project to finitely many primes.

Refine the strata into basic locally closed sets. The equations of the stratum containing a persist modulo every p. Its inequations persist except at primes dividing nonzero fixed polynomial values at a, whose combined logarithmic size is O(k). The finite étale cover specialized at a is unramified outside these primes and the fixed exclusions. Its labels descend to T. The fields from orbits of bounded tuples have bounded degree and ramify only in this list. The local different bound d ≤ e−1+e v_p(e) for ramification index e over ℚ_p bounds each discriminant valuation by a constant in bounded degree. Thus log absolute discriminant is O(k). For mixed tuples use the fibre product of covers.

At a good prime any rational point lies in a unique piece, so its label is fixed by Frobenius. Conversely, a fixed label gives a nonempty geometrically irreducible locally closed piece defined over the prime field. Its complexity is uniformly bounded by the finite construction. One may descend equations of the closure and boundary by taking bases of Galois-stable spaces of bounded-degree vanishing polynomials. The [uniform Lang–Weil bound](https://terrytao.wordpress.com/2012/08/31/the-lang-weil-bound/) gives a rational point for all sufficiently large p, with a family-dependent threshold. Dimension zero is immediate. Add the small primes to the exceptional list.

## 2. Joint answers

Take a common M. Write r_i(g) for the number of fixed labels of g on T_i, using a common finite Galois group acting on all sets. On integers 0 through M the polynomial

    P(r) = 1 − ∏_{j=1}^M (1 − r/j)

is exactly the indicator of r>0. The indicator of a string is a product of factors P(r_i) or 1−P(r_i). Each monomial counts fixed elements in a product of ordered tuple sets with repetitions allowed. The constant monomial corresponds to one trivial point. Split products into orbits. This expresses the indicator as a rational linear combination of boundedly many transitive permutation characters with bounded coefficients and common denominator L, for instance (M!) raised to the number of systems.

For each transitive orbit its character at an unramified prime counts degree-one prime ideals above p in the field fixed by a point stabilizer. Its group average is one. Chebotarev gives the natural density δ of the string as its group average in (1/L)ℤ. If this vanishes no group element produces that string. Only exceptional primes can then produce it. This proves the first assertion unconditionally.

## 3. Quadratic cutoff

For each field F used above, let b_F(p) count degree-one prime ideals over p. By [Grenié–Molteni, Theorem 1.1](https://arxiv.org/abs/1312.4465), under ERH, uniformly at bounded degree and X≥3,

    Σ_{p≤X} b_F(p) (1−p/X) log p
       = X/2 + O(√X (1+log |disc F|+log X)).

Divide the first smoothed prime ideal sum by X. Terms of norm p^j with j≥2 contribute O(√X log X) in bounded degree, by summing O(log X) per p≤√X. The degree-one term is the displayed sum.

Let A(p) denote the indicator of one observed string. In the linear combination from §2 the exceptional primes cost only O(k) in the unnormalized sum because all characters are bounded. Hence

    (2/X) Σ_{p≤X} A(p) (1−p/X) log p
       = δ + O((k+log X)/√X + k/X).

For X=Ck² choose a sufficiently large fixed integer C to make the error less than 1/(8L) uniformly for k≥1. Altering ε times the number of prime answers changes the statistic by at most 2ε π(X) log(X)/X = O(ε). Choose ε small enough to cost less than 1/(8L). Compute logarithms to give aggregate rounding error below 1/(8L). Rounding to the nearest multiple of 1/L now gives the exact density. Trial division, brute force over all tuples in each prime field and fixed-accuracy logarithm evaluation all have polynomial cost in k since the numbers of variables and systems are fixed. Disagreements are sums over the relevant strings. For the matrix application impose vanishing of all minors of size r+1.

## 4. The limit of local information

There is one fixed rank-three pattern whose integer answer sets run through every computably enumerable set while every instance admits a completion over every finite commutative ring with identity, every ℤ_p and ℝ.

Start with a universal integer equation U(e,n,y)=0 by DPRM and the four-squares theorem. Replace it by

    U(e,n,y) (x²−2)(x²−17)(x²−34) = 0.

None of the new factors vanishes over ℤ. At every odd prime other than 17 one of 2,17,34 is a square unit by multiplicativity of the quadratic character. At 17 use 2=6² mod 17. Lift by Hensel's lemma. In ℤ₂ use 17≡1 mod 8. This gives solutions over every ℤ_p, hence over ℤ/m by the Chinese remainder theorem and over any finite ring via its prime subring. Over ℝ take x=√2.

Compile to a partial matrix with a prescribed 3-by-3 identity block. A completion with all 4-by-4 minors zero equals the product of its three frame columns and three frame rows by the bordered minors, over any commutative ring. Conversely that product suffices. Use three rows per scalar z, each with z in one coordinate and ones elsewhere, and three columns with −z in one coordinate and ones elsewhere. Dot products prescribed to equal 1 between all unequal coordinate positions enforce these signs and copies by connectivity of the six-cycle. Frame entries pin coordinates. A fresh column (−x,−y,1) takes its first coordinate from the column (−x,1,1) by requiring a fresh row (1,0,s) orthogonal to both. Use (0,1,t) for the second coordinate. Pair this column with (1,1,z) to get x+y=z by a zero dot product. Pair (−y,−w,1) with (x,1,1) to get w=−xy by a dot product of 1, then impose w+z=0. Thus addition, multiplication, constants and two single input pins suffice. Over rings the rank condition here always means vanishing of the indicated minors.

The density test and this universal pattern apply to the same fixed-format problem. The latter has no modular obstructions at all, even on integer no-instances.
