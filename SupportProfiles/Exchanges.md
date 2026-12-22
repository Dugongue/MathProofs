# A common reserve for nonnegative matching exchanges

A signed identity can borrow a different set of edges at every step. We show how a single multiset of edges, chosen before either endpoint is known, can pay all these debts. For dense multipartite hypergraphs of fixed uniformity and fixed density slack, its size is quadratic in the part size, independently of the mass of the endpoints. Each move replaces at most $k$ rows for $k$ parts.

## 1. Balancing intermediate demands

Let $v_1,\ldots,v_m$ sum to zero in a real vector space of dimension $d$ with a norm for which each vector has norm at most one. They can be ordered with every partial sum of norm at most $2d+1$.

**Proof.** Here is a polytope argument for this version of the Steinitz bound. In the cube cut out by $\sum t_i v_i=0$, start at the zero vertex. Freeze coordinates reaching one at each visited vertex. On the resulting face follow an edge increasing $\sum t_i$ until reaching another vertex. Such an edge exists away from the all-ones vertex since the edge directions generate the feasible cone and the all-ones point remains feasible. Strict increase and finiteness give termination. At any vertex at most $d$ coordinates are fractional, since a dependence would permit motion both ways. Thus the sum on the frozen set has norm at most $d$. At most $d+1$ coordinates change along any edge, since more than $d+1$ fractional coordinates at an interior point would admit two independent directions of motion in both signs, impossible on an edge. Append newly frozen indices in any order. The triangle inequality gives the assertion. $\square$

## 2. Reversible conversion with a fixed reserve

A table is a multiset on a finite alphabet of edges. Allow reversible rules replacing one multiset by another in the presence of arbitrary additional tokens. Suppose that with the same auxiliary multiset $H$ one can perform, in at most $L$ rules each,

$$
H+[e]+B_e\longleftrightarrow H+C_e.
$$

Here brackets denote single tokens. Suppose $B_e,C_e$ use a common alphabet of $s$ token types, and $v_e=C_e-B_e$ has norm at most one for some norm dominating the coordinate maximum. Write $d$ for the dimension of their span and $B$ for the coordinatewise maximum of the $B_e$. Put $D=2d+1$.

For every pair of tables $x,y$ with $\sum x_e v_e=\sum y_e v_e$, the same reserve

$$
P=H+B+D\mathbf1_s
$$

permits a nonnegative path from $P+x$ to $P+y$ of length at most $L\|x-y\|_1$.

**Proof.** Cancel common tokens. Order the remaining forward demands $v_e$ from $x$ and reverse demands $-v_e$ from $y$ by Section 1. Keep untouched inputs and finished outputs separate. After each conversion the working stock outside $H$ is $B+D\mathbf1_s$ plus the partial sum. This dominates $B$ before and after the conversion. For a reverse step the pre-step stock therefore contains $C_e$, since the post-step stock contains $B_e$. All conversions are legal and the final stock is exactly restored. $\square$

## 3. A small simultaneous family of row arrangements

Let $k\ge2$, $n\ge2k$ and let $E$ consist of allowed transversal tuples from $k$ parts of size $n$. At most $\Delta$ forbidden tuples contain any specified vertex. Assume

$$
k\Delta<(n-k-1)_{\underline{k-1}},\qquad
\eta=1-\frac{(3k-1)\Delta}{(n-2)^{k-1}}>0,
$$

where the subscript means falling factorial. A switch replaces at most $k$ disjoint allowed rows by disjoint allowed rows covering the same vertices, with both collections extendible by the same rows to perfect matchings.

Every such local replacement automatically has the required extension. Indeed, on the remaining $N\ge n-k$ vertices per part minimize the number of forbidden rows in a complete alignment. If a bad row exists, put it first and sample $k-1$ other rows in order without replacement. Cyclically shift the columns of this array by $0,\ldots,k-1$ positions respectively. Each new row retains one entry of the bad row and its other entries distinguish all ordered samples. The chance any row is bad is at most $k\Delta/(N-1)_{\underline{k-1}}<1$, contradicting minimality. This also gives a perfect matching starting with no fixed rows.

Fix an allowed row $o$. There is a list of at most

$$
r=\left\lceil (k\log n+1)\,4^k/\eta\right\rceil
$$

arrays of $k-1$ disjoint allowed rows such that for every allowed $e$ some array avoids both $e,o$ in each column and the cyclic shifts above are allowed with either first row $e$ or first row $o$.

**Proof.** Choose each column independently as an ordered sample without replacement. The chance to avoid two specified values in one column is at least $(n-k+1)(n-k)/(n(n-1))\ge1/4$. Conditional on avoidance, each auxiliary row is forbidden with probability at most $\Delta/(n-2)^{k-1}$ by conditioning on its first entry. Each shifted row has one fixed entry and the same bound by independence of columns. There are $3k-1$ tests. Thus a sample works with probability at least $4^{-k}\eta$ for each fixed $e$. Among $r$ independent samples the expected number of uncovered rows is at most $n^k\exp(-r4^{-k}\eta)<1$. Discard unused arrays. $\square$

## 4. Quadratic reserve for all vertex margins

Let $A$ take a table to its vertex sums. Under Section 3 there exists one table $P$ of size at most

$$
(k-1)r+kr(n-1)+k(n-1)+(2kn+1)(1+2k(n-1))
$$

such that whenever $Ax=Ay$, the tables $P+x$ and $P+y$ are connected by at most $(2k+2)\|x-y\|_1$ switches through nonnegative tables. In particular the reserve costs $O_{k,\eta}(n^2)$ even as the margins grow without bound.

**Proof.** For each column $j$ and value $a\ne o_j$, choose a background $Y$ of other coordinates allowing both $(a,Y)$ and $(o_j,Y)$, with column $j$ understood. At most $2\Delta$ backgrounds fail. Use separate formal tokens for these two rows for each pair $(j,a)$, even if their underlying rows coincide. Use a further token for $o$. For $e$, put in $B_e$ the base tokens $(o_j,Y)$ for changed columns $e_j=a\ne o_j$, and in $C_e$ the corresponding $(a,Y)$ tokens together with $o$. The resulting $v_e$ depend additively on the vertices, so equal margins give equal sums. They have maximum norm one and span dimension at most $1+k(n-1)\le kn$.

Stock in $H$ the $k-1$ rows of each auxiliary array. For each array, column $j$ and changed value $a$ whose shifted row $(a,X)$ is allowed, reserve one additional row $(o_j,Z)$. Choose $Z$ coordinatewise disjoint from both $X$ and $Y$ and allowing both entries $a,o_j$. At least $(n-2)^{k-1}$ candidates exist before removing at most $2\Delta$ failures. This costs at most $kr(n-1)$ additional rows.

Use a successful array for $e$. Shift $e$ with its auxiliary rows. For each changed column, the shifted row $(a,X)$ can now be converted using two swaps

$$
(a,X),(o_j,Z)\longrightarrow(o_j,X),(a,Z),
\qquad
(a,Z),(o_j,Y)\longrightarrow(o_j,Z),(a,Y).
$$

Both pairs are disjoint within each swap. Thus the bridge row returns immediately, and the shifted rows remaining are precisely those for $o$. Undo that shift, restoring the auxiliary rows and producing $o$. This uses at most $2k+2$ switches. Forgetting formal labels preserves legality. Section 2 proves the result. $\square$

## 5. Exact stable distance with one reserve for all scales

For the same hypergraph, let $S$ be the finite symmetric set of nonzero switch differences. For $z$ in the real span of $S$ define

$$
p(z)=\min\left\{\sum_{u\in S} t_u \mid t_u\ge0,\ \sum_{u\in S} t_u u=z\right\}.
$$

There is one finite reserve $Q$, independent of both endpoints and the scale, such that for every $Ax=Ay$ and positive integer $m$, the shortest nonnegative switch distance satisfies

$$
m p(y-x)\le d(Q+mx,Q+my)\le m p(y-x)+4k(k+1)|S|.
$$

For each pair equality with the lower bound holds on every multiple of some positive integer. No quadratic size bound on $Q$ is asserted.

**Proof.** Write $z=y-x$. Section 4 ensures membership in the span. Every path supplies feasible coefficients, proving the lower bound. Choose a rational optimum for $z$ by taking a vertex of the optimal face, which is compact since the coefficients are nonnegative with fixed sum. Use $\lfloor mt_u\rfloor$ occurrences of each switch. The integral residual has zero margins and norm at most $2k|S|$ in $\ell^1$. Section 4 applied to its negative and positive parts supplies a signed correction of at most $(2k+2)2k|S|$ switches by telescoping. The correction vanishes for multiples of a common denominator.

To realize the resulting list without paying further moves, add bookkeeping vectors $+[e]$ for every token of $mx$ and $-[e]$ for every token of $my$. Their sum with the switch list is zero. Order by Section 1 in the maximum norm on $\mathbb R^E$. Start with $Q=(2|E|+2)\mathbf1_E$ and all the inputs. Ignore the bookkeeping events. At every prefix the actual table equals $Q$ plus the bounded partial sum, plus inputs not yet booked and outputs already booked. Every coordinate therefore has at least one token, enough for any switch including unchanged rows. This proves both claims. $\square$

The two reserves serve different purposes. The smaller one gives a path of controlled length. The larger one realizes optimal fractional cost exactly on an arithmetic progression. Neither conclusion requires an intermediate table to be a single perfect matching.
