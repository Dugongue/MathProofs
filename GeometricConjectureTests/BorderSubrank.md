# The leading constant of generic border subrank

Research proof for independent review. No priority or formal verification claim is intended.

## 1. Result and scope

Fix an order $d\ge3$ and an algebraically closed field of any characteristic. Write $Q_d(n)$ here for the **generic border subrank** of tensors in $(k^n)^{\otimes d}$. Thus for a Zariski general tensor $T$ it is the greatest $r$ such that the orbit closure under independent changes of basis in each factor contains

$$
 I_r=\sum_{j=1}^r e_j^{\otimes d}.
$$

For constructibility, a generalized Hilbert–Mumford criterion and the order of growth see [Biaggi, Chang, Draisma and Rupniewski](https://arxiv.org/abs/2402.10674), abbreviated BCDR. Their Theorem 4 gives the lower bound $\lfloor\sqrt{4n}\rfloor-3$ in order three. Compare the exact **ordinary** generic subrank and Section 5.3 in [Pielasa, Šafránek and Shatsila](https://arxiv.org/abs/2408.07550). The exact border problem is [Question 15 of the survey *Ranks of tensors: geometry and applications*](https://link.springer.com/article/10.1007/s40574-025-00472-9).

**Theorem.** There is a computable real constant $C_d$, independent of the field, such that

$$
 Q_d(n)=C_d\,n^{1/(d-1)}+O_d(\log(2n)).
$$

Moreover a change of basis followed by one diagonal scaling attains the same asymptotic to within the stated additive error. The variational formula below determines $C_d$ to arbitrary precision by finite rational calculations. In particular

$$
 2.897<C_3\le3.
$$

The asymptotic formula extends to fixed positive rational aspect ratios with a constant depending on the ratios. Section 7 also gives a codimension profile for the exceptional loci, including codimension $n^d/d+O_d(n^{d-1})$ for maximal border subrank. We do not determine the exact integer for each format or settle Strassen's asymptotic rank conjecture. The variable tending to infinity here is the side length of a generic tensor.

The method uses an incidence dimension test twice. A degeneration limits the cost of every projected box of coefficients. Conversely one can force all required coefficients by a differential calculation in which the obstruction tensors are stratified by their multilinear ranks. A pivot box bounds each stratum. The two estimates agree to lower order and a rounding argument compares their different discretizations.

## 2. The optimization

For $m\ge1$ take a table of integers $w_{ij}$, $1\le i\le d$, $1\le j\le m$, with every column summing to zero. Write

$$
 P(w)=\{(j_1,\ldots,j_d):\textstyle\sum_i w_{i j_i}\le0\},
\qquad
 L(w)=\max_{S_1,\ldots,S_d}
 \frac{|P(w)\cap\prod_i S_i|}
      {m^{d-1}\sum_i |S_i|}.
$$

Use nonempty subsets of $[m]$. For given sizes the initial segments in each row sorted by increasing weight suffice. Put

$$
 \lambda_m=\min_w L(w),\qquad
 \lambda=\inf_{m\ge1}\lambda_m,\qquad
 C_d=\lambda^{-1/(d-1)}.
$$

Each minimum is finite to compute. Enumerate the finitely many subsets $P$ and test the linear inequalities for membership, replacing strict positivity outside $P$ by a lower bound of one. A real feasible system has a rational solution and clearing denominators gives integral weights. This is an existence algorithm and can be very expensive.

We record two basic facts.

* In probability units the numerator is the product-measure mass captured from $P$, the denominator the sum of the retained marginal masses. Allowing fractional retention of each atom does not raise the maximum. Indeed the inequality bounding the numerator by $L$ times the denominator is multiaffine in all retention variables and can be tested at vertices. Thus splitting identical weights into copies while preserving their total probability has no effect.
* $1/d^2\le\lambda\le 1/d$. To see the lower bound draw $d$ independent uniform columns. Recombine them by the $d$ cyclic shifts, using a different column for each row in each shift. Each of the $d$ sums has the independent product law, and their total is zero. At least one is nonpositive, so the full product has mass at least $1/d$ in $P$. For the upper bound use the all-zero table.

## 3. Necessary box inequalities

Suppose $Q_d(n)\ge r$. By [BCDR, Proposition 6](https://arxiv.org/pdf/2402.10674#page=5), in suitable bases a general $T$ and a tensor $S$ in the orbit of $I_r$ have the following properties for some integral weights on the coordinates of each mode. With the weight of a position equal to the sum of its coordinate weights, $T$ is zero at negative positions, $S$ is zero at positive positions, and the two agree at weight zero. This step is essential, since an arbitrary orbit degeneration need not be given directly by a single diagonal action.

In each factor of $S$ select $r$ coordinates for which the $r$ independent factors in its displayed diagonal decomposition restrict to a basis. Thus the restricted tensor $S'$ on the resulting $r^d$ box is equivalent to $I_r$. Denote the restricted weights by $a_{ij}$ and their nonpositive set by $P$. No zero column sum is yet assumed.

For each box of sizes $s_i>0$ inside this smaller format we claim

$$
 |P\cap\prod_i S_i|\le(n+r)\sum_i s_i. \tag{1}
$$

Only finitely many sign patterns and coordinate selections occur. Some one of them applies on a dense subset, since a finite union of proper closed subsets cannot fill the ambient tensor space. Fix that pattern and those selections. For this particular box allow arbitrary independent lists of $s_i$ linearly independent covectors on $k^n$, using at most $n\sum_i s_i$ parameters in total. The prescribed values at weight zero come from the projections of the $r$ products in $S$ and therefore use at most $r\sum_i s_i$ further parameters. At negative positions the value is fixed to zero. For fixed lists and projected products these are precisely the indicated number of independent affine linear conditions on $T$, because the lists are independent in each factor. Density gives (1). This proof also works with $n_i$ in mode $i$ by replacing the right side with $\sum_i(n_i+r)s_i$.

**Balanced support lemma.** The support of $S'$ admits a probability distribution with all $d$ marginals uniform on $[r]$.

Here is an elementary proof valid in all characteristics. Otherwise compactness gives some $\epsilon>0$ such that for every distribution on the support, at least one marginal has entropy at most $\log r-\epsilon$. In a supported entry of the $N$-th tensor power grouped by modes, use the empirical distribution of its $N$ positions. Some coordinate word thus has empirical entropy at most $\log r-\epsilon$. There are at most $(N+1)^r\exp(N(\log r-\epsilon))$ such words per mode, by the multinomial bound (the corresponding type has probability at most one under its own product law). These coordinate slices cover the support. For large $N$ they give slice rank strictly below $r^N$, contradicting equivalence to $I_{r^N}$.

For completeness, the slice rank of $I_b$ equals $b$. A cover by sums of slices with mode subspaces of total dimension less than $b$ would imply that its diagonal multilinear form vanishes on a product of subspaces of total codimension less than $b$. In each of the first $d-2$ subspaces choose a vector nonzero wherever the subspace is not identically zero, possible over the infinite field. The remaining diagonal bilinear form then has rank at least $b$ minus the sum of the first $d-2$ codimensions. Restriction to the last two subspaces lowers rank by at most their summed codimensions, leaving positive rank. This proves the assertion.

Choose a rational balanced distribution, by rational linear feasibility. After clearing denominators it is a uniform list of columns of support positions with repetitions. In each such column use the corresponding weights $a_{i j_i}$. Its sum is nonpositive. Increase the first weight by the deficit to make the sum zero. This can only shrink the set of nonpositive mixed positions. Before increasing, the normalized box maximum was at most $(n+r)/r^{d-1}$ by (1), since each original index occurs equally often in each mode and splitting atoms does not change the maximum. We conclude

$$
 \lambda r^{d-1}\le n+r. \tag{2}
$$


## 4. Sufficient box inequalities

Take a zero-column-sum weight table of width $r$. If

$$
 n\ge 2r+r^{d-1}L(w), \tag{3}
$$

then $Q_d(n)\ge r$. We prove something slightly more flexible. For any pattern $P$ in $[r]^d$ and **any prescribed values** there, general tensors in format $n_1,\ldots,n_d$ with $n_i\ge r$ can realize those values on the first $r$ indices by changes of bases provided that

$$
 |P\cap\prod_i S_i|+\sum_i s_i(r-s_i)
 \le \sum_i (n_i-r)s_i \qquad(s_i=|S_i|\ge1). \tag{4}
$$

Here each prescription is fixed before taking a general tensor. We do not claim one open set for all prescriptions simultaneously.

Consider the affine space of tensors with that prescription and act on it by the product of general linear groups. For a general member at the identity, its free variations cover all positions off $P$. In mode $i$, for each external index $a>r$, read its slice $B_{ia}$ on the other inner indices. All these arrays are independently free because they use positions with just one external index. Infinitesimal changes adding that slice at any one internal index of mode $i$ give differential directions restricted to $P$.

Failure of these directions to span the coordinates on $P$ means there is a nonzero dual tensor $Z$ supported on $P$ such that each $B_{ia}$ is orthogonal to every corresponding mode-$i$ slice of $Z$. Stratify projective $[Z]$ by the ranks $s_i$ of its mode flattenings. For each fixed $Z$ the constraints on the free arrays have codimension $\sum_i(n_i-r)s_i$, by independence and the definition of the ranks.

A tensor in this stratum lies in the product tensor space of its flattening image subspaces $U_i\subset k^r$ of dimensions $s_i$. Indeed it lies in each space obtained by imposing one $U_i$, and the intersection is the tensor product by choosing adapted bases. Specifying the subspaces takes $\sum_i s_i(r-s_i)$ parameters. Choose a set of $s_i$ pivot indices $S_i$ giving an isomorphism from each $U_i$ onto its coordinates there. The entire tensor in this product space is determined by the pivot box. Since entries outside $P$ vanish, its remaining projective dimension is at most $|P\cap\prod_i S_i|-1$. There are finitely many ranks and pivot choices. By (4) each bad incidence projects to a subset of dimension strictly below the dimension of the free arrays. Thus the differential is surjective at some point, giving dominance, also in positive characteristic (a full rank minor at a smooth source point suffices). The image contains a dense open by constructibility.

For (3) use $P=P(w)$ and prescribe one at the diagonal and zero elsewhere in $P$. Condition (4) follows immediately. After realizing the prescription, act by the powers of a parameter given by the weights, giving all external indices a common sufficiently large positive weight. As the parameter tends to zero every external term and every positive internal term vanishes. The limit is exactly $I_r$. This proves (3), using a genuine one-parameter degeneration after a change of basis for the lower bound.

## 5. Uniform discretization and the leading constant

For all $r\ge1$ we have

$$
 0\le\lambda_r-\lambda\le
 \epsilon_r:=\frac{1+2d(1+\lceil\log_2(dr)\rceil)}{r}. \tag{5}
$$

Take any table of width $m$. Split each column into $r$ identical copies with equal mass, so each marginal in sorted order can be partitioned into $r$ consecutive bins of mass $1/r$. There is a probability measure supported on at most $dr$ of the copied columns with all these same bin masses. Indeed retain one nonnegative solution of the $dr$ bin equations with minimal support. A dependence among the corresponding columns of the constraint matrix would allow perturbation to kill one coefficient while preserving nonnegativity. Within a bin the distribution can vary, so the cumulative probability up to any threshold in any mode changes by at most $1/r$.

Scale this sparse measure by $r$ to obtain total weight $r$. Round the weights to nonnegative integers, preserving that total. In each round order the $h$ currently fractional entries in each of the $d$ orderings by coordinate weight, with ties consistently broken. Form disjoint consecutive blocks of $2d$ in each ordering, ignoring the final short block. Keep every full block sum and the total fixed. Within the original floor and ceiling of each entry take a vertex of this feasible polytope, freezing those already integral. At most $d\lfloor h/(2d)\rfloor+1\le h/2+1$ entries remain fractional by the same linear dependence argument. For $h<2d$ only the integer total is imposed, so the next vertex is integral. For $h\ge2d$, the excess $h-2$ at least halves. There are at most $1+\lceil\log_2(dr)\rceil$ rounds. Each prefix in each ordering changes by at most $2d$ per round since full blocks cancel and only one partial block contributes. Taking the resulting multiplicities gives a table of width $r$ with zero column sums. Its marginal distribution functions differ from the originals by at most $\epsilon_r$ everywhere.

To compare the maxima use product uniform coordinates $u_i\in(0,1)$ and nondecreasing weight quantile functions. Retaining the first $x_i$ fraction of each row realizes the largest nonpositive mass for those retained sizes. Arbitrary real $x_i$ are permitted by fractional retention. On replacing just one marginal, for fixed values in all other coordinates the nonpositive event in that coordinate is a prefix cut by a weight threshold. Its retained length is the minimum of $x_i$ and the distribution function at that threshold. Hence replacing all marginals changes the numerator by at most

$$
 \epsilon_r \sum_i\prod_{j\ne i}x_j\le \epsilon_r\sum_i x_i
$$

by bounding each product by the next cyclic factor. Divide by $\sum_i x_i$ and take maxima. This proves (5) by taking the infimum over the starting tables. In particular the interval with endpoints $\max(1/d^2,\lambda_r-\epsilon_r)$ and $\lambda_r$ gives a computable two-sided enclosure.

Now let $p=d-1$ and $R=(n/\lambda)^{1/p}$. Inequality (2) implies $Q_d(n)\le R+O_d(1)$, by factoring the difference of $p$-th powers for $r>R$. From (3) and (5) a sufficient bound on $n$ is $\lambda r^p+O_d(r^{p-1}\log(2r))$, where the error may be taken positive. Taking $r=\lfloor R-K_d\log(2R)\rfloor$ for a sufficiently large fixed $K_d$ works for all large $n$ by the same factorization. This proves the claimed asymptotic formula.

The same proof gives the leading term with logarithmic additive error for **any fixed positive rational aspect ratios** $n_i=\lfloor b_i n\rfloor$. Replace the denominator sum everywhere in the definition of $L$ by $\sum b_i|S_i|$. The full box gives the lower bound $1/(d\sum b_i)$, and the discretization error is at most $\epsilon_r/\min b_i$. Inequalities (1) and (4) allow losses at most $(2r+1)/\min b_i$ in the scale $n$, absorbed as above. The corresponding leading constant is again the inverse $(d-1)$-st root of the infimum.


## 6. Explicit separating tables

For each $h=1,\ldots,M$ include $d$ columns, one per choice of a special row. Put $-(d-1)B^h$ in that row and $B^h$ elsewhere, where $B>(d-1)^2$. In a random mixture of independently selected columns across the rows, a unique largest exponent decides the sign by its own sign. The probability that two exponents coincide is at most $\binom d2/M$.

The maximum normalized density is attained by a box retaining the **same fraction** $x$ in every mode. Indeed on prefix sizes the mass function is supermodular. Pointwise the indicator of containing a fixed tuple is supermodular on the product of chains, since if both boxes contain it so does their meet, and if one does so does their join. Subtract the optimal ratio times the summed sizes. This preserves supermodularity, and the maximum is zero. The join of any two maximizers must maximize as well. The distribution is invariant under all permutations of rows. Joining all permutations of a nonempty maximizing box gives the assertion.

For $x\le1/d$ the mass is $x^d$, using just the negative weights. For $x\ge1/d$ put $a=(dx-1)/(d-1)$. In the limit, exponents rescaled by $M$ have uniform law on $(0,1)$ independently of the sign. We retain every negative weight and just the positives with exponent coordinate at most $a$. Therefore the limiting mass is

$$
 F_d(x)=\int_0^1
 \left(\frac{u+(d-1)\min(u,a)}d\right)^{d-1}\,du
 =x^d-\frac{d-1}{d}a^d.
$$

Here the $d$ possibilities for the largest coordinate cancel the probability $1/d$ of its being negative. This convergence is uniform in the cutoff. Couple discrete exponents to uniform variables by rounding up to multiples of $1/M$ and use fractional retention within the cutoff level, realized by the unrounded coordinate. Only a tied level can change the sign test. Since $dx\ge1$ in this range, we obtain

$$
 \lambda\le\max_{1/d\le x\le1}\frac{F_d(x)}{dx}.
$$

For $d=3$ the last maximum is strictly smaller than $A=10^6/2897^2$. Indeed the difference polynomial

$$
 R(x)=3Ax-x^3+(3x-1)^3/12
$$

is concave on $[1/3,3/5]$ with positive endpoint values. It is convex on $[3/5,1]$ and the tangent at $85433/100000$ is positive throughout that interval (both endpoint values exceed $1/100000$ by rational substitution). Together with $\lambda\ge1/9$ this proves $2.897<C_3\le3$.

For a completely explicit finite comparison put $r=3M$. The tie estimate gives $L(w)\le A+9/r$ for the table above. This holds at every discrete cutoff and the smaller cutoffs $x\le1/3$ cost at most $1/27$. Thus $n\ge Ar^2+11r$ is sufficient. Rounding down to a multiple of three and using (2) gives, for every positive $n$,

$$
 3\left\lfloor\frac{\sqrt{121+4An}-11}{6A}\right\rfloor
 \le Q_3(n)\le
 \left\lfloor\frac{9+\sqrt{81+36n}}{2}\right\rfloor .
$$

For example at $n=10^6$ the lower bound is $2850$, compared to $1997$ from the stated BCDR bound. This example follows by arithmetic from the general proof and requires no computation of a million-dimensional change of basis.

## 7. The dimension of the exceptional locus

The same incidence method yields more than the threshold. For $1\le r\le n$, write $c(n,r)$ for the codimension of the closure of the tensors of border subrank at least $r$. For $t\ge0$ set

$$
 D_d(t)=\inf_{m,w}\max_{S_i\subseteq[m]}
 \left(\frac{|P(w)\cap\prod_i S_i|}{m^d}
       -t\sum_i\frac{|S_i|}{m}\right),
$$

including the choice of all sets empty. Then uniformly,

$$
 c(n,r)=r^d D_d(n/r^{d-1})+O_d(r^{d-1}\log(2r)).
$$

For the lower bound in this formula, repeat Section 3 on a largest component of the closure. A dense subset there admits one fixed sign pattern. The dimension count now gives
$|P\cap\prod_i S_i|-(n+r)\sum s_i\le c(n,r)$.
Balanced support and splitting the atoms again produce a table. Since $\sum s_i\le dr$, it follows that $c(n,r)\ge r^d D_d(n/r^{d-1})-dr^2$.

For the upper bound take any table of width $r$ and use the prescribed entries of Section 4. Let

$$
 E=\max_{S_i\subseteq[r]}
 \left(|P(w)\cap\prod_i S_i|-n\sum s_i\right).
$$

The projective obstruction incidence over the space of free arrays has dimension at most the array dimension plus $E+2dr^2-1$ by the pivot-box argument. Thus at general arrays the projective obstruction space has dimension at most $E+2dr^2-1$ (possibly empty). The differential has corank at most $E+2dr^2$. Its image dimension bounds the dimension of the orbit-swept family from below, since the generic differential rank of a map from a smooth variety over a perfect field is at most its image dimension. This family consists entirely of tensors with the desired degeneration. Hence $c(n,r)\le E+2dr^2$. Fractional retention and the rounding calculation of Section 5 change the normalized maximum defining $D_d(t)$ by at most $d\epsilon_r$, independently of $t$, proving the formula.

In the regime $n=o(r^{d-1})$ there is a sharper simple estimate

$$
 c(n,r)=r^d/d+O_d(nr+r^{d-1}).
$$

Indeed the full box in Section 3 has at least $r^d/d$ nonpositive positions by the balanced-support argument and the cyclic inequality. For the reverse bound use the $r$ columns with a single fixed special row, one for each exponent from one to $r$ in Section 6. A unique largest exponent is in that row with probability $(1-O_d(1/r))/d$. Prescribing the nonpositive positions already gives the desired upper bound on codimension, even without changes of basis. In particular, for border subrank equal to the entire side length the codimension is $n^d/d+O_d(n^{d-1})$.

## 8. How much do general degenerations buy?

Define $Q_d^{\rm diag}(n)$ using only a change of bases followed by coordinate scalings by integral powers of a parameter, requiring the limit itself to be the standard $I_r$. There are only finitely many sign patterns at fixed $n$, so the loci for each target are constructible by projecting the prescribed-position conditions along the changes of bases. For generic tensors,

$$
 0\le Q_d(n)-Q_d^{\rm diag}(n)\le O_d(\log(2n)).
$$

Indeed the upper estimate on $Q_d(n)$ uses unrestricted degenerations and the lower estimate in Section 4 uses only the indicated coordinate scalings. The same distinction applies to the codimensions. Requiring these restricted degenerations leaves Section 7's leading profile and error bounds unchanged. This conclusion does not assert that each individual degeneration factors through one diagonal scaling.

A useful computational form is the following. For a single candidate table, sort the $d$ rows independently **only to count boxes**, retaining their original diagonal correspondence for the prescribed entries. Form the zero-one array of nonpositive positions and take cumulative sums along every mode. Its entry at $(s_1,\ldots,s_d)$ is the largest possible pivot-box count for those sizes. Checking (4) on these entries takes $O_d(r^d)$ arithmetic operations including the cumulative sums. Thus a successful weight table gives a short, directly checkable certificate of a lower bound in a specified format. Testing one table for failure never excludes other tables.

Run the accompanying program with Python 3 and assertions enabled for finite checks of the incidence cost, the explicit tables and the strict rational estimate. These checks do not verify the general proof.
