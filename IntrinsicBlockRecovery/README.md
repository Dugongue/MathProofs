# Intrinsic block recovery by continuous site weights

**Theorem.** Let a symmetric bilinear form be observed on a direct sum of explicitly based site spaces over an arbitrary field. An explanation consists of a symmetric ideal of rank at most $r\ge1$, at most $p$ wholly corrupted sites and a $d$-degenerate graph of off-diagonal block errors on the remaining sites. Diagonal blocks are unrestricted in the observation. Given the bounds, a deterministic polynomial procedure returns a symmetric form of rank at most $r$ and a marked site set. Its output commutes with permutations of sites and independent changes of basis. For every explanation it agrees with the ideal on a principal block square inside the marked set missing at most
$$ (r+1)^{O(r)}(p+d+1) $$
sites altogether. The polynomial bound counts exact field operations, equality tests and discrete bit operations. It does not assert bounded bit growth in the input field.

Even for scalar sites this improves the dependence on the error budget in [intrinsic recovery by a score gap](../IntrinsicSparseRecovery/README.md). The gap construction separates many possible exceptional scores. We instead interpolate between sets of sites and prove a contraction, so no such separation is needed. The rank factor can still be large.

## 1. Weights for blocks

Factor a rank-$s$ symmetric form on a set $I$ as $VJV^{\mathsf T}$ with $J$ nonsingular symmetric and $V$ of full column rank. Take a basis of the column space and apply a left inverse on both sides. Write $V_i$ for its block rows. Their row spaces span the coefficient space of dimension $s$. A change of local bases does not change these subspaces. Any two such factorizations of a common principal restriction of full rank align by a single change of the $s$ coordinates since the column spaces and hence the pairings agree after that change.

For a family of block rows define $\rho(X)$ as the dimension spanned on $X$. Give each site the first parameter $\lambda$ at which it enters the largest minimizer of $\rho(X)-\lambda|X|$, for $0\le\lambda\le s+1$. Denote this weight vector by $w(I)$, extended by zeros. We use the following elementary facts of the principal partition.

- Submodularity gives closure of minimizers under union. Largest minimizers grow with the parameter and with the available ground set. Indeed compare the first minimizer with its intersection with the second, and the second with the union. Both optimality inequalities must be equalities by submodularity. Thus weights on remaining sites can only increase upon restriction.
- At each jump the rank increase is the entering parameter times the number entering by equality of the two objective values. The total weight is $s$, and the weight of any subset is at most its rank by restriction. Every nonzero functional on the coefficient space is nonzero on blocks of weight at least one. At the final positive jump some nonzero functional is supported on at most $s/\max w(I)$ blocks, by annihilating the span just before the jump.
- Deletion preserving the span changes the weight vector in $1$-norm by exactly twice the removed weight. The weights are computable in polynomial time by scanning rational rank-difference over size-difference breakpoints with [submodular minimization](https://arxiv.org/abs/math/0004089), favoring larger minimizers by a sufficiently small rational tie break. Their denominators are at most the number of sites.

For $s=0$ all weights are zero and there is only one coefficient map. Statements about nonzero functionals apply only in positive rank.

## 2. Interpolating sets

For site participation numbers $b_i\in[0,1]$ define
$$W(b)=\int_0^1 w(\{i:b_i\ge t\})\,dt.$$
Only nested sets of the sorted numbers are needed. This is continuous and affine on each ordering region. Suppose a fixed set $H$ participates fully and spans, and every nonzero functional is nonzero on at least $s/\eta$ of its blocks. Every superset then has maximum weight at most $\eta$. For two participation lists on the same rows containing this fixed set at level one,
$$\|W(b)-W(b')\|_1\le 2\eta\sum_i |b_i-b_i'|.$$
Indeed at each positive level restrict both sets to their intersection, use the deletion identity, and integrate the symmetric difference. Also each nonzero functional is nonzero on total weight at least one. Between two different systems aligned on a common spanning set one may similarly compare scores through that set if every level contains it.

For an observed site row $i$ a coefficient is a matrix $X$ of size $\dim V_i^{\rm site}\times s$, with the first dimension meaning the local site dimension. Its prediction against a reference block $j$ is $XJV_j^{\mathsf T}$. Its score is the total weight of block disagreements. Distinct coefficients disagree with each other on weight at least one by considering a single nonzero row of their difference.

For weights as above, detecting and finding a coefficient of score at most $4\epsilon$, with $R=r+1$ and $\epsilon=1/(100R)$, takes polynomial time. Solve separately for each scalar row of $X$. A site contributes a block of linear equations on $s$ unknowns. Remove zero weights and repeatedly select a minimal inconsistent subsystem of at most $s+1$ individual equations. Decrease the weights of its distinct sites by their minimum remaining weight and drop newly exhausted sites. Solve when consistent. Each subtraction is charged at least once to any feasible prediction's initial error mass and no site is overcharged. The total weight of exhausted sites is at most $(s+1)$ times that mass. Thus if a low-score solution exists, for each row the computed answer differs from it on weight at most $(s+2)4\epsilon<1$, so equals it. Verify the assembled block score. This calculation is independent of local coordinates by uniqueness.

## 3. Certificates

Use a deterministic preliminary matrix $M$ from [polynomial recovery, Corollary 3](../PolynomialSiteRecovery/README.md), with no equivariance required. Choose
$$K_0=10^{12}R^{10}(p+d+1).$$
This exceeds the preliminary deletion bound: the scalar proof there gives at most $p'+128(r'+1)(p'+1)+8r'D/3$ with its displayed $D$ at $r'=2r,p'=2p,d'=d+1$. The lift costs a factor at most 16. At scale $K=K_j$ set
$$\eta=\frac{1}{10^8R^5 K},\qquad K_{j+1}=K+\lceil 64R^3/\eta\rceil.$$
Try $0\le j\le r$. These scales grow by a factor polynomial in $R$ only.

Fix a rank $s\le r$. A certificate consists of a marked set $S$, a rank-$s$ form $P=VJV^{\mathsf T}$ on $S$, and numbers $b_i$ positive on $S$ and zero elsewhere. Require the following.

1. At most $K$ sites are not fully participating, counting omitted sites. The ordinary weights $w(S)$ have maximum at most $\eta/(4R)$.
2. With weights $W(b)$, an included site has score $e_i<2\epsilon$ at its own block $V_i$. Require $b_i=\psi(e_i)$, where $\psi$ is one through $\epsilon$, decreases linearly to zero at $2\epsilon$ and stays zero thereafter. No omitted site has a coefficient of score below $2\epsilon$ against this system.
3. For every unordered off-diagonal block disagreement of $P$ and the observation on $S$ require
$$z_i+z_j+f_{ij}+f_{ji}\ge1,\qquad \sum_i z_i\le K,\qquad \sum_j f_{ij}\le d.$$
The last two bounds are global and per site respectively, with nonnegative variables. Test existence by rational linear programming. These auxiliary witnesses are not part of the output.

The fully participating sites span, since deleting at most $K$ blocks of total weight below one cannot destroy spanning. On them each nonzero functional has support at least $4R/\eta-K$. All positive level sets therefore have maximum weight at most $\eta$.

**Agreement.** Every certificate agrees with each ideal on a principal square missing at most $7K$ sites. Exclude omissions, corruptions and all $z_i\ge1/4$, costing at most $5K+p$. On any subset $X$ left, at most $2d|X|$ unordered disagreements with the observation remain off the diagonal by summation. Thus between certificate and ideal the bound is $3d|X|$. Take a maximal collection of $m$ differing blocks with disjoint endpoints, allowing loops. Choose one nonzero scalar entry of each block difference and use their respective row and column indices to form a square of rank at most $2r$. Join two indices if a cross entry is nonzero. This graph has at most $6dm$ edges by the bound on the at most $2m$ sites. Ordering the indices uniformly and selecting those preceding their neighbors proves an independent set of size at least $m/(12d+1)$ by convexity. Its diagonal submatrix is invertible. Thus deleting all endpoints costs at most $4r(12d+1)$ and suffices by maximality.

## 4. Finding the certificate

If a certificate exists, it agrees with $M$ off at most $8K$ sites, by comparison to any promised ideal. Repeatedly erase the sites involved in the rows and columns of any nonsingular minor of order $s+1$ of $M$ until the surviving principal form $M'$ has rank at most $s$. Each step removes one of those exceptions, costing at most $16RK$ sites altogether. Reject a higher cost. A shared principal restriction $G$ with the certificate then misses at most $24RK$ sites. It spans for the certificate, so $M'$ has rank exactly $s$. Reject lower rank.

Align coordinates on $G$. Nonzero functionals have support at least $4R/\eta-24RK$ on $G$, so the ordinary weights on $M'$ have maximum at most $\eta$. Comparing both systems to $G$ intersected with the fully participating sites, every coefficient score against $M'$ differs from its certificate score by at most
$$4(24RK+K)\eta<\epsilon/16.$$
Indeed compare each positive level to this intersection using the deletion identity. The estimates do not require knowing $G$.

Fit all sites against $M'$ at threshold $3\epsilon$. Treat those with no fit as permanently absent. Those with fit of score at most $\epsilon/2$ form an anchor set $H$ and are assigned participation one. All others with fits are optional. Every included certificate site has been fitted with its correct coefficient, and every anchor must belong to the certificate with participation one. This follows from the score comparison and uniqueness.

There are at most $6K$ sites outside $H$. To see this, remove omissions and sites with $z_i\ge1/4$ temporarily. The omitted sites and these large variables account for at most $5K$ sites. On the rest each off-diagonal conflict has $f_{ij}+f_{ji}>1/2$. In the certificate weights, the contribution from large-variable columns and diagonal entries to each score is at most $(4K+1)\eta$. The outgoing contribution bounded by $2\sum_j f_{ij}W_j$ is at most $2d\eta$. The remaining incoming bounds $2\sum_j f_{ji}W_j$ sum over $i$ to at most $2dr$. Therefore at most $8dr/\epsilon$ rows have incoming bound above $\epsilon/4$. All other remaining sites have score at most $3\epsilon/8$ and lie in $H$. This proves the $6K$ bound.

For every trial check these necessary conditions, including that $H$ spans and its ordinary maximum weight is at most $\eta$. Indeed nonzero functionals have support on $H$ at least $4R/\eta-6K$. Reject failures. On the cube of optional participation numbers keep the anchors at one and the absent sites at zero. Use the fitted coefficients for every potentially present site. Update the optional numbers by applying $\psi$ to their own scores computed from $W(b)$. By Section 2 this map has sup norm Lipschitz constant at most $12K\eta/\epsilon<1/2$. Hence it has a unique fixed point. Every certificate must give that fixed point, up to the coordinate alignment. Recover the positive support and its pairings and verify all certificate conditions, including those for anchors and absent sites. This proves uniqueness and the search criterion.

**Exactness.** There is no real-number oracle in this step. For $n$ sites the weights have denominators dividing $n!$. On each weak ordering of the optional entries, $W$ is affine with coefficients that are differences of weights of nested sets. Each score uses a fixed subset of these weights. The update is piecewise affine with rational data of polynomial bit size. More explicitly the ordering and the three choices of piece of $\psi$ for each entry give closed rational polyhedra. On any piece containing the fixed point, imposing the fixed point equations gives a singleton by uniqueness. The coefficient bounds give a computable polynomial-bit denominator bound for every coordinate by determinants of independent tight constraints. For example after clearing by $100R\,n!$ one may bound absolute entries by $C=10^5 R^3(n+1)^3 n!$ and denominators by $Q=n! C^n$.

Iterate from zero for $O(\log Q)$ rounds until the distance bound $2^{-j}$ is below $1/(4Q^2)$. Recover each rational with denominator at most $Q$ by continued fractions and check exactly. Each iteration multiplies a common denominator by at most $100R\,n!$ using the affine expressions, so intermediate lengths stay polynomial. Ties in the ordering do not affect the integral.

## 5. Existence

Start with the uncorrupted sites $I$ and the true restriction. Maintain at scale $K$ at most $K/4$ omissions. If the maximum ordinary weight exceeds $\eta/(16R^2)$, remove the support of a nonzero functional of size at most $16R^3/\eta$ by the last-jump estimate. The principal rank drops since the remaining coefficient vectors do not span. Pass to the next scale. After at most $r$ drops the ordinary maximum is at most $\eta/(16R^2)$. This argument uses the ideal only to prove existence.

Orient the off-diagonal errors on $I$ by a degeneracy order. The score of each ideal vector against $I$ is bounded by $(d+1)\eta$ plus the sum of weights of the sources of its incoming errors. The latter sums total at most $dr$. Hence all but at most $4dr/\epsilon$ sites of $I$ have ideal score at most $\epsilon/2$. Use the latter low-score sites as permanent anchors. At most $K/2$ original sites are outside these anchors. Fit all sites against $I$ at threshold $3\epsilon$ and take the other successful fits as optional. In particular anchors have their true coefficients. Every nonzero functional is nonzero on at least $16R^2/\eta-K$ anchors. All supersets of these fitted anchors consequently have maximum ordinary weight at most $\eta/(4R)$.

Take the fixed point as in Section 4 for this anchor choice. Scores change from their values against $I$ by at most $2K\eta$ by comparison through the anchors. Thus the anchor assignments are valid and every initially absent site remains ineligible. Optional sites with zero fixed value have score at least $2\epsilon$ at their fitted coefficient. If another coefficient had smaller score, it would have had score below $3\epsilon$ against $I$, violating uniqueness. Positive optional sites meet the required equation. The fractional constraints hold by giving unit $z_i$ to included nonanchors and using the orientation on the anchors. This is the required certificate.

Search scales and ranks in fixed order. If a scale reaches $n$, return the empty set and zero form unless an earlier certificate was found. In this case the deletion estimate already covers the whole input. All numbers can be capped or the search stopped as soon as the scale reaches $n$. The procedures have polynomial cost with an absolute exponent. Since $K_r\le R^{O(r)}(p+d+1)$, agreement proves the stated budget. Uniqueness at each tested pair and the intrinsic certificate conditions give equivariance under both kinds of movements. $\square$
