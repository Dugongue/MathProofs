# Arbitrary affine schemes in two-pole differential systems

Let $S$ be any affine scheme of finite presentation over $\mathbb Z$. Fix an integer $g\ge3$. There is a family of systems
$$
 (1+t)F'=MF,\qquad
 M=\begin{pmatrix}
 0&X&Z\\
 0&I_3&Y\\
 0&0&0
 \end{pmatrix}                                             \tag{1}
$$
with the following properties. Every entry in $X,Y,Z$ is a prescribed zero, a prescribed one or an independent parameter. In $Z$ there are only prescribed zeros and independent parameters. Its prescribed positions form a bipartite graph of maximum degree three and girth at least $g$. The rank of the system may grow. The only possible poles on the projective line are logarithmic at $-1$ and infinity.

* The closed subscheme $M^2=M$ of parameter space is **isomorphic to $S$ over $\mathbb Z$**, with no extra parameters or quotient. In every characteristic $p$ its reduction is scheme-theoretically the zero $p$-curvature locus. At every parameter the $p$-curvature is square-zero.
* Over $\mathbb C$ the same equations cut out trivial monodromy. Finite monodromy already implies trivial monodromy. Over any commutative ring, a normalized fundamental matrix polynomial of degree at most one exists exactly on $S$.
* Over an arbitrary commutative ring $R$ and at any parameter, there is a normalized solution through degree $N\ge1$ if and only if reduction of the parameter modulo $\operatorname{lcm}(1,\ldots,N)R$ belongs to $S$ over that quotient. This gives an exact count for finite rings. For $R=\mathbb Z/p^a$, the first order at which membership in $S(R)$ must be tested without further reduction is $p^a$ in the general criterion.

Here the points of parameter space are labelled differential systems. This is not a classification of connections up to gauge equivalence. Indeed all the systems on the indicated locus become trivial on the punctured line.

The starting definitions are those of the anonymous project *gln*, [curvature recurrence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Statement/Curvature.lean) and [fundamental matrix](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Defs.lean). We use the elementary recurrence itself. No conjecture relating reductions and monodromy is required.

## 1. One residual block controls all orders

This part holds with any size of identity in (1). Write
$$
 P=M^2,\qquad U=M-P.
$$
Multiplication gives $P^2=P$, $PU=UP=U^2=0$, with $U$ supported on the upper right block where it is $Z-XY$. In particular $M^j=P$ for every $j\ge2$.

For the polynomial $q=1+t$ and constant coefficient matrix $M$ the cited recurrence gives the constant matrix
$$
 H_j=\prod_{i=0}^{j-1}(M-iI).
$$
Indeed the derivative of each preceding constant matrix is zero and $q'=1$. Modulo $p$ this gives $H_p=M^p-M=-U$. Equivalently in characteristic $p$, for $\theta=(1+t)d/dt$ the connection $\nabla_\theta=\theta-M$ has
$$
 \nabla_\theta^p-\nabla_{\theta^{[p]}}=U,
$$
since $\theta^{[p]}=\theta$ by acting on Laurent monomials in $1+t$. The derivation $\theta$ generates the tangent module on this open line. This identifies the defining ideal on arbitrary characteristic-$p$ bases, including nonreduced ones.

The matrix $I+tP$ is invertible after inverting $1+t$, with inverse $I-tP/(1+t)$. Writing $F=(I+tP)B$ transforms (1) into
$$
 (1+t)B'=UB.
$$
Over a field of characteristic zero a normalized formal solution at zero is
$$
 F=I+tP+U\log(1+t).
$$
Over $\mathbb C$ its monodromy around $-1$ is $I+2\pi i U$. Its $j$th power is $I+2\pi i j U$, proving the assertions about monodromy. Over any ring a normalized degree-one polynomial solution must be $I+tM$ by comparing constants, and comparison of linear coefficients says exactly $M=M^2$.

## 2. Integral jets and exact counts

A normalized solution through degree $N$ means $F(0)=I$, with $F$ given modulo $t^{N+1}$ and the differential equation holding modulo $t^N$. The gauge above still works. Let $B_{33}$ be the last diagonal block of $B$, invertible by normalization. Since the last row of blocks of $U$ vanishes, $B_{33}'=0$ modulo $t^N$. Consequently
$$
 (B_{13}B_{33}^{-1})'=\frac{Z-XY}{1+t}\pmod {t^N}.
$$
Thus every entry of $Z-XY$ must belong to $jR$ for every $1\le j\le N$. Conversely choose entrywise preimages under multiplication by $j$ of $(-1)^{j-1}(Z-XY)$. Use them as degree-$j$ coefficients of the upper right block of $B$, keeping $B$ otherwise equal to the identity. This solves the equation to the required order.

The intersection of these ideals is $L_NR$ for $L_N=\operatorname{lcm}(1,\ldots,N)$. Indeed retain only the largest powers of each prime appearing among the integers in the list. Their ideals are pairwise comaximal and the product is $L_NR$. This proves the jet criterion even when division has a kernel. Over $\mathbb Z/p^a$ it amounts to reduction modulo $p^{\min(a,\lfloor\log_p N\rfloor)}$, with the zero ring allowed when $N<p$.

Let $R$ be finite, $D$ the number of parameter entries and $b$ the size of $M$. Put $J=L_NR$. The exact number of parameter and normalized solution pairs is
$$
 |S(R/J)|\, |J|^D\prod_{j=1}^N |R[j]|^{b^2},
 \qquad R[j]=\{r\in R:jr=0\}.                              \tag{2}
$$
Each admissible parameter downstairs has $|J|^D$ lifts. For a fixed lift, all solutions are obtained from one by right multiplication by a normalized matrix with derivative zero modulo $t^N$, since the quotient of two normalized fundamental matrices on the left has derivative zero. These matrices have independent degree-$j$ entries in $R[j]$. This gives (2). In particular for fixed $p,a$ the whole sequence of normalized counts reads the successive point counts over $\mathbb Z/p^i$ for $0\le i\le a$.

For an integral parameter over $\mathbb Z_p$ with nonzero $U$, let $v$ be the minimum valuation of its nonzero entries. The first missing integral jet has degree $p^{v+1}$. Equivalently over $\mathbb Q_p$ the degree-$j$ coefficient of the fundamental matrix for $j\ge2$ is $(-1)^{j-1}U/j$. Thus arbitrarily long delays already occur with fixed block sizes by varying a parameter.

## 3. Encoding the parameter scheme

We give the details to obtain the graph bound and an actual isomorphism. The construction adapts the pairings in [rank-three factorization completion](../RankThreeIntegerFactorizationCompletion/PROOF.md). Here individual coordinates of the two factors can be prescribed, so there is no frame to divide out.

Write a presentation of $S$ with scalar labels, pins to zero or one and equations
$$
 y=xv+z.
$$
This is possible by introducing a fresh value for each arithmetic operation. Addition uses $v=1$, multiplication uses $z=0$, negation is expressed by $0=x\cdot1+z$, and the final values of defining polynomials are pinned to zero. Intermediate values are uniquely determined. Pins that may conflict can be made on separate occurrences of a label.

At a prescribed position of $Z$ require the corresponding row of $X$ and column of $Y$ to have dot product zero. At every other position the free entry of $Z$ is uniquely determined by the product. For each equation use one new row and one new column
$$
 (x,y,1),\qquad (-v,1,-z)^{\mathsf T}
$$
and require their pairing to vanish. The letters in this display denote independent slots, with the desired values and signs to be enforced. No negative constants or tied parameters are being inserted. Require the row also to pair to zero with two fresh columns
$$
 (1,0,-x)^{\mathsf T},\qquad (0,1,-y)^{\mathsf T}.
$$
Require the column also to pair to zero with two fresh rows
$$
 (1,v,0),\qquad (0,z,1).
$$
These four outer vertices are terminals. Each has one independent slot and a single prescribed one in another position. These four tests enforce the displayed signs and equalities with the slots of the central pair. The central pairing now imposes exactly the desired equation.

### Carrying a label between different slots

Use ordinary row terminals $R_{ij}$ having the carried value in position $i$, one in position $j$ and zero elsewhere, for $i\ne j$. Use ordinary column terminals $C_{ji}$ with the negative of the carried value in position $j$, one in position $i$ and zero elsewhere. An edge between these types identifies the two carried values.

All six row types communicate by paths of such identifications, with the following extra vertices allowed.

* To pass from $R_{ij}$ to $R_{ik}$ for distinct $i,j,k$, use columns $C_{ji},C_{ki}$ and between them a row with value at $i$ and ones at $j,k$.
* To pass from $R_{ij}$ to $R_{kj}$, use a single column with negative value at $j$ and ones at $i,k$.

In both cases every edge sets one value equal to the next. The six ordered pairs with unequal entries are connected by changes of one coordinate, and each ordinary column has a matching ordinary row. Thus any two terminal types can be joined. Paths may be arbitrarily lengthened in steps of two by alternating matched ordinary types, always using fresh vertices. All negative values are simply column conventions for a free slot.

For each label connect its occurrences in a path order using such paths with disjoint interiors and length at least $g$. Include a separate row terminal with its slot prescribed for every pin. A free unused label may use one isolated terminal. Each terminal has at most two path edges in addition to its one possible equation edge. The internal vertices have degree two and the two central vertices for each equation have degree three. Removing the connecting paths leaves a forest of separate equation trees and isolated terminals. Every cycle must traverse a whole connecting path, which proves the girth bound.

Given a point of $S$ all slots, including path interiors, are forced. Conversely the dot products recover consistent label values and enforce all equations and pins. Both directions are polynomial over $\mathbb Z$ and work on every test ring, giving the asserted scheme isomorphism. This completes the proof.

### Two middle coordinates

The differential calculation also applies with $I_2$. For any of the anchored binary matrices of [sparse rank-two completion](../SparseCompletionCounts/SparseJets.md), put its prescribed entries into $Z$ and fix the two anchor rows of $X$ to be the standard basis. Take $Y$ free. Then $XY=Z$ forces the two anchor columns of $Y$ to be the standard basis. The rest of $Y$ is read from the anchor rows of $Z$, and $X$ from its anchor columns. The bordered minors of order three say exactly that this product equals $Z$. Thus (1) with middle size two realizes the same completion scheme, including its smooth factors, with the original four-prescription bound in $Z$. This also transfers [the finite-ring thresholds](../SparseCompletionCounts/FiniteProbes.md) to the parameter counts for polynomial fundamental matrices.

All arguments are informal.
