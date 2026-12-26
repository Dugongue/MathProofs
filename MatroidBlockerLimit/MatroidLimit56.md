# The sharp high-rank limit for blocking two matroid targets

The cost of blocking every clean rectangle with a prescribed rank on one side and full rank on the other increases when both ground ranks grow. We determine its exact limit for arbitrary matroids. We also show that asymptotic equality forces the allowed pairs to have uniform density across all large subrectangles.

The upper construction prescribes the common neighborhoods of a random bipartite graph as hyperplanes of two paving matroids. The lower bound works without any representation of the matroids or compatibility of the graph with their flats.

## 1. Problem and theorem

Let two finite matroids have ground sets grouped into row and column sites. Each site has positive mass. Rank of a site set is rank of the union of its elements. Let $D,E$ be the minimum masses of sites whose deletion lowers full row and column rank, respectively. Inactive sites of rank zero can be removed. A forbidden pair costs the product of endpoint masses, and $w$ denotes the total cost.

Fix integers $r,s\ge2$. Say the forbidden pairs block the two targets if no rectangle consisting entirely of allowed pairs has either of the following rank profiles.

- Row rank at least $r$ and full column rank.
- Full row rank and column rank at least $s$.

**Theorem 1.** As both ground ranks tend to infinity, the sharp universal lower limit is
$$
 \liminf \frac{w}{DE}\ \ge\
 \Gamma_{r,s}:=\min_{0\le z<1}
 \frac{1-z}{(1-z^r)(1-z^s)}.
$$
There is a sequence attaining this limit with unit masses and one element per site. The minimizing $z=z_*$ is unique and interior.

For example $\Gamma_{2,2}=27/32$. The universal bound without growing ranks is $(r+s-1)/(rs)$ by [Prescribed Rank Rectangles, Theorem 2](../PrescribedRankRectangles/PartialMinor55.md). The limit here applies even when the two ground ranks grow at unrelated rates.

**Theorem 2.** Along any sequence attaining $\Gamma_{r,s}$, remove rank-zero sites. The row mass divided by $D$ tends to $1/(1-z_*^s)$ and the column mass divided by $E$ tends to $1/(1-z_*^r)$. Under the probability measures obtained by normalizing these active masses, the allowed-pair indicator $W$ satisfies
$$
 \sup_{S,T}\left|\int_{S\times T}(W-z_*)\right|\longrightarrow0,
$$
where the supremum is over all row and column site subsets.

For a matrix with minimum nonzero column and row combination supports $D,E$ and rank tending to infinity, an erasure pattern destroying all wholly surviving nonsingular minors of order $t\ge2$ must therefore cost at least $(\Gamma_{t,t}-o(1))DE$. Use its row and column matroids as in the cited theorem. This conclusion needs no single low-rank completion of the remaining entries. Sharpness here concerns arbitrary matroids. Representability of the extremal construction is left open.

## 2. Reductions and the scalar optimization

Normalize $D=E=1$. For induction also allow either target to be one and take $\Gamma_{1,s}=\Gamma_{r,1}=1$, consistent with the formula. In this case each active site on the side with target one blocks full rank on the opposite side, giving cost at least one.

For $r,s\ge2$ the minimum is below one, by considering small positive $z$. The objective diverges at one, and the critical equation is
$$
 1=\frac{r z^{r-1}}{1+\cdots+z^{r-1}}
    +\frac{s z^{s-1}}{1+\cdots+z^{s-1}} .
$$
The right side increases strictly from zero to two, by dividing each denominator by its highest power. The minimum is unique. Reducing either target strictly increases the minimum: at an interior minimizer for the reduced problem the original objective is strictly smaller, and the boundary case has value one.

Consider subsequences approaching a proposed limiting cost at most $\Gamma_{r,s}$, with both ground ranks diverging. Strip inactive sites. Suppose a minimum forbidden row degree tends to zero, where degree counts the mass of opposite neighbors. Contract that row site and delete its forbidden column neighbors as in [Prescribed Rank Rectangles, Section 3](../PrescribedRankRectangles/PartialMinor55.md). Its rank $h$ must be less than $r$, or it already succeeds with the surviving columns. Take $h$ fixed on a subsequence. The residual blocks the targets $r-h,s$ with row deletion threshold at least one and column threshold at least $1-o(1)$, since adjoining the contracted site lifts any successful rectangle. Both ground ranks still diverge. The induction hypothesis forces strictly greater limiting cost. This is impossible, and the transposed reasoning applies as well. Thus along the sequences under study both minimum degrees are bounded below and both active masses are bounded by some $K$.

We record the optimization used later. For $R,C\ge1$ and $0\le z\le1$ define
$$
 \Phi(R,C,z)=RC(1-z)+C[1-R(1-z^s)]_+
                       +R[1-C(1-z^r)]_+ ,
$$
where the brackets denote positive part. Then $\Phi\ge\Gamma_{r,s}$ with equality only at
$$
 (R,C,z)=\left(\frac1{1-z_*^s},\frac1{1-z_*^r},z_*\right).
$$
Indeed at $z=1$ the value is $R+C$. Otherwise decrease $R,C$ if needed to the upper limits $A=1/(1-z^s)$, $B=1/(1-z^r)$, strictly reducing the value whenever a change occurs. On $[1,A]\times[1,B]$ the expression is affine separately, so is a convex interpolation of the corner values. The corner $(A,B)$ gives the objective. At $(1,B)$ the value is $B(1-z+z^s)$, exceeding or equaling $AB(1-z)$ by $ABz^s(z-z^s)$, and similarly at $(A,1)$. At $(1,1)$ the value is $1-z+u$, $u=z^s+z^r$. If $u\ge z$ this is at least one. Otherwise
$$
 (1-z+u)(1-u+z^{r+s})-(1-z)
 =u(z-u)+(1-z+u)z^{r+s}>0 .
$$
These comparisons give the assertion including uniqueness.

## 3. Conditioning by a sample of heavy sites

We adapt the moment method of [High-Rank Rigidity](../HighRankRigidity/HighRankRigidity50.md). A difficulty for arbitrary forbidden pairs is that two parallel elements can have completely different neighborhoods. The following observation uses closure of sampled allowed sites instead of trying to approximate arbitrary patterns.

**Lemma 3.** Suppose a family $H$ of row sites has mass at most $K$ and collective rank at most $d$. For any distribution on column sites, there is a list of $b$ sites in $H$ such that the following holds. For a random column, take the list members allowed at that column. The expected mass of allowed sites of $H$ not in their closure is at most $Kd/b$. Here a site lies in the closure if its addition does not increase rank.

*Proof.* For nonempty $H$ draw the list independently by mass. Fix a column. Reading only allowed draws, each new draw has conditional probability of increasing the span equal to the still-uncovered allowed mass divided by the mass of $H$. That mass is nonincreasing, and the total number of increases is at most $d$. Taking expectations gives the bound for the final uncovered mass. Average over the columns and choose a list attaining the bound. The empty case uses the empty list. $\square$

Fix small $\theta>0$. Use decreasing thresholds $\lambda_1,\dots,\lambda_m$ with $m>1+2K/\theta$. At stage $i$ on each side repeatedly set aside any remaining collection of rank at most $h=\max(r,s)-1$ and mass greater than $\lambda_i$ until none remains. Through this stage the removed rank on either side is at most $d_i=hK/\lambda_i$ by subadditivity. Start with $\lambda_1=1$. Given $\lambda_i$, choose
$$
 b_i=\lceil Kd_i/\theta\rceil,\qquad
 0<\lambda_{i+1}<\min\{\lambda_i/2,\theta/((h+1)2^{b_i})\}.
$$
Some stage $i+1$ removes mass at most $\theta$ on both sides combined. Call the earlier removals heavy, this last stage intermediate, and the remaining sites residual. Their masses $R,C$ are at least one for sufficiently large ground ranks, since all set-aside sites together have bounded rank and therefore cannot span. In the residual domain any site family carried by a flat of rank at most $h$ has mass at most $\lambda_{i+1}$.

Let $z$ be the proportion of allowed pairs on the residual rectangle by product mass. Write $\alpha$ for the average mass of forbidden heavy-row neighbors of a residual column and $\beta$ for the transposed quantity. Then
$$
 w\ge RC(1-z)+C\alpha+R\beta.
$$

Apply Lemma 3 on heavy rows with the distribution of residual columns by mass and length $b_i$. Partition residual columns by their allowed patterns on that list. Select a cell by mass and then $s$ independent columns by mass within it. The chance that they fail to span rank at least $s$ is at most $\theta$. In fact until rank $s$ is reached the sites which fail to raise rank have residual mass at most $\lambda_{i+1}$. Divide by the cell mass, sum over the draws and average over at most $2^{b_i}$ cells, using $C\ge1$.

When the column rank reaches $s$, their common allowed row sites cannot span. Even after adjoining all heavy rows in the closure of their common allowed list members the rank does not increase. The complement of this enlarged row set must have mass at least one. Its expected heavy contribution is at most $\alpha+\theta$: the closure uses the same list for all columns in the cell and the first column is marginally a mass-proportional residual column. Lemma 3 bounds the allowed mass missed by that closure. The intermediate contribution is at most $\theta$.

For a residual row let $v$ be the fraction of allowed columns in the selected cell. Its probability of being common to all $s$ allowed neighborhoods is $v^s$. The mean of $v$ over residual rows and selected cells is $z$. Convexity bounds the expected complement on residual rows by $R(1-z^s)$. We obtain
$$
 \alpha+R(1-z^s)\ge1-3\theta,\qquad
 \beta+C(1-z^r)\ge1-3\theta
$$
by the two orientations. Thus $w\ge\Phi(R,C,z)-6K\theta$. Letting $\theta$ tend to zero proves the induction and the lower bound of Theorem 1.

## 4. Attaining the limit

Fix $z=z_*$. On two vertex sets of size $n$ choose each pair independently to be allowed with probability $z$. For every $s$-set of columns prescribe its common allowed row neighborhood as a row hyperplane. Independently of this prescription use the transpose rule with $r$-sets of rows to prescribe the column hyperplanes.

For arbitrarily large $n$ there are choices with all prescribed row sets of size $(z^s+o(1))n$, and their pairwise intersections for distinct defining sets of size at most $(z^{s+1}+o(1))n$. Indeed a common neighborhood count for $j$ fixed columns is a sum of independent indicators of mean $z^j$. The probability of deviation by more than $n^{2/3}$ is at most $2\exp(-n^{1/3}/2)$ by the bounded exponential moment inequality for centered indicators. Apply a union bound for all sets of sizes $s$ through $2s$, using the union of two defining sets for the intersection assertion. The same proof gives the transposed bounds with $r$ and the density of allowed pairs $z+o(1)$, simultaneously.

Choose the row rank $k$ to be the integer part of $n(z^s+z^{s+1})/2$. Every prescribed set eventually has size at least $k$ and two different ones meet in at most $k-2$ points. Declare the bases to be the $k$-sets not contained in a prescribed set. Every $(k-1)$-set extends to a basis, since it lies in at most one prescribed set, which is proper. For basis exchange remove an element of the first basis absent from the second. If the remainder lies in no prescribed set, any exchange works. Otherwise take an element of the second basis outside the unique such set. If this chosen element could be in the first basis, it would have to be the removed one, which was absent from the second. Thus exchange holds. This defines a matroid in which every smaller set is independent and the prescribed sets are hyperplanes. Its largest nonspanning set has size $(z^s+o(1))n$, so its minimum deletion size is $(1-z^s+o(1))n$. Construct the column matroid identically with $r$ replacing $s$.

Any $s$ columns have a common allowed neighborhood failing to span, and the analogous fact holds for $r$ rows. Both targets are blocked. Both ranks diverge and the normalized forbidden weight tends to $\Gamma_{r,s}$, proving sharpness.

## 5. Uniformity across subrectangles

Suppose equality holds in the limit. Normalize as before. The active cost also tends to $\Gamma_{r,s}$ by the lower bound. Use the construction of Section 3 with $\theta$ tending to zero sufficiently slowly that the removed ranks always lie below the corresponding ground ranks. This is possible since for each fixed $\theta$ all rank bounds there are constants. By boundedness and the unique minimizer of $\Phi$, the residual parameters converge to the triple in Section 2.

The residual rectangle alone therefore has cost tending to $\Gamma_{r,s}$. Every active site has forbidden degree bounded away from zero by Section 2. The discarded active mass on either side must thus tend to zero. This proves the asserted limits on total active masses and density. Moreover any flat of rank at most $h$ contains vanishing mass, since it has at most $\lambda_{i+1}$ mass in the residual set and $\lambda_{i+1}\le\theta$.

Use the normalized active probability measures from now on. For $s$ independent columns the probability of rank below $s$ tends to zero by the flat-mass assertion. Thus their common allowed row proportion $Z_s$ is at most $z_*^s+o(1)$ except with vanishing probability, since the common neighborhood must lose at least one unit of original row mass to fail to span. Write $p(x)$ for the allowed proportion at row $x$. We have
$$
 \mathbb E Z_s=\mathbb E_x p(x)^s\ge(\mathbb E_x p(x))^s\longrightarrow z_*^s
$$
in the sense that the lower bound tends to $z_*^s$. Hence $Z_s$ tends to $z_*^s$ in mean absolute deviation and $p(x)$ tends to $z_*$ in mean square. For the latter, the strictly convex function $u^s$ lies strictly above its tangent at $z_*$ outside every neighborhood of $z_*$, with a uniform positive gap there, and the mean gap tends to zero. The column proportions obey the same conclusion by transposition.

Write $Z_2(y,y')$ for the common allowed proportion of two columns. Conditional on these columns, the expected value of $Z_s$ is
$$
 \int W(x,y)W(x,y')p(x)^{s-2}\,dx .
$$
For $s=2$ the last factor is one. This expression differs from $z_*^{s-2}Z_2(y,y')$ by $o(1)$ uniformly, by the convergence of $p$. Conditional averaging preserves convergence in mean absolute deviation, so $Z_2$ tends to $z_*^2$ in that sense. Consequently
$$
 \mathbb E_{y,y'}\left|\int (W(x,y)-z_*)(W(x,y')-z_*)\,dx\right|\longrightarrow0.
$$
By Cauchy-Schwarz in $x$, the square of the integral in Theorem 2 for any $S,T$ is bounded by the last expectation. This proves the uniform conclusion. $\square$
