# Positivity through the cubic term on arbitrary boards

**Theorem.** For every rectangular board $B\subseteq[m]\times[n]$, $m\le n$, and every hit number, there are nonnegative integers $c_0,c_1,c_2,c_3$ independent of the prime power $q$ such that

$$
H_d(B,q)\equiv \sum_{i=0}^3 c_i(q-1)^i\pmod{(q-1)^4}.
$$

This proves the cases $k\le4$ of [Chen and Selover, Conjecture 4.1](https://arxiv.org/pdf/2504.09300#page=9). They prove the cases $k\le2$ and polynomiality modulo the sixth power. For uniqueness on any unbounded subsequence, if two polynomials agree modulo $x^k$ there, divide their difference by the lowest power $x^j$ with a nonzero coefficient for $j<k$. The resulting nonzero constant coefficient would be divisible by unbounded $x$.

Write $x=q-1$. We use the [hyperplane recursion and flag interpretation](FormsHitFlags.md). Fix the positions of the $m$ dimension drops among the $n$ steps, treating any remaining steps after dimension zero as discards of weight one. The unadorned choices form a complete descending flag in the row space. At a drop from $V$ to $H$, a hit means that the intersection of the original column space with $V$ is not contained in $H$. Thus for a prescribed pattern of hits the flags contribute weights $q^e$, $e\ge0$, where $e$ depends only on the dimensions of intersections with coordinate spaces at the steps, as given by the recursion. We will prove positivity even with the positions and pattern fixed.

## Splitting a flag into coordinate components

For a flag on a set of row coordinates, the diagonal operators preserving all flag members form a subalgebra of the diagonal algebra. It consists precisely of the operators constant on the blocks of a partition. Indeed group coordinates having equal entries for every operator in the subalgebra. For each block and each other block, normalize a separating operator by subtracting a scalar and dividing by a nonzero scalar so that the values are one and zero respectively. Multiplication yields the block projection. This proof works even for two-element fields.

Consequently the flag is an interleaving of flags on these blocks, each **connected** in the sense of admitting no further coordinate splitting. At each drop exactly one block drops in dimension. Conversely connected flags on disjoint blocks with a prescribed interleaving have exactly those blocks, by restriction of diagonal operators. Coordinate intersection dimensions add, and whether a drop is a hit depends only on the dropping block and its column restricted to that block.

For $b$ coordinates in $c$ blocks the invertible diagonal group orbits of flags have size $x^{b-c}$, by the stabilizer just described. Both the pattern and the weight are constant on each orbit. We may therefore discard partitions with $b-c\ge4$ for our congruence. We need only blocks of size at most four. We treat flags of size at most three in a way that also controls the weights from any interleaved steps.

## Blocks of size at most three

One coordinate is immediate. A connected flag on two coordinates is a line with both entries nonzero, giving $x$ choices of identical intersection data. On three coordinates write a flag as a hyperplane $\ker y$ and a line spanned by $v$ in it. Use projective coordinates for $y,v$. Once their supports are given all coordinate intersection dimensions are fixed. The supports must together connect the three labels, since splitting occurs exactly when each support lies in one part of a common nontrivial partition. Put $s=|\operatorname{supp} y\cap\operatorname{supp} v|$. Then $s=1$ is impossible, and disjoint supports cannot connect all labels.

For $s=2$ one support is full and the other has size two. There are $x^2$ flags for each such pair, since the full vector is arbitrary and the supported partner is determined projectively. For $s=3$ there are $x^2(q-2)=x^2(x-1)$ flags. Given $y$ normalize the first product $y_i v_i$ to one. The second product is nonzero and cannot be minus one, and the third is determined.

The negative leading coefficient in the last expression cancels. Keep $v$ full and remove from the support of $y$ a single label avoiding the singleton columns, if any, of the first two drops in this block. Such a label exists. The only coordinate intersection whose dimension changes at the hyperplane stage is that singleton space. Hence the two support types give the same hit pattern. The exponent $e$ of the weight for the reduced support is at least that for full support, since a column dimension can only increase and the hit pattern is fixed. The paired contribution is

$$
x^2 q^e(x-1)+x^2 q^{e'}=x^2\big(xq^e+q^{e'}-q^e\big),\qquad e'\ge e.
$$

This is positive coefficientwise in $x$. With at most three units of $b-c$, there is at most one such block, so we can hold all other blocks fixed by support during this pairing. This proves the desired assertion whenever no block has size four. It also proves the positive count with no weights at all for every pattern on three coordinate spaces in dimension three, summed over all flags or just connected flags.

## Three remaining drops with a distinguished plane

We need the following fact. Let the ambient space be $W\oplus O$ with a plane $W$ and a line $O$. At each of three drops test a subspace of the form $T_i\oplus s_i O$ where $T_i\subseteq W$ and $s_i=0$ or $1$, writing $0O=0$ and $1O=O$. A mixed flag is one that does not split across $W,O$. For every prescribed hit pattern the number of mixed flags is

$$
x a + x^2 P(x)
$$

with $a\ge0$ an integer and $P\in\mathbb Z[x]$, uniform for fixed dimensions and coincidences of the $T_i$.

When at most two distinct lines occur among the $T_i$, use them as coordinate lines in $W$, completing to a basis as needed. Mixed flags have a connected block joining $O$ to at least one of these coordinates. The preceding proof gives the assertion, since splitting type is preserved by the pairing.

Suppose now $T_i$ are three distinct projective points $p_i$ on the projective line of $W$. Let $a,b$ below range over points of this projective line of size $q+1$. Write $X_i$ for the indicator $a=p_i$ and $Y_i$ for $b=p_i$. Every mixed flag has one of two forms.

1. Its plane contains $O$, so is $a\oplus O$, and its line is neither summand. For each $a$ there are $x$ choices of the line. The three hit indicators are
   $$
   (1-X_1,\quad s_2+(1-s_2)X_2,\quad s_3 X_3).
   $$
2. Its plane is the graph of a nonzero map $W\to O$ with kernel $a$, and its line projects onto $b$. There are $x$ choices for each pair $a,b$. The indicators are
   $$
   (1-(1-s_1)X_1,\quad (s_2+(1-s_2)X_2)(1-Y_2),\quad
   Y_3(s_3+(1-s_3)X_3)).
   $$

These formulas follow by intersecting with the test spaces. For instance in the graph plane the second test space cuts out a line over $p_2$ if $s_2=1$ or $a=p_2$, and zero otherwise. For the third test to contain the flag line requires $b=p_3$ and either $s_3=1$ or $a=p_3$.

Divide by the common factor $x$. Counts by these indicators are integer polynomials in $q$ by splitting the projective line into specified points and their complement. To check their values at $q=1$, count formally with total size two for the line. Any classification by at most two specified points has nonnegative counts. In form 2 the possible $b$ are classified by $p_2,p_3$, so only these two points contribute at $q=1$.

If $s_2=1$, form 1 tests at most two points of $a$. For each contributing $b$ in form 2, at most $p_1,p_3$ are tested on $a$. All counts are nonnegative.

If $s_2=0$, form 1 can have a negative count only for $s_3=1$, when the complement of all three points contributes $-1$ to pattern $(1,0,0)$. In form 2 the choice $b=p_2$ gives last two indicators zero and first indicator one for at least one formal choice of $a$. This compensates that deficit. The choice $b=p_3$ can have a negative count only when $s_1=s_3=0$, again from the complement of all three points and again $-1$ at $(1,0,0)$. Now form 1 has no deficit and the same $b=p_2$ contribution compensates. This proves the fact.

It follows also that for **any three subspaces in dimension three**, the number of flags with prescribed hit pattern is polynomial with nonnegative value at $q=1$ for fixed arrangement type. Indeed three subspaces either are simultaneously coordinate or admit the displayed plane and line splitting. For three lines take their span if it is a plane, and for three planes use duality. For two distinct lines and a plane take the span of the lines as $W$, and if the given plane differs from $W$ take $O$ in it outside $W$. Duality handles two planes and a line. At most two proper nontrivial subspaces can always be made coordinate. For flags splitting across $W,O$ fix the position where $O$ disappears. The flag on $W$ then tests at most two points, giving the assertion for those flags as well.

## A connected block on four coordinates

Such a block accounts for the full three units of $b-c$. All other blocks are singletons. We can replace every weight by one modulo $x^4$ since each orbit already contributes a multiple of $x^3$.

Fix the support $S$ of the defining functional of the first hyperplane in this block. The first hit is determined by $S$. There are $x^{|S|-1}$ possible hyperplanes, all related by diagonal scaling. Use the one with all supported coefficients one. Its subspace on $S$ is a single group for diagonal stabilizers because preserving this hyperplane forces a common diagonal entry on $S$. Support of size one precludes connectedness since that coordinate disappears immediately.

- For $|S|=2$ the remaining space has three coordinate lines, one from the pair and two from the other coordinates. All remaining tests are coordinate. Connectedness is exactly connectedness on these three lines. Their count is a multiple of $x^2$ with nonnegative leading coefficient in degree two, by the three-coordinate argument. Multiply by $x$.
- For $|S|=3$ the remaining space splits into the plane on $S$ and the remaining coordinate line. Connectedness is exactly the mixed condition of the preceding section. The restricted tests have the required form, with lines in the plane obtained from two-element subsets of $S$. They are distinct for distinct pairs in every characteristic. Multiply the mixed count by $x^2$.
- For $|S|=4$ connectedness is automatic. Multiply by $x^3$ the count for three tests in dimension three. Its constant coefficient at $x=0$ is nonnegative. The arrangement type is uniform in the field. Indeed the restricted coordinate spaces are zero-sum spaces on subsets. Their sums have dimension four minus the number of components of the graph joining all pairs in each of the chosen subsets, including isolated vertices as components. This follows by taking differences along spanning forests. Their intersections are the zero-sum spaces on intersections of subsets. These data determine the cases in the preceding classification, including coincidences of lines and containment in planes.

Thus each case has a nonnegative cubic coefficient modulo $x^4$. Summing over supports, splittings, interleavings, drop positions and patterns with $d$ hits proves the theorem.
