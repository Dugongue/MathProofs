# Fixed-petal sunflowers by a single collision sum and parallel boxes

For every fixed integer $j\ge1$ there is a constant $C_j$ such that a family of more than
$$
                  2^{C_j r^{3+2/j} k}
$$
distinct sets of size at most $k$ contains $r\ge3$ distinct sets with all pairwise intersections equal. In particular the base is independent of the ground set and constant at fixed $r$.

This gives the fixed-petal conclusion of OpenAI, *An exponential bound for sunflowers* (24 November 2026), Theorem 1.1. We use their shared-label method, including the sphere construction and matching idea of §§4–5. The proof below uses a single sum indexed by the first collision, takes all sums on the ambient sites and places the satellites on a grid inside two parallel boxes. For $j=2$ it gives $O(r^4)$ in the logarithm of the base in place of $O(r^5)$ in their planar §3. Arbitrarily large fixed $j$ give $O_\epsilon(r^{3+\epsilon})$. These estimates are **weaker** than the polylogarithmic dependence proved in the quantitative part of the original paper. The simplification is for the fixed-petal theorem.

## The price input

We assume OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (24 November 2026), Theorem 1.1, pp. 1–2. Use the complex field. For finitely many sites $S$ of positive diameter there is a nonnegative spectral value $\phi$ on tensors with one slot per site. It is monotone under local linear maps, multiplies under tensor product with corresponding slots grouped, and adds under direct sums taken at **all** sites. A nonzero tensor has value at least one. For $P\subset S$ nonempty let $G_P(N)=\sum_{i=1}^N e_i^{\otimes P}$ with scalar slots elsewhere. Then
$$
 \log_2\phi(G_P(N))=w(P)\log_2 N,\qquad
 w(P)=W(P)/W(S),\qquad
 W(P)=\sqrt{2\pi}\,\mathbb E\max_{p\in P} g\cdot p ,
$$
where $g$ is standard Gaussian. The support-function formula gives monotonicity, convex hull invariance, additivity under Minkowski sum and the usual length for a segment.

A test uses a fixed tensor $R$. Each local linear map may depend on the symbol there. Its cost is $\log_2(\phi(R)/\phi(Q))$ if its desired return is a fixed nonzero $Q$. Local dependence is realized linearly by retaining a basis label and using the corresponding map on that block. Tests multiply in parallel. To sum outputs with a common return space, take the direct sum of inputs at all sites and use the prescribed maps on each summand. Subtraction only changes a sign at one site.

## A short alphabet-independent test

Suppose disjoint groups $P,T$ each read a common $b$-bit symbol, respectively $x,y$. Write $K=P\cup T$, $a=w(K)$ and $\delta=w(P)+w(T)-a>0$. There is a test returning $Q$ on agreement, zero otherwise, at cost $O_{|K|}(1/\delta)$ uniformly in $b$. No condition is imposed if the controls within a group disagree.

**Sending a symbol.** To copy an $l$-bit symbol from $P$ to all of $T$ costs at most
$$
             (a-w(P))l+O_{|K|}(\sqrt l)
$$
in addition to returning a fixed tensor. Here are details of the packing. Let $p=|P|$, $c=|T|$, $d=\lceil\sqrt l\rceil+4$, $q=2^d$, $m=\lceil l/d\rceil+6$. In $\{0,\ldots,q-1\}^m$ choose $2^l$ equal-norm vectors as symbols. For each symbol $u$ choose $2^l$ vectors $v$ of equal norm and equal dot product with $u$, with a fixed order depending on $u$. These choices exist because each statistic takes at most $q^3$ values and $q^{m-6}\ge2^l$.

Let target slots range over symbols $g_z$ and source slots over their lists $v_i$. Impose
$$
             \sum_{z=1}^c g_z=cu+\sum_{i=2}^p v_i-(p-1)v_1.
$$
Dotting with $u$ forces each $g_z=u$ by equality of norms. The average condition then forces every $v_i=v_1$ by strict convexity, trivially for $p=1$. The output, using list positions at sources, is precisely $G_P(2^l)$ and a copy of the symbol at each target.

To implement the equation, use the diagonal on $K$ indexed by all characters of $(\mathbb Z/L\mathbb Z)^m$, $L=(p+c)q$. At each character, sum the permitted local basis outputs weighted by that character on the local contribution to the equation moved to one side. Assign the constant $-cu$ and normalization $L^{-m}$ to source one. Summing characters imposes equality by orthogonality, with no wraparound by the choice of $L$. The input has log value $a m\log_2 L=al+O_{|K|}(\sqrt l)$. Subtract the returned diagonal price.

**First collision.** For each $l=b,\ldots,1$ take an independent shared index $p_l$ on $K$ ranging over nonzero binary strings of length $l$. In that row of the table replace the current $l$-bit symbol by the name of its pair in the matching $\{z,z+p_l\}$, in binary vector addition. Use the same bijection of pairs to shorter strings everywhere. Denote by $H$ the product of the diagonals of these indices. For two distinct initial symbols every index tuple has exactly one step where the names first coincide, since the final name has length zero. Equal initial symbols have no such step.

Start with all of $H$. Subtract one tensor for each possible first collision step $l$. Retain all index slots except $p_l$, so both parties can locally compute their names of length $l$ using the higher indices. Send the first name from $P$ to $T$. If the names already agree, kill the term. Otherwise form their nonzero binary difference at every site of $T$, retain it, and send it back to $P$. This writes precisely the unique missing matching index that causes that first collision. Both sends have a fixed return tensor, with product denoted by $V_l$, and use combined input $U_l$. A newly received basis symbol can control the next map. All lower indices remain unrestricted.

Carry all $V_l$ through the initial term, and in a correction term supply all $V_i$ except the one produced there. Thus all outputs have compatible slots. The first-collision partition proves that the difference is exactly $H\otimes\bigotimes_l V_l$ on agreement and zero otherwise. Relative to this return the input spectral value is
$$
 1+\sum_{l=1}^b\frac{\phi(U_l)}{\phi(V_l)(2^l-1)^a}
 \ \le\ 1+\sum_{l\ge1}2^{1-\delta l+C_{|K|}\sqrt l}.
$$
Indeed both sends together cost at most $(a-\delta)l+C_{|K|}\sqrt l$. Bounding $C\sqrt l\le\delta l/2+C^2/(2\delta)$ and summing the geometric series proves the stated log cost. The use of full ambient direct sums avoids any renormalization lemma for spectral points on $K$.

## Placement and extraction

Let $n=\lceil r^{1/j}\rceil$ and $t=1/(4n)$. Use two groups $A,B$ at the vertices of the parallel boxes $\{0\}\times[0,1]^j$ and $\{j+\eta\}\times[0,1]^j$ in $\mathbb R^{j+1}$. Place each of $r-2$ singleton groups $Z_i$ at $(t,y_i)$ with distinct $y_i$ from the grid $\{1/n,\ldots,n/n\}^j$. All sites form $S$. Then $W(A)=W(B)=j$, $W(S)=2j+\eta$ by segment additivity. The surplus of the total normalized price over the sum of the group prices is $\rho=\eta/(2j+\eta)$.

Adding any satellite to either anchor box increases its width by at least $c_j t^{j+1}$ for some $0<c_j\le1$. Indeed take the first Gaussian component between 1 and 2 in the direction toward the satellite and each other component of absolute value at most $t/(2j)$. The event has probability at least a fixed positive multiple of $t^j$, and the satellite beats the old maximum by at least $t/2$ since its normal distance is at least $t$. Set $\eta=c_j t^{j+1}/2$. In particular $\rho$ is of order $t^{j+1}$ with constants depending only on $j$.

For each column of symbols we enforce the following implications. Agreement of the first two groups in a rule requires agreement with the third. A test need only vanish on a violation and return a fixed nonzero tensor on a constant column.

* For $(A,Z_i)\to B$ compare $P=A\cup Z_i$ to $T=B$. For $(B,Z_i)\to A$ interchange the anchors. The width estimate gives $\delta\ge\rho$ in both comparisons. Each costs $O_j(t^{-j-1})$.
* For $(Z_i,Z_h)\to A$ compare the two satellites together to $A$. Their distance is at least $4t$ and adjoining both to $A$ raises its width by at most $t$ since the enlarged hull lies in $[0,t]\times[0,1]^j$. Thus $\delta\ge3t/(2j+\eta)$, for cost $O_j(1/t)$.
* For $(A,B)\to Z_i$ copy the common symbol directly at cost at most one. For an alphabet of size $N$ supply the diagonal on $A\cup B\cup Z_i$ indexed by all sign strings $s\in\{-1,1\}^N$. Every anchor reading $x$ deletes component $x$ of its string, and one anchor multiplies by $s_x/2$. The satellite reading $y$ outputs scalar $s_y$. Summing over the deleted sign gives zero for $x\ne y$ and one for $x=y$. Thus on agreement the returned diagonal on $A\cup B$ has size $2^{N-1}$. The two supports have identical width, giving the cost bound.

If any two symbols agree, the rules force a constant column. Hence a column passing all implications is constant or pairwise distinct.

Let $\mathcal W$ be a nonempty family of words of length $k$ with no $r$ distinct words having only constant or pairwise distinct columns. Give each group its own diagonal on $|\mathcal W|$ labels and run all tests controlled by the corresponding symbols, retaining the words. Any tuple of words with two identical rows and all columns admissible is constant. By hypothesis every remaining nonconstant tuple has a violated rule and is killed. The result is therefore a single full diagonal on the words times all prescribed returns. Monotonicity gives
$$
 \rho\log_2|\mathcal W|\le
 O_j\big(k(r t^{-j-1}+r^2/t+r)\big).
$$
Since $1/t=O(r^{1/j})$, division proves the claimed exponent.

Finally enlarge sets of size below $k$ to size $k$ with private fresh elements, preserving all pairwise intersections. For $k>0$ color the ground elements independently and uniformly with $k$ colors. Some coloring retains at least $k!/k^k\ge e^{-k}$ of the family as rainbow sets. Read them as words in color order. Constant columns give the common intersection and distinct columns disjoint petals. Thus the word bound absorbs the coloring loss after adjusting the constant. The case $k=0$ is immediate. $\square$


## A dimension-uniform bound by two simplices

Here is a second placement that gives the cleaner estimate
$$
                   \log_2|\mathcal W|=O(k r^2\log^2(2r)).
$$
It uses the same tests. First make their size dependence explicit. With $H=\log_2(2|K|)$, take $d=\lceil\sqrt{lH}\rceil+4$ in the packing proof and keep $m=\lceil l/d\rceil+6$. The range of each statistic is still of size at most $q^3$ because $m\le q$. Now
$$
 m\log_2 L\le (l/d+7)(d+H)
        =l+O(\sqrt{lH}+H).
$$
In the first-collision sum absorb $O(\sqrt{lH})$ into $\delta l/2+O(H/\delta)$. Thus the equality test costs $O(H/\delta)$ with an absolute constant.

Use $r$ coordinate vectors in $\mathbb R^r$ as vertices of the first anchor, at height zero in an extra dimension. Their width $w_0$ satisfies $1\le w_0=O(\sqrt{\log(2r)})$ by the width of a pair and the Gaussian maximum bound, the latter obtained by bounding the exponential of the maximum by the sum of exponentials. The second anchor is their translate to height $w_0+\eta$. Put the satellites above distinct vertices at a common height $h$.

Choose a small absolute $\kappa>0$ so adding any one satellite to the first anchor increases its unnormalized width by exactly $\kappa$ for some $0<h\le w_0/2$. Indeed the increment for vertex $i$ is
$$
 \sqrt{2\pi}\,\mathbb E\big(hZ-(\max_j g_j-g_i)\big)_+,
$$
where $Z$ is an independent standard normal. It is continuous and nondecreasing for $h\ge0$ by symmetry and convexity. At $w_0/2$ Jensen's inequality conditional on $Z$ gives a lower bound
$$
           \sqrt{2\pi}\,w_0\,\mathbb E(Z/2-1/\sqrt{2\pi})_+ ,
$$
bounded away from zero. Take $\kappa<1/4$ below this bound and set $\eta=\kappa/2$. Adding the same satellite to the second anchor gains at least $\kappa$, since its normal distance is larger. Adding two to the first gains at most $2\kappa$ by the pointwise maximum bound, while their distance is $\sqrt2$.

The full width is $2w_0+\eta$ by Minkowski addition of the simplex and the normal segment. Consequently both the surplus and all required positive test gaps are at least a constant times $1/w_0$. Each test costs $O(w_0\log(2r))$ or less, with $O(r^2)$ tests per column. Dividing by the surplus proves the estimate. The same coloring argument transfers it to sets. This improves the boxes argument above, while the quantitative part of the cited manuscript still gives a smaller base.
