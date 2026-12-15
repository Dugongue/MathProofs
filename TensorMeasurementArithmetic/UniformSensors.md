# A single extra tensor copy removes a computability obstruction

Two stations read the same hidden tensor. Each station must choose its sensors before it knows its partner. The decoder knows which stations reported. With a fixed substitution budget, the least number of tensor copies needed for a common design can differ from the least number needed for a **computable** design.

In the smallest example below, every finite network can be served by one-copy sensors. A single design even serves the entire countable network. Yet no algorithm can produce such a station assignment. With two copies, an identical sensor at every station suffices. The underlying full-subrank test has the same answer at every positive power. If one instead allows the algorithm to revise its one-copy settings until they stabilize, Section 6 gives a sharp exponential rate for the worst number of revisions.

## 1. Model and classification

Fix $d\ge2$ and $b\ge1$. Put

$$
 M=2^d-1,\qquad m=bM+1,\qquad e=b(M-1).
$$

A graph specifies pairs of stations that may have to cooperate. It has at least one edge. On a challenge the two endpoints of an edge receive access to the same integral three-tensor $T(x)$, where $x\in\{0,1\}^d$ is hidden. At copy number $a\ge1$, a sensor is a binary scalar

$$
 \langle u\otimes v\otimes w,T(x)^{\otimes a}\rangle\bmod 2.
$$

Each covector is arbitrary on its grouped mode. Assign each station a list of $m$ such sensors, with repetitions permitted. The lists are fixed across challenges, with no adaptation to the partner, the signal or the readings. An adversary may substitute up to $e$ arbitrary bits in the concatenated $2m$ replies. A decoder knowing the edge and its lists must decide full integral subrank without error. A computable assignment is a total algorithm returning the list from a station index. The decoder can always be obtained uniformly by a finite table search.

**Theorem 1.** For each $d$ there is a single tensor family $T(x)$, with just $d$ varying entries, independent of the graph and $b$. Its full integral subrank at every positive power is equivalent to $x=0$. Over every field and every nonzero finite commutative ring it always has full subrank. For all graphs as above, the following classification holds.

| Copies | Exact designs |
| --- | --- |
| $1\le a\le d-2$ | Impossible even for one edge |
| $a=d-1$ | Equivalent to a proper $M$-coloring of the graph |
| $a\ge d$ | A constant computable assignment works |

The equivalence in the middle row is by fixed computable transformations in both directions, applied at each station separately. With $d-1$ copies, just one additional marked erasure alongside the $e$ substitutions makes even a single edge impossible.

**Theorem 2.** Fix the same $d,b$ and use $d-1$ copies. For every effectively closed set of infinite binary sequences one can construct a computable graph with computable finite neighbor lists, of maximum degree $2M-1$, for which finding a successful assignment and finding a member of the closed set reduce computably to each other. In particular the equivalence holds relative to every oracle.

There is a uniformly computable family of these graphs, given by a natural number index, on which

* existence of a design is $\Pi^0_1$-complete,
* existence of a computable design is $\Sigma^0_3$-complete, with hardness already on instances admitting a design.

Completeness is under computable many-one reductions. The graph-coloring connection with effectively closed classes is classical. [Remmel's graph coloring theorem](https://www.sciencedirect.com/science/article/pii/0168007286900515) gives even an effective one-to-one correspondence up to color permutations for suitable graphs. We give explicit reductions to keep the degree bound and the precise sensor constraints visible.

## 2. A fixed arithmetic signal

Here is a direct construction from two alternative linear systems. For $i=1,\ldots,d$ impose

$$
 2y_i=x_i,\qquad 3z_i=x_i
$$

as two **alternative systems**, with a common choice of system for all $i$. Equivalently introduce $s$ and impose

$$
 s^2=s,\qquad s(2y_i-x_i)=0,\qquad (1-s)(3z_i-x_i)=0 .
$$

For control of parameter entries, first introduce variables $h_i=x_i$ and replace all other uses of $x_i$ by $h_i$. Over the integers a solution exists exactly for $x=0$. Over a nonzero local ring at least one of $2,3$ is a unit, so one system always works. Over finite commutative rings choose separately in the local factors.

We detail the passage from these equations to a tensor. Use a separate pair of indices for each variable and each equation. Write $I$ for their union, $i^*$ for a mate, and $r_j$ for the first index of variable $Y_j$. The two matrix axes both have indices $\{0\}\sqcup I\sqcup\bar I$, of size $n$. Form a linear space by the following rules.

1. Off the core on $\{0\}\sqcup I$ allow only the $n-1$ independent positions $(i,\bar i),(\bar i,i)$.
2. The core $N$ is symmetric with $N_{0i}=N_{0i^*}$ and $N_{ii}=N_{ii^*}=N_{i^*i^*}$. For equation pairs also set $N_{0i}=0$.
3. In the pair for equation $f=0$ set the whole two-by-two block to the common value obtained from $f$ by replacing $1,Y_j,Y_jY_l$ by $N_{00},N_{0r_j},N_{r_jr_l}$ respectively.

Every unspecified entry, with copies counted once, is free. Take the slices to be the images of their coordinate basis. Full subrank means that integer linear maps on the three legs take this tensor to $\Delta_n=\sum_i e_i\otimes e_i\otimes e_i$, and similarly for the appropriate size over other rings or at a power.

A solution gives the vector $p$ with zeroth entry one, each variable value on its pair, and zero elsewhere. Then $pp^t$ lies in the slice span. Together with the auxiliary matrix units it gives paired outer products whose left and right vectors separately form bases. Choosing slice combinations and applying the two inverse bases yields $\Delta_n$. Tensoring yields all powers.

For the converse, suppose a power of exponent $a$ has full integral subrank and put $c=n^{a-1}$. The first two square maps $A,B$ and the selected slice combinations $L_j$ satisfy $A L_j B^t=E_{jj}$. Sum and take determinants. Both maps are unimodular, so the $L_j$ are outer products of paired columns of two unimodular bases. Suppress the column number and write the vectors in blocks $u_i,v_i$ of size $c$. The matrix rules hold on the blocks $u_i v_j^t$ since they hold in the first tensor factor. Symmetry here exchanges the outer indices alone.

For each $\bar i$, select $c$ columns independent over the rationals in that left block row. In each of them, the right vector is supported only at $i$ by rule 1. The left vector can have no other auxiliary block. Core symmetry forces its core to be supported at $i$, and equality of the diagonal and mate entries kills that last core block. Reversing sides gives another $c$ columns of the opposite type. These classes are disjoint since their left supports are distinct.

In the remaining $c$ columns the zeroth blocks form unimodular bases on both sides, by factoring the two block triangular determinants. The forbidden positions against zero kill all auxiliary entries in these columns. Symmetry gives $u_i v_0^t=u_0 v_i^t$. Apply an integral functional taking $u_0$ to one to find $v_i=\lambda_i v_0$ with integral $\lambda_i$. Then $u_i=\lambda_i u_0$. Canceling the nonzero block $u_0v_0^t$ leaves exactly the original equations on the variable scalars. This proves the integral assertion at every power.

In the slice for $N_{00}$, each pair block for $h_i-x_i=0$ is a block of $-x_i$'s. These are the only varying entries in the whole tensor. Within each such pair subtract the first row from the second and the first column from the second, then negate the first row, applying these fixed changes on all slices. They preserve restrictions, and on the zeroth index and the selected first indices this slice is now

$$
 \operatorname{diag}(1,x_1,\ldots,x_d).
$$

This defines $T(x)$. Consequently a sensor at power $a$ can compute **every** polynomial function over $\mathbb F_2$ of degree at most $a$. Select this slice in each copy, take the right covector to be one on the indicated strings and zero elsewhere, and use the left covector to select one string for each desired monomial, padding products with ones. Conversely every sensor has degree at most $a$ by expansion, using $x_i^2=x_i$.

## 3. Substitutions force a coloring

For a station $v$ and a nonzero signal $x$, let $c_v(x)$ count the sensors giving equal replies at $0$ and $x$. For an edge $uv$, the distance between the two concatenated replies is $2m-c_u(x)-c_v(x)$. Two words have disjoint corruption sets with $e$ substitutions and $t$ marked erasures precisely when their distance exceeds $2e+t$. Indeed erase up to $t$ differing positions and split any remaining differences between the two error allowances. Conversely a common received word implies that distance bound in the opposite direction. The task is binary with a single positive signal, so no separations between negative signals are needed. With $t=0$ the exact condition is

$$
 c_u(x)+c_v(x)\le 2m-2e-1=2b+1\qquad(x\ne0).
$$

For $a=d-1$, each sensor agrees with its value at zero on at least one other signal. The sum modulo two of the values of any polynomial of degree below $d$ vanishes, since each monomial omits some variable. Thus both fibers have even size. It follows that $\sum_{x\ne0}c_v(x)\ge m=bM+1$. Choose as the color of station $v$ the first nonzero $x$ with $c_v(x)\ge b+1$. Adjacent stations cannot choose the same color.

Conversely for each nonzero $x$ the indicator of $\{0,x\}$ has degree at most $d-1$. The coefficient of the full monomial equals the parity of the truth table by the same summation argument. Use $b$ copies of each such indicator and one additional copy for the color. The edge inequalities hold exactly for different colors. With one extra erasure their right side would become $2b$, impossible since summing would give $2m\le 2bM$.

For $a\le d-2$, each sensor agrees with its zero value at at least three other signals. Indeed any nonzero Boolean polynomial of degree at most $a$ has weight at least $2^{d-a}$. For a nonconstant polynomial take a nonzero difference in one variable. It has degree at most $a-1$ on $d-1$ bits and each of its ones accounts for a one in the original pair. Induct from constants and apply the bound to the indicator of agreement with zero. Summing the edge inequalities would now give $6m\le M(2b+1)$, contrary to $b\ge1$. Finally for $a\ge d$ repeat the polynomial $\prod_i(1+x_i)$ everywhere. The distance is $2m$. This proves Theorem 1.

## 4. Which oracles can design a network?

An effectively closed class $P$ in binary sequence space is given by an enumeration of forbidden finite prefixes. Code it by countably many Boolean variables, one per bit. For each prefix impose the clause requiring a mismatch in some position. The empty prefix gives a contradiction.

We construct a graph from the enumeration. Fix a palette clique of $M$ vertices and label three of them true, false and base. Each Boolean variable and its negation form an adjacent pair, both connected to all palette vertices except true and false. The following construction uses only the three designated colors for new auxiliary vertices by excluding all other palette colors.

* A constraint that three literals are not all equal is realized by a fresh triangle, each vertex adjacent to its corresponding literal. If their colors agree the triangle has only two colors. Otherwise assign true opposite a false literal and false opposite a true one, then use base for the remaining vertex.
* A clause is a not-all-equal condition on its literals together with false. Pad by repeating false when necessary. For more than three arguments split the first two off using a fresh Boolean $z$. Impose not-all-equal on $(l_1,l_2,z)$ and on $(\neg z,l_3,\ldots,l_r)$. If the first two agree they force $z$ and the remaining test has exactly the original meaning. If they differ, choose $z$ to satisfy the remaining test. Iterate.

Use distinct numbered slots per enumeration stage, simulating only that many steps to determine the finite output at the stage. Unused vertices are isolated. This makes adjacency computable uniformly even if the enumeration stops producing prefixes. From a coloring one reads a member of $P$ by comparison with the palette. Given a member one obtains a coloring effectively, choosing the first solution of each finite auxiliary problem and using fixed colors on unused vertices.

To bound degrees, replace each vertex $v$ by copies $v_i$ for all natural $i$. Between consecutive copies place a private clique of size $M-1$, joining all its vertices to both copies. This forces equality and allows every common color. For each original edge $uv$ use one crossing edge $u_v v_u$. Each copy has at most $2M-1$ neighbors, each private vertex has $M$, and a complete neighbor list uses at most one original adjacency test. Colorings pass effectively both ways. The transformed graph always has edges, even when the enumeration is empty.

By Theorem 1 the same translations work for assignments of sensor lists. Thus for **every** oracle $Z$, there is a $Z$-computable assignment exactly when $P$ has a $Z$-computable member. Conversely, on any computable graph, successful assignments form an effectively closed class over a finite alphabet, since failure on an edge is finitely checkable. Coding lists by fixed-length binary strings gives the binary version.

## 5. Two different decision problems

Use all enumerating programs as indices in the preceding construction. Nonexistence of a design has a finite obstruction by finite branching of the tree of assignments on initial segments. Equivalently if every initial segment can be assigned, choose successively a child with arbitrarily long extensions. This proves the $\Pi^0_1$ upper bound. For hardness forbid the empty prefix if a specified machine halts.

Existence of a computable assignment has the form “there is a program such that for every initial segment there is a stage by which all its lists have been returned and pass every internal edge test.” This gives $\Sigma^0_3$ membership.

For the matching lower bound start with any predicate

$$
 \exists j\ \forall y\ \exists z\ R(p,j,y,z)
$$

with computable $R$. For stage $s$ let $l_j(s)$ be the largest $h\le s$ such that every $y<h$ has a witness $z\le s$. These nondecreasing lengths tend to infinity precisely for successful $j$.

Use binary coordinates $(i,n)$ for pairs of naturals. Against each candidate program $\varphi_i$ act at most once. At stage $s$ inspect $i,n\le s$ by bounded simulation. For an unacted $i$, if some $n$ satisfies

$$
 n\ge \max_{j\le i}l_j(s)
 \quad\text{and}\quad
 \varphi_i(i,n)\text{ has returned a bit by stage }s,
$$

choose the least such $n$ and require the opposite bit at $(i,n)$. These are effectively closed constraints, as each forbidden coordinate value is a finite union of forbidden prefixes. There is always a sequence satisfying them because no coordinate is constrained twice.

If no $j$ succeeds, for each $i$ all the relevant lengths are bounded. Every total binary program is eventually contradicted, by considering a sufficiently large $n$. If some $j$ succeeds, for each $i\ge j$ and given $n$ simulate until $l_j(s)>n$. No later constraint can affect $(i,n)$, so obey any existing constraint there and put zero otherwise. The finitely many $i<j$ contribute at most one constraint apiece and can be hardcoded. Hence a computable sequence exists exactly for the given predicate. This proves Theorem 2 even with the promised existence of a design.

For a concrete separation take $d=2,b=1$. A station has four binary sensors and an edge tolerates two substitutions in eight replies. Use the last construction with $R$ identically false. Every finite subnetwork has a one-copy solution, findable by finite search, and a global one-copy solution exists. Every computable station assignment needs at least two copies to work globally. At two copies the same repeated zero test works on every graph. The obstruction is in choosing compatible local sensors in advance. Each individual edge has only four possible signals and a finite decoding table.

## 6. The exact exponential rate of revisions

Number stations starting at zero. Suppose a total computable procedure outputs a proposed sensor list $A(v,s)$ for station $v$ at stage $s$, eventually constant at each station, and that the limiting assignment works. No correctness is required before stabilization. Define

$$
 J_A(N)=1+\max_{v<N}\#\{s:A(v,s+1)\ne A(v,s)\}.
$$

**Theorem 3.** At $a=d-1$, every computable graph admitting a design admits such a procedure with $J_A(N)\le M^N$ for all $N\ge1$. There is a single computable graph with computable neighbor lists of size at most $2M-1$ admitting a design, for which every such procedure satisfies

$$
 \limsup_{N\to\infty} J_A(N)^{1/N}\ge M.
$$

Thus the rate is exactly $2^d-1$ in the worst case. At $a=d$ it is one. The lower bound uses an explicit station numbering. The rate is not asserted to be invariant under arbitrary changes of numbering.

**Upper bound.** At stage $s$ take the lexicographically first proper coloring on the first $s$ stations and fill the remaining positions by the least color. This is computable by finite search. Every fixed prefix is lexicographically nondecreasing since every later finite coloring restricts to a legal earlier one. Consequently the first $N$ positions change jointly at most $M^N-1$ times. Their limits form a proper coloring, and the stationwise construction in Theorem 1 gives the bound on lists.

**A class requiring many revisions.** Use the alphabet of $M$ colors. Enumerate all partial computable tables $B_i(j,s)$ of proposed letters. For each pair $(i,t)$ of nonnegative integers put

$$
 q=i+t+4,\qquad l=q^2,\qquad H=\left\lfloor M^l/2^q\right\rfloor.
$$

In parallel for all pairs, inspect successive stages $s$ of table $i$ in order, waiting at each stage until the first $l$ letters are defined and legal. Forbid each new prefix seen, stopping after $H$ distinct prefixes for this pair. The union of all forbidden cylinders has uniform product measure at most

$$
 \sum_{i,t\ge0}2^{-(i+t+4)}=1/4 .
$$

This defines a nonempty effectively closed class $P$ of $M$-ary sequences. If a total table converges pointwise to a member of $P$, its first $l$ letters must have taken more than $H$ distinct values as a tuple, for every $t$ at its index $i$. Otherwise their final prefix would have been forbidden.

**One station per letter.** Modify the coloring construction to code this $M$-ary class with one distinguished vertex per letter, unrestricted among the palette colors. For a forbidden prefix require that at least one of its letters differs from the specified color. Introduce Boolean selectors for the positions of this prefix and use Section 4 to require that at least one selector is true. It remains to enforce the implication that when a selector is true, its letter vertex $v$ differs from a specified color $p$.

For each color $j\ne p$ make a vertex taking color $j$ when the selector is true and $p$ otherwise. Such a transfer from one two-color alphabet to any other can be made with triangles. Restrict a vertex to a prescribed pair by excluding the other palette colors. In a triangle with pairs $\{c,d'\},\{c,f\},\{d',f\}$ for distinct colors $c,d',f$, the first vertex determines the second bijectively. This changes one letter of a pair. Iterate along overlapping pairs and reverse the final bijection if needed by an edge on the same pair. Now join all these transferred vertices to a fresh vertex $w$, also adjacent to $v$. If the selector is true, $w$ is forced to $p$. If false, $w$ has a choice of at least two colors before accounting for $v$. This proves exactly the required implication and permits an effective extension of any satisfying assignment.

Use the copy chains of Section 4 to bound degrees again. Give the distinguished copy numbered zero of each letter vertex the successive station numbers **outside** $\{1,2,4,8,\ldots\}$, in letter order. Use the powers of two for the other vertices in a computable enumeration, including the distinguished palette copies. This is a computable numbering with computable inverse and finite computable neighbor lists. The first $l$ letters and the fixed palette copies occur among the first $N_l=l+O(\log(l+2))$ stations for large $l$.

**Counting revisions.** Given any procedure $A$ converging to a design on this graph, translate its proposed lists to colors by Theorem 1 and label each distinguished letter by its color relative to the proposed palette. Use fixed defaults when an intermediate list or palette is invalid. This gives a total computable table $B_i$ converging to a member of $P$. A change to its first $l$ letters requires a change at some station among the first $N_l$. Hence

$$
 N_l J_A(N_l)\ \ge\ H .
$$

Keep $i$ fixed and let $t$ grow. Since $q=\sqrt l$ and $N_l/l\to1$, taking $N_l$-th roots gives the lower bound. In particular the obstruction persists even when transient settings may be inconsistent on every edge. $\square$
