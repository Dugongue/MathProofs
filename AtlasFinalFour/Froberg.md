# Fröberg's formula after quadrics by tangent spaces and complementary shadows

**Theorem.** For all sufficiently large $m$ over any infinite field, take $m$ general quadrics in $m+1$ variables and any finite list of further general forms of degrees $e_j\ge\lceil7m/10\rceil$. Their quotient has Hilbert series

$$
\left[\frac{(1-z^2)^m\prod_j(1-z^{e_j})}{(1-z)^{m+1}}\right]_+ .
$$

Truncation removes the first nonpositive coefficient and everything after it. The threshold on $m$ is uniform in the list and characteristic. The argument takes place over the algebraic closure and uses only open rank conditions to descend.

The key estimate keeps *both* kernels of a multiplication pairing. An infinitesimal change preserving the rank annihilates their product. A missed squarefree monomial then forces a positive fraction of its divisors on one side into a small family. Concentration upgrades this fraction to almost all divisors after a subexponential enlargement.

## Points and shadow estimates

Write $A$ for the quotient by the quadrics,

$$
N=2^m,\qquad H(j)=\dim A_j=\sum_{k=0}^{\min(j,m)}\binom mk .
$$

Empty sums are zero and $H(j)+H(m-1-j)=N$. We use the following two properties of general quadrics.

First, $A$ is the homogeneous coordinate ring of $N$ reduced points in uniform position, meaning that degree $j$ on any $l$ points has rank $\min(H(j),l)$. Here are details to ensure the characteristic convention. The first $m-1$ quadrics cut out a smooth integral curve by Bertini for very ample embeddings and connectedness of positive-dimensional projective complete intersections. A general last quadric cuts it simply, since values and first jets are independent. The ordered-pair incidence over distinct curve points is a vector bundle by independent evaluations, so the generic permutation group is doubly transitive. There is a section with just one double zero and otherwise simple zeros. Indeed for a general curve point $P$ only finitely many other points can have tangent through $P$, since the incidence of such pairs has dimension at most one by projection to the point of tangency. Here the curve is not a line. A general hyperplane through $P$ avoids those finitely many points and does not contain the tangent at $P$. Each remaining tangent line imposes two conditions within the hyperplane system through $P$, so the one-dimensional family of such lines is avoided in the sense that none is contained in the hyperplane. Take the product of two such hyperplanes with disjoint residual intersections.

Deform this section by $t$ times a quadric with prescribed nonzero value at $P$ and a freely chosen first derivative. Locally the cover is $t=u^2(a+bu+\cdots)$ with $a,b\ne0$ by choosing that jet. The ramified extension of Laurent series fields has degree two and is separable even in characteristic two. All other points lift simply. This yields a transposition in the group of the simple-section cover by restriction to the punctured formal disc. Double transitivity gives the full symmetric group. At every degree some subset of size $H(j)$ is independent, hence so is every such subset by transitivity. Only finitely many degrees are needed by stabilization. The homogeneous ideal is saturated by the complete intersection property. See also [Entin on sectional monodromy](https://arxiv.org/abs/1805.05454).

Second, for every $W\subset A_i$, $0\le i\le j\le m$,

$$
\dim(A_{j-i}W)/H(j)\ge\dim W/H(i).
$$

For fixed dimensions any universal lower bound on product rank is open on the complete-intersection locus, by projecting the closed failure condition from the relative Grassmannian. The same applies to two varying subspaces. Thus we can prove such estimates at $x_1^2,\ldots,x_m^2$ with free variable $z$. Degree $j$ monomials correspond to subsets of $[m]$ of size at most $j$, filling the rest with $z$. A uniform monomial has subset size distributed as $\binom mk/H(j)$ for $k\le j$. In adjacent levels the size stochastically increases by at most one under common quantiles. Indeed the size distribution in level $j+1$ dominates that at $j$ by truncation, and is dominated by the latter shifted up by one by the decreasing ratios $\binom mk/\binom m{k-1}$. Using initial segments of one random permutation couples the monomials by divisibility. Apply this to the leading monomials of a row-reduced basis of $W$. Every nonzero multiple of a leading monomial remains leading in the corresponding product, giving the bound.

## Rank strata and the tangent estimate

Fix $e\ge 7m/10$, $T=e+t\le m-2$, $a=m-1-T$. For a nonzero $\lambda\in A_T^*$ let $K_i$ be the kernel on $A_i$ of the pairing $\lambda(uv)$ against $A_{T-i}$ and let $r_i$ be its codimension. Write $r=r_t$. We prove that each affine stratum with prescribed ranks has dimension

$$
L\le rH(T)/H(t). \tag{1}
$$

This is immediate for $r=H(t)$. Otherwise let $i$ be the first deficient degree through $t$. As $r_j=r_{T-j}$ and $r_j/H(j)$ is nonincreasing by the shadow estimate applied to $K_j$, we have $H(i-1)\le rH(T)/H(e)\le 2r$. A nonzero $g\in K_i$ vanishes at at most $H(i)-1$ points, so multiplication by it is injective on $A_{T-i}$ since $H(T-i)\le N-H(i)$. Counting its projective parameters and then the annihilator of its products gives

$$
L\le H(i)-1+H(a+i)-H(a). \tag{2}
$$

At any point of the stratum its tangent variations annihilate $K_tK_e$. In bases displaying an invertible $r$ by $r$ block and zero elsewhere, differentiate the bordering minors of size $r+1$. This proves the assertion without any separability assumption on the rank map. Therefore $L$ is bounded by the maximum codimension of a product of two subspaces in $A_t,A_e$, each of codimension $r$. Estimate this maximum in the monomial model by the open condition above.

Take pivot sets in both factors. A degree-$T$ monomial indexed by $X$ of size $k$ is covered if $X$ partitions into two pivot subsets of sizes at most $t,e$, respectively. The two powers of $z$ then automatically fill the required degree. The uncovered family bounds the codimension from above.

## A density estimate for uncovered sets

Let $\mathcal F$ be a family of $k$-sets and suppose at least half the $s$-subsets of each member belong to a fixed collection of at most $r$ sets. Suppose along a sequence $k/m\to w$, $s/m\to v>0$, $\log_2 r/m\to x$. With $h$ binary entropy, we claim

$$
\limsup m^{-1}\log_2|\mathcal F|
\le h(w)-\frac{w}{v}\max(0,h(v)-x). \tag{3}
$$

On the $s$-subsets of a fixed member let distance count replacements, and measure distance to the good half. Its mean is $O(\sqrt m)$ by bounded differences. Indeed expose a uniform ordered sample without replacement. The conditional expectations for any two possible next values differ by at most one by transposing these two values in all completions. The martingale variance is at most $s$, and distance zero has probability at least half. Markov's inequality now puts all but $o(1)$ of the subsets within $m^{2/3}$ replacements of that collection, uniformly in the member. The enlarged collection has size at most $r\,2^{o(m)}$ by summing $\binom mj^2$ for $j\le m^{2/3}$.

Take a uniform member in random order and write $b_j$ for the conditional entropy in bits of the $j$-th element given its predecessors. The entropy of its first $s$ elements as an unordered set is at most $\log_2 r+o(m)$ by the preceding estimate and the binary indicator of the exceptional event. The deficits $\log_2(m-j+1)-b_j$ are nondecreasing. Conditional on any prefix, the next two elements are exchangeable with common law $p$ and avoid the diagonal. Their mutual information is at least $-\log_2(1-\sum p_i^2)$ by grouping the diagonal and its complement in relative entropy. This is at least $\log_2((m-j+1)/(m-j))$. Average over prefixes. Thus the full deficit $\log_2\binom mk-\log_2|\mathcal F|$ is at least $k/s$ times the initial deficit. This proves (3).

## Excluding a violation

Suppose (1) fails for arbitrarily large $m$. Pass to a subsequence with

$$
t/m\to u,\quad a/m\to v,\quad m^{-1}\log_2 r\to x,\quad y=1-h(u).
$$

We have $u+v\le0.30$, and the right side of (1) has exponential rate $x+y$. By (2) the upper rate of $L$ is at most $h(0.30)<1$. Hence $x<h(u)$ and $u>0$. With $I$ the inverse of $h$ on $[0,1/2]$, (2) and $H(i-1)\le2r$ give

$$
0.30\ge u+I(x+y)-I(x). \tag{4}
$$

Choose a largest uncovered layer and pass to a further subsequence with $k/m\to w$. Its upper rate must be at least $x+y>0$, so $0<w<1$. Split each $k$-set uniformly into sizes $s=\min(t,\lfloor k/2\rfloor)$ and $k-s$, which fit the two factors. Since every split fails, on at least one side half the subsets are missing pivots. Divide the family by this choice and apply (3) to the larger class, keeping the chosen side fixed along a subsequence.

If $w\ge2u$, the limiting chosen size fraction $z$ is either $u$ or $w-u$, hence $u\le z\le1-u$ and $z<w$. Its upper rate is at most $1-(w/z)(h(u)-x)<x+y$, impossible. Otherwise $z=w/2$ and

$$
x+y\le h(w),\qquad x\ge y+2h(w/2)-h(w)\ge y+w.
$$

The last inequality follows by differentiating $2h(w/2)-h(w)$, whose derivative is $\log_2((2-w)/(1-w))\ge1$. Thus $h(w)-w\ge2y$. Let $J$ invert $h(w)-w$ on $[0,1/3]$, whose maximum is $\log_2(3/2)$. Necessarily $2y\le\log_2(3/2)$ and $x\ge y+J(2y)$. Convexity of $I$ in (4) now forces

$$
0.30\ge u+I(2y+J(2y))-I(y+J(2y)). \tag{5}
$$

Here are reproducible rational bounds for the short numerical inequality contradicting (5). Values $u<0.19$ are excluded by $2(1-h(0.19))>\log_2(3/2)$. On each interval $[j/10000,(j+1)/10000]$ replace $u$ in the first term by the lower endpoint and $y$ by $1-h((j+1)/10000)$, rounded down to a multiple of $10^{-5}$. Round $J(2y)$ down to that mesh as well. These changes give a lower bound by monotonicity of the increment of a convex function. Skip intervals where either inverse argument is above its domain. Round the positive $I$ down and the subtracted $I$ up. Conservative lower bounds grouped by hundredths from $0.19$ through $0.29$, in order, are

$$
0.324,\ 0.309,\ 0.303,\ 0.3006,\ 0.3004,\ 0.3006,\
0.302,\ 0.305,\ 0.309,\ 0.313,\ 0.319 .
$$

For an integer-only verification, with $M=100000$ use the following pseudocode. Take $0^0=1$. Each search is monotone on its indicated range.

~~~
ge(b,c) = (M^M >= 2^c * b^b * (M-b)^(M-b))
for j = 1900,...,2999:
    b = 10*(j+1)
    Y = M - (largest c in [0,M] with ge(b,c)) - 1
    if ge(floor(M/3),2*Y+floor(M/3)) is false:
        continue
    W = smallest i in [0,floor(M/3)] with ge(i,2*Y+i), minus 1
    if 2*Y+W > M: continue
    P = smallest i in [0,M/2] with ge(i,2*Y+W), minus 1
    Q = smallest i in [0,M/2] with ge(i,Y+W)
    assert 10*j+P-Q > 30000
~~~

In the first skip the tested threshold is a multiple of $1/M$. The maximum lies strictly between $58496/M$ and $58497/M$ and the mesh point $\lfloor M/3\rfloor/M$ already exceeds $58496/M$ in function value. Thus this skip is valid. This contradiction proves (1).

## From dimensions to the entire series

For fixed $T\le m-2$, stratify nonzero functionals simultaneously by the ranks of all active degrees. Write $cH(T)$ for the affine stratum dimension. By (1), annihilating $f_jA_{T-e_j}$ imposes at least $cH(T-e_j)$ independent linear conditions on $f_j$ for each fixed functional. Over its projectivization the incidence dimension is therefore at most

$$
\dim(\text{parameter space})-1+c\left(H(T)-\sum_j H(T-e_j)\right).
$$

As $0<c\le1$, the generic fiber dimension bound gives maximal rank of the map from the direct sum of the multiplier spaces to $A_T$, both when the sum fills the target and when it does not.

For $T\ge m-1$ and any active degree $e$, symmetry gives $H(e)+H(T-e)\ge H(T)+1$. Add images one at a time. For previous span $W$ choose $\min(\dim W,H(T)-H(T-e))$ coordinates independent on $W$. A form of degree $e$ can vanish on precisely these coordinates by uniform position and the strict dimension inequality. Its product with $A_{T-e}$ has dimension $H(T-e)$ on the remaining points and vanishes on the chosen ones. This gives the maximal possible sum dimension and hence the generic assertion. Only finitely many degrees need checking, since one form nonvanishing on the points fills every degree from its degree plus $m$ onward.

For at least two extras, order the degrees increasingly. At $T=e_1+e_2-1$ their multiplier dimensions already sum to at least $N$ by symmetry. Thus the quotient reaches zero before any pair term in the extra factors. Up to that point the computed maximal ranks give exactly the positive truncation. With one or no extra there are no pair terms. This proves the theorem.

The argument addresses an unrestricted count in a particular mixed-degree range. It leaves the full conjecture open. For the general formulation see [Trung](https://arxiv.org/abs/1803.04997), and for the distinct equal-degree problem see [Boij, Dannetun and Lundqvist](https://arxiv.org/abs/2605.03872).
