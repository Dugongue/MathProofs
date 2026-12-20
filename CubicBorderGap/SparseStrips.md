# Diagonal rank on bounded-degree graphs and repeated finite strips

For a symmetric matrix $Q$ over a field of characteristic zero let
$$
 b_K(Q)=\min_{S,D}\bigl(m-|S|+\operatorname{rank}(Q_{SS}-D)\bigr)
$$
where $m$ is its order and $D$ is diagonal. Write $a_K(Q)$ for the cost without deletions.

**Graph transformation.** Every finite simple graph $G$ admits a triangle-free simple graph $G'$ of maximum degree at most six, with order and construction size $O(|V(G)|+|E(G)|)$, and an explicit nonnegative integer $c$ such that
$$
 b_K(G')=c+b_K(G),\qquad
 b_K(G')\le a_K(G')\le c+a_K(G).
$$
Here the invariant on a graph uses its zero-diagonal adjacency matrix. One construction works simultaneously for all fields of characteristic zero.

**Arithmetic consequence.** Fix a number field $K$ in which $\mathbb Z$ is Diophantine. There is a family of simple triangle-free graphs $G_n$ of maximum degree six and **bounded bandwidth**, built from fixed end pieces and a repeated finite strip, with integers $\alpha,\beta$ such that
$$
 b_K(G_n)=a_K(G_n)=\alpha n+\beta+\mathbf1_{n\notin S}
$$
for all sufficiently large $n$. Here $S$ may be any fixed recursively enumerable complete set of positive integers. The graph order is affine in $n$ as well. The [split cubic lengths](CubicFields.md) of the binary symmetric array
$$
 \sum_i x_i^3+3z\,x^\top A(G_n)x+3z^2w
$$
have the corresponding exact two values after adding $|V(G_n)|+2$. The adjacency matrices have bounded bandwidth. The tensor uses two distinguished coordinates shared by the whole graph.

The reductions below are elementary matrix operations. For the external arithmetic hypothesis over $\mathbb Q$ see [Bhargava and Burungale, Theorem A](https://arxiv.org/pdf/2611.16130#page=1). For other fields and the preprint dependencies see [the arithmetic proof, Section 7](CubicArithmetic.md).

## 1. Forcing a zero on the diagonal

First allow some auxiliary indices to have diagonal fixed to zero and forbid their deletion. Only the other indices are subject to the minimization. Replace a fixed index by two nonadjacent indices with identical external connections, each with free diagonal and deletion allowed. This preserves the minimum deletion cost exactly.

To prove it fix all other choices and write the original retained matrix as
$$
 \begin{pmatrix}0&h^\top\\ h&C\end{pmatrix}.
$$
Choosing both new diagonals zero gives the old rank by row and column subtraction. If any retained new diagonal is zero, restricting to that index and the other old indices already costs the old rank. Otherwise eliminate the nonzero retained new diagonals. Including any deletions on the pair gives cost
$$
 2+\operatorname{rank}(C-\lambda hh^\top)
$$
for some scalar $\lambda$. This is at least the old rank since the difference between the original matrix and the embedding of $C-\lambda hh^\top$ has column space contained in the span of the new coordinate direction and $(0,h)$. This also covers deletion of both. The upper construction introduces no deletion. Repeating the operation on adjacent fixed vertices replaces their connecting edge by all four possible edges.

## 2. Linear equations by symmetric elimination

We use the following identity repeatedly. On original variables $x$ introduce $h$ auxiliary variables $y$ and $h$ multipliers $w$, all with fixed zero diagonals. Suppose the quadratic form is
$$
 q(x,y)+2w^\top(Ly+Bx)
$$
where $L$ is invertible. Replace $y$ by $y-L^{-1}Bx$. The multiplier term becomes $2w^\top Ly$, and all terms containing $y$ in the modified $q$ can be absorbed into $w$ by a linear change of coordinates. This is because they are a sum of the $y_i$ times linear forms. The rank is therefore
$$
 2h+\operatorname{rank}\bigl(q(x,-L^{-1}Bx)\bigr).
$$
The same calculation holds after deleting any original coordinates, setting them to zero in the forms. A fixed auxiliary coefficient from a square can be implemented with zero diagonal by introducing a copy via a linear equation and using the product with its copy.

## 3. Splitting high-degree vertices

At a vertex $v$ of degree $d_v>0$ make a list of variables
$$
 x_{v,0},x_{v,1},\ldots,x_{v,2(d_v-1)} .
$$
The root $x_{v,0}$ represents the original vertex and retains its free diagonal and deletion option. The other variables are fixed auxiliary indices. For each consecutive pair add a fixed multiplier enforcing $x_{v,i-1}+x_{v,i}=0$. Assign the incident edges bijectively to the even positions at $v$, putting a single unit edge between the assigned variables at its two endpoints. An isolated vertex needs only its root.

The equations are triangular on the auxiliary variables. The even positions equal the root and the odd positions its negative. After deleting a root its whole list computes zero. Section 2 shows that the deletion cost increases by
$$
 c=4\sum_v\max(d_v-1,0).
$$
The same calculation holds when the original completion uses no deletions. Apply Section 1 to every fixed index. The result is a simple graph. Before doubling, each position has at most two multiplier neighbors and one assigned edge, and every multiplier has degree two. Doubling increases each degree by at most a factor of two. There were no triangles before doubling, since the assigned edges form a matching and each multiplier joins consecutive positions in the same list. A triangle after doubling would project to a triangle before doubling. The size bound and the graph transformation follow.

This transfers the [binary constant gap](CubicGap.md) to triangle-free graphs of maximum degree six, since those starting graphs have linearly many edges and the threshold increase is linear. It transfers the [number-field equivalences](CubicArithmetic.md) and the [real completeness construction](RealCompleteness.md) to the same graph class. In each reduction the affirmative witnesses have no deletions and the negative instances exceed the threshold even allowing deletions.


## 4. One strip parameter

From [Sections 9 and 10 of the arithmetic proof](CubicArithmetic.md) there exist a fixed rational symmetric matrix $Q_0$, a fixed rational column $v$, a nonzero rational $d$ nonsquare in $K$ and a threshold $r$ such that for
$$
 Q(t)=Q_0+t vv^\top,\qquad t_n=(n^2+d)/(n^2-d)
$$
the two costs of $Q(t_n)$ equal $r+\mathbf1_{n\notin S}$. The size here is fixed. Diagonals of the matrix can be discarded at any point since they are free. We implement this family using only a fixed alphabet of rational edge weights.

Keep the original variables $x$ free and use fixed auxiliaries. Start with a scalar $y_0$ and an initial variable $z_0$ forced to zero by a multiplier. At step $i=1,\ldots,n$ introduce $y_i,z_i$ and two multipliers requiring
$$
 y_i=y_{i-1},\qquad z_i=z_{i-1}+y_{i-1}.
$$
At the initial end add a copy $y'_0=y_0$, and at the final end a copy $z'_n=z_n$, each via a multiplier. In addition to all constraint terms use the form
$$
 x^\top Q(1)x+2 y_0 v^\top x+\tfrac12 y_0 y'_0-\tfrac1{2d} z_n z'_n .
$$
Use the chosen free diagonals for the $x$ coordinates. By Section 2, eliminating the auxiliary variables except $y_0$ adds $2(2n+3)$ to the rank and leaves the scalar pivot
$$
 \frac{d-n^2}{2d}y_0^2+2y_0 v^\top x .
$$
It is nonsingular. Eliminating it adds one more unit and adds $2d vv^\top/(n^2-d)$ to the old matrix, giving $Q(t_n)$ modulo free diagonals. Every step works after any original deletions. Thus the increase is exactly $4n+7$, and ordinary optimum completions lift. All fixed variables, including $y_0$ before elimination, have zero diagonal in the constructed matrix.

Apply the doubling of Section 1, clear a fixed common denominator, and use [the triangle replacement](CubicGap.md) to turn all weights into graph edges. Since each edge has weight from a fixed finite alphabet and the unrolled equations are local, the private triples per edge are uniformly bounded. Each adds exactly one unit to the deletion invariant and lifts the ordinary affirmative completion. Apply Section 3 to this graph, with a fixed ordering of incident edges by their positions in the construction. The two costs were equal at the start, and the lower and upper bounds therefore give equality at every stage.

For clarity, all size and threshold counts are affine for sufficiently large $n$. Before conversion every step uses identical coefficients and connects a bounded number of vertices only within the step and to an adjacent step. The old matrix and its couplings are at the initial end. Doubling replaces each vertex and each edge by bounded lists according to its type. The private triples can be assigned to the step containing the earlier endpoint of the replaced edge, including triples used to replace negative edges of earlier triples. Finally the degrees and the list order at an interior vertex depend on a bounded neighborhood of its step. The splitting operation is therefore identical at all steps outside bounded end neighborhoods. Assign all the new positions and multipliers to the step of their vertex. This gives a fixed strip with boundedly many vertices in each step, bounded edge span in step number, and fixed ends. Ordering the vertices by step gives bounded bandwidth. Counts of vertices, private triples and the sum in Section 3 are affine in $n$, proving the arithmetic consequence. The constants are independent of $n$.

The same applies to unweighted split cubes if one adds the independent edges of [the padding construction](PureCubes.md) with $p=m+7$ where $m$ is the output graph order. One such edge can be placed at each output vertex's step and seven more at the initial end. They preserve bounded bandwidth and maximum degree and increase both tensor thresholds by the same affine term.

## 5. A shorter encoding

For a binary input word representing $n$, replace the second equation at each step by
$$
 z_i=2z_{i-1}+\epsilon_i y_{i-1},\qquad \epsilon_i\in\{0,1\},
$$
reading most significant bit first. Now the strip uses two step types and has $O(1+\log n)$ vertices. The same elimination gives $z_{\rm last}=n y_0$. The conversions remain bounded in size per step and give a computable threshold by counting the actual steps, private triples and splitting costs. In this version the threshold need not be affine in the word length. The reduction from binary inputs is polynomial time and the bandwidth and degree bounds persist.


## 6. Bounded bandwidth over the complex and real fields

A separate reduction gives NP-hardness of the exact threshold decision on triangle-free graphs of maximum degree six and bounded bandwidth simultaneously over all characteristic-zero fields. In fact one may restrict to a family with an exact one-unit difference and an elementary verifier. This uses [the subset sum construction](CubicDiagonal.md), independently of the arithmetic hypothesis.

For positive integers $a_i$ and target $t$, let $B,v,\lambda$ be the rational five-row table, probe column and scalar in that construction. With $k$ items, the original matrix consists of $k$ uncoupled copies of $B$ on coordinates $u_i$ and two probe variables $X,Y$. Its remaining quadratic terms are
$$
 \sum_i 2(v^\top u_i)(X+a_iY)+2XY\left(\lambda\sum_i a_i-t\right).
$$
The minimum deletion cost is $3k$ if the subset sum holds, and otherwise strictly larger, by the six-row argument over any characteristic-zero field. It is at most $3k+1$ even without deletions. Choose any of the two rank-three completions on each block. Both probe columns are in the images, so after elimination one need only fill two diagonal entries to make the remaining two-by-two matrix have rank at most one. This can be done for every off-diagonal. Thus the ordinary and deletion costs agree and have the two stated values.

Propagate copies of $X,Y$ through all the bits of the input by fresh equality constraints with fixed multipliers. For each item start a register at zero and compute $a_iY$ by Horner steps as in Section 5, using the propagated copy of $Y$. At that item's final bit use the register instead of $a_iY$ in both displayed terms, including the contribution $2\lambda X(a_iY)$. Place the variables $u_i$ there. Do the same at the end for $-2X(tY)$. All register and copy variables except the two initial probes have fixed zero diagonal. The linear equations are triangular and the rank increase is twice their count, by Section 2. The number of variables per bit, degree before conversion and edge span are bounded. Repeat the transformations of Section 4 to obtain the claimed graph class. The threshold is $3k$ plus the completely specified shifts from the equations, private triples and degree reduction. On the output promise, subset witnesses give the elementary verification.

Thus by [the exact formula](CubicExact.md) the corresponding symmetric binary cubics are NP-hard for ordinary and symmetric complex border and border cactus ranks as well as ordinary and symmetric real Euclidean border ranks. For each fixed odd degree, [the odd-order formula](OddDegree.md) gives the same conclusion for the graph-dependent tensors with its stated coefficient alphabets. This is exact decision hardness at bounded bandwidth. No assertion of a constant multiplicative gap at bounded bandwidth is needed.

