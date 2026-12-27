# Removing a noncentral three-group without matching its elements

Let $k=\mathbb F_3$. Consider based diagrams of linear and bilinear arrows and pins. On each of two objects let $P$ be a subgroup of the rational automorphism group of three-power order. Assume every comparison carries the chosen source subgroup onto the target subgroup by conjugation. The actual conjugation is unknown. One example is the largest normal three-subgroup.

Let $V$ be the sum of the original vertices and a trivial unit line. Suppose $U=V^{\otimes d}$ contains the regular $kP$-module as a summand, for a fixed $d\ge1$.

**Theorem.** From generators of these subgroup actions one can construct in polynomial size an ordinary diagram whose comparisons are exactly the original comparisons modulo $P$, retaining any product of determinant signs. Neither centrality, commutativity, bounded group order, nor a chosen generator matching is required. The construction also has a checkable version with no supplied automorphism data, given below. When $P$ is the entire automorphism group the quotient is rigid.

This extends the order-three coalgebra construction to conjugation by unknown automorphisms of a nonabelian group algebra. The tensor-power condition implies $|P|\le(\dim V)^d$. The regular module itself need not be identified for the construction.

## Data on the commutant

For each original vertex $X$ include intrinsically the quotients $X/I^jX$ for all nonzero layers, where $I$ is the augmentation ideal of $A=kP$. Include the quotient maps. The spaces $I^jX$ can be formed by repeatedly summing images under generator differences $h-1$. Enlarge $V$ by these extra vertices and use the enlarged $U$. Every comparison acts uniquely on the additional vertices.

The algebra $A$ is local with nilpotent radical $I$ and residue $k$. For example, induct on the group order by choosing a central element of order three, whose difference from one generates a nilpotent ideal and whose removal gives the smaller group algebra. The sum $z$ of all group elements spans the socle of the regular left module, since the fixed vectors there are the constant coefficient vectors. Every nonzero left ideal contains $z$, by nilpotence of $I$.

Use the diagonal action on
$$
W=\bigoplus_{j=0}^3 U^{\otimes j},\qquad B=\operatorname{End}_A(W).
$$
Include the unital algebra $B$, its degree projections, the flip on $U^{\otimes2}$, and the inclusions of its corners $B_{ji}=\operatorname{Hom}_A(U^{\otimes i},U^{\otimes j})$. Include the bilinear tensor-product arrows between corners whenever both resulting degrees are at most three. Crucially, no individual group element is marked.

Mark an $A$-submodule $L\subset W$ by the subspace of $B$ of maps with image in $L$. Their images span $L$, using maps from a regular summand. In this manner mark all original data on $U$. More explicitly, embed $V^{\otimes i}$ for $0\le i\le d$ in $U$ by padding with the unit. Mark these subspaces, the original summands, and the graphs of their tensor concatenations with one copy of $V$, as subspaces of $U^{\otimes2}\oplus U$. This forces the action on $U$ from that on $V$. Mark the unit, original arrows and quotient maps by their graphs. A linear graph can use its input tensored with the unit in $U^{\otimes2}$, and a vector is marked by its graph from degree zero. Finally mark
$$
\{(x,w)\in U\oplus U^{\otimes3}:[w]=\Phi(x)\in S^3 U\},
$$
where $\Phi$ is the ternary linear map sending each basis element to its cube. These subspaces are stable because the group acts by rational diagram maps. The new diagram consists solely of $B$ and spaces and arrows attached to it, not the original moving vertices.

## The lifting argument

Work over the algebraic closure. The local and socle assertions still hold. Every comparison $B\to B'$ is implemented by a linear map $g:W\to W'$ by conjugation, even though no $A$-linearity is imposed. To prove this, let $e$ project onto a regular summand. The left ideal $Be$ is faithful since evaluation at the regular generator identifies it with $W$. The image idempotent $e'$ is primitive and $B'e'$ is faithful. The central element $z'$ acts nontrivially on $W'$ because of its regular summand. If $z'$ annihilated $e'W'$, it would annihilate $B'e'$, a contradiction. Choose $v\in e'W'$ with $z'v\ne0$. The map $a\mapsto av$ from the target group algebra is injective by the socle assertion. Its image splits off because the regular module is injective because the coefficient-of-identity pairing identifies it with the linear dual of the right regular module, and homomorphisms into that dual are ordinary linear functionals. Primitivity forces $e'W'$ itself to be regular. Evaluation now identifies both faithful ideals with their ambient spaces, giving $g$. The marked projections give components $g_j$, normalized by $g_0=1$.

The commutant of $\operatorname{End}_A(U)$ is $A$ acting on $U$. Restrict a commuting operator to the regular summand, where commuting with right multiplications forces left multiplication, and then use all maps from that summand to $U$. The same applies on $U^{\otimes2}$ and $W$, since the unit gives split embeddings. Thus
$$
c=(g_1\otimes g_1)^{-1}g_2\in(A\otimes A)^\times.
$$
Indeed the tensor arrows imply commutation with the two independent endomorphism algebras, and expansion in a matrix basis in one factor at a time gives the tensor-product commutant. The flip forces symmetry. Tensoring the identity with an inclusion of the trivial line gives $(1\otimes\epsilon)c=1$ where $\epsilon$ denotes augmentation.

The ratio for $g_3$ against $g_2\otimes g_1$ likewise comes from $A\otimes A$ acting on $U^{\otimes2}$ and $U$. To see that the ratio is again $c$, apply compatibility to the tensor of a split $A$-inclusion $U\to U^{\otimes2}$ with the identity and use faithfulness on $U\otimes U$. Similarly for the opposite grouping. With $\Delta(h)=h\otimes h$ on group elements, the resulting equality is
$$
(c\otimes1)(\Delta\otimes1)c=(1\otimes c)(1\otimes\Delta)c .
$$
No factors have been commuted here.

The map $a\mapsto c\Delta(a)$ is consequently a coassociative cocommutative coproduct with counit $\epsilon$. Its linear dual is a commutative unital algebra, hence has a character over the algebraic closure. Dually there is $a$ with $\epsilon(a)=1$ and $c\Delta(a)=a\otimes a$. Locality makes $a$ invertible. Replacing $g$ by $g a$ using the action on $W$ leaves its conjugation on $B$ unchanged and makes every $g_j=g_1^{\otimes j}$. This uses the commutant, not the center of $A$.

The marked subspaces force $g_1$ to lift an original comparison. The Frobenius graph gives $S^3g_1\,\Phi=\Phi'g_1$ with the linear maps extended to the closure, so every entry of $g_1$ satisfies $x^3=x$. The comparison is rational. Conversely every original comparison induces the required commutant comparison by the subgroup hypothesis. Two normalized tensor lifts differ by an element of the commutant $A$ with $\Delta(a)=a\otimes a$ and $\epsilon(a)=1$. Comparing coefficients in the group basis makes this exactly an element of $P$. The construction respects composition.

## Signs and the version without generators

Realize $I^jX/I^{j+1}X$ inside $X/I^{j+1}X$ as a subspace of $B_{10}=\operatorname{Hom}_A(k,U)$ by evaluation at one. Its vectors are fixed by $P$, and its map is forced by conjugation since $g_0=1$. Take the direct sum of the requested layers with the usual frame corrections. Their determinant is the original sign by triangularity.

Here is a sufficient **list-free test** for the rigid case. Start with the original $V$ and $U$ before adjoining quotients. Use any computable unital algebra $A\subseteq\operatorname{End}(U)$ containing all rational automorphism actions, transported by conjugation under true comparisons. A choice is the degree-bounded first-moment algebra on the tensor-power vertex with its construction arrows, as in *Joint signs from bounded-degree transporter equations*. Check that $A$ is a split local algebra with residue $k$. This check and its radical computation are polynomial by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495). The unit on $U$ is required to be fixed by the action through the residue character $\epsilon$.

Require the following additional tests.

1. The left and right regular socles are one-dimensional and the regular module is self-injective. It suffices to test that the two socles coincide in a line and the coefficient functional nonzero on that line gives a nonsingular multiplication pairing. Require that this line be central. A nonzero matrix spanning it acts nontrivially, so the preceding socle argument supplies a regular summand of $U$.
2. Require a counital cocommutative algebra coproduct $\Delta:A\to A\otimes A$ compatible with the diagonal action of actual automorphisms. One explicit test is to take the same bounded moments simultaneously on $U,U^{\otimes2}$, requiring the second coordinate to be uniquely determined by the first, to lie in $A\otimes A$, and to commute with the flip. Check the resulting linear map for multiplicativity, unit, counit and coassociativity on bases. Genuine evaluations then guarantee $\Delta(g)=g\otimes g$ for every genuine automorphism. True comparisons intertwine these constructions by change of variables in the moment equations.
3. Check that the initial padding, summand and graph subspaces, including the Frobenius graph, are stable under $A$ with tensor actions induced by $\Delta$.

These tests actually identify the whole group algebra. In the commutative dual algebra $A^*$, multiplication is induced by $\Delta$. The coefficient functions of the faithful action on $U$ span $A^*$. Stability of the Frobenius graph says that on $S^3U$ the action intertwines the linear cube arrow, so the cube of each matrix coefficient in $A^*$ equals itself. To see this, evaluate the iterated coproduct on the cube of one basis vector and read the coefficient of a pure cube. Therefore $A^*$ is a product of copies of $k$ since every element satisfies $x^3=x$, and simultaneous diagonalization of multiplication splits it. The coordinate evaluations give a basis of group-like elements in $A$. Each has augmentation one and is invertible by locality. They form a group, contained in the actual rational automorphisms by the graph tests. Conversely every rational automorphism is group-like by test 2. The action on $U$ is faithful on the original group by padding. Thus $A$ is exactly its group algebra, and the group is a three-group since the units of residue one form $1+\operatorname{rad} A$. The quotient construction now applies, using the radical for the filtration. In this test one can even recover the group elements by splitting $A^*$, without any given list.

## A stronger direct consequence of the graph test

In fact for ordinary recovery one part of test 2 suffices on its own. No locality, regular summand, dimension hypothesis on the group, or algebra decomposition is needed for this consequence. Include $U$ with its padding and tensor construction and $U^{\otimes2}$ with the product arrow. Project any fixed-degree simultaneous comparison moments to these two vertices, obtaining a linear space of pairs $(x,y)$. If the first projection is injective then **all comparison maps can be recovered deterministically in polynomial time**.

Indeed write $y=T(x)$ on the projected space $L$ of first coordinates. A genuine comparison satisfies $T(x)=x\otimes x$. Identify the matrix space for the second map with the tensor square of the ambient first matrix space. Apply the tensor square of any linear projection onto $L$ to the output of $T$, obtaining $D:L\to L\otimes L$. For each basis functional $f$ of $L^*$ form the linear operator $(1\otimes f)D$. Every genuine $x$ is a common eigenvector with eigenvalues $f(x)$. Starting at $L$, split each current subspace by intersection with the three eigenspaces of the next operator, discarding zero intersections. The total retained dimension never increases, even though the operators need not commute. Each surviving eigenvalue list specifies just one candidate $x$ by its coordinates. Read the original maps by padding and verify every candidate against the original data, including invertibility. This finds every true comparison and no false comparisons. It also works for a linear outer approximation unrelated to moments provided it contains the true pairs.

For the moment choice it suffices to test injectivity on the source self-comparison. Whenever a genuine comparison exists, composing with it and its inverse identifies the self and comparison moment spaces by invertible linear substitution in the equations, so the graph test must transfer. Failure on the comparison then certifies emptiness. This singles out a checkable condition for ordinary recovery and for reversal without any initial group lists. Actual rigidity alone gives no test here for whether the outer approximation has extra directions moving the square. Moreover success implies that the number of actual comparisons is at most $\dim L$, so this direct criterion cannot address arbitrary large groups.
