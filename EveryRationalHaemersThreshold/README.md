# Nonsemidecidable fractional Haemers thresholds at every rational value above two

Fix a rational $q>2$. For each field $k$ of characteristic different from two the predicate
$$
\mathcal H_f(G;k)\le q
$$
on finite undirected graphs is **not recursively enumerable**. The same holds for the predicate $\xi_f(\overline G)\le q$ on complex projective rank, and even for
$$
\inf_{\operatorname{char}k\ne2}\mathcal H_f(G;k)\le q .
$$
These claims hold on a common effective family with $\alpha(G)=\lfloor q\rfloor$ and all indicated values at least $q$. Each graph either has equality simultaneously, or has a strictly positive gap uniform over the fields. For each parameter there is no computable positive lower bound by graph order for this gap when it is positive.

We prove a quantitative comparison for arbitrary inputs. The estimate is uniform over the representation field and input graph, with constants depending only on the chosen rational threshold. The decision result concerns the infimum itself. It does not require that the infimum have a finite witness.

## 1. A uniform comparison of excesses

For a graph $X$ write $\rho(X)$ for the infimum of $n/l$ over representations by rank-$l$ idempotents on $k^n$ with both products zero on every edge. This equals $\mathcal H_f(\overline X;k)$ by factoring a fitting matrix and taking the column block times the row block at each vertex, or conversely factoring each idempotent through its image. Alternatively require complex orthogonal projections throughout, giving $\rho(X)=\xi_f(X)$.

Write $q=N/m$ with $m\ge2$ and $N\ge2m+2$, scaling as needed. We use the graph $H=H(X)$ of Section 2 of [Kneser rigidity and rational attainment](../RationalHaemersRigidity/README.md). We recall it explicitly. Begin with the Kneser graph of all $m$-subsets of $[N]$ under disjointness. Reserve three labels $A$ with remaining label set $B$. For every vertex $v$ of $X$ add the vertices
$$
U_{v,P}\quad (P\subset B,\ |P|=m-1),\qquad
W_{v,Q}\quad (Q\subset B,\ |Q|=m-2).
$$
Join $U_{v,P}$ to all Kneser vertices disjoint from $A\cup P$, and similarly for $W_{v,Q}$ with $A\cup Q$. Join $U_{v,P}$ to $W_{v,Q}$ if $P,Q$ are disjoint. For every edge $vw$ of $X$ join $U_{v,P}$ to $U_{w,P'}$ if $P,P'$ are disjoint.

**Comparison theorem.** For an effective constant $c_{N,m}>0$, independent of $X$ and of the field, we have
$$
c_{N,m}\min\{1,(\rho(X)-3)_+\}
\ \le\ \rho(H)-q\ \le\
\frac{(\rho(X)-3)_+}{m}.
$$
Here $x_+=\max(x,0)$. The same constants work for orthogonal projections.

The Kneser vertices force $\rho(H)\ge q$ by Theorem 2 of the cited proof. For the upper bound a representation of $X$ of type $(n,l)$ can be padded to ambient dimension $3l+(n-3l)_+$. The extension in Section 2 there gives a representation of $H$ of type $(Nl+(n-3l)_+,ml)$. Explicitly, use three $l$-dimensional coordinate spaces inside the padded ambient space and add $N-3$ further ones. On the first space of dimension $3l+(n-3l)_+$ use the original vertex idempotent for the $U$ vertices and a mutually annihilating rank-$2l$ idempotent for the $W$ vertices of that same $v$. Add the indicated coordinate projections on $P,Q$ respectively. The original idempotents enforce the cross-vertex edges. Taking infima gives the upper bound.

## 2. Extracting a representation from a near minimizer

Take a representation of $H$ of type $(n,l)$ and put $\delta=n/l-q$. Restrict to the Kneser vertices and apply Theorem 1 of [Stable splitting of Kneser representations](../StableKneserSplitting/README.md). The ambient space decomposes into $N$ coordinate spaces of common dimension $d$ and a residual space of dimension
$$
r\le C(mn-Nl)=Cm l\delta,
$$
with $C=C_{N,m}\ge1$ effective. The Kneser vertices respect this splitting and act by their coordinate projections on the first $N$ spaces. In particular $0\le l-md\le r$. For orthogonal input this splitting is orthogonal.

Identify the active three coordinates with a subspace $V$ of dimension $3d$. Each vertex $U_{v,P}$ has image in $V$ plus the coordinates $P$ and the residual space. Indeed all remaining coordinate spaces are covered by the images of its Kneser neighbors, and those neighbors act on their own coordinates by identity. The same support conclusion holds for $W_{v,Q}$, and both types kill all coordinates outside their indicated supports. These assertions use $N-m-2\ge m$ so the complement of $A\cup P$ is covered by $m$-subsets.

Define
$$
L_{v,P}=V\cap\operatorname{im}U_{v,P},\qquad
M_{v,Q}=V\cap\ker W_{v,Q}.
$$
Then
$$
\dim L_{v,P}\ge l-(m-1)d-r\ge d-r,\qquad
\dim M_{v,Q}\le(m+1)d+r-l\le d+r.
$$
The second bound uses that $W_{v,Q}$ has full rank $l$ on its support, whose dimension is $(m+1)d+r$. For disjoint $P,Q$ one has $L_{v,P}\subseteq M_{v,Q}$.

Choose once and for all two disjoint $(m-1)$-sets $P_0,P_1$ in $B$. A path of $m-1$ single exchanges connects them. Each successive pair has a common disjoint $(m-2)$-set, since $|B|\ge2m-1$. Hence each successive pair of spaces $L$ for the same $v$ lies in a space of dimension at most $d+r$ while both have dimension at least $d-r$. Their intersection has codimension at most $2r$ in either. Intersecting successively therefore gives
$$
\dim(L_{v,P_0}\cap L_{v,P_1})\ge d-(2m-1)r.
$$

Put $a=2m-1$. If $d-ar>0$, choose a subspace $D_v$ of that dimension in this intersection. On $V$ apply $U_{v,P_0}$ and then any projection onto $D_v$ from the full ambient space. The resulting map fixes $D_v$ and kills $D_w$ whenever $vw$ is an edge, since $D_w$ lies in the image of $U_{w,P_1}$. This gives rank-$d-ar$ idempotents on $V$ realizing $X$. For orthogonal input the spaces $D_v,D_w$ are orthogonal on edges, so use their orthogonal projections directly.

If $\delta\le [2Cm(1+ma)]^{-1}$ then
$$
d-ar\ge \frac{l-(1+ma)r}{m}\ge\frac{l}{2m}.
$$
Consequently
$$
\rho(X)-3\le\frac{3ar}{d-ar}\le6aCm^2\delta .
$$
For larger $\delta$ the truncated lower bound follows directly. Thus one may take
$$
c_{N,m}=\min\{[2Cm(1+ma)]^{-1},[6aCm^2]^{-1}\}.
$$
Taking the infimum proves the comparison theorem. $\square$


## 3. A strict gap uniform over fields

Apply the construction to $X$ equal to the complement of a graph in [The exact threshold three for fractional Haemers bounds is not semidecidable](../HaemersThresholdThree/README.md). We recall the precise consequences of that proof. From a word $w$ in a fixed finitely presented solvable group with undecidable word problem, it produces $X$ with triangles and the following properties.

* If $w$ is nontrivial, $\rho(X)=3$ over every field of characteristic different from two and for projective rank. Approximating finite models are available over the respective prime fields and by rational orthogonal projections for the complex model.
* If $w$ is trivial, a three-color model of the auxiliary graph in Section 2 there is impossible in any nonzero unital algebra with two invertible. Indeed the palette and prism identities give the involutions in a nonzero corner. The relator commutations then force the tested involution to equal identity and its conjugate to equal negative identity, a contradiction. The proof of impossibility uses only unital ring identities and the scalar $1/2$.

In the second case there is a **single positive gap** above three for $X$ over all the indicated fields. Otherwise choose representations with ratios tending to three, allowing the field to vary. Form the product ring of their matrix rings modulo the sequences of vanishing relative rank. This is a nonzero unital ring with two invertible, since inverses of two are present coordinatewise. The triples in the construction are triangles, so their idempotents sum to identity modulo vanishing relative rank. The required conflict products are zero on edges. Thus the quotient supplies exactly the forbidden three-color model. Projective rank is also bounded below by the complex field parameter.

By the comparison theorem $G=\overline{H(X)}$ now has all indicated bounds equal to $q$ in the nontrivial case and a positive uniform gap in the trivial case. In particular taking an infimum over the fields preserves the same dichotomy.

## 4. Graph order and semidecidability

Use the theorem of O. G. Kharlampovich on a [finitely presented solvable group with unsolvable word problem](https://doi.org/10.1070/IM1982v019n01ABEH001405). Its trivial words are recursively enumerable by listing consequences of the finite presentation, so the nontrivial words are not. A procedure accepting the graphs with parameter at most $q$ would accept exactly the nontrivial words.

We can restrict the comparison to graphs with independence number $\lfloor q\rfloor$. The Kneser vertices give this many independent vertices in $G$ by disjoint subsets, and every independent set is a lower bound for each parameter by direct sums of mutually annihilating images. Thus a graph with larger independence number is already known to be negative. Filtering these graphs by a finite test preserves nonsemidecidability on the remaining family.

Finally suppose a computable positive lower estimate $\eta(v)$ for the excess on negative inputs existed, where $v$ is graph order. We may take the estimate rational by decreasing it. Enumerate finite-dimensional representations seeking a ratio below $q+\eta(v)$. For a fixed field use its prime field. For projective rank use rational orthogonal projections, and for the infimum over fields use just the field of three elements. All these searches use exact finite tests. In the affirmative case the witnesses from Section 3 extend by the upper-bound construction of Section 1, retaining their coefficient fields. Orthogonal complements and projections of rational subspaces can be formed over the rationals by ordinary Gram matrices. In the negative case the gap excludes every such witness. This would semidecide the nontrivial words, which is impossible. $\square$

The argument addresses exact thresholds. It does not claim undecidability for distinguishing two values separated by a fixed positive tolerance.
