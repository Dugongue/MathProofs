# From tensor comparisons to smooth projective varieties

**Theorem.** Fix three nonzero finite dimensional spaces $A,B,D$ over any field $k$, and choose independently GL or SL on each. Write $G$ for their product acting on $M=A\otimes B\otimes D$. There is a common construction taking every $T\in M$ to a smooth projective geometrically integral variety $X_T$ with natural isomorphisms of $k$-schemes

$$
\{g\in G:gT=S\}\simeq \operatorname{Isom}_k(X_T,X_S).
$$

These respect identities, composition and arbitrary scalar extension, including tests on nonreduced algebras. Over extension fields use the original auxiliary data. Bilinear maps are included by using dual input spaces and the contragredient action. No polarization or labels are required on the resulting varieties.

The distinction from realizing individual automorphism groups is the common construction for *all pairs*. [Florence](https://arxiv.org/abs/2311.04118) already realizes arbitrary linear algebraic group schemes on smooth projective varieties. His Proposition 5.1 supplies the infinitesimal step below.

## A labelled projective configuration

Use projective spaces of lines. Form $V$ as a direct sum of $k1$, the three spaces as distinct summands, and additional summands as follows. Label the projectivization of every summand individually. A projectivity preserving these labels has a unique linear representative fixing $1$, hence acts block diagonally. This holds over rings by local lifting and uniqueness of the normalization.

Include $A\otimes B$ and then $M$ as successive products. Whenever a new summand $Q=U\otimes W$ is introduced from distinct earlier summands, label the smooth Segre variety

$$
\mathbf P(k\oplus U)\times\mathbf P(k\oplus W)
\subset \mathbf P(k1\oplus U\oplus W\oplus Q).
$$

On the chart of first coordinate one it is the graph $(u,w,u\otimes w)$. Its preservation forces the action on $Q$ to be the tensor product, by testing basis vectors. Conversely that action preserves the entire Segre variety. For each SL factor $U$ of dimension $d$, build $U^{\otimes d}$ by successive products using fresh copies of $U$ identified by labelling the projectivizations of diagonal subspaces in the corresponding pairs. For $d=1$ use $U$ itself. Label the point $[1+\omega_U]$ where $\omega_U$ is the alternating sum of the permutations of a tensor of ordered basis vectors. Its coefficients include a unit and it transforms by determinant in every characteristic. No division by $d!$ occurs. Finally label $[1+T]$. Thus comparisons of ordered configurations are precisely the required transporters.

## Recovering labels from abstract geometry

Put $W=V\oplus ke$. Choose once a smooth projective geometrically integral curve $C$ of genus at least two with trivial geometric automorphism group by [Bragg, Theorem 1.2](https://arxiv.org/pdf/2304.02778#page=1). Choose distinct separable closed points for the finitely many labels below. Indeed an étale chart on a nonempty open of $C$ maps onto an open of the affine line, which has infinitely many separable closed points. Take closed points above these.

In $Y=\mathbf P(W)\times C$, over the point assigned to each label $Z\subset\mathbf P(V)$ blow up the disjoint union of $Z$ and $[e]$ after residue extension. Add two more fibres with centres respectively

$$
\mathbf P(V)\sqcup\{[e]\},\qquad
\{[e],[1+e]\}.
$$

All centres are smooth and disjoint in $Y$, of codimension at least two there. The blowup $X_T$ has the asserted geometric properties and dimension $\dim V+1$. Every tensor comparison extends by fixing $e$ and lifts functorially.

Work first over an algebraically closed extension. Any isomorphism induces an automorphism of $C$. Indeed its composite with projection to $C$ is constant on ordinary projective fibres since there are no nonconstant maps from a projective line to $C$, even inseparably by Lüroth. Evaluating on a constant section over the ordinary locus gives a rational map of curves, extending by properness. Equality extends from the dense open and the inverse gives the inverse base map. Thus the base is fixed.

At each distinguished geometric point the fibre consists of the strict transform and two exceptional divisors. The latter are disjoint and each meets the strict transform, as follows from the local blowup charts for a smooth centre inside a smooth divisor. The strict transform is therefore intrinsic. On ordinary fibres we have a rational projective matrix over the function field of $C$. At each missing point scale it to an integral matrix with nonzero reduction over the local discrete valuation ring. On the dense open of the strict transform away from the centres and the reduced matrix kernel, this reduction gives the induced map after blowdown. That map is dominant since the strict transforms correspond isomorphically. Hence the reduction has full rank. The matrix extends to a morphism from $C$ to the affine group PGL and so is constant.

Consequently the comparison commutes with blowdown everywhere by separatedness. The exceptional images recover the centres. The first extra fibre distinguishes $\mathbf P(V)$ by dimension and fixes $[e]$. The second fixes $[1+e]$, forcing the normalized representative to fix $e$. The remaining labels are recovered inside $\mathbf P(V)$. Uniqueness follows on the dense ordinary locus.

## Infinitesimal comparisons and forms

Over a finite local algebra with algebraically closed coefficient and residue field $F$, first cancel the constant lift of the reduced comparison. [Florence, Proposition 5.1](https://arxiv.org/pdf/2311.04118#page=9) identifies these automorphisms reducing to the identity with the corresponding ambient automorphisms preserving the centre. The projection to $C$ cannot deform. Across a small extension differences of lifts are sections of the pulled back tangent bundle tensored with the kernel, and $H^0(C_F,T_{C_F})=0$. Over the curve an automorphism of the trivial projective bundle is a map to PGL, hence constant along the curve by affineness and the global functions formula. Each disjoint geometric centre stays fixed separately by reduction. The same normalized linear argument recovers the tensor comparison over this algebra.

Both schemes are locally of finite type by the graph description of Isom in the Hilbert scheme. After algebraic closure the comparison morphism induces isomorphisms on completed local rings at closed points by the Artin tests, hence is étale there and everywhere by openness and the Jacobson property. Geometric bijectivity makes this a surjective radicial étale morphism, hence an isomorphism. Descend to $k$.

Over any extension field $F$, all forms of $X_T$ arise from tensors. Indeed a form gives an fppf torsor under $H=G_T$ by the comparison theorem. Its extension to $G$ is trivial by vector space descent and choice of volume bases. Trivializing gives an $F$-tensor in the geometric orbit by descent of the translated tensor, unique up to $G(F)$. The corresponding variety realizes the original form by the same comparison cocycle. Conversely isomorphic varieties give equivalent tensors. This identifies local-global fibres over global fields, including all twists, compatibly with further extension. It asserts neither equivalence of arbitrary deformations nor a Calabi–Yau property.

## A purely inseparable comparison

Let $k=\mathbf F_p(t)$ and $R=k[x]/(x^p)$. Act on multiplication $m$ by $h m(f^{-1}-,g^{-1}-)$. Compare $m$ with its translate by $(D,I,D)$ for $\det D=t$, using three SL factors. Each autotopy has the form $(L_u\sigma,L_v\sigma,L_{uv}\sigma)$ with units $u,v$ and algebra automorphism $\sigma$, by evaluating at one and normalizing. Thus the ratio of its first two determinants is $(u_0/v_0)^p$, using constant coefficients. An SL comparison would require this ratio to be $t^{-1}$, impossible even over a separable closure of $k$. Over $k(t^{1/p})$ take $u=t^{-1/p},v=1,\sigma=1$ to cancel the determinants.

Moreover $x\mapsto x+\epsilon$ over the dual numbers is a determinant-one automorphism by triangularity. The constant coefficient of $\sigma(x)$ is a regular function on the stabilizer by the same unit normalization. It vanishes at every geometric point and takes value $\epsilon$ here. Thus the stabilizer is genuinely nonreduced. Both phenomena survive on the smooth projective side.
