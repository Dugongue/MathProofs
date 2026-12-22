# Prescribed zero-product subspaces at two extremal complexity scales

## 20. One short algebra with arbitrary geometry, high rank and quadratic cover cost

Let $K$ be algebraically closed of characteristic different from two. For a standard graded local algebra $A=K\oplus V\oplus W$ with radical cube zero, denote by $Z_k(A)$ the closed scheme of $k$-planes $U\subseteq V$ with $U\cdot U=0$. Write $s(A)$ for the minimum length of a smoothable algebra surjecting onto $A$, as in [Theorems 5–9](Covers.md).

**Theorem.** Given arbitrary projective schemes $X_1,\ldots,X_s$ of finite type, there exist such algebras of unbounded dimension $N$ simultaneously satisfying
$$
Z_k(A)\simeq\bigsqcup_{r\ge k} X_r\times\mathrm{Gr}(k,r)\quad(k\ge1),
\qquad
R(\mathrm{mult}_A)=N^{2/\sqrt3+o(1)},\qquad s(A)=\Theta(N^2).
$$
The Grassmannians are ordinary ones, and the scheme assertion retains the scheme structures of the $X_r$. The subspaces belong to the degree-one piece. There is no analogous assertion here about all subspaces of the whole radical, which contains $W$ in its annihilator.

### Step 1. The quadratic zero set

Use the quadratic presentations in [Theorem 1](Commuting.md), then embed each $X_r$ once more by the second Veronese. Concretely take a symmetric matrix $Y$ whose entries obey the linear relations from the old quadrics by replacing $x_ix_j$ by $Y_{ij}$. In that linear space $A_r$ impose the two-row minors. The chart $Y_{ii}=1$ gives $Y_{jk}=Y_{ji}Y_{ik}$, and the charts cover by $Y_{ij}^2=Y_{ii}Y_{jj}$. Thus we have quadratic presentations in which no geometric projective line lies on $X_r$. Indeed two independent rank-one symmetric matrices have sum of rank two over the algebraic closure. For an empty scheme one can use the span of an identity matrix of size two with the same minors.

Put $V_0=\bigoplus_{r=1}^s K^r\otimes A_r$. For a vector in this direct sum impose the following quadrics.

- Set all products between coordinates of different summands to zero.
- Within each summand view the vector as $r$ rows in $A_r$. Impose all two-row minors of that rectangular array, and impose the quadrics of $X_r$ on every row.

The projective scheme is the disjoint union of $\mathbb P^{r-1}\times X_r$ in their Segre embeddings. On a chart with one entry equal to one, cross products kill other groups and every row is a multiple of the pivot row. The pivot row has precisely the equations of $X_r$. Use these quadrics as coordinates of the square map of a symmetric bilinear product by polarization, and take its image span as output. For a plane the product vanishes exactly when all quadrics vanish identically on it, by comparison of coefficients including the mixed terms.

### Step 2. No additional infinitesimal families of planes

For $k=1$ the assertion follows from the charts. For $k\ge2$ a geometric plane lies in one group, since its projectivization is irreducible. A linear space of decomposable two-factor tensors has one factor fixed projectively. Indeed two independent decomposable elements with decomposable sum must share a factor, and comparison with both forces every other element to share that factor. The no-line property therefore fixes the $A_r$ factor.

Use a normalized basis of the plane on a Grassmannian chart where the $l$th entries of $k$ pivot rows form the identity matrix. Cross products kill all other groups for each basis vector. By the minors each basis vector has a pivot row $a_i$ with $l$th entry one and every row a scalar multiple of $a_i$. The other pivot rows are zero in that vector. Applying the minors to the sum of two basis vectors shows $a_i=a_j$ by their $l$th entries. The common row has exactly the equations of $X_r$. Conversely all these substitutions solve the equations identically for arbitrary free scalar rows. This proves the claimed product charts without reducing them.

### Step 3. Adding rank without changing the scheme

Adjoin a degree-one space $E$ and use independent outputs for the old quadrics, all products between $V_0$ and $E$, and the coordinate squares on $E$. The cross products make the new coordinates vanish scheme-theoretically in every old nonzero chart, and the squares exclude all other geometric points. On any plane chart one applies the same equations to each normalized basis vector. Additional quadrics supported entirely on $E$ cannot alter the prescribed schemes.

Use $E=P\oplus Q\oplus D$ with the three spaces of dimension $n$. Add as a separate output the product
$$
(p,q),(p',q')\longmapsto T(p,q')+T(p',q)
$$
for a near-extremal cubic bilinear map of side $n$. This recovers $T$ by restriction. On $D$ include also the $n$ quadratic coordinates of a generic short algebra as specified in Step 4. Take the span of all product values as $W$, set higher radical products to zero and adjoin the unit. This is associative and standard graded. The number of coordinates is $O(n)$ since $V_0$ is fixed. Thus $N=\Theta(n)$ and the restriction and the cubic upper bound give the desired rank exponent.

### Step 4. Forcing the smoothable cover cost

Here is the needed dimension bound. Let $d=n$, $M=d(d+1)/2$ and take a general $d$-plane of quadratic functionals on $\operatorname{Sym}^2 D$, giving a product onto a $d$-dimensional output. Denote the short algebra by $B$. We claim $s(B)\ge (M+d+1)/2$.

Indeed suppose a smoothable cover of length $l$ exists. Lift a basis of $D$ and the unit through the cover and into a one-parameter smoothing. These sections span a free direct summand since they are independent on the special fiber. In the split generic fiber they give $l$ evaluation points of $D^*$ whose affine evaluation matrix has rank $d+1$. Consider products of the lifted vectors modulo the unit and these same vectors. The row space of this map from $\operatorname{Sym}^2D$ has dimension at most $l-d-1$. Its generic value depends only on the $l$ points: take quadratic evaluations modulo the affine evaluations. A Grassmannian limit contains the special row space because integral rows specialize inside the limiting subbundle. The latter contains the prescribed $d$-plane by the quotient map to $B$.

For each possible generic row dimension the closure of these row spaces has dimension at most $dl$, by the configuration parameter count. Choosing a $d$-plane inside adds at most $d(l-d-1-d)$ parameters. To contain a general point of the Grassmannian of dimension $d(M-d)$ requires
$$
dl+d(l-d-1-d)\ge d(M-d).
$$
This proves the claim by taking the finite union of the excluded lower-length incidences. The smoothing over a valuation ring is obtained as in [Theorem 6](Covers.md).

Projection onto $D$ and onto this last output gives an algebra surjection $A\to B$, so $s(A)\ge s(B)$. For the upper bound every algebra generated by $v$ radical elements with radical cube zero is covered by the full degree-two truncation in $v$ variables. It is smoothable: choose $1+v+v(v+1)/2$ points whose evaluations on polynomials of degree at most two are independent, possible since the field is infinite. The associated graded of their coordinate algebra for the degree filtration is the full truncation and is a flat limit by scaling a filtration-adapted basis. Since $v\le N$, this proves the matching quadratic order. $\square$
