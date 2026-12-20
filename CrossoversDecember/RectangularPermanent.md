# Exact border partition rank of wide rectangular permanents

Let $d\ge3$ and $m\ge 2^d-3$. On $d$ copies of $k^m$ consider the rectangular permanent

$$
E_{d,m}(x^1,\ldots,x^d)
=\sum_{\substack{i_1,\ldots,i_d\in[m]\\\text{pairwise distinct}}}
x^1_{i_1}\cdots x^d_{i_d}.
$$

Assume $k$ has characteristic zero or characteristic greater than $d-1$.

**Theorem.** The geometric rank, geometric border partition rank and ordinary partition rank of $E_{d,m}$ are all

$$
\begin{cases}
m &\text{if }m-d+1\ne0\text{ in }k,\\
m-1 &\text{if }m-d+1=0\text{ in }k.
\end{cases}
$$

In particular, in characteristic zero this gives full geometric rank in every sufficiently large width at each order. The proof uses the squarefree moments of the columns to recover the full codimension, including the one-unit drop in the exceptional congruence class.

## Rank conventions and reduction

The geometric rank is the codimension, over an algebraic closure, of the zero locus of the contraction in all but the last mode. Partition rank counts products of two multilinear forms on complementary nonempty sets of modes. Its geometric border version permits Zariski closure over an algebraic closure.

Geometric rank bounds border partition rank from below. Indeed, from each product choose the factor missing the last mode. Their simultaneous zero locus lies inside the contraction zero locus and, by the height theorem, has codimension at most the number of products since it contains the origin. The same dimension inequality persists under closure by projectivizing the homogeneous contraction equations and applying upper semicontinuity of fibre dimension for the resulting projective family. Here all required lower bounds on affine fibre dimensions are positive. For background on these rank comparisons see [Kopparty, Moshkovitz and Zuiddam](https://discreteanalysisjournal.com/article/73322-geometric-rank-of-tensors-and-subrank-of-matrix-multiplication) and [Ganz](https://hexagonmath.org/2612.04195).

Write $q=d-1$ and put $\epsilon=1$ if $m-q\ne0$ in $k$, and $\epsilon=0$ otherwise. Ordinary partition rank is at most $m-1+\epsilon$ by singleton expansion. In the exceptional case the all-ones vector contracts to zero in the last mode since each injection of the first $q$ rows has exactly $m-q$ completions.

It remains to bound the dimension of the contraction zero locus by $m(q-1)+1-\epsilon$. Work from now on over the algebraic closure.

## Encoding the equations by one polynomial

Write the first $q$ inputs as a matrix with columns $z_1,\ldots,z_m\in k^q$, using $k$ now for the algebraically closed field. For $A\subseteq[q]$ write $E_A$ for the rectangular permanent of just the rows in $A$, with $E_\varnothing=1$. Use a superscript $(i)$ to omit column $i$. Set $z_J=\prod_{j\in J}z_j$ for a column vector $z$. Then

$$
E_A^{(i)}=\sum_{J\subseteq A}(-1)^{|J|}|J|!\,(z_i)_J E_{A\setminus J}.
$$

Indeed $E_A=E_A^{(i)}+\sum_{j\in A}(z_i)_j E_{A\setminus\{j\}}^{(i)}$ by considering the use of column $i$, and iteration gives the formula. Hence the contraction vanishes exactly when each column lies on the hypersurface $F=0$ with

$$
F(z)=\sum_{J\subseteq[q]}(-1)^{|J|}|J|!\,E_{[q]\setminus J} z_J.
$$

The leading coefficient $(-1)^q q!$ is fixed and nonzero. Moreover $\sum_i E_{[q]}^{(i)}=(m-q)E_{[q]}$. Thus $F(0)=0$ if $\epsilon=1$.

Fixing $F$ fixes all squarefree moments $M_A=\sum_i(z_i)_A$ for nonempty $A$. In fact it fixes the $E_A$ by the coefficient formula. For $j\in A$, expanding $E_A=\sum_i(z_i)_j E_{A\setminus\{j\}}^{(i)}$ by the preceding formula yields a triangular relation with coefficient $(-1)^{|A|-1}(|A|-1)!$ on $M_A$ and only moments of smaller subsets otherwise. Each coefficient is invertible by hypothesis.

## A uniform bound on moment fibres

Let $Y$ be the zero locus in $k^q$ of an irreducible multiaffine polynomial $f$ involving precisely $a$ variables. For any
$1\le h\le 2^q-1-2^{q-a}$, one may choose $h$ nonconstant squarefree monomials whose joint map $\phi:Y\to k^h$ has the following property. For $n\ge 2h-1$ every fibre of

$$
Y^n\longrightarrow k^h,\qquad
(y_1,\ldots,y_n)\longmapsto\sum_\ell\phi(y_\ell)
$$

has dimension at most $n(q-1)-h$.

To see this, the space of multiaffine polynomials has dimension $2^q$. Those vanishing on $Y$ are multiples of $f$, with multiplier multiaffine in the unused variables only, by additivity of degree in each variable. They have dimension $2^{q-a}$. Choose $h$ monomials independent modulo that space and constants.

Every nonzero linear combination of the chosen functions has nonzero differential on a dense open part of $Y$. Solve $f=0$ for one occurring variable on the open chart where its coefficient is nonzero. After substitution a multiaffine polynomial becomes a rational function of degree at most two in each remaining variable in the numerator and at most one in the denominator. A nonconstant such function has nonzero derivative in some variable. Indeed, in positive characteristic a univariate rational function with zero derivative lies in the rational function field in the $p$-th power of the variable over the coefficient field. In reduced form its degree, if nonconstant, is at least $p>2$. Characteristic zero is immediate.

On this smooth chart, points where a specified nonzero linear combination has zero differential thus form a set of dimension at most $q-2$. Include the complement of the chart in that set, preserving the bound. Tuples for which a common nonzero combination fails this differential test at all $n$ points lie in an incidence image of dimension at most $n(q-2)+h-1$, allowing a projective $(h-1)$-dimensional choice of combination. This is at most $n(q-1)-h$. At any remaining tuple, the chart factors alone give a surjective differential for the sum. Holding the other factors as parameters, the Jacobian criterion on the chart factors bounds the fibre dimension locally by $n(q-1)-h$. More explicitly, the $h$ independent differentials on those smooth factors cut their fibre by $h$ on the open set of full rank, and projection to the remaining factors adds at most their dimension. This proves the bound on every fibre.

## Counting the polynomial parameters

Factor $F$ into $s$ irreducible factors. Since $F$ is multiaffine with nonzero full monomial, the factors have disjoint variable sets partitioning $[q]$. Write their sizes as $a_1,\ldots,a_s$. Normalize each factor to have full monomial coefficient one and keep the fixed overall coefficient outside. The number of free coefficients before the constant-term condition is

$$
P=\sum_{\ell=1}^s(2^{a_\ell}-1).
$$

Thus the family of such polynomials has dimension at most $P-\epsilon$, since a zero constant term forces at least one factor to have zero constant term.

For any chosen factor of size $a$ one has

$$
P\le 2^a+2^{q-a}-2\le 2^q-2^{q-a}.
$$

The first inequality groups all other blocks using $(2^u-1)+(2^v-1)\le 2^{u+v}-1$. The second is equivalent to $(2^a-2)(2^{q-a}-1)\ge0$. Therefore the moment-fibre bound applies with $h=P-1$ on every factor.

Assign each column to one factor on whose hypersurface it lies. Some factor receives at least $2h-1$ columns. Here are details of the width estimate. Concentrating all excess block size into a single block maximizes $P$, giving $P\le 2^{q-s+1}+s-2$ by convexity. Consequently

$$
s(2P-2)\le 2^{q+1}-4.
$$

For $s=1,2$ this follows directly. For $s\ge3$ the equivalent sufficient inequality $s(2^{q-s+1}+s-3)\le2^q-2$ holds at $q=s$ since $s(s-1)\le 2^s-2$ by induction from $s=3$. Increasing $q$ preserves it since $s\le 2^{s-1}$. Our assumption $m\ge 2^{q+1}-3$ therefore even ensures $m>s(2P-2)$.

Fix $F$, the assignment and all columns outside that abundant factor. All the squarefree moments of the remaining columns are now fixed. By the uniform fibre bound the space of all columns for fixed $F$ and assignment has dimension at most $m(q-1)-(P-1)$, counting at most $q-1$ parameters per outside column. Adding the polynomial parameters gives at most

$$
m(q-1)-(P-1)+(P-\epsilon)=m(q-1)+1-\epsilon.
$$

Only finitely many block patterns and assignments occur. The fibre-dimension bound on each constructible stratum thus proves the required global estimate, and all three ranks follow. $\square$
