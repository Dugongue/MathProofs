# A universal slice bound for nonlinear tensor rank refutations

Let $T$ be any complex $a\times b\times c$ tensor of ordinary rank greater than $r$. Write $F(X)$ for the sum of $r$ variable simple tensors minus $T$. Consider any polynomial IPS refutation
$$
 C(X,0)=0,\qquad C(X,F(X))=1.
$$
Put $r+1=cu+v$, $0\le v<c$, and
$$
 B=(c-v)\binom{u+1}{2}+v\binom{u+2}{2}.
$$

**Theorem.** The first partials of $C$ in the residual placeholders span at least $B$ dimensions even modulo the span of the list partials. If the latter span has dimension $p$, every division-free circuit for $C$ with arbitrary affine gates, sharing and cancellation requires at least $\lceil(B+p-1)/2\rceil$ binary nonscalar products, even in the coefficientwise limit. One may use the smallest mode as $c$. No hypothesis on sparsity, degree, border rank or linearity in the placeholders is imposed.

For a matrix pencil this gives at least $(r+1)^2/8-1/2$ products at **every infeasible length**, even ignoring $p$. For $c=1$ the placeholder observation bound is attained on identity of size $r+1$. We make no claim of tightness for multiplication count.

## 1. From circuits to simultaneous slice observations

Let $K$ consist of all placeholder directions $E$ for which some list direction $D$ gives zero derivative of $C$ along $(D,E)$. Its codimension is precisely the placeholder rank modulo the list partials. In characteristic zero these joint directions leave $C$ invariant under translation. No tensor in $T+K$ can have rank at most $r$. Otherwise take its list $X$, obtaining $1=C(X,F(X))=C(X-D,0)=0$ for a suitable $D$.

Choose $A$ in this affine space minimizing the sum of the matrix slice ranks $\ell_j$. Then $\sum_j\ell_j\ge r+1$ by decomposing each slice separately. Factor $A_j=U_jV_j$ with inner dimension $\ell_j$ and full column and row ranks respectively.

Consider the linear space $W$ of tuples of square matrices $Z_j$ of sizes $\ell_j$ such that the array with slices $U_jZ_jV_j$ belongs to $K$. Its codimension in the direct sum of square matrix spaces is at most $\operatorname{codim}K$. For every tuple in $W$ and every scalar $t$, the slices $U_j(I+tZ_j)V_j$ are feasible simultaneously. None can increase rank. Thus none can lose rank by minimality. Every $Z_j$ is nilpotent, since a nonzero eigenvalue would allow a rank drop.

Each projection of $W$ is a nilpotent subspace. The [Gerstenhaber bound](https://arxiv.org/abs/1210.4951) gives dimension at most $\ell_j(\ell_j-1)/2$ for that projection. Here is a short proof over $\mathbb C$. Conjugate by the diagonal with entries $t^{2^i}$. The weights $2^i-2^j$ of off-diagonal positions are all distinct. Echelonize a basis in increasing weight order, breaking diagonal ties arbitrarily. Rescale each conjugated basis vector by the inverse power of its leading weight and let $t$ tend to zero. Every linear combination of the limits is nilpotent by closedness. A leading diagonal would give a nonzero nilpotent diagonal matrix, impossible. The limits are therefore distinct off-diagonal matrix units up to scaling. Opposite units cannot both occur since their sum is not nilpotent.

Subtracting dimensions gives
$$
 \operatorname{codim} K\ge\sum_j\binom{\ell_j+1}{2}\ge B\ge (r+1)^2/(2c),
$$
where the last estimates follow by balancing the integer ranks and Cauchy–Schwarz. A circuit with $s$ products depends on its raw inputs through at most $2s+1$ linear forms, two in each product's operands and one at output. Thus the full derivative span has dimension at most $2s+1$. This total rank bound is closed under coefficientwise limits by minors. The result follows from the lower bound $p+B$ on total rank.

## 2. What the observation count measures

For a linear observation map $Q$ on residual arrays there exists a certificate $C(X,Y)=D(X,QY)$ exactly when $T+\ker Q$ has no tensor of rank at most $r$. Necessity follows by substitution. For sufficiency the polynomials $QF(X)$ have no common zero, so their ideal contains one by the Nullstellensatz. Replace them in the resulting linear combination with $QY$. This proves the equivalence for unrestricted polynomial degree.

For identity of size $r+1$ read the diagonal and entries above the diagonal. Every matrix matching these entries is unit lower triangular. The criterion gives a certificate using just these $B$ observations.

## 3. A change of regime in a boundary pencil

For the pencil $T=(I_{2m},J)$ with $J$ having only an upper right identity block, [the pencil calculation](../TensorCertificateCircuits/Pencils.md) gives exact rank $3m$ and a divergent approximation with $2m$ terms (take $D=I$). At threshold $3m-1$ the calculation in Section 3 there uses just the pencil slots and forces at least $m^2$ independent linear observations of the list variables alone. Indeed any invisible nonzero direction in the displayed pair of row blocks lets one subtract the entire pole without changing the certificate. At threshold $2m$, by contrast, **some** nonlinear IPS certificate needs only $O(m)$ list coordinates if all residual placeholders are available. The theorem above still forces quadratically many placeholder observations.

Write list slices as $U\operatorname{diag}(a)V$ and $U\operatorname{diag}(b)V$, with $2m$ terms and $V$ storing the second factors as rows. Let $S$ read $a,b$, the first row of $U$ and column $m+1$ of $V$. The Zariski closure of
$$
 \{(SX,F(X)):X\text{ any list}\}
$$
does not meet the zero-placeholder plane. Indeed the image is constructible over the complex numbers, so membership in its closure is witnessed by Euclidean convergence. If the slices converge to $I,J$, the first is eventually invertible. The second times the inverse of the first is similar to $\operatorname{diag}(b_i/a_i)$ and converges to the nilpotent $J$. Hence all ratios tend to zero. Bounded observed $a$ forces all $b_i$ to zero. Bounded observed row and column now force the $(1,m+1)$ entry of the second slice to zero, contradicting its limit one.

The two disjoint closed sets have comaximal ideals. A polynomial equal to one on the image closure and zero on the zero-placeholder plane therefore gives the required certificate upon substituting $SX$ in its first argument. This existence proof places no upper bound on degree or circuit size.
