# Prescribing almost the entire independent-set bound inside a rigid strongly regular graph

Write $q=2^D$. The parameter set
$$
(q^2-1,\ q^2/2,\ q^2/4,\ q^2/4)
$$
allows an independent set of at most $q-1$ vertices. We can prescribe **every edge and nonedge independently** on $q-O(D^2)$ vertices while forcing rigidity, even pointwise definability in four-variable first-order logic.

**Theorem.** For every sufficiently large $D$ there is a common set of $q^2-1$ points with a distinguished list of
$$
m\ge q-C D^2
$$
points for an absolute constant $C$. Every simple graph $X$ on that list extends to a strongly regular graph $G_X$ with the displayed parameters. For each point of the entire common set there is a parameter-free first-order formula in adjacency with at most four variable names that defines exactly that point in **every** $G_X$. In particular all graphs $G_X$ are rigid and distinct labelled inputs yield nonisomorphic extensions.

Thus at order $N=q^2-1$ there are at least $2^{(1/2-o(1))N}$ pairwise four-variable distinguishable rigid examples. Each is characterized up to isomorphism among finite graphs by a four-variable sentence. Use the point formulas to assert unique distinct realizations exhausting the graph, then specify adjacency on the named points. Four is sharp for distinction since any three-variable sentence is constant on that parameter set, even with counting. With two points fixed, the counts of all adjacency types of a third depend only on the parameters and the adjacency of the fixed points, so induction on formulas proves this last assertion.

For the numerical bound, let $A$ be the adjacency matrix. Then $A^2=(q^2/4)(I+J)$ and $A$ acts with norm $q/2$ perpendicular to the constants. Subtract the mean from the indicator of an independent set of size $s>0$ and use its Rayleigh quotient to get
$$
(q^2/2)s^2/N\le(q/2)(s-s^2/N).
$$
Hence $s\le q-1$, attained by the nonzero vectors of a maximal totally isotropic subspace in the binary symplectic graph. Our uniform prescription for arbitrary graphs costs at most an additive $O(\log^2 q)$ relative to this bound.

For comparison, [Cameron, Theorem 7](https://www.sciencedirect.com/science/article/pii/S0012365X03002310) embeds each $n$-vertex graph in a strongly regular graph of order at most $4n^2$. Here the goal is simultaneous control of the parameters, rigidity and low-variable point definitions near the extremal size. For the recognition argument we build on *A sharp four-variable threshold in strongly regular graphs*. Its switches used a bounded number of projections with sparse supports, and the logical encoding required space exponential in the number of represented elements. We instead use many projections, a dense principal switch and one-coordinate changes of projection.

## 1. Geometry and labels

Work on $W=\mathbb F_2^D\oplus\mathbb F_2^D$, writing points $(x,t)$ and the alternating form
$$
B((x,t),(y,s))=x\cdot s+y\cdot t .
$$
Use $D+1$ projections to $D$ bits. Let $P_0(x,t)=t$ and for $1\le i\le D$ let $P_i$ replace just $t_i$ by $x_i$. Each projection kernel is totally isotropic and its own orthogonal complement. We construct simple label graphs $M_i$ on the $D$-bit strings. A label is active if nonisolated. The active inverse images for different projections will be disjoint.

First choose a small set of special labels in each projection. They form the following fixed part of $M_i$.

* Make a path of centers of length $D+i$ in **vertices** for $i>0$, and of length $2D+4$ in vertices for $i=0$.
* Through each center put a cycle of length five. Put an additional triangle through the first center. All the other vertices in these cycles are fresh. These vertices and the centers constitute the special labels.
* In each projection choose its first $D$ center labels to be a basis of the $D$-dimensional label space.

The suffix of a label means all but its first 12 bits. Require every special label suffix to have weight at least four. Require Hamming distance at least four between all distinct occurrences of special label suffixes, also across projections. This choice is possible for all sufficiently large $D$. There are $O(D^2)$ labels in total and each choice excludes only polynomially many strings by the suffix conditions. During any basis choice one must also avoid a proper subspace, excluding at most half the strings.

Call a suffix reserved if it has weight at most one or occurs as the suffix of $t$ at a point with a special projected label in any projection. A special label accounts for at most two suffixes, since changing to its projection replaces at most one coordinate. Furthermore every suffix of weight greater than one accounts for at most one possible special label across all projections, by the distance condition.

Use as list the points $(0,t)$ with suffix not reserved. There are at least $q-CD^2$ since each excluded suffix accounts for $2^{12}$ strings. Identify each such point with its label $t$ in $P_0$.

Complete $M_0$ by placing $X$ on these list labels. Use the last $D+4$ centers of $M_0$ as follows. Join every list label to the last four centers, and join it to the other $D$ of these centers according to its $D$ bits. There are no further edges. The special label conditions and reservation ensure the required disjointness of the active inverse images. Zero is inactive in every projection.

## 2. Parameters and row equations

Define adjacency on nonzero vectors by
$$
A(u,v)=B(u,v)+\sum_{i=0}^D M_i(P_i u,P_i v).
$$
The list induces exactly $X$. Including zero, the sign matrix $(-1)^{A(u,v)}$ is Hadamard. For one projection, rows of equal projected label receive identical sign changes. For distinct labels the original products of the two rows sum to zero on each column fibre by the character sum on the projection kernel, since the row difference is outside its orthogonal complement. The changes multiply these products by a constant on each fibre. In the Gram matrix expansion for all switches together, mixed terms of different changes vanish because their column supports are disjoint. This proves orthogonality. The zero row has positive signs throughout, so in binary every other row has half the entries one, and distinct rows differ on half the entries. This gives the parameters.

Write $A_u$ for a row and $C_u=A_u+B(u,-)$ for its correction. A clean point has zero correction. All basis units are clean by the weight condition. Thus no sum of corrections can be a nonzero linear form, because all corrections vanish on every basis unit by symmetry.

No sum of one, two or three distinct active label rows within a projection is zero. Indeed a vector in the kernel of the label adjacency matrix is constant around each attached odd cycle, using the equations at the noncentral vertices of degree two. A nonzero center would require at least five nonzero entries. For weight at most three, the vector must therefore be supported entirely on list labels, possible only in $M_0$. The four universal incidences force even weight, and the bit incidences then distinguish any two different labels. This proves the claim, working on active labels only. Pulling back to the point space preserves these tests. Rows from different projections have disjoint supports so there is no such dependence across projections either. In particular identical nonzero corrections correspond precisely to the same active label of the same projection.

Use zero provisionally as a formal point with zero row. Let $R(u,v)$ mean that $A_u+A_v=A_w$ for some $w$. Necessarily
$$
w=u+v,\qquad C_w=C_u+C_v
$$
by the vanishing on basis units. If $u$ is active in projection $i$ with kernel $K$, this implies that $v\in K\cup(u+K)$, since one of $C_v,C_w$ equals $C_u$ and the other is zero. The graph on $K$ is empty. In fact for $i>0$, the original $t$ on $K$ has weight at most one, and for $i=0$ it vanishes. Thus no list label occurs and any other projection has weight at most two, excluding special labels. On $u+K$ there is no switch internally because the label is constant and the active supports are disjoint. Its induced graph is bipartite since $B(u+p,u+q')=B(u,p)+B(u,q')$ for $p,q'\in K$.

## 3. Detecting clean points even for a dense switch

A nonzero point $u$ is clean **exactly when** it lies in a four-clique with other points $v_1,v_2,v_3$ satisfying $R(u,v_j)$ for all three. The active case was excluded in Section 2 by the union of an independent set and a bipartite set.

For the converse let $u=(x,t)$ be nonzero and clean. If $t\ne0$ choose a basis vector $f$ in the first half with $B(u,f)=1$. Otherwise choose such a basis vector in the second half. Let $W_0$ be the symplectic subspace of the first twelve coordinate pairs. Inside it, orthogonal to both $u$ and $f$, choose three hyperbolic pairs $p_i,q_i$ orthogonal across pairs. This is possible since the two constraints reduce the rank from 24 by at most four. Put
$$
v_i=f+p_i+\sum_{j<i} q_j .
$$
Together with $u$ these vectors pair to one at all distinct pairs. We may translate all three $v_i$ by a common $z$ in $W_0$ orthogonal to $u,v_1,v_2,v_3$ without changing those pairings.

The translated vectors are clean since their second halves have suffix of weight at most one. If $t=0$ the same holds after adding $u$. If $t\ne0$, the second halves of $u+v_i+z$ have exactly the original suffix of $t$, since $f$ is in the first half. This suffix is reserved by cleanness of $u$. So a switch on any of these sums could arise only from the at most one special label possible on that suffix. For $z$ chosen uniformly subject to the four orthogonality constraints, the first twelve projected bits of $z$ in any specified projection have rank at least eight as functions on the allowed subspace. The chance of hitting the forbidden label for any one sum is at most $2^{-8}$. There is a common $z$ avoiding it for all three.

Thus the three translated vectors and their sums with $u$ are clean. They form the desired clique together with $u$, and the row equations hold by linearity. This proves the test.

## 4. Naming every point with four variables

The test uses four variable names. Each call to $R$ has two arguments, one possible row sum and one test column. As usual, locally shadow names other than the actual arguments of a called formula. Quantification over the added zero is a case split needing no extra names.

Use a fourth variable ranging over clean points to test $u+v=w$ from equality of the row sum and the row of $w$ there. This works because the clean points span. To recover $B(u,v)$, express $u$ as a sum of at most $2D$ clean points, which is possible using the basis. Recursively test the parity of the row values of such summands at $v$. For a fixed length this uses $u,v$, one clean summand and the remaining sum. Allow zero summands. The parity is independent of the decomposition. This gives $A+B$.

Identify equal nonzero rows of $A+B$, using representatives. Its adjacency relation on these classes is exactly the disjoint union of the active label graphs by Section 2. Degree two on this quotient is recognizable with four names by testing for at least two but fewer than three neighbors. The centers are precisely the classes of degree at least three with a closed nonbacktracking walk of length five through degree-two internal classes. Indeed list labels have degree at least four and no neighbors of degree two. The first center in each path is marked by the analogous triangle test. These walk tests use just the initial, previous, current and next classes.

The graph on centers alone consists of the disjoint paths of distinct orders. The two endpoints in each path have one center neighbor, and one endpoint is marked. The distance along a path of centers to its marked endpoint and the total length of the path therefore name every center individually. Explicitly, prescribe the length of a nonbacktracking walk from a marked endpoint to the opposite endpoint and require the given class at the designated step. One needs just the class to be named and the previous, current and next classes. Each center fibre is thus definable.

For each projection the sum of the points in pairs from a designated center fibre gives its kernel. Equality modulo that kernel is now definable. Using the first $D$ named center labels as a basis, every projected label is definable by adding a fixed selection of them, recursively splitting off one summand at a time. This needs only a total and two summands. Giving all projected labels names a single point since the kernels intersect trivially. None of these formulas depends on $X$. This proves the theorem. $\square$
