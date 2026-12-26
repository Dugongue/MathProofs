# Independent compact choices in rows of the Erdős similarity problem

For a row indexed by $i$ we place a point $w_i$ near a common center. We ask for further points at signed distances of order $v_j$ from $w_i$. The distances can vary with both indices. Our main result permits a continuum of independent choices at **every** entry, together with arbitrary changing polynomial phases in the row index. There are no lower bounds on the ratios of successive scales.

## 1. The result

Fix positive $u_i,v_j$ tending to zero, with $u_{i+1}\le q u_i$ for some $q<1$. There is a perfect compact $P\subset [1,2]$ of packing dimension one with the following property. For every $\eta>0$ there is a compact $E\subset[0,1]$ of length greater than $1-\eta$ for which the following configuration is impossible on any two tails of the indices.

Choose $0<a<b<\infty$, a positive integer $d$, and $x,w_i\in E$ satisfying
$$
 a u_i\le |w_i-x|\le b u_i .
$$
In each column choose any real coefficients $\alpha_{jr}$ with $|\alpha_{jr}|\le b$ and real polynomials $Q_{jr\ell}$ of degree at most $d$. Write $\{s\}$ for fractional part. At each pair $(i,j)$ independently choose $z_{ijr}\in P$ and require
$$
 c_{ij}=\sum_{r=1}^d \alpha_{jr} z_{ijr}
           \prod_{\ell=1}^d\{Q_{jr\ell}(i)\},\qquad
 a\le |c_{ij}|\le b,\qquad w_i+v_j c_{ij}\in E .
\tag{1}
$$
All parameters and choices in the configuration may depend on $E$. Even different choices of the index tails and of $d$ are allowed. The **same** $P$ works for all $\eta$ and both $P,E$ can serve any prescribed countable list of pairs of scale sequences.

With constant polynomials the row ratio hypothesis is unnecessary, since one can pass to a lacunary subsequence. Constant polynomials already allow independent offsets $z_{ij} v_j$ with $z_{ij}\in P$, up to any nonzero common dilation. A nonconstant example permits
$$
 c_{ij}=(2+\{\beta_j i^2\})z_{ij}
$$
for arbitrary real numbers $\beta_j$, by padding with constant polynomials and reusing a choice within a pair. Thus the conclusion excludes all nonconstant affine copies of these arrays, since the absolute dilation can be absorbed into the bounds and the signed dilation into the coefficients. The centers need not be specified as part of an infinite pattern since they are limits.

The packing dimension of $P$ cannot be increased. Replacing $P$ by a measurable set of positive length in $[1,2]$ would be impossible for any positive-measure compact $E$. Indeed by restricting the set of density points first, one obtains a positive-measure set of points $w$ with
$$
 |[w,w+2t]\setminus E|<t|P|\quad(0<t<t_0)
$$
for one common $t_0$, by the density theorem and countable exhaustion. Take $x$ a density point of this restricted set in $E$ and choose the $w_i$ there. Then each $w_i+v_j P$ meets $E$ as soon as $v_j<t_0$. This gives (1) with constant polynomials.

For context see [Mora Cuéllar and collaborators](https://arxiv.org/abs/2607.03584) and [the two-summand theorem with independent dilations](https://hexagonmath.org/pdf/2612.05234v1). The construction combines the ideas of the earlier papers *Avoidance of arrays with independent choices in every entry* and *Affine avoidance when the columns vary polynomially with the row*. We prove all required estimates. A key point is to cover a whole column of phases, uniformly even under an unbounded real multiplier, before choosing independent digits across rows. The result does not settle the conjecture for an arbitrary single infinite pattern.

## 2. Covering the phases

For fixed $d$ let $\mathcal C$ be the collection of functions on positive integers of the form
$$
 f(i)=\sum_{r=1}^d A_r\prod_{\ell=1}^d\{Q_{r\ell}(i)\},
$$
with arbitrary real coefficients and polynomials of degree at most $d$. For each fixed $\xi>0$ the vectors
$$
 (f(i_s)\bmod1)_{s=1}^m,\qquad f\in\mathcal C ,
$$
on any increasing arithmetic progression $i_s$ have a cover by $m^{O_{d,\xi}(1)}$ sets of maximum circle diameter at most $\xi$ for $m\ge2$. This holds also if an arbitrary real multiplier is applied to $f$.

Indeed substitute the progression into each polynomial and reduce every coefficient modulo one. This keeps the fractional parts unchanged. For each polynomial the integer parts at $s=1,\ldots,m$ then have only polynomially many possible lists. They are determined by comparisons of linear forms in $d+1$ coefficients with integers between zero and $(d+1)m^d$. Polynomially many hyperplanes in fixed dimension have polynomially many faces including boundary faces, by the elementary hyperplane arrangement bound. For each list, expand the products using the fractional part as the reduced polynomial minus its specified integer part. This gives a bounded number depending only on $d$ of real coefficients multiplying integer vectors with polynomially bounded entries. Reducing these coefficients modulo one and using a mesh of inverse polynomial size proves the claim. We may also cover any fixed number of such vectors simultaneously, using the product bound.

## 3. A circle test

Fix $R\ge2$, an integer $K\ge1$ and $0<p<1/8$. There exist a circle open set $B$ of length less than $p$, an integer $N$, and a nonempty finite set of digits $D\subset[0,1/(4R)]$ consisting of multiples of $1/N$, such that for all phases $a_l$ and speeds $1\le|s_l|\le R$, $1\le l\le K$, some digit $t$ satisfies
$$
 \operatorname{dist}(a_l+t s_l,\mathbb T\setminus B)>10\delta
 \quad(1\le l\le K),\qquad \delta=1/(20N).
\tag{2}
$$
Here $\mathbb T=\mathbb R/\mathbb Z$.

Take all multiples of $2/N$ in the indicated range. Mark each of $N$ equal half-open cells of the circle independently with probability $p/20$, taking their open $2/N$ neighborhoods as $B$. The expected length is at most $p/4$. For fixed phases and speeds, each coordinate visits any cell at most once, since it moves monotonically a total distance at most $1/4$ with steps of at least $2/N$. Each trial touches at most $K$ cells and each cell is used by at most $K$ trials. Greedily retaining disjoint trials gives at least $|D|/K^2$ of them. Thus failure to mark all the cells of at least one trial has probability exponentially small in $N$. Net phases and speeds at mesh $1/(10N)$ using actual admissible data. The number of net points is polynomial in $N$. By a union bound and Markov's inequality some realization works at every net point and has length below $p$. The margins imply (2).

## 4. A finite exclusion with tolerance

Use positive row scales $U_i$ and column scales $V_j$, each tending to zero, with $U_{i+1}\le q U_i$ for a fixed $q<1$. The finite test concerns centers $x,w_i\in E$ with $U_i\le|w_i-x|\le R U_i$ and offsets $V_j f_{jl}(i)$, where the $K$ functions $f_{jl}\in\mathcal C$ per column satisfy $1\le |f_{jl}(i)|\le R$ at all used rows. The functions are chosen after the test. Each entry may use a different $l$.

Choose the constants of (2), then fix $k>1/\delta$ integral. Choose a sufficiently large integer $m$ as specified below and an integer $H$ with $(1-(8R)^{-m})^H<p$. Put $M=Hm$ and choose $\epsilon>0$ so small that
$$
 \epsilon < 1/(100R),\qquad 100MR\epsilon<p,\qquad 2R H k\epsilon<\delta .
$$
Choose $M$ row indices in increasing order so the associated scales begin below $1/(10R)$ and successive ratios are at most $\epsilon$. Require that within each consecutive group of $m$ indices the indices form an arithmetic progression. This is possible on any tail by taking one sufficiently long common step.

Write the row indices as $i(h,s)$, $1\le h\le H$, $1\le s\le m$, in lexicographic order. From any column tail choose $Hk$ indices with scales starting below $\epsilon$ times the last row scale and with successive ratios at most $\epsilon$. Name the columns in that decreasing order
$$
 (H,1),\dots,(H,k),(H-1,1),\dots,(1,k).
$$
Write $V_{hj}$ for these scales and $f_{hjl}$ for the corresponding functions.

**Choosing frequencies.** For each $h$ we claim there are digits $t_{sj}\in D$ with the following property. Put
$$
 F_{h,s}=\sum_{j=1}^k t_{sj}/V_{hj},\qquad F_{h,0}=0 .
$$
For every real $A$ and every admissible list of column functions, there is a single $s$ for which all the phases
$$
 j/k + V_{hj} f_{hjl}(i(h,s))(A+F_{h,s})
 \qquad (1\le j\le k,\ 1\le l\le K)
\tag{3}
$$
are at distance greater than $8\delta$ from the complement of $B$.

Indeed, first fix the data and a row. Choose the digits in decreasing order of $j$. At each step (2) applies to the phases with all previously chosen digits included, and the new speeds are the $K$ function values in that row. The subsequent choices perturb this column's phases by at most $Rk\epsilon<\delta$. With independent uniform digits, the probability of success with margin greater than $9\delta$ in a given row is at least $|D|^{-k}$. Distinct rows are independent.

For uniformity, record the following vectors modulo one over the $m$ rows, for every $j,l,b$ with $1\le b\le k$, writing $f=f_{hjl}$:
$$
 (A V_{hj} f(i(h,s)))_s,\qquad
 \left(\frac{V_{hj}}{N V_{hb}} f(i(h,s))\right)_s.
$$
Use Section 2 at diameter $\delta/(1+kN)$. There are only polynomially many joint classes in $m$, uniformly in the scales, the progressions and $H$. Choose one realized tuple in each occupied class. The failure probability per representative is at most $\exp(-m|D|^{-k})$. Thus $m$ can be fixed initially to make the union bound less than one, separately at each stage. Since the digits are multiples of $1/N$ with numerators at most $N$, moving within a class changes (3) by at most $\delta$. This proves the claim.

**Locating a row.** For each selected row of scale $U$ take an independent uniform translate of the periodic union of half-open intervals of length $U/2$ and period $4RU$. Let $I_h(y)$ be the first position $s$ in group $h$ whose test does not contain $y$, or zero if all contain it. The expected length in $[0,1]$ of points having no zero label is $(1-(8R)^{-m})^H<p$. Fix translates making this cost below $p$ and delete those points. Also delete the closed collars of radius $3R\epsilon U$ about each test boundary. There are at most $10/U$ relevant boundaries per row, so these collars cost below $p$ in total.

Set
$$
 F(y)=\sum_{h=1}^H F_{h,I_h(y)} .
$$
Delete also the points of the unit interval with $y F(y)+\gamma\bmod1\in B$, for a shift $\gamma$ giving cost below $p$ by averaging.

If the center and row points survive, take a group $h$ with $I_h(x)=0$. Every row point $w=w_{i(h,s)}$ has $I_h(w)=s$ and agrees with $x$ in all earlier groups. Indeed earlier tests are unchanged by the displacement by the collars and the scale separation. The current test changes since the displacement exceeds the interval length and is smaller than the gap. Moreover all labels at $w$ are unchanged by displacements of size at most $2R$ times the largest selected column scale.

Apply (3) with $A=\sum_{g<h}F_{g,I_g(x)}$. At the selected row $s$, the groups $g>h$ perturb each phase by at most $R H k\epsilon<\delta$ because their column scales are larger by at least the factor $1/\epsilon$. Choose $j$ with $j/k$ within $\delta$ of $wF(w)+\gamma$ modulo one. Then every one of the offsets $V_{hj} f_{hjl}(i(h,s))$ takes $w$ outside the surviving set. This remains true if each offset is changed by an arbitrary error of absolute size at most
$$
 \Delta=\delta\min_{g,j}V_{gj}/(Hk) ,
$$
since labels are still stable and $\Delta |F(w)|\le\delta$. Thus a deletion of length below $3p$ suffices, with tolerance independent of the chosen functions.

## 5. One compact alphabet for all accuracies

List all requirements consisting of a prescribed pair of sequences, tails, an integer $d$, rational bounds $0<a<b$ and an integer accuracy level $n\ge1$. For each fixed $n$ give its requirements positive budgets $3p$ totaling less than $2^{-n}$.

Begin with $[1,2]$. At each requirement there is a finite collection of disjoint nondegenerate closed intervals. Use their midpoints as a finite provisional alphabet $S$. For this requirement use
$$
 U_i=(a/2)u_i,\quad V_j=(a/2)v_j,\quad R>4b/a+2,\quad K=|S|^d .
$$
For each selected column and each tuple from $S^d$ use the corresponding formula (1) multiplied by $2/a$, with that tuple in place of the $z$ variables. These functions belong to $\mathcal C$. **Some of them may lie outside the required speed bounds.** In the frequency claim, at each row and column impose (3) only for the options with speed in $[1,R]$ in absolute value. In the fixed-data argument simply omit the other options. For the uniform argument also record which options are retained at each row. These extra records are polynomially many in $m$. Indeed on each integer-part list of Section 2 each vector before reduction modulo one is a linear combination of a bounded number of fixed vectors. Comparisons with $\pm1,\pm R$ are linear comparisons in those coefficients, so the same hyperplane arrangement bound applies. This modification is understood when initially choosing $m$. In the locating argument only retained options are tested at the chosen row and column.

Obtain the finite deletion and tolerance $\Delta$. Shrink the current intervals concentrically so that replacing any choices from them by the corresponding midpoints changes $c_{ij}$ by less than $a/2$ and $v_j c_{ij}$ by less than $\Delta$ throughout the finite test. This is possible uniformly since the coefficient change is at most $db$ times the largest change of a letter. Each option actually used in (1) therefore rounds to a retained option at that pair. This proves the desired exclusion for the shrunken alphabet and all subsequent subsets.

After shrinking, subdivide inside each remaining interval by placing disjoint nondegenerate closed child intervals of length at most $\lambda/4$ at spacing $2\lambda$, taking at least two children per interval. At step $r$ choose $\lambda<2^{-r}$ so small that each parent has at least $\lambda^{-1+1/r}$ children. This is possible since all parent lengths are positive. Continue with these children. The intersection $P$ is compact and perfect. Every relatively open nonempty subset has upper box dimension one, since it contains the descendants of an interval and the later placements give the displayed counts of separated points. Hence $P$ has packing dimension one by the countable-cover characterization of packing dimension and Baire's theorem. Indeed, in any countable cover the relative closure of some piece has interior in $P$ and closure preserves upper box dimension.

Given $\eta$, take $2^{-n}<\eta$. Remove the deletions for that level and take a compact subset of the remainder of length greater than $1-\eta$ by inner regularity. Rational bounds suffice by enlarging intervals of allowable coefficients and ratios. The construction at each requirement rules out the corresponding configuration, proving the result. $\square$
