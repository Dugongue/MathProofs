# Computing the geometric component algebra without factoring

**Theorem.** Fix the number $b$ of affine coordinates. Given generators of an ideal $I$ over $k=\mathbf F_q$ of degrees at most $d$, one can deterministically compute the finite étale algebra of geometric connected components of $V(I)$ in polynomial time in the number of generators, $1+d$ and $\log q$. The field is given in the usual explicit polynomial basis. Dimensions of components may differ and the input ideal may be nonradical. The result includes the entire cycle type of Frobenius on the components.

Write $R=k[x_1,\ldots,x_b]/I$. The desired subalgebra of $R$ becomes the span of the primitive component idempotents over $\bar k$. It descends since Frobenius permutes these idempotents. The empty case is detected by ideal membership of one and returns the zero algebra with no cycles.

## Bounded representatives

We specify the degree bookkeeping because the method uses only linear systems of polynomial size. Use the classical Hermann ideal membership bound in $j$ variables. Write $H_j(D)$ for a computable nondecreasing integer polynomial upper bound on the degrees of products in a membership certificate when generators and target have degree at most $D$. One can first retain a linear basis of the generators, at most $\binom{D+j}j$ of them, then use the Hermann–Seidenberg bound with this many generators. Only polynomial dependence for fixed $j$ is needed. Thus relations modulo $I$ among any polynomial-sized list of bounded-degree polynomials are found by equating coefficients against generic bounded multipliers and projecting the linear solution space. This works over extensions too.

By affine Bézout the sum of geometric irreducible degrees is at most $\Delta=(1+d)^b$. Each such component is cut out set-theoretically by polynomials of degree at most $\Delta$. Recall the projection argument. For a projective closure of dimension $r<b$ and a point outside, choose a linear space of codimension $r+1$ through the point missing the closure, by successive general hyperplanes through the point. Project to projective $(r+1)$-space from a hyperplane of that linear space missing the point (use the identity for codimension one varieties). This is finite on the closure since a positive-dimensional projective fiber would meet the center. Its image is a hypersurface of degree no greater than the original degree, by linear section. Its equation pulls back to separate the point. Restrict to the affine chart and take a basis. The whole-space case needs no equations. For a union take all products of one equation per constituent, again of degree at most $\Delta$.

Work temporarily over $\bar k$. For each connected component separate it from the union of the others. The two systems together generate the unit ideal. Splitting a certificate for one into the two parts gives $e$ equal to one on that component and zero elsewhere, of degree at most $E=1+H_b(\Delta)$ (use one for a single component). Put $f=e(e-1)$. Adjoining $1-yf$ to $I$ gives the unit ideal. Substituting $y=1/f$ and clearing denominators gives $f^N\in I_{\bar k}$ for
$$
N=1+H_{b+1}(d+2E+1).
$$
This also holds for the zero polynomial. Choose $P$ of degree below $2N+2$ congruent to zero modulo $t^{N+1}$ and one modulo $(t-1)^{N+1}$. Then $P(e)$ is idempotent modulo the original ideal and all its ambient partial derivatives lie in that ideal, since $P'$ is divisible by $t^N(t-1)^N$. These lifts are orthogonal and sum to one because nilpotent idempotents vanish. Set $B=(2N+2)E$. All bounds are polynomial for fixed $b$. No geometric decomposition has to be found.

## Two linear constructions

Let $W$ be the image in $R$ of polynomials of degree at most $B$. It contains the desired algebra by scalar extension and descent.

* If $p=\operatorname{char} k\le B\Delta$, start with $W_0=W$ and replace it by
$$
W_{i+1}=\{a\in W_i:a^p\in W_i\}.
$$
  This is semilinear elimination, using the inverse field Frobenius on coefficients of linear constraints. Products have degree at most $pB$ using bounded representatives. Stop at equality, after at most $\dim W+1$ tests. The resulting space $V$ contains the desired algebra. Every element is algebraic over $k$ because its successive Frobenius powers are linearly dependent. It is therefore constant on each geometric connected component after reduction.

* For $p>B\Delta$ take $V$ to be the image of the polynomials of degree at most $B$ whose ordinary partial derivatives all belong to $I$. Impose the constraints **before** passing to residue classes. The bounded lifts prove containment of the desired algebra. On a geometric irreducible component $Z$ of dimension $r$, the restriction $a$ has zero differential. If nonconstant, complete it to a transcendence basis with $r-1$ coordinate functions. The degree of the resulting finite function field extension is at most $B\deg Z$ by Bézout on the generic fiber, counting scheme length. Indeed the generic fiber is the spectrum of the finite function field extension, obtained by localization, and the cuts have degrees at most $B,1,\ldots,1$. Equivalently cut first by the independent coordinates and last by the function, using successive transcendental parameters so no surviving component is contained in the next cut. Work on the smooth locus, which contains the generic fiber, retaining intersection multiplicities. The extension is inseparable since the $r$ differentials fail to span the $r$-dimensional differential space over the perfect constant field. Its degree is then at least $p$, impossible. Thus the restriction is constant, and constants agree across intersecting components.

## Removing nilpotents and counting cycles

Generate the unital algebra $D$ from $V$ by successively spanning products with its basis. To bound this step, take a $k$-basis of $V$ with bounded representatives $v_i$. Each $v_i$ has at most $\Delta$ distinct geometric values. The monic polynomial $h_i$ with these distinct roots belongs to $k[t]$ by Frobenius stability. As above,
$$
h_i(v_i)^L=0,\qquad L=1+H_{b+1}(d+B\Delta+1).
$$
Hence all products are spanned by monomials of individual exponents below $\Delta L$, of ambient degree at most $B\dim(V)\Delta L$. In fixed ambient dimension this bounds the **dimension** polynomially. There is no need to list those monomials. During iterative spanning retain independent products of the generators, whose lengths never exceed the dimension bound plus one. Membership relations give the multiplication table.

On $D$ take the stable image of the $k$-linear $q$-power map, using repeated squaring in the table. It kills the nilradical after iteration and is bijective on the contained component algebra. After geometric extension every residue of $D$ is constant on connected components and all component indicators occur. The stable image is therefore precisely the desired algebra $L_0$.

For each $1\le j\le\dim L_0$ take the quotient by the **ideal** generated by $a^{q^j}-a$ for basis elements $a$. Its dimension is the integer number of fixed geometric components of the $j$th Frobenius power, as seen on the product of geometric fields. Subtract contributions of proper divisors and divide by $j$ to obtain the cycle counts. A linear fixed-space dimension alone counts orbits and would give the wrong test.

The proof uses classical ideal membership bounds (G. Hermann, *Die Frage der endlich vielen Schritte in der Theorie der Polynomideale*, 1926, with the field-case bounds also treated by M. Aschenbrenner and A. Leykin, *Degree Bounds for Gröbner Bases in Algebras of Solvable Type*) and the standard affine Bézout inequality. It requires neither a factoring oracle nor rational sample points on the input scheme.
