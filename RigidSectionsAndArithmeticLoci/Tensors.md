# Approximate tensor networks on a fixed bounded-degree graph

## 1. A many-site estimate

Fix a field $k$, an integer $d\ge2$ and a gate arity bound $h\ge2$. There are $K$ sites, each holding $m$ copies of $k^d$. An operator on their joint tensor product has an input and an output index at each site. A tensor network has one vertex per site carrying these two indices, possibly other internal vertices, and a bond of dimension $r_e$ contracted along each edge $e$. Its load at a site is the sum of $\log r_e$ on incident edges. Logarithms are binary. A cost bound concerns bond dimensions only. Tensors at vertices are unrestricted.

The relative error of an approximant $Q$ to $T$ is
$$
 \frac{\operatorname{rank}(T-Q)}{d^{Km}}.
$$
This ordinary matrix rank uses all the inputs against all the outputs. It differs from the ranks of flattenings across spatial cuts.

**Theorem 1 (one graph for all circuits).** For each $K\ge2$ there is a simple graph on the $K$ sites of maximum degree at most four, or at most three when $K$ is a power of two, independent of all other parameters, with the following property. Consider an arbitrary circuit of $D\ge1$ layers of gates, each layer consisting of linear maps on disjoint sets of at most $h$ individual registers. Arbitrary local operators may also be interspersed between layers. For $m\ge h$ and $0<\eta\le1/2$, there is a network on this graph, without additional vertices, of relative error at most $\eta$ and load at **every** site at most
$$
 C D\log(2K)\sqrt{mL_+}\log(2+m/L_+),
 \qquad L_+=\min\{m,\log(2KD/\eta)\}.
 \tag{1}
$$
The constant depends only on $d,h$. The approximant can be realized by local operations and $O_h(D\log(2K))$ layers of disjoint two-site operations supported on the same graph. No invertibility hypothesis is required.

**Theorem 2 (lower bound for every cut).** Assume the Euclidean prices theorem specified in §4. Allow any $K\ge2$, any graph and additional internal vertices. Let $T$ be a single layer of disjoint invertible gates as above. For a set of sites $S$, let $n_S$ count the gates which are nonproduct across $S$ versus its complement. Here a product is a tensor product of two operators on those two groups of registers. Let
$$
 M_S=m\min(|S|,K-|S|).
$$
Fix $\alpha>0$. Whenever $n_S\ge\alpha M_S$, $M_S$ is sufficiently large and $0<\eta\le\eta_0$, every edge cut separating these two groups of sites has cost at least
$$
 \sum_{e\text{ in cut}}\log r_e
 \ \ge\ c\sqrt{M_S\min\{M_S,\log(1/\eta)\}}.
 \tag{2}
$$
The constants depend only on $d,h,\alpha$. The bound persists if $T$ belongs to the Zariski closure over the algebraic closure of the field of the networks with the given bonds plus errors of the indicated rank. Invertible operators local to the sites may precede and follow this layer.

For example, equip every pair of sites with its own gate on one register at each end, taking $m=K-1$. Use arbitrary invertible nonproduct gates, unrelated from pair to pair. Each cut with smaller side of size $s$ has $s(K-s)\ge sm/2$ active gates. At each site separately the lower bound is of order $\sqrt{m\min(m,\log(1/\eta))}$. The same fixed bounded-degree graph works for every such complete interaction pattern. Exact representation would need load at least $m$ at every site, by multiplicativity of flattening rank. At any sufficiently small constant error the least possible maximum load has order $m^{1/2+o(1)}$, and the least possible total cost of all bonds has order $K m^{1/2+o(1)}$. For $\eta=2^{-m^\theta}$, $0<\theta\le1$, replace $1/2$ by $(1+\theta)/2$. More generally these exponents hold whenever $K$ is at most polynomial in $m$ and every singleton has at least $\alpha m$ active gates. For the total cost, each bond is counted at most twice in the sum of singleton loads.

The upper construction exploits the freedom to move many independent registers in the same operation. It combines the classical [Beneš routing recursion](https://pages.cs.wisc.edu/~tvrdik/10/html/Section10.html), [shuffle-exchange networks](https://disco.ethz.ch/courses/distsys/lnotes/chapter22.pdf), and a central-layer interpolation argument related to [Alman and Williams](https://arxiv.org/abs/1611.05558) and [Zamir, §4](https://zamir.prof/kclq.pdf). The lower argument adapts the exchange obstruction of OpenAI, *The Tate conjecture for divisors in positive characteristic*, §2, 19 December 2026. We give the quantitative argument, including the asymmetric cut with arbitrarily many idle registers on one side.

## 2. Moving a bundle cheaply over any field

Across two sites, the operator Schmidt rank is the minimum number of product operators in a sum, equivalently the matrix rank after placing both indices of each site on its own side of the flattening.

**Lemma.** An exchange of $u\le m$ pairs of $d$-dimensional registers, leaving all other registers fixed, has an approximant of relative error at most $\varepsilon\in(0,1/2]$ and operator Schmidt rank at most
$$
 2^{C_d\sqrt{mL}\log(2+m/L)},\qquad
 L=\min\{m,\log(2/\varepsilon)\}.
$$

**Proof.** The case $u=0$ is trivial. In odd characteristic or characteristic zero a single swap is $I-2P$ for a projection $P$. We first explain the common interpolation step valid in every characteristic. Suppose the bundle is a tensor product of $u$ copies of $I+(\mu-1)P$ with $P^2=P$. Put $\lambda=\operatorname{rank}(P)/d^2$, regarded as a real number. The simultaneous eigenspaces on which exactly $j$ of the $u$ projections are one have total dimension fraction $\binom uj\lambda^j(1-\lambda)^{u-j}$. The product acts on them by $\mu^j$.

For error $\varepsilon'$ take a central interval about $u\lambda$ with $b+1$ consecutive integer weights omitting probability at most $\varepsilon'$. By Hoeffding's inequality we can take
$$
 b=O(\min\{u,\sqrt{u\log(2/\varepsilon')}\}).
$$
On these weights interpolate $\mu^j$ by $\sum_{i=0}^b c_i\binom ji$. The coefficient matrix has integer determinant one, by taking successive row differences and using Pascal's identity. Hence this is valid in all characteristics. The sum of products of projections on all $i$-subsets realizes the binomial coefficient on that eigenspace. The resulting sum has Schmidt rank at most $\sum_{i=0}^b\binom ui d^{2i}$, since each two-register projection has rank at most $d^2$ in this flattening. Its ordinary rank error is at most the omitted dimension. The logarithm of the sum is $O_d(b\log(2+u/b))$ for $b\ge1$ by the binomial bound, and zero for $b=0$.

In characteristic two the swap is a permutation matrix of determinant one. A transposition of two coordinates is the product $E_{12}(1)E_{21}(1)E_{12}(1)$ in those coordinates, where $E_{ij}(z)=I+ze_{ij}$ uses a matrix unit. Choose a scalar $\mu\ne0,1$, passing from $\mathbb F_2$ to $\mathbb F_4$ if necessary. With $J=\operatorname{diag}(\mu,1,\ldots,1)$, the identity
$$
 J E_{12}(z)J^{-1} E_{12}(-z)=E_{12}((\mu-1)z)
$$
expresses each transvection after relabeling as a product of two conjugated projection scalings with parameters $\mu,\mu^{-1}$. Thus each swap is a product of a bounded number $b_d$ of such scalings in the same order at every position.

Apply interpolation in each layer at error $\varepsilon/(e b_d)$ where the extension degree $e$ is at most two. In the single-layer case use $e=b_d=1$. Relative rank errors add by telescoping a product and Schmidt ranks submultiply. To return to the original field apply a base-linear functional taking one to one entrywise. Each product operator becomes a sum of at most $e$ product operators over the base field by expanding the first factor in a basis. Each ordinary rank-one error term likewise becomes a sum of at most $e$ rank-one terms. These losses are included in the chosen error and constant. The asserted bound with $m$ follows by $u\le m$, using that $b\log(2+m/b)$ increases with $b>0$. $\square$

## 3. Fixed routing graphs

First let $K=2^a$. Label sites by binary strings of length $a$. Include the matching toggling the low bit. Also include the matchings of two involutions generating cyclic rotation of the bit positions. Explicitly let $R$ be reversal and $C$ cyclic rotation. Both $R$ and $CR$ are involutions and $(CR)R=C$. Drop loops and repeated edges.

Every permutation of the sites is routable in the fixed sequence of switch dimensions
$$
 0,1,\ldots,a-1,a-2,\ldots,0.
$$
A switch dimension permits any choice of swaps between sites differing exactly at that bit. For the recursion, group source and destination sites into pairs differing at bit zero. Draw a bipartite multigraph joining each source pair to the destination pairs of its two items. It is two-regular and alternating colors on its even cycles give one item of each color at each end. Use first and last switches to put the two colors into the two bit-zero classes and to return them to their requested destinations. The interior consists of independent permutations on these two classes. This proves the claim by induction, with one switch at $a=1$. To implement the sequence on the fixed graph, maintain a rotated addressing so the current switch bit is low. Consecutive dimensions differ by one, so between stages a single rotation or inverse suffices, using two whole-site matching exchanges. The first and last addressing are the original one. There are $O(\log(2K))$ matching stages.

For arbitrary $K$ take $a=\lceil\log K\rceil$ and use the same dimension sequence on logical addresses $0,\ldots,K-1$, omitting a switch if its other address is absent. In the recursion pair consecutive addresses, with one unpaired last address for odd size. In the odd case the bipartite graph has two degree-one endpoints and otherwise degree two. Along the path between the endpoints, alternating colors can start and end with the color for the even addresses, since the endpoints lie on opposite sides and the path has odd length. This assigns both unpaired items to the larger class. The two interior permutations are on the even and odd addresses separately. Dividing their addresses by two with rounding down gives consecutive integers in each class. Recurse, padding the middle with idle stages for a class needing fewer dimensions. Every logical switch in dimension $i$ thus joins addresses at distance $2^i$.

For odd $K$ take physical addresses modulo $K$. For even $K$ take the nonzero addresses modulo $K+1$, initially adding one to the logical address. In both cases doubling modulo the chosen odd modulus permutes the physical addresses. At dimension $i$ place the lanes by applying inverse doubling $i$ times to their initial addresses. Every required switch now joins consecutive residues modulo that modulus. Include all such adjacency edges. To change addressing between stages also include the matchings of two involutions whose product is doubling. Such involutions exist for any permutation by writing a cyclic shift on each cycle as the product of two reflections. The graph has degree at most four, the addressing is restored at the end, and no spare site has been used.

An arbitrary permutation of all $Km$ registers has the same stage bound. Draw the source-to-destination multigraph on two copies of the sites. It is $m$-regular, so repeated perfect matching extraction by Hall's theorem partitions it into $m$ permutations. Order the registers locally by their matching labels. Run the fixed switch schedule for all labels simultaneously. Each paired switch now exchanges a subset of the labels, a bundle covered by §2. Whole-site addressing changes exchange every label in each matched pair. Reordering locally at the end finishes routing.

In one circuit layer, group gates by arity $j$. For that arity there are at most $Km/j$ gates. Since $K\lfloor m/j\rfloor\ge Km/(2j)$, at most two batches suffice to place the inputs of every gate of a batch together at one site. Complete this placement arbitrarily to a permutation of all registers. Route, apply the gates locally and undo routing. Different batches commute because the gates act on disjoint registers. This gives a realization with $O_h(D\log(2K))$ matching stages and at most $P=O_h(KD\log(2K))$ bundle exchanges in total.

Approximate each bundle at error $\eta/\max(1,P)$. Tensoring with identities preserves the relative error and telescoping bounds the final error by $\eta$, even in the presence of singular local maps. A two-site operator of Schmidt rank $r$ is a shared index of size $r$ and a local map at each end for each value of the index. Multiply local maps chronologically, and combine the shared indices of repeated edges into a single bond. The log dimensions therefore add, and each site meets at most one exchange per stage. Since $\log(2\max(1,P)/\eta)=O_h(\log(2KD/\eta))$, the lemma proves (1).

## 4. The quantitative exchange obstruction

We condition only on the theorem **Euclidean prices** in OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, 24 November 2026. We use the following content over the algebraic closure of $k$. For finitely many distinct points in the Euclidean plane as tensor sites there is a cost $H=\delta\log F$, where $F$ is multiplicative on tensor products, additive on direct sums and nonincreasing under separate linear maps at the sites. A pairwise tensor $\sum_{j=1}^r e_j\otimes e_j$ between points at distance $l$ costs $l\log r$. The constant $\delta$ is the cost of a shared binary index on all the points. Thus the tensor supplied by any network on these points costs at most the sum of its wire costs by applying the vertex maps.

Consider a rectangle of width one and height $t\in(0,1]$. Use the four corners and the two further points at horizontal positions $1/4,3/4$ on the bottom side. We have $\delta\le5$ by copying an index along a tree connecting the points along three sides of the rectangle. A sum of two tensors of cost at most $C$ has cost at most $C+5$, by folding the direct sum locally. Such upper cost bounds persist under Zariski closure. Indeed the $j$-th tensor power of a point in the closure belongs to the linear span of the $j$-th powers before closure, by polynomiality. In fixed ambient dimension $D_0$ this span has dimension at most $\binom{j+D_0-1}{D_0-1}$, grouping coordinates by monomials. Fold a direct sum of that many powers, divide the cost by $j$ and let $j$ tend to infinity.

Let the two sides of a bipartition be registers represented by the upper and lower horizontal sides of this rectangle, with inputs on the left and outputs on the right. Let $M$ be the log dimension of their tensor product, and $M_1$ the log dimension of the upper register. Suppose a factor of dimension $2^w$ in each register is exchanged with the other, leaving all remaining factors fixed. The quantities $w,M_1,M$ need not be integers. The exchange has exact cost
$$
 M+2w(\sqrt{1+t^2}-1)\ge M+wt^2/2,
$$
by multiplicativity applied to its horizontal and diagonal wires. A sum of $r$ product operators costs at most $M+t\log r$, since the two input sites share a vertical index and send their outputs horizontally. An arbitrary error of ordinary rank at most $2^{M-\lambda}$ factors through that dimension between the two further points. Gather both inputs at the first and distribute the outputs from the second. The resulting cost is at most
$$
 M+\tfrac12(\sqrt{1+16t^2}-1)M_1-\lambda/2
 \ \le\ M+4t^2M_1-\lambda/2.
$$
The lower register has no detour, however large its dimension. For $0<\lambda\le M_1$ take $t^2=\lambda/(16M_1)$. If the exchange belongs to the closure of such sums plus errors, then
$$
 wt^2/2\le t\log r+5.
$$
In particular, when $w\lambda/M_1\ge320$,
$$
 \log r\ \ge\ \frac{w}{16}\sqrt{\lambda/M_1}.
 \tag{3}
$$

## 5. Generating the test exchange and proving Theorem 2

We include the uniform algebraic generation step to cover gates of arbitrary bounded arity in all characteristics. Work over the algebraic closure. Suppose $T$ on $A\otimes B$ is invertible and nonproduct, with $\dim A\dim B\le d^h$. Adjoin a three-dimensional space $U$ on the first side and $V$ on the second. Write $g$ for $T$ extended by identities, $D_0=9\dim A\dim B$, and
$$
 H=\mathrm{GL}(U\otimes A)\otimes\mathrm{GL}(V\otimes B)
 \subseteq\mathrm{GL}_{D_0}.
$$
With $q=(9d^h)^2+1$, products $HgHg\cdots gH$ with exactly $q$ occurrences of $g$ are dense in $\mathrm{GL}_{D_0}$.

To prove this, let $H_i=g^iHg^{-i}$. The closures of $H_0\cdots H_j$ inside $\mathrm{GL}_{D_0}$ are irreducible and increasing. By dimension two consecutive ones agree by step $q$. Conjugation by $g$ sends the earlier into the later and hence preserves their common closure by dimension. That closure is stable under left multiplication by $H_0$ and thus by $H_1$. It contains the group they generate.

There exist $X\in\operatorname{End}(A)$ and $Y\in\operatorname{End}(B)$ with
$$
 C=[T(X\otimes I)T^{-1},I\otimes Y]\ne0
$$
for the additive commutator. Otherwise the commutant identity and dimension imply that $T$ normalizes $\operatorname{End}(A)\otimes I$. The induced automorphism is inner, and removing the first local factor then leaves an operator on $B$ alone.

With tensor order $U,V,A\otimes B$ take the group commutator of
$$
 I+E_{ij}\otimes I\otimes T(X\otimes I)T^{-1},
 \qquad
 I+I\otimes F_{uv}\otimes(I\otimes Y)
$$
for off-diagonal matrix units of the auxiliary spaces. These belong to $H_1$ and $H_0$. Terms repeating either unit vanish, giving $I+E_{ij}\otimes F_{uv}\otimes C$. The coefficient can now be made arbitrary. Commuting on the left with $I+E_{li}\otimes I\otimes(P\otimes I)$ for $l$ distinct from $i,j$ changes the first unit to $E_{lj}$ and the coefficient to $(P\otimes I)C$. Permute the first auxiliary basis back. The reversed construction with $E_{jl}$ gives right multiplication, and the second auxiliary space allows both multiplications by $I\otimes Q$. Products with the same two units add the coefficients. The attainable coefficients thus contain the whole two-sided ideal generated by $C$, which is the full matrix algebra.

This yields elementary transvections between individual basis vectors differing in both auxiliary coordinates. For any two distinct basis vectors choose an intermediate address differing from both in each auxiliary coordinate. The elementary commutator identity supplies the remaining transvections. Thus the group contains $\mathrm{SL}_{D_0}$, and local determinants fill the multiplicative group over the algebraic closure. This proves generation. Right multiplication of $H_0\cdots H_q$ by $g^q$ proves the asserted density for positive words.

Now take the cut in Theorem 2 and place the smaller side above. An edge cut of cost $R$ gives Schmidt rank at most $2^R$ by summing over the cut indices. Strip away the prescribed invertible local factors, all gates local across this cut and the two factors of any product gate. These operations preserve both ranks. There remain $n=n_S$ independent nonproduct gates and idle identities. Adjoin $U,V$ separately at each active gate. Their simultaneous exchange with identities elsewhere belongs to the closure of words with $q$ copies of the stripped operator and local operators across the cut interspersed. Indeed the separate dense sets of words have dense Cartesian product, and tensoring is polynomial.

If the stripped operator belongs to the closure of Schmidt rank at most $2^R$ plus relative rank error at most $\eta$, this exchange belongs to the corresponding closure with bounds $2^{qR}$ and $q\eta$. Tensoring with identities preserves both bounds. For each word, multiplication submultiplies Schmidt ranks and telescoping bounds the errors. Polynomiality of each word, and then closedness of the target set, justify both passages to closure.

We have
$$
 M_1=M_S\log d+n\log3,\qquad w=n\log3.
$$
Since $\alpha M_S\le n\le M_S$, both quantities are comparable to $M_S$. Take $\lambda=\min(M_S,\log(1/(q\eta)))$. For sufficiently small fixed $\eta_0$ and sufficiently large $M_S$ the threshold in (3) holds and $\lambda\ge\tfrac12\min(M_S,\log(1/\eta))$. Applying (3) with $\log r=qR$ proves (2). $\square$

The lower bound addresses a single layer. Successive layers can cancel, so a count of gates across an entire circuit cannot imply (2) without further assumptions.

