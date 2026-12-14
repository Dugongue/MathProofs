# Arbitrary smooth bundles and monodromy from small variations of Einstein metrics

*Written research argument pending independent verification. We use the relative moduli theorem [1] and the orthogonal and spin construction [2].*

## 1. The result

Let $f:M\to B$ be a smooth fibre bundle of connected closed smooth manifolds, meaning that the total space and base are connected and closed. The fibre may be disconnected. For a smooth family of metrics $g_b$ on $X$ and a principal bundle $P\to X$ let
$$
\mathcal I(g)=\{(b,[A]): b\in B,\ F_A^{+,g_b}=0\}
$$
use the full gauge group.

**Theorem.** There are a closed oriented four-manifold $X$ with $\pi_1(X)=\mathbb Z/2$, a principal $\mathrm{Spin}(2r)$-bundle $P$ and a smooth family $g_{\epsilon,b}$ of normalized Einstein metrics on $X$ with the following properties.

* $\operatorname{Ric}(g_{\epsilon,b})=-g_{\epsilon,b}$ for $0\le\epsilon\le\epsilon_0$. At zero the family is independent of $b$.
* For each $0<\epsilon\le\epsilon_0$, the projection of a compact connected component of $\mathcal I(g_{\epsilon,\cdot})$ to $B$ is isomorphic **as a smooth bundle over $B$** to $f$.
* At each $b$ its fibre is a union of compact Morse–Bott components of absolute Yang–Mills minima with stabilizer the center. The real index of the parametrized anti-self-duality problem can be made less than any prescribed negative number.

In particular, take any diffeomorphism of any connected closed smooth manifold and form its mapping torus. There is a loop of Einstein metrics which induces exactly this bundle of instantons, hence has the prescribed monodromy up to isotopy with a chosen identification of a fibre. The loop is contractible through Einstein metrics and can be taken arbitrarily close to a constant loop in the smooth topology. The contraction allows changes in the solution space at its centre. The assertion concerns bundle monodromy, without specifying a parallel transport law on the moduli.

The four-manifold, rank and central metric can depend on the bundle. We use special metrics with obstructed anti-self-dual equations. There is no claim of persistence for generic perturbations.

## 2. Encoding a bundle by linear equations on parameters

Embed $B$ smoothly in $\mathbb R^m$ by $i$, and let $\pi$ be the normal tubular projection to $B$. For $b\in B$ let $R_b$ be the orthogonal projection to the tangent space of the embedded base at $i(b)$. In a uniform small neighbourhood of the diagonal $y=i(b)$ the condition
$$
R_b(y-i(b))=0
$$
is equivalent to $\pi(y)=b$. At such a solution its differential in $y$ has kernel equal to the kernel of $d\pi_y$, since the local fibres of $\pi$ are open parts of the affine normal spaces.

Choose a smooth real projective model $W\subset\mathbf P^p$ of $M$ as in [3]. Approximate $i f$ in $C^1$ on $W(\mathbb R)$ by
$$
a=(P_1,\ldots,P_m)/Q,\qquad Q=(x_0^2+\cdots+x_p^2)^s,\qquad \deg P_j=2s .
$$
Such approximations follow as in [3, §2] by smooth extension from the embedding by $x_jx_k/\sum x_l^2$, Gaussian smoothing and polynomial approximation of the resulting entire functions. All maps
$$
f_t=\pi\big((1-t)i f+t a\big),\qquad 0\le t\le1,
$$
are submersions for a close enough approximation by compactness. In particular $f_1$ is smoothly isomorphic to $f$ over the given base. Indeed solve $d f_t(V_t)=-\partial_t f_t$ by smoothly chosen right inverses and integrate $V_t$ on $M$ to get a diffeomorphism $\psi$ with $f_1\psi=f$.

Use algebraic parameters $(R,c)$ consisting of an arbitrary $m$-by-$m$ matrix and a column of length $m$. Write $P(x)$ for the column of numerators just in this section. Use the projective family
$$
\mathcal T=\{(x,R,c)\in W\times\mathbb A^{m^2+m}: R P(x)-c Q(x)=0\}.
\tag{1}
$$
The central fibre is all of $W$. Along the smooth real parameter map
$$
\lambda(\epsilon,b)=(\epsilon R_b,\epsilon R_b i(b))
\tag{2}
$$
for $\epsilon>0$, the graph of $f_1$ is an open and closed part of the real incidence. Indeed it lies in the neighbourhood of the diagonal above, where the equations reduce exactly to $b=\pi(a(x))$, and it is compact. Other solutions at distant base points are harmless.

At each point of the graph, the tangent space of the **complex scheme fibre** of (1) at fixed parameters is the complexification of $\ker d(f_1)_x$. To see this, $Q(x)\ne0$ and the real linearized equations are $R_b\, da_x=0$, which have precisely that kernel. The complex Jacobian is the complexification of the real one. In fact $\dim B$ independent equations suffice at fixed $b$ by taking independent rows of $R_b$, and their differentials are independent at a solution since $f_1$ is submersive. The ambient equations (1) allow the smooth base $B$ to be used without choosing any global framing of its tangent bundle.


## 3. A single smooth family of spin bundles

We give the checks required to combine [1] and [2]. Apply [1] over a neighbourhood of the zero parameter to the complexification of (1), using real equations as in [3]. This gives a smooth family of simply connected surfaces $S_z$, where $z=(R,c)$, with a relative universal family $E_{z,x}$ of stable bundles on the part of the moduli identified with $\mathcal T$. At $z=0$ take one auxiliary equation of even degree strictly positive on the real unit sphere, so conjugation is free. In the construction of [1] this equation is fixed, hence the nearby surfaces have free conjugation at real parameters too. Write $K_{S_z}=e h$ in terms of the relative hyperplane class, with $e>0$, and let $c_1(E_{z,x})=k h$.

We may ensure that the rank $r$ is divisible by four and $k$ is even. In [1] the original moving hypersurface degree can be any sufficiently large integer, so take it divisible by $2^{u+1}$ with $2^u$ larger than the projective ambient dimension. Every initial sheaf is the ideal of a line. The twist congruences in [2, §7] therefore apply to the whole family. The hyperplane class and the powers giving the fibre determinants are identified on every surface since the final surfaces avoid the lines by [1].

For the simultaneous lift we need a real square root of the family determinant along the graph, including around loops in $M$. It suffices to obtain it at $\epsilon=0$. On that fibre the universal line is embedded using $\mathcal O(2,2,1)$ on the product of the ambient space of $W$, the compactified parameter space and the ruling line. Its hyperplane bundle thus pulls back to $\mathcal O_W(2)\boxtimes\mathcal O(1)$ at the zero parameter, up to a constant real line. The calculation of [2, §7] gives the determinant on $S_0\times W$ as a hyperplane power with exponent $k$ times an even power of $\mathcal O_W(1)$, over the reals. This is a square with its real structure.

Now take the product of each $S_z$ with the two fixed auxiliary surfaces of [2, §3], twist by $\mathcal O(a',b')$ on those factors with $a'>0>b'$ and $a'+b'=-k$, and take four successive cuts of high multiples of the product canonical class. The resulting surfaces are denoted by $\Sigma_z$ and the bundles by $V_{z,x}$. The cuts can be chosen real and relative: the canonical classes are fixed exterior products of hyperplane powers, so sufficiently high sections chosen at the centre extend locally by Serre vanishing and base change. At each step choose the section at the centre, extend it and shrink around the centre to retain smoothness. The restriction, cohomology and stability bounds are imposed there on the bounded family and on pairs as in [2]. They persist after shrinking by openness and properness of $\mathcal T$ and its relative square over the parameters. Slope zero holds by the numerical calculation of [2] on each fibre. In particular for each $z$ the bundles remain pairwise nonisomorphic with a common nonzero rational first Chern class, and
$$
H^1(\Sigma_z,\Lambda^2 V_{z,x})=
H^1(\Sigma_z,\Lambda^2 V_{z,x}^\vee)=0,\qquad
T_x\mathcal T_z\simeq H^1(\Sigma_z,\operatorname{End} V_{z,x}).
\tag{3}
$$
The last map is the fibrewise Kodaira–Spencer map. It is an isomorphism initially by the scheme comparison of [1], and afterwards by Künneth and the restriction isomorphisms on $H^1$. The added determinant powers $ra',rb'$ are even.

Work over a small real parameter ball. By invariant horizontal transport identify all $\Sigma_z$ differentiably with the same $\Sigma$ carrying the same free involution $\tau$. The normalized negative Kähler–Einstein metrics vary smoothly and are invariant under conjugation [3, §3]. In brief the scalar potential equation has invertible linearization, the nonpositive Laplacian minus the identity. Uniqueness gives invariance. The quotient is a fixed oriented four-manifold $X$ with fundamental group of order two, and pulling the metrics back by (2) gives $g_{\epsilon,b}$ as claimed. The entire family stays in the ball for all sufficiently small $\epsilon$ by compactness.

Restrict the family $V$ to
$$
(x,\epsilon)\longmapsto \big(\lambda(\epsilon,f_1(x)),x\big),\qquad
(x,\epsilon)\in M\times[0,\epsilon_0].
$$
The real determinant square root at the centre extends smoothly and equivariantly by transport in the $\epsilon$ direction, using an invariant connection on the determinant. Thus the frame construction of [2, §7] gives a family of spin lifts over $X\times M\times[0,\epsilon_0]$. Explicitly the lift of unitary frames uses the square root of their determinant, and the spin lift of complex conjugation squares to one since $4\mid r$. This produces a common differentiable isomorphism type $P$ by connectedness. The slope-zero Hermite–Einstein connections descend and lift uniquely as in [2], varying smoothly in local identifications by the implicit function theorem as in [3]. No global choice of gauge on $M$ is necessary.

## 4. The full component

Fix $0<\epsilon\le\epsilon_0$. We have a smooth map in local gauge slices
$$
j:M\to\mathcal I(g_{\epsilon,\cdot}),\qquad
x\longmapsto(f_1(x),[A_x]).
$$
At any fixed base point the real isometry and stabilizer argument of [2, §§4 and 7] applies verbatim. The complexification on the double cover splits as the stable bundle and its dual, distinguished by their nonzero opposite first Chern classes. This gives injectivity of $j$ and stabilizer exactly the center downstairs.

Let $h=\dim M-\dim B$. The kernel of the fixed-metric anti-self-duality operator in the slice has dimension at most $h$. In fact the Kähler identities on the cover inject this kernel into the fixed real part of the first cohomology of the complexified orthogonal Lie algebra. By (3) the exterior terms vanish, and the remaining real space is $\ker d(f_1)_x$, by the tangent calculation in §2. The derivative of the family on this vertical tangent space is injective, since it induces the isomorphism (3) on taking the $(0,1)$ class. This proves equality, and the fixed-metric slice and energy arguments of [2, §§5–6] give the Morse–Bott conclusion on each fibre. Compactness of the fibre and injectivity show that it is identified with a union of whole components.

For the parametrized operator, the kernel has dimension at most $h+\dim B$ by projection to parameter directions. The derivative of $j$ is injective since a vector in its kernel must be vertical and the vertical derivative is injective. Hence this derivative identifies $T_x M$ with the parametrized kernel. Projecting the Fredholm equation in the slice to the range of its linearization gives a smooth local graph over that kernel by the implicit function theorem. The inverse function theorem says $j$ fills that graph near the point. This proves openness and smoothness of the component. The gauge quotient is Hausdorff, so the image is closed by compactness and is a single component by connectedness. Composing with $\psi$ from §2 gives the asserted bundle isomorphism over $B$.

Finally the last cutting degree at the centre can be taken sufficiently large to make the index less than the required bound minus $\dim B$ by [2, §6]. The index stays constant in the fixed differentiable family and adding parameters increases it by $\dim B$. All subsequent shrinkings still allow a positive $\epsilon_0$. This proves the theorem.

## References

1. *Every projective morphism in a linear system of surfaces*, companion manuscript.
2. *Every closed manifold as a component of Yang–Mills minima for a simply connected compact group*, companion manuscript.
3. *Prescribing the projection of a family of instantons to the metric parameters*, companion manuscript.
