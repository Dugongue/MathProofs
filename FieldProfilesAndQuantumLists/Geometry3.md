# Graphically local Johnson–Lindenstrauss bounds with variable aspect ratio

Let $3\le\Delta\le n-1$. For $n$ points of a Euclidean space and a simple test graph of maximum degree at most $\Delta$, require every edge of length $a$ to have output length in $[a,(1+\varepsilon)a]$. The output can be any map into a Euclidean space. Write $M$ for the worst least output dimension. Subscript $\Phi$ restricts the input distances on **all** distinct pairs to $[1,\Phi]$ and superscript $d$ restricts the input dimension to $d$. Assume $0<\varepsilon\le\varepsilon_0$ for an absolute constant. All comparisons below have absolute constants. Write
$$
 S=\sqrt{n\Delta},\quad A=\varepsilon^2 S,\quad
 L=\min(S,\Delta\Phi^2/\varepsilon),\quad t=\varepsilon^2 L,\quad
 f(x)=\min\{x,\log(2+x)\}.
$$

**Theorem 1 (unrestricted aspect).** For every $d\ge1$,
$$
 M^d\asymp \min\{d,\varepsilon^{-2} f(A)\}.
$$
At zero error the answer is $\asymp\min(d,S)$. In particular the $n$ in the global lower bound asked about in [Jain and Tu, Question 3.7](https://arxiv.org/pdf/2608.15779#page=11) must be replaced by order $\sqrt n$ at degree three, even inside the logarithm.

**Theorem 2 (variable aspect).** For $\Phi\ge C_0$ an absolute constant,
$$
 \varepsilon^{-2} f(t)\ \lesssim\ M_\Phi\
 \lesssim \min\{L,\varepsilon^{-2} f(A)\}. \tag{1}
$$
In particular this is sharp for $t\le1$ and for $t=A$. In the remaining range the following different lower bound can be much stronger. Put $b=\sqrt\varepsilon\,\Phi$. For $b\ge C_1$,
$$
 M_\Phi\gtrsim\varepsilon^{-2}\min\{ f(A), b\log\Delta\}. \tag{2}
$$
Consequently the full unrestricted worst-case order is attained already at
$$
 \Phi\ge C\min\left\{
  1+\sqrt{\varepsilon S/\Delta},\
  \frac{1+\log(2+A)/\log\Delta}{\sqrt\varepsilon}
 \right\}. \tag{3}
$$
At degree three and fixed small tolerance, (2) gives at least linear growth with aspect ratio up to the unrestricted order. We do not determine the sharp answer in every intermediate regime.

The main point is that copies can be forced to agree to order $\sqrt\varepsilon/\Phi$ at bounded degree, while long comparisons are read to order $\varepsilon$ in the high-degree construction. Even degree three suffices for the first estimate. The proof uses the fourth-moment method of [Local Euclidean dimensions](../BoundaryProfilesAndQueries/Frames.md) (F), the encoding argument of [Sharp graph-local dimension bounds](../FixedGraphSpectra/Geometry.md) (G), and the expanders of [NuShen, Boundary Domains III](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/III/paper.pdf) (BD).

## 1. Upper bounds

For the exact case fix one point at the origin in each component. In the compact convex set of positive semidefinite Gram matrices satisfying the edge equations, take an extreme point. Compactness follows from the path bounds on norms. If its rank is $r$, then $r(r+1)/2\le |E|$ since otherwise a nonzero symmetric perturbation within its range preserves all equations in both directions. This gives $O(S)$. For positive tolerance apply the dimension-halving theorem of [Jain, Theorem 1.2](https://arxiv.org/pdf/2608.13782) to the at most $n\Delta$ unit edge directions. As in G §2, iterate after padding to a dyadic multiple of
$$
 m=\lceil C\varepsilon^{-2}\log(2+A)\rceil.
$$
At each halving to $l$ dimensions use the normalized current directions. The squared norm relative errors are $O(\sqrt{\log(2+n\Delta/l^2)/l})$, with sum as small a multiple of $\varepsilon$ as desired by choosing $C$ large. The composition is linear. A common dilation gives the required one-sided bounds. One can always keep the original dimension. The other upper bound in (1) is BD Theorem 9.1.

## 2. A separation test and the unrestricted lower bound

We recall a quantitative form of G §3. Given $T$ sufficiently large and $k=\lfloor c T/\varepsilon^2\rfloor$ for any fixed $c>0$, take
$$
 D=\lfloor a\varepsilon^{-2}\log T\rfloor
$$
with $a$ sufficiently small. One may decrease $D$ to any sufficiently large integer. There are $\exp(\Omega(D))$ unit letters in $\mathbb R^D$ and $k$ unit probes $w_j$ such that every two letters differ in their inner products by more than $K\varepsilon$ on more than $kT^{-1/2}$ probes. Here $K$ can be any fixed large constant, with $a,\varepsilon_0$ depending on it. Indeed pack normalized sign vectors separated by one by greedy Hamming packing. A uniform sphere direction separates each pair with probability at least $c'\exp(-C K^2\varepsilon^2D)$ by the one-coordinate Gaussian estimate of G §3. This exceeds $T^{-1/4}$ for large $T$ with $a$ small. The binomial lower tail and union bound apply since $kT^{-1/4}/D\to\infty$. The resulting table for any list of $k$ letters $x_i$ requires $\Omega(kD)$ bits to reconstruct to within $K\varepsilon/3$ except on $k^2T^{-1/2}/16$ entries. Indeed at least three quarters of the rows have fewer than $kT^{-1/2}/3$ bad entries and are uniquely decoded by nearest agreement. One can send the exceptional row set in $k$ bits and the remaining letters there verbatim.

We use two descriptions from G §3. A bounded vector in dimension $m$ can be stored in $O(m\log(C/\eta))$ bits, $0<\eta\le1$, by unbiased independent rounding at spacing $\eta/\sqrt m$. Pairwise inner product errors above $u$ have probability at most $4\exp(-c' m u^2/\eta^2)$ by conditional Hoeffding bounds. The count of lattice points follows by volume comparison. In arbitrary dimension a shared Gaussian projection followed by rounding gives error above $0<u\le1$ with probability $C\exp(-c'l u^2)$ at cost $O(l)$ bits per vector. This uses norm concentration on both vectors and their sum and difference, clipping to a fixed ball before rounding. The decoder uses only the rounded images. All pairs here use separately rounded vectors.

For unrestricted aspect, a complete graph on $O(cS)$ points can be simulated to arbitrary added accuracy in the original dimension. For each point split its comparisons into batches of size at most $\Delta-2$, making one copy per batch, joined in a path. Test each comparison on its assigned copies. This costs $O(cS+c^2 S^2/\Delta)\le n$ points for small enough $c$. Use distinct points arbitrarily close to the originals, even if some originals coincide. Traversing the paths bounds the differences of output copies by arbitrarily little. For exact tests take a limit after translation, using boundedness from all comparisons. Unused positions can be isolated.

When $A$ is bounded use the origin and order $\min(d,S,\varepsilon^{-2})$ orthonormal vectors. The recovered output Gram matrix after translation has diagonal $1+O(\varepsilon)$ and off-diagonal entries $O(\varepsilon)$, giving the rank bound by trace Cauchy–Schwarz. The exact case follows likewise without the $\varepsilon^{-2}$ cutoff. For large $A$ choose $T'\le A$ with $\lfloor a\varepsilon^{-2}\log T'\rfloor$ comparable to $\min(d,\varepsilon^{-2}\log A)$ and at most $d$, and run the separation test with $T=T'$ and the full $D=\lfloor a\varepsilon^{-2}\log T'\rfloor$. Such a choice is $T'=\min(A,\exp(d\varepsilon^2/a))$. If $T'$ is below the fixed large threshold the orthonormal example already suffices. Otherwise use the origin, letters and probes in the complete comparison construction. After translation the outputs are bounded vectors with inner products correct to $O(\varepsilon)$ by polarization. Suppose all lists admit outputs in dimension $m=\lfloor c_2 D\rfloor$, padding with zeros if needed. Take the large threshold high enough to have $m\ge c_2 D/2$. Round using the first description with $\eta=c_3\sqrt{c_2a}$, giving failure probability at most $(T')^{-2}$ per comparison at tolerance $\varepsilon$ for small $c_3$. Some description therefore meets the allowed error count. Choose $K$ larger than three times the total error constant. The cost $O(kc_2D\log(C/(c_2a)))$ contradicts the bit lower bound for small $c_2$. This proves Theorem 1.

## 3. Transmitting unit vectors with small absolute displacement

Use $R=\Phi/8$. A port carries a unit vector $x$, possibly repeated at many ports. It has two types of incident tests. A link connects ports carrying the same vector. A comparison asks for its inner product with another port's vector. We will read a vector $v$ at each output port. Write
$$
 \rho=\sqrt\varepsilon/\Phi.
$$
Every link will give $\|v-v'\|\le C\rho$. For all ports and comparisons the squared norms and inner products are correct to $C\beta$, with the precisions below. One may allow a link and a comparison on the same pair, charging both.

**High degree.** For a combined port degree at most $\Delta/16$ and $\Delta$ sufficiently large, use $\beta=\varepsilon$. At each signed location $\sigma R x$ put two points $\sigma R x\pm f$ with a private orthogonal unit vector $f$ for that location at that port. Test their distance. For the two locations at a port, all four combinations of locations in a comparison, and like signs on a link, test all four distances between the two pairs. This uses four vertices per port with degrees at most $3+4\Delta/16$. All distances between distinct input points are between one and $\Phi$.

Take the midpoint of each output pair. The mean of the four squared distances between pairs is the squared midpoint distance plus the two squared half-lengths. Hence midpoint squared distances have error $O(\varepsilon R^2)$, and on a link just $O(\varepsilon)$ since all four input distances there are bounded. Take $v$ to be the difference of the two signed midpoints divided by $2R$. The link claim follows by the triangle inequality, and the other claims follow by polarization.

**Degree three.** For combined port degree at most 60 use $\beta=\varepsilon+\rho$ and an absolute constant number of points per port. Here is the construction in detail. At each signed location $c=\sigma R x$ take a line $c+t f$ with its own private orthogonal unit vector. Assign one block on this line to each incident link and one more for each required long comparison of locations, including between the two signs of its own port. A sufficiently large absolute number of blocks suffices. Block $j\ge1$ uses the offsets
$$
 \pm r,\ \pm(r+1),\ldots,\pm(r+10),\qquad r=20j .
$$
Test consecutive steps on each of the two rays within this block and the outer span from $-(r+10)$ to $r+10$. In a link block join both inner points $\pm r$ to both inner points of the corresponding block on the other line. In a long comparison block simply test the inner span within the block. Use $C_0$ large enough for all offsets to be at most $\Phi/8$. Distinct points are separated by at least one, including across different lines by their private offsets.

For any block let $l$ denote its inner output span. In a long comparison block $l=2r+O(\varepsilon)$. In a link block $l\ge2r-O(\varepsilon)$ by subtracting the lengths of the two rays from the outer span. The mean-square identity for the four cross distances of the link gives
$$
 \|c'-c''\|^2+l^2/4+\widetilde l^2/4
 \le (1+\varepsilon)^2(r^2+\widetilde r^2)
$$
where $c',c''$ are the two inner output midpoints and tildes denote the opposite block. Thus $l=2r+O(\varepsilon)$ here too, and the midpoints differ by $O(\sqrt\varepsilon)$.

Write each block's output at offset $t$ as
$$
 c'+t u+e_t,\qquad \|u\|=1,\quad
 \|e_t\|=O(\sqrt\varepsilon),\quad |\langle e_t,u\rangle|=O(\varepsilon),
$$
with $u$ oriented from the negative to the positive outer endpoint. Indeed traverse the two rays and the inner chord. The sum of step lengths exceeds the displacement by $O(\varepsilon)$. Each step loses at most this amount on projection onto $u$, so its parallel component is correct to $O(\varepsilon)$ and its perpendicular component is $O(\sqrt\varepsilon)$. Recenter at the inner midpoint.

Connect successive blocks on each line by the two edges between matching signs at offsets $\pm(r+2)$ in the earlier and $\pm(\widetilde r+1)$ in the later block. Put $a=r+2$, $b=\widetilde r+1$. Averaging their squared lengths gives
$$
 \|c'-c''\|^2+(a-b)^2+ab\|u-u'\|^2+
 O\big(\varepsilon+\sqrt\varepsilon(\|c'-c''\|+\|u-u'\|)\big).
$$
Indeed any transverse error paired with the opposite direction costs at most its own parallel error plus its norm times the difference of directions. The average is at most $(1+\varepsilon)^2(a-b)^2$. Absorb the linear terms by the squares. All inner midpoints on the same line consequently differ by $O(\sqrt\varepsilon)$, since the number of blocks is absolutely bounded.

Use the **same block index on both ends** of every long comparison. To do this greedily edge-colour the graph of long comparisons of locations with a bounded palette, put the link blocks in a separate bounded range, and use only occupied blocks, connecting consecutive occupied blocks as above. Between designated long comparison blocks test three cross edges at equal positive offsets $t=r+4,r+5,r+6$. The three squared distances are values of
$$
 \|(c'-c'')+t(u-u')\|^2
$$
up to $O(R\sqrt\varepsilon)$ by the block estimate. Interpolation at zero from the three bounded distinct offsets reads squared midpoint distance to error $O(R\sqrt\varepsilon+\varepsilon R^2)$. Replacing each midpoint by a single representative on its line costs only $O(R\sqrt\varepsilon)$. The same signed difference as before proves the claims. Inner endpoints have one ray edge and at most two further edges. Outer endpoints have just two edges. The other vertices have two ray edges and at most one added test. Thus the degree is at most three.

For bounded $\Delta$ we use this last construction with just one vector per group below. In all constructions one can pad with isolated points at fresh orthogonal unit locations.

## 4. Up to the inverse-square scale

Put $\alpha=\rho^2$. For $\Delta$ above a sufficiently large absolute threshold take $p=\lfloor\Delta/1024\rfloor$, otherwise $p=1$. For $k\ge2$ make $k$ groups of $p$ mutually orthogonal unit vectors each, all $kp$ vectors orthogonal. Make a copy of group $i$ for each $j\ne i$, denoted $ij$. Compare all pairs inside each group copy and all pairs across $ij,ji$. For each $i$ connect its copies by the degree-20 expander of BD Lemmas 6.1–6.2, linking corresponding vectors only. For $p=1$ in the bounded-degree case use the degree-three construction. The ports, counts and degrees meet §3, using $O(k^2p)$ points. Normalize the output vectors, preserving the link estimate by Lipschitz continuity of normalization and the comparison bounds by the norm estimates.

Let $F_{ij}$ be the matrix of the $p$ output columns, with mean $Q_i$ over $j$, and $E_{ij}=F_{ij}-Q_i$. Write $\|H\|_4^4=\operatorname{Tr}((H^*H)^2)$. On a copy edge the difference $H$ satisfies
$$
 \|H\|_F^2\lesssim p\alpha,\qquad
 \|H\|_4^4\le\|H\|_F^4\lesssim p^2\alpha^2.
$$
The second and fourth moment Poincaré inequalities of F §3 thus give
$$
 \sum_{j\ne i}\|E_{ij}\|_F^2\lesssim kp\alpha,\qquad
 \sum_{j\ne i}\|E_{ij}\|_4^4\lesssim kp^2\alpha^2 .
$$
Also $\|F_{ij}^*F_{ij}-I\|_F^2$ and $\|F_{ij}^*F_{ji}\|_F^2$ are $O(p^2\beta^2)$. Expanding $Q_i^*Q_j$ as in F §4 gives
$$
 \sum_{i\ne j}\|Q_i^* Q_j\|_F^2
 \lesssim k^2 p(\alpha+p\beta^2).
$$
Indeed for the mixed terms use
$\|E^* F\|_F^2\le\|E\|_F^2+\|E\|_4^2\|F^*F-I\|_F$
by the singular value identity for $FF^*$ on its range and Cauchy–Schwarz. For two errors use $\|E^*E'\|_F^2\le\|E\|_4^2\|E'\|_4^2$. Here $\alpha\le\beta$. By the mean-square identity $\sum_i\|Q_i\|_F^2\ge kp/2$ for small tolerance, and convexity gives $\|Q_i\|_4^4\lesssim p+p^2\beta^2$. Trace Cauchy–Schwarz on $\sum_i Q_iQ_i^*$ yields
$$
 m\gtrsim \frac{kp}{1+k(\alpha+p\beta^2)} .
$$
Take $k$ of order $\sqrt{n/p}$ with sufficiently small prefactor to fit the vertex budget. To ensure $k\ge2$ even when $n$ is close to $\Delta$, the high-degree divisor 1024 can be increased by an absolute factor, increasing the degree threshold accordingly. Bounded small $n$ requires only a single edge. Since $p\asymp\Delta$ and $\beta^2\lesssim\varepsilon^2+\alpha/p$ in the two constructions, this proves $m\gtrsim\min(L,\varepsilon^{-2})$.

## 5. Many comparisons with short displacements

Take $T$ large, $T\le A$, $k=\lfloor cT/\varepsilon^2\rfloor$, and use the letters and probes from §2 with the full $D$. Use $p$ as above. Divide each side into $h=\lceil k/p\rceil$ groups. Each letter and probe has one port per opposite group. Each comparison uses the ports designated by the two opposite groups. This costs $O(k h)$ points, at most $n$ for small enough $c$. Connect the $h$ ports of each letter or probe by the BD expander. In the high-degree case also link every pair at graph distance at most $q$ in that expander, where $q\asymp\log\Delta$ and $\sum_{i=1}^q20^i\le\Delta/32$. Take $q=1$ in bounded degree. Again §3 applies.

Within each cluster of $h$ output vectors let $A_i$ or $B_j$ denote their mean. All vectors have bounded norm. By Poincaré at least half the ports lie within $C\rho$ of the mean. The fraction at distance exceeding
$$
 H=C'\rho(1+\log T/\log\Delta)
$$
is at most $T^{-4}$ with a sufficiently large absolute $C'$. Indeed the scalar Poincaré inequality on set indicators gives external vertex boundary at least a constant times set size for sets of size at most half, by the degree bound. The complement of the $l$-neighbourhood of a half set therefore shrinks exponentially in $l$, since the one-neighbourhood of the next complement lies inside the current one. Use $l$ of order $\log T$ and traverse a shortest path in jumps of at most $q$. Single-port clusters need no argument. Each port carries at most $\min(k,p)$ comparisons, so at most $4k^2 T^{-4}$ pairs fail this displacement estimate on either side.

### First use of the tails

To prove (2), take
$$
 \log T=\min\{\log A,c_4 b\log\Delta\}
$$
when $A$ is large and $b\ge C_1$. For small $c_4$ and large $C_1$, $H\le\varepsilon$. The comparison errors are $O(\varepsilon)$ also at bounded degree. On all good pairs $\langle A_i,B_j\rangle$ therefore recovers the desired inner product to $O(\varepsilon)$. Use the first description of §2 at $m=\lfloor c_2D\rfloor$ with $\eta=c_3\sqrt{c_2a}$. Its additional errors exceed $\varepsilon$ on at most $k^2T^{-2}$ entries for some choice of rounding. Choose $K$ above three times the combined error constant. The total bad count is below the allowed count for large $T$, yielding the same bit contradiction. For bounded $A$ or bounded $T$ the estimate from §4 suffices since $b\ge C_1$ implies $\varepsilon\Delta\Phi^2\ge1$.

### Second use of the tails

For (1) it remains to handle large $t$. If $\Phi\le t^{1/8}$, then $\min(A,\varepsilon\Delta)\ge t^{3/4}$. Apply G Theorem 2 with a fixed aspect bound of 160, allowed by increasing $C_0$. Assume henceforth $\Phi>t^{1/8}$. Take $T=\sqrt t$. At bounded degree $\beta\lesssim\varepsilon$ because $\varepsilon\Phi^2\ge t/\Delta$. Thus comparisons have $O(\varepsilon)$ error in either case. We have
$$
 H\lesssim\sqrt\varepsilon\log T/\Phi,\qquad H^2\le\varepsilon
$$
for large $t$. Write a good pair as $A_i+E,B_j+F$. Apart from the original comparison error it suffices to reconstruct
$$
 \langle A_i,B_j\rangle+\langle E,B_j\rangle+\langle A_i,F\rangle ,
$$
since the omitted term is at most $\varepsilon$.

Keep the same first description for the means. If $h=1$ no further description is needed. Otherwise clip every displacement at radius $H$ and use the second description in §2 on their quotients by $H$ together with all means. For $H>\varepsilon$ take $l=\lceil C(H/\varepsilon)^2\log T\rceil$, giving failure probability at most $T^{-2}$ per mixed term at tolerance $\varepsilon$. For $H\le\varepsilon$ just discard the mixed terms at $O(\varepsilon)$ cost. The additional storage when used is
$$
 O(kh H^2\varepsilon^{-2}\log T)=o(kD),
$$
because $h>1$ gives $h\lesssim T/(\varepsilon^2\Delta)$ and hence
$$
 hH^2\lesssim\frac{T\log^2 T}{\varepsilon\Delta\Phi^2}
 \le\frac{\log^2 T}{T}.
$$
The decoder knows the fixed graph and port assignments. The tail exceptions and the expected rounding exceptions together meet the required bound for some description. Taking $c_2$ sufficiently small contradicts the bit lower bound. Thus $m\gtrsim\varepsilon^{-2}\log t$, proving (1). Finally (3) follows from the two lower bounds. The first aspect threshold gives $t=A$, and the second gives $b\ge C_1$ and $b\log\Delta\gtrsim f(A)$.
