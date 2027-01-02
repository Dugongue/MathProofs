# One valuation for orders, labelled extremizers and isomorphism classes

Here we combine the [binary carry identity](Determinants.md) with the [bounded diameter conditions](Diameter.md). A single integer gives all orders at once, with one digit at each order. That digit contains both the *set* of labelled graphs and the number of isomorphism classes. No list of candidate graphs or permutations enters the expression. Counting power, factorial and valuation as single operations, the description length is polynomial in the order bound and the lengths of the input parameters. The **bit lengths** can be much larger than the exhaustive list. Use the separate compression theorem for bit bounds.

## 1. A general transfer for Boolean conditions

Let $x_1,\ldots,x_s$ be bits, let the nonnegative integer multiplicity of setting bit $i$ to one be $b_i\ge1$, and let a fixed acyclic list of Boolean conditions be given by conjunctions and negations with specified output one. Internal wires count as bits, with weight one, and are uniquely determined by the inputs. Several outputs may be required.

Make a quadratic penalty $E$ by adding the following terms for each gate and required output:
$$
 \begin{array}{c|c}
 z=x\land y & xy-2xz-2yz+3z\\
 z=1-x & (z+x-1)^2\\
 z=1 & (1-z)^2.
 \end{array}
$$
Reduce each $x_i^2$ to $x_i$. The first term is $3z$ for two zero inputs, $z$ for one zero input and $1-z$ for two one inputs. Thus each term is nonnegative on bits and vanishes precisely at the specified condition. Constants and repeated inputs are allowed. Put $F=1-E$. In particular $F$ is multiaffine and $F>0$ precisely for accepting assignments.

Let $H$ be a power of two exceeding the sum of absolute coefficients of $F$, $P=4H$, $Q=4P$. Put
$$
 L_i=\prod_{j<i}(1+b_j),\quad
 A_i=\frac{Q^{L_{i+1}}-1}{Q^{L_i}-1},\quad
 U=\frac{Q^{L_{s+1}}-1}{Q-1},\quad
 Z=U F(1-1/A_1,\ldots,1-1/A_s).
$$
With $X=HU+Z$, $X'=X+PU$ and $Y=(P-1-H)U$ the nonnegative integer
$$
 \mathcal W=\nu_2\!\left(\frac{(X'+Y)!\,X!}{X'!\,(X+Y)!}\right)
       = \sum_{\text{accepting }x}\prod_{i:x_i=1} b_i \tag{1}
$$
uses a single binary valuation. Indeed the mixed-radix coefficient argument in [§2](Determinants.md) represents each assignment with precisely the stated multiplicity and coefficient $F(x)$ in $Z$. In $X$ the corresponding block is $H+F(x)$, so adding $Y$ produces a carry across $P$ exactly for $F(x)>0$. The extra $P$ in $X'$ counts one more carry just in those blocks, with the last bit absorbing it. This proves (1) by the factorial identity there.

One may even insist on a determinant in the input. Write $F(z)=c+l^tz+z^tTz$ with strictly upper triangular $T$. Then
$$
 F(z)=\det\begin{pmatrix}I&z\\-z^tT&c+l^tz\end{pmatrix}
$$
by elimination. This identity is used after all squared variables have been reduced.

## 2. An orbit digit

Let $M=(d+1)^k$ and $e=M^2$. Use the following conditions, with $d,k$ nonnegative integers.

* Choose a nonempty initial interval of $[M]$ by its membership bits $a_i$, requiring $a_1=1$ and $a_{i+1}\le a_i$. Write $n$ for its length.
* Take $e$ adjacency bits $u_h$ in row order starting at $h=0$. Force loops and entries off the active interval to zero. For undirected graphs impose symmetry. Test row sums at most $d$ and, if desired for directed graphs, also column sums. Require reachability in at most $k$ steps between every two active vertices.
* Choose a bit $t$ and a permutation matrix on $[M]$. Require the permutation to fix all inactive points and preserve adjacency. When $t=0$ require the identity permutation. Force output bits $v_h=(1-t)u_h$.

Each condition has an unambiguous polynomial description. For a row count one may form the predicates “at least $j$ ones among the first $i$ bits” from the previous row of predicates by disjunction and conjunction. Test each row and column of the permutation matrix for exactly one. For permutation entries $p_{ir},p_{js}$ both set, impose equality of adjacency entries $ij$ and $rs$. For reachability start with the identity and take the $k$th power of identity joined with adjacency, using Boolean matrix products by repeated squaring. These conditions have size polynomial in $M$ and the bit lengths of $d,k$. There is no multiplicity from paths or witnesses to intermediate gates.

Define
$$
 A=2^{2^e},\qquad B=A(1+M!\,2^e).
$$
Give multiplicity $B$ to each $a_i$, $A$ to $t$, $2^{2^h}$ to $v_h$ and one to every remaining bit. Take $\mathcal W$ from (1). Then the base-$B$ digit of $\mathcal W$ at position $n$ is precisely
$$
 d_n=\sum_{\text{valid labelled }G\text{ of order }n}
             2^{\operatorname{code}(G)}
          + A\, n!\,c_n,\quad
 \operatorname{code}(G)=\sum_{h=0}^{e-1}2^h u_h , \tag{2}
$$
where $c_n$ counts isomorphism classes at that order. Indeed the branch $t=0$ contributes the first term by uniqueness of the identity witness. For $t=1$ the sum of automorphism orders over a labelled orbit is $n!$ by orbit–stabilizer. Padding fixes the other points. The first term is below $A$ by distinctness of the binary positions and $n!c_n\le M!\,2^e$. Thus no digit overflows.

The sharp order is $\lfloor\log_B\mathcal W\rfloor$ since order one is possible and $M$ bounds every admissible order by counting walks with loops. Its leading digit divided by $A$ and rounded down, then divided by the factorial of that order, gives the number of unlabelled extremizers. The highest set bit of the remainder modulo $A$ gives a canonical adjacency code, since the full set is closed under relabelling. The same extraction works at every feasible order. For counts alone one may fix $t=1$ with multiplicity one and omit the $v_h$, then use base $1+M!2^e$.

The earlier [walk moment formula](../DegreeDiameterMoments/README.md) already gives the order and an extremal graph. Here both orbit counting and recovery of every labelled extremizer are included, using only local quadratic penalties in the input to (1). Neither this identity nor a bound on its expression length supplies a simple formula for the Moore deficit.
