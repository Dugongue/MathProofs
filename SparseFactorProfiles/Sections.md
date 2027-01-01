# Short additive relations and deterministic factorization

Let $S\subseteq[0,d]^n\cap\mathbb Z^n$ be the support of a nonzero rational polynomial, $s=|S|$, with coefficient bit bound $H$. Define

$$
 h_r(S)=\dim_{\mathbb Q}\operatorname{span}
 \left\{\mathbf1_I-\mathbf1_J: \ I,J\subseteq S,\ |I|=|J|\le r,\
              \sum_{a\in I}a=\sum_{a\in J}a\right\}.
$$

The vectors live in $\mathbb Q^S$. Neither subset uses repetitions.

**Theorem.** Put $R=4(d+1)+1$ and $h=h_R(S)$. Complete factorization over $\mathbb Q$, with multiplicities, scalar and division-free constant-depth circuits, is deterministic in

$$
 (d+1)^{O(d)}(h+1)^{O(d)}\operatorname{poly}(n,s,H)
$$

bit operations for $d\ge1$. Neither $h$ nor a basis of relations is needed as input. This is fixed-parameter tractability in $(d,h)$. The unrestricted individual-degree conjecture of [Xuda Ye, §6](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper) remains open here.

Two sufficient hypotheses are bounded affine nullity $s-1-\dim\operatorname{aff}(S)$ and uniqueness of equal-size subset sums through size $R$. The latter permits unbounded nullity. For example the edge incidence vectors of a simple bipartite graph of girth greater than $2R$ have this uniqueness by decomposing a balanced red-blue difference into alternating cycles. Disjoint long even cycles have unbounded nullity. Appending extra coordinates preserves uniqueness.

## 1. A determinant test

For rational columns $u_a,v_a$ of length $r$ consider

$$
 D(X)=\det\left(\sum_{a\in S} X^a u_a v_a^\top\right).
$$

We give a zero test that also finds a nonzero value on $\{1,\ldots,rd+1\}^n$ when one exists. Its bit cost is $(r+1)^{O(r)}(h_r+1)^{O(r)}$ times a polynomial in the input size and $d$. The optimization below specializes Murota's [valuated matroid intersection I](https://doi.org/10.1137/S0895480195279994) and [II](https://doi.org/10.1137/S0895480195280009).

Maintain $C\subseteq S$, initially empty, with complement $B$. Let $M$ be the sum inside the determinant restricted to $C$. Let $U,V$ have the columns indexed by $B$ in a fixed order. Use the matrix

$$
 \begin{pmatrix}M&U\\ V^\top&-\operatorname{diag}(X^{-a}:a\in B)\end{pmatrix}.
$$

The first $r$ columns are mandatory. Split every other column into two options, its top part and its bottom part, padded by zeros. A transversal selects one option per column in column order, with the mandatory columns. Write $D_P$ for its determinant. By multilinearity and the Schur complement,

$$
 D=\eta\sum_P D_P,\qquad \eta=\prod_{a\in B}(-X^a).
$$

If $I\subseteq B$ records the top choices, every surviving exponent of $\eta D_P$ is the sum of a set $I\cup J$ with $J\subseteq C$ of size $r-|I|$. Indeed insert a distinct formal multiplier on each top option and apply Cauchy–Binet to the resulting Schur complement. Thus the shifted exponents belong to $[0,rd]^n$.

Every square minor of the matrix of **all** options, even using both options of a pair, can be expanded in time polynomial in the data and $2^r L$, where

$$
 L=\sum_{i=0}^{\min(r,|C|)}\binom{|C|}i.
$$

Bottom options give fixed Laurent monomials. All other dependence is by rank-one updates from $C$ supported on the first $r$ rows and columns. Each determinant is multiaffine in their formal coefficients of total degree at most $r$. For each subset of size at most $r$ recover its coefficient by inclusion-exclusion on zero-one assignments with the other symbols zero. Collect equal exponents exactly. Determinant height bounds give polynomial bit lengths including after summation. Test independence over $\mathbb Q(X)$ by growing a nonsingular minor one row and column at a time using the Schur complement.

## 2. Largest exponents before summation

Give a prefix of coordinates lexicographic priority by a weight vector $w$ of descending powers of $rd+2$, with zeros elsewhere. For the empty prefix use zero. Under $X_i\mapsto X_i t^{w_i}$ let $v(P)$ be the degree in $t$ of a full column basis determinant. These integer weights have polynomial bit length and are computed from the sparse expansion with $X$ indeterminate. The shift from $\eta$ is constant across transversals.

First test feasibility by ordinary matroid intersection between the represented columns and the partition matroid of options with singleton mandatory classes. Failure implies $D=0$. Use dual prices on the ground set to minimize

$$
 \max_{P\ {\rm linear\ basis}}(v(P)+p(P))
   +\max_{Q\ {\rm partition\ basis}}(-p(Q)),\qquad
 p(P)=\sum_{e\in P}p_e.
$$

For linear bases $P,Q$ and $e\in Q\setminus P$, some $i\in P\setminus Q$ satisfies
$v(Q)+v(P)\le v(Q-e+i)+v(P-i+e)$. Expand the determinant product by exchanging column $e$ and take degrees. The inequality persists after adding prices. Start with any basis, admitting the remaining elements one by one. If $P$ was optimal before admitting $e$, the new optimum occurs among $P$ and its single exchanges with $e$ by applying the inequality to a new optimum. This gives polynomial separation for the two epigraph variables in the price program. Partition optimization is immediate. Rational LP with separation applies since all inequalities have polynomial encoding length and a common basis bounds the objective below.

The two maximizing families at optimal prices are matroid basis families by exchange. Independence tests use the same optimization secondarily maximizing intersection size with a proposed independent set. The LP dual gives probability distributions on the two sets of bases with equal element marginals, supported on maximizing families by complementary slackness. For any subset, the common marginal mass on it and on its complement is bounded by the two respective ranks. The matroid intersection min-max theorem therefore supplies a common maximizing basis $P_0$, attaining the displayed bound. Every optimal transversal must maximize both priced objectives. Forbid each selected nonmandatory option in turn and reoptimize to detect ties and obtain a second optimizer when possible.

## 3. Discovering the required relations

Use the full prefix. Two optimal transversals have the same shifted leading exponent by injectivity on the box. Read a contributing subset from each expansion, retaining a nonzero summand for the collected exponent. The resulting equal-sum relation between two $r$-element subsets is nonzero on $B$ because the top choices differ. Add its support to $C$ and repeat. All previous relations are supported inside the old $C$, so their rank increases by one. There are at most $h_r$ enlargements, $|C|\le2rh_r$ and $L\le(2rh_r+1)^r$ for positive $r$.

If the optimizer is unique, its leading monomial cannot cancel. Thus we either proved zero by infeasibility or established nonvanishing.

## 4. A small witness despite cancellations

For prefix length $j$ let $F_j$ be the sum of the terms at maximum prefix weight across the shifted transversal determinants, keeping all ties and signs. We have $F_0=D$ and $F_n$ is one nonzero term. Within $F_{j-1}$ the coefficient at the selected power of $X_j$, multiplied by that power, is $F_j$.

To evaluate each $F_j$, take optimal prices for that prefix. Scale each option by $t^{p_e}$ and normalize the whole column matrix on the left by the inverse of the resulting ordered pivot basis $P_0$. Interpret rational powers by clearing a common denominator. Every normalized entry has degree at most zero by Cramer's rule and priced optimality against single exchanges. Take limits at infinity. Each entry is zero or a signed ratio of leading Laurent polynomials from sparse minors. The denominator is the same nonzero leading pivot polynomial $b(X)$ in every entry. Discard options whose price exceeds the minimum in their class. Form the square matrix $N$ by summing remaining limit columns in each class, in original order. Then

$$
 F_j=\eta\, b(X)\det N.
$$

Indeed each remaining transversal has the pivot price. The normalized determinant limit vanishes for smaller degree and gives the ratio of leading coefficients for equal degree. The partition minimum discards no optimizer. The shift contributes exactly $\eta$ on removing its $t$-weight.

At a positive integer point where $b$ might vanish, find an auxiliary positive integer point where $b$ is nonzero. After monomial clearing, specialize one variable at a time, preserving a nonzero coefficient in the remaining variables by trying one more value than the degree. Coordinate widths are polynomial in $s,r,d$. Restrict the rational determinant expression to the line from the requested point to the auxiliary one. Clear Laurent monomials and common denominators. Both univariate polynomials have polynomial degree by the minor exponent bounds and determinant order $r+|B|$. Interpolate them using the cleared entries and ordinary determinants. Cancel powers of the line parameter to evaluate the limit at the requested endpoint. The polynomial identity guarantees the limit. The endpoints have polynomial bit lengths, and determinant and interpolation heights are polynomial by denominator clearing and Hadamard's bound.

Starting at all ones, descend from $j=n$ to $1$. Keep the suffix fixed. Nonvanishing of $F_j$ ensures that $F_{j-1}$ as a polynomial of $X_j$ is nonzero there. Try $1,\ldots,rd+1$ to preserve nonvanishing.

## 5. Passing to Ye's sections

We use [Ye, §§2–3](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper) for the section theorem, propagation, irreducibility and reconstruction. Remove the largest monomial and discard unused coordinates. Neither operation creates new balanced relations. For a distinguished pair $i,j$ the section Jacobian uses as rows the coefficients in one distinguished variable and their derivatives in the other, differentiating in columns outside the pair. Scale each column by its variable. For a row belonging to exponent $b$ of $X_i$, scale by $X_i^b$ and, for a derivative row, also by $X_j$. Use analogous scales in the opposite direction. The contribution of $X^a$ is now its coefficient times a column of row indicators, weighted by the opposite exponent on derivative rows, times the row of outside exponents. This is rank one. Every minor has the form of §1, and the scales preserve rank on the torus.

Grow maximal minors by testing one-row, one-column borders. Orders tested are at most $R$. For every selected minor obtain an individual small positive witness. The other permanent conditions in Ye's center selection, the input and all leading coefficients, are sparse and admit the small-point search by successive specialization. Merge witnesses along affine lines. Previously secured tests are nonzero at parameter zero and the new one at one. Test more integer parameters than the sum of the total degrees, including coordinate nonvanishing, evaluating original matrices numerically. The number of tests and their degrees are polynomial in $n,s,d$. Integer line moves add only polynomially many bits.

Ye's remaining improvement steps enumerate grids on at most $4(d+1)+2$ free variables, monitor univariate Sylvester ranks and move along lines while retaining permanent conditions. Numerical minor evaluation suffices throughout. The section tables, lift boxes of polynomial individual precision in $d$, and recombination systems have size $(d+1)^{O(d)}\operatorname{poly}(n,s)$. The rational height proof in §3 applies with polynomial-bit starting coordinates. Reconstruction uses only the final labels, sparse equations and center. This proves the claimed time and output bounds. Constant and univariate inputs use the direct cases of Ye's theorem.
