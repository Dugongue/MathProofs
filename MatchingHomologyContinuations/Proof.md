# Cohomology detected on lines and torsion-free matching groups

Let $V$ be a vector space of dimension at least three over a field. We use quotient conventions, so $P=\mathbf P(V)$ parametrizes quotient lines and $H^0(P,\mathcal O(1))=V$. Define the evaluation kernels

$$
M_r=\ker(\operatorname{Sym}^r V\otimes\mathcal O_P\to\mathcal O_P(r)),\qquad M=M_1.
$$

Write $G=\operatorname{Gr}(2,V)$ for the space of projective lines in $P$. Its tautological sequence is

$$
0\longrightarrow K\longrightarrow V\otimes\mathcal O_G\longrightarrow W\longrightarrow0
$$

with $W$ of rank two. We work in arbitrary characteristic.

## 1. The formula

**Theorem 1.** Let $r_i\ge1$ for $1\le i\le j$, with $j\ge1$, and let $a_s\ge1$ for $1\le s\le h$, allowing $h=0$. Put $q=j+h\ge2$ and

$$
E=\bigotimes_{i=1}^j M_{r_i}\ \otimes\
\bigotimes_{s=1}^h\bigwedge^{a_s}M.
$$

There is a natural isomorphism

$$
H^1(P,E(q-2))\cong
H^0\left(G,(\det W)^{q-1}\otimes
\bigotimes_i\operatorname{Sym}^{r_i-1}W\otimes
\bigotimes_s\bigwedge^{a_s-1} K\right).
$$

The isomorphism restricts classes to the family of lines. Thus a class vanishing on every geometric line is zero. Cohomology in degrees at least two vanishes at this twist. All positive cohomology vanishes for twists at least $q-1$, the latter also for $q=1$.

### Tools and conventions

Write $\nabla_\lambda$ for the induced Schur module of highest weight $\lambda$ with $\nabla_{(r)}=\operatorname{Sym}^r$. A good filtration is one with induced modules as successive quotients. We use the tensor product theorem for good filtrations, see [Mathieu, Filtrations of G-modules](https://www.numdam.org/item/ASENS_1990_4_23_4_625_0.pdf). In particular tensor products of exterior or symmetric powers have such filtrations. Multiplicities follow by ordinary Schur characters. We use split algebraic groups.

Weights on a full flag are written from the first quotient line down. For a dominant weight, sections form the induced module and higher cohomology vanishes by Kempf's vanishing theorem (G. Kempf, *Vanishing theorems for flag manifolds*, American Journal of Mathematics 98, 1976, 325–331). If an entry is one less than the next, **all** cohomology vanishes. Indeed forgetting the intervening flag step has projective-line fibers, on which the weight gives degree $-1$, with both direct images zero. A weight dominant within each block of a partial flag gives the corresponding induced bundles by pushing down along the flags within the blocks, with no higher direct images by dominant vanishing. These statements work relatively by local trivialization. They avoid a general characteristic-zero sorting rule in positive characteristic. For related work see [Raicu and VandeBogert](https://arxiv.org/abs/2306.14282).

## 2. Projecting to the highest line weight

Let $D$ be a polynomial representation of the general linear group of a space of dimension $\dim V-1$, with a good filtration whose partitions have first part at most $q$. For a sequence $0\to K\to M\to T\to0$ with $T$ a line there is a canonical quotient

$$
D(M)\longrightarrow T^q\otimes D_q(K)
$$

given by the part of degree $q$ in $T$ after a splitting. No higher degree occurs. Changing the lift of the line adds only terms of lower degree, so this projection is independent of the splitting. Taking that degree on representations is exact by the weight decomposition for a split torus.

Consider the two flag projections

$$
P\xleftarrow{\ \pi\ }\mathcal F=\{V\twoheadrightarrow W\twoheadrightarrow L\}
\xrightarrow{\ \rho\ }G,
$$

where $L$ is the quotient line and $T=\ker(W\to L)$. On $\mathcal F$ we have $0\to K\to M\to T\to0$, omitting pullback signs. Over $P$ the space $\mathcal F$ is the bundle of quotient lines $T$ of $M$.

For $D=\nabla_\lambda$ the degree-$q$ part is zero when $\lambda_1<q$. When $\lambda_1=q$ it is $\nabla_{(\lambda_2,\ldots)}K$ after extracting $T^q$. In the tableau construction order the line letter first. At most one copy fits in each column. Using all $q$ places fills precisely the first row, leaving a tableau of the tail. This identification respects the general linear group on $K$ by the Schur construction, alternating columns then multiplying rows.

The bundle $T^q\otimes D_q(K)$ has no higher direct images under $\pi$. This follows quotient by quotient from dominance of $(q,\lambda_2,\ldots)$ when $\lambda_1=q$. The map

$$
D(M)\longrightarrow\pi_*(T^q\otimes D_q(K))
$$

is onto and its kernel has a filtration by the terms with $\lambda_1<q$. First take a single induced quotient with $\lambda_1=q$. Both sides are $\nabla_\lambda M$ by the flag calculation and the map is nonzero on fibers by the projection just described. An induced module has scalar equivariant endomorphisms. Indeed evaluation at the standard flag gives an injection from these endomorphisms into linear functionals of the specified torus weight, which has multiplicity one. Thus the map is an isomorphism on this quotient. When $\lambda_1<q$ its target is zero. Exactness on filtered terms proves the assertion.

Twist by $L^{q-2}$. Every term in the kernel has zero positive cohomology on $P$. The weight $(q-2,\lambda_1,\ldots)$ is dominant if $\lambda_1\le q-2$, and the adjacent difference is $-1$ otherwise. We obtain, for $i\ge1$,

$$
H^i(P,D(M)(q-2))
\cong H^i(\mathcal F,L^{q-2}T^q\otimes D_q(K)).
$$

On the other projection $T=\det W\otimes L^{-1}$ and the relative canonical bundle is $\det W\otimes L^{-2}$. Consequently the only nonzero direct image of $L^{q-2}T^q$ under $\rho$ is the first higher one, equal to $(\det W)^{q-1}$ by relative duality. Hence

$$
H^i(P,D(M)(q-2))\cong
H^{i-1}(G,(\det W)^{q-1}\otimes D_q(K)).
\tag{1}
$$

The right side vanishes for $i>1$. Its filtration has weights $(q-1,q-1,\lambda_2,\ldots)$, which are dominant or have adjacent difference $-1$ since $\lambda_2\le q$. At twists $u\ge q-1$ the same argument directly on $P$ gives positive cohomology vanishing for $D(M)(u)$ from the weights $(u,\lambda_1,\ldots)$.

For $D(M)=\bigotimes_{s=1}^q\bigwedge^{e_s}M$, the weight hypothesis holds because each exterior power uses the line at most once and the tensor product has a good filtration. Here $D_q(K)=\bigotimes_s\bigwedge^{e_s-1}K$. Formula (1) is natural for the map which splits off one exterior argument and includes it into $V$, provided the starting exterior degree is at least two. On the projected part this splits off a $K$ argument and includes it into $V$, up to the fixed exterior sign. Indeed the one line argument has to stay in the exterior factor to survive the projection.

## 3. The two Koszul resolutions

Resolve $M_r$ on $P$ in homological degrees $a=0,\ldots,r-1$ with terms

$$
\bigwedge^{a+1}M\otimes\operatorname{Sym}^{r-1-a} V .
$$

At a point this is the degree $r$ component of the Koszul resolution of the ideal generated by a hyperplane, hence exact as an augmented complex. Tensor the resolutions for the $j$ factors and include all $h$ exterior factors. Denote the resulting terms by $C_a$. Exactness is preserved since the resolutions are locally split. For twists at least $q-1$ every term has zero positive cohomology by Section 2, proving the asserted vanishing. For twist $q-2$ only cohomological rows zero and one occur. Therefore cohomology above degree one vanishes and the degree-one cohomology is the cokernel of

$$
H^1(C_1(q-2))\longrightarrow H^1(C_0(q-2)).
$$

Indeed the resolution spectral sequence is supported on $(-a,i)$ with $a\ge0$ and $0\le i\le1$, so only this arrow reaches $(0,1)$.

Applying (1) to the terms identifies the row of degree-one cohomology with global sections of the following complex on $G$. Start with the bundle

$$
(\det W)^{q-1}\otimes\bigotimes_s\bigwedge^{a_s-1}K
$$

and tensor with the $j$ Koszul resolutions of $\operatorname{Sym}^{r_i-1}W$, whose terms in degree $a$ are

$$
\bigwedge^a K\otimes\operatorname{Sym}^{r_i-1-a}V.
$$

These resolve symmetric powers of the quotient by the linear ideal generated by $K$. The differential identification follows from the exterior argument in Section 2, taking the line lift last in each wedge. Every term has zero positive cohomology, since at most $q$ exterior powers of $K$ occur and their first parts are at most $q$. With the determinant twist the weights are dominant or have adjacent difference $-1$. Thus the cokernel on sections is exactly the space of sections in Theorem 1.

To see the restriction assertion explicitly, on each line with quotient $W$ the kernel $M_r$ maps onto

$$
\ker(\operatorname{Sym}^r W\to L^r)=T\otimes\operatorname{Sym}^{r-1}W.
$$

Its kernel is constant on that line. Each exterior factor similarly maps onto $T\otimes\bigwedge^{a_s-1}K$ with constant kernel. Choosing a splitting of $V\to W$ splits these descriptions along the line. In the tensor product, every term missing a $T$ has degree at least $-1$ after the twist. Only the term containing all $q$ copies contributes to $H^1$. Its projection is precisely the one above, as one sees on $C_0$ by multiplying the constant symmetric factors into the corresponding powers of $W$. This proves Theorem 1.

## 4. Integral consequences for disjoint blocks

On a finite set $U$ take vertices $(i,B)$ where $1\le i\le j$ and $B$ is an $r_i$-subset of $U$. Faces have distinct colors and disjoint blocks. Denote the complex by $X(U)$. Use reduced homology with the coefficient ring under discussion. Put $R=\sum_i r_i$ and

$$
Z(U)=\widetilde H_{j-1}(X(U)),\qquad
c_l=\operatorname{coeff}_{z^l}\left((1-z)\prod_i(1+z+\cdots+z^{r_i-1})\right)
$$

for $0\le2l\le R-j$. Define the deletion complex $B_\bullet(U)$ by

$$
B_a(U)=\bigoplus_{\substack{S\subseteq U\\|S|=a}} Z(U\setminus S)\otimes\det(S),
$$

where the determinant is the orientation line on $S$. The differential deletes one ordered element with the alternating sign and includes the cycle on the larger board. This computes FI-homology by [Gan and Li](https://arxiv.org/abs/1505.01777).

**Theorem 2.** The following integral groups are free abelian. Over any field they have filtrations by the Specht modules indicated, with the same multiplicities in all characteristics.

| Group | Size of $U$ | Shape for multiplicity $c_l$ |
|---|---|---|
| $\widetilde H_{j-2}(X(U))$, for $j\ge2$ | $R+j-2$ | $(R-1-l,j-1+l)$ |
| $H_p(B_\bullet(U))$, for $p\ge0$ | $R+j+p$ | $(R-l,j+l,1^p)$ |

Both groups vanish above the indicated sizes. Their integral ranks at equality are the sums of $c_l$ times the numbers of standard tableaux of the corresponding shapes.

For context see [Raicu on packing complexes](https://arxiv.org/abs/1209.1183), [Shareshian and Wachs, Theorem 7.2](https://arxiv.org/abs/math/0409054) on the ordinary chessboard specialization of the first group, and [Kintali, Lemma 4.3](https://shivakintali.github.io/papers/NEXP.pdf) for the equal-demand filling question. With unequal block sizes the vertices here still represent entire blocks. This differs from allowing several individual rooks in a row, as in the [multiple chessboard complexes of Limonchenko and Yu](https://arxiv.org/abs/2610.37827).

**Proof.** Work first over a field and choose $V$ sufficiently large with basis elements indexed by the letters of $U$ among its basis. Write $E_0=\bigotimes_i M_{r_i}$. For $u=|U|-R\ge0$ the weight-one part on the letters of $U$, zero on all other letters, gives

$$
H^a(P,E_0(u))_{\mathrm{mult}(U)}
=\widetilde H_{j-a-1}(X(U)).
$$

Indeed tensor the two-term evaluation complexes in degrees zero and one and twist by $u$. This resolves $E_0(u)$ by acyclic nonnegative line bundles. A multilinear monomial in the sections of degree $a$ specifies the $j-a$ surviving blocks and the remaining letters in the line bundle. The differential forgets one block by multiplication. Orient faces in color order. For forgetting color $i$ the signs differ from the simplicial signs by $(-1)^{i-1}$, absorbed by multiplying over the colors of each face. Multiplication by a new letter realizes the natural inclusion on top cycles.

For $t=|U|-R-p\ge j$, the deletion complex around degree $p$ is therefore the multilinear part of the Koszul complex with terms
$\bigwedge^a V\otimes H^0(P,E_0(t+p-a))$.
In degree $p$ its kernel before taking this weight is $H^0(P,\bigwedge^p M\otimes E_0(t))$, by the exterior Euler sequence, including $p=0$. The exact sequence

$$
0\to \bigwedge^{p+1}M\otimes E_0(t-1)
\to \bigwedge^{p+1}V\otimes E_0(t-1)
\to \bigwedge^p M\otimes E_0(t)\to0
$$

identifies the quotient by boundaries with $H^1(P,\bigwedge^{p+1}M\otimes E_0(t-1))$, since $H^1(P,E_0(t-1))=0$ by Theorem 1. The exterior powers give the determinant signs on omitted letters.

Apply Theorem 1 first with $h=0$ for the simplicial group and then with $h=1$, $a_1=p+1$ for the deletion group. This proves the larger-size vanishings. At equality the symmetric powers of $W$ in the answer have a tensor product with good filtration, with shapes $(R-j-l,l)$ of multiplicity $c_l$. Indeed the character on $\operatorname{diag}(1,z)$ of the product is the polynomial product defining $c_l$, and the character of such a shape is $z^l+\cdots+z^{R-j-l}$. Successive differences give the multiplicities. Incorporating the determinant adds $q-1$ to both parts. In the second case the $K$ factor appends $p$ parts equal to one. All these weights are dominant, so the induced filtration on sections follows by Kempf vanishing. Taking the indicated torus weight is exact over every field. On an induced Schur module it gives the ordinary Specht module, since in the column-alternating and row-multiplying construction the multilinear generators are the polytabloids.

Finally all complexes over the integers are finite and free in each chain degree. For the simplicial groups the universal coefficient sequence shows that equal dimensions over $\mathbb Q$ and all prime fields exclude integral torsion in the stated degree. In the deletion complex one must first check the use of top cycles under change of coefficients. In degrees $p+1,p,p-1$ that occur, the remaining board has size at least $R+j-1$. Its integral homology in degree $j-2$ vanishes by the field vanishings and finite generation, with the one-color case following from nonemptiness. Thus the top cycles commute with passage to fields in all three terms. The same universal coefficient argument now applies to the integral deletion complex at degree $p$, proving the result. $\square$
