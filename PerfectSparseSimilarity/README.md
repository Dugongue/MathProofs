# Independent perfect-set choices on sparse incidence arrays

We combine [sparse mixed interactions](../SparseMixedSimilarity/README.md) with [independent compact choices](../SimilarityEstimates/Proof.md). Even in arrays without column rectangles, each entry can choose independently from a common perfect set of packing dimension one. No regularity of decay of the row scales is needed.

## Statement

Fix positive $u_i\to0$. For each block $n$ prescribe a finite universe $W_n$ of $h$-tuples, a finite list $\mathcal L_n$ of allowed nonempty supports in $W_n$, and positive scales $v_{n,e}$ tending uniformly to zero. Put $b(F)=\sum_j|\pi_j F|$ with $\pi_j$ dropping coordinate $j$. Assume for every $R>0$ that some fixed finite universe and list with
$$
 \min_{F\in\mathcal L}\frac{|F|}{b(F)+1+\log|\mathcal L|}>R
$$
recur up to coordinate relabeling in arbitrarily late blocks with successive scales in decreasing order separated by any prescribed factor. Fix also cutoffs $J_i$ and nonnegative $\epsilon_n\to0$.

**Theorem.** There is a perfect compact $P\subset[1,2]$ of packing dimension one such that for each $\eta>0$ one closed 1-periodic set of measure greater than $1-\eta$ per period contains no array of the following kind. Take centers $w_i$ with $|w_i-x|\asymp u_i$ in all sufficiently late rows. For each $n\ge J_i$ take any $F_{i,n}\in\mathcal L_n$. Include for all its edges the entries
$$
 y_{i,n,e}=v_{n,e}c_{n,e}(z_{i,n,e})
   +\sum_{j=1}^h f_{i,n,j}(\pi_j e,z_{i,n,e}),
 \qquad |y_{i,n,e}-w_i|\le\epsilon_n .
$$
Each $z_{i,n,e}$ is chosen independently in $P^d$, for any fixed finite $d\ge1$. The real functions on the right are uniformly Lipschitz in the letter on $[1,2]^d$. The magnitudes of the $c_{n,e}$ are uniformly bounded above and away from zero on the box. No size bound is required for the face functions $f_{i,n,j}$. All bounds and functions may be chosen after the sets. The centers and anchor are automatic by closedness. Countably many prescribed reference problems can share $P$ and the avoiding set.

## Finite letters

Fix integer bounds for the data, $d$, a starting row and $0<p<1/16$. First use just $K$ provisional letters from the box. By rescaling the reference scales by one fixed positive constant normalize $1\le|c_{n,e}|\le L$, enlarging $L\ge2$ as necessary.

By Section 3 of [independent compact choices](../SimilarityEstimates/Proof.md) there exist an open circle set $B$ of length below $p$, a finite set $D\subset[0,1]$ and $\delta>0$ such that for all phases $a_l$ and speeds $1\le|s_l|\le L$, some $t\in D$ puts all $a_l+ts_l$, $1\le l\le K$, at distance greater than $10\delta$ from $B^c$. In brief, use trials spaced $2/N$ apart in $[0,1/(4L)]$. Each coordinate visits any one of $N$ equal cells at most once. Greedily retain at least a $1/K^2$ fraction of trials with disjoint requests. Independent marks of density $p/20$ thus give exponentially small failure for each tuple, beating a polynomial net of mesh $1/(10N)$. Enlarging marked cells by $2/N$ gives the margin $\delta=1/(20N)$ and expected length at most $p/4$.

Choose a recurrent witness with ratio sufficiently large depending on $K,h,\delta$. Give its edges independent uniform phase vectors $\theta_{e,l}$ on the $K$-torus. With positive probability for every support $F$ and every collection of face assignments $g_{j,l}$ some edge $e\in F$ satisfies
$$
 \left\|\sum_jg_{j,l}(\pi_j e)-\theta_{e,l}\right\|<\delta
 \qquad(1\le l\le K).
$$
Indeed round values to a grid of $\lceil4h/\delta\rceil$ points. Each edge works within $\delta/2$ with probability $\delta^K$ for fixed rounded values, independently. A union bound costs at most $\lceil4h/\delta\rceil^{Kb(F)}$ per support against failure $\exp(-\delta^K|F|)$. The assumed ratio makes their sum below one.

## Reverse choice and margins

Take $m=|D|^{|W|}$ row labels enumerating all digit vectors. In each selected block use frequencies
$$
 B_i=\sum_{e\in W} t_{i,e}/v_e,\qquad (t_{i,e})_e\in D^W
$$
with the normalized scales. For every real $A$ and all provisional coefficients $c_{e,l}$ there is one label $i$ for which
$$
 (A+B_i)v_e c_{e,l}+\theta_{e,l}
$$
lies at distance greater than $9\delta$ from $B^c$ for all edges and letters. Choose digits from smallest scale to largest. At the current edge the circle test gives the desired margin $10\delta$, and later digit corrections cost at most $L\rho/(1-\rho)<\delta$ if successive ratios are at most $\rho$ sufficiently small.

Use the routing of [sparse mixed interactions, Section 2](../SparseMixedSimilarity/README.md). Explicitly, bound the row distances between $U_t$ and $L_0 U_t$ by taking $U_t$ a fixed small multiple of the corresponding $u_i$. Use $D_0$ stages of $m$ rows with $(1-(8L_0)^{-m})^{D_0}<p$. Thin the $D_0m$ rows to have $L_0U_1<p/10$ and successive ratios below $p/(1000L_0D_0m)$, appending one auxiliary scale with the same separation. After fixing these rows select one recurrent block per stage backwards, past all needed cutoffs. Require $\epsilon_n$ below the auxiliary scale and
$$
 L\max_e v_e\sum_{\text{later stages }s}\max_i B_{s,i}<\delta
$$
as well as the within-block separation. The finite witness was fixed before choosing any rows, so this is possible.

On representatives in $[0,1)$ discard endpoint strips of width $p$. Independently shift interval masks of length $U_t/2$ and period $4L_0U_t$. At each stage label a point by its first failed mask or zero if none fails. By averaging, fix masks so points never getting zero cost below $p$ and discard them. Discard also points within $2L_0 U_{t+1}$ of mask endpoints at each position, costing below $p$ by the scale ratios. Set the frequency at a point to the sum of its labeled frequencies, using zero at label zero. Discard points whose frequency times representative plus a common $\gamma$ belongs to $B$, at cost below $p$ by averaging $\gamma$. Take a compact subset of the remainder losing less than $p$ more and extend periodically.

At a surviving anchor take a stage with label zero. Its selected centers retain all earlier stage labels and each gets its own prescribed label here by the displacement bounds and mask gaps. All actual entries retain their center's labels and the same integer adjustment by the margins. The sum $A$ from previous stages is common. Take the row label supplied by the reverse digit choice. The full frequency $B'$ on that row has later-stage contribution costing less than $\delta$ in the displayed phase test. Multiply the face terms for every provisional letter by $B'$ and absorb $\gamma$ and the integer adjustment into one face. The phase-vector property supplies a single edge in the actual support at which every provisional letter puts the phase more than $7\delta$ inside $B$.

This argument uses only labels of actual entries. In particular the provisional expressions need not be surviving points. It suffices that every actual letter be near a provisional letter so that evaluating its expression there changes its value by less than $\delta/(1+\max |B'|)$. Here the maximum runs over the finite possible label sums. The common Lipschitz bounds give a strictly positive sufficient letter tolerance, independent of the functions. Hence some actual entry is discarded.

## One perfect set

Enumerate all reference problems, integer data bounds, dimensions, starting cutoffs and target accuracies $1/j$. For each accuracy give the other countably many requirements positive costs $6p$ summing to less than $1/j$. Start with one closed interval in $[1,2]$. At step $r$ use all products of current interval midpoints as provisional letters for that requirement. After the finite construction shrink each interval about its midpoint enough for the required letter tolerance. Then put many closed disjoint subintervals in each remaining interval, separated by at least $\lambda_r$ and of lengths at most $\lambda_r$, with $\lambda_r\to0$. Take $\lambda_r$ small enough for at least $\max(2,\lambda_r^{-1+1/r})$ children per parent. This is possible since the number of parents is finite and their lengths are positive before subdivision.

The nested limit $P$ is perfect. Every nonempty relatively open piece contains a full descendant subtree, so has upper box dimension one by the child counts. By the countable-cover characterization of packing dimension and Baire's theorem this gives packing dimension one: in a countable cover one relative closure must contain a relatively open piece, and closure preserves upper box dimension. For any accuracy intersect its periodic remainders. Later subdivisions preserve all earlier tolerances. This proves the theorem.

## An application without rectangles

Repeat point-line incidence blocks of projective planes over prime fields as in [sparse mixed interactions](../SparseMixedSimilarity/README.md), allowing all independent relabelings of both sides in every row. With $s=q^2+q+1$ points the face count is $2s$, the logarithm of the list size is at most $2\log(s!)$, and each support has $s(q+1)$ entries and no rectangle. Use positive vertex scales $a_j,b_k$ interleaved in block order with $t_{\ell+1}<t_\ell^4$, $t_1<1/2$. The edge products separate arbitrarily in late blocks by ordering first by the last vertex and then by the remaining vertex.

For arbitrary $|x_i|\asymp u_i$ this excludes the arrays
$$
 Q(x_i+a_j z_{ijk}+b_k z'_{ijk}),\qquad z_{ijk},z'_{ijk}\in P,
$$
for every genuine quadratic $Q$. Indeed the full edge term is $2Q_2a_j b_k zz'$ with $Q_2$ the quadratic coefficient. The remaining terms are $Q(x_i+a_jz)+Q(x_i+b_kz')-Q(x_i)$, each missing an axis. On late rows these terms have a common Lipschitz bound. The row scale is $u_i$ or $u_i^2$ according to the order after subtracting $Q(0)$, and the displacements are bounded by a fixed multiple of the largest vertex scale in the block. Use both reference row scales and all integer multiples for the displacement bound. The choices can vary even on edges sharing a vertex. This informal argument leaves the unrestricted single-sequence problem open. $\square$
