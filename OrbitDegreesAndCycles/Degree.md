# The degree of the determinant orbit closure and its Taylor images

Over the complex numbers let $V=\operatorname{Mat}_k$, $F=\det_k$, $Z=\overline{\mathrm{GL}(V)F}$. Denote by $J_j$ the **closure** of the image of $Z$ under the linear map taking Taylor coefficients at $I$ through order $j$, including the value. We use affine degree, equivalently the degree of the projectivized cone.

**Theorem.** Uniformly for $3\le j\le k$ as $k$ tends to infinity,
$$
               \deg J_j=j^{\Theta(k^4)}.
$$
In particular $\deg Z=k^{\Theta(k^4)}$. In contrast $J_2$ has degree one. For each $j\ge3$ the same estimate applies to the worst set-theoretic defining degree among closed linear images of $J_j$. A general linear projection to dimension $\dim J_j+1$ already realizes the degree as the degree of an irreducible hypersurface. This last assertion concerns projections. The degree of $Z$ alone does not give the same lower bound for equations defining $Z$.

For background on the determinant orbit closure see [Landsberg, Manivel and Ressayre](https://arxiv.org/abs/1004.4802). We use the two fixed directions of [determinant rigidity, Sections 1–2](../ObservationGeometry/Determinant.md). The argument below gives large **linear sections** in the original number of variables and uses no padding.

## Upper bound and the low orders

On the dense set of substitutions $T$ with $T(I)$ invertible, write $c=F(T(I))$ and $R(X)=T(I)^{-1}T(X)$. The expansion is
$$
                  c\det(I+R(X)),\qquad R(I)=I.
$$
The order-$j$ parametrization on this affine parameter space has degree at most $j+1$ in at most $k^4+1$ parameters. The invertible maps with $c\ne0$ are dense there and all occur. Bézout gives degree at most $(j+1)^{k^4+1}$ by slicing the image and then slicing general fibers in the source.

For order two Euler identities determine all data from the Hessian. The Hessian of $F$ at $I$ is the nondegenerate form $\operatorname{tr}(X)\operatorname{tr}(Y)-\operatorname{tr}(XY)$. Every nondegenerate symmetric form nonzero on $(I,I)$ is a scalar multiple of its transport by a linear isomorphism fixing $I$, by matching the norm of $I$ and then the orthogonal complements. This proves the assertion on $J_2$.

## An affine section of shears

Use $\langle X,Y\rangle=\operatorname{tr}(XY)$ and take $A,B$ as in the rigidity result. Their only possible entries are at cyclic offsets $1,-1,2$. Work with a linear space $\mathcal S$ of operators $S$ skew for this pairing, all killing $I,A,B$, with images in one totally isotropic subspace $W$ and vanishing on $W$. Assume
$$
                 \operatorname{tr}(C W W)=0,\qquad C=A,B,
$$
meaning vanishing for every pair in $W$. Then $R_S=1+S$ is orthogonal and invertible with inverse $1-S$.

The jets of $F\circ R_S$ form an affine-linear **section** of $J_j$ for $j\ge3$. Here section means intersection with an affine-linear space. The resulting variety can be nonlinear. To see this, fix the value and derivatives through order two at those of $F$, which are preserved. On that slice the third log derivative is affine-linear in jet data. Its values with one slot $C=A,B$ are affine-linear in $S$ as well, since the only possible quadratic terms vanish by the displayed condition.

These two families of entries recover $S$ linearly after subtracting their values at zero. Indeed, equality with the data at zero gives $F\circ R_S=F$ by rigidity. Consequently $R_S$ preserves the matrix Jordan product by the trace pairing and third log derivative. It fixes $A,B$ and hence is the identity. To recall the last step, it commutes with the two Jordan multiplications and their commutator, one quarter of the adjoint action of $[A,B]$.
 Interpolation at the distinct nonzero ordered differences of that diagonal matrix isolates each $E_{i,i+1}$ in $A$. Consecutive Jordan products along simple paths give all off-diagonal units and opposite products give diagonal pair sums, spanning the diagonal for $k\ge3$.

Impose that the two families lie in this affine image. There are no further points. Indeed any jet on these pins lifts to $Z$ by the regular reconstruction in Section 1 of the cited proof. On the open set of nonzero value and nonsingular logarithmic Hessian the first three log derivatives recover trace, trace pairing and Jordan multiplication. Traces of successive powers give all higher terms by exponentiating the trace-log series. The resulting regular map lands in $Z$ and agrees with the supplied jet by density. Compose the lift with $1-S$. Its two families now agree with those of $F$ since $1-S$ fixes $I,A,B$ and the other slots transform invertibly. Rigidity gives exactly $F$. This proves the section claim, with affine-linear inverse on the section.

We use the following degree test. If $N=\dim\mathcal S$ and affine-linear readings on this section give homogeneous forms of degree $r$ on $\mathcal S$ with no common nonzero zero, then $\deg J_j\ge r^N$. Choose $N$ generic combinations still without projective common zeros by dimension. This defines a finite map to affine $N$-space (homogenize with the extra coordinate to power $r$ to obtain a projective morphism with ample pullback). A general fiber consists of $r^N$ distinct points by Bézout and characteristic zero. It is an affine-linear section of $J_j$. Even if the number of linear equations used is excessive, successive hyperplane sections cannot increase the sum of component degrees, retaining any component contained in a hyperplane.

## Orders four and up

Use seven disjoint consecutive blocks of indices of equal size $h=\lfloor k/10\rfloor$, with gaps of at least three indices around the cycle, for sufficiently large $k$. Write $U_{ab}$ for matrices in row block $a$, column block $b$. Put $W=U_{12}+U_{34}$. Use

$$
 S:U_{21}\to U_{34}\ \text{by }L,\qquad S:U_{43}\to U_{12}\ \text{by }-L^*
$$
and zero elsewhere, taking the adjoint for the trace dualities. This satisfies the hypotheses since $W^2=0$ and the fixed directions miss the input blocks.

Set $r=\min(\lfloor j/2\rfloor,\lfloor h/2\rfloor)$. Require each matrix unit $p\in U_{21}$ to have image in a fixed subspace of $U_{34}$ of dimension $(h-r+1)^2$ and minimum nonzero rank at least $r$. This exists by projective dimension since the rank below $r$ locus has codimension $(h-r+1)^2$ by matrix factorization. Choose these images independently, giving $N=h^2(h-r+1)^2$.

For $M=Lp$ and $Z'\in U_{43}$, read the coefficient of $u^r v^r$ at $I+up+vZ'$. The two separate block determinants give exactly
$$
 (1+uv\operatorname{tr}(M Z'))\det(1-uv M Z').
$$
Indeed the first block correction has rank at most one and uses the negative adjoint. Here and below block products use their natural $h$ by $h$ sizes. The extracted forms are homogeneous of degree $r$ in $S$. For any nonzero $S$ some $M$ has rank at least $r$. Choose $Z'$ so $MZ'$ is a rank $r$ projection, by taking a right inverse on a chosen $r$-plane in the image and zero on a complement. The coefficient is then $(-1)^r(1-r^2)\ne0$. The degree test gives the required uniform lower bound since $N=\Omega(k^4)$ and $\log r=\Omega(\log j)$.

## Order three

Instead take $W=U_{12}+U_{23}+U_{45}+U_{67}$. Products land in $U_{13}$, invisible to the two fixed directions. Use arbitrary maps

$$
 L: U_{54}\to U_{12},\qquad M:U_{76}\to U_{23},
$$
again adjoining negative adjoints on the paired blocks and setting the operator to zero elsewhere. On inputs $p\in U_{54}, q\in U_{76}, z\in U_{31}$ the mixed cubic coefficient of the jet is
$$
                     \operatorname{tr}((Lp)(Mq)z).
$$
This follows by the three-cycle expansion, since the original $p,q$ blocks have no return paths. Vanishing of all these readings means every $Lp$ annihilates every image of $Mq$. If the span of those images has dimension $a$, this pair of maps has at most
$$
 a(h-a)+h^2\big(h(h-a)+ha\big)\le h^4+h^2/4
$$
parameters by first choosing that subspace. The ambient pair space has dimension $2h^4$. Thus a general linear subspace of dimension $\lfloor h^4/2\rfloor$ misses this bad cone away from zero. Apply the degree test with $r=2$.

## Linear images

Degree cannot increase under linear projection followed by closure, by pulling back general slices and cutting general fibers. A variety of degree $\delta$ is cut out set-theoretically in degrees at most $\delta$ here by projecting to hypersurfaces away from each exterior point, as in [the fourth-order observation bound](../RecognitionAndEquations/Fourth.md). For the converse take the projectivization of $J_j$, of dimension $d$. A general linear projection to projective dimension $d+1$ has disjoint center and is generically one-to-one. Indeed for each pair of distinct points coincidence imposes $d+1$ conditions on the projection, so for a general projection the locus of such pairs has dimension at most $d-1$. The degree is therefore preserved, since hyperplanes pull back to hyperplanes and the characteristic is zero. The image is an irreducible hypersurface, whose nonzero equations all have degree at least its degree. This finishes the proof.

## Symmetric determinant and Pfaffian

For the determinant of a generic symmetric $2n$ by $2n$ matrix and the Pfaffian of a generic alternating $2n$ by $2n$ matrix we obtain $j^{\Theta(n^4)}$ for orders four through the degree, at the nonsingular base point of [the quadratic sections construction, Section 6](Quadratic.md). In particular their full orbit closures have degree $n^{\Theta(n^4)}$. The statement on linear images carries over. Normalized parametrization gives the upper bounds as there.

Use the eight groups and coordinates of that construction with $l=\lfloor n/8\rfloor$. Its proof by fixing the full cubic jet to an affine space applies equally inside every $J_j$ with $j\ge4$ by regular reconstruction. Thus we have sections with the same linear inverse in the shear coordinates. Require the $l$ by $l$ image matrix $M$ of each $P$-unit $p$ to belong to a minimum-rank-$r$ subspace as above, independently, with $r=\min(\lfloor j/2\rfloor,\lfloor l/2\rfloor)$. The $Q$ images duplicate these choices, and the negative adjoints are prescribed.

Use $p$ and an arbitrary upper direction $Z'$ in the $R$ group, both with the prescribed mirrored entries. On the original indices only the $P$ and $R$ pairs contribute. They give exactly the two-block calculation above. The mirror contributes the same determinant by transposition and the two matching signs on each block product. Thus the normalized evaluation is
$$
 \left((1+uv\operatorname{tr}(MZ'))\det(1-uv MZ')\right)^a,
$$
where $a=2$ for the symmetric determinant and $a=1$ for the Pfaffian by the square identity with constant term one. Here $M,Z'$ denote the ordinary unmirrored blocks.

As before the desired coefficient is homogeneous of degree $r$. Choose $M$ of rank at least $r$ for a nonzero parameter and arrange that $MZ'$ acts diagonally on an $r$-plane in its image with all $r$th roots of unity once each, and by zero on a complement. Its trace vanishes and the expression reduces to $(1-(uv)^r)^a$. The coefficient $-a$ is nonzero, so the degree test applies.
