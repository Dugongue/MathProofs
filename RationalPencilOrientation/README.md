# Determinants from the polynomial radical of a cyclic pencil

Over F₃ we give a deterministic polynomial-time many-one reduction to ordinary tensor isomorphism for a recognizable class with small quotient dimensions and two cyclic calibrations. The alternating pencil formed from the two calibrations may be identically singular. Its radical may have unbounded dimension. One version needs small individual minimal-index multiplicities. A second version uses symmetric pairings on the leading coefficient space and needs small primitive spaces only in the odd-degree, odd-length cases. The unrestricted F₃ reduction remains open.

## Intrinsic charts and common transport

Use trilinear tensors T with transport convention T′(g₁x,g₂y,g₃z)=T(x,y,z). In mode i suppose Wᵢ has common dimension d, and its quotient Qᵢ has positive dimension at most a fixed constant times log L, where L is dense input length. Assume T vanishes on W₁×W₂×W₃, and every nonzero quotient direction in mode i induces on Wⱼ×Wₖ a pairing of rank greater than dim Qⱼ+dim Qₖ. As in the preceding cyclic-pairing construction, Wᵢ is precisely the locus where the contraction rank is at most that sum. Verify the hypotheses by scanning a raw basis, testing equality of quotient representatives by the rank of their difference, and checking the vanishing and rank conditions after constructing candidate Wᵢ. The number of quotient vectors considered is polynomial because the dimensions are logarithmic. A possible common dimension d can be selected by the first valid test in increasing order, an invariant selection rule.

A chart is a triple of nonzero quotient vectors giving perfect pairings with matrices M on W₁×W₂, N on W₂×W₃, and P on W₁×W₃. Their cyclic form on W₁ is B=P N⁻¹ Mᵗ. An ordered pair of charts gives B₀,B₁. A single transporter maps that ordered pair to its two corresponding charts and, on W₁, gives a simultaneous congruence

    Aᵗ B′₀ A = B₀,     Aᵗ B′₁ A = B₁.

The two congruences come from the three constituent pairing equations on each chart. The goal is to read det A for that very transporter, including when no skew part is nondegenerate.

## A determinant formula over the rational function field

Put Sᵢ=Bᵢ−Bᵢᵗ and S(t)=S₀+t S₁. This is an alternating form over F₃(t). For l≥0 let K_l consist of all polynomial vectors of degree at most l killed by S(t). Write L_l for their t^l coefficients, with L_−1=0. Multiplication by t gives L_(l−1)⊆L_l. Each L_l is obtained by linear equations on coefficients. Define E_l=L_l/L_(l−1).

At each l choose polynomial vectors v_(l,j) whose leading coefficients are a basis of a complement of L_(l−1) in L_l. Their leading coefficients are jointly independent. Any polynomial combination of these vectors has degree equal to the greatest degree of a nonzero term, since cancellation at that degree would contradict that independence. Conversely every polynomial solution is reduced by subtracting multiples of the chosen vectors matching its leading coefficient, strictly lowering degree at each step. Thus the v_(l,j) are a free polynomial basis of the radical, and a basis over the rational function field after scalar extension.

It suffices to consider l up to the normal rank r of S(t). Choose independent rows and a nonzero r-by-r column minor. For every free column, use the adjugate of the minor to produce a kernel vector whose free coordinate equals the determinant of that minor. Its degree is at most r since the pencil is linear. They span the rational radical by the nonzero pivot determinant. The vectors selected through degree r already span those vectors by the preceding reduction. No further independent leading directions can appear. This gives polynomial size and degree bounds. Minimal-index filtrations are standard. The argument here also explains the bounds used by the determinant readout. [Noferini and Van Dooren, minimal bases of pencils](https://doi.org/10.1016/j.laa.2022.10.025)

For a constant simultaneous congruence A, the induced map on the polynomial radical in these bases is triangular by degree. In fact the predictable-degree property above bounds the coefficient at a target basis vector of degree j by l−j for a source basis vector of degree l. Its diagonal blocks are constant and equal the maps induced on E_l. Consequently its determinant is the constant

    δ = product_l det(A on E_l).

Equivalently δ is the determinant on the stable leading coefficient space L∞ in the bases ordered by degrees. Choose a complement w to the radical basis v over F₃(t). It can be selected from standard coordinate columns. Define

    η(T) = det[v,w] / Pf(wᵗ S(t) w).

The denominator never vanishes because the alternating quotient is nondegenerate. Use the empty Pfaffian equal to one when the quotient is zero. For corresponding charts, A maps v to v′ times the radical basis matrix and induces a quotient basis matrix D on w modulo v′. Pfaffian congruence gives det D as the ratio of the two quotient Pfaffians. Taking determinants in the combined basis yields the exact identity

    det A = η(T′)/η(T) · δ.

The ratio of the two rational functions is constant whenever a transporter exists. To store the endpoint weight, replace η by its leading coefficient at infinity, namely leading coefficient of numerator divided by leading coefficient of denominator. This operation is multiplicative and agrees with the identity on nonzero constants. All rational functions used here have polynomial degree bounds. In particular det[v,w] has degree at most dr and the Pfaffian denominator has degree at most d/2.

## Two ways to encode the residual determinant

The first sufficient condition is logarithmic dimension of each E_l. Attach their exterior algebras, forcing the maps on them via the degree-one inclusions. The product of their top-line multipliers is δ. The leading coefficient subspaces are tied to the original W₁ by explicit coefficient-chain spaces K_l, their inclusions into W₁^(l+1), and their final-coefficient maps. A fixed shift and its first vector pin the coefficient-slot order. This makes the induced maps precisely those of the actual transporter.

The second sufficient condition can handle unbounded E_l. For polynomial radical vectors u(t),v(s), subtract the two identities using S(t) and S(s). Since t−s is not a zero divisor, one obtains u(t)ᵗS₁v(s)=0 and hence u(t)ᵗS₀v(s)=0. Taking their leading coefficients shows that S₀ and S₁ vanish on L∞. The restrictions of B₀ and B₁ to L∞ are therefore symmetric. Require the first restriction b₀ to be nondegenerate. Their ratio Z=b₀⁻¹b₁ is self-adjoint with respect to b₀. Its primary spaces for distinct irreducible polynomials are pairwise orthogonal, since the corresponding projection operators are polynomials in Z.

Consider an irreducible primary factor f of degree e. Let Z_s=Z^(3^(e k)) on that primary space, for 3^(e k) at least its dimension. Over the closure this power fixes all eigenvalues and kills the nilpotent parts. Hence the algebra E=F₃[Z_s] is the degree-e field, and X=Z−Z_s is a self-adjoint nilpotent E-linear map. The symmetric form is E-balanced. Trace duality upgrades it to an E-valued symmetric form, by defining b_E(x,y) through Tr(a b_E(x,y))=b₀(ax,y) for all a∈E.

For each Jordan length l the primitive quotient

    U_l = ker X^l / (ker X^(l−1) + X ker X^(l+1))

has the nondegenerate E-bilinear symmetric form induced by b_E(x,X^(l−1)y). To verify the radical, use (ker X^l)^⊥=im X^l. If X^(l−1)x=X^l y, then x−Xy lies in ker X^(l−1), and y may be taken in ker X^(l+1) because X^l x=0. The converse is immediate. On the primary space the k-determinant is the product of the norms of the E-determinants of the induced maps on the U_l, each to the l-th power, up to the known Jordan frame ratio. This follows by filtering by images of X, in which a length-l chain contributes in exactly l quotients.

Even l makes the sign trivial. If e is even, the sign is determined by the Gram determinant ratio: for an E-determinant h, congruence gives h² as that ratio, and Norm(h)=(h²)^((3^e−1)/4). Thus only factors of odd degree e at odd lengths l require a marked determinant line. In the second version require each such U_l to have logarithmic dimension over F₃. Encode only those determinant lines. All other multipliers are scalar endpoint weights or one. The entire product, including the frame changes to the chosen leading coefficient bases, gives δ. This version does not require Z to be semisimple.

## The ordinary TI instance

Retain every ordered chart pair satisfying the chosen sufficient condition. The list has polynomial size and is transported bijectively. Require it to be nonempty. Encode it by a split coordinate algebra, with linear arrows to the six quotient vectors. The label actions force the chart permutation to be the one from the same transporter of the original tensor. Include the original tensor and its quotient maps. Attach the actual spaces and arrows above in each chart copy of W₁. A chart-label module ties every copy to the original W₁. Polynomial ordered coefficient, factor and length labels can be packed into disjoint graded slots, with labels pinned by fixed scalar data. A product chain of one-dimensional bilinear maps multiplies the determinant line actions without materializing a large tensor product.

For clarity the final weights are as follows. Use the first chart's M,N and write h₁ as the inverse leading coefficient of η, h₂=det M/h₁ and h₃=det N · h₁/det M. From the pair determinant equations and δ⁻¹=δ over F₃, the three W determinants are (hᵢ/hᵢ′)δ. In the second version multiply each hᵢ by the scalar that incorporates the known factors of δ in the source-to-target weight ratio. For an even-degree primary factor normalize each Gram determinant by 1 in the square class, or by a fixed nonsquare in the nonsquare class, before raising it to (3^e−1)/4. Matched determinants have the same square class and their normalizations cancel in the ratio. Each separately normalized power lies in F₃. A deterministic nonsquare in each canonical degree-e field model can be found by starting at −1 and taking square roots until the current value is nonsquare. Its two-power order doubles at every step, and fixed-characteristic univariate factorization supplies the roots. Also include the endpoint determinants of the primary Jordan frames relative to the chosen leading-coefficient frame, with numerator and denominator in the order given by the change-of-basis identity. If Δᵢ is the ambient frame determinant (W basis followed by lifts of the quotient basis), the full determinant equals

    det(Gᵢ) · δ · (hᵢ/Δᵢ)/(hᵢ′/Δᵢ′),

with δ now meaning the product of any remaining marked factors after absorbing the known ones. Here Gᵢ is the quotient map. Encode det(Gᵢ) via the small quotient exterior algebra, multiply with the residual δ line, and mark the specified weight in the result for every label. An allowed original transporter extends to all maps if its determinants are one. Conversely every ordinary system isomorphism gives an actual transporter and the marks on any valid label force its three determinants to equal one. Polynomial-size typed systems with order at most three compile to one ordinary TI comparison by the fixed labeled-system packing and the multilinear-system theorem. [Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

### Full-space variant

The same proof works without any quotient spaces if the three original modes have equal dimension and there is an intrinsic polynomial-size list of ordered pairs of raw calibration triples. In this case the calibrations are actual vectors in the original modes, their contraction pairings must be perfect, and the list must be recoverable from the raw input in polynomial time. Use the original mode spaces for W, omit the quotient exteriors and their frame factors, and attach the split label algebra directly to the six original vectors. The determinant identities and both directions of the compiler are unchanged. The list may also be part of the input to a marked version of the problem.

A single raw calibration has an automatic skew radical direction. For the chart (x,y,z), contraction gives Mᵗx=Nz and Pᵗx=Nᵗy. Consequently Bx=Bᵗx=My, so x lies in the radical of B−Bᵗ. The two-calibration method avoids assuming that this individual alternating form is perfect. The theorem requires a genuinely transported list and does not establish how to find one on unrestricted raw inputs.

## Strict examples

For the first version choose distinct m=3,6,…,3s. On a block of dimension 2m+1 with ordered halves of dimensions m and m+1, use constant matrix L₀ whose nonzero entries are 1 in column i+1 of row i, and L₁ whose nonzero entries are −1 in column i of row i. Define Bᵢ=I with Lᵢ added in its upper-right block. Take direct sums over m. Let Q₁,Q₃ have dimension one and Q₂ dimension two, with M=N=I and P(a,b)=aB₀+bB₁. Set all omitted terms of the trilinear input to zero. Whenever a+b≠0, the third pairing is invertible by its triangular form. When a+b=0 and (a,b)≠0, its rank is the sum of the m because the rectangular adjacent-column matrix has full row rank on each block. This exceeds the rank-gap threshold already for s≥1.

In the chart pair (a,b)=(1,0),(0,1), the alternating pencil has one polynomial radical vector (1,t,…,t^m) in the second half of each block. Rank and leading coefficients show these generate the polynomial radical, with one minimal index of each selected length. Every alternating pencil combination is singular. In any single perfect chart, the skew radical is a direct sum of one-dimensional lines. On each block the radical vector is in the second half, with entries either supported at one end or all ±1. Its self-pairing under the cyclic form is nonzero because m+1≡1 mod 3. Therefore ker of the asymmetry minus I has zero intersection with its image, by orthogonality to the kernel. Each of its +1-primary Jordan blocks has length one. Their multiplicity is s, which grows faster than logarithmically. Thus neither the previous alternating test nor the previous logarithmic odd-Jordan test applies to these tensors.

For the second version let W be F₉^m regarded over F₃. Use B₀(x,y)=Tr(x·y) and B₁(x,y)=Tr(θ x·y) for θ in F₉ outside F₃ and the ordinary nondegenerate dot pairing over F₉. With M=N=I and P(a,b)=a B₀+b B₁ every nonzero quotient direction gives a perfect pairing. Both skew parts vanish, so the polynomial radical is full and its sole leading multiplicity grows with m. On that full space the ratio is multiplication by θ, of irreducible degree two. The norm calculation therefore recovers the determinant without marking a large primitive space.

These are written proofs. No computational experiments or Lean checks were run. The universal paired normal form still has growing quotient dimensions, and these reductions leave that case open.


The other routes give an [ordinary reduction for field blocks with short anchors](LongFieldBlocks.md) and a [relation-overlap criterion for proper algebra isomorphism](RelationOverlap.md).