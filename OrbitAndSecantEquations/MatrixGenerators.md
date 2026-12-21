# Many generators for matrix multiplication and full matrix algebra closures

Use $V_N,W_N$ over $\mathbb C$ as in [the arithmetic section theorem](MatrixProducts.md).

**Theorem.** For all sufficiently large $N$, both ideals have a common affine-linear section on $M=\Omega(N^3)$ coordinates with pullback ideal
$$
                         (T_1,\ldots,T_M)^D,\qquad D\ge 2^{cN^2}
$$
for an absolute $c>0$. Consequently, already locally at one point, every ideal generating set requires $\exp(\Omega(N^5))$ members. For polynomial generators this many must have degree at least $D$.

The argument adapts the idea of making many branches impose the same equations after specialization from [the determinant generator count](DetGenerators.md). Here it is essential that one unknown matrix can test many arrays and that we can force it to repeat a single scalar.

## 1. A scalar with many possible values

Take the $k$ by $k$ complete bipartite configuration of [the degree proof](MatrixDegrees.md), including all its shape and subspace tests, but omit the last test on the first row involving $\theta$. Use as the two leading coordinates on $U$ general linear forms. Over the $D\ge 2^{k^2/4}$ solutions all coordinates used in the tests are nonzero and
$$
                       \beta=(v_1)_2/(v_1)_1
$$
takes $D$ distinct nonzero values. Regard the row and column unknowns as projective matrices, imposing the product-line conditions of [MatrixProducts](MatrixProducts.md). The solution scheme is precisely the finite reduced configuration. Indeed the anchor tests are linear elimination on the entries of the unknowns, with inverse given by reading the first row or first column, and on these shapes the remaining product-line conditions are exactly the orthogonality equations.

Let $r=4k+1$ as before. Add a free column $Q$ of the form
$$
                  Q=(u e_1-v e_2)e_1^{\mathsf T}+v e_r e_2^{\mathsf T}.
$$
This is imposed by two linear row tests. Project onto row 1 of $Q$ and require that part proportional to $E_{11}$. Project onto all other rows and require that part proportional to $-E_{21}+E_{r2}$. Each projection matrix is fixed via the opposite anchor. Prescribe $E_{22}$ as projective target for $P_1Q$. Thus
$$
                      (v_1)_1 u-(v_1)_2 v=0,
$$
so $(u:v)=(\beta:1)$ even scheme-theoretically on each branch.

Add a free row $H$ of shape
$$
            H=\sum_{i=1}^k e_i(a e_{2i-1}+b e_{2i})^{\mathsf T}
                         +a e_{k+1}e_r^{\mathsf T}.
$$
Again impose this by two column tests, projecting on the right to the odd positions through $2k$ together with $r$, and to the remaining positions. Require the corresponding coefficient matrices of $a,b$ respectively as targets. Require the projective product $HQ$ to have target $E_{k+1,2}$. This forces $au-bv=0$, hence $(a:b)=(1:\beta)$. All new products in these tests are nonzero. The extra variables are determined with no infinitesimal freedom.

## 2. Many equations sharing this scalar

Take $k$ additional column vertices. Fix their matrices via the row anchor. For each use the first $k$ columns to put the entries of a $k$ by $k$ array $T$ in the odd rows through $2k$ and of $-X$ in the even rows through $2k$. Use column $k+1$ for the vector $e_r$ and put zero elsewhere. Prescribe $E_{k+1,k+1}$ for the product on the left by $H$. In the normalization $a=1$, this gives precisely $T=\beta X$.

Stack the $k$ pairs of arrays into parameter lists $T,X$ each of length $M=k^3$. Denote the resulting affine-linear family of tables by $A(T,X)$. All these entries are read directly on anchor products. The family is therefore injective. The total matrix size remains $O(k)$. By the forward and reverse criteria for projective products, for either variety the preimage as a set is exactly
$$
                     \bigcup_{\beta}\{(T,X):T=\beta X\}.
$$
In the reverse direction take projective limits in the anchor gauge. All the forced coordinates used for normalizations above are nonzero in every solution.

## 3. Ideal on setting $X=0$

For either variety let $J$ be its ideal pulled back by $A(T,0)$. Write $\mathfrak m=(T_1,\ldots,T_M)$. For any equation $F$ consider $F(A(zX,X))$ as a polynomial in $z,X$. Each component of degree $j$ in $X$ has degree at most $j$ in $z$ and vanishes at all $D$ scalars $\beta$. Thus for $j<D$ its coefficient of $z^j$, the degree-$j$ component of $F(A(X,0))$, vanishes. This gives $J\subseteq\mathfrak m^D$.

For the opposite inclusion work near $A(0,0)$ in the ambient tensor space for $V_N$. Use the holomorphic observations and anchor gauge of [MatrixProducts](MatrixProducts.md). Omit just the final $k$ product-line tests of Section 2, retaining the tests fixing their column matrices. The remaining incidence in the free projective matrix variables has finite reduced fiber over the table, by Sections 1–2. Hence near each solution a square subsystem with invertible derivative in those variables determines them holomorphically by the implicit function theorem. Compactness of the product of projective spaces ensures all nearby solutions lie in the chosen neighborhoods. Along the slice the solutions before the omitted tests are constant, since the varied matrices enter only the omitted tests after the gauge.

For each solution evaluate one chosen scalar constraint of the omitted tests on its holomorphic candidate. Use the two-rowed minor comparing the chosen position with the target's unit position. This restricts on the slice to $T_i-\beta X_i$ in the indicated normalization. The product over all solutions vanishes on the nearby dense orbit and hence on $V_N$ near the table. By the [analytic ideal argument](Transfer.md), restricting to $X=0$ puts every degree-$D$ monomial in the completed pullback ideal. The conclusion also holds for $W_N\subseteq V_N$. Faithful flatness gives equality at the origin. The set statement already gives equality at all other points. Thus $J=\mathfrak m^D$ globally.

The space $\mathfrak m^D/\mathfrak m^{D+1}$ has dimension $\binom{D+M-1}{M-1}$. Local generators must span it after pullback, as their multipliers act on it by constants. A polynomial of degree below $D$ gives zero there by affine linearity. Taking $k$ proportional to $N$ with isolated vertices added as necessary proves the theorem, using $\binom{D+M-1}{M-1}\ge (D/(M-1))^{M-1}$.

## 4. An arrangement of planes on three parameters

The same construction gives a useful second section. Start again after the column $Q$ of Section 1 and introduce a second column $Q'$ defined like $Q$ with positions $3,4$ replacing $1,2$ and coefficients $u',v'$ replacing $u,v$. Explicitly,
$$
               Q'=(u'e_3-v'e_4)e_1^{\mathsf T}+v'e_r e_2^{\mathsf T}.
$$
Use two free rows with the following first rows, all unspecified entries there zero.
$$
               (a,b,a,b),\qquad (c,d,d,e).
$$
Give them the additional entries $a,c$ respectively in position $(2,r)$ and no others. The repeated entries of any one coefficient are prescribed by a single right projection onto their column positions and the corresponding coefficient matrix as target, including unused zero columns in one projection. Require the projective product of the first row matrix with each of $Q,Q'$ to be $E_{22}$. This gives $(a:b)=(1:\beta)$ and $(u':v')=(\beta:1)$. Use the same two targets on the second row matrix, giving $(c:d:e)=(1:\beta:\beta^2)$. In particular $c=0$ would force the whole matrix zero.

Finally use a fixed column matrix with first column $T e_1-X e_2-Y e_4$, second column $e_r$ and other columns zero. Against the second row matrix require $E_{22}$. Every prescribed product is nonzero on the intended witnesses. Thus the preimage for either variety is precisely the union of planes
$$
                    T=\beta X+\beta^2Y .
$$
The three parameters enter affinely, and $(T,X,Y)=(1,0,0)$ gives an exterior point. The $D$ projective normals are on a nonsingular conic, with no three collinear. All additional overhead is constant.
