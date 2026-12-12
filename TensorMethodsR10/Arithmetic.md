# Integer diagonal completion of simple graphs is undecidable

**Universality theorem.** Given a finite system of polynomial equations with integer coefficients, construct a simple graph with adjacency matrix $A$ and an integer $r$. For every integral domain $D$, the solutions in $D$ are in bijection with

$$
\{x\in D^{|A|}:\operatorname{rank}(A+\operatorname{diag}x)\le r\},
$$

where rank is measured over the fraction field. The maps both ways are given by integer polynomials. Every diagonal gives rank at least $r$. The graph is independent of $D$, and its size is polynomial in the size of an arithmetic circuit for the equations, with constants charged their bit lengths.

The key change from the binary case is a path whose center sees only one endpoint. This makes a free **domain element** available on an off-diagonal pair while leaving every physical edge weight equal to one.

## A partial matrix for arithmetic

Compile the system into gates $z=-(x+y)$ and $z=-xy$, with wires pinned to zero or one. Negation uses addition with zero. Doubling and addition construct integer constants. Give each equation a fresh output by adding zero and negating. Pin that output to zero. Gate wires are uniquely determined by inputs.

In a symmetric partial matrix with diagonal free, use three groups of five anchors. Prescribe off-diagonal zero within each group and the identity between every two groups. Rank is at least five. At rank five, use the first group's rows as a basis. Each second-group row agrees with the corresponding first-group row on the third group's columns, hence agrees everywhere. In particular the first group's principal block is the identity. Eliminating it shows the whole matrix consists of pairwise dot products of five-coordinate vectors, uniquely determined by the anchor entries. All three anchor groups give the standard basis. This reasoning takes place over the fraction field, but the resulting vectors lie in $D^5$ because they are entries of the partial completion.

Represent wire $v$ by $W_v=(0,0,0,v,1)$. The symbol $v$ denotes its free coordinate, or its specified bit if pinned. Fix coordinates by prescribing their dot products with all three copies of the relevant anchor. Leave all copies unspecified for free coordinates.

* For $z=-xy$, introduce $R=(x,z,0,0,1)$ and $S=(y,1,0,0,1)$. Require $R\cdot S=1$.
* For $z=-(x+y)$, introduce $R=(x,y,z,0,1)$ and $H=(1,1,1,0,0)$. Require $R\cdot H=0$.

To copy a wire $v$ into a gate vector's position $i\le3$, introduce a fresh vector $e_i+e_4+b e_5$. Its dot products with $W_v$ and the gate vector must both vanish. This forces $b=-v$ and the correct copy. Use one such vector per occurrence. All remaining pairs are free. The specified entries are zeros and ones, and no missing pair joins two anchors. At rank five the completions correspond bijectively to solutions, since even the diagonal and untested pairs are determined by the vectors.

## One path per missing pair

For each of the $h$ missing pairs $i,j$, choose an order, set the original pair to zero and add a three-vertex path. Join its center to $i$ alone and both leaves to both $i,j$. There are no edges between paths. Set $r=2h+5$. With $v=e_i+e_j$, the internal and cross blocks of one path are

$$
M=\begin{pmatrix}a&1&1\\1&b&0\\1&0&c\end{pmatrix},
\qquad W=\begin{pmatrix}e_i^\top\\v^\top\\v^\top\end{pmatrix}.
$$

The rank of $M$ is at least two by a constant minor. For $b=c=0$, the leaves coincide and subtracting them isolates a zero. The remaining two-by-two pivot has inverse $\left(\begin{smallmatrix}0&1\\1&-a\end{smallmatrix}\right)$. Eliminating it subtracts

$$
e_i v^\top + v e_i^\top - a vv^\top
$$

from the original matrix. Thus the missing entry becomes $a-1$, with each value realized once. To realize a given partial completion, set $a=1+\text{desired entry}$, and add $2-a$ and $-a$ to the original diagonal at $i,j$ respectively. These offsets add over all paths. No division is needed.

## Why rank cannot be saved by a defective path

For any rank-two $M$ with $(b,c)\ne(0,0)$, take a nonzero kernel vector $(\alpha,\beta,\gamma)$. Its coupling $\alpha e_i+(\beta+\gamma)v$ is nonzero. Otherwise $\alpha=0,\ \beta=-\gamma\ne0$, and the last two kernel equations force $b=c=0$. Split off each path's kernel by a basis change and eliminate the nonsingular part. Full-rank paths cost one extra pivot apiece. All adjustments are supported on $\{i,j\}^2$, preserving the prescribed off-diagonal anchor entries.

Let $a_3$ count full-rank paths. The remaining coupled kernel coordinates yield a matrix $\left(\begin{smallmatrix}H&V\\V^\top&0\end{smallmatrix}\right)$, where the columns of $V$ are the nonzero couplings just found. For $s=\operatorname{rank} V$, its rank equals $2s+\operatorname{rank}(H|_{\ker V^\top})$, restricting the bilinear form in both arguments. This follows by reducing $V$ to an identity block with zeros and pivoting the $s$ paired coordinates.

Each coupling touches at most one anchor. Its projection to the anchor coordinates is therefore zero or a scalar multiple of a single basis vector. At most $s$ distinct anchors are touched. Untouched anchor axes lie in $\ker V^\top$, where the first two groups retain at least $5-s$ matched identity entries. The total rank is at least

$$
2h+a_3+2s+5-s=r+a_3+s.
$$

At threshold all paths have $b=c=0$. The previous construction is reversible, with polynomial formulas in both directions. This proves the theorem in all characteristics.

## Consequences

* **Integer diagonal.** Feasibility is computably enumerable complete by [DPRM](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2019.33). Exhaustive enumeration gives membership. There is no computable bound in the number of vertices alone on the smallest maximum absolute diagonal entry among feasible instances. Such a bound would give a decision algorithm.
* **Rational diagonal.** Feasibility is equivalent to Hilbert's tenth problem over $\mathbb Q$. The reverse reduction uses $A+\operatorname{diag}x=UV$ with inner dimension $r$, combining equations by sums of squares. The equivalence requires no assumption about proposed solutions of that problem.
* **Real diagonal.** Feasibility is complete for the [existential theory of the reals](https://arxiv.org/abs/2407.18006). Use real polynomial feasibility for hardness and the same factorization for membership. No positive semidefiniteness is imposed.
* **Every fixed finite field.** Feasibility is NP-complete and counting is #P-complete by parsimonious reduction. Impose $x^2=x$ on Boolean inputs, compute NAND as $1-xy$, and pin the output to one. Every satisfying assignment extends uniquely.

## Tests and scope

The checker exhausts the seven-vertex instance with three one-dimensional anchors, one more vertex joined to anchors two and three and a single path implementing its remaining pair with anchor one. Exactly one diagonal reaches rank three over each of $\mathbb F_2,\mathbb F_3,\mathbb F_5$. The compiler also tests $z=-xy,\ w=-(x+y),\ w=1$ with $(x,y,z,w)=(2,-3,6,1)$ and with either of the last two coordinates increased by one. Its 395-vertex graph has 942 edges and threshold 249. Exact rational arithmetic and reduction modulo 2, 3, 5, 7 and 11 give the expected ranks for the proposed diagonals.

Related work includes [symmetric completion and positive semidefinite plus diagonal decomposition](https://arxiv.org/abs/2209.05678), including prior polynomial encodings, and [minimum rank for graph patterns across fields](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v15i1r25). The candidate contribution here is a single simple graph, with all off-diagonal entries fixed at zero or one, realizing the same solution correspondence over every integral domain. A targeted search did not establish priority.
