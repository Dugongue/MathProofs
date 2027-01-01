# From bounded polynomial identities to full factorization

Let $F$ have $s$ terms, individual degree $d\ge1$ and $n$ variables. The field is $\mathbb Q$ or a fixed $\mathbb F_p$. We use [Xuda Ye, §§2 and 4](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper) for specialization of roots, reconstruction from line data and finite-field descent. We give a common method for recovering that data in both characteristics. In particular the recombination step below does not require a Jacobian rank calculation or enumeration of all possible exponent sums in residue numerators.

**Theorem.** If the support lies in $b$ Hamming balls of radius $t$ in the exponent lattice, complete deterministic factorization with division-free circuit output takes

$$
 f_K(d,b,t)\,\ell^C
$$

bit operations for a computable function and absolute $C$, where $\ell$ is the sparse input length. The centers need not be supplied. In particular, for **total degree** at most $D$ the bound is $g_K(D)\ell^C$, since the origin and radius $D$ suffice. For any fixed computable bounds on $b,t$ in terms of $d$ this proves the individual-degree bound on that class, including inputs of unbounded total degree for each $d$.

The proof gives a second result for arbitrary supports. It reduces factorization to testing bounded-degree polynomial identities on the coefficients of one- and two-axis expansions. The needed outer degrees and tuple lengths depend only on $d$ for fixed field. This reduction alone does not settle [Ye's Conjecture 1](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper).

## 1. The small identity tests

Remove the largest monomial as in Ye, record variable factors and discard unused axes. Continue to denote the remainder by $F$. Handle constants and univariates directly. For one or two distinguished axes take as tuple the coefficient polynomials in the other variables $U$, for instance

$$
 F=\sum_{a,b=0}^d C_{ab}(U)X_i^a X_j^b.
$$

We will use tests of $P(C)$ for explicitly given outer polynomials of degree bounded by a function of $d$. Require also a point where a nonzero expression survives. By [faithful coordinate restriction](Compression.md), in the stated Hamming class we may set all but a parameter-bounded number of $U$ coordinates to one, expand on this small set and use a grid one larger than the individual degree in each coordinate. The grid size per axis is bounded by $1+d\deg P$. Use small rational integers or a sufficiently large finite extension. Allowing coefficients in an extension preserves faithfulness by scalar extension of the substitution map.

For the finite-field case work throughout in an interpolation extension $k$ containing enough elements for the grids, line searches, curve interpolation and Ye's reconstruction. The sizes needed below are bounded by $f_p(d)\operatorname{poly}(n,s)$ with computable constants. Take the least sufficient extension degree, using the polynomial bound on the sizes before any choices. Its cardinality is still bounded by $f_p(d)\operatorname{poly}(n,s)$, so even exhaustive construction of an irreducible defining polynomial by trial division fits the time bound. For rational input take $k=\mathbb Q$.

## 2. Finding a common separating center

Require $F(\alpha)\ne0$ and full degree and generic distinct geometric root count on every coordinate line through $\alpha$. For a degree-$m$ univariate with coefficient tuple $C$ in characteristic zero the count is $m-\deg\gcd(F,F')$, read from the Sylvester rank. In characteristic $p$, take $q$ the least $p$-power at least $m$. In the quotient by the univariate, the rank of

$$
 1,Y^q,Y^{2q},\ldots,Y^{(m-1)q}
$$

equals the count. Over the algebraic closure the nilpotent part of $Y$ on each primary component dies under the $q$-th power, and the remaining constants give a Vandermonde matrix on the distinct $q$-th powers. Clear powers of the leading coefficient when forming the matrix by polynomial division. Its minors have degrees in $C$ bounded in terms of $d$ alone for fixed $p$.

Use §1 to find a largest generically nonzero minor per axis, as well as nonzero witnesses for the leading coefficients. The condition on $F$ itself uses ordinary sparse specialization, retaining one nonzero coefficient in the unassigned variables at each step. Merge all witnesses one by one on the affine line from the current point to the next witness. Each old condition is nonzero at parameter zero and the new one at one. Test more parameters than the sum of the total degrees to preserve all. This is possible with $f_K(d)\operatorname{poly}(n)$ trials per merge. Integer line choices over $\mathbb Q$ add polynomially many bits in total times a parameter factor. All larger minors vanish identically, proving that the final center separates.

## 3. Local factors carrying their full multiplicity

Factor the lines over $k$. A label is one monic irreducible on a specified line. Each label belongs to one multivariate irreducible $h$ over $k$ by separation. Write $e_h$ for its multiplicity. In variable $Y=X_i$, write $h=H(U,Y^{q_i})$ with maximal $p$-power $q_i$ in positive characteristic and $q_i=1$ in characteristic zero, whenever $h$ uses that variable. By Ye's specialization lemma every root $\beta$ of a label of $h$ on this line has multiplicity $M=e_h q_i$ in the line polynomial. These $M$ are known.

In positive characteristic set $Q=p^{\nu_p(M)}$ and $w=M/Q$. In characteristic zero set $Q=1,w=M$. Write

$$
 F(U,Y)=\sum_{c=0}^{Q-1}Y^c P_c(U,Y^Q).
$$

Choose $c$ for which the specialized $P_c$ has order exactly $w$ at $\beta^Q$. To justify this, $h^{e_h}=G(U,Y^Q)^w$ where $G(U,Y^Q)=h^{Q/q_i}$. Every $P_c$ is divisible by $G^w$. The root of the specialized $G$ is simple by separation. If all orders exceeded $w$, the original line order would exceed $M$. The Hasse derivative $D_Z^{[w-1]}P_c(U,Z)$ is divisible by $G$ and has simple root $\beta^Q$ there, since the next coefficient is multiplied by the nonzero scalar $w$. These facts also hold in characteristic zero.

Let $\eta_\beta$ be the unique formal lift of that simple root about $\alpha_{-i}$. It is the lift for $G$ by uniqueness. For label $u$ define the unit

$$
 R_{i,u}=\prod_{\beta:\ u(\beta)=0}
 \left(\frac{X_i^Q-\eta_\beta}{\alpha_i^Q-\eta_\beta}\right)^w .
$$

All denominators are units since $F(\alpha)\ne0$. The expression is defined over $k$ by conjugacy. It is a polynomial in $X_i$ with coefficients formal in the other increments. Multiplying all labels of $h$ on axis $i$ gives exactly $(h(X)/h(X^{[i]}))^{e_h}$, where $X^{[i]}$ sets coordinate $i$ to its center value. Indeed the simple lifts split $G$ up to its leading coefficient, which cancels. An empty product is one.

## 4. Testing an exact square on a single line of parameters

For each pair $i,j$ enumerate all subsets of the labels on those two axes, at most $2^{2d}$. Write $R_i,R_j$ for the products on the chosen subsets. Test the formal identity

$$
 R_i(X)R_j(X^{[i]})=R_j(X)R_i(X^{[j]}). \tag{2}
$$

Here is a finite test with uniform cost. Clear unit denominators and call the difference $D$. It is a polynomial expression in at most $4d$ lifted roots, the two distinguished variables and constants. Each lift satisfies a nonzero polynomial equation whose coefficients are polynomials in $X_i,X_j$ and the bivariate coefficient tuple $C(U)$. This includes the versions with one distinguished variable specialized. The simple root at the center ensures every equation remains nonzero. All degrees in these symbols are bounded by a computable function of $d$.

Construct an annihilator $A(T)$ for $D$. Start with $T-D$ using formal symbols for the roots. Eliminate each root symbol by taking a resultant with its own defining equation. Use its actual degree after substitution of $C$, determined by §1 on the coefficients of the distinguished variables. Equivalently use the product over independent choices of roots of these equations with multiplicities, clearing leading coefficients at each step. The result is nonzero because the product has a nonzero highest coefficient in $T$. For a resultant with formal degree exceeding the specialized degree of the expression being eliminated, padding that expression only adds powers of the nonzero leading coefficient of the defining equation. The coefficient polynomials in $C,X_i,X_j$ have bounded degree and size as functions of $d$, directly by the finite Sylvester determinant constructions. No independence of the actual lifts is assumed.

Find the least $a$ with $A_a=[T^a]A$ nonzero after substitution, by applying §1 to coefficients in $X_i,X_j$. Find a value $v$ of $U$ preserving one of those nonzero coefficients. Restrict the other variables by

$$
 U=\alpha_{-ij}+z(v-\alpha_{-ij}).
$$

The polynomial $A_a$ remains nonzero since $z=1$ gives the witness. If $D\ne0$ in the full formal domain, then $(A/T^a)(D)=0$ by cancellation. Restricting this identity shows that the restricted $D$ cannot be zero. The converse is immediate. Moreover the order of a nonzero restricted $D$ is at most the order of restricted $A_a$, since every other term in the cancelled equation contains $D$. This is at most the total degree of restricted $A_a$, bounded by $f_K(d)(1+nd)$ directly by substitution. Thus we need only that total precision in **three** increments, $X_i-\alpha_i,X_j-\alpha_j,z$. If there are no outside variables use a constant substitution.

Compute simple lifts degree by degree or by Newton iteration. A splitting field for the two line polynomials over finite $k$ has an accessible tower of degree at most $(2d)!$ by repeatedly factoring residual univariates with Ye's prime-Frobenius linear algebra. Over $\mathbb Q$ one can instead lift each label in its own quotient by $u$, then use the determinant of multiplication to take the product over its roots. The resultant step needs only the equations repeated for the corresponding number of roots. No number field containing all line roots is required.

For the rational bit bound, the line factorizations and simple derivative inverses have polynomial bit sizes times a parameter factor by univariate rational factorization and linear algebra. After line restriction each sparse monomial expands by the binomial theorem with polynomial bit growth. For a lift subtract its constant root and solve for the new unknown $v$ by isolating the invertible linear term at the origin. Each remaining term has positive increment order or has at least two factors of $v$. In the expansion through order $L$ every substitution tree has at most $L$ nodes of positive increment order and at most $L-1$ further branching nodes. Thus products use $O(L)$ scalar factors from the input arrays, inverse derivative and multiplication tables, including basis multiplication. The number of ordered trees with choices of coefficients is at most exponential in $O(L)$ times the logarithm of the array sizes in the exponent, by encoding the tree and its decorations. A common denominator to power $O(L)$ and these sum bounds give polynomial bit growth. Bounded-size norm determinants and products preserve the bound. Three-variable arrays through order $L$ have $O((L+1)^3)$ entries. In particular the polynomial exponent does not depend on the root count.

## 5. Global recombination by rational linear algebra in every characteristic

Take the **rational** linear span of the passing zero-one vectors for each pair, even over a prime field. Intersect their inverse images in the rational vector space on all labels. The result consists exactly of the vectors constant on the labels of each multivariate prime.

Indeed each true block indicator passes by the ratio identity of §3. Conversely for any vector in the intersection clear denominators of all its local expressions simultaneously. The resulting integer vector satisfies every square multiplicatively, using inverses for negative entries. Adding a multiple of the all-ones vector gives a nonnegative vector $c$. Choose an integer $B$ at least its largest entry. Both $c$ and $B\mathbf1-c$ satisfy every square.

For either vector form the path product starting at $\alpha$ and replacing coordinates by their variables in succession. At each step multiply the label units on that axis to the indicated powers, evaluated with all later coordinates still at the center. Adjacent transpositions preserve the product by (2). Putting each axis last shows that the resulting series is polynomial in that variable of bounded degree, hence is a polynomial in all variables. The two resulting polynomials multiply to $(F/F(\alpha))^B$ by telescoping the true ratios. Unique factorization implies the first is a normalized product of powers $h^{b_h}$. Put axis $i$ first and set all others to their center values. A label of $h$ then has order $M c_{i,u}=q_i b_h$. Thus $c_{i,u}=b_h/e_h$ on the entire block. Undoing the shift and scaling proves the assertion. Equality of coordinates on a basis now recovers the blocks without enumerating global partitions.

The minimum line weight on a block equals $e_h$. Some occurring axis has $q_i=1$ because the field is perfect and a prime cannot be a nontrivial Frobenius power. Hence all $q_i$ are recovered. Use Ye's sparse simple equations for the actual factor and circuit reconstruction, including his coefficient-root step when the multiplicity is divisible by $p$. The full powers used to test squares need not be extracted by taking roots of arbitrary circuits. Ye's descent gives the factors over the original prime field. The scalar and variable factors are restored as in his factorization theorems. There are only polynomially many pairs, and all enumeration bounds outside the identity tests depend only on the degree and fixed field. This completes the proof.
