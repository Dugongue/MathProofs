# Recovering block sizes from the homology of colored matchings

Let $r_1,\ldots,r_j$ be positive integers and $R=\sum_i r_i$. On a finite set $U$, form the simplicial complex $K(U)$ with vertices $(i,B)$, where $B$ is an $r_i$-subset of $U$. Faces have distinct colors and pairwise disjoint blocks. The symmetric group on the letters of $U$ acts on this complex. We compute two families of representations and show that either one determines the entire multiset of demands.

Work over $\mathbb C$. Write $[\lambda]$ for a Specht module and $\mathbb S_\lambda$ for a Schur functor. Set $m_i=r_i-1$, $m=R-j$, and

$$
F(z)=\prod_{i=1}^j(1+z+\cdots+z^{m_i}),\qquad
c_l=\operatorname{coeff}_{z^l}\big((1-z)F(z)\big)\quad(0\le l\le\lfloor m/2\rfloor).
$$

Put $Z(U)=\widetilde H_{j-1}(K(U);\mathbb C)$. Injections of sets act by relabeling and inclusion. We use FI-homology in the explicit sense of Section 1.

**Theorem.** If $j\ge2$ and $|U|=R+j-2$, then

$$
\widetilde H_{j-2}(K(U);\mathbb C)
\cong \bigoplus_l [R-1-l,j-1+l]^{\oplus c_l}.
$$

For every $j\ge1$, $p\ge0$ and $|U|=R+j+p$,

$$
H_p^{\mathrm{FI}}(Z)(U)
\cong \bigoplus_l [R-l,j+l,1^p]^{\oplus c_l}.
$$

The corresponding groups vanish on all larger sets. Both formulas use the same multiplicities, independent of $p$. In either formula, the representation on this one set, with the type of homology and its degree specified, determines the demands up to permutation.

For example, with three blocks of size two, $F=(1+z)^3$. On seven letters the first group is $[5,2]\oplus 2[4,3]$. The second group on $9+p$ letters is $[6,3,1^p]\oplus 2[5,4,1^p]$. For one color only the second formula applies and gives $[r_1,1^{p+1}]$.

For ordinary chessboards, [Shareshian and Wachs, Theorem 7.2](https://arxiv.org/abs/math/0409054) give the integral Catalan calculation for the first group, including its rational representation in the proof. For the wider setting see [Raicu on packing complexes](https://arxiv.org/abs/1209.1183). The equal-size filling question occurs in [Kintali, Lemma 4.3](https://shivakintali.github.io/papers/NEXP.pdf). Here we calculate the full letter action for unequal sizes in characteristic zero. We do not assert an integral Specht decomposition.

## 1. Two groups from one bundle calculation

Take a vector space $V$ of dimension $d+1$ as large as needed, with distinct basis vectors for the letters. On the space of one-dimensional quotients of $V$ put

$$
M_a=\ker(\operatorname{Sym}^a V\otimes\mathcal O\to\mathcal O(a)),
\qquad M=M_1,\qquad E=\bigotimes_i M_{r_i}.
$$

The evaluation maps are onto. We have $H^0(\mathcal O(a))=\operatorname{Sym}^a V$ for $a\ge0$. The multilinear part on $U$ means weight one on each of its letters and zero elsewhere. It takes $\mathbb S_\lambda V$ to $[\lambda]$ for $|\lambda|=|U|$ by Schur–Weyl duality. Taking this weight is exact.

For $t=|U|-R\ge0$, tensor the two-term evaluation complexes in degrees zero and one, and twist by $t$. This resolves $E(t)$ in cohomological degrees starting at zero. Each term is a sum of nonnegatively twisted line bundles, so global sections compute cohomology. In a term with $a$ factors evaluated, a multilinear monomial specifies the $j-a$ surviving disjoint blocks. Its other letters occur in the line-bundle factor. The differential forgets one block by multiplication. This is the augmented simplicial boundary up to signs, with degrees reversed. Indeed forgetting color $i$ gives signs differing by $(-1)^{i-1}$, absorbed by multiplying a face by the product of those signs over its colors. Permutations of letters preserve color order. Thus

$$
H^a(E(t))_{\mathrm{mult}(U)}
\cong \widetilde H_{j-a-1}(K(U);\mathbb C).
$$

In particular the first group in the theorem comes from $H^1(E(j-2))$. Multiplication by a new letter on the degree-zero sections induces the inclusion on top cycles.

For the second group use the [Gan–Li complex](https://arxiv.org/abs/1505.01777) with term in degree $a$ given by

$$
\bigoplus_{\substack{S\subseteq U\\ |S|=a}}
Z(U\setminus S)\otimes \det(\mathbb C^S).
$$

The differential removes one letter at a time from the ordering in the determinant, with alternating signs, and includes the corresponding cycle on the larger set. Put $t=|U|-R-p\ge j$. At degree $p$ and its neighboring terms this is the multilinear part of the Koszul complex with terms

$$
\bigwedge^a V\otimes H^0(E(t+p-a)).
$$

The wedge gives exactly the determinant sign on omitted letters. The kernel in degree $p$ is $H^0(\bigwedge^p M\otimes E(t))$ before taking the weight, by the exterior Euler sequence. This includes $p=0$. Applying global sections to

$$
0\longrightarrow \bigwedge^{p+1}M\otimes E(t-1)
\longrightarrow \bigwedge^{p+1}V\otimes E(t-1)
\longrightarrow \bigwedge^p M\otimes E(t)\longrightarrow0
$$

identifies the quotient by incoming boundaries with

$$
H^1\left(\bigwedge^{p+1}M\otimes E(t-1)\right),
$$

since $H^1(E(t-1))=0$ for $t\ge j$, as proved next.

## 2. The only cohomology that can contribute

Use $q$ factors, namely the $j$ evaluation kernels and optionally one distinguished factor $\bigwedge^{p+1}M$. Without this factor put $q=j$ and $p=0$. With it put $q=j+1$. Write $b=q-1$. The desired twist in both boundary problems is $b-1=q-2$ with $q\ge2$.

Resolve each $M_{r_i}$ by

$$
\cdots\longrightarrow \bigwedge^3 M\otimes\operatorname{Sym}^{r_i-3}V
\longrightarrow \bigwedge^2 M\otimes\operatorname{Sym}^{r_i-2}V
\longrightarrow M\otimes\operatorname{Sym}^{r_i-1}V
\longrightarrow M_{r_i}\longrightarrow 0
$$

with negative symmetric powers omitted. At each point this is the degree $r_i$ part of the Koszul resolution of the ideal generated by the hyperplane $M\subset V$. It is therefore exact. Tensor these resolutions, leaving the optional factor intact, and denote the terms by $C_a$ in homological degree $a$ before twisting.

Each term is a sum of constant representations tensored with $\mathbb S_\lambda M$ for $\lambda_1\le q$, by the exterior Pieri rule. Recall the projective Borel–Weil–Bott rule, for example from [Weyman, Cohomology of Vector Bundles and Syzygies](https://doi.org/10.1017/CBO9780511546556). For twist $u$ sort

$$
(u+d,\lambda_1+d-1,\ldots,\lambda_d)
$$

in decreasing order and subtract $(d,d-1,\ldots,0)$. A tie gives no cohomology. Otherwise the number of inversions gives its degree and the resulting partition its Schur functor on $V$.

For $u\ge q-1$ no higher cohomology occurs, even for $q=1$. This proves the vanishing used in Section 1 and both larger-size vanishings. For $u=q-2$ and $q\ge2$ there is no cohomology above degree one, and the degree-one rule is

$$
H^1((\mathbb S_\lambda M)(q-2))=
\begin{cases}
\mathbb S_{(b,b,\lambda_2,\ldots)}V & \lambda_1=q,\ \lambda_2<q,\\
0 & \text{otherwise}.
\end{cases}
$$

Consequently in total degree one we need exactly the cokernel of

$$
H^1(C_1(q-2))\longrightarrow H^1(C_0(q-2)).
$$

Indeed the resolution spectral sequence has positions $(-a,h)$ with $h\le1$. No higher differential can reach or leave $(0,1)$.

Only one summand in the tensor of exterior powers at $C_0$ has first row $q$. It is $(q,1^p)$ with multiplicity one, since every single-box addition to the initial column must extend the first row. Thus for $\alpha=(b,b,1^p)$ our target is

$$
\mathbb S_\alpha V\otimes\bigotimes_i\operatorname{Sym}^{m_i}V.
$$

## 3. Which relations survive the map

For each $i$ with $m_i>0$ the corresponding term of $C_1$ replaces its $M$ by $\bigwedge^2M$. Before multiplying into the constant symmetric factor, we claim that the resulting image in

$$
\mathbb S_\alpha V\otimes V
$$

is precisely the sum of the Pieri summands that add a box **below the second row**.

To check the map, first decompose the other $q-1$ bundle factors. Only $\mathbb S_\nu M$ with $\nu=(q-1,1^p)$ can contribute, with multiplicity one. All other terms have first row too short to reach $q$ even with an exterior two-box addition. Put $\mu=(q,1^p)$. The Koszul arrow on the two moving slots is antisymmetrization followed by including the last $M$ into $V$. Project the first two factors of

$$
\mathbb S_\nu M\otimes M\otimes M
$$

onto $\mathbb S_\mu M$ before this inclusion. This projection loses no target in degree one by Section 2. Moreover the inclusion

$$
\mathbb S_\mu M\otimes M\longrightarrow\mathbb S_\mu M\otimes V
$$

is an isomorphism on degree-one cohomology after twisting by $q-2$, since the quotient $(\mathbb S_\mu M)(q-1)$ has a Bott tie.

On any shape obtained from $\nu$ by one addition in the first row and another in a lower row, the antisymmetric part has nonzero projection to the path through $\mu$. Here is the explicit branching check. If only that ordering of the boxes is allowed they are in the same column and transposition acts by $-1$. If both orders are allowed, Young's orthogonal form on the two paths has off-diagonal entry of magnitude $\sqrt{1-1/e^2}$, where $e$ is the difference of box contents (column minus row) and $|e|\ge2$. The antisymmetric line has nonzero projection to both paths. This uses the usual tableau branching basis of Schur–Weyl duality, as described in [Young's orthogonal form](https://math.mit.edu/~apost/courses/18.217_2020/lectures/lecture21_18217.pdf).

The vertical Pieri rule permits no two additions in the first row. Under the degree-one Bott rule, the lower addition becomes precisely an addition to $\alpha$ below its second row, with a tie excluding any invalid partition. Nonzero maps along a fixed shape remain nonzero on its nonvanishing cohomology, since they are scalar isomorphisms on those copies. This proves the image claim.

## 4. Removing the relations and reading the answer

Use $m$ ordered tensor positions first, starting from

$$
T=\mathbb S_\alpha V\otimes V^{\otimes m}.
$$

Let $J$ be the span of the relations in Section 3 on the first position tensored with all remaining positions, and all their translates by permutations of the $m$ positions. For $m=0$ put $J=0$. Let $G=\prod_i S_{m_i}$ permute the positions within the symmetric factors. The cokernel is $(T/J)_G$, with the subscript denoting coinvariants. Indeed, passing to coinvariants multiplies symmetric factors. A relation can occupy any slot in any nonempty group of positions, since the corresponding term of $C_1$ supplies that relation with an arbitrary symmetric tensor in the remaining slots of each group. Conversely every such image comes from $C_1$.

In the multiplicity space for a final shape $\gamma\supseteq\alpha$, the branching basis consists of standard tableaux of the skew shape $\gamma/\alpha$. The relations select exactly the paths with first addition below row two and then take their permutation span. Whenever such a path exists that span is the whole multiplicity space. Adjacent swaps of incomparable boxes connect all linear extensions of the box order, and Young's orthogonal form gives a nonzero off-diagonal entry for every allowed swap. Starting from one path vector therefore generates every path vector.

If $b\ge2$, any new box below row two permits such a path. One can add either the first new bottom box in column one or the third-row box in column two when the third row already exists. For $p=0$ the same observation holds even for $b=1$. The only remaining case is $b=1$, $p>0$, with the distinguished factor and $j=1$. Here all $m$ positions are symmetrized together. By horizontal Pieri a new box in column two below row two would require several new boxes in that column and cannot survive. Any additional bottom box in column one is killed as before.

Thus after taking coinvariants only additions in the first two rows matter. They have lengths $m-l,l$ with $0\le2l\le m$. The skew diagram is an ordinary two-row diagram translated by $b$ columns. Its multiplicity space is the Specht representation $[m-l,l]$ of $S_m$, as is also seen directly from the identical content differences in the branching basis. The dimension of its $G$-coinvariants is the multiplicity of $\mathbb S_{(m-l,l)}\mathbb C^2$ in

$$
\bigotimes_i\operatorname{Sym}^{m_i}\mathbb C^2
$$

by Schur–Weyl duality. The character on $\operatorname{diag}(1,z)$ of this product is $F(z)$, while the character of the two-row summand is $z^l+\cdots+z^{m-l}$. Successive differences give exactly $c_l$. The final Schur shape is $(b+m-l,b+l,1^p)$. Taking multilinear parts proves both formulas.

Finally the homological degree determines $j$ in the first formula. In the second the smallest second row is $j$, since $c_0=1$. The size of the set then gives $R$, and the multiplicities recover $F$ by the character identity. Now

$$
(1-z)^j F(z)=\prod_i (1-z^{r_i}).
$$

The least positive exponent with a nonzero coefficient on the right is the least remaining demand, and the negative of that coefficient counts its occurrences. Divide out those factors and repeat until the polynomial is one. This recovers the multiset. $\square$
