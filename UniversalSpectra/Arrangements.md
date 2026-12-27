# Universal exposed faces in a single flag on five subspaces

Fix a field. Evaluate a list of sum and intersection terms on arbitrary finite-dimensional subspaces of a common space. Take the closed conical hull of their simultaneous dimension vectors. Only the listed terms are observed. The input dimensions and dimensions at intermediate operations are not automatically included.

**Theorem.** Every nonempty convex co-c.e. closed $P\subseteq[0,1]^d$, $d\ge1$, effectively gives **just $d+3$ terms on five variables** and an integer $b>0$. For every evaluation the terms form a flag
$$
 L\subseteq F_1\subseteq\cdots\subseteq F_d\subseteq G\subseteq V.
$$
Write their dimension coordinates as $(l,f_1,\ldots,f_d,g,v)$. Simultaneously over every field, on the section $v=1$ of the closed cone, the exposed face $g-l=1$ consists exactly of
$$
 \left(0,\frac{x_1}{b},\frac{x_1+x_2}{b},\ldots,
 \frac{x_1+\cdots+x_d}{b},1,1\right),\qquad x\in P.
$$
This describes the whole face, without projection or hidden observed coordinates. The exposing functional and order of the flag are independent of the set. The lengths of the expressions need not be bounded.

Consequently a single fixed list of six nested terms suffices to realize every effectively closed subset of Baire space as an entire fiber of the extreme points of one fixed exposed face, varying only a rational value of **one term dimension normalized by another**. Five variables are necessary even without the flag restriction if the normalized region is compact.

## Compressing the tests to the two end gaps

We use [Ruiyang Chen, *Universal linear images of entropy and rank cones*, Corollary 8](https://arxiv.org/pdf/2612.24922#page=20). For $P$ as above it supplies a finite system of functional dependencies and marginal independences of subspaces, with outputs $Y_1,\ldots,Y_d$ and a positive integer $c$. In the closed rank cone with total span normalized to dimension one, the output dimensions on the solutions are precisely $P/c$. The same system works over every field. A functional dependency is containment $A\subseteq B$ with $B$ a sum, and marginal independence means zero intersection. On limits these require zero normalized defect. The containment defect is $\dim(A+B)-\dim B$ and the independence defect is $\dim A+\dim B-\dim(A+B)$.

First allow as many variables as needed. Denote the original total span by $W_1$. Add free variables $W_2,\ldots,W_d$, put $V=\sum_i W_i$, and require $W_j$ independent of $\sum_{i<j}W_i$ for $j>1$. For each $j>1$ add a variable $R_j$ restricted by intersection to $W_1+W_j$. In the triple $W_1,W_j,R_j$ require pairwise independence and that every pair span the third. These are tests of the same two types on subspace expressions. Write
$$
 Z_1=Y_1,\qquad Z_j=W_j\cap(R_j+Y_j)\quad(j>1).
$$
In an exact lift use a graph of an isomorphism as $R_j$. Then $Z_j$ is a copy of $Y_j$.

For **every** containment test $A\subseteq B$ add a fresh variable $C$ restricted by intersection to $V$. Put $(A+B)\cap C$ on a bad list and $B+C$ on a good list. For every independence test put the intersection of the tested spaces on the bad list. Let $L$ be the sum of the bad list and $H$ the intersection of the good list. Use $V$ for an empty good list. For an empty bad list use a fresh free variable restricted to $V$, choosing it zero in lifts. All tested spaces lie in $V$.

If a dependency has no inputs, put its output directly on the bad list instead of using an empty sum as a term.

Define
$$
 G=L+H,\qquad F_i=L+\left(H\cap\sum_{j\le i} Z_j\right).
$$
This gives the asserted inclusions on every assignment, even when every test fails. For a containment test
$$
 \dim(A+B)-\dim B
 \le \dim V-\dim(B+C)+\dim((A+B)\cap C).
$$
Indeed expand $\dim(A+B+C)\le\dim V$ and use $\dim B+\dim C\ge\dim(B+C)$. Conversely a complement of $B$ inside $V$ makes the good term full and the bad term have dimension exactly the containment defect.

## The limiting face

Normalized points of the closed cone are limits of individual assignments normalized by $v$. All entries vanish if $v=0$, and direct sums realize integer combinations, hence rational combinations up to a common scale. This observation applies also to the original rank cone with total-span normalization. One can repeat assignments so dimensions tend to infinity.

Suppose $(g-l)/v\to1$. Then $\dim L=o(v)$ and $\dim V-\dim H=o(v)$ since $g-l\le\dim H$ and $g\le v$. Every test has defect $o(v)$ by the estimate. Pairwise independence and spanning in a triple imply all three dimensions agree up to $o(v)$ by comparing the three pair sums. Successive independence thus gives $\dim W_i=v/d+o(v)$. Also for $j>1$
$$
 \dim Z_j=\dim(R_j+Y_j)+\dim W_j-\dim(R_j+Y_j+W_j)
          =\dim Y_j+o(v).
$$
Indeed $R_j\cap Y_j$ is small and $R_j+W_j$ misses only $o(v)$ dimensions in $W_1+W_j$. Since $Z_j\subseteq W_j$, the losses in adding these spaces successively are $o(v)$. Intersecting with $H$ and adding $L$ changes dimensions by $o(v)$. Extract a subsequence of original rank profiles normalized by $\dim W_1$. Chen's theorem now puts the limit of the flag in the asserted face with $b=dc$.

Conversely take a sequence approaching any prescribed original rank solution. Make the copies and graphs exact and choose the complements above. All good terms are full. The finite sum of bad dimensions is $o(v)$ since the original defects tend to zero after normalization. This gives the desired flag limit. In particular the maximum of $g-l$ at $v=1$ is one.

## Five variables suffice

The cyclic encoding of [Five subspaces with loss-controlled decoding](../ExtremalCrossings/Subspaces.md) supplies the substitution needed here. We recall the short part proving surjectivity. For $n$ raw variables let $a=n+1$, $m=2a+1$. Take two direct sums $X,Y$ of $m$ copies of the raw ambient space, indexed cyclically, in $X\oplus Y$. Use as third and fourth spaces $B,C$ the sums of difference links from $X_i$ to $Y_{i+1}$ and from $X_i$ to $Y_i$, respectively. In the fifth space $A\subseteq X$ place full copies at $0,a$, the raw variables at $1,\ldots,n$ and zeros elsewhere. The term
$$
 T(D)=X\cap(C+(Y\cap(B+D)))
$$
shifts subspaces of $X$ forward one step. Thus $A\cap T^a(A)$ recovers the full copy at $a$, since the two support intervals meet only there. Its shifts recover each $X_i$. The terms $T^{m-i}(X_i\cap A)$ recover all raw variables inside $X_0$. On arbitrary pentads these expressions simply return some subspaces of a common space, which suffices since the flag construction made no assumptions on the raw inputs. Substitution preserves the entire set of observed profiles before taking limits.

## A fixed six-term witness problem

Use the computably compact three-dimensional body constructed in [One rational rate selects an entire path space](../ExtremalCrossings/Witnesses.md), permuting its height coordinate to come first. The geometric construction there precedes its graph transfer and uses no field hypothesis. It yields, for each index $e$, a computable homeomorphism between the corresponding effectively closed subset of Baire space and the extreme points at first coordinate $2^{-e-1}$. The affine identification above preserves extreme points in both directions, so the single condition $f_1=2^{-e-1}/b$ on the extreme points of the maximizing face works. Both directions preserve individual Turing degrees. In particular one rational input can select exactly one extreme witness whose coordinates together compute the join of all finite Turing jumps. These are extreme points of the full normalized region as well, since the maximizing set is a face. We impose the rational condition after taking extreme points.

With four variables the [finite generation theorem for dimension profiles](../RankObservationThresholds/Proof.md), Theorem 1, makes every compact normalized region of this type a polytope over a fixed field. It has only finitely many extreme points. This proves the variable threshold. We do not claim that six observations are minimal, or that limit profiles are attained in finite dimension.

This is an informal proof relying on the indicated realization and finite generation results.
