# Detecting a Frobenius-fixed component

**Lemma.** In a fixed number $s$ of variables, given polynomial equations over $k=\mathbb F_q$, one can deterministically decide whether Frobenius fixes a geometric connected component of their affine zero set in time polynomial in the number of equations, their degree bound and $\log q$. The field is given in a standard explicit finite-field representation. There is no smoothness assumption.

We use the [Hermann ideal-membership bound, recalled by Aschenbrenner on p. 1](https://www.mat.univie.ac.at/~maschenbrenner/pdf/ideal2.pdf). In $s$ variables and with input and target degrees at most $d\ge2$ we may use multiplier degree $(2d)^{2^s}$. Thus membership, including linear combinations with unknown scalar coefficients, is linear algebra in polynomial size for fixed $s$. If $h$ vanishes on a variety defined by $I$, apply the bound to $1$ in $(I,1-th)$ in one more variable and substitute $t=1/h$. Clearing denominators gives $h^M\in I$ with a polynomially bounded positive exponent, for instance one plus the multiplier bound for the enlarged system. The case $h=0$ is immediate. All statements concerning geometric components below are over $\bar k$ until descent is specified.

## Bounded representatives

Write $X=V(I)$, testing emptiness first by membership of one. Let $D$ bound the sum of degrees of its irreducible components. One may use $(1+d)^{s+1}$ by affine Bézout. Indeed, at an irreducible piece not contained in $X$, intersect with an input equation not vanishing identically on that piece and continue on the resulting components. The dimension drops and at each level the sum of degrees increases by a factor at most $d$. Stop on components contained in $X$.

Every union of components is cut out set-theoretically by equations of degree at most $D$. To see this for an irreducible piece of dimension $r<s$ and a point outside it, take a general linear projection of its projective closure to $\mathbb P^{r+1}$. The center misses the closure and the fiber through the given point misses it too, by the dimension count for a general codimension-$(r+1)$ linear space through that point. The image is a hypersurface of degree at most the degree of the piece, by slicing with general hyperplanes. Pull back its equation. For a union multiply one separator for each piece, then take a basis of the span of these equations. Empty and full sets are immediate.

For a connected component and the union of the others, use those equations and ideal membership for one in their combined ideal to find a polynomial $f$ taking the values one and zero respectively. Its degree is at most $B=D+(2\max(2,D))^{2^s}$. For the single-component case take one. Since $f(1-f)$ vanishes, some common polynomially bounded $M$ gives $[f(1-f)]^M\in I$ by the first paragraph with degree bound $\max(d,2B+1)$. Replace $f$ by

$$
\sum_{j=M}^{2M-1}\binom{2M-1}{j} f^j(1-f)^{2M-1-j}.
$$

This polynomial is zero modulo $f^M$ and one modulo $(1-f)^M$ by the binomial theorem. It is idempotent modulo $I$ and has the same values on $X$. Thus $N=2MB$ suffices for representatives. These existence arguments require no component decomposition in the algorithm.

## Linear conditions along the diagonal

Let $L=ND+1$. Solve over $k$ for all polynomials $f$ of degree at most $N$ satisfying

$$
f(x)-f(y)\in I(x)+I(y)+(x_1-y_1,\ldots,x_s-y_s)^L.
$$

The power ideal has a polynomial-size generating list since $s$ is fixed. The membership test is linear and commutes with field extension. Each idempotent representative above satisfies it. Modulo the two copies of $I$, the two idempotents agree modulo the diagonal ideal. The two cross products $f(x)(1-f(y))$ and $f(y)(1-f(x))$ are idempotents in that ideal, hence lie in every power. Their difference is the required difference.

Conversely each solution is constant on every irreducible component. If it varied on a positive-dimensional irreducible piece $Z$, take a smooth point $a$ of $Z$. The germ of $f-f(a)$ there is nonzero. Cut by general affine hyperplanes through $a$ to a curve smooth at $a$, choosing a tangent line where the first nonzero homogeneous term in the regular local parameters is nonzero. Such choices are available over the infinite algebraic closure. The curve component through $a$ has degree at most $\deg Z$ by proper linear section, and $f-f(a)$ is nonzero on it. Specializing $y=a$ in the displayed condition forces vanishing order at least $L$ on that curve. Bézout bounds this order by $N\deg Z$, a contradiction. Constants agree on intersecting pieces and therefore on connected components.

## A finite algebra and its rational factors

Let $f_1,\ldots,f_b$ be a basis of the solution space, and $A$ the unital subalgebra they generate modulo $I$. It is polynomial-dimensional even when the equations are nonreduced. Over $\bar k$ each $f_i$ takes at most $D$ values. The product of $f_i-\lambda$ over its distinct values vanishes on $X$, so a polynomially bounded power belongs to $I$ by the first paragraph with degree bound $\max(d,ND)$. Thus every $f_i$ satisfies a monic relation of degree at most a common polynomial bound $P$. Products of length at most $bP$ span after field extension and therefore over $k$. All these products have degree at most $NbP$ in the original fixed number of variables. Build a basis by repeatedly multiplying the current span by the generators and testing linear dependence modulo $I$. This stabilizes in polynomial time and also gives a multiplication table.

Geometrically, evaluation maps $A$ onto the functions on connected components since its span contains their idempotents after extension. The kernel consists of nilpotents by the Nullstellensatz. Hence geometric points of $A$ correspond Frobenius-equivariantly to the connected components. The test is

$$
A/(f_i^q-f_i:1\le i\le b)\ne0.
$$

Indeed this quotient has a geometric point exactly when all generator values at some geometric point lie in $k$. Repeated squaring and linear algebra suffice. This proves the lemma.

## Application to transporters

For a tensor comparison with prescribed determinants, the geometric solution set, if nonempty, is a translate of the source stabilizer with determinant one at the prescribed sites. We may take reduced varieties over the perfect field. Geometric connected components are disjoint translates of the identity component, and are irreducible. A Frobenius-fixed component has a rational point by [Lang's theorem](https://math.stanford.edu/~conrad/249CS13Page/handouts/langunirat.pdf). Explicitly if $F(x)=xh$ with $h$ in the identity component, solve $aF(a)^{-1}=h$ there to make $xa$ rational. The converse is immediate.

The same conclusion about the **original** comparison holds if we test another variety with the same Frobenius set of connected components. That variety itself need not have a rational point. In particular one must not require a point of a chosen open chart over the ground field.
