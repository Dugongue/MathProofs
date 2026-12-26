# Sparse mixed interactions in the Erdős similarity problem

A dense Cartesian grid is unnecessary for the phase argument. We give an exact projection test for that part of the method and combine it with integer row labels. In particular, the column pairs may form a graph with no four-cycle. The proof allows the incidence graph to change between rows.

We use [the reverse frequency construction](https://hexagonmath.org/abs/2612.05234v1), [mixed phase arrays](../MixedSimilarity/README.md) and the integer phase discretization of [polynomially sheared arrays](../ErdosSimilarityWindows/README.md). These informal proofs give sufficient conditions for avoidance. The projection threshold below concerns phase forcing alone.

## 1. Phase forcing on a hypergraph

For a finite nonempty set $F$ of $h$-tuples let $\pi_j$ drop coordinate $j$, and put $b(F)=\sum_j|\pi_j F|$. Let $\mathcal H$ be any collection of such finite sets, for fixed $h$. The following are equivalent.

* For each arbitrarily small radius $r>0$ some $F\in\mathcal H$ admits phases $\theta_e$ such that every sum of real functions $\sum_j g_j(\pi_j e)$ leaves at least one $\theta_e+\sum_j g_j(\pi_j e)$ within distance $r$ of an integer.
* The ratios $|F'|/b(F')$ are unbounded over all nonempty subsets $F'\subseteq F\in\mathcal H$.

For sufficiency take $0<p<1/16$ and choose independent uniform circle phases on the edges. On any fixed $F'$ round each nuisance value to a grid of $\lceil 8h/p\rceil$ points. The probability of fewer than $p|F'|/8$ hits in radius $p/8$ for fixed rounded values is at most $\exp(-p|F'|/32)$ by the binomial lower tail bound. Undoing the rounding costs at most $p/8$. Thus even for a finite list $\mathcal L$ of possible supports in one edge universe $W$, a single phase assignment forces at least $p|F|/8$ hits within radius $p/4$ on every $F\in\mathcal L$ if
$$
 \sum_{F\in\mathcal L}\lceil8h/p\rceil^{b(F)}e^{-p|F|/32}<1. \tag{1}
$$
One dense subset suffices to force a hit in its parent.

Conversely, if all ratios are bounded by $C$, every nonempty remaining edge set has a face of positive degree at most $hC$, since the sum of the degrees of the tagged faces is $h$ times the edge count. Remove that face and all incident edges and continue. Restore in reverse order. At each step assign any still unspecified values of the other faces on the returning edges, then choose the removed face's value to avoid all target arcs on these edges. This is possible for $2rhC<1$. No previously restored edge uses the face being assigned. This defeats any phases.

## 2. A simultaneous sparse array theorem

Let $u_i>0$ tend to zero with $u_{\lceil\lambda i\rceil}/u_i\to0$ for each $\lambda>1$. Prescribe finite blocks indexed by $n$, each with an edge universe $W_n$ of $h$-tuples, positive scales $v_{n,e}$ and a list $\mathcal L_n$ of allowed nonempty supports. Assume the maximum scale tends to zero. Require the following repetition hypothesis.

For each $0<p<1/16$ there is a **fixed finite** universe and support list satisfying (1) that recurs, up to coordinate relabeling, at arbitrarily late blocks with successive scales in decreasing order separated by any prescribed factor. More precisely for every $\rho>0$ arbitrarily late copies have successive ratios below $\rho$. The fixed size matters because the row count will be chosen before selecting the actual blocks.

Prescribe integer cutoffs $J_i$ and a sequence $\epsilon_n\to0$ of nonnegative numbers. A single closed 1-periodic set of measure greater than $1-\eta$ per period contains no configuration as follows.

* There are an anchor $x$ and centers $w_i$ for all sufficiently late rows with $|w_i-x|\asymp u_i$.
* In each such row and every block $n\ge J_i$, choose any $F_{i,n}\in\mathcal L_n$. Include entries for its edges with
$$
 y_{i,n,e}=v_{n,e}P_{n,e}(i)+\sum_{j=1}^h f_{i,n,j}(\pi_j e),\qquad
 |y_{i,n,e}-w_i|\le\epsilon_n .
$$
The real polynomials have a common degree $d\ge0$, uniformly bounded coefficients and leading magnitudes bounded below by a positive constant. The functions on faces are unrestricted. All data except the prescribed reference data may be chosen after the set. The same conclusion holds without explicitly requiring centers and anchor in the configuration, by closedness.

For degree zero the extra decay hypothesis on $u_i$ is unnecessary. It suffices that $u_i\to0$.

### Simultaneous frequency choice

Fix a bound $L\ge2$ on the distortion of row distances, coefficient magnitudes and reciprocal leading magnitudes. Fix $d$, a starting row and a small cost parameter $p$. Take the fixed universe $W$ and list from (1), and phases witnessing it. Write $k=|W|$. At a stage we will use rows with indices $I_i=a(m+i)$ for $1\le i\le m$ and a large positive integer $a$. Normalize by
$$
 V_e=(am)^d v_{n,e}/(2L),\qquad
 r_{ie}=2L P_{n,e}(I_i)/(am)^d .
$$
Thus $V_e r_{ie}=v_{n,e}P_{n,e}(I_i)$ and $r_{ie}=\sum_{j=0}^d\beta_{je}(m+i)^j$ with $1/2\le |r_{ie}|\le K_0$, where $K_0=2^{d+3}L^2$ for sufficiently large $a$, by dominance of the leading term. Only the polynomial form and these bounds are used. In degree zero take arbitrary increasing row indices, with the same normalization.

Choose an integer $C>200K_0/p$ and require successive $V_e$ in decreasing order to have ratio less than $\rho=p/(1000K_0)$. There is an $m$ depending only on $k,p,d,K_0$ and a choice of frequencies
$$
 B_i=\sum_{f\in W} b_{if}/(CV_f),\qquad 0\le b_{if}\le4C
$$
with integer digits such that for every real $A$ and every admissible coefficient array some $i$ has
$$
 \|(A+B_i)V_e r_{ie}-\theta_e\|<p/8\qquad(e\in W).
$$
Indeed for fixed data and each row one can achieve error below $p/16$ by choosing digits from smallest to largest scale. Each step has magnitude at most $K_0/C$ and spans at least two turns, and subsequent terms cost at most $4K_0\rho/(1-\rho)$. With independent uniform digits the chance all rows fail is at most $\exp(-m/(4C+1)^k)$.

Reduce modulo one the $(d+1)k(k+1)$ quantities $\beta_{je}AV_e$ and $\beta_{je}V_e/(CV_f)$. Partition each circle into equal intervals of length at most $p/[100(d+1)(2m)^d(1+4Ck)]$ using the ceiling of the reciprocal. Each phase varies by at most $p/100$ within a box for every digit choice because the multipliers are integers. The number of boxes is polynomial in $m$ with the other parameters fixed. A union bound on one attainable representative per occupied box proves the assertion for large $m$ uniformly in the scales.


### Routing

Use $D$ stages with $(1-(8L^2)^{-m})^D<p$. Choose the row indices in stage order. In degree $d>0$ take $a$ separately sufficiently large at every stage so the $m$ scales inside it decrease by any fixed required factor, using the hypothesis with $\lambda=(m+i+1)/(m+i)$. In degree zero simply thin. In either case list the lower scales $U_t=u_{I_i}/L$ in order, $1\le t\le Dm$. Require
$$
 L^2 U_1<p/10,\qquad U_{t+1}/U_t<p/(1000 L^2 Dm),
$$
appending an extra $U_{Dm+1}$ with the same separation.

Now select one recurrent block per stage $s$ in reverse stage order. At that stage require its index $n$ to exceed all needed cutoffs, $\epsilon_n<U_{Dm+1}$, and sufficient separation for the frequency choice. Require also
$$
 K_0\max_e V_e\sum_{\ell>s}\max_i B_{\ell,i}<p/8 .
$$
All terms in the sum have already been fixed and the scale multiplier $(am)^d/(2L)$ is fixed. Thus the repetition hypothesis permits the choice. Denote the resulting frequencies by $B_{s,i}$ and set $B_{s,0}=0$.

For clarity, on representatives in $[0,1)$ discard the two endpoint strips of width $p$. At position $t$ use an independently uniformly translated mask of intervals of length $U_t/2$ repeated every $4L^2U_t$. At each stage label a point by its first failed mask within the stage, or by zero for no failure. Some choice of masks gives measure less than $p$ to points never receiving zero, by the bound defining $D$. Discard those points and all points within $2L^2 U_{t+1}$ of mask endpoints for any $t$. The latter cost is below $p$ since at most $10/U_t$ endpoints matter at position $t$. For labels $i_s(z)$ put $B(z)=\sum_s B_{s,i_s(z)}$. Discard points satisfying
$$
 \|B(z)z+\gamma\|\le p/2
$$
at cost at most $p$ for some $\gamma$ by averaging. Take a compact subset of the remainder losing less than $p$ more and extend periodically.

If all points survive, their selected representatives differ from the originals by one common integer, absorbable in any face function. At a stage with anchor label zero, the selected row $i$ has the anchor's labels before this stage and label $i$ here. Earlier masks are unchanged by the endpoint margins and the displacement at its own mask is between $U_t$ and $L^2U_t$, taking the center outside that mask. Every selected entry retains all its center's labels by the extra scale. Thus the total frequency on the row is $A+B_{s,i}+R_i$ with $A$ common and $|R_i|\le\sum_{\ell>s}\max_j B_{\ell,j}$.

Use the simultaneous choice for $A$ to select a row. The full term multiplied by the total frequency is within $p/4$ of $\theta_e$ modulo one throughout its support. All other contributions, including $\gamma$, are functions missing a coordinate. By (1) some entry lies in the discarded arc. This contradiction proves avoidance. Intersect over integer distortion bounds, degrees and starting indices with summable costs $6p$ below $\eta$.

## 3. Sparse quadratic images

On two countable axes take disjoint finite blocks of point and line indices for projective planes over prime fields of orders $q$, repeating each prime infinitely often. Each block has $s=q^2+q+1$ indices per side. Allow **any relabeling on either side, independently in each row**. The edge universe is the full square but only the $s(q+1)$ incidences are required. No support contains a complete two-by-two rectangle since two distinct points have just one common line. There are at most $(s!)^2$ supports, each with $b(F)=2s$. Hence (1) holds for large enough $q$ for each fixed $p$.

Let $b_j,c_k$ be positive vertex scales, interleaved in block order into a sequence $t_1,t_2,\ldots$ with $t_1<1/2$ and $t_{\ell+1}<t_\ell^4$. Use edge scales $b_j c_k$. They are arbitrarily separated in late blocks. Order pairs by their **last** vertex. A product whose last vertex is $t_{\ell+1}$ is at most $t_{\ell+1}$, whereas products with both indices at or before $\ell$ are at least $t_\ell^2$. For equal last vertex the single remaining factor decides the ratio.

Fix positive $a_i\to0$. One periodic set as above excludes
$$
 P(x_i+y_j+z_k)
$$
on the indicated incidences in every sufficiently late block of every sufficiently late row, for every quadratic $P$ with nonzero quadratic coefficient and arbitrary signed inputs of magnitudes comparable to $a_i,b_j,c_k$, respectively. Here one may prescribe the block cutoffs as functions of the row. Indeed the row center is $P(x_i)$ and the anchor $P(0)$. Their distance is comparable to $a_i$ or $a_i^2$ according to the order at zero, so use both degree-zero row constructions with summable costs. The full term $2[P]_{2}y_jz_k$ has a bounded and bounded-away-from-zero ratio to $b_jc_k$, where $[P]_2$ denotes the quadratic coefficient. Every other term misses a column coordinate. A fixed multiple of the largest vertex scale in each block bounds entry displacements from their row centers by the mean value theorem. Intersect over integer multiples to allow all constants. Thus even arrays using a vanishing fraction of column pairs and no column rectangles suffice. $\square$
