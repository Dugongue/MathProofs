# Exactly $d$ geometric components in the contraction locus of a wide rectangular permanent

Let $d\ge3$, $q=d-1$, and let $k$ have characteristic zero or characteristic greater than $q$. On $d$ rows of length $m$ take the sum of products of one entry per row over all injections of the rows into the columns. Let $Z_m$ be the affine scheme on the first $q$ rows cut out by all coefficients of the last row in this rectangular permanent.

**Theorem.** Suppose $m\ge 2^d-3$ and $m-q\ne0$ in $k$. Then $Z_m$ is a geometrically reduced complete intersection of codimension $m$ with exactly $d$ geometric irreducible components. There are $q$ linear components given by one row being zero. There is exactly one further component. In particular its projective degree is $q^m-q$.

If $m-q=0$ in $k$ and $m\ge 2^d-2$, the scheme is the product of $Z_{m-1}$ with affine $q$-space. In this case the codimension is $m-1$ and the $q$ linear components come from constant rows.

The square-width contraction equations are the maximal permanents of a $q\times(q+1)$ matrix. See Ying Xie, [Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320), for the reduced complete intersection theorem in that setting. The argument here for wide matrices uses mixed moments and a finite-field count of an open locus.

## Moment coordinates

First assume $m-q\ne0$. Write $z_i$ for column $i$ of the first $q$ rows, and $z_J=\prod_{a\in J}z_a$ for a column vector $z$. Let $E_A$ be the rectangular permanent on row set $A\subseteq[q]$, with $E_\varnothing=1$. A superscript $(i)$ means column $i$ omitted. The equations of $Z_m$ are $E_{[q]}^{(i)}=0$, and their sum is $(m-q)E_{[q]}$. Thus $E_{[q]}=0$.

Consider the polynomial

$$
F(z)=\sum_{J\subseteq[q]}(-1)^{|J|}|J|!\,E_{[q]\setminus J}z_J .
$$

Then $F(z_i)=E_{[q]}^{(i)}$, by iterating
$E_A^{(i)}=E_A-\sum_{a\in A}(z_i)_a E_{A\setminus\{a\}}^{(i)}$.
In particular $F$ is multiaffine with prescribed nonzero full monomial coefficient $(-1)^q q!$ and constant term zero.

For $A\ne\varnothing$ write $M_A=\sum_i(z_i)_A$. We have

$$
|A| E_A+\sum_{\varnothing\ne J\subseteq A}
(-1)^{|J|}|J|!\,M_J E_{A\setminus J}=0.
$$

This follows by the same expansion on $A$ and summation over omitted columns. These relations give polynomial inverse changes of coordinates between the lists $(E_A)$ and $(M_A)$, since both the leading coefficients $|A|$ and the signed factorials are invertible.

It follows that $Z_m$ has an equivalent incidence presentation. Choose any multiaffine $F$ with the specified leading and constant terms. Its coefficients determine $(E_A)$ and hence target moments $(M_A)$. Require $F(z_i)=0$ at all columns and require their moments to be the targets. This identifies schemes since all extra variables are recovered polynomially. Among the moment equations the full-set equation is redundant, by summing the equations $F(z_i)=0$ and using the moment relation. The number of free coefficients of $F$ and the number of remaining moments both equal

$$
L=2^q-2.
$$

## Moment fibres on one factor

Work geometrically. Let $Y$ be an irreducible multiaffine hypersurface in $q$ variables defined by a polynomial involving $a$ of them. The squarefree monomials on $Y$ span a space of dimension $2^q-2^{q-a}$, since the multiaffine multiples of its defining polynomial use as multiplier just the multiaffine polynomials in the other variables.

Choose $h$ monomials independent modulo constants on $Y$, and write $\phi$ for their joint map. For $n\ge2h-1$, every fibre of the sum map $\sum_{i=1}^n\phi(y_i)$ on $Y^n$ has dimension at most $n(q-1)-h$.

Indeed solve for one occurring variable on the chart where its coefficient is nonzero. This chart is an open subset of affine $(q-1)$-space. Every nonzero linear combination of the chosen functions restricts to a nonconstant rational function whose numerator has degree at most two and denominator at most one in each variable. It has nonzero differential since a nonconstant univariate rational function with zero derivative in positive characteristic is a function of the $p$-th power and has degree at least $p>2$. For each fixed combination, the locus where its differential vanishes on the chart, together with the chart complement, has dimension at most $q-2$.

Tuples on which one common combination fails that test at every point thus have dimension at most $n(q-2)+h-1$, allowing a projective choice of combination. This is at most $n(q-1)-h$. On the other tuples the chart factors alone give a surjective differential for the sum. Keeping other factors as parameters gives the same fibre bound by the Jacobian criterion and the fibre dimension theorem.

## The locus of reducible polynomials

Factor $F$ into $s$ irreducible factors. They use disjoint groups of variables of sizes $a_1,\ldots,a_s$ summing to $q$, by additivity of degree and the full monomial condition. Normalize each to have full coefficient one, keeping the total scalar outside. Put $P=\sum_i(2^{a_i}-1)$. The family has dimension at most $P-1$ because some constant term vanishes.

Assign each column to a factor on whose hypersurface it lies. One factor receives at least $2P-1$ columns since $m>s(2P-2)$. To see the numerical inequality, convexity gives $P\le 2^{q-s+1}+s-2$ by concentrating excess block size in one block. Now $s(2^{q-s+1}+s-3)\le 2^q-2$. This is equality for $s=1,2$. For $s\ge3$ it follows at $q=s$ from $s(s-1)\le2^s-2$ and persists as $q$ increases since $s\le2^{s-1}$.

Let $a$ be the size of that abundant factor. The number of independent moments modulo constants on it is $H=2^q-1-2^{q-a}$. We have

$$
P\le 2^a+2^{q-a}-2\le 2^q-2^{q-a}=H+1.
$$

The first inequality merges all other groups. The second uses $(2^a-2)(2^{q-a}-1)\ge0$. Fix $F$ and all columns outside the abundant factor. The moment-fibre bound applied with $h=P-1$ gives total dimension at most $m(q-1)$ after adding back the parameters and the outside columns. When $H\ge P$ use $h=P$ to save one further dimension.

For reducible $F$ equality of dimension thus requires $a=1$. The abundant factor is $z_r-c$ for some row $r$. If any columns are assigned to other factors, the equation $\sum_i(z_i)_r=M_{\{r\}}$ cuts an extra dimension on those columns, whose $r$-th coordinates are free, while the same fibre estimate still applies to the abundant columns. If all columns lie on $z_r=c$, comparing the coefficient missing variable $r$ in $F$ gives $M_{\{r\}}=qc$. Hence $(m-q)c=0$ and $c=0$.

There are finitely many assignments and factor patterns. Thus the only possible components of dimension $m(q-1)$ on the reducible locus are the zero-row spaces. Each such space is indeed contained in $Z_m$ and its polynomial is divisible by the corresponding variable.

## The open locus and smoothness

Let $U$ be the locus of geometrically irreducible $F$. It is open since factorization by a fixed partition of variables is a closed rank-one condition on the coefficient array. Here use the $L$ nonempty proper squarefree monomials in the moment-fibre bound. They are independent modulo constants by the full monomial in $F$. We obtain the upper bound $m(q-1)$ on total dimension. Thus by the height theorem every component of $Z_m$ has dimension exactly $m(q-1)$, and the $m$ equations form a complete intersection.

On $U$ the locus where the chart factors alone fail to have surjective moment differential has dimension at most $m(q-2)+L-1+L<m(q-1)$ since $m\ge2L+1$. The locus where any given column is outside the chart has dimension at most $m(q-1)-1$ by fixing that column, costing at most $q-2$ dimensions, and applying the fibre bound to the other $m-1$ columns. Thus generically all columns are smooth on their hypersurface and the moment equations have independent relative differentials. In the incidence presentation the Jacobian then has full rank, giving generic smoothness.

Each zero-row space is also generically smooth in $Z_m$. With all other rows fixed, the equations are linear in the remaining row. A generically singular coefficient matrix would give a family of dimension at least $m(q-1)+1$ by the dimension of its kernel, which has been excluded. Thus the Jacobian generically has full rank there. A complete intersection is Cohen–Macaulay, so generic reducedness implies reducedness. It remains to count the components in $U$.

## Counting the open locus over finite fields

Let the field have size $Q$, and fix a geometrically irreducible parameter polynomial $F$ over it. Write $Y=\{F=0\}$. Solving for the last variable gives a chart of size $Q^{q-1}+O_q(Q^{q-2})$, and the complement contributes $O_q(Q^{q-2})$. Indeed the coefficient and constant part in the last variable are coprime by irreducibility, so their simultaneous zeros in the other variables have codimension at least two. We use the usual degree bound on point counts in bounded degree, obtained by Bézout and projection.

Let $\phi$ denote the list of proper nonconstant monomials. For any nonzero linear combination $g$ of those monomials over the finite field and any nontrivial additive character $\psi$,

$$
\left|\sum_{y\in Y(\mathbb F_Q)}\psi(g(y))\right|=O_q(Q^{q-3/2}).
$$

Indeed on the chart a partial derivative of the substituted function is nonzero. Fix the variables other than its differentiation variable. Except for $O_q(Q^{q-3})$ choices, detected by nonvanishing of a coefficient of the derivative numerator and of the denominator, this gives a nonconstant rational function with numerator degree at most two and denominator degree at most one. When there are no parameters there are no exceptions. For constant denominator the one-variable sum has the linear or quadratic Gauss bound. For linear denominator, shifting the pole to zero gives $a x+b+c/x$ on the nonzero elements. If $ac\ne0$ the [Weil bound for Kloosterman sums](https://www.renyi.hu/~gharcos/weil.pdf) gives at most $2\sqrt Q$ in absolute value. Otherwise the sum has absolute value one by orthogonality. This proves the estimate.

Fourier inversion on the $L$ target moments counts tuples for this $F$ as

$$
Q^{-L}|Y(\mathbb F_Q)|^m+O_{q,m}(Q^{m(q-3/2)})
=Q^{m(q-1)-L}(1+O_{q,m}(Q^{-1/2})),
$$

since $m\ge2L+1$. The omitted moment already follows from the target relation. There are $Q^L+O_q(Q^{L-1})$ permitted irreducible polynomials, by the strict dimension loss in the reducible parameter families. Equivalently the normalized geometric factors on disjoint variable groups are fixed by Frobenius and can be counted over the base field. Consequently

$$
|U(\mathbb F_Q)|=Q^{m(q-1)}(1+O_{q,m}(Q^{-1/2})).
$$

For each fixed allowed prime, take extensions over which all components are defined. The [Lang–Weil estimate](https://websites.umich.edu/mmustata/zeta_book.pdf) identifies the leading coefficient along these extensions with the number of geometric components of maximal dimension. All components of $U$ have that dimension, so $U$ is nonempty and geometrically irreducible.

The same conclusion follows in characteristic zero by spreading out. More explicitly the open locus is defined over the integers with the excluded primes inverted. If empty over the algebraic closure of the rationals it would be empty modulo all sufficiently large primes, by constructibility of images. If reducible there, choose two disjoint nonempty open subsets, defined over some number field. After clearing denominators their nonemptiness and the emptiness of their intersection persist at all but finitely many primes of that field, again by constructibility. This contradicts geometric irreducibility in finite characteristic. The conclusions persist on extending algebraically closed fields.

This proves the component count. The degree of the homogeneous complete intersection is $q^m$ and each of the $q$ linear components has degree one, giving the asserted residual degree.

## Exceptional congruence class

When $m-q=0$ in the field, translating each of the first $q$ rows by a constant preserves every omitted-column equation as a polynomial. In the expansion, if $s>0$ rows contribute their constants then the coefficient on the corresponding smaller rectangular permanent contains the falling factorial $(m-q+s-1)_s$, which vanishes. Translate to make the final column zero and retain the original final column as a free parameter. The other omitted-column equations are now those of $Z_{m-1}$, and omitting the final column gives its full rectangular permanent, already in the ideal because $(m-1)-q=-1$ in the field. This gives the claimed scheme isomorphism and completes the proof. $\square$
