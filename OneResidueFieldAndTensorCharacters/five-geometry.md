# Quadratic degree for orientation on algebras with radical cube zero

Over $F=\mathbb F_3$, we construct connected split basic algebras $C_X$ of dimension $12n+45$ for odd $n\ge5$, depending affinely on $X\in F^{n\times n}$. Their radical satisfies $J^3=0\ne J^2$ and there are six simple factors. They satisfy
$$
-1\in\det\operatorname{Aut}(C_X)\quad\Longleftrightarrow\quad X\ne0.
$$
Thus the determinant bit has reduced polynomial degree exactly $2n^2$ on this family, even with an explicit ordinary isomorphism to a fixed orientation twist. The same lower bound applies to polynomial special-linear invariants separating that twist at $X=0$.

## A matrix extension

Use four arrows from a source to a target. Write $D$ for the upper shift of size $n$ and $E=D^t$. Their joint centralizer is scalar, since the shifts generate all matrix units using $I-DE$ and its translates. Define two representations with arrows indexed from zero:
$$
A_0=[D\ E\ 0],\qquad A_i=-\operatorname{pr}_i\ (1\le i\le3),
\qquad
B_0=[-D\ {-}E\ X]^t_{\rm blocks},\qquad B_i=\operatorname{in}_i.
$$
Here $B_0$ stacks the three displayed blocks vertically without transposing their entries. The projections and inclusions use three consecutive blocks of size $n$. Each representation has only scalar endomorphisms. Indeed the last three arrows force a repeated diagonal action on the larger space, and the first forces commutation with both shifts. Every morphism from $A$ to $B$ vanishes since its target map has image contained in each of the three disjoint inclusion images by surjectivity of the projections, and its source map then vanishes.

Take $M_i=\begin{pmatrix}A_i&Z_i\\0&B_i\end{pmatrix}$ where $Z_0=e_{11}$ is a matrix unit and $Z_i=0$ otherwise. Write $P,Q$ for its source and target, both of dimension $4n$. Every automorphism preserves the subrepresentation $A$ by the vanishing just proved. Its diagonal actions on $A,B$ are scalars $a,b$. The equations for the off-diagonal maps $R,S$ are
$$
(A_iR-SB_i)_i=((a-b)Z_i)_i.
$$
By the nondegenerate trace pairing the annihilator of the left image consists of tuples $Y_i$ with $\sum Y_i A_i=0$ and $\sum B_iY_i=0$. The first equation gives $Y_1=Y_0D$, $Y_2=Y_0E$, $Y_3=0$. The second says $Y_0$ commutes with both shifts and $XY_0=0$. Thus the annihilator is zero for $X\ne0$. For $X=0$ it contains the tuple with $Y_0=I$, pairing to one with $Z$. Consequently $a,b$ are arbitrary nonzero scalars for $X\ne0$, while $a=b$ is forced otherwise. The source determinant $a^{3n}b^n=ab$ takes value $-1$ exactly in the former case.

## A six-vertex realization

Use the corner multiplication convention of *Every determinant character in a connected algebra with radical cube zero*. There are three incoming spaces $Q^*,L,F$ at distinct vertices pointing into the middle, and two outgoing spaces $V=F^4,F$ pointing to distinct vertices. The dimension of $L$ is 16. For each of the following products put its output in a separate corner from its incoming vertex to its outgoing vertex. There are no other radical products.

* $Q^*\times V\to P^*$ sends $(z,v)$ to $(\sum_{i=0}^3 v_i M_i)^t z$.
* $L\times V\to L'$ with $L'$ a copy of $L$ sends $(z,v)$ to $K(v)z$. The diagonal matrix $K$ uses the four coordinate forms and their sum with respective multiplicities $1,2,3,4,6$.
* $Q^*\times F\to Q^*$ and $F\times F\to F$ use ordinary scalar multiplication, with fresh output copies.

Adjoin the six coordinate idempotents acting by the corners. The radical is the sum of all arrows, triple radical products vanish, and the star is connected. The dimension is $6+(4n+16+1)+(4+1)+(4n+16+4n+1)$. The middle is uniquely incident to both incoming and outgoing arrows modulo $J^2$, and adjacent dimensions distinguish all its neighbors. After correcting by conjugation in $1+J$, of determinant one, every automorphism fixes these idempotents. Indeed for images $e'_i$ of the idempotents the element $\sum e'_i e_i$ conjugates the originals to their images and is one modulo $J$. Thus only the indicated corner maps need be considered.

The map on $V$ is scalar $\lambda$ by unique factorization of the formal determinant of $K(v)$, since the five projective factors have distinct multiplicities and the sum fixes the relative scalings. The action on $L'$ is then $\lambda$ times that on $L$, so their joint determinant is one. The two original spaces $Q^*,P^*$ carry maps $f,h$ with
$$
h M_i^t=\lambda M_i^t f.
$$
Equivalently $(h^t,\lambda f^t)$ is a source-target automorphism of the matrix tuple. The two extra scalar vertices with actions $c,d$ contribute $cd$, their scalar product contributes $cd$, and the copy of $Q^*$ contributes $d^{4n}\det f=\det f$. Thus the total determinant is $\det h$. Conversely every tuple automorphism lifts by taking scalar actions and tag actions trivial and transposing the two original maps. This proves the assertion.

## Consequences for access to raw entries

Twist the algebra structure by a fixed linear reflection $R$ on its underlying space. Every isomorphism to this twist belongs to $R\operatorname{Aut}(C_X)$, so the determinant-one decision function on this pair is
$$
1-\prod_{i,j}(1-X_{ij}^2).
$$
It has reduced degree $2n^2$ by uniqueness of interpolation with exponents at most two. Both multiplication tables depend affinely on the entries of $X$, and the supplied ordinary isomorphism $R$ is constant. Substitution and reduction cannot increase total degree. Hence any polynomial returning that bit on the promised pairs has degree at least $2n^2$. For any polynomial invariant under determinant-one basis changes, its difference on these two tables vanishes away from zero. If nonzero at zero, it is a nonzero multiple of the complementary indicator and has the same degree lower bound. This also applies to special-linear multiplication-tensor invariants since simultaneous changes are among the permitted transformations.

Equivalently, any collection of invariant polynomials of degree below $2n^2$ is jointly blind to this particular inequivalent pair, regardless of the number of invariants or subsequent processing of their values. The argument concerns exact polynomial functions. It imposes no comparable bound on arithmetic circuit size or arbitrary reductions to ordinary tensor isomorphism.
