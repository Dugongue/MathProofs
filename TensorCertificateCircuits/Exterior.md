# Multiplication bounds for equations separating explicit exterior points

Work over $\mathbb C$ with division-free circuits, free affine combinations, arbitrary reuse and binary nonscalar products. We bound the cost of **every single polynomial** vanishing on a given variety and nonzero at the specified point. The bounds hold for coefficientwise limits of circuits computing the separator.

## A matrix restriction lemma

Suppose an affine map $\phi$ from all $k$-square matrices, or all symmetric $k$-square matrices, carries every singular matrix into a variety $V$, while $\phi(I)$ lies outside. Take $k\ge2$. For any separator put $p=P\circ\phi$. Write $b=k^2$ or $k(k+1)/2$ respectively.

Then $\deg P\ge k$ and $\mu(P)\ge\lceil b/2\rceil$. Indeed the restriction to diagonal matrices vanishes whenever a diagonal coordinate is zero but is nonzero at identity. This gives the degree bound.

No nonzero direction $D$ makes the directional derivative of $p$ constant. Such a constant would be zero because $p$ vanishes on all rank-one lines through zero and rank-one matrices span the respective spaces. For generic invertible $A$ the line $A+tD$ meets the singular locus since the linear coefficient of its determinant is $\det(A)\operatorname{tr}(A^{-1}D)$, generically nonzero by the nondegenerate trace pairing in either space. A zero directional derivative would force $p$ to vanish at generic $A$. Thus all partials are independent modulo constants. The [direction count](Pencils.md) gives $2\mu(P)\ge b$, including for limits since affine restriction preserves the circuit bound and partial rank is bounded by closed minor conditions.

## A secant variety

Take the cone of border rank at most $k-1$ in any three-way space with first two dimensions at least $k$. Use $\phi(A)=A\otimes e_1$ in a fixed block. Singular matrices give exact lists of length at most $k-1$, whereas identity has a flattening of rank $k$. Thus every separator of this point costs at least $\lceil k^2/2\rceil$ multiplications. The relevant flattening minor attains the degree bound.

## The determinant orbit closure

For $d\ge3$ put $k=2d-1$. Let $V$ be the affine closure of the general linear orbit of the size-$d$ determinant among degree-$d$ forms in $d^2$ variables. Use independent coordinates $z,w,x_1,\ldots,x_k$ and ignore the rest. For symmetric $A$ set
$$
 \phi(A)=wz^{d-1}+z^{d-2}x^{\mathsf T}Ax.
$$
The inverse image of $V$ is precisely the singular locus.

If $A$ is singular, diagonalizing and pairing squares over $\mathbb C$ expresses its quadratic form as $-a^{\mathsf T}b$ for columns of linear forms of length $d-1$. Thus
$$
 \phi(A)=\det\begin{pmatrix}w&a^{\mathsf T}\\ b&z I_{d-1}\end{pmatrix}.
$$
Every linear substitution is a limit of invertible ones.

Conversely at a smooth zero of a determinant of linear forms the tangent Hessian has rank at most $2(d-1)$. Indeed the matrix there has rank $d-1$ by the nonvanishing differential. Constant row and column operations reduce it to $\operatorname{diag}(I_{d-1},0)$. On tangent increments the bottom right entry is zero. The quadratic term is minus the pairing of the last row and column increments up to a nonzero scalar.

This estimate persists at the point $z=1,w=x=0$ with unused coordinates zero for any $\phi(A)$ in the orbit closure. A complex algebraic group orbit is constructible, so its Euclidean and Zariski closures agree by Euclidean density of nonempty Zariski open sets in irreducible complex varieties. Take convergent orbit forms. The limiting derivative in $w$ is one. The implicit function theorem with coefficients as parameters gives nearby smooth zeros by varying $w$ alone. Bases of tangent hyperplanes vary continuously by solving for the $w$ increment. Rank bounds pass to limits by minors. The $x$ directions are tangent and have Hessian $2A$. Thus $A$ is singular. This uses the classical differential obstruction, compare [Landsberg, Manivel and Ressayre](https://arxiv.org/abs/1004.4802).

Hence every separator of $\phi(I)$ from the determinant orbit closure has degree at least $2d-1$ and costs at least $\lceil d(2d-1)/2\rceil$ nonscalar products. These examples concern genuine exterior points. They give polynomial bounds from independent coordinates on test slices, with no claim about the padded permanent.
