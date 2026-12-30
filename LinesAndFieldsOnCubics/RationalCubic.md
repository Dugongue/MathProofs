# A rational smooth cubic of diameter three with universal line distances

**Theorem.** Assuming the [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130), there is a single smooth Fano cubic hypersurface $X$ over $\mathbb Q$, **rational over $\mathbb Q$**, with the following properties.

* Its graph of rational points joined by rational lines on $X$ has diameter three. Every pair of endpoints of height at most $H\ge 2$ has a chain of at most three lines with junction and Plücker heights at most $H^C$ for a constant $C$.
* On a computable sequence on a rational normal quartic, every computably enumerable simple graph is realized on a uniformly computable subsequence by distance two for edges and three for nonedges. Distinct marks always have distance two over every completion.
* No computable function of the endpoint heights bounds the least junction height for all distance-two instances.

**Geometric version.** Start instead with any projective family of quadratic labels over $\mathbb P^2_{\mathbb Q}$ as in [the graph construction, §§1–5](../EveryEnumerableGraphOnOneSmoothCubic/README.md). The extension below preserves exactly the junctions of every distinct pair of marks on its chosen arc over every ordered field. In particular, when every label witnessed over that field has nonzero leading coefficient, these junctions are in bijection with the witnesses over the unique monic quadratic with the two specified roots. All original chains persist over arbitrary extensions. No Diophantine hypothesis is required for this version, rationality, or the global three-line upper bound over $\mathbb Q$.

The idea is to impose a pair of conjugate complementary planes for rationality while retaining two smaller rational planes for the diameter bound. The polar subtraction must remain positive on all new directions.

## 1. Doubling the core

Write $F_0=F/D$ for the normalized polynomial of the graph construction in coordinates $t=(s',x)$, where $s'=(s_1,\ldots,s_k)$ with $k=6$ and $x$ contains all remaining coordinates, including $s_0$. Take $d=\dim x>k+1$ by padding the normal block. Thus
$$
 F_0(s',0)=s_1\|s'\|^2,\qquad t_a=(a,x_*)
$$
at the normalized marks, with the same $x_*$ for every mark. Norm squares are sums of coordinate squares.

Double these coordinates by $v=(s'',y)$ of the same block sizes. Choose a rational form $C(t,v,v)$, linear in $t$ and quadratic in $v$, with
$$
 C(t,t,t)=F_0(t),\qquad C((s',0),v,v)=s_1\|v\|^2.
$$
Indeed $F_0(t)-s_1\|t\|^2$ belongs to the ideal of the $x$ coordinates. Use one such factor of each monomial in the first slot.

Let $P(t,v,v)$ vary among forms of this bidegree with $P(t,t,t)=0$. Let $K$ be trilinear, symmetric and block diagonal in its first two slots for the splitting $(s',x)$. Put
$$
 G=F_0(t)+C(t,v,v)+P(t,v,v)+K(t,t,v)+K(v,v,v).
$$
This vanishes for $v=\pm it$, where $i^2=-1$.

For general $P,K$ the cubic $G$ is smooth. Off the common zero set of the variations this follows by Bertini in characteristic zero, taking the chart of the linear system where the fixed part has coefficient one. The variations include
$$
 (t_jv_l-t_lv_j)v_b,\qquad t_j^2v_j+v_j^3.
$$
Hence their common zeros have $v=0$ or $v=\pm it$. At $v=0$ use smoothness of the core. On either conjugate plane, $t\ne0$, and derivatives of the first variations in the $v$ directions span the annihilator of $t$ by choosing $v_b\ne0$. For $t_j\ne0$ the second variation has derivative $-2t_j^3$ along $\Delta v=t$. Thus singularity imposes $k+d$ independent conditions at a point of a $(k+d-1)$-dimensional locus, proving the assertion by incidence dimension.

## 2. The global diameter extension

Write $u=(x,v)$, of dimension $h=k+2d$. Introduce vectors $z,w$ of equal dimension $N=2r$. For a linear family of quadratic forms write $A(u)[z]$ for evaluation, and $B(y)(z,w)$ for the symmetric bilinear polarization with $B(y)(z,z)=B(y)[z]$. Take
$$
\begin{aligned}
 \Phi={}&G+s_1(\|z\|^2+\|w\|^2)\\
 &+M\big(A(u)[z]+A(u)[w]+R(w)[z]+S(z)[w]\\
 &\hspace{42mm}+B(x)[z]-B(x)[w]+2B(y)(z,w)\big)
\end{aligned}
$$
for a large fixed positive integer $M$. Impose only $R(b)[b]=S(b)[b]=0$ identically on the two cross families. The two coordinate planes $Z=\mathbb P(z)$ and $W=\mathbb P(w)$ lie on $\Phi=0$, as do the complementary conjugate planes
$$
 v=\pm it,\qquad w=\pm iz
$$
with matching signs.

We require each of the two matrix families
$$
 L(u,w)=A(u)+B(x)+R(w),\qquad J(u,z)=A(u)-B(x)+S(z)
$$
to have at least ten eigenvalues of each sign with absolute value at least $\gamma$ times the norm of its argument, for a common $\gamma>0$ and every nonzero real argument.

To see that a real open set works, start at $B=0$ and use symmetric matrices with zero diagonal blocks and off-diagonal $r$ by $r$ blocks. For $A$ allow arbitrary linear blocks. For $R$ use a block $T_1(w_1)+T_2(w_2)$, splitting $w=(w_1,w_2)$. Make the coefficients of $T_1$ alternating between row and input indices and those of $T_2$ alternating between column and input indices. This gives the required diagonal vanishing. If $w_1\ne0$ then $T_1(w_1)$ ranges over all matrices left annihilated by $w_1^{\mathsf T}$, as contraction of alternating forms gives precisely the annihilating covectors. Likewise for $w_2$ on the right. Use the same prescription independently for $S$.

At a fixed nonzero complex argument the evaluation image of the off-diagonal block therefore has codimension at most $r$. Rank at most nine costs at least $(r-9)^2-r$ conditions. Choose $r>9$ with this number greater than $h+2r-1$. Projective incidence dimension excludes low rank everywhere for a general choice, for both families simultaneously. The signed singular values and compactness on the real unit spheres give the claimed open set in the full allowed coefficient space. Shrink it to a bounded open set with uniform $\gamma$.

## 3. Smoothness and rationality

For fixed $M\ne0$ vary $P,K,A,B,R,S$ together. Bertini again leaves only the common zeros of the variations. At $z=w=0$ use the smoothness of $G$. Else the $R,S$ variations include
$$
 (w_jz_l-w_lz_j)z_b,\qquad(w_jz_l-w_lz_j)w_b.
$$
Thus $z,w$ are proportional, including the possibility that one vanishes. Their minors give $N-1$ independent derivative conditions at each such point.

* If $w\ne\pm iz$, variation of $A$ forces $u=0$, and gives $h$ additional independent derivatives in $u$. The locus of possible points has dimension at most $k+N$, less than $h+N-1$.
* If $w=\sigma iz$ for $\sigma=\pm1$, variation of $B$ forces $y=\sigma ix$, and gives $d$ independent derivatives in $(x,y)$ in addition to the minor conditions. The variations of $G$ force $v=0$ or $v=\pm it$. Unless $v=\sigma it$ and $t\ne0$, this implies $x=y=0$. The locus then has dimension at most $k+N-1<d+N-1$.
* In the remaining case $v=\sigma it$, $t\ne0$, the $P,K$ derivatives supply $k+d$ conditions as in §1. In addition to the $N-1$ minor conditions, variation of $A$ supplies a nonzero derivative along $\Delta w=z$ because $u\ne0$. The resulting $k+d+N$ conditions exceed the dimension of the conjugate plane.

This proves geometric smoothness for a Zariski open dense set. After fixing the size bounds below, this open meets the required real opens in rational choices. Adjunction gives the Fano property.

Over $\mathbb Q(i)$ the two complementary planes give a birational parametrization by their product. The join of a general pair meets the cubic in a unique third point. Indeed only bidegrees $(2,1),(1,2)$ occur in the two plane blocks and neither part vanishes identically by smoothness along the planes. The inverse is projection to the two blocks. Conjugation exchanges the factors, so the parameter space descends to the Weil restriction of one projective space, rational over $\mathbb Q$ by its affine chart.

## 4. Preservation of the junctions

For a proposed junction write its core coordinates as $(r',x_R)$ with $s_0$ coordinate $r_0$, and its additional coordinates as $v,z,w$. Put $\delta=a-b$ oriented by $\delta_1>0$, $m=(a+b)/2$, and $\eta=r'-r_0m$. Denote the first and second mixed line coefficients at the mark $a$ by $A_a,B_a$. The core contribution to
$$
 ((B_a-B_b)-r_0(A_a-A_b))/\delta_1
$$
is at least
$$
 \tfrac3{10}\|\eta\|^2+\tfrac14\|\delta\|^2r_0^2+\tfrac{49}{5}\|U\|^2
$$
by [the polar calculation](../EveryEnumerableGraphOnOneSmoothCubic/README.md), where $U$ is the original normal block. The additional contribution is exactly
$$
 \|v\|^2+\|z\|^2+\|w\|^2+
 \frac{P((\delta,0),v,v)+2K((\delta,0),(\eta,0),v)}{\delta_1}.
$$
Indeed the inputs $u$ coincide at the marks. The difference of the two first-order $K$ terms supplies the midpoint subtraction, and block diagonality removes $x_R$.

Since $\|\delta_\perp\|\le\delta_1$, choosing all coefficients of $P,K$ sufficiently small makes the absolute value of the fraction at most $(\|\eta\|^2+\|v\|^2)/10$. This follows termwise from $2|ab|\le a^2+b^2$. For arbitrary ordered fields, pass to the real closure. The secant inequality on the arc transfers from the reals since it is a universal polynomial inequality with rational coefficients there. The vanishing line conditions therefore force $v=z=w=0$. Conversely the core sits unchanged in the cubic.

## 5. Three lines globally

We give the details needed to apply the [diameter argument and pencil lemma](../GlobalDiameterThreeOnOneSmoothCubic/README.md). A point $p$ is suitable for $Z$ if $(u_p,w_p)\ne0$ and
$$
 |s_{1,p}|\le M\gamma\|(u_p,w_p)\|/2 .
$$
Use the analogous test for $W$. Except when $s_1=u=z=w=0$, every real point is suitable for at least one plane for sufficiently large $M$. Indeed for $s_1\ne0$ normalize to one. Failure of both tests gives $\|u\|,\|z\|,\|w\|\le2/(M\gamma)$. Then $G=\|s'\|^2(1+O(M^{-1}))$ since $G(s',0)=s_1\|s'\|^2$ and $\|s'\|\ge1$. All remaining terms are $O(M^{-2})$. These bounds are uniform on the bounded coefficient opens. The case $s_1=0$ is immediate, and exceptional points join every point in either plane.

For $p$ suitable for $Z$, joining it to $[z]$ requires one linear condition and the quadric $s_{1,p}\|z\|^2+M L(u_p,w_p)[z]=0$. The extra mixed term involving $B(y)(z,w)$ affects only the linear condition. Even with one extra linear restriction Meyer supplies a rational solution. The same holds for $W$, so endpoints using a common plane are done.

For $p$ suitable for $Z$ and $q$ suitable for $W$, choose $[z]$ as above with $z\perp z_q$. To join $[w]$ to both $q$ and $[z]$ imposes two linear conditions and the quadrics
$$
 s_{1,q}\|w\|^2+M J(u_q,z_q)[w],\qquad M J(0,z)[w].
$$
A combination with coefficients $\alpha,\beta$ uses input $(\alpha u_q,\alpha z_q+\beta z)$ of squared norm $\alpha^2\|(u_q,z_q)\|^2+\beta^2\|z\|^2$. Suitability gives at least ten eigenvalues of each sign for every nonzero combination, hence eight after the restrictions. The pencil lemma supplies $[w]$. The [polynomial height argument](../GlobalDiameterThreeOnOneSmoothCubic/Heights.md) applies unchanged since all coefficients have bit length $O(\log H)$ in fixed dimension.

Finally use the universal label family of the graph construction, §6. Its local witnesses persist, direct lines remain excluded, and §4 preserves the global distance-two relation. Nonedges prove sharpness of the diameter. Any computable bound on the least height of a distance-two junction would decide a computably enumerable complete edge relation by finite enumeration.
