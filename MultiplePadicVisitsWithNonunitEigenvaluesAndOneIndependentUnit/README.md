# Multiple p-adic visits with nonunit eigenvalues and one independent unit

**Status.** Conditional written proof using [OpenAI family 383, effective truncated Vojta, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). No p-adic Schanuel input. This is the finite multiple-visit part of the nonunit question in *PadicMultipleReachabilityMeetsFourExponentials*, including p=2. No complexity bound is asserted.

## 1. Theorem

Fix a nonempty finite set of primes. At each p choose a nontorsion algebraic w_p in 1+pℤ_p for odd p, in 1+4ℤ₂ for p=2. The unit variable can also be omitted. Take r nonnegative integer variables n=(n₁,…,n_r) subject to a Presburger constraint. At each prime impose an arbitrary semialgebraic condition, with specified algebraic parameters in ℚ_p, on the tuple

    (p^{n_j}, w_p^{n_j})_{1≤j≤r}.

Under Theorem A the set of integer solutions is decidably empty, finite nonempty, or infinite. If finite it can be listed, and if infinite it contains an effectively findable ray a+ℕb with b≠0.

Consequently, for matrices diagonalizable over ℚ_p with algebraic entries, arbitrary eigenvalue valuations and unit parts of joint multiplicative rank ≤1 modulo torsion at each prime, ordered multiple reachability with any prescribed finite number of visits is decidable. One may use a **common unknown starting point** for all the visits at a prime. Indeed split zero times separately and split the remaining times into progressions killing torsion and putting the unit parts in the stated domains. Compute a multiplicative basis of the group of resulting unit parts. Diagonalization now expresses every matrix entry by Laurent monomials and sums in the displayed tuple. Quantify the source point inside the local semialgebraic condition. Multiple primes share the integer times, with independent local points.

The infinite alternative here concerns infinitely many time tuples, permitting different starting points. It does not assert infinitely many visits from any one starting point.

## 2. A uniform cancellation bound

For a Laurent polynomial f over a number field K with chosen place above p, and a fixed finite group of generators for a subgroup of a torus over K, we need the following estimate. Write h(z) for the sum of the ordinary logarithmic heights of the coordinates. There is a computable constant D **independent of ε** such that for any positive rational ε one can compute C_ε and a proper closed exceptional subset outside of which

    f(z) ≠ 0,    v_p(f(z)) ≤ ε h(z) + D Σ_i |v_p(z_i)| + C_ε.

Assume f is not identically zero. Normalize v_p(p)=1. The bound is for z in the given finitely generated group. It is useful that the coefficient D can be fixed before choosing the height tolerance.

Take a smooth projective resolution X of the compactification (ℙ¹)^d with reduced normal-crossing boundary D₀ consisting of the full inverse image of the toric boundary and the zero divisor of f. Take it to be an isomorphism over the complement. The form s=⋀ dlog z_i defines a nonzero section of L=K_X+D₀. The logarithmic derivatives have at most logarithmic poles, and over the open torus the form is regular, so as a section of L it vanishes on every component of D₀ there.

Choose a sufficiently positive bundle H and generators of H and H+L, including among the latter the products of s with all the former. Present h_L as the difference of the two projective heights. Away from s=0 it is the sum of nonnegative normalized logarithms of local ratios of maximum norms: the maximum of all H+L generators divided by that of just the products. Enlarge the excluded places to contain all archimedean places, places above p, nonunit places of the coordinate generators and bad-model primes. Outside this list the reduction is in the torus, and at each contact with D₀ the numerator remains primitive while all products with s vanish in reduction. This pays the entire truncated count. These exclusions can be found by spreading out the finite equations, generation data and ideal containments, clearing denominators.

Let δ be the base-p logarithm of this norm ratio at the selected place, without the global normalization. By Theorem A for degree one, an ample height h_A and tolerance η>0, off a computable proper closed set,

    δ ≤ c_K (η h_A + C_η′)

with c_K a computable positive upper bound for the fixed normalization factor. On a dense chart the inverse resolution map is given by rational functions and h_A ≤ c(h(z)+1) effectively by the elementary height inequalities. The chart complement and the images of proper exceptional sets can be excluded.

Here is the local comparison, independently of η. Homogenize f after multiplication by a monomial into a multihomogeneous section F, using degrees at least the powers in the clearing monomial. On locally normalized projective coordinates its valuation is at least v_p(f(z)): in one variable the extra contribution is a v_p(z)+b max(0,−v_p(z)) with 0≤a≤b. Let R be the product of both homogeneous coordinates in every factor. Its valuation with these normalizations is Σ_i |v_p(z_i)|. The zero locus of the pullback of F is contained in the union of the zero loci of s and R. Locally, some power of sR is divisible by F by the radical ideal criterion. On the compact local points of X take a finite cover by compact pieces in trivializations. The regular quotients are bounded and the two generating systems have maxima bounded above and away from zero there. Consequently

    v_p(f(z)) ≤ M (δ + Σ_i |v_p(z_i)|) + B

for some positive integers M,B. These constants can also be found by searching pairs and testing the displayed comparison over the local field on the open locus where the quantities are defined. After exponentiating the integer powers of norm ratios it is a semialgebraic statement. Choose D=M, then choose η to make M c_K c η≤ε. This proves the estimate.

We also use the following consequence of Theorem A, proved in §2 of the companion note *Arbitrary logarithmic rank for p-adic multiple reachability*. Inverse images of closed algebraic subsets under algebraic-number group maps from ℤ^a to a torus are effective finite unions of lattice cosets. Its proof divides out connected stabilizers and applies the prescribed-negative-constant form of Theorem A on a log-general-type resolution, descending in dimension. In particular if the map has dense image, the inverse image of a proper closed set is a finite union of cosets of rank <a. Indeed a full-rank sublattice maps densely too, by surjectivity of power maps on the torus.

## 3. Preparing an induction on the number of integer variables

With no variables the assertion is ordinary semialgebraic decision. At an induction step use Macintyre elimination to get Boolean combinations of polynomial zero tests and nonzero h-th-power tests. Clear negative powers by retaining Laurent monomials or using quantified inverses. After substitution the tested expressions at p are sums of terms

    c · p^{a·n} w_p^{b·n},           a,b integral vectors.

Partition the Presburger domain by the weak orders of the finitely many linear forms a·n in each sum, doing this at all primes together. Decompose the parts into simple linear sets n=n₀+Vt with t∈ℕ^l and the columns of V linearly independent. Ordinary effective Presburger semilinearity suffices: for dependent nonzero nonnegative generators choose an integer dependence with both signs, and in each representation subtract its positive side and add its negative side repeatedly until some coefficient on the positive side falls below its prescribed multiplicity. This termination follows by watching any coefficient on the positive side. Split over the finitely many bounded choices and recurse on the remaining generators.

If l<r invoke the induction hypothesis after substitution, since all new expressions retain the displayed form. Otherwise split each t-coordinate into residues modulo a common multiple of all power-test exponents h, renaming the new free variables t again. We now work on ℕ^r. Each sum has its slope vectors a totally ordered **coordinatewise**, since an ordered affine inequality valid throughout an orthant cannot have a negative coefficient in its difference. Every a is divisible coordinatewise by each h. Constants coming from translations have been absorbed into c. Combine like terms (a,b) and delete zero coefficients. Identically zero sums are evaluated directly. For each remaining sum F write a₀ for its smallest slope.

## 4. Separating a group of large variables

For every nonempty subset J of indices put I equal to its complement. Define the leading expression

    F_J(t) = Σ_{a|J = a₀|J} c · p^{(a−a₀)·t} w_p^{b·t}.

This is a nonzero Laurent polynomial in the independent coordinates p^{t_i} for i∈I and w_p^{t_j} for all j, omitting unit coordinates if unused. Indeed among retained terms the removed exponents are common, so no new formal cancellations arise. The group map from ℤ^r to these coordinates is Zariski dense. A character trivial on its image would give p^a w_p^b=1 separately in each variable, forcing a=0 by valuation and b=0 by nontorsion. The zero-dimensional target simply gives a nonzero constant.

Apply §2 to these finitely many polynomials. Put T=max_j t_j. Heights are ≤c₁T and the sum of absolute valuations is Σ_{i∈I}t_i, independently at each prime. Thus for any θ>0 we can exclude effectively many lower-rank lattice cosets and obtain simultaneously

    F_J(t)≠0,    v_p(F_J(t)) ≤ θT + D Σ_{i∈I}t_i + C_θ

with a common D independent of θ. We are free to choose D before computing the exceptional cosets.

Choose 0<λ<1 with Drλ<1/4. For any T>0 sort the coordinates in decreasing order. Stop at the first adjacent drop where the next coordinate is <λ times its predecessor, or take all coordinates if there is no drop. Let J be the initial block through that predecessor, or the whole list. With m=min_{j∈J}t_j we have

    m ≥ λ^{r−1}T,        Σ_{i∈I} t_i ≤ r λ m.

Now choose θ<λ^{r−1}/4 and compute the excluded cosets. Outside them v_p(F_J)≤m/2+C_θ. Every term omitted from F_J in p^{−a₀·t}F(t) has valuation at least m plus a fixed lower bound for the coefficient valuations, because its nonnegative slope difference is positive at some j∈J. For effectively large T the ratio of the omitted sum to F_J therefore has valuation greater than 2v_p(h) for all the tests. The factor p^{a₀·t} is an h-th power. Hensel's lemma now says every such F is nonzero and has the same power-test answers as F_J.

## 5. Projection and the converse

For each nonempty J form a smaller problem in the variables t_i with i∈I. At each prime replace w_p^{t_j} for j∈J by independent local variables in the ball 1+p^{v_p(w_p−1)}ℤ_p, using the **same** variable throughout all expressions for the same index at that prime. If there is no unit variable, omit this step. Require every retained F_J to be nonzero and impose the original Boolean tests on these leading expressions. Existentially quantify the new ball variables. The result is semialgebraic in the remaining powers by elimination. The induction hypothesis applies.

No inequalities specifying the size of the dropped variables need be added. In fact any successful smaller instance yields an infinite ray of solutions of the original problem. Fix its small coordinates and local ball witnesses. All leading tests and nonvanishings persist on a product of sufficiently small open neighbourhoods. The valuations of the retained expressions can be held constant there. For each p the powers w_p^t with t∈ℤ_p parametrize the indicated ball homeomorphically, by the p-adic exponential and logarithm, including at 2. CRT supplies simultaneous residue classes for the large integer coordinates. As all of them grow in those classes, every omitted term tends to zero after normalization. Thus all integer choices sufficiently far out in a product of these classes work. An explicit progression can be found by enumerating integers for the fixed small coordinates and candidate residue balls with valuation bounds, verifying these local statements by semialgebraic decision and using the explicit omitted-term bounds. Alternatively first enumerate a successful small tuple once existence is known. This direction needs no exceptional-set restriction.

If all projections fail, §4 shows that every actual solution lies in a computable finite box or one of the excluded lower-rank cosets. Intersect those cosets with the orthant and use the simple linear decompositions of §3. Their numbers of independent generators are strictly smaller than r. Invoke induction on each, and check the finite box directly. Finite answers can be united with duplicates removed. Every ray found projects to a nonconstant ray because the preceding simple linear maps were injective. These steps terminate and prove the theorem.
