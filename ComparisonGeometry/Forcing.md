# The exact dimension cost of forcing an algebraic shape

Use the [comparison conventions and inner product test](README.md). A certificate for a labeled target consists of a finite record on the target labels and any finite number of auxiliary labels. Every drawing satisfying it must induce the target up to similarity. Its cost is the largest dimension of any such drawing, counting the auxiliaries. Competitors have no dimension constraint.

## Theorem 1. Classification and optimal cost

Let $G$ be the Gram matrix of the target after sending the first label to zero and the second to a unit vector. Let $d=\operatorname{rank}G\ge1$.

* A certificate exists exactly when the entries of $G$ are real algebraic.
* In that case put $K=\mathbb Q(G_{ij})$. For $d=1$ the minimum is one for rational $G$ and two otherwise. For $d\ge2$ the minimum cost is $d$ if the inclusion is the only real embedding $\sigma$ of $K$ for which $\sigma G$ is positive semidefinite. For $d\ge2$ with multiple such embeddings the minimum is $d+1$.
* Ties alone attain the minimum $m$, with at most $m[K : \mathbb Q]$ auxiliary labels. The whole enlarged drawing is unique up to similarity.

The empty and one-point shapes need no certificates. Changing the normalizing pair rescales by a positive squared distance at every positive semidefinite embedding, since a nonzero field element cannot become zero.

### Necessity and the role of strict signs

The existence of an enlarged normalized Gram matrix is expressed by rational polynomial conditions, using principal minors for positivity. By the real closed field transfer principle, a feasible system has a solution in the field of real algebraic numbers. Restricting gives the algebraicity assertion.

Suppose the certificate has cost $d$. Write $H$ for one enlarged normalized solution. **Even after dropping every strict comparison, the normalized solution is unique.** Indeed, mix $H$ with a small positive proportion of any normalized positive semidefinite solution $H'$ of just the ties. All strict signs and label separations survive. The target block must remain $G$, so the same block of $H'$ equals $G$. The mixture has rank at most $d$, and its kernel is $\ker H\cap\ker H'$. Hence $\ker H\subseteq\ker H'$. Each extra position in $H$ is a linear combination of a fixed target basis. The corresponding dependencies persist in $H'$, forcing every entry to agree.

Consequently $E=\mathbb Q(H_{ij})$ is a number field containing $K$. Choose a nonsingular target principal block $B$ of size $d$. Writing the spanning coordinates using $B^{-1}$ gives $H=C^TBC$ over $E$. Every real embedding of $E$ above a positive semidefinite embedding of $K$ therefore yields another normalized positive semidefinite solution of all ties. Uniqueness makes this embedding the identity on $E$.

Over the given inclusion of $K$ there is just one real extension. The other complex extensions occur in conjugate pairs, so $[E:K]$ is odd. Every real embedding of $K$ then has at least one real extension to $E$. This excludes a second positive semidefinite embedding of $K$, as required.

There is an additional obstruction in dimension one. Fix coordinates $0,1$ on the line in a realizing drawing. Each tie is equality of two squared rational linear displacements and factors as a product of two linear forms. Choose a vanishing factor from each tie. The resulting rational affine solution space has rational points dense by row reduction. Separation and strict comparisons persist nearby. Thus a rational drawing exists on the line, forcing rational target coordinates.

### Construction

Orthogonalize a basis of target displacements starting with the unit vector, without normalizing subsequent vectors. The squared lengths $h_1=1,h_2,\ldots,h_d$ and all target coordinates in this basis belong to $K$ by the projection formula. At each real embedding the transformed Gram matrix is positive semidefinite exactly when all transformed $h_j$ are positive. Indeed the coordinate matrix contains an invertible basis minor, and none of the $h_j$ vanish.

Choose a primitive element $\alpha>1$ for $K$, translating by an integer if necessary. Put $r=[K : \mathbb Q]$, let $f$ be its minimal polynomial and identify $K$ with $\mathbb Q[t]/(f)$. Write $T$ for the rational matrix of multiplication by $t$ in the power basis. If a second positive semidefinite embedding exists or if $d=1$ and $r>1$, append $h_{d+1}=(t-a)(b-t)$ for rationals $a<\alpha<b$ separating $\alpha$ from every other real root, with no endpoint a root. Otherwise append nothing. In either case the sole real root at which all $m$ weights are positive is $\alpha$.

Introduce $m$ blocks of $r$ labels relative to the target origin. The labels in block $j$ give the images of the power basis under a rational linear map $U_j$ into the drawing space. Let $B_j(x,y)=\langle U_j(x),U_j(y)\rangle$. Impose pairwise orthogonality between blocks and the identities

$$
 B_1(Tx,y)=B_1(x,Ty),\qquad
 B_j(x,y)=B_1(h_j x,y)\quad (j>1).
$$

Here and below multiplication inside $K$ uses its rational structure constants. Testing basis pairs suffices. For the second identity use the single tie

$$
 U_j(x)+U_1(h_jx)\ \perp\ U_j(y)-U_1(y).
$$

For the first identity, if $r=1$ it is automatic. Otherwise the construction always has a second block. Use

$$
 U_1(Tx)+U_2(h_2^{-1}x)\ \perp\ U_1(y)-U_2(Ty).
$$

By the already imposed formula for $B_2$, this is exactly the required identity. This step explains why the line needs separate treatment.

Extend the coefficient space to $\mathbb R^r$ and all maps real-linearly. The kernel of $U_1$ is invariant under $T$ by the first identity. On the quotient, $T$ is self-adjoint for the positive definite form induced by $B_1$ and satisfies $f(T)=0$. Each eigenvalue $\lambda$ is a real root, and on its eigenspace the forms $B_j$ are $h_j(\lambda)$ times $B_1$. Here $B_j$ descend because $B_j(x,y)=B_1(h_j x,y)$ and the kernel is invariant. Positivity rules out all eigenvalues except $\alpha$. The quotient is nonzero by separation from the origin. Thus $T$ acts there as $\alpha$, and cyclicity of $1$ gives

$$
 U_j(x)=x(\alpha)u_j,\qquad u_j=U_j(1),\qquad
 \|u_j\|^2=h_j(\alpha)\|u_1\|^2.
$$

For $j>1$ the vector identity follows by taking the squared norm of the difference using the formula for $B_j$. The $u_j$ are mutually orthogonal.

If the coordinates of target label $i$ are $c_{ij}\in K$, force its displacement by a zero test to equal $L\sum_{j=1}^d U_j(c_{ij})$. Choose a positive integer $L$ so large that every nonzero target position in this model lies beyond every auxiliary radius. This comparison of radii is independent of the common scale. The auxiliary positions are distinct since they lie on orthogonal rays at successive powers of $\alpha>1$. Taking orthogonal vectors of the prescribed lengths realizes all ties. Conversely the identities determine every inner product up to scale. This proves the theorem.

## Corollary 2. Lengths and examples

The positive ratios of distances between labels that can be forced by finite records are precisely the positive algebraic numbers. Necessity follows from real closed field transfer even without a unique shape. For sufficiency use a collinear triple $0,1,\alpha$, reusing the same segment for ratio one.

For $d\ge2$, adjoin $\sqrt2\,e_1$ to the origin and the standard basis. Both conjugate Gram matrices are positive semidefinite, so cost $d+1$ is necessary. Replacing the coefficient by $\sqrt[3]2$ gives cost $d$. A different way to have cost $d$ is to take orthogonal basis vectors of squared lengths $1,\sqrt2$ in the plane. The other embedding makes a squared length negative.

## Proposition 3. Rational targets without auxiliaries

For a rational normalized Gram matrix on $n$ labels, at most

$$
 (n-1-d)+d(d+1)/2-1
$$

ties on these labels suffice. The bound is exact for lines and affinely independent sets, even allowing strict answers in addition to the counted ties.

Indeed use one zero test for each of the $n-1-d$ rational dependencies expressing the remaining displacements in a chosen basis. Orthogonalize that basis as above, with first vector $b_1$ a unit after normalization. Require pairwise orthogonality and, for $j>1$,

$$
 b_j+b_1\ \perp\ b_j-h_j b_1.
$$

These force exactly the prescribed lengths. For two labels no test is needed. In the affinely independent case positive definiteness is open, so uniqueness needs at least the dimension of the normalized symmetric matrix space in linear equalities. On a line fix $0,1$ and choose a vanishing factor per tie as in the necessity proof. Fewer than $n-2$ ties leave a positive-dimensional affine space through the target, and nearby points preserve separation and strict signs.

