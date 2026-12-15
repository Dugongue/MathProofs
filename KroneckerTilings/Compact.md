# Polynomial witnesses for Kronecker coefficients near a simplex

A binary three-way table is a set of lattice points. Moving a point one unit toward a coordinate plane changes its margins. The rule below uses the reverse moves in three different orders. These orders prevent two first corrections from selecting the same table at the first energy level above a simplex. At the second level some selections can coincide. Under a restriction on repeated moves we account for the coincidences by a finite game with a unique strict saddle point whenever one exists.

**Scope.** The counted witnesses have polynomial length and deterministic polynomial-time tests in the unary size. The rule covers every instance one energy unit above the minimum, with no bound on partition lengths. It covers additional inputs by a linear programming test. This is partial progress on [ProofAtlas 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). General membership in $\#\mathrm P$ remains open here. The arguments are for independent review.

## 1. The family

Let $w=(\lambda,\mu,\nu)$ be a triple of partitions of $n\ge1$, with coordinates starting at zero. Let $\mathcal T(w)$ be the sets of $n$ **distinct** cells in the box of side lengths $\ell(\lambda),\ell(\mu),\ell(\nu)$ with respective one-dimensional margins $\lambda,\mu,\nu$. All shifted margins below use the same box. Write
$$
 G(w)=g_{\lambda,\mu,\nu^{\mathsf t}},
$$
where the superscript means conjugation. Thus to treat a specified Kronecker coefficient one can first conjugate any one of its partitions and use symmetry. The simultaneous conjugation of two indices preserves the coefficient because it twists two representations by sign.

A label $a$ specifies one axis and two consecutive levels $i,i+1$ on that axis. Write $w+a$ for adding one at level $i$ and removing one at level $i+1$ in its margin. This convention applies to ordered margins regardless of dominance. A **raise** in a table implements this change by moving an occupied cell into a vacant cell. A **drop** is the reverse operation.

**Theorem.** There is a positive counting rule for $G(w)$ under the two hypotheses
$$
 \mathcal T(w+a+b+c)=\varnothing\quad\text{for all labels, allowing repetitions},
 \qquad
 \mathcal T(w+2a)=\varnothing\quad\text{for every label}.
$$
A polynomial-time sufficient test imposes these same exclusions for real arrays with entries in $[0,1]$. This requires only polynomially many rational linear programs. On the recognized family the counting function belongs to $\#\mathrm P$, with zero output stipulated on inputs failing the test. The rule itself works under the stated integer hypotheses.

To locate the first layer, set
$$
 E(w)=\sum_i i(\lambda_i+\mu_i+\nu_i).
$$
Let $E_0$ be the sum of the $n$ smallest cell costs $x+y+z$ in the box, counting ties with multiplicity. If the box has fewer than $n$ cells then $G=0$ by the exterior model below. Otherwise every fractional table of mass $n$ costs at least $E_0$. Each raise reduces the cost by one. Hence $E(w)\le E_0+1$ implies both exclusions, and $E(w)=E_0+2$ requires only the repeated-label check. The same first-layer assertion holds using the minimum in the whole nonnegative octant since that minimum is no larger.

The minimum-energy case in the octant is the simplex-like rule of [Ikenmeyer, Mulmuley and Walter, Definition 3.3 and Lemma 3.4](https://arxiv.org/abs/1507.02955). In the present convention, conjugating one index instead of all three gives the same sign twist. The next layer requires deleting some tables.

## 2. The count

Order labels by axis and then level. For a label along the first axis, order possible drops by the location $(y,z)$ of their line, using increasing score
$$
 f_x(y,z)=(n+3)y-(n+2)z.
$$
Use $f_y(z,x)$ and $f_z(x,y)$ by cycling the variables in this formula. There are no ties because each coordinate ranges from $0$ to at most $n-1$. The first score also orders lines by $y-z$ and then $y$.

For each label $a$ and $B\in\mathcal T(w+a)$, drop along the first available line. Call the resulting table $A$ a **hit** of label $a$ from $B$. A drop always exists since the difference of the two level sizes in $B$ is at least two. For any given $A$, recover every hit by trying its raises and checking the prescribed return drop.

Two distinct labels are **compatible** if they are on different axes or use disjoint pairs of levels on the same axis. Define a second kind of candidate to be
$$
 (a,b,D),\qquad a<b\ \text{compatible},\qquad D\in\mathcal T(w+a+b).
$$

At each $A$ with hits, pair the first hit in label order with each of the others. Section 4 proves that there is at most one hit per label and each pair is compatible. For each pair, apply the following instruction to its two raises on $A$.

* With disjoint cells, perform both raises to form $D$.
* With a common source, move that source to the opposite corner of the unit square formed by the two raises.
* With a common destination, move the opposite corner of the square to that destination.

Strike out the candidate $(a,b,D)$. The specified moves are legal, and no candidate is struck twice.

**Count one for each** table of $\mathcal T(w)$ without hits and each second candidate left unstruck. In particular, if all twice-raised sets are empty, only the tables without hits are counted.

For a witness of the second kind the strike test is local. Try all drops from $D$ of the two labels in succession in either order, then recompute the prescribed pairings at each resulting table. Each strike can be reversed this way, including the opposite-corner cases. There are at most $2n^2$ trials. Tables can be written as sorted lists of distinct cells. A type bit, fixed-width coordinate and label slots, and zero padding give unique polynomial-length encodings. All tests are polynomial in $n$.

For example take three margins $(2,1)$. There are four tables and each of the three once-raised margins has a unique table. The three hits all contain $(0,0,0)$ and are distinct. The unique survivor is
$$
 \{(1,0,0),(0,1,0),(0,0,1)\}.
$$

## 3. Why these two kinds of candidates suffice

Over $\mathbb C$, the weight space of the exterior power $\bigwedge^n(X\otimes Y\otimes Z)$ at $w$ has the binary tables as a basis, using dimensions the three side lengths. Its highest weight multiplicity at $w$ equals $G(w)$. Indeed, take the alternating part for simultaneous permutation of positions in $X^{\otimes n}\otimes Y^{\otimes n}\otimes Z^{\otimes n}$. Schur–Weyl duality gives the multiplicity of sign in the triple tensor product of Specht modules, which is the stated coefficient. See also the exterior-power formulation in [Ikenmeyer and Panova](https://doi.org/10.1017/fmp.2024.23).

Multiply the character by the three Weyl denominators $\prod_{i<j}(1-x_j/x_i)$, one for each alphabet, and extract weight $w$. The Schur alternant formula leaves precisely the highest weight multiplicity. For a constituent of highest weight $\eta$, a permuted $\eta+\rho$ can equal $w+\rho$ only in the dominant order, where $\rho$ is the descending staircase ending at zero on each axis.

A selected denominator factor shifts the required table weight upward by $j-i$ consecutive labels. No shift of total length at least three contributes. To see this, if a table exists at $v=w+\sum_a k_a a$ for $k_a\ge0$ of positive sum, then
$$
 \sum_a k_a\langle v,a\rangle
 =\|v-w\|^2+\langle w,v-w\rangle>0.
$$
Here labels mean the simple difference vectors, which are linearly independent, and dominance gives the last term nonnegative. Thus for some used label the earlier level has more cells than the later level. A drop exists, reducing that coefficient by one. Repeating would produce a forbidden triple shift.

At length two, the product of consecutive simple factors on one axis cancels the single factor spanning both steps. The remaining pairs are precisely the compatible ones. Consequently
$$
 G(w)=|\mathcal T(w)|-\sum_a|\mathcal T(w+a)|
       +\sum_{a<b\ \mathrm{compatible}}|\mathcal T(w+a+b)|.
$$
If a table receives $h>0$ hits, leaving it out of the first count accounts for one hit. Striking $h-1$ distinct second candidates accounts for the rest. It remains to prove that the strikes are valid and distinct.

## 4. Collisions of hits

A table $B$ at $w+a$ has no raise of label $a$ because of the exclusion at $w+2a$. Consequently its selected drop creates exactly one raise of that label, on the line used for the drop. This proves uniqueness of a hit for each label at its target.

Suppose $A$ receives hits of two labels. Two raises on the same axis must use disjoint cells. For adjacent levels a shared cell would have to be both occupied and vacant. We show that adjacent labels cannot both hit. Write their levels as $0,1,2$ locally, and let the raises be $1\to0$ on line $P$ and $2\to1$ on line $Q$. Perform both to form $D$. There can be no further raise in $D$ by triple exclusion. Thus on the three levels, $P$ in $D$ contains just $0$ and $Q$ contains just $0,1$. In fact $P$ has $0$ present and $1$ absent after the first raise, forcing $2$ absent, and likewise $1$ present on $Q$ forces $0$ present.

In the table after just the first raise, the first label can drop on either $P$ or $Q$. Selecting $P$ requires $P$ earlier than $Q$. After just the second raise the other label can drop on either line, requiring the reverse order. The same ordering is used at every level of the axis. This is impossible.

For disjoint pairs of levels on the same axis, the two drops from $D$ do not affect one another's lists. Each must be the first available drop in $D$ for its label. Thus $D$ and the labels uniquely recover the pair.

Now take two different axes, cyclically named $x,y$, with third axis $z$. The two raises are disjoint or have a common source or destination. In the latter cases use local coordinates $00,10,01,11$ on their square, with $00$ earliest in each coordinate.

* With common source $11$, the cells $01,10$ are empty. If $00$ were occupied then after the $x$ raise the $x$ drop from $00$ would be preferred to that from $01$. Thus $00$ is empty.
* With common destination $00$, the cells $10,01$ are occupied. If $11$ were empty then after the $y$ raise the $y$ drop from $10$ would be preferred to that from $00$. Thus $11$ is occupied.

In either case replacing $11$ by $00$ gives the required $D$. The two possible orders of raising through an intermediate cell are legal. In the common destination case first raise into $00$ and then fill the vacated site from $11$.

### A strict saddle prevents repeated charges

Fix this $D$ and the two labels. It has no further raise, so each of its local squares at fixed $z$ is closed toward $00$. Denote by $P$ and $Q$ the sets of all available $x$ and $y$ drops respectively in $D$. This includes lines outside the squares, which are unaffected by the other label.

For an alleged collision charged to $D$, let $p\in P,q\in Q$ be the first drops when reversing the raises in the two possible orders. From $D$ after drop $q$, the continuation of $p$ must be the preferred $x$ drop. Similarly after $p$ the continuation of $q$ must be the preferred $y$ drop.

Here are the precise continuations. Each original $x$ choice remains available after a $y$ drop unless they act in a common square, and conversely. In a common square where both choices exist there are only two possible patterns. The empty and full squares offer no choices, and the two-cell patterns offer choices along only one axis. Write $\delta(p,q)=0$ for choices in separate locations.

| Occupied cells of their common square in $D$ | Continuation of the $x$ drop after $q$ | Continuation of the $y$ drop after $p$ | $\delta(p,q)$ |
|---|---|---|---|
| $00$ | $01\to11$ | $10\to11$ | $1$ |
| $00,10,01$ | $00\to10$ | $00\to01$ | $-1$ |

In the first row $p$ initially drops $00\to10$ and $q$ drops $00\to01$. In the second they initially drop $01\to11$ and $10\to11$. Thus continuing $p$ changes its $y$ coordinate by $\delta$, and continuing $q$ changes its $x$ coordinate by the same amount. In each case the final table is determined by the pair. A drop may also create other choices. Ignoring these additional competitors only weakens the requirements on a preferred choice.

Form the array
$$
 H(p,q)=\frac{f_x(p)}{n+3}-\frac{f_y(q)}{n+2}+\delta(p,q),
$$
using the scores of the original lines. At fixed $q$, the continued $x$ choices have distinct scores, ordered by increasing $H$. At fixed $p$, the continued $y$ choices have distinct scores, ordered by decreasing $H$. Therefore a collision requires an entry that is the strict minimum of its column and strict maximum of its row. Two such entries in different rows and columns would give a strict cycle of inequalities around their rectangle. Two in the same row or column are also impossible. Thus at most one collision can charge this candidate, as claimed.

This proves the theorem. In particular a triple of coinciding hits presents no extra difficulty. Only two of its three pairs are used.

## 5. An exponential family at the first layer

Choose $m\ge1$, put $L=3m+3$, and begin with every nonnegative cell of cost less than $L$. Include the four boundary cells
$$
 (0,0,L),\quad u=(0,1,L-1),\quad(1,0,L-1),\quad(1,1,L-2).
$$
For each $i+j+k=m$ with $i\ge1$ and $j,k\ge0$, take the translate by $(3i,3j,3k)$ of either the three even permutations of $(0,1,2)$ or the three odd permutations. These choices occupy disjoint blocks and preserve all margins, since each coordinate sees each digit once. Let $B$ be the resulting table.

Now replace $u$ by $u+(1,0,0)$, obtaining $A$. Its margins $w$ are partitions. Indeed $B$ is closed under raises into the lower layers, in the sense that every predecessor of every occupied cell is already occupied. Its margins decrease weakly. Its level-size difference between $x=0$ and $x=1$ is at least two, because both $(0,0,L)$ and $u$ can drop along $x$ and no raise is available. The change preserves weak decrease.

All choices give the same margins, and $E(w)=E_0+1$ since $B$ fills the lower layers and otherwise uses only the boundary. The new cell in $A$ has occupied predecessors in the $y$ and $z$ directions. Its only possible raise is back to $u$. No other occupied cell can raise, since the only new vacancy has cost $L$. The drop from $(0,0,L)$ precedes the drop from $u$, so $A$ has no hit. Each choice therefore contributes one distinct witness, giving
$$
 G(w)\ge 2^{m(m+1)/2},\qquad
 n=\binom{L+2}{3}+4+3m(m+1)/2.
$$
In particular the first layer supports counts at least $2^{\Omega(n^{2/3})}$ with all three margin lengths unbounded.

## 6. A second polynomial test with no bound on total excess

Cut each axis between levels $i,i+1$ whenever the real table constraints at $w+a$ for their label are infeasible. This partitions each axis into consecutive blocks. Fix a constant $C\ge 1$. Suppose that for every triple of blocks of sizes $r,s,t$, either one size equals one or
$$
 rst\le C\log_2(n+1).
$$
Then $G(w)$ again has a $\#\mathrm P$ rule. The choice of cuts is deterministic.

Indeed, on the weight space at $w$ the simple raising operators across cuts have zero target space. Highest vectors are therefore exactly the highest vectors for the product of the general linear groups of the blocks, at the weights given by the corresponding consecutive parts of $w$. Here one uses the standard highest weight criterion in characteristic zero, since the simple raising operators generate all strictly upper triangular operators by brackets.

Split $X\otimes Y\otimes Z$ into summands indexed by triples of blocks. The exterior power of this direct sum decomposes by the exterior degree in each summand. Guess these degrees with sum $n$. On a summand of degree $d$, guess three local partitions of $d$ of lengths at most $r,s,t$ respectively. The local multiplicity is $G$ of that triple by the same alternating construction. For each individual block, combine its incident partitions in fixed order by the Littlewood–Richardson rule, guessing intermediate shapes and Littlewood–Richardson tableaux, with final shape the prescribed part of $w$. These choices implement exactly the tensor products on each block, so the product of local multiplicities times the number of such choices, summed over all guesses, gives $G(w)$.

To realize each local multiplicity by polynomial witnesses, a singleton axis forces its shape $(d)$ and the other two partitions must be conjugate, giving multiplicity one, or else zero. On a small block triple the exterior basis has at most $2^{rst}\le(n+1)^C$ members. Compute the dimension of the simultaneous kernel of the simple raising operators at the local weight by rational elimination. The matrices are explicit signed single-cell replacements on ordered exterior monomials. Their size and the bit lengths of their minors are polynomial by the determinant bound. Choose one integer from $1$ through that dimension. This last step is an algorithmic count. It uses only polynomial-size matrices. Standard fixed-width encodings and zero padding make all successful guesses unique per choice.

For example, use levels grouped into pairs $2i,2i+1$ with $0\le i\le M$ on every axis. Fill each block triple with $i+j+k<M$ completely. In each block triple with $i+j+k=M$ place the three local unit vectors of Section 2. Leave all others empty. Within each pair the local contributions to its two parts are either equal or ordered as two and one. Across consecutive pairs the full blocks in the earlier pair already cover every block location occupied in the later pair, so the margins are partitions. Giving both levels in each pair cost $i$ on the first axis, and similarly on the others, gives a global minimum at this mass. A raise across any pair boundary would decrease this cost, so every such boundary is cut. Thus each block triple has size at most eight. Yet one can raise the first-axis label at levels $0,1$ in each of the $M+1$ boundary blocks with $i=0$, independently. This gives arbitrarily long sequences of raises and shows why the block test goes beyond the two-level hypotheses.

## 7. Finite checks

The following checks concern examples only. In side lengths $r=2,3,4$ for the cubic box, use sizes $1$ through $8,7,5$ respectively. Retain sets with cost at most four above the box minimum. Group by ordered margins, allow trailing zeros, and keep weakly decreasing target margins satisfying the two integer exclusions. Shifted margins have lower cost, so the cutoff does not omit their tables.

There were 421 cases across the three box sizes, counting zero padding in different boxes separately. The tests checked 168 unordered pairs of hits at common tables, including pairs beyond those chosen for strikes. All obtained distinct valid second candidates within each instance. The local reverse tests recovered the strikes, and the counts agreed with the symmetric group character formula with one sign twist.

A separate constraint count tested 94 cases in the first two box sizes up to sizes eight and five respectively, with all double shifts absent. Choose a target table and, for each once-raised table with its label, a drop whose output differs from that target. Give each drop its zero-based rank in the preferred order as cost. The number of total-cost-zero assignments equals the number of surviving tables. This also checks the order convention independently of the collision analysis.
