# Fixed-base exponential systems with one coefficient variable in arbitrary dimension

**Status.** Conditional written proof assuming [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). This treats a part of the one-coefficient problem in *FixedBaseExponentialEquationsAndPellToriDecidability*. It uses [effective Mordell–Lang for finite maps](../EffectiveMordellLangForRationalLiftsThroughFiniteMaps/).

## 1. Result

Let n range over ℤ^r, let t=L(n) be an integral affine form, and let x(n) consist of products of fixed algebraic bases to integral affine powers of n. Consider a finite conjunction

    F_j(t,x(n)) = 0

with F_j polynomial in t and Laurent polynomial in x, over the algebraic numbers. The same t may occur in the exponents through L(n).

**Monic unit case.** Suppose the bases are algebraic units and one equation is monic of positive degree in t after multiplication by a Laurent unit. We can decide existence and infinitude and compute all solutions. The output consists of finitely many families parametrized injectively by free integer tuples. Each family is an affine map plus a fixed integer vector times a rational-valued sum of algebraic exponentials of linear forms. Congruence and affine equality constraints on n can be imposed in advance.

**General reduction.** Without either the unit or monic assumption, existence reduces to finitely many tests whether a quotient U(s)/V(s) of two exponential sums with constant coefficients takes an integer value for some free integer tuple s with V(s)≠0. No occurrence of s as a polynomial coefficient is needed in the quotient. This last integrality problem remains a qualification on the general case.

For example the first part applies to polynomial conditions on Pell coordinates with an index appearing as a monic polynomial variable, even if that index also selects some of the coordinates. Signed integer exponents are important here. No claim is made for unrestricted inequalities on the indices.

## 2. A parametrization consequence for finite maps

Suppose T is a torus over ℚ, z(s) an affine group expression in rational points, and Y closed in the product of the affine line and T with Y→T finite. From the proof of [the finite-map theorem, §§4–5](../EffectiveMordellLangForRationalLiftsThroughFiniteMaps/) we can compute all pairs

    (s,t) with t rational and (t,z(s)) in Y

as finitely many lattice cosets for s, each carrying finitely many explicit exponential sums for t in coset coordinates.

Indeed that proof descends to closed subvarieties and takes finite normalizations until the surviving components are finite étale over translates of connected subgroups. On parameter cosets the pullbacks along translated multiplication maps have k-rational sheets, here k=ℚ. Each sheet is algebraic and isomorphic to the subgroup by projection. Compose it with all maps back to Y. The affine coordinate t is regular on the subgroup, hence Laurent after splitting. Evaluating it gives the asserted sums. The descent supplies all the rational points, since outside a normalization's isomorphism open it separately treats the entire complementary closed subset. If the original orbit coordinates are algebraic units in a splitting basis, the new bases are units too. Characters on a subtorus extend to the split ambient torus, and the sheet parameters in the proof are integer combinations of the original group increments.

A second version allows the map to be finite only where a regular coefficient a(x) is nonzero, with t satisfying a polynomial equation of positive degree D with leading coefficient a there. Replace t by u=a(x)t and multiply the equation by a^(D−1). This gives a monic equation for u. Take the closure of the transformed locus, still finite by that equation. On the open we obtain t as a quotient of exponential sums, subject to a(z(s))≠0. This argument also handles any additional closed polynomial equations by transforming and taking closure of their common locus on the open.

## 3. Preparing the equations

Affine equality and congruence constraints first reduce by integer linear algebra to free integer parameters. If L is constant, use the [effective torus lemma](../PadicMultipleReachabilityAtArbitraryLogRank/) directly after substitution. The case t=0 can likewise be treated separately.

Over a common number field K take restriction of scalars of the multiplicative coordinates to obtain a torus T over ℚ and a rational group expression

    z(n)=z₀ ψ(n)

in it, with ψ a homomorphism. Expand the equations in a rational basis of K containing 1. The result is a closed subset of the product of the affine time line and T. In the monic case the coordinate of 1 retains a monic equation. In general first handle the torus points where every coefficient of every equation is zero by the torus lemma. All indices at these points work.

For nonzero t restrict to the torus A=G_m × T. Work successively on geometric irreducible closed components Y. Components not defined over ℚ need only be considered via the intersection of all their conjugates, of lower dimension, since the points tested are rational. In every recursive call retain the original equations. All closed subsets descended into are contained in their common zero locus.

## 4. Either the polynomial variable is small or it can be changed freely

Let B be the connected translation stabilizer of Y and π:A→A/B the quotient. After splitting tori these objects are effective by elimination and character lattice computations. The image Y′ is closed with finite stabilizer, and Y is its full inverse image. Consider

    λ(n) = π(1,ψ(n)).

Compute the integer kernel of λ by multiplicative relations. Write ℓ for the linear part of L.

**Case I.** Suppose ℓ vanishes on this kernel. Then away from a computable proper closed subset of Y the absolute value |t| at any solution is bounded effectively.

In fact on Y′ one has, off a computable proper closed subset,

    H(π(t,z(n))) ≤ C(1+log |t|),

where H is the sum of the heights of split quotient coordinates. For a point Y′ this is immediate. Otherwise use [Abramovich's theorem](https://www.numdam.org/item/CM_1994__90_1_37_0/) to get a big log canonical bundle M on a resolution with boundary over the toric boundary. Take the big bundle mM−H for m sufficiently large, writing H also for its pullback bundle. With tolerance 1/m and exact tensor heights, Theorem A gives the bound because the only possible good-prime boundary contacts lie above divisors of t. The argument is the height cancellation in [effective escape, §2](../MonadicTheoryOfPadicLinearOrbitWords/). Pull the exceptional set back to Y.

The same estimate holds for H(λ(n)) after removing the fixed coordinates and powers of t. But

    |ℓ(n)| ≤ C′ H(λ(n)).

Indeed ℓ factors through the image of λ and kills its torsion. In the split coordinates choose a common S-unit group containing the generators. Logarithms at S embed its free part as a lattice by the S-unit theorem. The product logarithm norm is bounded by a fixed multiple of H by the product formula. A linear functional on the subgroup extends to its real span, with an effective norm bound by approximating a nonzero determinant in a free basis. This proves the inequality even for image rank zero.

Since t differs from ℓ(n) by a fixed constant, these bounds force |t|≤C″(1+log |t|), giving a computable finite range. For each such t impose L(n)=t and use the torus lemma for Y at that fixed value. Recurse on the lower-dimensional exceptional subset. There is no need to impose its complement when handling the finite range.

**Case II.** Otherwise choose q in the kernel with h=ℓ(q)>0. Complete q to an integer basis of a finite-index sublattice and take finitely many representatives to write each n uniquely in a piece

    n=a+Bs+qj,       s ∈ ℤ^(r−1),   j ∈ ℤ.

Here B denotes the remaining columns. Since (1,ψ(q)) belongs to the translation stabilizer, membership in Y at a fixed value of t is unchanged when j varies. This also holds for its closure in the product of the affine line and T. Using the closure may restore t=0, which only adds valid solutions of the original closed equations. Thus the entire remaining problem on this piece is

    (t,z(a+Bs)) lies in the closure of Y,
    t − L(a+Bs) belongs to hℤ.

Given a solution set j=(t−L(a+Bs))/h. This step removes t from the exponential coordinates while preserving the original linear link exactly.

## 5. Finishing the two cases of the theorem

In the monic unit setting the closure in Case II is finite over T. Apply §2 and use lattice coordinates on each resulting coset. The values of t are rational exponential sums in algebraic units. Choose an integer D clearing the algebraic denominators of all coefficients in one number field. The required congruence is equivalent to

    D t − D L(a+Bs) ≡ 0 modulo Dh

in its ring of integers. Indeed the expression is rational and the intersection of this integral ideal with ℚ is Dhℤ. The unit powers are periodic modulo Dh, including negative indices. Thus the test gives explicit residue classes of the free variables. Substituting for j produces the families in §1. Injectivity follows from the independence of the chosen integer columns and injective parametrizations of the cosets. Infinitude is equivalent to at least one family having positive parameter rank.

For general bases and equations evaluate the original coefficients at z(a+Bs) before moving along q. Their individual vanishing conditions need not be preserved by the stabilizer of Y. If they all vanish there, the original problem already has a solution with j=0, detectable by the torus lemma. A specialized nonzero constant equation precludes membership in the closure of Y there.

Otherwise branch over the choice of a positive degree equation and its specialized degree. Impose the closed conditions of vanishing higher coefficients, restrict to the nonzero leading coefficient and apply the quotient version of §2 to the closure of Y so restricted. Finally split s modulo h so L(a+Bs) has a fixed residue c. The congruence becomes the condition that (t−c)/h be an integer, exactly the quotient test stated in §1. Every resulting point before moving lies in the closure of Y. Stabilizer invariance makes the reconstructed point a solution. All recursive branches outside this step have strictly smaller dimension or were solved directly.
