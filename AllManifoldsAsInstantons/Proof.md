# Every closed manifold as a compact instanton component on an Einstein four-manifold

*Research argument using the companion construction [1]. Independent verification is pending.*

## 1. The result

**Theorem.** Let $M$ be any connected closed smooth manifold, of any dimension and with no orientability hypothesis. For every $B>0$ there exist

* a closed oriented Einstein four-manifold $X$ of negative Ricci curvature with fundamental group $\mathbb Z/2$,
* a compact Lie group $G=\mathrm{PU}(r)\rtimes\mathbb Z/2$ for some $r\ge3$, with the nonidentity component acting by complex conjugation, and
* a principal $G$-bundle $P\to X$

such that the space of anti-self-dual connections modulo the **full gauge group** has a compact connected component diffeomorphic to $M$. Every connection there has trivial stabilizer. The real virtual dimension is less than $-B$. The universal cover of $X$ is a simply connected Kähler–Einstein complete intersection surface with ample cotangent bundle.

The structure group has two components and simple Lie algebra. The metric is special. Smoothness here means that the usual local gauge slices of the solution space are smooth manifolds near the component. Surjectivity of the linearized equation is neither assumed nor obtained. In fact its cokernel is necessarily large.

## 2. A free real structure on the surface

By Nash–Tognoli and resolution [2] choose a smooth projective real variety $W$ whose real locus is diffeomorphic to $M$. One may first take a projective model nonsingular along its real locus and resolve away from that locus. Write $W_{\mathbb C}$ for the complexification. We can restrict to the connected component containing the real locus if necessary, since this component is invariant under conjugation.

Apply [1] to $W_{\mathbb C}$ using a very ample bundle defined over $\mathbb R$. We spell out the choices relevant to the real structure. The embedding of $W_{\mathbb C}\times\mathbf P^1$, the ideal generators, and the auxiliary linear embedding in the ruling construction can be taken over $\mathbb R$. The tuple of multipliers defining the initial hypersurface ranges over a nonempty Zariski open of an affine parameter space, so it can be taken real. The universal ideal and all the operations of taking section bundles, evaluation kernels and restrictions are defined over $\mathbb R$ for real equations.

Take the degrees of the additional cuts sufficiently large, with at least one even degree. For this cut impose also that the real homogeneous polynomial be strictly positive on the real unit sphere. This is a nonempty Euclidean open condition, witnessed by a sum of pure even powers. It is compatible with the required general choices. The open conditions of [1] on tuples of equations hold on Zariski dense opens, and the very general last cut ensuring Picard rank one can also be taken real. Indeed a proper complex algebraic subset of a real coefficient chart has empty interior in the real coordinates, and countably many such exceptions can be avoided in a nonempty real open by Baire's theorem. For the last choice one first takes the previous equations general so the remaining open is nonempty, as in [1].

We obtain a simply connected surface $S$ with $\operatorname{Pic}(S)=\mathbb Z[\mathcal O_S(1)]$ and a fixed-point-free antiholomorphic involution $\tau$. It preserves orientation in complex dimension two. The negative Kähler–Einstein metric with Ricci tensor equal to minus the metric exists since $K_S$ is ample [3]. It is invariant under $\tau$ by uniqueness, since the pullback metric is again Kähler–Einstein for the original complex structure with the same normalization. Thus $X=S/\langle\tau\rangle$ is a smooth oriented negative Einstein four-manifold with the stated fundamental group.

The construction supplies a real universal bundle $\mathcal E$ on $S\times W_{\mathbb C}$ in the sense that conjugating both factors lifts to a conjugate-linear involution on the bundle. Its fibres form an open and closed copy of $W_{\mathbb C}$ in stable bundle moduli. We impose an extra numerical condition, writing $h=c_1(\mathcal O_S(1))$ and $c_1(E_w)=k h$ for the fibres. Namely we require
$$
0<2|k|<r.
\tag{1}
$$
In the last complete evaluation on the initial hypersurface, if the preceding sheaf has rank $a$ and first Chern coefficient $b$, twisting it by $l$ gives a kernel with coefficient $-(b+al)$ and rank $P(l)-a$, where $P$ has degree equal to the hypersurface dimension and positive leading coefficient. Thus (1) holds for all large $l$ and persists under restriction. The final cutting degree can still be made arbitrarily high for the index estimate of [1]. The class $h$ is primitive in integral cohomology, since the exponential sequence with $H^1(S,\mathcal O_S)=0$ identifies the Picard group with the kernel of the map to the complex vector space $H^2(S,\mathcal O_S)$.

## 3. The component on the cover

Choose $w_0\in W(\mathbb R)$ and let $\widetilde P$ denote the projective unitary frame bundle of $E_{w_0}$. Choose a Hermitian metric invariant under its real structure by averaging. The latter induces
$$
\rho:\widetilde P\longrightarrow\widetilde P,\qquad
\rho^2=1,\qquad \rho(pg)=\rho(p)\overline g
$$
covering $\tau$. Pullback by $\rho$ with conjugation on the Lie algebra defines an involution of the space of connections and hence of the anti-self-dual moduli upstairs.

By Kobayashi–Hitchin [1, 4], $W_{\mathbb C}(\mathbb C)$ gives a compact open and closed component of irreducible anti-self-dual $\mathrm{PU}(r)$ connections on $\widetilde P$. Here one can pass freely between the fixed-determinant description and this description. A projective connection has a unique lift to the chosen unitary bundle with a specified determinant connection, which we take Hermite–Einstein. Each projective gauge transformation lifts to determinant-one gauge, since the bundle of determinant-one unitary automorphisms covers the bundle of projective automorphisms with finite central kernel and $S$ is simply connected. The lifts differ only by central constants. In particular the projective stabilizers are trivial by stability. The correspondence is equivariant for $\rho$ upstairs and complex conjugation on $W_{\mathbb C}$. Indeed $\tau^*\overline{E_w}\simeq E_{\overline w}$ by the real universal family, and conjugating and pulling back a Hermite–Einstein connection preserves the equation. In this description the determinant can be equipped with its invariant Hermite–Einstein metric, using uniqueness up to positive scalar and the real structure at $w_0$.

For precision we verify smoothness in gauge slices, including the case of nonzero obstruction spaces. The smooth universal holomorphic family yields locally smooth maps to anti-self-dual slices. In local differentiable identifications first fix the determinant metric, using the common holomorphic determinant up to a parameter line. The trace-free Hermite–Einstein equation for the remaining metric has linearization in the metric variable a nonzero constant times the connection Laplacian on trace-free Hermitian endomorphisms, by the Kähler identities. This operator is invertible by stability and self-adjoint ellipticity. The implicit function theorem in Sobolev spaces and elliptic regularity give smooth dependence. Passing to the local Coulomb slice is smooth since the stabilizer is trivial [5].

At a solution $A$ let
$$
D_A=d_A^*\oplus d_A^+:
 \Omega^1(\operatorname{ad}\widetilde P)\to
 \Omega^0(\operatorname{ad}\widetilde P)\oplus
 \Omega^+(\operatorname{ad}\widetilde P).
$$
The real-linear map $a\mapsto [a^{0,1}]$ from $\ker D_A$ to $H^1(S,\operatorname{End}_0 E_w)$ is injective. Indeed $d_A^+a=0$ gives $\bar\partial_A a^{0,1}=0$ and $\Lambda d_Aa=0$, which together with $d_A^*a=0$ give $\bar\partial_A^*a^{0,1}=0$ by the Kähler identities. The real form $a$ is determined by its $(0,1)$ part. Composing the derivative of our family in the slice with this map gives its Kodaira–Spencer map. That map is an isomorphism of underlying real tangent spaces since we have the full smooth scheme component and $H^1(S,\mathcal O_S)=0$.

It follows that the derivative identifies the family tangent space with $\ker D_A$. In the usual finite-dimensional reduction [5], solve the projected equation in the orthogonal complement of this kernel by the implicit function theorem. The solutions near $A$ are a subset of the resulting graph over $\ker D_A$. The given family projects onto a neighbourhood in the kernel by the inverse function theorem, so the whole graph there solves the equation. Thus the component is smoothly identified with $W_{\mathbb C}(\mathbb C)$, and its fixed part with $W(\mathbb R)$.

## 4. Descent and the full gauge group

Give the total space of $\widetilde P$ the structure of a principal $G$-bundle $P\to X$ by letting the disconnected generator act on the right by $\rho$. The quotient by the identity component is the specified double cover $S\to X$. Connections downstairs are exactly invariant connections upstairs, and anti-self-duality agrees under this local isometry.

Every gauge transformation downstairs induces either the identity or the deck involution on $S$. The second possibility cannot occur. Composing such a transformation with $\rho$ would give an automorphism of $\widetilde P$ over the identity of $S$ intertwining the right action with complex conjugation. This would identify the projective frame bundle of $E_{w_0}$ with that of $\overline{E_{w_0}}$ as smooth projective bundles over $S$. Two unitary lifts of isomorphic projective bundles differ by tensoring with a smooth line bundle, as seen by lifting the isomorphism on a trivializing cover and taking scalar differences on overlaps. Consequently $2kh$ would be divisible by $r$ in integral cohomology, contradicting primitivity and (1). Thus the full gauge group downstairs is precisely the subgroup of upstairs gauge transformations commuting with $\rho$.

In particular restriction to the cover is well defined on moduli. Let $C$ be the inverse image of the indicated upstairs component. This inverse image is open and closed in the full anti-self-dual moduli. Indeed the upstairs component has trivial stabilizers, so it is open by the slice description, and it is compact in the Hausdorff gauge quotient. The image of $C$ lies in the fixed part $W(\mathbb R)$. The map there is injective because a gauge transformation between two invariant representatives is unique by triviality of the stabilizer, hence invariant. This also proves triviality of each stabilizer downstairs.

For surjectivity use the real family on $S\times W(\mathbb R)$. Its projective unitary frames, with an invariant background metric, give a smooth family of principal $G$-bundles on $X$ by the construction above. Each is isomorphic to $P$ by transport along a path in the connected manifold $W(\mathbb R)$. Each fibre admits an invariant projective Hermite–Einstein connection by uniqueness of the Hermite–Einstein metric up to scalar. The real involution preserves this metric after normalization, and passage to the chosen background metric by the positive square root is equivariant. Thus each real point gives a solution downstairs.

Finally the local Coulomb slice at an invariant representative is preserved by the involution. Its fixed subspace is the Coulomb slice downstairs, since the equation and the gauge condition pull back. Each nearby fixed class in the upstairs slice has an invariant representative by local slice uniqueness at a connection with trivial stabilizer. The graph description in §3 is equivariant by taking invariant inner products, so these local identifications are diffeomorphisms with the smooth fixed loci. We conclude $C\simeq W(\mathbb R)\simeq M$ smoothly. Connectedness gives a single component.

## 5. Virtual dimension

The index of $d_A^*\oplus d_A^+$ upstairs is twice the real index downstairs, by the elliptic index formula under a two-sheeted cover [6]. Upstairs the standard anti-self-dual index formula gives
$$
 -2\langle p_1(\operatorname{ad}\widetilde P),[S]\rangle
 -(r^2-1)(1-b_1(S)+b^+(S))
 =-2\chi(S,\operatorname{End}_0 E_w).
$$
Here $p_1(\operatorname{ad}\widetilde P)=(r-1)c_1(E_w)^2-2r c_2(E_w)$ and $1-b_1+b^+=2\chi(\mathcal O_S)$ by the Kähler Hodge decomposition. The right side can be made less than $-2B$ by the last cutting degree as in [1, §4]. Thus the quotient has the claimed negative virtual dimension. No regularity for a generic metric or assertion about nonzero enumerative invariants follows.

## References

1. *Arbitrary compact projective components of gauge moduli in arbitrarily negative expected dimension*, companion manuscript.
2. F. Mangolte, [Real algebraic varieties](https://www.i2m.univ-amu.fr/perso/frederic.mangolte/VAR-ENGLISH-2019-12-11.pdf), Introduction, Nash and Tognoli theorems and resolution.
3. T. Aubin, *Équations du type Monge–Ampère sur les variétés kählériennes compactes*, Bulletin des Sciences Mathématiques **102** (1978), 63–95. S.-T. Yau, *On the Ricci curvature of a compact Kähler manifold and the complex Monge–Ampère equation I*, Communications on Pure and Applied Mathematics **31** (1978), 339–411.
4. M. Lübke and A. Teleman, *The Kobayashi–Hitchin correspondence*, World Scientific, 1995, Chapter 4.
5. S. K. Donaldson and P. B. Kronheimer, [The Geometry of Four-Manifolds](https://academic.oup.com/book/52942/chapter-abstract/421959009), Oxford University Press, 1990, Chapter 4.
6. M. F. Atiyah and I. M. Singer, *The index of elliptic operators III*, Annals of Mathematics **87** (1968), 546–604.
