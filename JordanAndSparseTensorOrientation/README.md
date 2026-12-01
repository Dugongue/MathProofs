# Determinant readout from cyclic pairings and Jordan quotients

We give a deterministic polynomial-time many-one reduction to ordinary tensor isomorphism over F₃ on a recognizable class of trilinear forms. Their cyclic pairing can have a singular alternating part, and the generalized (+1) space of its asymmetry can be arbitrarily large. Only the multiplicities of individual odd-length Jordan blocks on that space enter the size bound. The unrestricted F₃ problem remains open.

## Input and intrinsic charts

Work with trilinear forms T on based V₁×V₂×V₃. A transporter satisfies T′(g₁x,g₂y,g₃z)=T(x,y,z). Inverting or dualizing all mode maps translates to the covariant convention and preserves determinant-one constraints.

Assume each mode has a subspace Wᵢ of common dimension d and quotient Qᵢ=Vᵢ/Wᵢ of positive dimension rᵢ at most a fixed constant times log L, where L is dense input length. We require:

- T vanishes on W₁×W₂×W₃.
- In slot i, every nonzero quotient direction defines a pairing on Wⱼ×Wₖ of rank greater than rⱼ+rₖ. The pairing is independent of the lift by the first condition.

For a contraction in slot i, the vectors in Wᵢ are exactly those of contraction rank at most rⱼ+rₖ. This follows from the zero Wⱼ×Wₖ block on Wᵢ and the strict rank assumption outside. The intrinsic subspace can be recovered by scanning a basis and storing one representative of each combination of the recovered quotient basis vectors. The test for equality in the quotient is the rank bound on the difference. Abort above rᵢ quotient basis vectors. Verify the resulting dimensions, vanishing condition and rank condition against the polynomial-size list of quotient representatives. One may try d in increasing order and take the first successful value with a nonempty chart set below. Equivalent tensors necessarily choose the same d.

A chart u is an ordered triple of nonzero quotient vectors giving three perfect pairings. Their matrices on W₁×W₂, W₂×W₃, W₁×W₃ are denoted M, N, P. The cyclic form on W₁ has matrix B=P N⁻¹ Mᵗ. For actual corresponding charts the three mode restrictions Aᵢ=gᵢ on Wᵢ obey

    A₁ᵗ M′ A₂=M,   A₂ᵗ N′ A₃=N,   A₁ᵗ P′ A₃=P.

In particular A₁ᵗ B′ A₁=B. A chart is retained if in addition every odd-length primitive quotient in the next section has dimension at most a fixed constant times log L. Require at least one retained chart. No restriction is placed on the number or multiplicities of even-length blocks. The chart conditions are intrinsic and the full list is polynomial in L.

## Splitting the asymmetry

Put C=B⁻¹Bᵗ and X=C−I. Direct multiplication gives Cᵗ B C=B. The two subspaces V₊=ker X^d and V₀=im X^d are complementary by the Fitting decomposition and are orthogonal for B in both orders. For example the B-adjoint of X is C⁻¹−I. Its d-th power vanishes on V₊, so pairing vectors in V₊ against im X^d gives zero. Reversing the order gives the same conclusion. The restrictions of B are nondegenerate. The form B−Bᵗ=B(I−C) is nondegenerate alternating on V₀ because X is invertible there. Choose a Darboux basis of V₀ for this alternating form. Any transporter between charts has determinant one on that component in the chosen bases.

On V₊ use the nilpotent X. For each chain length l let

    D_l = ker(X^l) / (ker(X^(l−1)) + X ker(X^(l+1))),

where kernels are taken inside V₊. In Jordan coordinates this is the space of top vectors of exactly the length-l chains. If an isomorphism intertwines X and X′, write H_l for its induced map on D_l. Choose a Jordan basis on each endpoint and order the chains by length, using the same convention. The determinant on V₊ in those bases is

    product_l det(H_l)^l.

Indeed on X^j V₊/X^(j+1) V₊, sort the surviving chains by length. A source chain of length l has zero coefficient on the top of a longer target chain, because its image is killed by X′^l. Thus the map on the j-th quotient is block triangular by original chain length, with diagonal H_l precisely for l>j. Multiply over j. The map in the same order and basis convention has the product determinant. Over F₃ the contributions for even l all equal one.

Combine the Darboux and Jordan bases into a chosen frame F for W₁, and use frame determinants relative to the W₁ basis. Set

    h₁ = 1/det F,    h₂ = det M/h₁,    h₃ = det N · h₁/det M.
    δ = product over odd l of det(H_l).

The three W determinants in the original W bases are (hᵢ/hᵢ′) δ. For W₁ this follows by changing frames, for W₂ and W₃ by the first two pairing identities, and δ⁻¹=δ. Put each W basis before lifts of a quotient basis in the ambient mode, and write Δᵢ for that raw frame determinant. Let Gᵢ be the induced map on Qᵢ. In mode i the full determinant is

    (det Gᵢ) · δ · (hᵢ/Δᵢ)/(hᵢ′/Δᵢ′).

## One ordinary TI instance

Retain the original trilinear form and its three quotient maps. Use a split label algebra whose idempotents index the retained charts, with three linear maps giving their vectors in Qᵢ. An isomorphism on this algebra must act by the chart permutation of the quotient maps. On each chart retain the Fitting subspaces and nilpotent kernel and quotient spaces with their inclusions and projections into the chart copy of W₁. The chart copies are tied to W₁ by the bilinear tensor-product map from label algebra times W₁. Thus the induced maps on D_l are the actual H_l. Chartwise direct sums and their label-algebra module maps permit charts to permute. The integer l is a fixed ordered label, enforced by the shift and first basis vector on its explicit coordinate space.

Attach exterior algebras for Qᵢ and only the D_l of odd length, tied by their degree-one inclusions. As their generators span degree one, their top spaces carry exactly the required determinants. For each chart multiply the odd D_l determinant lines along a chain of one-dimensional spaces. Each link is a bilinear map from the preceding product line and the next determinant line, defined using the chosen bases. The initial line has unit fixed. The final line has multiplier δ. Attach the product of this line with the determinant line of each Qᵢ, and mark (hᵢ/Δᵢ) times its chosen basis on the chart. The marks are a linear map out of the split label algebra. These marks agree precisely when the original determinants equal one.

All chartwise chains can be direct-summed along the chart and fixed length labels. Their multiplication maps use disjoint source and target slots in the indicated chain order. All data are of order at most three with polynomial support and dense size. The exterior algebras have dimension exponential only in individually logarithmic widths. The established uniform labeled-system encoding, followed by the fixed-size multilinear-system reduction, gives a single ordinary TI instance. Any determinant-one transporter extends on all of the charts by the displayed identities. Conversely a system isomorphism gives an actual transporter of the original tensors, and a single retained chart suffices for all three marks to certify its determinants. [Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

## Two classes with no alternating calibration

Let each Wᵢ have dimension 4k, k≥1, and each Qᵢ have dimension one. On the three nonzero quotient generators use M=N=I and

    P=B = [[0,I],[R,0]],    R=I+J_(2k),

where J_(2k) is a single nilpotent Jordan block. Take the coefficient on the three quotient generators to be 1, and set all terms with two quotient arguments and one W argument to zero. The earlier rank-gap conditions hold. The asymmetry is diag(R⁻¹,Rᵗ), with two Jordan blocks of even length 2k and only eigenvalue +1. Every cyclic calibration is a scalar multiple of the nonalternating B. Thus all primitive sign data are empty and the older alternating calibration condition fails.

For a self-transporter write the images of the three quotient generators as sᵢ times their generators plus shear vectors vᵢ in Wᵢ. The zero two-quotient terms give s₁v₂=−s₂Bᵗv₁, s₁v₃=−s₃v₁ and s₂Bv₃+s₃v₂=0. Hence (B+Bᵗ)v₁=0. This matrix is invertible since its off-diagonal block is I+R, which is invertible in characteristic three. All shears vanish. The coefficient on the three generators then gives s₁s₂s₃=1. As the Jordan lengths are even, the W determinants are one, and the only attainable ambient sign triples are the product-one triples. All product-one signs are supplied by the universal scalar stabilizers, since the ambient mode dimensions are odd. It follows that this ordinary orbit splits into exactly two special-linear classes with every individual determinant marginal full.

## Relation to the unrestricted question

The logarithmic-width condition is on the quotients Qᵢ and the individual odd-length primitive quotients D_l. The earlier universal paired normal form still has Qᵢ whose dimensions grow like the original input dimensions. This result supplies exact readout on a larger geometric class and leaves that unrestricted step open. The proof is by hand. No computational experiments or Lean runs were used. A second sufficient reduction applies to [sparse contraction kernels](SparseKernels.md).
