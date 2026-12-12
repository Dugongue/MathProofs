# Decidable monadic second-order theory of p-adic linear orbit words

**Status.** Conditional written proof. The two inputs are [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex) and [full p-adic Schanuel, family 382](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex). This concerns the full word, including its finite prefix. There is no assumption of diagonalizability or unit spectrum.

## 1. Theorem

Fix finitely many odd primes p. At each take a finite list of linear recurrence sequences with coefficients and starting values in the algebraic numbers inside ℚ_p, given effectively. At time n record any finite list of semialgebraic tests on their current values over these same parameters. Combine the local outputs into one letter. This includes semialgebraic observations of powers of arbitrary rational matrices from fixed algebraic starting points.

Under the two inputs, the resulting word has decidable monadic second-order theory over (ℕ,<) with its letter predicates. Equivalently one can decide acceptance by a given ω-automaton. One can also decide ultimate periodicity and produce a preperiod and period when they exist.

We use [Semenov's criterion, quoted in Almagor–Karimov–Kelmendi–Ouaknine–Worrell, Theorem 2.5](https://shaull.github.io/pub/AKKOW21.pdf). The key here is an effective tail on which each position has a computable periodic repetition along an entire residue class. Merely knowing the density of each pattern would not control the finitely occurring factors.

## 2. Effective escape from algebraic exceptional sets

Let w₁,…,w_r be multiplicatively independent algebraic numbers. Under Theorem A, for every proper closed algebraic subset Y of a split torus of dimension r+1, all t≥1 with

    z(t)=(t,w₁^t,…,w_r^t) ∈ Y

are effectively bounded. The polynomial coordinate t handles repeated characteristic roots.

Work over a number field containing the data. Decompose Y into geometric irreducible components and argue by dimension. A point is immediate from its first coordinate. For a positive-dimensional component take the quotient by its connected translation stabilizer, a subtorus. This is effective by algebraic elimination for the stabilizer and a monomial coordinate change from its character lattice, which can be found by search. The component is the full inverse image of its quotient Y′, whose stabilizer is finite. The quotient has positive ambient dimension because the component is proper.

Each quotient coordinate of z(t) has form t^a β^t. If none has a nontorsion exponential factor, independence shows that every quotient character uses only t. The quotient then has dimension one and Y′ is finite, giving an immediate bound. Otherwise some coordinate has height at least t h(β)−|a| log t with h(β)>0. A positive rational lower bound for this height coefficient is computable.

Take a smooth projective resolution X of the closure of Y′ in a product of projective lines, with reduced normal-crossing inverse image D of the toric boundary. Do not add exceptional divisors over the interior to D. The bundle L=K_X+D is big by [Abramovich's theorem](https://www.numdam.org/item/CM_1994__90_1_37_0/). Use the proper birational map on its isomorphism open. The zero-dimensional quotient component, if encountered, can instead be handled by comparing the preceding linear height lower bound with the known point heights.

Let H be the pullback of the product hyperplane bundle with its usual height, the sum of coordinate heights. Compute a positive integer k such that A=kL−H is big. One can search for a nonzero section of kL−H−H₀ for a fixed very ample H₀, since L is big. Present h_L as a difference of heights of generating systems and present h_A **exactly** as k h_L−h_H, using tensor products of all the generating sections. The Segre height is additive. Apply Theorem A with ε=1/k to obtain off a computable proper closed set

    h_H ≤ k (d(K) + N_S^(1)(D) + C).

Here d(K) is the normalized log discriminant. Enlarge S for the fixed bad models and nonunit places of the w_i. Outside S, reduction of the projected point can meet the boundary only above a prime dividing t. Thus the normalized truncated count is at most log t. The displayed inequality contradicts the linear height lower bound beyond a computable threshold. The remaining exceptional sets, including the complement of the isomorphism open, pull back to computable proper closed subsets of the original component, so induction finishes. Model exclusions are effective by clearing denominators in the morphisms and boundary containments. The resolution and line bundle computations use standard characteristic-zero algorithms, or can be obtained by search with checks of smoothness, normal crossings and the birational charts.

## 3. Effective separation of p-adic slopes

Suppose each w_i is a p-unit at the chosen place. For every nonzero Laurent polynomial f and every rational η>0, beyond a computable threshold

    f(z(t)) ≠ 0,       v_p(f(z(t))) ≤ ηt.

Here v_p(p)=1. We give the details on the extra coordinate t to separate this step from a bound valid only for a finitely generated multiplicative group.

Resolve the torus compactification with boundary D the reduced inverse image of the toric boundary and the zeros of f. The pullback s of the wedge of the logarithmic coordinate differentials is a nonzero section of K_X+D, vanishing on every component of D over the open torus. Present that bundle as the difference of H′+K_X+D and H′, both globally generated, including in the first list the products by s of the second list. Then its height is a sum of nonnegative local terms given by logarithms of ratios of maximum norms of the two lists, the denominator using just the products. Outside finitely many fixed excluded places, every truncated contact over the torus contributes at least its own weight to the height. The only contacts possibly unpaid are above primes dividing t, contributing at most log t.

At the chosen place let δ be the corresponding unnormalized base-p logarithm of the ratio. Theorem A with arbitrary tolerance ε and an ample height therefore gives

    δ ≤ c ( ε h_A + C_ε + log t )

off a computable proper closed set, for fixed computable c. On a dense inverse chart h_A=O(t+log t) effectively by substitution in rational functions. By §2 all proper exceptional sets are effectively avoided.

For the local comparison, homogenize f after clearing negative powers into a multihomogeneous F on the product of projective lines. Choose each degree at least the corresponding clearing exponent. On normalized local coordinates the valuation of F is at least that of f. The product R of the pairs of homogeneous coordinates has normalized valuation Σ |v_p(z_i)|=v_p(t). Every zero of the pullback of F lies where sR vanishes. In local trivializations a sufficiently high power of sR is divisible by F. By compactness, bounding these regular quotients on finitely many compact pieces gives v_p(f)≤M(δ+v_p(t))+B for fixed positive integers M,B. They can be found by searching and checking this valuation inequality over the local field by semialgebraic elimination. The comparison is independent of ε. Since v_p(t)=O(log t), choosing ε small proves the claim. All local comparisons occur away from the zero divisors, covered by §2.

## 4. A tail described by open conditions

Use semialgebraic elimination so all letter tests are Boolean combinations of polynomial zero tests and nonzero h-th-power tests. Every tested polynomial in recurrence values is itself a recurrence. After a finite prefix its form over a finite splitting extension is Σ_i P_i(n) λ_i^n with λ_i nonzero, and P_i polynomials.

On progressions n=b+Lt clear all valuation denominators, kill multiplicative torsion and take L sufficiently divisible that each slope power of p is an h-th power for each relevant h. Increase L so normalized units belong to 1+p𝒪 in the splitting field. One obtains

    Σ_s p^{st} f_s(t,w₁^t,…,w_r^t),

where s are integer multiples of all the h, the w_i form a basis modulo torsion of the resulting group of units and the f_s are algebraic Laurent polynomials, with nonnegative powers of t. The basis can be taken inside 1+p𝒪 by working with the torsion-free group after the common power. Each slope block takes values in ℚ_p on integers, by local Galois invariance of the collection of roots of that valuation. Distinct monomials in the w_i give distinct exponential bases. Drop identically zero f_s. If all vanish the test is constant.

By §3 the leading block is eventually nonzero with valuation at most t/2. Each later block has valuation bounded below by a fixed coefficient bound since t is integral. Thus after removal of the first slope the omitted terms divided by the first block have valuation greater than 2v_p(h) beyond a computable threshold. Hensel's lemma preserves the power predicates. The leading block extends to a restricted analytic function of t∈ℤ_p by writing w_i^t=exp(t log w_i). It takes values in ℚ_p by density and is nonzero as a function by §3. Its zero set is finite by Strassmann.

The local output on the tail is therefore the restriction of a locally constant function on ℤ_p minus finitely many zeros, namely the leading tests evaluated where all nontrivial leading blocks are nonzero. The functions and domains are definable effectively in [Mariaule's exponential structure, §4 and Theorem 4.3](https://arxiv.org/abs/1408.0900). In the nonsplit case use the decomposition functions for a finite extension containing the roots. Section 4 provides the tower of such extensions and the coordinate expressions for exp(px) on their integer rings. An element w in 1+p𝒪 determines its exponent parameter uniquely by exp(pz)=w with z integral. Algebraic constants in these coordinates are specified by isolating balls. The full p-adic Schanuel input supplies Mariaule's hypothesis. Shrinking principal-unit neighbourhoods further by taking powers is harmless.

## 5. Deciding factors and the whole monadic theory

Use one common period L and tail threshold. To test a finite word at some tail position, split its start into residue classes b modulo L. Each offset then uses one prescribed branch and a fixed integer translate of t. The required leading tests and nonvanishings define an open condition in ℤ_p at each prime. Test their simultaneous local feasibility by Mariaule, trying the finitely many local output choices if needed. Open sets containing local witnesses contain residue classes. CRT yields arbitrarily large common integer times, hence actual occurrences. Conversely all tail occurrences satisfy these tests.

If a factor occurs in the tail, search for one occurrence. By continuity, at this integer parameter the same local tests hold on a full residue class at each prime. Such a modulus can be found by enumeration and first-order verification on the ball. Hence the factor repeats on an entire arithmetic progression in the tail with computable step. If no tail occurrence exists, all occurrence starts are in the known finite prefix. Membership at any finite index is computable by ordinary semialgebraic decision. This is effective almost periodicity in Semenov's sense and yields the asserted monadic decision, including prefix-sensitive properties.

For ultimate periodicity take the letter predicates to record all local outputs separately, as in the theorem. At each prime and each branch ask whether there is a nonzero c∈ℤ_p such that any two arguments in the open domain congruent modulo cℤ_p have the same output. This is a first-order sentence. If yes throughout, find the moduli by search. Multiplying L by a common multiple of the resulting prime powers gives a period on the known tail. Conversely suppose a period h works eventually. In a fixed branch, integer parameters sufficiently far out and congruent modulo h then agree. For two local points in the domain congruent modulo p^{v_p(h)}, choose large integers in their respective constant-output neighbourhoods congruent to each other modulo h, by CRT on the coprime part of h. Their local outputs agree, proving the required local property. Thus the test is exact.
