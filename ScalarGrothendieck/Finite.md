# Nonattainment of the real Grothendieck constant by finite matrices and bounded-degree limits

Write $S(A)$ for the maximum of $\sum a_{ij}\epsilon_i\delta_j$ over signs and $V(A)$ for the maximum with the sign products replaced by inner products of real unit vectors in unrestricted dimension. Let $K=\sup_{A\ne0} V(A)/S(A)$ over finite real matrices.

**Theorem.** Every nonzero finite real matrix satisfies $V(A)<K S(A)$. In particular at each fixed pair of matrix sizes there is a strict gap by compactness on the sign-norm unit sphere. This does not bound that gap effectively, exclude a fixed vector dimension with unbounded matrix sizes, or determine $K$.

We use the exact graded Gaussian representation from [Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477). The proof below is relative to that result. We also use the one-coordinate inequality proved below. The idea is to freeze the tails of Gaussian inputs and examine the Fourier support of the remaining functions as a sign changes. The argument must allow several terms in the same plane to cancel.

## 1. A saturated matrix

Assume $V=K S>0$. Orient and merge proportional unit vectors on each side of an optimal configuration separately, changing the corresponding signs of coefficients and adding rows or columns. This preserves the vector value because merged strategies lift and the chosen optimum survives. The scalar value cannot increase, so equality persists. Ignore zero rows and columns. Write $u_i,v_j$ for the resulting directions in a finite-dimensional Euclidean space $E$. No two directions on one side are proportional.

There is a mixture of graded odd Gaussian sign pairs $f,g$ with averaged correlation $t/K$ on $[-1,1]$. More explicitly each function takes countably many independent standard Gaussian coordinates of integer grades $r_a\ge1$. Oddness means change of sign under negation of the odd-grade coordinates. For a unit vector $w$ use
$$
 Z(w)_a=\langle G_a,w^{\otimes r_a}\rangle,
$$
where the $G_a$ are independent standard Gaussian tensors on $E^{\otimes r_a}$. Corresponding inputs at $w,w'$ have correlation $\langle w,w'\rangle^{r_a}$. The expected score of $f(Z(u_i)),g(Z(v_j))$, including the mixture, is $V/K=S$. It is bounded above by $S$ pointwise. Thus for almost every pair these signs attain $S$ almost surely. We call this saturation. It implies both the row and column inequalities, for example
$$
 f(Z(u_i))\sum_j a_{ij} g(Z(v_j))\ge0,                    \tag{1}
$$
by allowing a single sign flip.

Sections 2 and 3 first treat ordinary Gaussian inputs, where every grade is one. Section 4 extends the argument to all grades. A ridge sign means an odd measurable function of one standard Gaussian linear coordinate, allowing a square-summable unit coefficient sequence. If desired pad with unused inputs.

## 2. A Fourier observation in finite slices

Fix a row with direction $u$. Exclude from the row sum its possible parallel term. Write each remaining neighbor as $v_j=t_j u+s_j e_j$ where $s_j\ne0$ and $e_j$ is a unit vector perpendicular to $u$. Use the same representative $e$ for equal unoriented projected lines, allowing signed $s_j$. In any such group the numbers $\lambda_j=t_j/s_j$ are distinct, since there are no proportional columns.

Let $m\ge2$ and let $h_j$ be bounded functions on $\mathbb R^m$. Suppose that for every $x$ in a set $D\subset\mathbb R^m$ the sum
$$
 \sum_j a_{ij}h_j(t_j x+s_j W e_j)                       \tag{2}
$$
is constant almost everywhere as a function of the matrix $W:u^\perp\to\mathbb R^m$. The constant can depend on $x$. We consider only nonzero row entries. If some $h_j$ is not a function of one linear coordinate even up to null sets, then $D$ lies in a countable union of affine subspaces of codimension two.

Indeed group terms by $e$. For fixed $x$, each group sum as a function of $y=W e$ must be constant. To see this give $W$ independent standard Gaussian entries in orthonormal bases. For degree $l>0$, cross inner products between degree-$l$ Hermite terms in $We$ and $We'$ equal the inner products of the corresponding polynomials times $\langle e,e'\rangle^l$, by Gaussian orthogonality. The Gram matrix of those powers is strictly diagonally dominant for all sufficiently large $l$. Thus the vanishing sum has every group projection zero at high degrees. Each group sum is a bounded polynomial, hence constant.

In the group of the specified neighbor write $H_j(y)=a_{ij}h_j(s_j y)$. Thus $\sum_j H_j(y+\lambda_j x)$ is constant in $y$. For each nonzero frequency $\xi$ in the distributional Fourier support of one $H_j$, the vectors
$$
 (e^{i\lambda_j \xi\cdot x})_j,\qquad x\in D
$$
cannot span the whole complex coordinate space of the group. Otherwise choose a square invertible submatrix. It stays invertible on an open neighborhood of $\xi$ avoiding zero. The Fourier identities and the smooth local inverse force all the transforms to vanish there. Consequently $\xi\cdot D$ lies in the real zeros of a nontrivial exponential polynomial, a countable set, since the frequencies are distinct.

A bounded function whose Fourier support is contained in a line is a function of that coordinate. For instance smooth by convolution with Schwartz approximate identities having compact Fourier support. Each smoothed function has compact spectrum on the line. Its restriction to any affine line perpendicular to that frequency line has spectrum at zero by Fourier inversion of the compactly supported distribution, so is a bounded polynomial and constant. Here a distribution supported at a point is a finite sum of delta derivatives, as follows by subtracting the Taylor jet up to its distributional order and cutting off in shrinking balls. Passing to the limit in local $L^1$ preserves independence of the perpendicular coordinates. Thus the non-ridge slice supplies two nonproportional nonzero frequencies. Intersecting the two countable families of hyperplanes proves the observation.

## 3. From slices to ordinary Gaussian signs

If a sign on a countable Gaussian product is not a ridge sign, the probability that its first $m$ variable slice at a random fixed tail is a function of one linear coordinate tends to zero. To justify this, the distance of the full function in $L^2$ from all such functions is positive. Indeed if a sequence of single-coordinate functions converges to a nonconstant limit, fix a positive chaos level $l$ where the limit has nonzero projection. The projections of the sequence are multiples of unit Hermite polynomials in their respective directions. Their normalized inner products tend to one, so the directions have absolute pairwise inner products tending to one, by the $l$th power formula. After choosing signs consistently they converge to a single unit direction. At every level the limiting projection belongs to its one-dimensional Hermite span, proving the closedness assertion. For an odd sign the resulting univariate function is odd almost everywhere. Meanwhile the expected squared distance of the full function from the slice, viewed as ignoring the tail, is twice the expected conditional variance given the first $m$ coordinates, tending to zero by martingale convergence. This also proves the slice assertion with no assumption of oddness on the slices.

For the row above set $X=Z(u)$. The remaining perpendicular Gaussian vectors are independent of $X$. Freeze the tail of $X$ beyond coordinate $m$. Write $x$ for the first $m$ values of $X$ and $W$ for the corresponding perpendicular matrix. In (2), $h_j$ is the slice of $g$ at the tail of $Z(v_j)$, which also depends on the remaining perpendicular randomness. Before freezing, every such tail has its standard product distribution. Thus, if $g$ is not a ridge sign, for all large $m$ we can choose the tail of $X$ so that with positive conditional probability in the remaining perpendicular randomness a specified off-axis neighbor has a non-ridge slice. In fact the set of such tails of $X$ has probability tending to one, by averaging. This can be required simultaneously for finitely many rows or columns based at the same $u$ whenever the respective signs are non-ridge.

The off-axis sum varies continuously with $x$ in $L^1$ of all the perpendicular randomness at a fixed typical tail of $X$. This follows by continuity of translations against a nondegenerate Gaussian density for bounded measurable slices and dominated convergence over the remaining randomness. Remove null sets so that (1) and the analogous column conditions hold almost surely in that randomness for each remaining $x$. We may pass to any limit point of a given sign state in these inequalities, holding the state fixed. If this forces the off-axis sum to be constant almost surely for each $x$ in a set $D$, take a countable dense subset of $D$ and freeze the remaining perpendicular randomness with the required non-ridge slice and all the countably many identities. Continuity in $L^1(W)$ for these fixed slices gives (2) on the whole of $D$ when the forced constant is fixed. Thus Section 2 applies.

We will use that a countable union of affine subspaces of codimension two cannot separate $\mathbb R^m$. Indeed any two points outside it can be joined through a third point avoiding the affine hulls of either point with each subspace. These hulls have measure zero, and both segments then avoid the union. In particular two or more closed sets covering the space, with at least two having positive measure, cannot have all pairwise intersections contained in that union, by connectedness of the complement.

## 4. Including arbitrary grades

In the graded case the relevant exceptional class will be signs depending on one **grade-one** linear coordinate. Here we extend the conclusion of Sections 2 and 3 for a sign outside that class. Namely if an off-axis neighbor exists, at sufficiently large typical slices the set of $x$ forcing an almost surely fixed off-axis sum is contained in a countable union of codimension-two affine subspaces.

For each first-block coordinate $a$ the conditional formula at a neighbor is
$$
 Z(v_j)_a=t_j^{r_a} x_a+
 \sqrt{1-t_j^{2r_a}}\,\langle W_a,e_{ja}\rangle ,
 \qquad
 e_{ja}=\frac{v_j^{\otimes r_a}-t_j^{r_a}u^{\otimes r_a}}{\sqrt{1-t_j^{2r_a}}}.
$$
Here $W_a$ is standard Gaussian on the orthogonal complement of $u^{\otimes r_a}$, independent across $a$ and independent of $X=Z(u)$. All displayed variances are positive, so the continuity and freezing steps of Section 3 are unchanged.

If the column sign $g$ depends only on grade-one coordinates and is not a ridge, use Section 2 on just those first-block coordinates. The extra coordinates of $x$ are unrestricted in the resulting codimension-two cover. One may pad with unused grade-one inputs.

Otherwise some coordinate $a$ of grade at least two is active. Indeed if resampling each of these coordinates separately did nothing, expansion in the product Hermite basis would eliminate all of them. Include $a$ in the finite block. With probability tending to one over its tail, the slice of $g$ still depends on $a$, by the same slice approximation and positive distance from the closed space of functions ignoring $a$. Arrange this for one specified neighbor as in Section 3.

At even a single $x$ with a fixed off-axis sum almost surely, freeze all perpendicular variables except $W_a$. The lines of the $e_{ja}$ are now pairwise distinct. Indeed $u,v_j,v_h$ are on three distinct lines for $j\ne h$, so their tensor powers at any order at least two are independent. To separate one vector use the product of two linear forms vanishing respectively at the other two but nonzero at the selected vector, and raise the degree by further linear factors nonvanishing at the selected vector. Thus the Hermite Gram argument of Section 2 in a single scalar coordinate forces each summand constant in $W_a$. This contradicts the dependence of the specified slice on $a$. For that neighbor all other first-block coordinates have a joint density positive everywhere as the other perpendicular variables vary, so constancy for almost every such choice would remove that dependence. Hence in this case the set in question is empty. The same reasoning applies to columns with the two functions exchanged.

## 5. Consequences of saturation

**Without a parallel neighbor.** Suppose a nonzero row has no nonzero entry joining proportional vectors. If $g$ were outside the exceptional class, choose $m$ and the tail as above with the additional property that the slice of $f$ takes both signs on sets of positive measure. This property has probability tending to one since $f$ is a nonconstant odd sign and the same slice approximation applies. The closures of the two sign sets after discarding the exceptional null set cover $\mathbb R^m$. On their intersection (1) forces the off-axis sum to vanish almost surely. The codimension-two cover contradicts nonseparation. Thus $g$ is a ridge sign in grade one.

**With a parallel edge.** Suppose $u_i=v_j=u$ and $a_{ij}=a>0$. One may flip the entire column test $g$ and negate the matrix to arrange positivity. Directions on a selected edge can be aligned by flipping one column and its vector, since the tests are graded odd. We claim $f=g$ almost everywhere in this orientation.

First assume neither function is a grade-one ridge. Suppose a mismatched state occurs with positive probability, say $(f,g)=(+,-)$ at $X=Z(u)$. The opposite mismatch also occurs by graded oddness. For large $m$ choose a common tail of $X$ with both states of positive slice measure and the properties in Sections 3 and 4 for the row and column whenever they have off-axis neighbors. Existence follows by applying the slice approximation also to each state indicator. Use the four closed sets obtained by taking closures of the four states on the common full measure set. Write $R,C$ for the off-axis sums in the row and column. On the closure of $(+,-)$ the sign inequalities give $R\ge a$ and $C\le-a$ almost surely. At an intersection with $(-,+)$ both bounds would reverse with opposite signs, which is impossible. Intersection with $(-,-)$ forces $R=a$ almost surely. Intersection with $(+,+)$ forces $C=-a$ almost surely. Either such intersection is empty if the relevant off-axis sum is empty. Otherwise it lies in a countable union of affine subspaces of codimension two by Sections 2–4. Apply the nonseparation argument to the closure of $(+,-)$ and the union of the other three closed sets. Both have positive measure, a contradiction.

Now suppose $g$ is a grade-one ridge. Choose that linear coordinate as the first, by orthogonal invariance of the independent grade-one Gaussian rows. For an infinite unit coefficient sequence this just takes the corresponding $L^2$ sum of rows and completes it to an orthonormal Gaussian coordinate system. The entire row sum depends on $X$ only through that coordinate $x$ and on the perpendicular part of its Gaussian row. If both signs of $f$ occur with positive conditional probability at $x$, the row sum must vanish almost surely over the perpendicular part, for almost every such $x$. This is impossible. Indeed each off-axis summand has the form of a coefficient times an odd sign evaluated at $t_jx+s_j W e_j$ with $W$ now scalar-valued on $u^\perp$. Average against a centered Gaussian $W$ with variance parameter tending to infinity. Each such expectation tends to zero by oddness and the vanishing total variation distance between a translated and an untranslated Gaussian of growing variance. The parallel term $ag(x)$ stays nonzero. The almost sure equality under standard $W$ is valid at each of these variances by equivalence of finite-dimensional Gaussian measures.

Thus $f$ also uses only $x$. The same conclusion with roles exchanged holds if $f$ is the given ridge. For these two one-coordinate signs repeat the four-state argument on the real line. The off-axis sums are continuous in $L^1$ under shifts of $x$, and a forced nonzero constant is impossible by the same growing-variance average, in either row or column. A mismatched state would therefore have closure disjoint from the closures of all other states. This contradicts connectedness and oddness. The claim follows.

All orientations were chosen from the matrix and vectors alone. Consequently a parallel edge would force the same fixed relative sign between $f$ and $g$ for almost every pair in the original mixture. Its correlation at one would be $1$ or $-1$, contradicting $1/K$ since $K\ge\sqrt2$ by the matrix with rows $(1,1),(1,-1)$.

## 6. The one-coordinate obstruction

There are no parallel edges left. By applying the row result to one nonzero row, almost every pair of the mixture has $g$ a grade-one ridge sign. Condition $f$ on that coordinate. This preserves the whole correlation because the other copy of this coordinate has conditional law depending only on it. Both resulting scalar functions are odd and bounded by one.

Here is a short version of the required scalar inequality. Put $A=\sqrt{2/\pi}$, $Z$ standard normal and
$$
 x=\mathbb E[Zf(Z)]/A,\qquad u=\mathbb E[(3Z-Z^3)f(Z)]/A.
$$
Use $s,v$ for the corresponding moments of $g$. Then $c_1-c_3=A^2(xs-uv/6)$ by Hermite orthogonality. We have $|x|\le1$ and
$$
 3x-2\le u\le 3x+2,\qquad |u|\le2 .
$$
The first bounds follow from $\mathbb E|Z|^3=2A$. For the second, $Z^2$ under weighting by $|Z|/A$ is exponential with mean two, giving $\mathbb E|3-Z^2|$ under that weighting equal to $1+4e^{-3/2}<2$.

We show $|xs-uv/6|\le5/6$. By independent changes of sign we can take $u,v\ge0$, so $x,s\ge-2/3$. For the upper bound only $xs>5/6$ requires attention. Then $x,s>2/3$, and $xs-(3x-2)(3s-2)/6$ has maximum $5/6$ on $[2/3,1]^2$ by inspection at the corners. For the lower bound $xs\ge0$ is immediate. If $x<0<s$, then $-xs+uv/6\le-x+(3x+2)/3=2/3$, and the other case is symmetric.

For a graded pair the power series in $t$ has coefficients equal to the inner products in each grade, by the Hermite generating function. Parseval and Cauchy–Schwarz bound the absolute coefficient sum by one, justifying averaging and coefficient comparison. Averaging gives $1/K\le 5/(3\pi)$ since the linear correlation has zero cubic term. But $1/K\ge 2\log(1+\sqrt2)/\pi>5/(3\pi)$. Indeed for $b=\log(1+\sqrt2)$ the absolute coefficient sum of $\sin(bt)$ is $\sinh b=1$. Use direct sums of tensor powers weighted on both sides by square roots of absolute coefficients, inserting coefficient signs on one side, to implement $\sin(bt)$ on inner products. Common random hyperplane signs give expected product $2bt/\pi$ by the planar angle formula. This proves the lower bound and the contradiction.

Thus no finite matrix can certify equality. The argument leaves open the value along sequences of growing matrices.

## 7. A uniform obstruction for sparse matrices

**Theorem.** For every positive integer $D$ there is $\epsilon_D>0$ such that
$$
 V(A)\le (K-\epsilon_D) S(A)
$$
whenever each row and each column has at most $D$ nonzero entries. Matrix sizes and real weights are arbitrary.

Suppose instead that $V/S\to K$ along such a sequence, and normalize each matrix by $\sum_{ij}|a_{ij}|=1$. Then $S\ge1/D$. Indeed take independent random column signs and optimize each row sign. The expectation of the absolute row sum is at least the absolute value of its largest coefficient by averaging that one sign first. Thus $V$ stays bounded away from zero. For each matrix choose maximizing vectors.

Sample a nonzero row with probability its absolute row sum (the sum of absolute entries). Record its coefficients divided by this sum, its central vector and the vectors at the neighboring columns. A record has $D$ slots, padded by zeros and dummy unit vectors. Only the Gram matrix of these $D+1$ directions is needed. Take the analogous distribution for columns. These are probability measures on compact finite-dimensional sets. Along a common subsequence take weak limits for both distributions.

For a row record let $T$ be the sum of its normalized coefficients times the column signs in the graded experiment of Section 1, and let $F$ be the central row sign. The expected gain $|T|-FT$, averaged over the mixture and Gaussians, is a nonnegative continuous function of the record. To see continuity take the positive square root of the Gram matrix to realize all directions continuously in dimension $D+1$. For any finite number of grades and coordinates the corresponding Gaussian evaluations vary continuously under the common tensor coupling. Approximate each test in Gaussian $L^2$ by bounded continuous cylinder functions. The errors at each direction are uniform because the marginal is unchanged. This proves continuity for fixed tests and then for the mixture by dominated convergence.

The average gain over records is at most $S-V/K$ because optimizing all row signs simultaneously against the given column signs gives a score at most $S$. The same argument applies to columns. Thus in each limiting distribution almost every record satisfies the respective local sign inequality almost surely, for almost every pair in the same exact mixture. The probability-one sets of pairs need only be intersected for finitely many selected records below.

In a record merge proportional neighboring directions, absorbing orientation signs into their coefficients, and discard zero sums. Orient any remaining parallel neighbor along the central vector. Denote its signed coefficient by $a$, zero if absent. Call the record nonempty if some merged coefficient remains. Both limit distributions give positive mass to nonempty records. In fact the continuous statistic $\sum_j a_j t_j$ before merging, with $t_j$ the central inner products, is unchanged by merging, vanishes on empty records and had expectation $V\ge1/D$ on both sides.

If there exists a nonempty row record satisfying the local sign inequality almost surely with $a=0$, the first argument of Section 5 forces almost every column test to be a grade-one ridge, contradicting Section 6. The same holds for a column record with $a=0$. Hence nonempty records on either side have $a\ne0$ almost surely.

The mean of $a$ agrees between the two limiting distributions. Indeed for every continuous odd $\phi$ on $[-1,1]$ the expectations of $\sum_j a_j\phi(t_j)$ agree before taking limits by double counting and hence agree in the limits. Now take $\phi(t)=t^{2l+1}$ and let $l$ tend to infinity by dominated convergence. This gives exactly the claimed equality, including any parallel terms created in the limit.

We can therefore select a row record and a column record both satisfying their local inequalities and with parallel coefficients of the same nonzero sign. If the common mean is nonzero use its sign. If it is zero both signs occur with positive probability on both sides. Negating all coefficients and the column test together if necessary gives positive parallel coefficients $a,b$. These records need not come from the same matrix. They can be placed with the same central direction and independent perpendicular spaces, since only their separate local inequalities are used.

Apply the parallel argument of Section 5 with these two records. In the state $(+,-)$ the limits are now $R\ge a$ and $C\le-b$. Intersections force $R=a$ or $C=-b$, or are impossible for opposite mismatches. The slice argument uses only those fixed constants and independent perpendicular randomness conditional on the common central input. In the ridge case the growing-variance average works for either nonzero coefficient. Thus the same orientation is forced on almost every pair, again contradicting the correlation at one. This proves the uniform strict gap.

## 8. Bounding just one side in size

For completeness, fixing the number $m$ of rows also gives a uniform gap without degree assumptions. Choose maximizing row vectors $u_i$ and write $a_j$ for each column. The vector consisting of the $2^{m-1}$ sign scores $|\epsilon\cdot a_j|$ (one representative per antipodal pair of row signs), followed by $\|\sum_i a_{ij}u_i\|$, is positively homogeneous in the column. The sum of these vectors can be preserved using nonnegative multiples of at most $2^{m-1}+1$ of them, by eliminating linear dependencies until independent. Indeed subtract a dependence scaled until a first positive weight reaches zero, reversing the dependence if necessary. This preserves $S$ and the score $V$ at the chosen row vectors with columns reoptimized, so the new optimum is at least $V$. Compactness at those bounded sizes and the finite theorem now give the claim. Transposition handles bounded column count.

These results force both side sizes and the maximum degree to escape every fixed bound along extremizing sequences. They leave the general limiting optimization open.
