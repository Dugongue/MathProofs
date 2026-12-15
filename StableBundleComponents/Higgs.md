# Arbitrary projective factors in Higgs moduli and the Hitchin fibration

*Written proofs conditional on the bundle constructions specified below. Independent verification is pending.*

Let $W$ be a nonempty complex projective scheme, possibly nonreduced. For a smooth polarized projective variety $X$, write $M_X^{\mathrm{Higgs}}(P)$ for Simpson's moduli scheme of Gieseker-semistable torsion-free Higgs sheaves with Hilbert polynomial $P$. Thus the field takes values in $\Omega_X^1$, its wedge square vanishes and stability tests invariant subsheaves. We allow arbitrary Chern classes. All statements concern classical schemes and stacks.

**Theorem A.** There is a smooth simply connected complete intersection surface $S$ with ample cotangent bundle and $\operatorname{Pic}(S)=\mathbb Z[\mathcal O_S(1)]$ such that $W$ occurs as an open and closed subscheme of $M_S^{\mathrm{Higgs}}(Q)$. Its objects are slope-stable vector bundles with zero Higgs field. The zero-field assertion holds on families, including infinitesimal families. For connected $W$ the image is a whole connected component.

One can require the following simultaneously, for any positive integer $b$ fixed before choosing $S$.

For all bundles $E,F$ of this component or union of components,
$$
\operatorname{Hom}_S(E,F\otimes\operatorname{Sym}^j\Omega_S^1)=0
\qquad (1\le j\le b).
\tag{1}
$$
With a very ample polarization on $W$, the full Simpson stacks of pure semistable sheaves for any finite list of polynomials occur as saturated open and closed substacks of semistable Higgs sheaves on the same $S$, with the corresponding open and closed immersions on moduli schemes. The images consist of vector bundles with zero field. Stability corresponds to slope stability. All stacks of finite-length sheaves on $W$, in **every length at once**, can be added to the list. The bound (1) holds between any two objects from all these images.

The bound is genuinely finite. Ampleness gives sections of $\operatorname{Sym}^j\Omega_S^1$ for all sufficiently large $j$ by taking powers of the tautological line bundle on the projective bundle of quotients. Multiplying the identity by such sections gives nonzero twisted endomorphisms.

**Theorem B.** Write $E_w$ for the bundles of rank $r$ in the first assertion, with polynomial $Q$. Let $C$ be any smooth connected projective curve of genus $g\ge2$, polarized by a very ample line bundle of degree $a$. Let $H_C(n,d)$ be its moduli scheme of Higgs bundles of coprime rank $n\ge1$ and degree $d$. On $X=S\times C$ with the product polarization, external product gives an open and closed immersion

$$
\begin{aligned}
W\times H_C(n,d)&\longrightarrow M_X^{\mathrm{Higgs}}(P),\\
(w,(V,\phi))&\longmapsto (E_w\boxtimes V,1\boxtimes\phi),\\
P(t)&=Q(t)\big(nat+d+n(1-g)\big).
\end{aligned}
\tag{2}
$$

These Higgs bundles are slope-stable. The same $S$ and family work for all such curves and coprime pairs. Under (2) the characteristic polynomial of the field is the $r$-th power of the pulled-back characteristic polynomial on $C$. In particular the entire product of $W$ with **each scheme-theoretic Hitchin fibre** on $C$ is open and closed in the corresponding fibre on $X$. This includes the nilpotent cone, which in general contains nonzero fields. The result also holds with fixed determinant and trace zero, as specified in §5.

For example, take a point $p\in C$, $n=2$, $d=1$, $V=\mathcal O_C\oplus\mathcal O_C(p)$ and the square-zero field induced by a nonzero map $\mathcal O_C(p)\to K_C$ killing the first summand. Such a map exists by Riemann–Roch. The only invariant generic line is the kernel, whose saturation has degree zero, so this Higgs bundle is stable. Thus even at a nonzero nilpotent field the moduli scheme in (2) can have the singularity of any prescribed $W$ times a smooth factor, since the coprime curve space is smooth [5].

## 1. A uniform vanishing argument

We specify exactly which features of the companion constructions [1–3] we use. On a common smooth hypersurface $Y\subset\mathbf P^N$ of dimension at least five they realize the indicated moduli as saturated open and closed loci of semistable bundles. The last step on $Y$ takes a complete kernel
$$
0\to K\to H^0(Y,G(m))\otimes\mathcal O_Y\to G(m)\to0.
\tag{3}
$$
For the finite list the sheaves $G$ form bounded families. For unbounded lengths one chooses the twists on the bounded family of simple factors and uses exactness on their iterated extensions [3, §2]. All final twists may be increased. Successive sufficiently high smooth hypersurface sections down to a surface preserve the stated loci, including their stack and scheme structures, by [2, §§2–3] and [3, §2]. The degrees may be chosen successively large enough for additional uniform Serre vanishings. The generality choices of [2, §3] give the geometric properties of $S$. The length-one construction gives $W$ on coarse moduli and a family on $S\times W$, starting with the structure sheaf of the diagonal on $W\times W$.

For any fixed vector bundle $T$ on $Y$ with $H^0(Y,T)=0$, choose $m$ large enough that
$$
\operatorname{Ext}^1_Y(G(m),T)
=H^{\dim Y-1}(Y,G(m)\otimes T^\vee\otimes K_Y)^\vee=0
$$
by duality and Serre vanishing. This choice is uniform on bounded families. Applying $\operatorname{Hom}(-,T)$ to (3) shows that $\operatorname{Hom}(K,T)=0$. Since every other final kernel $K'$ embeds in a trivial bundle, we get $\operatorname{Hom}(K,K'\otimes T)=0$. It suffices to do this for bounded families of factors. The vanishing passes to arbitrary finite iterated extensions in both variables by left exactness.

We use $T=\operatorname{Sym}^j\Omega_Y^1$ for $1\le j\le b$. To see the required absence of sections, set $L=\Omega_{\mathbf P^N}^1|_Y$ and let $e=\deg Y$. The symmetric conormal sequence is
$$
0\to (\operatorname{Sym}^{j-1}L)(-e)
\to\operatorname{Sym}^jL\to\operatorname{Sym}^j\Omega_Y^1\to0.
$$
The middle term embeds in a sum of copies of $\mathcal O_Y(-j)$. The left term has vanishing $H^1$. Indeed for $k=j-1>0$ the Euler sequence gives
$$
0\to(\operatorname{Sym}^k L)(-e)
\to\mathcal O_Y(-k-e)^{\oplus u}
\to\mathcal O_Y(1-k-e)^{\oplus v}\to0,
$$
where the last map contracts one factor with the Euler quotient. Exactness follows by local splitting in characteristic zero. The last term has no sections and $H^1(Y,\mathcal O_Y(t))=0$ for every $t$ by the hypersurface sequence. The same vanishing handles $k=0$ directly.

Now suppose (1) holds on a smooth intermediate variety $Z$ of dimension at least three. Write $D\in|\mathcal O_Z(l)|$ for the next smooth cut, and put $U=E^\vee\otimes F$ for two of the bounded family of factors. Write $T_i=U\otimes\operatorname{Sym}^i\Omega_Z^1$. For large $l$ the groups
$$
H^1(Z,T_j(-l)),\quad H^1(Z,T_{j-1}(-l)),\quad
H^2(Z,T_{j-1}(-2l))
$$
vanish by duality and Serre vanishing, even at the last cut. Hence $H^0(D,T_j|_D)=0$ and $H^1(D,T_{j-1}(-l)|_D)=0$ by restriction. The exact sequence
$$
0\to T_{j-1}(-l)|_D\to T_j|_D
\to U|_D\otimes\operatorname{Sym}^j\Omega_D^1\to0
$$
now gives (1) on $D$. Only finitely many twists and bounded families occur in these extra requirements, uniformly over the smooth partial intersections of previously fixed degrees by relative Serre vanishing. This proves the claim by induction, again extending the conclusion by filtrations.

## 2. Passing to the Higgs stack

Let $\mathcal U$ be any of the saturated open and closed substacks of semistable sheaves just constructed on $S$. Inside the semistable Higgs stack, the condition that the underlying sheaf lie in $\mathcal U$ is open by openness of ordinary semistability. Over this open, the only field is zero. Indeed for a family of bundles on a Noetherian chart the derived pushforward of $\operatorname{End}(E)\otimes\Omega_S^1$ to the base is perfect and commutes with derived base change. Every fibre has zero cohomology in degrees at most zero by (1). Splitting unit entries in a finite free complex locally leaves terms only in positive degrees. This rules out sections after every base change and proves the assertion for families by descent.

The open is saturated. Any S-equivalent Higgs object is filtered by the same stable zero-field factors, so its underlying sheaf is semistable and S-equivalent to the original one. It therefore belongs to $\mathcal U$. The induced morphism on moduli schemes has closed image by projectivity of the source and separatedness of the target. The good quotient description of Simpson's moduli [4, §4] identifies a saturated open with the full inverse image of an open in the quotient and restricts to a good quotient there. By uniqueness this identifies the indicated moduli schemes, including all nilpotents. The inverse image is open and closed on the stack as well. This proves Theorem A.

## 3. External products and stability

Put $E=E_w$. External product acts on families and is compatible with tensoring either family by a line bundle from the base. The polynomial in (2) follows by Künneth. We first prove slope stability.

Let $B\subset E\boxtimes V$ be an invariant saturated subsheaf of strictly intermediate rank. It suffices to consider saturated subsheaves since saturation preserves invariance. On a general fibre $S\times\{c\}$ it is a subsheaf of $E^{\oplus n}$, and on a general fibre $\{s\}\times C$ it is a Higgs subsheaf of $(V,\phi)^{\oplus r}$. The inclusions restrict with torsion-free quotients on general fibres by generic flatness and openness of torsion freeness. Thus both fibre slopes are at most those of the ambient objects. The slope on $X$ is the sum of the first fibre slope multiplied by $2a$ and the second multiplied by $c_1(\mathcal O_S(1))^2$, by expanding the square of the product polarization.

If both inequalities were equalities, on the generic curve fibre over $S$ the subsheaf would be $U_\eta\otimes V$ for a subspace $U_\eta\subset E_\eta$ over the function field of $S$. Indeed a same-slope subobject of a direct sum of a simple object in the semistable Higgs category on a curve is a direct sum of that object. Here $(V,\phi)$ stays stable under extension of the ground field and its Higgs endomorphisms are scalars. One may also apply this over the algebraic closure and descend the uniquely determined multiplicity subspace. Let $U\subset E$ be the saturated subsheaf determined by $U_\eta$. Then $U\boxtimes V$ is saturated since its quotient is the flat pullback of $E/U$ tensored by a bundle. It agrees generically with $B$, hence equals $B$. Its surface fibre slope is strictly smaller by stability of $E$, a contradiction.

Thus (2) defines a morphism on stable moduli by étale local universal families [4, Theorem 4.7]. It is injective on geometric points. Restrict an isomorphism to a surface fibre to identify $E^{\oplus n}$, hence $E$ by stability. Restriction to a curve fibre identifies $(V,\phi)^{\oplus r}$, hence $(V,\phi)$.

## 4. Infinitesimal comparison

For a Higgs bundle $(D,\theta)$ on a smooth variety $Z$ let
$$
\mathcal D_Z(D,\theta)=
\big[\operatorname{End}D\xrightarrow{[\theta,-]}
\operatorname{End}D\otimes\Omega_Z^1\longrightarrow
\operatorname{End}D\otimes\Omega_Z^2\longrightarrow\cdots\big]
$$
with graded commutator differential, starting in degree zero. For a small extension of local Artin $\mathbb C$-algebras with kernel $I$, lifts with prescribed reduction, if they exist, form a torsor under $\mathbb H^1(\mathcal D_Z)\otimes I$ up to isomorphisms inducing the identity on the reduction. Indeed differences of transition functions and local fields are Čech cochains of bidegrees $(1,0)$ and $(0,1)$. Linearizing the cocycle, compatibility and integrability equations gives exactly the total cocycle conditions. Changes of trivializations give total coboundaries. Conversely adding such a cocycle to a lift gives another lift since $I^2=0$. At stable objects scalar automorphisms lift and act trivially on these classes. The calculation applies to the stable moduli schemes because the stable stacks are scalar gerbes étale locally [4], and line bundles on local Artin bases are trivial.

The product complex is the external tensor product of the two complexes on $S$ and $C$, by the decomposition of differential forms on $X$. Both factors have degree-zero hypercohomology $\mathbb C$. On $S$ the differential is zero and (1) kills the field summand of degree one. Consequently the differential of (2) is the Künneth isomorphism
$$
H^1(S,\operatorname{End}E)\oplus
\mathbb H^1(C,\mathcal D_C(V,\phi))
\xrightarrow{\sim}
\mathbb H^1(X,\mathcal D_X(E\boxtimes V,1\boxtimes\phi)).
$$
The same linear map describes changes of lifts since the two variations tensor with the identity on the opposite factor.

Now take a lift on $X$ of the product of two given deformations over the smaller algebra. The curve factor lifts by smoothness [5]. The surface factor lifts as well. Forget the field and restrict the given lift to $S\times\{c\}$. This lifts the direct sum of $n$ copies of the surface deformation, after choosing a basis of the curve family at $c$. The obstruction to lifting that sum in $H^2(S,\operatorname{End}(E^{\oplus n}))\otimes I$ is the diagonal matrix with the individual obstruction on each diagonal entry. This follows by lifting the transition matrices block diagonally and computing their failure of the cocycle identity. Its vanishing forces the individual obstruction to vanish. Thus a lift of the surface bundle exists, and it lies in $W$ since the locus is open. Take the product of the two lifts and use the degree-one isomorphism to adjust them uniquely to the specified lift on $X$. This proves formal étaleness at closed points. The finite-type morphism is therefore étale, and geometric injectivity makes it an open immersion.

## 5. Closedness over the Hitchin base

For a smooth projective $Z$ put
$$
A_Z(m)=\bigoplus_{i=1}^m H^0(Z,\operatorname{Sym}^i\Omega_Z^1).
$$
Use traces of powers as coordinates for the Hitchin map, equivalent to characteristic coefficients by the Newton identities over $\mathbb C$. This morphism is defined even on the torsion-free semistable moduli used here. On a flat family take the traces on the relatively locally free locus. Its complement has codimension at least two on each fibre. Sections of the pulled-back coefficient bundles extend uniquely across it. Indeed locally at a point of the complement one can choose two elements of its ideal forming a regular sequence on the smooth fibre, and flatness lifts the regular sequence to the total space. Depth at least two gives the extension. On Noetherian charts this construction commutes with base change by uniqueness, and the invariant maps descend through the good quotient.

In (2) every trace of a power is $r$ times the trace of the same power on $C$, pulled back. This defines a closed immersion $A_C(n)\to A_X(rn)$. The first $n$ entries are an injective linear map with linear left inverse, and higher traces are polynomial in those entries on the source by Cayley–Hamilton. Equivalently the characteristic polynomial is raised to the $r$-th power. These formulas hold on families.

The curve Hitchin map is proper by Nitsure [5, Theorem 6.1]. Since $W$ is projective the source of (2) is proper over $A_X(rn)$. Its target is separated over this base, so (2) is proper by the closed graph argument. Thus the open immersion has closed image. Base change to any point of the embedded curve base gives precisely the asserted product of schemes because the base map is a closed immersion.

**Fixed determinant.** Fix a line bundle $L$ of degree $d$ on $C$ and write $D=\det E_w$, independent of $w$ since the polynomial is fixed and the Picard group of $S$ is generated by the polarization. Use scheme fibres of determinant in the Picard scheme, without choosing trivializations. For projections $p_S,p_C$ the determinant and trace in (2) are
$$
p_S^*D^{\otimes n}\otimes p_C^*(\det V)^{\otimes r},
\qquad r\,p_C^*(\operatorname{tr}\phi).
$$
These are identities in families. In particular the surface determinant is constant even over nilpotents since $H^1(S,\mathcal O_S)=0$ and the Picard scheme is discrete. Pullback of the curve Picard scheme has a left inverse by restriction to a curve fibre, as does pullback of forms. Thus imposing determinant $p_S^*D^{\otimes n}\otimes p_C^*L^{\otimes r}$ and zero trace on $X$ imposes precisely $(\det V)^{\otimes r}=L^{\otimes r}$ and zero trace on $C$. The possible determinants on $C$ form a translate of the finite étale group $\operatorname{Pic}^0(C)[r]$. Choosing the single determinant $L$ therefore cuts out an open and closed part. This proves the fixed-determinant, trace-free assertion, also after taking Hitchin fibres.

## References

1. *All Simpson moduli of a projective scheme on one smooth hypersurface, using only vector bundles*, companion manuscript, §§3–5.
2. *Arbitrary projective schemes in stable bundle moduli on simply connected surfaces with ample cotangent bundle*, companion manuscript, §§2–3.
3. *The category of points of any projective scheme on a single smooth surface*, companion manuscript, §§1–2.
4. C. T. Simpson, [Moduli of representations of the fundamental group of a smooth projective variety I](https://www.numdam.org/item/PMIHES_1994__79__47_0/), Publications Mathématiques de l’IHÉS **79** (1994), 47–129, §§2–4.
5. N. Nitsure, [Moduli space of semistable pairs on a curve](https://doi.org/10.1112/plms/s3-62.2.275), Proceedings of the London Mathematical Society **62** (1991), 275–300, §§6–7.
