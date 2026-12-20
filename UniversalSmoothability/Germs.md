# Local geometry of the auxiliary construction

This result concerns reduced complex analytic germs. Write $\mathcal P_j$ for the closure of the $d$-tuples diagonal in a common orthogonal basis of a $j$-space with a fixed nondegenerate symmetric form. Keep the first form $Q_0$ fixed on the $N$-space $E$. Inside tuples of $Q_0$-self-adjoint operators write $\mathcal S$ for the reduced locus where the corresponding algebra in [Configurations](Configurations.md) is smoothable, restricting to independent form lists.

Take a tuple $M\in\mathcal P_m$ of nilpotents and its assembled tuple $A$ from [Assembly](Assembly.md), with $a$ auxiliary nodes and $L=a+m=N+d+2$. Write $o_j=j(j-1)/2$.

**Theorem.** The germ of $\mathcal S$ at $A$ is analytically isomorphic to the germ of $\mathcal P_m$ at $M$ times a smooth factor of dimension

$$
o_N-o_m+ad+L-d-2 .
$$

In particular singularity versus smoothness and tangent dimension minus local dimension are preserved. This compares two particular loci. It does not assert that arbitrary scheme singularities occur on the full Hilbert scheme.

## An incidence germ

Fix the ambient metric of the assembled extension. Consider triples $(D,h,\theta)$ near the constructed triple with $D\in\mathcal P_L$, a vector $h$ satisfying

$$
(h,h)=(h,D_i h)=0,\qquad \det ((D_i h,D_j h))\ne0,
$$

and an isometry $\theta$ from $E$ to the quotient from [Configurations](Configurations.md). Use reduced structures. The quotient pairings give a holomorphic map to tuples on $E$.

First compute this germ by splitting off the auxiliary spectrum. A generic linear combination separates all the auxiliary joint eigenvalues from one another and from zero. The associated contour projectors depend holomorphically on nearby tuples. They are self-adjoint and give mutually orthogonal nondegenerate summands. On these summands all operators act blockwise by commutation. Nearby orthogonal decompositions into the labelled lines and the $m$-space form a smooth germ of dimension $o_L-o_m$, with local orthogonal frames obtained by projection and local Gram square roots. In those frames the line eigenvalues vary freely and the remaining block lies in $\mathcal P_m$, by restricting approximants. Conversely arbitrary such blocks can be approximated by orthogonally diagonal tuples while keeping the lines fixed. Thus the germ of $\mathcal P_L$ here is the product of $\mathcal P_m$ with a smooth factor of dimension $o_L-o_m+ad$.

The $d+1$ vector equations have independent derivatives in $h$, represented by $2h,2D_i h$. Hence they add $L-d-1$ free coordinates. The quotient metrics admit local isometric frames, giving another $o_N$. Altogether the incidence germ is $\mathcal P_m$ times a smooth factor of dimension $o_L-o_m+ad+L-d-1+o_N$.

## The other projection

Every nearby incidence point maps to $\mathcal S$. To see this, approximate $D$ by orthogonally diagonal tuples and solve the vector equations nearby by the implicit function theorem. Choose $d+1$ auxiliary lines with affinely independent eigenvalue vectors. The coordinates of $h$ on these lines stay nonzero. For each approximant separately perturb the remaining coordinates in its eigenbasis to be nonzero, correcting the selected squared coordinates by the invertible affine evaluation matrix. Local square roots give arbitrarily small corrections in the original space since the approximant is now fixed. The quotient frames extend continuously, so the configuration criterion and closedness apply.

Conversely on $\mathcal S$ near $A$, the chart of [Recovery](Recovery.md) supplies a holomorphic section into the incidence germ. Indeed a nonzero commutator minor persists there. Along split configuration limits all reconstruction equations hold and the chosen entries for normalizations stay nonzero. The normalized blocks converge by the formulas, giving a tuple in the orthogonal principal closure: the decompositions are orthogonal for the varying block metrics, which can be identified with the fixed metric by local square roots. This constructs the section, with $h$ the distinguished null vector and $\theta$ given by the chosen $E$ summand.

The remaining incidence coordinates are an ambient isometry and one scalar. More explicitly, normalize $h$ by fixing a nonzero entry of $G$ using the local square root at the chosen triple. Choose the dual isotropic $f$ with the trace condition, unique by the translation formula in [Configurations](Configurations.md). Lift $\theta$ perpendicular to $h,f,D_i h$. These vectors and the lifted frame determine an ordered basis with Gram matrix fixed by the reconstructed data. The sign of the intertwiner is the nearby one. Hence its matrices of $D_i$ coincide with the reconstructed matrices. Comparing with the section gives a unique ambient isometry near the identity. All choices are holomorphic and invertible by applying the isometry and undoing the scaling. Consequently the incidence germ is also $\mathcal S$ times a smooth factor of dimension $o_L+1$.

To cancel the common smooth coordinates, in a germ isomorphism $X\times\mathbb C^u\simeq Y\times\mathbb C^v$ with $v\ge u$, choose $u$ linear functions in an ambient embedding of the first germ whose differentials are invertible on its smooth factor and surjective on the transported second smooth factor. Both conditions are nonempty open conditions on the functions. Their zero locus is $X$ on the first side and $Y\times\mathbb C^{v-u}$ on the second by the implicit function theorem in the smooth variables. Subtracting the dimensions above proves the formula.