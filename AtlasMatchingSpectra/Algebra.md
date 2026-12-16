# A positive determinant coefficient from selected crossings

Consider a simple bipartite graph with $n$ vertices on each side,
edges colored red or blue, and target $0\le k\le n$. We give a determinant
over a commutative algebra whose extracted coefficient is **strictly
positive exactly when a perfect matching with $k$ red edges exists**.
This holds for every instance. The algebra can have exponential
dimension.

The cost is controlled by how many edges of a designated set can be
used **at the target**, together with a binary rank on the remaining
edges. A linear program finds a set within a factor two of the best
fractional load for any supplied order and fixed rank bound. On a
cycle with one permutation of chords the resulting decision bound
includes $9^{\min(k,n-k)}\operatorname{poly}(n)$ without a width,
rank or gap assumption. [Straightening](Straightening.md) reduces the base nine to seven.
We also prove a linear obstruction for the
combined parameters on general graphs. The unrestricted polynomial
time question remains open here.

## The matching sign splits into two independent parts

Order all vertices at positions $1,\ldots,2n$. Call edges crossing
when their endpoints strictly interleave. For a set $D$ of edges
let $q(D)$ count its crossing pairs modulo two. Fix a set $F$ of
marked edges, unrelated to color, and write $U=E\setminus F$.
For an edge $e$ with endpoints $a_e<b_e$ let
$l_e=b_e-a_e-1$. Every perfect matching $M$ satisfies

$$
q(M)=q(M\cap F)+q(M\cap U)+\sum_{e\in M\cap U}l_e\pmod2.
$$

Indeed, each matched edge crosses a number of matched edges of the
same parity as its interior length. Every interior vertex belongs
either to an interior pair or to a crossing edge. Summing over the
unmarked edges counts unmarked pairs twice.

There is a signed bipartite determinant with term sign $(-1)^{q(M)}$.
Take any fixed row and column orders, and use entry sign $+1$ if
the row vertex precedes the column vertex in the full order and
$-1$ otherwise. Multiply the determinant by the fixed sign of the
list alternating the first row and first column, second row and
second column, and so on, relative to the full order. A determinant
term first permutes the columns, then sorts the endpoints of each
pair using the entry signs. Within the resulting list each pair of
pairs contributes odd inversion parity exactly on an interleaving.
Multiplying each unmarked entry additionally by $(-1)^{l_e}$ now
leaves precisely the two internal signs in the displayed identity.

## An exterior algebra for the marked edges

Fix $j\ge0$ and use the exterior algebra of a rational vector space
with ordered basis $e_1,\ldots,e_{2j}$. In its even part all products
commute, so an ordinary determinant expansion is valid. Associate
to position $s$ the vector

$$
v(s)=\sum_{h=1}^{2j}s^{h-1}e_h.
$$

Multiply the entry of each marked edge by
$v(a_e)\wedge v(b_e)$. In the determinant take the coefficient of
$e_1\wedge\cdots\wedge e_{2j}$. Only matchings using exactly $j$
marked edges contribute. For $j=0$ interpret the top basis element
as one and all marked entries as zero.

If the selected marked positions in increasing order are
$s_1,\ldots,s_{2j}$, the coefficient of their product of pairs is

$$
(-1)^{q(M\cap F)}
\prod_{\alpha<\beta}(s_\beta-s_\alpha).
$$

The sign is the same interleaving calculation as above. The magnitude
is the Vandermonde determinant, positive since a matching has no
repeated endpoints. Thus the marked sign cancels, however complicated
the crossing relation on all the candidate marked edges.

This use of exterior products is related to the
[extensor coding method of Brand, Dell and Husfeldt](https://arxiv.org/abs/1804.09448).
Here the alternating sign of a single Vandermonde determinant is
needed to cancel the matching sign.

## Correcting the remaining sign

Let $A$ be any symmetric binary matrix on $U$ with off-diagonal
entries equal to the crossing indicators. Its diagonal is free.
Write $d=\operatorname{rank}_{\mathbb F_2} A$. There is a principal
nonsingular block $B=A[P,P]$ of order $d$, obtained by selecting a
basis among the coordinate vectors modulo the radical. With
$w_e=A[P,e]$ and $W=B^{-1}$ we have $A_{ef}=w_e^T Ww_f$. For
$u\in\mathbb F_2^d$ write $Q(u)=u^TWu\bmod 4$ using integer lifts of
the bits. Changing any lifted coordinate by two leaves this value
unchanged, so

$$
Q(u+v)=Q(u)+Q(v)+2u^TWv\bmod4 .
$$

Give every red edge another factor $t$. For $c\in\mathbb F_2^d$
multiply every unmarked entry by
$(-1)^{c^T w_e}\mathrm i^{-Q(w_e)}$ with $\mathrm i^2=-1$.
Write $D_{j,c}(t)$ for the resulting signed determinant after taking
the exterior coefficient. If $u$ is the sum of the selected unmarked
vectors in the binary space, the unmarked sign together with these
factors is $(-1)^{c^T u}\mathrm i^{-Q(u)}$. Character orthogonality
therefore gives

$$
\begin{aligned}
Z_j(t)
&=2^{-d}\sum_{u,c\in\mathbb F_2^d}
       \mathrm i^{Q(u)}(-1)^{c^T u}D_{j,c}(t)\\
&=\sum_{M\mid |M\cap F|=j}
 t^{|M\cap E_{\rm red}|}\prod_{\alpha<\beta}(s_\beta-s_\alpha).
\end{aligned}
$$

Rank zero uses one determinant with no extra factors. For $F=E$
and $j=n$ the Vandermonde weight is the same for every matching.
This extreme choice even recovers the full counts after dividing by
a known integer.

**Decision theorem.** If some desired matching uses at most $p$
marked edges, one of the coefficients $[t^k]Z_j$ for $0\le j\le p$
is positive. Conversely every positive coefficient in this range
certifies such a matching. The test takes

$$
2^d 9^p\operatorname{poly}(n)
$$

deterministic bit operations for $p\le n$. This answers unrestricted
feasibility on any instance where $p$ bounds the number marked in
each target matching. Alternatively it decides feasibility with
the **additional constraint** of using at most $p$ marked edges,
without needing any bound on the other matchings.

To verify the cost, multiply exterior coordinates indexed by disjoint
subsets of the $2j$ basis indices, supplying the sign for sorting
their concatenation. There are $3^{2j}$ such ordered pairs. Evaluate
the determinant of an $n$ by $n$ matrix $C$ over the resulting
commutative algebra by forming the powers through $n$ and using

$$
h_0=1,\qquad
m h_m=\sum_{s=1}^m(-1)^{s-1}h_{m-s}\operatorname{tr}(C^s),
\qquad h_n=\det C .
$$

These are the coefficient identities from the logarithmic derivative
of $\det(I+zC)$, valid over any commutative rational algebra.
They avoid division by a possibly nilpotent entry. All $h_m$ are
sums of principal minors, so exact division at each step leaves
Gaussian integer polynomial coefficients. Entry coefficients have
$O(n\log(2n))$ bits and each product of up to $n$ entries has at
most $(n(2n+1)^2)^n$ elementary choices up to a harmless polynomial
factor. Powers and minors consequently have polynomial bit length.
The degree in $t$ never needs to exceed $n$. Compute the Fourier
weights of the determinants by successive two-term sums and
differences in each of $d$ coordinates in $O((d+1)2^d)$ operations.
Sum over $j$ to obtain the stated bound. Repeatedly deleting an
edge whenever positivity survives recovers a witness, since a
deletion retains exactly the old terms avoiding that edge.

## Finding a small marked set in the sense relevant to the target

Use the fractional target polytope

$$
\mathcal P=\{x\ge0:\ \sum_{e\ni v}x_e=1\text{ for every }v,\quad
\sum_{e\in E_{\rm red}}x_e=k\}.
$$

An empty polytope gives a negative answer. Otherwise let
$b(F)=\max_{x\in\mathcal P}\sum_{e\in F}x_e$. For a fixed vertex order
and rank budget $d$, let $b_*$ be the minimum $b(F)$ over sets whose
unmarked crossing matrix admits a diagonal completion of rank at most
$d$. The set $F=E$ is always admissible. This fractional maximum
may exceed every integral load.

**Search theorem.** In $(2|E|+2)^{O(d+1)}\operatorname{poly}(n)$
time one can find a partition and a completed matrix of rank at most
$d$ with $b(F)\le2b_*$. In particular, for fixed $d$ and
$b_*=O(\log n)$ the entire decision and witness procedure is
deterministic polynomial time.

Guess a pivot subset $P$ of at most $d$ edges and its diagonal bits,
retaining a nonsingular $B$. The empty choice is allowed. Pivots
must remain unmarked. For every nonpivot edge $e$ define $w_e$ by
its crossings with the pivots. For two distinct nonpivots $e,f$
declare a conflict if

$$
[e,f\text{ cross}]\ne w_e^TB^{-1}w_f\quad\text{in }\mathbb F_2 .
$$

A set of unmarked edges containing the pivots admits the specified
completion of rank $|P|$ exactly if it contains no conflicting pair.
Necessity follows from the principal block factorization. Sufficiency
follows by setting each nonpivot diagonal to $w_e^TB^{-1}w_e$ and
using the same factorization, with pivot vectors the columns of $B$.

Minimize $b$ over real $0\le z_e\le1$ with $z_e=0$ on the pivots,
$z_e+z_f\ge1$ on every conflict, and

$$
\max_{x\in\mathcal P}\sum_e z_e x_e\le b.
$$

The last condition is a polynomial-size linear program by duality.
Use unrestricted real $y_v,\lambda$ with
$y_u+y_v+\lambda[e\text{ red}]\ge z_e$ for $e=uv$ and
$\sum_v y_v+k\lambda\le b$. Take the best pivot guess. A pivot set
from an optimal integral partition was tried, and its marking
indicator is a feasible $z$, so the optimum is at most $b_*$. Mark
exactly the edges with $z_e\ge1/2$. Every conflict is covered, and
nonnegativity of $x$ gives $b(F)\le2b_*$. Taking $p=\lfloor b(F)\rfloor$
is now safe even when the target has no integral witnesses.

## Two consequences for sparse selections

**One permutation.** Suppose the blue edges are a Hamiltonian cycle
and the red edges are a perfect matching. Mark all red edges. In the
cycle order the unmarked edges have no crossings, and only $j=k$
matters. Alternatively mark all blue edges and order the vertices in
consecutive red pairs. The unmarked edges again have no crossings
and now only $j=n-k$ matters. This proves the bound in the opening
paragraph. The second argument works whenever the red graph is a
matching. The first works whenever the blue graph admits a vertex
order without interleavings. No restriction on the marked graph is
needed in either argument.

For example if the chords are diameters on an odd number of rows,
every pair of candidate chords crosses. For one or a few selected
chords the exterior dimension depends only on that selection size.
The same dimension bound holds after any permutation of the chord
ends that preserves the graph assumptions.

**A plane background with several exposed faces.** There is also a
version allowing unmarked edges to form a general plane graph. Assign
each vertex incident with a marked edge to an incident face, using
$h$ distinct faces in total. Given the embedding and assignments,
existence with at most $p$ marked edges at the desired target takes

$$
4^h 9^p\operatorname{poly}(n)
$$

bit operations for a polynomial-size drawing. In particular one
may take the blue graph as the background and $p=k$. We give the
sign argument because arbitrary holes in a plane matching can
change its orientation signs.

First, for any drawing with transverse intersections, one can
modify edge signs in the determinant so the term sign is the
parity sign of crossings of the drawn matched edges. This is the
matching case of a drawing comparison used by
[Norine in the study of Pfaffian graphs](https://www.math.mcgill.ca/~snorin/papers/pfjoins.pdf).
Here is a direct proof. Make a reference drawing with the same
vertices in which crossing parity is interleaving in some order.
For example take distinct horizontal coordinates and use a vertical
shear $(x,y)\mapsto(x,y+g(x))$ with piecewise linear $g$ taking the
vertices to a strictly convex chain. Pull back the straight chords.
For edge $e$ let $w_e(v)$ be the winding parity around a nonincident
vertex $v$ of the closed walk following the new edge and returning
along its reference edge. For disjoint edges $e,f$, the change of
crossing parity is

$$
\sum_{v\in f}w_e(v)+\sum_{v\in e}w_f(v).
$$

Indeed replace the two curves one at a time. Intersecting an arc
with a closed walk counts the change in winding parity between its
endpoints, by crossing one segment at a time. A small general-position
perturbation handles overlaps. Summing over matched pairs gives
the edge correction $(-1)^{\sum_{v\notin e}w_e(v)}$. The same
argument permits crossings between edges with a common endpoint,
since they are never used together.

Now take one small disk in each assigned face. In that face draw
disjoint arcs from its assigned vertices to separate slots on the
disk. Run the arcs as parallel strands in a narrow strip from the
disk to a new common disk, using a separate strip for each face.
Keep the strips disjoint from one another and from the initial arcs
outside their attachment areas. They may cross the unmarked graph.
At the common disk each assigned vertex now has one slot. Draw each
marked edge by following its two strands and joining its slots by a
straight chord. Shared strands at a vertex may be separated into
parallel copies for the different incident edges. Only one is used.

For clarity, the disjoint routing uses only elementary plane
constructions. In each face connect short inward stubs at the
assigned vertices to a face center by a tree inside the face.
A thin neighborhood of a plane tree is a disk. Parallel lanes along
the branches, arranged in their order around the tree, give the
initial arcs at the center. Leave one free sector for the exiting
strip. The resulting stars use disjoint sets of vertices. Ignoring
the unmarked edges, each thickened star is a disk disjoint from
the others. Connect their free sectors to a common center by a
tree in the complement of the disks, and separate its lanes in the
same way. At each disk the order of the outgoing slots is chosen
to avoid crossings in the attachment. The trees can be taken in
triangulations of the respective regions, using a path from each
terminal in a spanning tree. Duplicating each segment for at most
the number of terminals in each of these two stages uses polynomially
many segments. Equivalently all crossings and lane orders can be
recorded in the subdivided planar maps.

Let $\gamma(M)\in\mathbb F_2^h$ count selected marked endpoints in
the faces modulo two. Let $\beta(M)$ sum, over selected unmarked
edges, the binary vectors recording their crossing parities with the
strip centerlines. Apart from interleavings inside the common disk,
the entire crossing parity of $M$ is
$\gamma(M)^T\beta(M)$. Indeed each occupied strand in a strip
crosses each unmarked edge with the same parity, and the initial
arcs cross none. Apply the exterior formula in the order of the
common disk slots. The remaining sign is removed by

$$
(-1)^{\gamma^T\beta}
=2^{-h}\sum_{a,b\in\mathbb F_2^h}
  (-1)^{a^Tb+a^T\gamma+b^T\beta}.
$$

For each summand the terms involving $\gamma,\beta$ are individual
edge signs. The weight of every surviving matching is again a
positive Vandermonde product. This proves the bound.

## An obstruction uniform over all vertex orders

The rank and load search cannot by itself guarantee small parameters
on arbitrary inputs. Consider $K_{n,n}$ for $n$ divisible by four.
Divide each side in halves and color an edge red exactly when its
two half indices agree. Target $k=n/2$ is attainable by sending
$n/4$ rows from each half to each column half. The uniform point
$x_e=1/n$ belongs to the fractional target polytope. In fact the
uniform distribution on target matchings has these edge marginals,
by permutations within the halves and the prescribed block totals.

For **every** vertex order, marked set and choice of unmarked
diagonal we have

$$
b(F)+d\ \ge\ n/16 .
$$

Indeed $|F|\le n b(F)$. The first $n$ positions contain at least
$n/2$ vertices of one bipartition class, and the last $n$ contain
at least $n/2$ of the opposite class. Choose $n/2$ of each in their
given orders, and group consecutive chosen vertices within each
list into $s=n/4$ pairs. This gives an $s$ by $s$ array of cells
each containing four edges. At least $s^2-|F|$ cells are wholly
unmarked. In any such cell the two edges joining corresponding
positions in its two pairs cross. Along a fixed antidiagonal of
cells, edges from different cells are nested, so the principal
matrix on the chosen crossing pairs is block diagonal. Each block
has rank at least one independently of the diagonal. Thus each
antidiagonal has at most $d$ wholly unmarked cells. Consequently

$$
n^2/16=s^2\le |F|+(2s-1)d\le n b(F)+(n/2)d.
$$

Even replacing the fractional maximum by the true maximum over
target matchings preserves this argument, by the edge marginals
above. The example is easy to decide directly. The obstruction is
to the specific combination of orders, ranks and worst-case loads.
The positive coefficient identity still holds, with no polynomial
size bound in general.

## A dimension barrier for positive correction on marked edges alone

There is a separate obstruction to shrinking the exterior algebra.
Keep the initial determinant signs and the linear unmarked correction
above, with $d=0$. Allow **any** finite-dimensional commutative real
algebra of dimension $D$, give each marked edge any element of that
algebra, and apply one linear functional to the product. Require
every target matching to contribute strictly positively after this
correction. Unmarked edges may carry additional positive scalar
weights. Then there are inputs with $j=2h$ marked edges per matching
requiring $D\ge2^{h/2}$.

Take $h$ consecutive copies of the ordered eight vertices

$$
r_1,\ r_2,\ c_1,\ s,\ c_2,\ c_3,\ t,\ c_4 ,
$$

where the columns are the $c_i$ and the other four vertices are rows.
Use no edges between copies. The marked choices for $r_1$ are
$c_4,c_2$ in bit order zero, one. Those for $r_2$ are $c_1,c_3$
in that order. The unmarked neighbors of $s$ are $c_1,c_2,c_3$
and those of $t$ are $c_1,c_3,c_4$. They give no interleaving pair.
Each of the four marked choices of two edges leaves two consecutive
columns in cyclic subscript order, which can be covered by $s,t$.
Color only the marked edges red and target $2h$.

The two marked edges in a copy cross precisely for bits $(1,1)$.
Let $a,b\in\{0,1\}^h$ record the two strings of choices. Write
$X_a,Y_b$ for the respective products of algebra elements. By the
sign splitting formula, positivity requires

$$
\operatorname{sign}\big(\lambda(X_aY_b)\big)=(-1)^{a^Tb}
$$

for the final linear functional $\lambda$. The real matrix on the
left before taking signs has rank at most $D$ by bilinearity.
[Forster's spectral bound for sign rank](https://www.sciencedirect.com/science/article/pii/S0022000002000193)
gives rank at least $N/\|H\|_2$ for a real matrix with sign pattern
$H$ of order $N$. Here $N=2^h$ and $HH^T=NI$ by binary character
orthogonality, proving the claim.

The copies can of course be handled individually. This lower bound
specifically concerns a single global product correcting every term
through the marked factors alone. It leaves open cancellations among
witnesses, modifications of the background signs, and factorizations
that sum over local choices before combining the results.
