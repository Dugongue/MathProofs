# Relative q-tameness via barycenters in local Euclidean cones

**Theorem.** Let $X$ be a compact length space and let $Y$ be a compact locally $\mathrm{CAT}(K)$ length space. Let $A\subset X$ be closed and fix a continuous map $g\colon A\to Y$. Give the space $M_L$ of $L$-Lipschitz extensions of $g$ the uniform topology. For each $L\ge 0$ and $\eta>0$, the inclusion $M_L\to M_{L+\eta}$ factors up to homotopy through a finite simplicial complex. In particular its homology image is finite-dimensional over every field and finitely generated over every Noetherian coefficient ring. The factorization and homotopy retain the prescribed values on $A$.

This extends the q-tameness assertion of Block–Manin–Weinberger, Theorem 2.6 in arXiv v2, to relative mapping spaces and arbitrary compact length sources. It also supplies a replacement for the simplex interpolation step in Lemma 2.7, which fails even for scalar maps. The assertion about arbitrary coefficient rings in Theorem 2.6 has a counterexample below. [Block–Manin–Weinberger, arXiv v2, §2.4](https://arxiv.org/html/2505.16907v2#S2.SS4)

## Concentrated barycenters

Increase the comparison curvature to a positive value if necessary and rescale to curvature 1. There is a uniform $\rho>0$ such that every closed $\rho$-ball, with its ambient metric, is complete and $\mathrm{CAT}(1)$. For detail, cover $Y$ by finitely many smaller balls $B(c,a)$ with $B(c,8a)$ contained in a local $\mathrm{CAT}(1)$ neighborhood and $a<\pi/16$. Choose $\rho$ smaller than all the $a$. For a center in $B(c,a)$, points in its $\rho$-ball have ambient distances at most $2a$, and paths approaching their ambient distance stay within $B(c,8a)$ by the buffer. The local intrinsic and ambient distances therefore coincide for these points. The small local ball is convex, so the restricted ambient ball is $\mathrm{CAT}(1)$. Completeness follows from compactness.

Suppose $y_1,\ldots,y_n$ lie in a ball of radius $r$ about $c$, with $4r<\rho$ and $4r<\pi/2$. For probability weights $t_i$ consider
$$
F(z)=\sum_i t_i\cos\bigl(\min(\pi,d_Y(z,y_i))\bigr).
$$
This continuous function attains its maximum on $Y$. Its value at $c$ is at least $\cos r$, and every point outside the $2r$-ball gives a smaller value. The Euclidean metric cone over the closed $4r$-ball about $c$ is complete and $\mathrm{CAT}(0)$. The energy of the probability measure supported at the radial-unit lifts $(1,y_i)$, evaluated at $(s,z)$, is
$$
1+s^2-2sF(z).
$$
Minimizing in $s\ge 0$ gives $s=\max(0,F(z))$. The maximum of $F$ is positive and occurs within the ball used for the cone. Uniqueness of the $\mathrm{CAT}(0)$ barycenter therefore yields a unique maximizer $m(t;y_i)$ of $F$ with cone radius $F(m)\ge\cos r$. Compactness and uniqueness give continuity with respect to the weights and inputs on this clustered domain, including faces with zero weights. The objective gives the same maximizer for all valid choices of center. [Bridson–Haefliger, II.3, Euclidean cone theorem](https://www.maths.ed.ac.uk/~v1ranick/papers/bridsonhaefligerx.pdf#page=213)

Consider tuples $y_i,y'_i$ lying in a common $r$-ball and the same weights $t_i$. Applying the $W_1$ contraction theorem for $\mathrm{CAT}(0)$ barycenters with the pairing $y_i\leftrightarrow y'_i$ gives a bound of
$$
\sum_i t_i\,2\sin\bigl(d_Y(y_i,y'_i)/2\bigr)
\le \max_i d_Y(y_i,y'_i)
$$
on the distance of their cone barycenters. Write $\theta\le 4r$ for the angular distance of the outputs and $a,b\ge\cos r$ for their radial distances. Their squared cone distance is $(a-b)^2+4ab\sin^2(\theta/2)$. Because $\sin u/u$ decreases on $(0,\pi)$, the angular distance is at most $\kappa(r)$ times the cone distance, where
$$
\kappa(r)=\frac{2r}{\cos r\sin(2r)}\longrightarrow 1.
$$
The resulting estimate is uniform in the number of inputs and the weights. [Sturm, Theorem 6.3](https://publish.illinois.edu/ymb/files/2020/04/Sturm-2003-Probability-measures-on-metric-spaces-of-nonpositi.pdf)

## Finite factorization relative to the boundary

Arzelà–Ascoli makes $M_L$ compact, since the condition on $A$ and the $L$-Lipschitz bound are uniform-closed. Use the empty complex if $M_L$ is empty. Otherwise choose $r$ as above with $\kappa(r)L\le L+\eta$. Choose a finite $r/4$-net $f_i\in M_L$ and form the nerve of the relative open $r/2$-balls around these maps. Map $f$ to its nerve coordinate $\Phi(f)$ by normalizing the weights $\max(0,r/2-d_\infty(f,f_i))$.

For a point $(t_i)$ of a nerve simplex let $\Psi(t_i)(x)=m(t_i;f_i(x))$. The simplex has a witness $f_*$ in the intersection of the relevant balls. All its inputs at $x$ lie within $r/2$ of $f_*(x)$. For nearby $x,x'$, both sets of inputs lie in the $r$-ball about $f_*(x)$ by continuity and the $L$-Lipschitz bound. The barycenter inequality gives
$$
d_Y(\Psi(t_i)(x),\Psi(t_i)(x'))\le \kappa(r)L\,d_X(x,x').
$$
Taking lengths along paths globalizes this bound. Continuity, face compatibility, and compactness of $X$ give $\Psi$ continuous into the uniform topology. At points of $A$, every input equals $g(x)$, so the output equals $g(x)$.

Join inclusion to $\Psi\Phi$ by the same formula with the input $f$ of weight $1-u$ and the center inputs of weights $u\Phi(f)_i$. The center inputs lie within $r/2$ of $f$ in uniform distance, so the same metric argument works throughout the homotopy. For continuity at a zero weight one can compare the intrinsic objectives, which are defined for every tuple and converge uniformly, using uniqueness among the positive inputs at each parameter. This gives the required relative finite factorization. The homology image is a quotient of a submodule of the homology of a finite simplicial complex. The Noetherian property implies the claimed finite generation.

## Audit of the arXiv v2 interpolation and coefficient statements

**Interpolation.** Let the source be a closed Euclidean triangle. In any finite simplicial subdivision choose a nondegenerate triangle. On the projective circle of unoriented directions, its three edge directions leave a gap of length at least $\pi/3$. Let $u$ be the unit direction at the middle of the gap. Its absolute inner product with every unit edge direction is at most $\sqrt{3}/2$. Divide the linear functional $u\cdot x$ by the maximum of these absolute inner products. The restriction to the triangle's three vertices is 1-Lipschitz, while its affine extension on that triangle has Lipschitz constant at least $2/\sqrt{3}$. Translate the three values, extend by the minimum of the three Lipschitz cones, and clip into a fixed interval longer than the diameter of the original source. This gives a global 1-Lipschitz scalar map with the same three values.

Take the target to be that interval with any finite subdivision. At all source vertices the sample values satisfy the defining conditions of the space $D$ in Lemma 2.7, since the distance between target simplices containing two sample values is at most the distance between those values. Successive geodesic interpolation into an interval is the affine interpolant, so it violates the claimed $1+\varepsilon$ bound whenever $\varepsilon<2/\sqrt{3}-1$. The construction works for every choice of source refinement. For a single right isosceles triangle the values $0,1,1$, with $0$ at the right-angle vertex, give the simpler factor $\sqrt{2}$. [Block–Manin–Weinberger, Lemma 2.7](https://arxiv.org/html/2505.16907v2#S2.SS4)

**Coefficient ring.** Let $V=\bigoplus_{\mathbb N}\mathbb F_2$ and $R=\mathbb Z\ltimes V$ with square-zero multiplication $(m,v)(n,w)=(mn,mw+nv)$. Then $\operatorname{Ann}_R(2)=0\oplus V$ is not finitely generated, since the $R$-action on it factors through $\mathbb F_2$. Take $X$ to be a point and $Y=\mathbb{R}P^2$ with its round quotient metric. Every sublevel is $Y$, the maps between levels are identities, and the degree two cellular boundary is multiplication by $2$. Thus the degree two persistent image is $\operatorname{Ann}_R(2)$. This gives a counterexample to finite generation over every coefficient ring in Theorem 2.6.

## Verification status

The theorem, proof, and counterexamples are written mathematics. They have no Lean certification in this report.
