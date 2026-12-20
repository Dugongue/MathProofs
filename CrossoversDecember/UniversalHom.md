# Prescribing all nonconstant morphisms between smooth hypersurfaces

**Theorem.** Fix $n\ge3$ and $r\ge1$. There are $r$ smooth degree-$D$ hypersurfaces
$$
V_1,\ldots,V_r\subset\mathbb P^{n+1}_{\mathbb Q}
$$
of a common degree, with ample canonical bundles and Brody hyperbolic over $\mathbb C$, having the following simultaneous property.

Given **any** projective $\mathbb Q$-schemes $W_1,\ldots,W_r$ of dimension less than $n$, possibly empty or nonreduced, there is a smooth hypersurface $H$ over $\mathbb Q$ with ample canonical bundle and
$$
\operatorname{Hom}_{\rm nc}(V_i,H)\simeq W_i\qquad(1\le i\le r)
$$
as schemes. Here the open and closed subfunctor of nonconstant morphisms includes all degrees. Every such map is a closed immersion. Evaluation identifies $W_i\times V_i$ with a closed subscheme of $H$, and these subschemes are pairwise disjoint. The target degree can be taken arbitrarily large in a fixed ambient space once the $W_i$ are given.

The target is Brody hyperbolic precisely when each $W_i(\mathbb C)$ admits no nonconstant entire curve. The source and target hypersurfaces are geometrically simply connected with geometric Picard group $\mathbb Z$.

**Example.** One fixed smooth hyperbolic threefold hypersurface $V$ works for every finite local $\mathbb Q$-algebra $B$ with residue field $\mathbb Q$. There exists a smooth Brody hyperbolic hypersurface $H$ with exactly one nonconstant holomorphic map from $V$, and its full nonconstant morphism scheme is $\operatorname{Spec}B$. For $B=\mathbb Q[t]/(t^m)$, $m\ge2$, the distinguished deformation over this ring cannot lift to $\mathbb Q[t]/(t^{m+1})$, since every lift of $t$ has nonzero $m$th power. Thus uniqueness and hyperbolicity still allow arbitrarily high orders of obstruction.

The confinement argument below is based on David Ganz's [Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/2612.01836v1), especially the use of forests of ratios and the higher-dimensional test of Proposition 6.6. We include the estimates and the scheme-theoretic argument needed here.

## 1. Equations confining low-genus maps and entire curves

Suppose $S\subset\mathbb P^p$ is a projective scheme, embedded linearly onward into $\mathbb P^N$ with $N>p$ and $N-p>\dim S$. Choose forms $G_1,\ldots,G_h$ of one degree $a\ge1$ generating its ideal sheaf in the larger space. Choose $m=h+6N+2$ rational linear combinations $B_i$ of these forms so every $h$ coefficient rows are independent (Vandermonde rows suffice).

Choose rational linear forms $L_1,\ldots,L_m$ in linear general position with the following property. For every forest on a subset of the indices with more than $2N$ edges, the ratios $L_i/L_j$ along the edges separate points where all participating forms are nonzero. Indeed for distinct projective points, in affine chart representatives, equality of all edge ratios requires one proportionality scalar per tree for the values at the two points. For each fixed pair and scalars, these are independent linear equations on the forms, one per vertex. Since the number of vertices minus trees exceeds $2N$, the bad incidence has image of smaller dimension. There are finitely many forests, so rational choices exist.

For a large positive integer $l$ take
$$
F=\sum_{i=1}^m c_i B_i L_i^l
$$
with nonzero rational $c_i$. A general choice in the scalars gives a smooth hypersurface. Off $S$ the system is base point free since at most $N$ linear forms vanish at a point and any $h$ combinations suffice, so Bertini applies. On $S$ the gradients span at least the $N-p$ normal directions given by the equations of $\mathbb P^p$. The incidence of singular points therefore has image of smaller dimension. Rational choices follow by density.

### Relations on a curve

Fix $g_0\ge1$. We claim that for $l$ sufficiently large the following holds for every nonconstant map $f:C\to\mathbb P^N$ of a smooth connected projective complex curve of genus at most $g_0$. Write $\mathcal L=f^*\mathcal O(1)$, $e=\deg\mathcal L$. If $s_j\in H^0(C,\mathcal L^a)$ and $b_i$ are formed from the $s_j$ by the same coefficient rows as the $B_i$, then
$$
\sum_i c_i b_i (f^*L_i)^l=0\quad\Longrightarrow\quad s_j=0\text{ for every }j .
$$

Otherwise at least $m-h+1-N$ summands survive since at most $h-1$ of the $b_i$ can vanish identically. Join indices whenever the corresponding sections occur together in a minimally linearly dependent subset of the surviving summands. There are no isolated vertices because every term in the relation is a combination of the others. A spanning forest has at least half as many edges as vertices, hence more than $2N$ edges.

Take a minimal dependence of size $u+1$. Any $u$ members give a basis of their span and a nonzero Wronskian independent up to scale of this choice. Its degree is
$$
u(l+a)e+u(u-1)(g(C)-1).
$$
Indeed derivatives through order $u-1$ transform triangularly under coordinate and frame changes, contributing the $u(u-1)/2$ power of the canonical bundle. A basis with distinct vanishing orders gives a nonzero leading determinant by Vandermonde. At each point omit a member of least vanishing order. Every other member of positive order contributes at least its order minus $u-1$ to the determinant order. Each summand has at most $(a+1)e$ distinct zeros, by its product form. Thus the common zero divisor of the $u+1$ members has degree at least
$$
(l+a)e-u(u-1)(g_0-1)-(u+1)(u-1)(a+1)e .
$$
For any pair of these members, writing $\delta$ for the degree of the common zero divisor of the two pulled-back linear forms, this common degree is at most $l\delta+2ae$. Therefore each edge ratio has degree
$$
e-\delta\le C_0 e/l,\qquad C_0=a+m^2(g_0+a+1).
$$

The linear equations given by the forest ratios in homogeneous point coordinates have rank $N$ generically on the image. Otherwise their projective kernel contains a second point avoiding all participating hyperplanes, contrary to separation. Select $N$ generically independent equations. Their signed maximal minors recover $f$, with rows written using pairs of base point free sections representing the ratios. Thus $e$ is at most the sum of those $N$ ratio degrees, since removing a common divisor can only lower degree. Taking $l>N C_0$ gives a contradiction.

### Entire curves

Every nonconstant entire curve $f \colon \mathbb C\to V(F)$ lands in $S$. A rational curve extends to $\mathbb P^1$ and is covered by the preceding test with $s_j=f^*G_j$. For a transcendental curve assume otherwise and use the same forest on the nonzero summands $c_i(f^*B_i)(f^*L_i)^l$, with the pulled-back bundle trivialized holomorphically.

Write $T_f(R)$ for Nevanlinna characteristic. We use the first main theorem, the elementary estimates for products and ratios, and [Cartan's second main theorem with truncation](https://www.degruyterbrill.com/document/doi/10.1515/dema-2023-0136/html). For a minimal dependence of size $u+1$, use the surviving members of that dependence as projective coordinates after removing common zeros. They define a linearly nondegenerate curve $g$ in their relation hyperplane $\mathbb P^{u-1}$, with the $u+1$ coordinate hyperplanes in general position for $u\ge2$. Its characteristic satisfies
$$
T_g(R)\le (u+1)(u-1)(a+1) T_f(R)+o(T_f(R))
$$
outside an exceptional set of finite measure. Indeed for transcendental $g$ the second main theorem bounds $T_g$ by the sum of coordinate zero counts truncated at $u-1$, plus $o(T_g)$. Every such zero is a zero of either $f^*B_i$ or $f^*L_i$, whose counting functions are bounded by $aT_f+O(1)$ and $T_f+O(1)$ by the first main theorem. Absorb the error first to obtain $T_g=O(T_f)$ and then the displayed bound. For rational or constant $g$, including the case $u=1$, its characteristic is $O(\log R)=o(T_f(R))$.

Taking a coordinate ratio gives
$$
l T_{(L_i/L_j)\circ f}(R)\le T_g(R)+aT_f(R)+O(1)
$$
because the ratio of the $B$ forms contributes at most $aT_f+O(1)$. The same recovery by minors bounds $T_f$ by the sum of $N$ edge characteristics plus $O(1)$. Indeed the minors are multihomogeneous of degree one in each of the $N$ pairs, so their norm on reduced entire representatives is bounded by a constant times the product of the pair norms, and cancelling common zeros can only decrease the characteristic up to a constant by Jensen's formula. The finite collection of estimates contradicts $l>N C_0$.

### The mapping functor

Let $V$ be smooth connected projective of dimension $n\ge2$ with a very ample polarization whose general complete intersection curve has genus at most $g_0$. Then
$$
\operatorname{Hom}_{\rm nc}(V,S)\ \simeq\ \operatorname{Hom}_{\rm nc}(V,V(F)).
$$
Indeed a nonconstant morphism has positive degree on every smooth integral test curve cut by $n-1$ general hyperplanes, since a nonzero effective hyperplane pullback intersects the polarization to the power $n-1$ positively. These curves sweep a dense subset. The relation test on them gives vanishing of every $G_j$ on the morphism.

For a family over a local Artin $\mathbb C$-algebra with maximal ideal $\mathfrak m$, suppose the pulled-back $G_j$ vanish modulo $\mathfrak m^v$. Their classes modulo $\mathfrak m^{v+1}$ are sections on the special fiber with coefficients in $\mathfrak m^v/\mathfrak m^{v+1}$ by flatness. Each coefficient tuple satisfies the same relation, with the linear forms evaluated on the special fiber. Restriction to the same curves forces all coefficients to vanish. Inducting from $v=1$ proves factorization over the Artin base. Applying this to all Artin reductions of the universal map at closed points of the locally finite type Hom scheme, Krull intersection gives actual vanishing in the local rings above those points. These suffice since all closed points of the universal family map to closed points of the Hom scheme. The factorization is unique and descends from $\mathbb C$ to $\mathbb Q$. Nonconstancy is open and closed by local constancy of the degree against the fixed polarization.

## 2. Rigid hyperbolic source hypersurfaces

Use the construction with $S=\varnothing$, $N=n+1$ and the single generator $1$ of degree zero. The proofs still apply with $a=0$, as constant coefficients have no zeros. Thus for a fixed list of $m=1+6N+2$ linear forms, we can use
$$
\sum_{j=1}^{m} c_j L_j^D=0
$$
of one large degree $D$ to obtain smooth Brody hyperbolic hypersurfaces with all scalars nonzero. Require $D> N+1$ and $D\ge2m$.

Every linear equivalence between two such hypersurfaces permutes the projective classes of the forms $L_j$. Indeed the space of all derivatives of order $D-m$ of the equation is exactly the span of $L_j^m$. To isolate any term, take a differential operator given by a homogeneous polynomial of degree $D-m$ vanishing at the other projective classes but not that one. A product of separating linear forms suffices. The only pure $m$th powers in this span are the indicated ones up to scale. Any $m+1$ distinct projective classes give independent $m$th powers, by the same separating-product argument and the perfect pairing in characteristic zero.

The group permuting the classes is finite and acts faithfully on the list since it contains a projective frame. It acts by monomial matrices on the independent powers $L_j^D$. Every nonidentity permutation has proper projective fixed locus on the parameter space of coefficients. Thus one can pick $r$ rational coefficient vectors giving smooth hypersurfaces, outside all such fixed loci, in distinct orbits. These choices have no nonidentity projective automorphism.

By Lefschetz the geometric Picard groups are generated by the hyperplane classes, and the varieties are simply connected. Every isomorphism preserves the ample generator and is linear by completeness of the hyperplane system. Any nonconstant morphism between two of these hypersurfaces is finite since its pullback of the hyperplane is ample, hence surjective by dimension. Their canonical classes are the same positive multiple of the respective hyperplane classes by adjunction. The ramification formula forces the positive integral pullback multiplier of the hyperplane class to be at most one, hence one. The degree is therefore one and the map an isomorphism. We conclude that the only nonconstant maps among the sources are their identity maps. These are reduced isolated points of their Hom schemes, since the automorphism groups have zero tangent space in characteristic zero (finite type group schemes are smooth there, and automorphisms here preserve the polarization).

## 3. Prescribing the morphisms

Embed the projective scheme
$$
S=\coprod_{j=1}^r W_j\times V_j
$$
in a projective space, omitting empty factors. Apply Section 1 with $g_0$ large enough for the finitely many source sectional genera and choose the target degree larger than the ambient dimension plus one. Smoothness, Lefschetz and adjunction give the target properties.

For a map from $V_i$ to a block $W_j\times V_j$, the first projection is constant. Indeed a nonconstant map would pull back an ample line bundle to a positive power of the ample generator on $V_i$, with nonzero top intersection, contradicting the dimension of $W_j$. The second projection must then be nonconstant and so is the identity with $j=i$. The same classification holds in families. A connected proper source fiber selects one block, giving a decomposition of the parameter scheme into open and closed parts by properness. A fiberwise constant projection to $W_j$ factors through the base because the source projection has universal pushforward of its structure sheaf equal to the structure sheaf of the base. Locally one may take the image in an affine open by properness and apply this identity to the coordinate functions. The second projection factors through the reduced identity point of its Hom scheme. This proves the claimed isomorphisms, with evaluation the given inclusions of the blocks.

Finally every nonconstant entire curve in $H$ lies in $S$ by Section 1 and projects constantly to the corresponding $V_i$. Conversely an entire curve in $W_i$ gives one in $H$ by choosing a point of $V_i$. This proves the hyperbolicity criterion and completes the proof. $\square$

