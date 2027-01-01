# The order of projection degrees of greedy IPS certificates

[Grochow and Pitassi, Question 7.8 and the paragraph preceding it](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=42) ask which complexity degrees their certificates realize and whether clause order matters. We give an order embedding using just one family of minimally unsatisfiable implication chains. We also determine the arithmetic oracle degree for all minimally unsatisfiable formulas of width at most two.

**Theorem.** Over every field, one can order the clauses of the same minimally unsatisfiable 2-CNF family in ways indexed by subsets $A$ of the positive integers, giving certificate families $G^A$ with

$$
G^A\le_p G^B\quad\Longleftrightarrow\quad A\setminus B\text{ is finite}.
\tag{1}
$$

All these certificates have polynomial-size constant-depth arithmetic formulas with unbounded fan-in. Thus the degrees under p-projections contain an isomorphic copy of the partial order of subsets modulo finite differences. In particular they contain chains and antichains of cardinality continuum. This holds inside a single family of Hilbert-like certificate cosets as in [General Question 7.4](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=41).

For **every** polynomial-size family of minimally unsatisfiable 2-CNFs and every choice of orders, the certificates have polynomial-size syntactically multilinear arithmetic formulas. Consequently just the least c-degree occurs in this class.

We use the [p-projection and c-reduction conventions of the original paper](https://arxiv.org/pdf/1404.3820#page=39). Projections substitute variables or field constants and may identify variables. A family reduces by p-projection if such projections from indices $t(n)=n^{\Theta(1)}$ exist for all sufficiently large $n$. Families and orders are nonuniform. A c-reduction allows polynomial-size arithmetic circuits with oracle gates. The continuum assertion concerns p-projections. We do not classify all degrees for wider CNFs.

## 1. The ordered certificate

Use $b(1,x)=x$, $b(0,x)=1-x$. For a clause $C$ let $S_C$ be its variable set. Clauses use distinct variables and contain no complementary pair. The violation polynomial $f_C$ is the product of the $b(a_i,x_i)$ on $S_C$ for the unique falsifying local assignment. Given an unsatisfiable clause list, [the construction in Lemma 3.2](https://arxiv.org/pdf/1404.3820#page=27) gives

$$
G(x,Y)=\sum_C Y_C
  \sum_{a\,\mid\, C\text{ first false at }a}
       \prod_{i\notin S_C} b(a_i,x_i).
\tag{2}
$$

Here $a$ ranges over bit assignments. Indeed substituting the $f_C$ for the placeholders $Y_C$ completes the products, giving the sum of the weights of all assignments, which is one. The polynomial vanishes at zero placeholders and is linear in the placeholders. Labels $Y_C$ stay attached to their clauses independent of order. Thus the difference between any two orders is a linear syzygy of the same equations. Extra Boolean placeholders may be left unused.

## 2. A family with an adjustable number of disjoint implications

Take the clauses

$$
P=x_1,\qquad E_i=(\neg x_i\vee x_{i+1})\quad(1\le i<n),
\qquad Q=\neg x_n.
$$

They are minimally unsatisfiable. The implications propagate the initial one to the forbidden last position. Removing either unit permits a constant assignment, and removing an implication permits a single drop there.

For $0\le d\le\lfloor n/2\rfloor$ take the order

$$
E_1,E_3,\ldots,E_{2d-1},\quad P,\quad
\text{remaining implications in increasing order},\quad Q.
$$

Write $G_{n,d}$ for (2) with this order. The initial list is empty when $d=0$.

Every coefficient of a placeholder is a product of literal weights and factors

$$
1-x_i(1-x_{i+1})
\tag{3}
$$

on disjoint sets of variables, with at most $d$ factors of type (3), or is zero. To see this, fix the failed clause to its falsifying bits. Before or at $P$ the preceding conditions are disjoint implications. For a failure at a later implication $E_i$, all implications of index below $i$ have been checked, and $P$ has passed. Thus the bits through $i$ must be one. The only remaining preceding conditions are disjoint implications from the initial list. For a failure at $Q$ all bits must be one. In every case omit the weights of the failed clause, as in (2). An unforced bit sums to one, a forced bit gives its weight, and an intact two-bit implication sums to (3). A partially fixed implication just restricts its remaining bit. This proves the assertion and gives unbounded fan-in constant-depth formulas of size $O(n^2)$.

### A rank obstruction

For a polynomial on two disjoint groups of variables take the matrix of coefficients indexed by monomials in the first group and monomials in the second. A product of univariate polynomials has rank at most one for any partition, since it factors across that partition. This remains true after any substitutions of individual variables by univariate polynomials in possibly repeated target variables or by constants.

Expand each factor (3) as a sum of two products. Thus every projection of $G_{N,D}$ has rank at most

$$
(N+1)2^D
\tag{4}
$$

for every partition, by subadditivity. On the other hand, setting $Y_P=1$ and all other placeholders to zero in $G_{n,d}$ for $d\ge1$ gives

$$
\prod_{j=2}^d \big(1-x_{2j-1}(1-x_{2j})\big).
\tag{5}
$$

The first implication already passes because $x_1$ is fixed to zero by failure of $P$. Across odd and even indices each factor in (5) has matrix

$$
\begin{pmatrix}1&0\\-1&1\end{pmatrix}
$$

in the constant and linear bases. Their tensor product has rank $2^{d-1}$ over any field. Consequently

$$
G_{n,d}\text{ a projection of }G_{N,D}\quad\Longrightarrow\quad
d\le D+1+\log_2(N+1).
\tag{6}
$$

### Padding at the two ends

A sufficient condition going in the same direction is

$$
D\ge d,\qquad N-2D\ge n-2d.
\tag{7}
$$

Indeed set $a=2(D-d)$, retain positions $a+1,\ldots,a+n$ and relabel them $1,\ldots,n$. Give all earlier positions polynomial value one and all later positions value zero. Keep the placeholders of the internal implications. For $P$ use the incoming boundary implication $E_a$ if $a>0$, and otherwise the original $P$. For $Q$ use the outgoing boundary implication $E_{a+n}$ if $a+n<N$, and otherwise the original $Q$. Set the other placeholders to zero.

To check this projection, the initial list inside the retained segment consists of precisely its first $d$ odd implications. If present, the incoming boundary has even index and is checked after those and before any remaining internal implication. The outgoing boundary, if present, lies beyond the initial list since $a+n\ge2D$. Thus the retained clauses have the required order. On assignments with the prescribed outside bits, all discarded clauses pass, and the boundary clauses act as the two units. In (2) an outside bit with its weight present is forced to the prescribed value. If its weight is omitted at a failing boundary, the falsifying assignment of that boundary forces the very same bit value. Thus no extra assignment contributes and the projected coefficients are exactly the desired ones.

## 3. An exact comparison and the embedding

For a function $d(n)$ in the admissible range write $G[d]=(G_{n,d(n)})_n$. Suppose $D(n)$ is eventually nondecreasing, $D(n)=o(n)$, $D(n)/\log n\to\infty$, and $D(n^2)\ge2D(n)$ eventually. Then for any admissible $d$,

$$
G[d]\le_p G[D]\quad\Longleftrightarrow\quad
d(n)\le D(n^c)\text{ eventually for some integer }c\ge1 .
\tag{8}
$$

Indeed (6) and monotonicity give $d(n)\le D(n^b)+O(\log n)$ for some positive integer $b$, hence $d(n)\le D(n^{2b})$. Conversely use (7) at $N=n^{2c}$, where the second inequality holds since $D(N)=o(N)$.

For $n$ sufficiently large put

$$
L=\lfloor\log_2 n\rfloor,\qquad
k=\left\lfloor\sqrt{\log_2 L}\right\rfloor,\qquad
d_A(n)=L^2\,2^{e_A(k)},\qquad
e_A(k)=
\begin{cases}
k^2& k\in A,\\
(k-1)^2& k\notin A .
\end{cases}
$$

Use zero at the finitely many small indices where these conventions do not apply or $L^3>n/2$. We have $L^2\le d_A(n)\le L^3$ eventually. Since $e_A(k)$ never decreases as $k$ increases and $\lfloor\log_2(n^2)\rfloor\ge 2L$, each profile satisfies the hypotheses for $D$ in (8).

If $A\setminus B$ is finite then $d_A(n)\le d_B(n)$ eventually. Otherwise fix any integer $c\ge1$ and take arbitrarily large $k\in A\setminus B$. At

$$
n_k=2^{\,2^{k^2}}
$$

the value of the index in the profile is $k$ both for $n_k$ and for $n_k^c$, since $k^2+\log_2 c<(k+1)^2$ eventually. Thus

$$
\frac{d_A(n_k)}{d_B(n_k^c)}
=\frac{2^{2k-1}}{c^2}>1
$$

eventually on these indices. Equation (8) gives (1) for $G^A=G[d_A]$.

The negative direction even excludes sums of polynomially many projections with scalar coefficients from possibly different polynomially bounded source indices and with univariate substitutions. In (4) sum their ranks, which costs only another $O(\log n)$ after taking logarithms, and apply the same comparison.

For a continuum chain enumerate the rationals and take the sets of indices of rationals below each real number. Distinct cuts differ by infinitely many indices. For a continuum antichain encode finite binary strings by positive integers and take the sets of prefixes of infinite binary sequences. Distinct sequences have only finitely many common prefixes. An explicit increasing sequence also follows directly from (8) by using $d(n)=L^j$ for successive fixed integers $j\ge2$, adjusted at finitely many small indices. These use the same underlying clauses throughout.


## 4. The c-degree for all minimally unsatisfiable 2-CNFs

We give the argument for size measured in variables and clauses. Recall that a formula is syntactically multilinear when the two children of every multiplication gate have disjoint variable sets.

Consider the primal graph with one vertex for each occurring variable and an edge for each two-variable clause, ignoring parallel edges when convenient. We claim that this graph has a tree decomposition with at most six vertices per bag. This means that each vertex occurs in a nonempty connected set of bags of a tree and each edge has its ends in a common bag. A lone empty clause gives a trivial certificate and can be put aside.

Write $k$ for the number of clauses minus the number of occurring variables. The primal graph is connected, since otherwise one component would already give an unsatisfiable proper subformula. For $k\le1$ there are at most two edges beyond a spanning tree. Take a tree decomposition of the spanning tree by bags consisting of each vertex and its parent, with the root alone. Add one endpoint of each extra edge to every bag. This gives at most four vertices per bag.

For $k\ge2$ use the generation theorem of [Abbasizanjani and Kullmann, §1.1](https://arxiv.org/pdf/2003.03639#page=4), in particular [Lemmas 9.2 and 9.3](https://arxiv.org/pdf/2003.03639#page=59). At the graph level its consequences are the following.

1. Start from the cycle of equivalences with a final negation on $k$ variables, with adjacency only between cyclic neighbors. For $k=2$ there is just one adjacent pair.
2. A variable occurring twice with each sign can be split into two adjacent variables. Two of the old clause incidences move to the new variable, the others stay, and the two parts each have three occurrences. Other variables retain their occurrence counts. Thus each original vertex splits at most once during this stage.
3. Subsequently a clause can be replaced by two clauses through a fresh variable, subdividing that clause edge. These operations may be repeated.

Start with bags $\{1,i,i+1\}$ along the cycle for $2\le i<k$, or one bag for $k=2$. Replace each vertex in every bag by all its parts from step 2. This preserves the connected bag sets and covers every internal and external edge, with size at most six. Each subdivision of an edge $uv$ through a new vertex $w$ can be treated by attaching a leaf bag $\{u,v,w\}$ to any bag containing $u,v$. This proves the claim. Deleting clauses or fixing variables preserves the bound by restricting the bags.

A graph on $s$ vertices with such a decomposition has a separator of size at most six whose removal leaves components of size at most $s/2$. Assign each vertex to one of its bags. Take a centroid of the tree weighted by the number of vertices assigned to each bag, obtained by moving towards a side of weight greater than half as long as one exists. The centroid bag is the separator. Indeed a surviving vertex has all its bags on one side, and adjacent surviving vertices must lie on the same side.

Now take any coefficient in (2). Fix its clause variables to their falsifying bits, drop their weights, and impose the earlier clauses only. The coefficient is the weighted satisfying sum of the resulting instance on the remaining variables, including isolated variables. An empty clause gives zero, and an instance with no variables and no empty clause gives one. Use the separator just proved, summing over its at most $2^6$ assignments. For each term multiply the separator weights by the recursively obtained sums for the remaining components under this assignment. Reject failed clauses whose variables have all been fixed. Every product uses disjoint variables, since the components are disjoint and all separator values in them have been specialized to constants.

This gives polynomial-size formulas even without sharing. The depth of the recursion is $O(\log(s+1))$, and the total number of nonempty variable occurrences across calls at each next level is at most $2^6$ times the previous total, as each assignment partitions the remaining vertices among its components. The arithmetic cost per call outside its descendants is $O(1+s)$ for a call on $s$ variables, including binary additions and multiplications. Thus the total is polynomial. Finally multiply each coefficient by its own fresh placeholder and add, preserving syntactic multilinearity.

All these families therefore lie in VP and have the same least c-degree, since a polynomial-size circuit can ignore its oracle. In particular the order distinctions of (1) survive even where the oracle comparison gives just one class.
