# Polynomial degrees for Zariski closures of maximal compact intersections

Let $G$ be a vector extension of an abelian variety $A$ over $\mathbb R$, or over $\mathbb C$, and let $K$ be the maximal compact subgroup of its real or complex points, respectively. Use fixed locally closed embeddings into projective spaces. Take any closed algebraic $X\subseteq G$ cut out by equations of degree at most $D\ge1$ and any translating point $u$. Put
$$
 Y=X\cap(u+K)
$$
on the indicated points. Throughout we take complex Zariski closures. Degree is projective degree, summed over irreducible components.

**Theorem.** The degree of the Zariski closure of $Y$ is at most $(D+1)^C$ for a constant depending only on the ambient data. This holds also for any connected component of $Y$. In the complex case the same bounds hold for the Zariski closures of the graphs of conjugation
$$
 \{(y,\overline y):y\in Y\}\ \subset G\times\overline G .
$$
The constants may be taken uniform in fixed finite-type algebraic families of vector extensions with relative embeddings over finitely many base pieces. One may use $D=\deg X$ for nonempty $X$.

In the real case we also bound polynomially the degrees of the smallest algebraic cosets containing the individual real analytic pieces of a cover described below. In the complex case this applies in the conjugate product and hence also after projection.

The qualitative description comes from [Algebraic closures of maximal compact intersections](CompactClosures.md). We give a quantitative proof using [the sharp topological bound](CompactBetti.md) and a real version of the quotient Gauss map argument of [Degree bounds for weakly optimal subvarieties](OptimalDegrees.md). A special issue is that a real logarithmic intersection can acquire extra complex branches. The proof uses a local real constant rank argument when specializing lines.

## 1. A polynomial number of real analytic pieces

Work first over the reals. Write $\pi:G\to A$ for the projection and $V$ for its vector kernel. Put $\mathfrak g=\operatorname{Lie}G(\mathbb R)$ and $U=\operatorname{Lie}K$. All polynomial bounds below have fixed ambient data. We may use either $D$ in the theorem by the separating forms argument of [A secant-cone bound, Section 4](DirectionCount.md).

Cover the real points of $X$ by polynomially many smooth locally closed real algebraic sets $S$, each a dense open in a geometrically irreducible closed $W\subseteq X$, such that
$$
 T_z S\ \longrightarrow\ \mathfrak g_{\mathbb C}/U_{\mathbb C}
 \tag{1}
$$
by translation and quotient has constant rank, including at complex points. The degrees of $W$ and the degree needed to describe $S$ by one further nonvanishing condition can be taken polynomial in $D$.

Here are details. Start with the geometric irreducible components, whose total degree is polynomial by Bézout in fixed dimension. If a component is not real-defined, replace it by the components of its intersection with its conjugate, retaining all its real points and decreasing dimension. On each real-defined irreducible $W$ use the argument of [Degree bounds, Section 4](OptimalDegrees.md). In a dense affine chart choose a transcendence basis of coordinates. For each extra coordinate take its hypersurface relation with these, of degree at most $\deg W$ by projection. Where the derivatives in the respective extra coordinates do not vanish, implicit differentiation gives a tangent frame on a smooth open. Use the nonvanishing of a generic rank minor in (1) to keep rank constant there. All conditions can be taken real, involving rational functions of degree $O(\deg W)$ on fixed charts for translation. The excluded set is a proper cut of polynomial degree. Repeat on its components. There are boundedly many depth levels by dimension, giving the required polynomial bounds.

Take the connected components $M$ of $S(\mathbb R)\cap(u+K)$. They are real analytic manifolds by (1) in local logarithmic coordinates. Their number is polynomially bounded. For clarity on the open condition, let $P$ be the real homogeneous form specifying it by nonvanishing. On projective space use the nonnegative function
$$
 f([z])=P(z)^2/(\textstyle\sum_i z_i^2)^{\deg P}.
$$
Choose $c>\max f$. For $\epsilon>0$ the part of $W(\mathbb R)\cap(u+K)$ with $f\ge\epsilon$ is the projection of the closed compact intersection given by the additional equation
$$
 f=\epsilon+c\,v_1^2
$$
in the product with the real circle group $v_1^2+v_2^2=1$. After clearing denominators the degrees are polynomial in $D$. Apply [Sharp Betti growth](CompactBetti.md) on this product. The number of components of the projection is bounded by the number upstairs. Any finite selection of points of $f>0$ in different components is retained for one small enough $\epsilon$, and they still lie in different components. This proves the count.

## 2. Algebraic excess and maximal enlargement

Fix one such $M$, take $x\in M$ and put
$$
 D_0=\overline M^{\rm Zar},\quad
 H_0=\langle D_0-x\rangle,\quad
 B=\pi H_0,\quad b=\dim B,\quad a=\dim_{\mathbb R}M ,
$$
where brackets mean closed algebraic subgroup generated. The following facts are from [Algebraic closures, Sections 2–3](CompactClosures.md), applied to the constant rank open $S\subset W$.

* $D_0$ is irreducible and real-defined. The group $H_0$ is the smallest connected lift $C(B)$ of $B$, since differences on the compact subgroup above $B$ lie in this lift.
* $D_0$ is a component of $W\cap(x+H_0)$ and
$$
 \delta=\dim H_0-\dim D_0=b-a .
$$
* For every real connected algebraic subgroup $J\supseteq H_0$ and every irreducible closed $Z$ with $D_0\subseteq Z\subseteq W\cap(x+J)$,
$$
 \dim J-\dim Z\ge\dim\pi J-a\ge\delta.
 \tag{2}
$$

Indeed the differential rank inequality gives $\dim D_0\ge a+\dim H_0-b$. Conversely the complex logarithmic germ of $S$ along $U_{\mathbb C}$ has dimension $a$ by constant rank. Inside $x+J$ the subspace of compact directions has complexified dimension $\dim\pi J$. Intersecting $Z$ locally with its formal exponential gives dimension at least $\dim Z-\dim J+\dim\pi J$, which proves (2) and equality for $D_0$.

For any irreducible closed $Z$ write $H_Z$ for the connected subgroup generated by $Z-Z$. Choose an irreducible $R$ of largest dimension satisfying
$$
 D_0\subseteq R\subseteq W,\quad
 R(\mathbb R)\text{ Zariski dense in }R,\quad
 \dim H_R-\dim R=\delta .
 \tag{3}
$$
One candidate is $D_0$ itself. Write $H=H_R$, $L=\operatorname{Lie}H(\mathbb R)$ and $d=\dim R$. The group $H$ is real-defined, and by (2) we have $\pi H=B$. Also $R$ is a component of $W\cap(x+H)$ by (2). Thus one may choose general real $y\in R$ smooth on $R$ and on no other component of this intersection.

## 3. A real obstruction at general points

For this $y$ and any real linear $F\supset L$ of dimension $\dim L+1$, we claim
$$
 \dim_{\mathbb R,y}\big(W(\mathbb R)\cap(y+\exp F)\big)\le d
 \tag{4}
$$
using only the exponential germ.

Otherwise take a connected real analytic piece of dimension at least $d+1$ in this germ accumulating at $y$, by local subanalytic stratification. Let $Z$ be its complex Zariski closure. It is irreducible, has dense real points and contains $y$. Put $J_0=H_Z$, $\mathfrak j_0=\operatorname{Lie}J_0(\mathbb R)$ and $J=H+J_0$. By the differential inequality applied to the complexification of the analytic piece at a smooth point, as in [Algebraic closures, Section 4](CompactClosures.md),
$$
 \dim Z\ge d+1+\dim J_0-\dim(F\cap\mathfrak j_0)
          \ge d+\dim J-\dim H .
$$
The last inequality uses $\dim F-\dim L=1$. Since $Z\subseteq y+J$, its intersection with $y+H$ at $y$ has dimension at least $d$. The unique component through $y$ of $W\cap(y+H)$ is $R$ of dimension $d$, so $R\subseteq Z$. Now $H_Z$ contains $H$ and equals $J$. Applying (2) gives $\dim J-\dim Z=\delta$, contradicting maximality in (3), since $\dim Z\ge d+1$. This proves (4).

## 4. Polynomial degree of the enlargement

Let $R\subseteq W'\subseteq W$ be an intermediate irreducible real-defined closed variety, $h=\dim W'$, and take $p:G\to Q=G/H$. Write $Z=\overline{p(W')}$ and $k=\dim Z$. On the smooth open of $W'$ where $p|_{W'}$ has rank $k$, consider the algebraic map
$$
 \gamma(w)=(T_w W'+L_{\mathbb C})/L_{\mathbb C},
 \tag{5}
$$
using translated tangent spaces.

Suppose this open meets $R$. Choose a general real $y\in R$ in it satisfying (4). Then
$$
 h-k=d,\qquad \operatorname{rank}_{\rm gen} d\gamma=k .
 \tag{6}
$$
Indeed the local complex fibre of $p$ at $y$ in $W'$ has dimension $h-k$ by constant rank. It contains $R$ and is contained in $W\cap(y+H)$, proving the first equality.

If the second equality failed, the Gauss map of $Z$ would have positive-dimensional generic fibres, since (5) is its pullback on a dense open. Recall from [Degree bounds, Section 2](OptimalDegrees.md) that the general such fibre has constant translated tangent space and its closure is an algebraic coset. In particular at general **real** smooth points of $Z$ there is a nonzero real tangent direction whose translated exponential line germ lies in $Z$. To justify the reality statement, take the smooth rank locus of the Gauss map over the smooth part of its image closure. At a real point there the kernel of its differential is the complexification of a real subspace. The proof by symmetry of the second fundamental form identifies this kernel with the common kernel of all elements of the tangent space of the image at the attained plane. Hence it is constant along the local fibre. Its coset closure contains the exponential germ of every real vector in the kernel.

Apply the real analytic constant rank theorem to $p|_{W'(\mathbb R)}$ near $y$, obtaining an embedded real analytic local image $P$ of dimension $k$, with a submersion onto it after shrinking. There exist real points $w_j$ tending to $y$ in this neighborhood mapping to the preceding general smooth locus of $Z$, since a real neighborhood of a smooth real point of $W'$ is Zariski dense. Near $p(w_j)$ the manifold $P$ is open in $Z(\mathbb R)$ by dimension. Choose unit real directions $\ell_j$ in $\operatorname{Lie}Q(\mathbb R)$ as above with translated exponential germs in $P$ through $p(w_j)$. Pass to a convergent subsequence with limit $\ell$ of norm one.

The translated exponential germ through $p(y)$ in direction $\ell$ lies in $P$. Indeed take analytic local equations defining $P$ near $p(y)$. All derivatives at zero of each equation on the curves
$$
 t\longmapsto p(w_j)+\exp(t\ell_j)
$$
vanish for sufficiently large $j$, and pass to the limit by continuity. Analyticity proves the assertion. The preimage of this real curve germ through $y$ in $W'(\mathbb R)$ has real dimension $h-k+1=d+1$. It lies in the germ for $F=(dp)^{-1}\mathbb R\ell$ in (4), a contradiction. This proves (6) even if the algebraic image $Z$ is singular at $p(y)$.

Now the degree induction of [Degree bounds, Sections 4–5](OptimalDegrees.md) applies with a minor real adjustment. On $W'$ of degree $E$ use a dense smooth open with tangent frame of rational degree $O(E)$ from the coordinate relations of Section 1. The rank condition for $p$ uses just the projection modulo $L_{\mathbb C}$, independently of the algebraic degree of $p$. Thus the chart for (5), its coordinates and its differential matrix have entries of rational degree $O(E)$.

If any required nonzero chart function or generic minor vanishes on $R$, pass to a component of its zero set containing $R$, of degree $O(E^2)$ by Bézout. If that component is not real-defined, intersect it with its conjugate and take a component through $R$, repeating until real-defined. This always decreases dimension on such a step and costs a polynomial factor in degree.

Otherwise the smooth rank-$k$ open meets $R$, so use (6) to choose a nonzero rank-$k$ minor also for $d\gamma$, again recursing if necessary. When the last minor does not vanish identically on $R$, take the corresponding $k$ coordinate functions of $\gamma$ on a dense chart and set them to their values at a general $y\in R$. They are constant on $R$. Indeed a local constant rank expression for $p$ depends on just $k$ image coordinates. The tangent image then depends only on those coordinates, which are fixed on the fibre. This proves local constancy of $\gamma$ along the fibre and constancy on $R$ by irreducibility. After clearing denominators the $k$ equations have degree $O(E)$, with independent differentials at $y$. Since $h-k=d$, the variety $R$ is a component of this cut.

This finishes the induction, starting at $W$ and stopping also whenever $W'=R$. There are boundedly many dimension decreases, so $\deg R$ is polynomial in $D$. Consequently $H$ and $B$ have polynomial degree as well. Indeed a bounded sum of copies of $R-y$ fills $H$ densely by stabilization of dimensions. Degrees of image closures under group sums of bounded length, translations and projection to $A$ are bounded by a constant times the source degrees in product embeddings. This follows by pulling back general hyperplanes in bounded-degree rational charts and cutting general fibres by complementary hyperplanes.

## 5. Degree of a lift over a projective base

For use with $H_0$ we establish an auxiliary bound over $\mathbb C$. For **any** connected subgroup $J$ of a vector extension $G$ of a projectively embedded abelian variety $A$, writing $B'=\pi J$, we have
$$
 \deg J\le C_0\deg B' .
 \tag{7}
$$
The constant is uniform in fixed finite-type families. This estimate uses projectivity of the base.

Use standard affine opens $U_i=\{z_i\ne0\}$ in the projective embedding of $A$. Trivialize the vector torsor $G$ on each $U_i$, possible by vanishing of first coherent cohomology on an affine. In families one can first work over affine base pieces where the vector bundle of the kernel is trivial and relative projective coordinates are fixed. Thus the transition functions are translations by regular vector-valued functions on the overlaps, represented in homogeneous coordinates with denominators $(z_i z_j)^s$ for a fixed $s$. This follows from the standard affine description of the principal projective open where $z_i z_j\ne0$. We may increase $s$ to a common bound.

Put $V_0=J\cap V$, a vector subspace. The map $J/V_0\to B'$ is an isomorphism in characteristic zero. In the quotient torsor by $V_0$ the subgroup thus gives a section represented on $B'\cap U_i$ by a regular map
$$
 f_i:B'\cap U_i\longrightarrow V/V_0 .
$$
Take $i$ with $B'\cap U_i$ dense. Each coordinate of $z_i^s f_i$ extends to a global section of $\mathcal O_{B'}(s)$. Indeed on $U_j$ the difference from $z_i^s f_j$ is a projected transition function multiplied by $z_i^s$, regular there as a section. This gives compatible extensions on the cover.

The graph of $f_i$, with target compactified by projective space and product embedded by Segre, has closure of degree at most
$$
 (s+1)^{\dim B'}\deg B' .
$$
Indeed its Segre coordinates on this open are given by sections of $\mathcal O_{B'}(s+1)$ using the vector of sections $(z_i^s,z_i^s f_i)$. General hyperplanes cutting the graph closure to dimension zero give transverse intersections inside the open graph. Pull back to $B'$ and perturb to general sections of the full line bundle if necessary. These transverse points persist, while the perturbed total count is the top self-intersection displayed above. This avoids any assumption about the base locus of the graph sections.

Finally over $U_i$ one obtains $J$ by taking this graph times the affine space $V_0$, choosing a linear splitting and applying the fixed torsor trivialization. The additional affine factor has bounded dimension, and the maps used belong to fixed algebraic families, including the choices of linear coordinates and splitting. The degree bound for images proves (7).

## 6. Conclusion

Apply (7) to $H_0$ over $B$ from Section 2. Since $\deg B$ is polynomially bounded, so is the degree of $x+H_0$. The variety $D_0$ is a component of $W\cap(x+H_0)$, proving the polynomial degree bound by Bézout. We have polynomially many $M$ by Section 1, so the degree of the entire Zariski closure is polynomial in $D$. A connected component of $Y$ is a union of some of these connected pieces, giving the same estimate.

In the complex case take restriction of scalars. The real group has complexification $G\times\overline G$ with conjugation exchanging factors and real points the conjugation graph. Equations on either factor yield equations of comparable degree for the product in a Segre embedding by multiplying by all monomials of complementary bidegree in the other factor. Use real and imaginary parts. Thus the real result bounds the closures on the conjugation graph. Projection to the first factor preserves polynomial degree bounds on image closures by the hyperplane argument of Section 4. The smallest containing coset projects to the smallest containing coset since the subgroup generated by differences projects onto the corresponding generated subgroup. The argument works with families by pairing the original parameter with its conjugate. $\square$

### Scope

Compare the compact intersection problem of [Jones and Schmidt](https://arxiv.org/abs/1801.04236) and the subgroup geometry of [the universal mixed question in the anonymous project *gln*](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ZilberPink/UniversalFamily/Statement.lean). These are geometric degree bounds with no arithmetic assumptions or height conclusion. The argument is informal.
