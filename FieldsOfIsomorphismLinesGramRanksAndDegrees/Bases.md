# Bases for the mapping degree construction

This supplies the rigidity input for [Degrees](Degrees.md). All manifolds here are connected, oriented, closed, smooth and aspherical.

## 1. Required properties

For $a=2,3,4$ we give a base $P$ of dimension $a$ with group $\Pi$ and an integral class $e\in H^2(P;\mathbb Z)$ of infinite order.

1. Each finite-index subgroup of $\Pi$ has trivial centralizer in $\Pi$ and has no nontrivial normal nilpotent subgroup.
2. If a self-map $\sigma$ has $\sigma^*e=t e$ with $t$ a nonzero integer, then $|t|=1$, it induces an automorphism of $\Pi$, and its degree is $t$.

For an alternative four-dimensional base we obtain property 1 and a variant of 2 with degree $+1$ for either sign of $t$. An automorphism pulling $e$ back to $-e$ exists there.

## 2. A surface and a mapping torus

In dimension two take a genus-two surface with orientation generator $e$. A nonzero self-degree is $\pm1$ by positive simplicial volume. Such a map is surjective on fundamental groups by the covering space index bound, hence an automorphism by Hopficity. Surface groups are residually finite. In a closed hyperbolic surface or manifold group the centralizer of a nonidentity element is cyclic. A nontrivial normal nilpotent subgroup in a finite-index subgroup would have a nontrivial central element and would be cyclic. Its normalizer is virtually cyclic, which is impossible. This also proves the centralizer assertion.

For dimension three let
$$
 L=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 R=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad
 A=L R^2 L^3 R^4 .
$$
This matrix is hyperbolic and no integral invertible matrix conjugates it to its inverse. Indeed in $\mathrm{PSL}_2(\mathbb Z)=C_2*C_3$ write $L=ST$ and $R=ST^{-1}$ where $S$ is inversion and $T=SL$ has order three. Positive words are cyclically reduced and conjugacy is cyclic permutation of their letters by the free product conjugacy theorem. Inversion reverses the cyclic word and exchanges the two letters. Passing to determinant $-1$ conjugators allows also exchange of the letters, by conjugation with the matrix swapping the two coordinates. Neither reversal is possible since the cyclic list of run lengths $(1,2,3,4)$ is inequivalent to its reverse.

Let $P$ be the mapping torus of an orientation-preserving genus-two surface diffeomorphism inducing $\operatorname{diag}(A,-I_2)$ on the two symplectic pairs. Mapping classes supported on the two one-holed tori give this action. Write $S_0$ for the fiber group. The Wang sequence gives $b_1(P)=1$ and an integral $e$ restricting to the orientation generator on the fiber. The quotient $\Pi\to\mathbb Z$ is the abelianization modulo torsion. Thus every endomorphism preserves $S_0$, with some exponent $m$ on the quotient.

If $\sigma^*e=t e$ with $t\ne0$, the restriction on the fiber has degree $t$ and is an automorphism on its group. Intertwining the monodromy up to inner automorphisms conjugates $\operatorname{diag}(A,-I_2)$ to its $m$-th power over the integers. Spectral radii give $|m|=1$. For $m=-1$ the rational hyperbolic summand must be preserved, and so must its full integral lattice. This would conjugate $A$ to $A^{-1}$. Hence $m=1$, the endomorphism of $\Pi$ is an automorphism, and the total degree is $mt=t$ by the fibration.

The centralizer in $\Pi$ of any finite-index subgroup of $S_0$ is trivial. An element centralizing it has conjugation acting trivially on rational $H_1(S_0)$ by transfer. No nonzero power of the monodromy does so, and the surface centralizer finishes the argument. A normal nilpotent subgroup of a finite-index subgroup of $\Pi$ intersects $S_0$ trivially by the surface case. It then centralizes the intersection of that finite-index subgroup with $S_0$, proving property 1.

## 3. Two four-dimensional bases

Take a closed oriented hyperbolic four-manifold with trivial full isometry group and Euler characteristic greater than two. Such manifolds follow from [Belolipetsky and Lubotzky, Theorem 1.1 and its proof](https://arxiv.org/abs/math/0406607). Their construction gives infinitely many torsion-free finite-index subgroups inside a fixed orientation-preserving lattice with the required normalizer quotient in the full isometry group. Indices are unbounded by finite generation. Gauss–Bonnet gives unbounded Euler characteristic. Thus $b_2>0$. By nondegeneracy of the intersection form one can choose an integral $e$ with $e^2\ne0$.

Pulling back the square gives $\deg\sigma=t^2$. For $t\ne0$, simplicial volume, the index bound and Hopficity as above imply a homotopy equivalence. Here residual finiteness follows from linearity. Mostow rigidity then makes the map homotopic to the identity, so $t=1$. Property 1 follows as for the surface.

For the variant use a product of two closed oriented hyperbolic surfaces with $e$ the sum of the two orientation generators pulled back to the product. Its square is nonzero, and this product has positive simplicial volume, for example by taking the cup product of the bounded hyperbolic area classes. Thus again $\deg\sigma=t^2=1$ when $t\ne0$, and the same group argument applies. Property 1 follows by projecting to each factor. Reversing both surface orientations sends $e$ to $-e$.

## 4. Products with hyperbolic manifolds of dimension at least three

Suppose a six-dimensional source $M$ is constructed as in [Degrees](Degrees.md). Its fundamental class in group homology is the sum of images of classes from extensions $G$ of the genus-two surface group by nilpotent groups. Let $W$ be a closed oriented hyperbolic $k$-manifold with $k\ge3$.

For any homomorphism $G\to\pi_1 W$, the nilpotent kernel of the surface projection has trivial or cyclic image. In the second case the entire image is virtually cyclic by normality and the two endpoints of that cyclic subgroup at infinity. In the first case the map factors through the surface group. Consequently the orientation class of $W$ pulls back to zero in rational degree $k$ on every such $G$.

For a map $M\times W\to N\times W$ of nonzero degree, the projection to $W$ has finite-index image on fundamental groups. Its two factor images commute, so one of them must be trivial by cyclic centralizers. If the projection factors up to homotopy through $M$, pull the two target orientation classes back and pair their product with $[M]\times[W]$. Both target factors are aspherical. This pairing therefore takes place in group homology, where it is zero on **each** of the classes just described times $[W]$. This contradicts nonzero degree. This step only uses the fundamental class decomposition. It requires no vanishing assertion about the entire cohomology of $M$.

The projection thus factors through $W$. The product degree is the degree on that factor times the degree of the restriction to $M$ followed by projection to $N$, by the Künneth formula. Products realize all such values. Thus
$$
 D(M\times W,N\times W)=D(M,N)D(W,W).
$$

For ordinary universality take $W$ with trivial isometry group, again by Belolipetsky and Lubotzky. Then $D(W,W)=\{0,1\}$. For symmetric universality take a closed oriented hyperbolic $W$ with a reflection. Indeed the form
$$
 -\sqrt{2}\,x_0^2+x_1^2+\cdots+x_k^2
$$
over $\mathbb Q(\sqrt2)$ is positive definite at the other real place and hence anisotropic. By the arithmetic lattice theorem and compactness criterion the integral orthogonal group preserving the chosen hyperboloid sheet gives a cocompact lattice. Take a finite-index torsion-free subgroup by Selberg's lemma, intersect with the orientation-preserving subgroup and take its normal core in the sheet-preserving lattice. Reflection in $x_1=0$ descends. Hence $D(W,W)=\{0,1,-1\}$. These arguments use the classical arithmetic group theorems of Borel and Harish-Chandra. For the general product criterion and its dimension limitation see [Ganz, Section 9](https://hexagonmath.org/pdf/2612.04005v1#page=40).