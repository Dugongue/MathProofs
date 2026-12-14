# Every closed manifold as a component of Yang–Mills minima for a simply connected compact group

*Research argument pending independent verification. The geometric input is the stable bundle construction of [1–3].*

## 1. Statement

**Theorem.** For every connected closed smooth manifold $M$ and every $B>0$ there are a closed oriented Einstein four-manifold $X$ with $\operatorname{Ric}=-g$ and $\pi_1(X)=\mathbb Z/2$, an even integer $r\ge4$ and a principal $\mathrm{SO}(2r)$-bundle on $X$ with the following properties.

1. The moduli of anti-self-dual connections modulo the **full** gauge group has a compact connected component diffeomorphic to $M$.
2. Every connection there has stabilizer exactly the center $\{\pm I\}$. The anti-self-dual deformation operator has real index less than $-B$.
3. In gauge slices this component is a Morse–Bott manifold of absolute Yang–Mills minima. In particular it is also a connected component of Yang–Mills critical points modulo gauge.

**Simply connected version.** One can simultaneously realize the same $M$ with structure group $\mathrm{Spin}(2r)$, again with full stabilizer equal to its center, with the same index and with the same Morse–Bott property. This concerns a spin lift of the gauge bundle. There is no spin assumption on the tangent bundle of $X$.

The orthogonal structure group is connected with simple Lie algebra. The construction permits nonorientable $M$. Both the rank and the four-manifold may depend on $M$. The metric is special. The linearized anti-self-duality equation has a large cokernel, and the connections have a holonomy reduction. The stabilizer assertion concerns the full group on $X$.

In [1] the structure group included a separate component acting by complex conjugation. Here conjugation is implemented inside an even-dimensional special orthogonal group. Two issues arise. The unitary bundle upstairs must have slope exactly zero, and the orthogonal equation allows new infinitesimal deformations. Two auxiliary surfaces, with line bundle twists of opposite signs, solve both issues.

## 2. The real family and parity of the rank

By Nash–Tognoli and resolution as in [1], choose a smooth projective real variety $W$ with $W(\mathbb R)$ diffeomorphic to $M$. Use the real construction of [1, §§2–3] and [2–3] to get the following data.

* A simply connected smooth projective complex surface $S$ with free antiholomorphic conjugation, very ample real hyperplane class $h$, and canonical class $e h$ with $e$ a positive integer.
* A real family $E_w$ of slope-stable bundles on $S$, parametrized by $W_{\mathbb C}$. It identifies $W_{\mathbb C}$ with an open and closed part of the stable moduli scheme. In particular distinct points give nonisomorphic bundles and the Kodaira–Spencer maps identify the complex tangent spaces with $H^1(S,\operatorname{End} E_w)$. We have $c_1(E_w)=k h$ and $H^1(S,\mathcal O_S)=0$.

We explain the extra choice of **even rank**. The construction starts on a smooth hypersurface $H\subset\mathbf P^N$ from the ideals of the ruling lines corresponding to the points $w$. Its degree $d$ may be taken arbitrarily large, divisible by $2^u$ with $2^u>N$. The polynomial
$$
P_H(t)=\binom{t+N}{N}-\binom{t+N-d}{N}
$$
takes even values on all integers, by comparing coefficients of $z^N$ using $(1+z)^d\equiv 1\bmod (2,z^{N+1})$ in formal power series. The ideal of a line has polynomial $P_H(t)-(t+1)$. Each complete evaluation step replaces a polynomial $P$ by
$$
P(l)P_H(t)-P(t+l).
$$
Thus its parity as a function of integer $t$ continues to alternate. At the last step the new rank is $P(l)$ minus the old rank. Taking $l$ sufficiently large in one parity class makes this rank even and at least four, while satisfying all earlier bounds. Restricting to $S$ leaves the rank unchanged. Denote it by $r$. No congruence on $k$ will be needed.

## 3. Balancing the slope and eliminating orthogonal deformations

Take two smooth real hypersurfaces $Y_1,Y_2$ of degree $re+4$ in $\mathbf P^3$, with hyperplane classes $h_1,h_2$. Put
$$
T=S\times Y_1\times Y_2,\qquad
A=K_T=e h+re h_1+re h_2.
$$
We suppress pullbacks and use additive notation for line bundles. Write
$$
F_w=E_w\boxtimes\mathcal O_{Y_1}(a)\boxtimes\mathcal O_{Y_2}(b),
\qquad a>0>b,\qquad a+b=-k.
$$
Such integers always exist. For the product polarization,
$$
\frac{c_1(F_w)A^5}{A^6}
=\frac13\left(\frac{k}{e}+\frac{ra}{re}+\frac{rb}{re}\right)=0.
$$
Indeed each surface factor supplies two of the six factors in the top intersection. Each $F_w$ is slope-stable. For example take a product Kähler form in class $A$ and tensor the pulled-back Hermite–Einstein connections of the three factors. Contraction with the product form is scalar, and a parallel subbundle would restrict on a slice of the first factor to a parallel subbundle of the irreducible connection of $E_w$. Apply the Hermite–Einstein correspondence [4].

Künneth and $H^1(Y_i,\mathcal O)=0$ identify $H^j(T,F_w^\vee\otimes F_{w'})$ with $H^j(S,E_w^\vee\otimes E_{w'})$ for $j=0,1$. Also
$$
H^j(T,\Lambda^2 F_w)=H^j(T,\Lambda^2 F_w^\vee)=0\qquad(j=0,1).
\tag{1}
$$
Indeed one factor of each exterior square is a negative line bundle on a surface, which has zero $H^0$ and $H^1$ by ampleness, duality and Kodaira vanishing. Opposite signs of the twists place the negative factor on different surfaces in the two calculations.

Cut $T$ down to a smooth projective surface $\Sigma$ by four successively sufficiently high real multiples of $A$, using smooth intermediate divisors. Real equations are available by Bertini and Zariski density. The induced antiholomorphic involution $\tau$ is free since it is free on the first factor. By Lefschetz, $\Sigma$ is simply connected, and restriction of $H^2(T,\mathbb Q)$ is injective. Adjunction makes $K_\Sigma$ a positive multiple of $A|_\Sigma$.

Write $V_w=F_w|_\Sigma$. The restrictions remain slope-stable by the effective restriction theorem [5, Theorem 5.2], as in [2, §2], and have slope zero. Their first Chern classes are equal and nonzero over $\mathbb Q$, since $a\ne0$ and restriction in degree two is injective. At each cut of degree $d'$ in a variety of dimension at least three, impose also
$$
H^i(G(-d'A))=0,\qquad i=0,1,2,
$$
for the current restrictions of all the bundles $G=F_w^\vee\otimes F_{w'}$, $\Lambda^2 F_w$ and $\Lambda^2 F_w^\vee$. These hold uniformly by boundedness, duality and Serre vanishing. Consequently all degree-zero and degree-one comparisons above, including (1), hold on $\Sigma$. In particular the restricted family is injective on isomorphism classes, and
$$
T_w W_{\mathbb C}\longrightarrow H^1(\Sigma,\operatorname{End} V_w)
\tag{2}
$$
is an isomorphism, since the Kodaira–Spencer maps are natural for pullback, fixed twists and restriction. No $V_w$ is isomorphic to any $V_{w'}^\vee$ because of the first Chern class.


## 4. Special orthogonal connections on the quotient

Equip $\Sigma$ with its normalized negative Kähler–Einstein metric by Aubin and Yau [6]. It is invariant under $\tau$ by uniqueness. Conjugation preserves orientation in complex dimension two. Thus $X=\Sigma/\langle\tau\rangle$ is an oriented Einstein four-manifold with the asserted fundamental group.

For $w\in W(\mathbb R)$ the real structure of $V_w$ acts conjugate-linearly over $\tau$ and squares to the identity. The Hermite–Einstein metric exists since the Kähler class is a positive multiple of the polarization. Its connection is anti-self-dual: the curvature is of type $(1,1)$ and contraction vanishes by slope zero, hence it is primitive. Conjugating and pulling back preserves these conditions. Uniqueness up to a positive scalar and the involution identity make the metric invariant. Since $r$ is even the conjugate-linear isometry preserves the real orientation of each fibre. Thus the underlying oriented Euclidean bundle and connection descend to $X$, giving a special orthogonal connection.

The real family gives a smooth family of such connections locally in $w$. For clarity, normalize the Hermite–Einstein metric at a fixed volume. The linearization of the metric equation at the solution on Hermitian endomorphisms is a constant multiple of the connection Laplacian, whose kernel consists of constant scalars by stability. One removes the constant scalar direction by a normalization and projects off the scalar mean in the range. The omitted equation holds by the degree identity. The implicit function theorem in Sobolev spaces and elliptic regularity give the smooth dependence, as in [1, §3]. The descended oriented bundles have one smooth isomorphism type by transport along paths in $M$. With $P$ the oriented frame bundle of one of them this defines a map
$$
j:M\longrightarrow \mathcal M_{\rm ASD}(X,P).
$$

A gauge isomorphism downstairs gives a parallel real isometry upstairs. The complexification upstairs is $V_w\oplus V_w^\vee$ with the induced connections, using the Hermitian metric to identify the conjugate representation with the dual. A parallel map is holomorphic on these summands. The two types have no cross homomorphisms by stability, equality of slope and unequal first Chern classes. Hence an isometry requires an isomorphism between the first summands, so the original parameters coincide. This proves injectivity even under full gauge.

On the cover the parallel orthogonal automorphisms are exactly the unit complex scalars, by simplicity, the same splitting and the real form of the complexification. To descend they must commute with the conjugate-linear involution. This leaves precisely $\pm I$. We therefore take gauge slices on **the quotient four-manifold**, where the whole stabilizer acts trivially.

## 5. Every tangent direction is accounted for

Let $\mathcal A$ denote a connection in this family and put
$$
D_{\mathcal A}=d_{\mathcal A}^*\oplus d_{\mathcal A}^+.
$$
Pull back an element of the real kernel to the cover. For any anti-self-dual orthogonal connection on a Kähler surface the map
$$
u\longmapsto [u^{0,1}]\in H^1(\Sigma,(\operatorname{ad}P)_{\mathbb C})
$$
on this kernel is injective, with the bundles understood to be pulled back. Indeed $d_{\mathcal A}^+u=0$ gives $\bar\partial_{\mathcal A}u^{0,1}=0$ and $\Lambda d_{\mathcal A}u=0$. Together with the gauge condition the Kähler identities give $\bar\partial_{\mathcal A}^*u^{0,1}=0$. Reality recovers $u$ from its $(0,1)$ part.

For our connection the holomorphic coefficient bundle splits by the parallel unitary structure. We have
$$
\Lambda^2(V_w\oplus V_w^\vee)
=\Lambda^2 V_w\ \oplus\ \operatorname{End}V_w\ \oplus\ \Lambda^2 V_w^\vee .
$$
Both exterior terms have vanishing $H^1$ by (1) and restriction. More intrinsically the real orthogonal Lie algebra splits into the skew-Hermitian endomorphisms and their orthogonal complement, preserved by descent. The complement complexifies to the two exterior terms, so its kernel is zero. On the unitary summand the kernel map into $H^1(\operatorname{End} V_w)$ is equivariant for the real structure. In a unitary frame the involution on skew-Hermitian matrices is complex conjugation, and the antiholomorphic base involution exchanges the form types. Together, on the $(0,1)$ representatives this is precisely conjugate pullback by the real structure of $V_w$. Thus the kernel downstairs injects into the real fixed subspace of (2), of dimension $\dim_{\mathbb R} M$.

The derivative of $j$ in a slice realizes all these dimensions. Use local equivariant unitary identifications of the family on the cover, obtained for example by an invariant unitary connection in the parameter directions. The derivative lies in the unitary summand and its $(0,1)$ class is the Kodaira–Spencer map on the real tangent space. Passing to the Coulomb slice changes the representative by an infinitesimal gauge action, whose $(0,1)$ class is zero. By (2) this derivative is injective. It follows that it is an isomorphism onto $\ker D_{\mathcal A}$.

Use the Coulomb slice theorem [7]. In a Sobolev completion of sufficiently high order, project the anti-self-duality equation onto the closed image of its linearization in the slice. The implicit function theorem gives a smooth graph over a neighbourhood of zero in $\ker D_{\mathcal A}$ containing all nearby solutions. The family projects diffeomorphically onto a neighbourhood in this kernel by the preceding derivative comparison. Hence the graph itself consists of solutions locally. This proves that $j$ is a local diffeomorphism onto an open locus, with no regularity assumption on the cokernel. It has closed image by compactness and the Hausdorff property of the gauge quotient. The image is therefore a compact connected component diffeomorphic to $M$.

## 6. Energy and index

The four-dimensional energy identity on the fixed bundle writes the Yang–Mills functional as a topological constant plus a positive multiple of $\|F_{\mathcal A}^+\|_{L^2}^2$. On the Coulomb slice at a solution its Hessian is a positive multiple of the quadratic form $\|d_{\mathcal A}^+u\|_{L^2}^2$. Its nullspace is exactly the tangent space just computed. On the orthogonal complement the associated operator is invertible between Sobolev spaces two orders apart, by ellipticity of $D_{\mathcal A}^* D_{\mathcal A}$ and the orthogonal splitting into gauge and slice directions at a solution. Equivalently one adds the gauge-fixing term $d_{\mathcal A}d_{\mathcal A}^*$, zero on the slice. Projection of the slice gradient to this normal complement now gives a unique local graph by the implicit function theorem. The manifold of minima already fills it. Thus there are no additional nearby critical points and the claimed Morse–Bott property holds.

Finally, on the double cover the real index is
$$
-2\langle p_1(\operatorname{ad}P),[\Sigma]\rangle
-\dim\mathrm{SO}(2r)\big(1-b_1(\Sigma)+b^+(\Sigma)\big)
$$
for the pulled-back bundle [7–8]. The index downstairs is half of this by the local index formula. With the first three cuts fixed and last cutting degree $d'$ tending to infinity, the first Pontryagin number is linear in $d'$ since the orthogonal bundle upstairs is restricted from the fixed threefold. The Betti-number factor is $2\chi(\mathcal O_\Sigma)$ by Kähler Hodge theory. On the last threefold $Z$ the divisor exact sequence gives
$$
\chi(\mathcal O_\Sigma)=\chi(\mathcal O_Z)-\chi(\mathcal O_Z(-d'A))
=\frac{A^3|_Z}{6}(d')^3+O((d')^2).
$$
This proves the required index bound.

## 7. A simultaneous lift to a simply connected compact group

We strengthen the congruences in §2. Choose $d$ divisible by $2^{u+1}$ with $2^u>N$. Then $P_H(t)$ is zero modulo four on all integers. Indeed the coefficient of $z^i$ in $(1+z)^{2^{u+1}}$ for $1\le i\le N$ is divisible by four, by writing it as $2^{u+1}\binom{2^{u+1}-1}{i-1}/i$. Thus each kernel polynomial modulo four is the negative of a translate of the preceding one. Start with the line ideal of rank one, first Chern coefficient zero and polynomial $-(t+1)$ modulo four. Take every twist before the last divisible by four. Up to that last step the first Chern coefficient stays divisible by four, by the recursion $k'=-k-lr_{\rm old}$. The rank and polynomial alternate modulo four between
$$
(1,-(t+1))\qquad\text{and}\qquad(2,t+1).
$$
In the first case take the last twist congruent to two modulo four and in the second case congruent to one. Then $r$ is divisible by four and $k$ is even. Every twist may still be taken arbitrarily large.

We also need a square root of the **family determinant**, compatible with the real structure. Take the real embedding line bundle $L$ on $W$ to be a square of a very ample real line bundle. Require that $S$ miss the union of ruling lines, by taking the initial ambient dimension sufficiently large as in [9]. The class calculation of [9, §3] holds over $\mathbb R$. Indeed the universal ideal has class the difference of the trivial sheaf and the structure sheaf of the universal ruling. The latter is $W\times\mathbf P^1$ with hyperplane restriction $L^j\boxtimes\mathcal O(1)$ for a fixed $j$. Pushing its twists to $W$ gives integral multiples of powers of $L$, as does pushing twists of the trivial family. The evaluation recursion therefore keeps the family class in the span of exterior products of hyperplane powers with powers of $L$ and the corresponding classes supported on the universal ruling. Restriction to $S\times W$ kills the latter. This calculation uses the Grothendieck group of perfect complexes on smooth varieties over the reals. Taking determinants gives, over $\mathbb R$,
$$
\det E\simeq \mathcal O_S(k)\boxtimes L^{j'}
$$
where the exponent on $L$ here denotes some integer, independent of the ruling exponent. In particular the determinant is a square. The extra twists in §3 contribute $ra$ and $rb$ to the new determinant exponents. They too are even. Restricting to $\Sigma\times M$ gives a line bundle $D$ with a conjugate-linear involution over $\tau\times 1$ and an equivariant isomorphism $D^2\simeq\det V$. Give $D$ the metric induced by this isomorphism.

Here are details of descent for the lift. Over the unitary subgroup the spin double cover is
$$
\widetilde{\mathrm U}(r)=\{(A,z): A\in\mathrm U(r),\ z\in\mathrm U(1),\ z^2=\det A\}.
$$
Indeed a generator loop rotating one complex coordinate through $2\pi$ lifts to a path ending at $-1$ in the spin group, proving this is the connected double cover [10]. Conjugation of $\mathbb C^r$ has a lift given by the Clifford product of the $r$ imaginary unit basis vectors. Its square is $(-1)^{r(r+1)/2}=1$ since $4\mid r$. Its conjugation action on the connected double cover is $(A,z)\mapsto(\overline A,\overline z)$ by uniqueness of lifting at the identity.

Take the bundle of unitary frames together with unit vectors of $D$ squaring to their determinant frames. The two real structures act together as an involution over the free deck involution, intertwining the structure group by the indicated conjugation. Over $X\times M$ this gives a principal bundle for $\widetilde{\mathrm U}(r)\rtimes\mathbb Z/2$. Extending by the homomorphism just constructed gives a $\mathrm{Spin}(2r)$ lift of the entire oriented family. This avoids any ambiguity of choosing lifts around loops of $M$.

The connections lift uniquely on that family, the adjoint deformation operators are identical, and the full spin stabilizer is the center. Indeed it projects into $\{\pm I\}$ and the entire inverse image of this subgroup is central, by connectedness and discreteness of the covering kernel. All central constants act. The map of our family to spin gauge classes remains injective by projection to orthogonal classes. Its derivative identifies the same kernel, so the slice and energy arguments apply unchanged. This proves the simply connected group assertion.

## References

1. *Every closed manifold as a compact instanton component on an Einstein four-manifold*, companion argument.
2. *Arbitrary projective schemes in stable bundle moduli on simply connected surfaces with ample cotangent bundle*, companion argument.
3. *Every projective scheme as a union of components of a moduli space of slope-stable vector bundles*, companion argument.
4. M. Lübke and A. Teleman, *The Kobayashi–Hitchin correspondence*, World Scientific, 1995.
5. A. Langer, [Semistable sheaves in positive characteristic](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p04.pdf), Annals of Mathematics **159** (2004), 251–276.
6. T. Aubin, *Équations du type Monge–Ampère sur les variétés kählériennes compactes*, Bulletin des Sciences Mathématiques **102** (1978), 63–95. S.-T. Yau, *On the Ricci curvature of a compact Kähler manifold and the complex Monge–Ampère equation I*, Communications on Pure and Applied Mathematics **31** (1978), 339–411.
7. S. K. Donaldson and P. B. Kronheimer, *The Geometry of Four-Manifolds*, Oxford University Press, 1990, Chapter 4.
8. M. F. Atiyah and I. M. Singer, *The index of elliptic operators III*, Annals of Mathematics **87** (1968), 546–604.
9. *Arbitrary compact projective components of gauge moduli in arbitrarily negative expected dimension*, companion argument.
10. H. B. Lawson, Jr. and M.-L. Michelsohn, *Spin Geometry*, Princeton University Press, 1989, Chapter I.
