# A one-variable change and two simultaneous output windows

Use the notation of [Exact thresholds](Threshold.md). All forms below are sparse homogeneous multilinear forms with coefficients zero or one. All derivative matrices are totally unimodular, and all assertions are simultaneous over all fields.

## One variable can decide equality of Hilbert functions

**Theorem.** Testing equality of the Hilbert functions of two apolar algebras given by inverse systems is PSPACE-complete under polynomial-time many-one reductions. This remains true for a pair of absolutely irreducible forms differing only in the replacement of one variable by another in one monomial. The functions agree everywhere except possibly in the middle, and there the second is either equal or larger by two. The same holds for equality of lengths and, with the orientation chosen appropriately, pointwise comparison.

Indeed the Hilbert function is the list of derivative dimensions. Membership follows from [the rank algorithm](../GeometricIPSAndDerivativeBits/RankBits.md). For hardness apply the one-bit case of the threshold construction to the output $b\,w(x)$ for a polynomial-space predicate $w$ and a flag $b$. Use identical controls in both instances, running one common program which reads the flag. Introduce the flag in the initial control flow. From a private control read a designated blank cell, preserve it and move to one of two alternative phase-one controls $u_0,u_1$ according to the hardwired flag. From each $u_i$ include a rule checking and preserving that cell and entering a phase-zero initialization routine for flag $i$. Keep both routines in both programs. They write their respective flag on the tape before the common computation. Thus only the right term of the first rule changes, replacing the state variable $Z_{u_0}$ by $Z_{u_1}$. Both variables occur elsewhere in both forms.

This modification is confined to acyclic initialization and preserves determinism on every assignment. The changed transition is preserving in both forms, with opposite phases at its endpoints. The entire forest argument and the counts use only these properties, with no requirement of an incoming edge at every intermediate control. The numbers of controls, cells, preserving rules and flipping rules agree. The two middle dimensions are $K$ and $K+2w(x)$, with all other orders equal. Use closure under complement for equality.

By the [three-block scheme construction](../DerivativeDimensionWords/GeoWord.md), equality of cactus ranks, border cactus ranks or unique minimum scheme lengths is likewise PSPACE-complete on the corresponding sparse padded families. In these encodings only one support index changes. Rank here is relative to the specified Veronese or Segre–Veronese embeddings, or their full Segre versions in the symmetric encoding. No claim about ordinary border rank is required.

## Independent calibration of the two offsets

**Theorem.** For any polynomial-space output $0\le w<2^q$ as in Threshold, a single polynomial-time construction gives an absolutely irreducible degree-$2M$ form $P$ with
$$
 h_M(P)=2^{q+1}A+2w,\qquad H(P)=2^{q+1}B+2w,
$$
for explicitly computable integers $A,B$. Thus both the threshold and the consecutive-digit conclusions hold on the same input. The earlier [total-only packing](../DerivativeDimensionWords/Packing.md) gives the stronger logspace construction for that individual measure.

Choose $M>q+1$ by tape padding. Add $J=M(M+1)+q$ pairs of fresh degree-$2M$ squarefree monomials, with variables disjoint across pairs and from the original form. First compute the two known offsets assuming all pairs internally disjoint, accounting for the single pair of endpoint ranks of the full sum. Call these offsets $E$ for the middle and $E'$ for the total. Both are even.

If a pair now shares exactly $t<2M$ variables, the decreases relative to that baseline are respectively
$$
 2\binom tM,\qquad 2^{t+1}.
$$
Factor off the common product. The two remaining disjoint monomials have derivative profile equal to the sum of their profiles minus one in each endpoint degree. Multiplying by the common product convolves with $(1+X)^t$. Hence the loss polynomial is $(1+X)^t(1+X^{2M-t})$, giving both formulas. This operation preserves total unimodularity by pairing subsets of the common factors with their complements.

Use the first $M(M+1)$ pairs to subtract the least nonnegative residue of $E/2$ modulo $2^q$ in units of two from the middle dimension. Available coin values are $\binom{M+r}M$ for $0\le r<M$, using $t=M+r$. The smallest is one, the largest is at least $2^{M-1}$ by the product formula, and successive ratios are at most $M+1$. Greedy division from the largest down uses at most $M$ coins of each denomination since the remainder is smaller than the next larger coin. Leave unused pairs disjoint. These changes vanish modulo $2^{q+1}$ for the total.

For the last $q$ pairs use $t=r$ for each set bit $r$ of the least nonnegative residue of $E'/2$ modulo $2^q$, leaving the others disjoint. These correct the total exactly modulo the required power without touching the middle. The baseline already includes all pairs, even those left disjoint. The disjoint-support irreducibility argument is unchanged. Exact updated offsets follow by subtraction, using polynomial-bit integers.
