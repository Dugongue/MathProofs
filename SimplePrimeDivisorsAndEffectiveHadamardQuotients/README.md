# Simple prime divisors of recurrence values and effective Hadamard quotients

**Status.** Conditional written proof using [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). We take the stated theorem as a hypothesis. This gives a geometric argument for the finite case in *DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace*, including tied slopes at every place. For comparison, [the December 2026 sparse Hadamard quotient preprint](https://hexagonmath.org/pdf/2612.01119v1) uses a dominant denominator root in its effective sparse theorem.

## 1. A radical inequality on a torus

Work over a number field K. A finite prime v has weight log N(v)/[K:ℚ] and additive valuation ord_v with value 1 on a uniformizer. Write rad for the sum of weights with each prime counted once. Fix a finite set S containing the archimedean places.

Let P₁,…,P_s be nonunit Laurent polynomials on a split torus T with pairwise disjoint sets of irreducible factors, each geometrically squarefree. Write h_i(z) for the projective height of the list of **all monomials occurring** in P_i at z, without coefficients. Write H(z) for the sum of coordinate heights. Enlarge S so that every nonzero coefficient is a unit outside S. Given rational η>0 we can compute a proper closed subset of T and an integer C such that outside the subset

    Σ h_i(z) ≤ rad{v outside S with z a unit tuple and some P_i(z) ≡ 0 mod v}
               + C · rad{v outside S with z not a unit tuple}
               + η H(z) + C

for z in T(K). A fixed enlargement of S affects the bound only by a computable constant. The exceptional set includes all the zeros.

### Proof

Take a smooth projective resolution X of the graph of the monomial maps over the product of projective lines. Resolve also the boundary and the zeros of all P_i. Let D₀ be the reduced inverse image of the toric boundary, D₁ the union of D₀ with the strict transforms of the zero hypersurfaces. Arrange geometric normal crossings. The pulled-back wedge of the logarithmic coordinate differentials gives sections s_j of K_X+D_j for j=0,1. In local coordinates logarithmic differentials of monomials times units have at most logarithmic poles. Let B_i be the zero divisor of the linear combination with coefficients of P_i in its projective monomial map.

We claim that for a computable integer M≥1

    Σ B_i ≤ div(s₁) + M div(s₀).

Over the torus each strict component contributes once on both sides. Any exceptional prime over the interior has positive order in div(s₀), since its image has codimension at least two and the ordinary top differential vanishes there.

For a prime E over the boundary the vector of coordinate orders is nonzero. Make a unimodular change of characters to y₁,…,y_d with only y₁ of positive order and all other orders zero. If s₀ does not vanish at the generic point of E, its residue, up to sign, is

    ord_E(y₁) dlog ȳ₂ ∧ … ∧ dlog ȳ_d.

Hence the last d−1 residues are algebraically independent over K. Divide P_i by a monomial of minimal order from its support. Terms of minimal order give a nonzero Laurent polynomial in those residues, because their y₁ exponents coincide and the other exponent vectors are distinct. Therefore E does not occur in B_i. This proves the claim, and M can be found by checking effectivity of the difference.

For an effective divisor with section s use a nonnegative height, presenting its bundle by a sufficiently positive twist and subtracting the height of the twist. Include the products of s by the generators of the twist in the generating list upstairs. The local maximum norm ratios are then at least one. Use such heights h₀ for K_X+D₀ and h_E for the effective difference on the right of the claim. Present K_X+D₁ with height

    h₁ = Σ h_i + h_E − M h₀

exactly, via full tensor lists and the isomorphism of line bundles. These presentations are allowed by Theorem A. Outside the zero loci we have Σ h_i ≤ h₁+M h₀.

Use Theorem A for each D_j with degree bound one and the big pullback of the product hyperplane bundle of height H. Take tolerance η/(M+1). Away from finitely many effectively excluded primes, reduction into D₀ requires a nonunit coordinate. Reduction into D₁ requires this or a zero of some P_i modulo the prime. Indeed, the map to the product of projective lines is proper and the indicated containments of supports spread out after clearing denominators. The finitely many exclusions cost at most the sum of their weights in each truncated count. Off the images of the two exceptional sets and the complement of the isomorphism open we obtain the stated inequality. The computation uses characteristic-zero resolution, arithmetic of divisors and globally generated twists. Equivalently one may search for projective charts and presentations with these properties and verify them by algebraic elimination.

## 2. Independent simple prime divisors

Take multiplicatively independent nonzero algebraic w₁,…,w_r in K. Set z(t)=(t,w₁^t,…,w_r^t) for positive integers t. Enlarge S to include all nonunit places of the w_j. Suppose P_i are polynomials in t with Laurent monomials in the other coordinates. Define

    c_i = h([w^a] over the distinct exponential exponent vectors a of P_i).

This is positive exactly when there are at least two such vectors, by independence and the height-zero criterion. For each i **the total weight of primes outside S at which P_i(z(t)) has order exactly one and all the other P_j have order zero** is

    c_i t + o_eff(t).

One may also exclude primes dividing t. The error means that given any positive rational tolerance a threshold for that absolute error divided by t is computable.

Indeed, [effective escape, §2](../MonadicTheoryOfPadicLinearOrbitWords/) uses Theorem A alone to bound the exceptional times of §1. We have h_i(z(t))=c_i t+O(log t) effectively by removing the powers of t in each coordinate of the projective list. Also H(z(t))=O(t) and the nonunit radical is at most log t. Thus the union radical in §1 is at least Σ c_i t−o_eff(t).

By the product formula the weighted total of the orders of P_i outside S is at most h_i(z(t))+O(log t). At each place in S use the triangle inequality and the largest monomial norm. At every omitted finite place all monomials are integral, so the omitted log maxima are nonpositive. Their total absolute contribution is at most the largest t-degree times log t.

Consequently the weighted total in excess of the union radical is o_eff(t). A prime contributing total order k≥2 costs k−1 in excess and thus accounts for at most twice that excess in the total. Primes omitted for dividing t cost their full order in excess. The remaining primes are simple and exclusive. The individual upper bounds now give the individual asymptotics by subtraction.

## 3. Computing integrality of a quotient

Let F(n),G(n) be algebraic linear recurrence sequences over a number field, S₀ a prescribed finite set of places containing the archimedean ones. Seek the indices with G(n)≠0 and F(n)/G(n) integral outside S₀.

Split off the finite prefix from zero roots. Take progressions killing the torsion in the group generated by all nonzero roots, choose a basis of the resulting free group, and work with a common number field K containing all data and places above S₀. These are effective operations by the usual algebraic multiplicative relation algorithms. On a progression n=b+Lt, the two sequences are polynomials in t and Laurent polynomials in w^t, the powers of the basis elements. Identically zero cases are immediate, and all other zeros can be bounded by effective escape. Cancel common factors in K[t,x₁^±,…,x_r^±]. Discarded denominator zeros still have to be excluded.

If a factor of the reduced denominator uses at least two exponential exponent vectors, only finitely many indices work and **all are computable**. Apply §2 to the distinct nonunit irreducible factors of the reduced numerator and denominator, excluding also the nonunit places of all constants and S₀. Characteristic zero ensures geometric squarefreeness of each irreducible and preservation of coprimality after field extension. The selected factor has a positive computably bounded slope. Eventually there is a prime where that factor alone vanishes, forcing negative valuation of the quotient.

If the reduced denominator is a Laurent monomial times a constant, the quotient is a recurrence Σ Q_j(t) β_j^t with distinct β_j in the free group. Only finitely many primes outside S₀ require testing. A prime at which the minimum base valuation is negative rules out the entire effective tail. In fact the corresponding terms, divided by one of their exponential bases to the power t, give a nonzero polynomial-exponential with unit bases. The unit ratios generate a free group of units at that place. By [effective local separation, §3](../MonadicTheoryOfPadicLinearOrbitWords/), its valuation is o_eff(t) from above, while every other scaled term has linearly growing valuation. The proof there works for any finite extension of a p-adic field, including residue characteristic two, by the same local norm comparison on projective charts. Thus the quotient has eventually negative valuation.

At all remaining test primes every base is integral. Multiplying by a fixed denominator makes the coefficients integral and the test is then a congruence modulo a fixed prime power. In that finite ring both t and the powers of the bases are effectively ultimately periodic. Intersect the tests and restore the exceptional prefix.

In particular **a simple denominator gives an exactly computable ultimately periodic integrality set**, for an arbitrary numerator and without a distinguished dominant root. Its expression is independent of t as a polynomial variable, so cancellation cannot introduce a nonconstant polynomial denominator. For general denominators the only unresolved case in this reduction is a nonconstant ordinary polynomial in t times a Laurent unit. It includes divisibility of 2^t−2 by t.
