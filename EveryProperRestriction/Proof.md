# Rational sections over every proper subvariety and undecidability over the whole base

**Research note.** This is a written proof proposal. It has not undergone independent review or formal verification and carries no priority claim.

## Theorem

Fix $n\ge2$ and put $B=(\mathbb P^1)^n$ over an algebraically closed field $k$ of characteristic zero. Write $t_1,\ldots,t_n$ for the affine coordinates. For each computably enumerable set $A$ there are fixed $N,d$ and a computable sequence of closed families
$$
\mathcal X_j\subset B\times\mathbb P^N
$$
defined over $\mathbb Q$, with the following properties.

* The generic fibre is a smooth geometrically integral hypersurface of degree $d$ with ample canonical bundle and closed points of degrees two and three.
* For every scheme point $x\in B$ other than the generic point there is a relative line in $\mathcal X_j$ over the henselization of $\mathcal O_{B,x}$. Thus there is a rational section of the relative scheme of lines over **every proper integral closed subvariety** of $B$. The same holds for $\mathcal X_j$ itself. In particular there are lines over all the completed local rings at nongeneric points.
* A rational section of $\mathcal X_j\to B$ exists exactly when $j\in A$, and the same is true for a rational section of its relative scheme of lines.

The sequence works after any extension of algebraically closed constant fields of characteristic zero. The second assertion applies also to subvarieties appearing only after extension. Taking $A$ computably enumerable complete makes section existence undecidable even under these simultaneous local and restriction promises. The smoothness requirement is on the generic fibre. One may restrict each family to the dense open of smooth hypersurface fibres.

The theorem concerns rational sections, with no compatibility required between sections on different proper subvarieties. A common rationally connected subfamily in this construction is consistent with the results of Graber–Harris–Mazur–Starr [G] on sections over curves.

## Proof

Let $K=k(t_1,\ldots,t_n)$. Take the projective witnesses $Y_j$ of *Everywhere locally soluble smooth hypersurfaces over complex surface fields* [S], in the rational surface case with $s=t_1,t=t_2$. Their equations have bounded degrees in the projective coordinates and coefficients in $\mathbb Q(t_1,t_2)$. We have
$$
Y_j(K)\ne\varnothing\iff j\in A.
$$
Indeed a point over the purely transcendental extension specializes to a point over $k(t_1,t_2)$ by evaluating the remaining coordinates on a nonempty open over this infinite field.

Choose rational constants $a_{ih},b_{ih}$ for $0\le i\le n$ and $1\le h\le n$ so that for each fixed $h$ the $2(n+1)$ constants are distinct. Put
$$
u_{ih}=\frac{t_h-a_{ih}}{t_h-b_{ih}} .
$$
For each $i$ use the quadric
$$
Q_i:\qquad
\sum_{\epsilon\in\{0,1\}^n}
\left(\prod_{h=1}^n u_{ih}^{\epsilon_h}\right) X_\epsilon^2=0.
$$

Each $Q_i$ is anisotropic over $K$. Its coefficients are squarefree monomials in independent rational coordinates $u_{i1},\ldots,u_{in}$. Embed $K$ into the iterated Laurent series field in these coordinates. Inductively the form in $h$ variables is an orthogonal sum of the previous form and $u_{ih}$ times the previous form on a second block of variables. For a nonzero block the previous form takes a value of even $u_{ih}$-order by scaling and anisotropy over the residue field. The two blocks therefore cannot cancel. The induction starts with a single square.

Nevertheless at any nongeneric $x\in B$ some $Q_i$ extends to a smooth quadric with a point over $\mathcal O_{B,x}^{h}$, where the superscript denotes henselization. For each coordinate $h$, at most one index $i$ has $u_{ih}$ noninvertible or undefined at $x$, by the distinctness of the zeros and poles. At infinity the ratio is a unit. Thus one of the $n+1$ indices gives only unit coefficients. The residue field $\kappa(x)$ has transcendence degree at most $n-1$ over $k$. The Tsen–Lang theorem implies that a quadratic form in more than $2^{n-1}$ variables has a nonzero isotropic vector over this field. Our form has $2^n$ variables and nonzero reduced coefficients. The resulting smooth residue point lifts by Hensel's lemma.

For index one add the degree-three point $z^3=t_1$ over $K$. The valuation at $t_1=0$ proves irreducibility. On $Q_0$ a point of degree two is obtained by keeping just the coordinates for $1$ and $u_{01}$ in the diagonal form. Take the disjoint union of $Y_j$, the $n+1$ quadrics and the degree-three point, multiply by a projective line, and embed by disjoint coordinate spaces and the Segre map with the line. Use fixed coordinates for each quadric so its embedding is independent of $t_1,\ldots,t_n$. Call the result $S_j$.

Apply [T, Section 4] over $\mathbb Q(t_1,\ldots,t_{n-1})(t_n)$ with degree bound one, extending constants to $k(t_1,\ldots,t_{n-1})$. Its uniformity in coefficient degrees gives a fixed ambient dimension and fixed hypersurface degree. We obtain a smooth hypersurface $H_j$ containing $S_j$ with exactly its $K$-points. Hence existence of a point or line is equivalent to $j\in A$. Both questions are exactly the rational section questions on taking scheme-theoretic closure in $B\times\mathbb P^N$. The closure is computable by clearing denominators and saturation, and the two closed points persist.

For the local assertion take the index $i$ found at $x$. Over the open neighbourhood where the coefficients are units, the smooth quadric times the ruling line is flat over the base. Its fixed embedding therefore factors through the closure $\mathcal X_j$ because the generic fibre does. Indeed the pullback of any local equation vanishes after passage to the fraction field and flatness excludes torsion. The Hensel lift gives the required line over the henselized local ring. Base change gives lines over the completion, and reduction gives a line over the residue field itself, which is the function field of the closure of $x$. This proves every assertion.

## References

* [G] T. Graber, J. Harris, B. Mazur and J. Starr, [Rational connectivity and sections of families over curves](https://arxiv.org/abs/math/0210225).
* [S] *Everywhere locally soluble smooth hypersurfaces over complex surface fields*, accompanying note, the projective multiplication test over the rational surface.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, Section 4.
* [TL] S. Lang, *On quasi algebraic closure*, Annals of Mathematics 55 (1952), 373–390.
