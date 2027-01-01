# A single coefficient for the degree–diameter numbers and their extremal graphs

## Statement

Let $d,k$ be nonnegative integers. Write $N(d,k)$ for the largest order of a simple undirected graph with maximum degree at most $d$ and diameter at most $k$. In a digraph distances use directed paths, and an unreachable pair has infinite distance. We treat both a bound on maximum out-degree and simultaneous bounds on maximum out- and in-degree. Opposite arcs are allowed. All graphs here are nonempty. The one-vertex graph has diameter zero.

This note gives an exact formula and an extremal construction for arbitrary parameters in [the degree–diameter problem, ProofAtlas 455 in the January 1, 2027 list](https://www.proofatlas.ai/open-problems/#problem-degree-diameter-problem-for-graphs). Sections 5 and 6 give versions for parameters required to be equalities and a formula using integers alone. The output is a number and the neighbor lists of a particular optimizer. The formula has large integers. It gives no claim of practical performance, new table entries or a geometric description of the optimizers.

Here is the form of the answer. All parameters on the right are specified below by sums, products and powers. Put

$$
 M=1+\sum_{j=1}^k d^j,\qquad b=M+1,\qquad L=b^{Md}.
$$

For a polynomial $P$ in one variable with nonnegative integer coefficients, a positive integer $B$ and an index $J$ defined in Sections 2–4, put

$$
 F=[z^J]P(z),\qquad E=\lfloor \log_B F\rfloor.
$$

Then

$$
 \boxed{\displaystyle N(d,k)=\left\lfloor\frac{E}{L}\right\rfloor.}
 \tag{1}
$$

Take the low $Md$ digits of $E$ in base $b$, starting with the units digit. In successive blocks of $d$ digits these are the increasing neighbor lists, each padded on the right with zeros. Retain the first $N(d,k)$ blocks. In the directed cases read out-neighbors. For $d=0$ each block is empty. The same formula works for all three conventions by changing which rows occur in one product.

The expression for $P$ uses polynomially many additions and multiplications in $M+d+k+1$, with shared subexpressions. The coefficient itself can require exponentially many bits. In particular, this count of operations to **describe** the polynomial is no estimate of the work to extract the answer. There is no summation over candidate graphs in the definition of $P$. Its ingredients are walks in a complete graph and products of univariate factors indexed by potential neighbors. The key is to certify a restriction on **distinct** neighbors even though a single neighbor can occur many times in many walks.

For context on the problem see [Miller and Širáň](https://www.combinatorics.org/ds14), [Pineda-Villavicencio and Wood](https://arxiv.org/abs/1307.4456) and the [fixed-diameter asymptotic result of Cames van Batenburg and Korsky](https://arxiv.org/abs/2608.03965). The sparse moment argument below is related to the neighborliness method of [Donoho and Tanner](https://people.maths.ox.ac.uk/tanner/papers/NonNegative-R5.pdf). We include its proof, with a converse for testing support size alone.

## 1. How many linear measurements detect a degree bound?

For a nonnegative vector $u$ indexed by labels $a=1,\ldots,m$ write

$$
 \mu(u)=\left(\sum_a u_a a^r\right)_{0\le r\le 2d}.
$$

If $\mu(u)=\mu(v)$ and $v$ is nonnegative with at most $d$ nonzero entries, then $u=v$. In fact let $S$ be the support of $v$. Integrate the polynomial

$$
 \prod_{a\in S}(x-a)^2
$$

against the two atomic measures. The integrals agree and the second is zero. Thus $u$ is supported on $S$. The masses agree by interpolation of the point indicators on $S$. The empty product works for $S$ empty.

There is a sharp converse. For $m\ge 2d+1$, any real linear measurements that suffice to decide, for every nonnegative input, whether its support has size at most $d$, must have rank at least $2d+1$. Indeed, otherwise take a dependence among $2d+1$ columns. The positive and negative parts of the relation give two nonnegative vectors with the same measurements, with disjoint supports $S,T$ and $|S|\le |T|$ after interchange. Then $|S|\le d$ and $T$ is nonempty. Add the same vector to both, positive exactly on $S$ and on $d-|S|$ labels outside $S\cup T$ if that many are available. If fewer are available, use all outside labels. The smaller support now has size at most $d$, and the larger one has size either $d+|T|$ or $m$, both greater than $d$. This is impossible. With rational measurements the dependence can be scaled to integers, so the lower bound also holds for unrestricted nonnegative integral inputs. This converse concerns arbitrary multiplicities. It does not impose an information bound on encodings with a fixed cap on multiplicities.


## 2. Walk factors

Every order is at most $M$, since from one vertex there are at most $d^j$ walks of length $j$. In all of the following sums $1\le n\le M$. Use vertices $1,\ldots,n$ and the following rows.

* In the undirected case there is one row for each vertex.
* For out-degree alone there is one outgoing row for each vertex.
* For both bounds there is also one incoming row for each vertex.

For uniform indexing reserve $M$ primary rows and $M$ secondary rows, leaving unused rows blank. The primary row at $i$ has number $i$ and the secondary row there has number $M+i$. Denote the active rows by $I_n$. Write $e_{i,a}$ for a vector with $2M$ blocks of length $2d+1$, zero except for block $i$, which is

$$
 (1,a,a^2,\ldots,a^{2d}).
$$

For a step $i\to j$ with $i\ne j$ put

$$
 w_{ij}=
 \begin{cases}
 e_{i,j}+e_{j,i}&\text{undirected},\\
 e_{i,j}&\text{outgoing only},\\
 e_{i,j}+e_{M+j,i}&\text{both directed bounds}.
 \end{cases}
$$

Use temporarily the notation $X^v$ for a monomial with vector of exponents $v$. Put $A_{ii}=0$, $A_{ij}=X^{w_{ij}}$ off the diagonal and form

$$
 W_n(X)=\prod_{i\ne j}\left((\mathrm{Id}+A)^k\right)_{ij}.
 \tag{2}
$$

The product is over ordered pairs even for undirected graphs. An empty product equals one. Each term chooses, for every pair, a walk of length $k$ with waiting allowed. Its exponent records the moments of all edge-use multiplicities at all active rows. A waiting step contributes nothing. An undirected edge is recorded at both ends regardless of the direction traversed.

For the upper-bound conventions one can use $W_n$ alone. We include the following factor to make the support statement exact even for edges unnecessary for short paths. Let $\mathcal E_n$ consist of all $i<j$ in the undirected case and all $i\ne j$ otherwise. Set

$$
 U_n(X)=W_n(X)\prod_{(i,j)\in\mathcal E_n}(1+X^{w_{ij}}).
 \tag{3}
$$

Every walk term together with the optional single uses from this product determines a graph by its support. Conversely every graph of diameter at most $k$ occurs. Choose short walks inside it and supply all unused edges in (3). The multiplicities on distinct occurrences add even when the same edge is supplied twice. A bound for their sum **at any one row** is

$$
 H=(k+1)M^2.
$$

Indeed there are at most $k n(n-1)$ nonwaiting steps and at most $n(n-1)$ optional uses. Each contributes at most one to a given row.

## 3. Row factors and the neighbor digits

For a row $i$ with underlying vertex $v$ process the labels $a\in\{1,\ldots,n\}\setminus\{v\}$ in increasing order. Define

$$
 c(i,h,a)=
 \begin{cases}
 a b^{(i-1)d+h-1}&i\le M,\\
 0&i>M
 \end{cases}
 \qquad(1\le h\le d).
$$

Start with $D_0=1$, $D_h=0$ for $1\le h\le d$. At label $a$ replace the array simultaneously by

$$
 D'_0=D_0,\qquad
 D'_h=D_h+
 D_{h-1}\,t^{c(i,h,a)}
 \sum_{\ell=1}^{H} X^{-\ell e_{i,a}}
 \quad(1\le h\le d).
 \tag{4}
$$

Use the final row factor $R_i=\sum_{h=0}^d D_h$. Induction shows that a term of $D_h$ selects $h$ distinct increasing labels, each with one positive multiplicity at most $H$. It subtracts the corresponding moments and writes each primary label into its appointed digit. Here and below, a term means a choice in the distributive expansion, so equal monomials can have multiplicity.

Consider the Laurent polynomial

$$
 Q(X,t)=\sum_{n=1}^M t^{nL} U_n(X)\prod_{i\in I_n}R_i(X,t).
 \tag{5}
$$

In the coefficient of $X^0$, each walk and optional-use record agrees in every row with a record on at most $d$ labels. By Section 1 the two multiplicity vectors agree exactly. No compatibility restriction between different $R_i$ has to be imposed. It follows from the common walk and optional-use record, including reciprocity for undirected edges. Conversely, any graph meeting the degree and diameter bounds has a realization in (3), and its actual row multiplicities give choices in (4) with total exponent zero.

All coefficients are nonnegative. Thus the powers of $t$ occurring in this constant term are precisely

$$
 nL+C(G),\qquad 0\le C(G)< L,
 \tag{6}
$$

where $C(G)$ writes the padded lists of an admissible labeled graph $G$ in the specified positions. In particular the support of the constant term gives **all** optimizers at the top order, even though different graphs can carry different weights. The singleton guarantees a nonzero constant term for the upper-bound conventions.


## 4. The ordinary coefficient

Take

$$
 B=1+M\,(M+1)^{kM^2}\,2^{M^2}(1+H)^{2M^2}.
$$

Each ordered pair has at most $(M+1)^k$ walk choices. The optional uses have at most $2^{M^2}$ choices, and there are at most $2M^2$ row-label positions with $1+H$ possibilities at each. Hence $Q(1,1)< B$, so each coefficient in the constant term is less than $B$.

List the $s=2M(2d+1)$ coordinates by block and then by increasing moment order, starting the coordinate indices at zero. Define

$$
 D=(M+1)H M^{2d},\quad q=2D+1,\quad
 \lambda(v)=\sum_{r=0}^{s-1}v_r q^r,\quad
 J=D\sum_{r=0}^{s-1} q^r.
$$

Each exponent coordinate in (5) has absolute value at most $D$. Indeed the positive record in a row has mass at most $H$ and the subtracted one has mass at most $MH$. Thus $0\le J+\lambda(v)\le 2J$. Equality of two such shifted exponents implies equality of the vectors by uniqueness of base-$q$ representation.

Set

$$
 P(z)=z^J Q\big((z^{q^r})_{0\le r<s},B\big).
 \tag{7}
$$

This is an ordinary polynomial. To avoid even intermediate negative powers, for each row-label position in (4) multiply both the skip and the take terms by $z^{H\lambda(e_{i,a})}$ after substitution, including the skip at $h=0$. The total shift in one summand is at most $J$ by the coordinate bounds. Supply the remaining shift in front of that summand.

Now $F$ is the constant term of (5) in $X$ evaluated at $t=B$. Its base-$B$ digits are exactly the coefficients of that constant term, without carries. Its highest occupied digit has index $E$. Equation (6) proves (1) and the stated construction, including the choice of one labeled optimizer in case of ties. This proof never assumes feasibility at all smaller orders.

## 5. Requiring the parameters to be attained

The following modifications can be used separately or together. They matter if “maximum degree $d$ and diameter $k$” is interpreted literally. In these versions $F=0$ means that the class is empty.

**Degree.** For each row retain $D_d$ and $\sum_{h<d}D_h$ separately. In multiplying the row factors carry two components for whether a full row has occurred. Start with $(1,0)$. On multiplying by a row with short part $S$ and full part $T$, use

$$
 (u,v)\longmapsto (uS,\ v(S+T)+uT).
$$

Retain the second component. This tests equality for the maximum over the specified rows. To require both directed maxima separately use the test once on each group. For prescribed regularity use only $D_d$ in the relevant rows. The optional factors in (3) ensure that a graph realizing equality is retained even when the chosen walks omit some edges.

**Diameter.** For $k=0$ keep just $n=1$. For $k>0$ omit $n=1$ and require vertices 1 and 2 to have directed distance $k$ in that order, using ordinary distance for undirected graphs. An extremizer of diameter exactly $k$ can always be labeled this way. The upper bound is still given by (2). For the lower bound we use heights in $\{0,\ldots,k\}$ with $h_1=0$, $h_2=k$ and

$$
 h_j-h_i\le 1
 \tag{8}
$$

on each arc, in both directions for an undirected edge. These imply the desired lower bound by summing along paths. Conversely take distances from vertex 1.

Here is how to enforce the heights **within the same coefficient**, retaining a polynomial-size expression. Add three coordinates per vertex, disjoint from the old blocks. Replace every step monomial $X^{w_{ij}}$ in (2) and (3) by a sum over allowed endpoint heights $a,c$ satisfying (8) and the fixed endpoint rules. In addition to $w_{ij}$, the exponent now records $(1,a,a^2)$ at $i$ and $(1,c,c^2)$ at $j$. A wait still has weight one. For each vertex $i$ include one extra factor

$$
 \sum_{u=1}^H\ \sum_{a\ \mathrm{allowed\ at}\ i}
 X_i^{-(u,ua,ua^2)},
$$

where $X_i$ here uses just the new triple. Each vertex has a positive number of incidences because $n\ge 2$ and all pairs communicate. That number is at most $H$ even when incoming degrees are unrestricted. Zero total in a triple forces the sum of squared deviations from $a$ to vanish, so the incidence heights at that vertex coincide. This is exactly (8) with one common height per vertex. Conversely a valid height assignment cancels all triples.

For this version increase $s$ by $3M$, keeping unused triples zero, and replace $D$ by $D+2H(k+1)^2$ and $B$ by

$$
 1+(B-1)(k+1)^{2H}\big(H(k+1)\big)^M.
$$

These bound the new coordinate magnitudes and all choices, respectively. Rebuild $q,J,P$ with the enlarged parameters. The triples can be shifted into nonnegative powers by reserving $(H,Hk,Hk^2)$ for each new factor. The proof of (1) now gives an extremizer with the specified equalities whenever one exists.


## 6. An integer expression and its scale

For every choice above set $Y=B^{(M+1)L}$. All powers of $t$ in (5), even before selecting the constant term, are below $(M+1)L$. The total number of terms counted with multiplicity is less than $B$. Thus $P(1)<Y$, and the following can replace coefficient extraction:

$$
 F=\left\lfloor\frac{P(Y)}{Y^J}\right\rfloor
 -Y\left\lfloor\frac{P(Y)}{Y^{J+1}}\right\rfloor .
$$

Indeed no coefficient reaches the radix. Only integer additions, products, powers and Euclidean divisions are needed here. The logarithm in (1) denotes the index of a leading digit. It too can be obtained by integer comparisons using the upper bound $(M+1)L$.

To quantify the scale, let $A_0=M+d+k+2$. The exponents in (7) have bit length

$$
 O\big(M(d+1)^2\log A_0\big),
$$

since $\log q=O((d+1)\log A_0)$ and $s=O(M(d+1))$. The same bound holds for the bit length of $(M+1)L$, and $\log B$ is polynomially bounded in $A_0$. The sums and products in (2)–(5) have descriptions of polynomial size in $A_0$ by ordinary matrix multiplication and the recurrence (4). Powers can be built by repeated squaring. The shift prescription after (7) keeps all intermediate exponents within the same bit-length bound. In the integer version $P(Y)$ has at most $(2J+1)\log_2 Y+1$ bits. Thus the enormous integers can all be kept within

$$
 \exp\big(O(M(d+1)^2\log A_0)\big)
$$

bits, with polynomially many integer operations in $A_0$. To see this also for intermediate products, every partial product uses at most the stated number of walk steps, row positions and height incidences, with shifts bounded by $J$. Powers needed for digit comparisons can be restricted to exponents at most $(M+1)L$.

The formula is an algebraic determination at every pair of parameters, of the sort one can obtain by coefficient extraction. It leaves open the structural problem of finding simple families of optimal graphs, and can cost more than direct enumeration. In particular, it supplies no new sharp asymptotic estimate for the defect from the Moore bound.
