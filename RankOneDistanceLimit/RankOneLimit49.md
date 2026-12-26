# The high-rank limit of distance to rank one is 27/32

When rank two is allowed, the sharp distance from a matrix with minimum column and row supports $D,E$ to rank one is $3DE/4$. As the source rank tends to infinity the optimal constant changes. We determine the new constant over arbitrary fields and show that limiting equality forces specific support densities. The construction uses projective points over the field of three elements inside a larger field.

## 1. Statement

Group rows and columns into sites of arbitrary finite dimensions with positive real masses. Support is the total mass of sites on which a vector is nonzero. Matrix weight $w$ sums the products of endpoint masses over nonzero blocks.

**Theorem 1.** For any sequence of matrices $L$ whose ranks tend to infinity, with nonzero column and row combinations of supports at least $D,E$ respectively, and any matrices $M$ of rank at most one,
$$
 \liminf \frac{w(L-M)}{DE}\ge \frac{27}{32}.
$$
The positive support bounds, fields, masses and dimensions may vary. The constant is attained in the limit by symmetric scalar matrices over the single field $\mathbb F_3(T)$, with unit site masses and a rank-one competitor with full support.

**Theorem 2.** Suppose the ratio tends to $27/32$. Ignore inactive sites of the difference $N=L-M$. Then the active row and column masses divided by $D,E$ respectively tend to $9/8$. Under independent sampling proportional to mass, the probability of a zero block tends to $1/3$. The zero-neighbor proportion of a random site on either side tends to $1/3$ in mean square. For two independently sampled sites on the same side the proportion of their common zero neighbors tends to $1/9$ in mean absolute deviation.

These are assertions about the support pattern of the difference. We do not claim that every limiting example has a prescribed geometry.

## 2. Two-site inequalities

Rescale to $D=E=1$. We need only consider sequences with $w(N)\le c<1$. For the lower bound one may pass to a subsequence approaching any proposed smaller limit. The difference has rank $t\to\infty$. Its column space contains a subspace of codimension at most one with minimum support at least one, by intersection with the column space of $L$. Indeed adding the two column spaces increases the dimension of the latter by at most one. The analogous statement holds for rows.

In particular if two column sites together supply at least two independent scalar columns of $N$, the union of their nonzero row neighborhoods has mass at least one. Their span intersects the distinguished column subspace nontrivially. This assertion holds even for one column site of local rank at least two. It also holds in the opposite direction.

Ignore inactive sites. Both total masses are at least one. Every row site has nonzero degree at least $1-c$, where degree measures the mass of its nonzero neighbors. To see this take a row site of degree $x<1$ and delete its neighboring columns. The distinguished row subspace restricts injectively, but the row rank falls by at least one. Hence the residual row space equals the restricted distinguished row subspace and has minimum support at least $1-x$. The residual active row mass is at least one, since its column space still intersects the distinguished column subspace nontrivially for $t\ge3$. Thus $c\ge1-x$. The same holds for columns. In particular each total mass is at most $K=c/(1-c)$.

For either side group the local rank-one sites according to the line spanned in the corresponding space of scalar rows or columns. We call these line classes. Members of a class have identical neighborhoods. Two active sites fail the independence test above only when they belong to the same line class. Higher local ranks do not need to be split.

## 3. Removing heavy classes without losing their contribution

The complication in averaging the two-site inequalities is that even independent samples of the sites may hit the same line with appreciable probability. We separate a finite number of heavy classes, and condition on a coarser classification of their neighbors.

Pass to a subsequence on which the total masses and weight converge, and the masses of the ordered line classes on either side converge coordinatewise. Order by decreasing mass, padding by zeros. Such a subsequence exists by boundedness and diagonal extraction. The two limiting series are summable with sums at most $K$ separately.

Let $h$ tend to infinity through positive integers. At stage $h$ choose a sufficiently late matrix in this subsequence so that all class masses up to $g=2^{2h}$ on both sides are within $1/g^2$ of their limits, and $t>g+2$. Call the first $h$ classes heavy, the next ones through $g$ intermediate, and keep all remaining sites in the residual sets. The intermediate masses tend to zero by summability. The largest residual line class has mass at most $K/g$ by ordering.

Write $R,C$ for the residual row and column masses. Both are at least one. Indeed the removed row sites span at most $g$ scalar row directions. Therefore in the distinguished column space of dimension at least $t-1$ we can impose vanishing on those sites and still find a nonzero vector. It has mass at least one on the residual rows. The column argument is the same.

Let $z$ be the proportion of zero blocks in the residual rectangle under product sampling by mass. For a residual column let its heavy degree be the mass of nonzero heavy row neighbors. Write $\alpha$ for its average heavy degree. Define $\beta$ similarly for residual rows. Thus
$$
 w(N)\ge RC(1-z)+C\alpha+R\beta.
$$

Partition residual columns by their zero patterns on the first $h$ row classes. There are at most $2^h$ cells. Draw a cell with probability proportional to mass and then two independent mass-proportional columns within it. Each marginal is uniform by mass on the residual columns. The probability of both columns belonging to the same line class is at most
$$
 \frac{2^h K}{g C}=o(1).
$$
Indeed inside a cell of mass $s$ it is at most $K/(gs)$ by the maximum individual class mass, and multiplication by $s/C$ cancels the denominator.

The expected union of the two nonzero neighborhoods has mass at least $1-o(1)$ by Section 2. The heavy rows contribute exactly $\alpha$ since the two heavy patterns coincide, and the intermediate rows give $o(1)$. For a residual row and cell let $u$ be the fraction of that cell at which the row is zero. The probability that both selected columns are zero on it is $u^2$ conditionally. The joint average of $u$ over residual rows and cells is $z$. Thus the expected union on residual rows is at most $R(1-z^2)$ by the nonnegativity of variance. Transpose for the other side, obtaining
$$
 \alpha+R(1-z^2)\ge1-o(1),\qquad
 \beta+C(1-z^2)\ge1-o(1).
$$
In particular a heavy class helps to meet a union constraint only through the actual weight charged for it.

## 4. Optimizing the bound

Write $[x]_+=\max(x,0)$. Up to $o(1)$ the lower bound is
$$
 \Phi(R,C,z)=RC(1-z)+C[1-R(1-z^2)]_+
                  +R[1-C(1-z^2)]_+ .
$$
For $z=1$ this is $R+C$. Otherwise set $a=1/(1-z^2)$. Decreasing either variable above $a$ to $a$ can only decrease the value, strictly if the variable changes. On $[1,a]^2$ the function is bilinear plus affine terms, so its minimum occurs at a corner. Here are all distinct corner values:
$$
\begin{aligned}
 \Phi(1,1,z)&=1-z+2z^2\ge 7/8,\\
 \Phi(1,a,z)&=(1-z+z^2)/(1-z^2)>6/7,\\
 \Phi(a,a,z)&=1/((1-z)(1+z)^2)\ge27/32 .
\end{aligned}
$$
The second estimate uses $1-7z+13z^2>0$. The denominator in the third has unique maximum at $1/3$ by differentiation. Hence the unique minimizer is $z=1/3$, $R=C=9/8$, by bilinear interpolation from the four corners. This proves the lower bound of Theorem 1.

## 5. What equality forces

If the original ratio tends to $27/32$, boundedness, continuity and uniqueness force the minimizing parameters just found on the extracted sequence. The residual rectangle alone has weight tending to $27/32$, so the omitted mass tends to zero on both sides by the positive minimum degrees. In particular all fixed ordered line class masses have zero limit. Since the same extraction applies to any subsequence, the full active masses tend to $9/8$ and the largest line class mass tends to zero on both sides along the original sequence. The overall zero proportion tends to $1/3$.

Draw two independent columns now from the full active domain. With probability $1-o(1)$ they are independent in the sense of Section 2, so their common zero neighborhood has mass at most the active row mass minus one. Its expected mass, divided by active row mass, is the mean square of row zero proportions. Therefore this mean square is at most $1/9+o(1)$ and at least the square of the mean, tending to $1/9$. The variance tends to zero. Also the common zero proportion is bounded by $1/9+o(1)$ except with vanishing probability and has mean tending to $1/9$, which gives convergence in mean absolute deviation. The transposed argument completes Theorem 2.

## 6. A matching family

Let $t\ge3$ and take one nonzero representative for each one-dimensional subspace of $\mathbb F_3^t$, as rows of $X$. There are $(3^t-1)/2$ rows. Regard $X$ over the rational function field $\mathbb F_3(T)$ and put
$$
 h=(1,T,\ldots,T^{t-1})^{\mathsf T},\qquad
 P=I-\frac{hh^{\mathsf T}}{h^{\mathsf T}h},\qquad
 L=XPX^{\mathsf T},\qquad
 M=-\frac{Xhh^{\mathsf T}X^{\mathsf T}}{h^{\mathsf T}h}.
$$
The denominator is a nonzero polynomial. The projection $P$ has rank $t-1$, and $X$ has full column rank since it contains representatives of the coordinate axes. Hence $L$ has rank $t-1$ and $M$ rank one. Every entry of $Xh$ is nonzero by independence of the monomials over the base field.

The column space of $L$ is the image under $X$ of the vectors perpendicular to $h$. A nonzero such vector $v$ cannot be proportional to a vector over $\mathbb F_3$, again by independence of the monomials. Thus its coordinates span a space of dimension at least two over $\mathbb F_3$. The map $x\mapsto x^{\mathsf T}v$ on $\mathbb F_3^t$ therefore has kernel dimension at most $t-2$. The number of projective zeros of $Xv$ is at most $(3^{t-2}-1)/2$, attained by $v=(T,-1,0,\ldots,0)^{\mathsf T}$. Both minimum nonzero supports of $L$ are consequently
$$
 D=E=4\cdot3^{t-2}.
$$
The difference $L-M=XX^{\mathsf T}$ has exactly $3^{t-1}$ nonzero entries per row, since its zero set there is the set of lines in an ordinary hyperplane over the base field. It follows that
$$
 \frac{w(L-M)}{DE}=\frac{27}{32}(1-3^{-t}).
$$
This proves attainment in the limit. $\square$

For comparison, [Exact Rank Distance, Theorem 1](../ExactRankDistance/RankDistance46.md) gives the sharp unrestricted source-rank constant $3/4$ at competitor rank one. The present limit uses the growth of the source rank to remove the contribution of repeated directions from the two-site averaging constraints.
