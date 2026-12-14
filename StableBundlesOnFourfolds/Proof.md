# Slope-stable bundles on every smooth projective fourfold

*Addendum to [1, 2]. Research argument, pending independent review. No priority claim is made.*

**Theorem.** On any smooth connected projective complex fourfold, with any ample polarization, moduli of slope-stable vector bundles exhibit every singularity type obtained by base change from a finite-type singularity over $\mathbb Z$ to $\mathbb C$, up to smooth equivalence. We allow ranks and Hilbert polynomials to vary. The same universality holds for the Hilbert schemes of surfaces with at worst finitely many transverse double points on that fourfold.

By a transverse double point here we mean the union of two smooth two-dimensional branches with complementary tangent spaces in a smooth four-dimensional ambient space. The local ring is not Cohen–Macaulay. The previous result for smooth surfaces in dimension at least five uses a different input at exactly this point.

## 1. Normal sheaves of the projected surfaces

Use Vakil's surfaces and their maps to $\mathbf P^4$ [3, §4.6, M2d]. We write $g:S\to\mathbf P^4$ for the map of a smooth surface by five general sections of an arbitrarily high pluricanonical power $L$, and $Z$ for its image. Thus $g$ is an immersion locally on each branch, $S\to Z$ is the normalization $\nu$, and $Z$ has only transverse double points. Its Hilbert singularity is the one supplied by M2d. As in [1, §4], take $L$ so positive that
$$
H^1(S,T_S\otimes L^{-j})=H^1(S,L^{-j})=0\qquad (j\ge1).
$$
Let $N_g=\operatorname{coker}(T_S\to g^* T_{\mathbf P^4})$. We have
$$
N_Z=\mathcal Hom(I_Z,\mathcal O_Z)=\nu_*N_g.
\tag{1}
$$
In fact the map from the right to the left is the usual normal map on each branch, followed by descent of its values to the union. At a double point choose formal coordinates $(x,y,u,v)$ so the two planes have ideals $(x,y)$ and $(u,v)$. Then $I_Z=(x,y)(u,v)$. On the first branch the values of a homomorphism on $xu,xv$ must have the form $u a,v a$ by the relation between these generators and coprimality of $u,v$. The same holds on $yu,yv$ with a second coefficient. These are precisely the two normal parameters of that branch. The other branch supplies the two corresponding parameters with the coordinates interchanged. All these values vanish at the origin, hence agree on the overlap automatically, since the union ring is the fibre product of the branch rings over the residue field. Every choice gives a homomorphism by the ambient derivation on each branch. This proves (1) by faithful flatness of completion.

The computation also shows that the map $T_{\mathbf P^4}|_Z\to N_Z$ is surjective as a map of sheaves. The coefficients of $\partial_x,\partial_y$ can be any lifts of the first branch parameters, and likewise for $\partial_u,\partial_v$ on the second. Off the double points this is ordinary smoothness. On an affine chart of $\mathbf P^4$ every embedded deformation of $Z$ over a local Artinian complex algebra is therefore induced by an ambient change of coordinates reducing to the identity. To see this, induct through small extensions. Lift the previous coordinate change by lifting the images of the four variables. This remains an automorphism by the nilpotent filtration. The difference of the resulting trivial lift and the given lift is an element of $\operatorname{Hom}(I_Z,\mathcal O_Z)$ tensored with the square-zero kernel, as for any two flat embedded lifts. On the affine chart every such section is induced by a vector field by the surjectivity just proved. Its infinitesimal coordinate change cancels the difference. In particular the local flat embedded lifts used in the obstruction argument of [1] always exist.

## 2. Projection to the fourfold

For the prescribed fourfold $X$ use the finite flat projection $\pi:X\to\mathbf P^4$ of [1, §4], with the line bundle allowed to vary as in [2, §1]. The decomposition there of $\pi_*\mathcal O_X$ holds in dimension four with the possible extra $\Omega^1$ summands. Choose a general translate so that $\pi$ is étale over all double points and $\pi^{-1}Z$ is smooth away from them, by generic smoothness on the incidence over the smooth locus. Write $Y=\pi^{-1}Z$. It has only the indicated transverse double points.

All normal section calculations in [1, §4] and [2, §1] now take place on $S$ by (1) and the projection formula. Explicitly,
$$
H^0(Z,N_Z(-j))=0\ (j\ge2),\qquad
\mathbb C^5\twoheadrightarrow H^0(Z,N_Z(-1)).
$$
These follow from the Euler sequence pulled back by $g$ and the exact sequence defining $N_g$, using the two vanishings in §1. Also $H^0(Z,N_Z\otimes\Omega^1_{\mathbf P^4}|_Z)$ is spanned by the image of the identity of $T_{\mathbf P^4}$. Indeed for $U=g^*\Omega^1_{\mathbf P^4}$ the Euler sequence gives $H^1(T_S\otimes U)=0$ since $H^0(T_S)=0$ and $H^1(T_S\otimes L^{-1})=0$. It also gives $H^0(U\otimes L)=0$ by independence of the five sections and $H^1(U)=\mathbb C$. The dual Euler sequence tensored by $U$ now bounds $h^0(g^*T_{\mathbf P^4}\otimes U)$ by one. This proves the assertion. The summands from $\Omega^i$ for $i\ge2$ contribute no normal sections, by their inclusions into sums of $\mathcal O(-i)$.

Flat base change gives $N_{Y/X}=(\pi|_Y)^*N_Z$ without a regular embedding assumption, since $I_Z$ is finitely presented. Thus the tangent decomposition (6) of [1] and its analogue in [2] apply. The new normal sections are all induced by varying the projection, exactly as in those proofs. The normal map on each branch computes the differential of inverse image by differentiating local equations, including the product equations of §1.

For clarity, only the existence of local embedded lifts, already proved in §1, is required for the obstruction argument. Given a small extension with kernel $J$ and a deformation of $Z$ over the smaller ring, choose lifts over the standard affine charts. Their differences on overlaps are sections of $N_Z\otimes J$, whose Čech class vanishes exactly when lifts can be adjusted to glue. Pullback along a lift of the projection pulls back these differences by flatness. Existence of a prescribed lift of $Y$ therefore kills the image of this class in $H^1(Y,N_{Y/X})\otimes J$. The unit summand of $\pi_*\mathcal O_X$ splits the pullback on $H^1$, so the class downstairs vanishes. After a global lift is chosen, adjustment by the surjective tangent map gives the prescribed lift upstairs. This proves smoothness of the inverse-image construction as in [1]. The Hilbert singularity on $X$ is therefore smoothly equivalent to the one supplied by Vakil.

## 3. Passing to bundles

The ideal comparison in [2, §2] requires only codimension at least two. Indeed it uses the determinant on the complement, Hartogs extension over the Artinian base and flatness of the lifted quotient. None requires the subscheme to be Cohen–Macaulay. A general smooth complete intersection curve of high degrees in $X$ misses $Y$, so $I_Y$ restricts to the trivial line bundle. The iterative construction in [2, §§3–4], using [1, §2], applies in dimension four. In particular $\operatorname{Ext}^2(F(m),B)=0$ for the chosen twists still follows by Serre duality and vanishing in positive cohomological degree. It produces a slope-stable vector bundle with the same singularity type. This proves the theorem.

## References

1. *Murphy's Law for slope-stable vector bundles on varieties of irregularity zero*, companion manuscript.
2. *Murphy's Law on every smooth projective variety of dimension at least five*, companion addendum.
3. R. Vakil, [Murphy's law in algebraic geometry. Badly-behaved deformation spaces](https://arxiv.org/abs/math/0411469), Inventiones Mathematicae **164** (2006), 569–590.
