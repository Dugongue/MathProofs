# Deterministic witnesses on rigid constant-rank tensors

For every fixed $k=\mathbb F_q$ with $q>2$, the families of [Recovering a tensor subsystem, Sections 3–5](Subsystem.md) admit deterministic polynomial-time recovery of all simultaneous determinant triples **and a comparison for every attainable triple**, from the raw entries and without an isomorphism oracle. This includes the instances where the three dimensions are divisible by $q-1$, all joint triples occur by varying the target and each nonempty comparison has a unique triple.

We prove a more general entry test. It gives a sufficient condition related to [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The paper is informal. The procedure can decline on general tensors.

## 1. Getting rational lines from the subsystem

Apply the reconstruction lemma of [Subsystem, Section 1](Subsystem.md). In the coordinates it computes we have
$$
 A_H:U\times S^{d-1}U\to S^d U/H,\qquad (x,y)\mapsto xy\bmod H.
$$
For $A_H$ and $A_{H'}$ in their respective spaces every comparison is
$$
 (f,\ c S^{d-1}f,\ c\,\overline{S^d f}),\qquad (S^d f)H=H',\qquad c\in k^\times .
 \tag{1}
$$
The bar means the induced map of quotients. These spaces all have polynomial size in the original input. Retain the original-coordinate identifications on the inputs and output.

Let $N$ be the input length and $C$ a fixed constant. For some $Q$ a positive power of the characteristic dividing $d$, let $b=d/Q\ge2$. Compute
$$
 W=\{u\in S^bU:u^Q\in H\},\qquad
 R=k\langle M\in\operatorname{End}_k U:D_M W\subseteq W\rangle,
$$
using polynomial derivations $D_M$ induced by $M$ on the degree-one generators. These are precisely the subsystem and auxiliary derivative algebra of [Subsystem, Section 2](Subsystem.md). They are transported by every genuine comparison. All indicated powers may be tried.

Require that $R$ be a product of copies of $k$. Compute its primitive idempotents by the finite-algebra algorithms of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). For each such idempotent $e$ put $V=eU$, $W_e=(S^b e)W$. Require
$$
 \dim V,\ \dim W_e\ \le C\log_2(N+2).
$$
These requirements allow enumeration of all rational lines in $V$ and all forms $F\in W_e$ in polynomial time over fixed $k$.

For each $F$ compute $P(F)\subseteq S^{b-1} V$, the span of its first partial derivatives. By the chain rule this span is covariant under changes of variables. For a candidate line $kx\subset V$ consider the nonempty list, if any, of subspaces $P(F)$ containing $x^{b-1}$. Keep the line if that list is nonempty and its intersection equals $k x^{b-1}$. Test this by linear algebra. Require that all kept lines together form an unordered basis of lines of $U$. The test and the resulting set are intrinsic. In particular any true $f$ in (1) must take the source set to its counterpart.

## 2. A graph test for matching the lines

Choose an arbitrary nonzero representative $x_i$ on each line. Make a directed graph with these lines as vertices. For distinct $i,j$ include the edge $i\to j$ if the coordinate of $x_i^{d-1}x_j$ is nonzero on at least one element of $H$, in the monomial basis for the chosen representatives. Rescaling a representative does not change the graph. Every map in (1) induces a graph isomorphism.

For one explicit test color the vertices first by the pair of in- and out-degrees. At each round refine colors by the old color and the two multisets of colors of in- and out-neighbors, using identical naming rules at the two ends. Stop when the color partition stabilizes. Require distinct final colors on the source. There are at most $\dim U$ strict refinements. Now the only possible bijection is forced, or a comparison is impossible. The same procedure works whenever a polynomial list covering all possible graph matches is computable. For example if all but $l$ vertices have singleton colors and $l!\le(N+2)^C$, one may simply enumerate the remaining bijections.

If an intrinsic source test passes and the corresponding target test fails or has incompatible data, report the empty set. A source test that fails can instead be skipped. The graph is used only to restrict the candidates. The next step tests the whole relation space.

## 3. Scalar recovery by linear congruences

Fix one candidate bijection and let $f_0$ carry chosen source representatives to their matched target representatives. In the source polynomial space put
$$
 \widetilde H=(S^d f_0)^{-1}H'.
$$
The remaining label map is diagonal $D x_i=u_i x_i$, $u_i\in k^\times$. The task is to decide $(S^d D)H=\widetilde H$. Write both spaces by row bases in reduced row echelon form with the same ordering of all monomials. A nonzero diagonal rescaling of columns does not change the pivot columns. Require equal dimensions and the same pivots, indexed by exponent vectors $\beta_1,\ldots,\beta_l$. With entries $a_{j\alpha},a'_{j\alpha}$ at column $\alpha$, equality of the subspaces is equivalent to
$$
 a_{j\alpha}\,u^{\alpha-\beta_j}=a'_{j\alpha}.
$$
Indeed after rescaling columns one restores the reduced row basis by dividing each row by its pivot multiplier. Check zero entries directly and convert the other equations to linear congruences modulo $q-1$ using a generator of $k^\times$. The generator and log table have constant size because $k$ is fixed. Solve by integer Smith reduction, obtaining an inhomogeneous solution and generators of the homogeneous solution group or establishing infeasibility. Both the number and bit length of the coefficients are polynomial.

A solution gives (1) with $f=f_0D$ and $c=1$. Every other solution for this bijection differs by precomposition with the source automorphism given by a homogeneous diagonal solution in (1), and an arbitrary $c$. Thus the simultaneous determinant triples above this bijection are generated as a translate by the triples of the homogeneous generators and the generator for $c$. Convert each base comparison and each source generator to original coordinates before taking determinants, using the stored identifications. Traverse the subgroup of $(k^\times)^3$ by multiplication, recording the corresponding products of the three matrices. This takes at most $(q-1)^3$ states per bijection and constructs witnesses for every attainable triple. Union over candidate bijections. Necessity and sufficiency of (1) ensure exactness.

## 4. Verification on the rigid family

Use the family of [Subsystem, Section 3](Subsystem.md), including the optional eight-variable block in Section 5. Here $b=2$ in odd characteristic and $b=3$ in characteristic two. The computed algebra $R$ is diagonal in the hidden basis and contains each projection onto a block of at most eight coordinates. Its primitive idempotents therefore project onto subsets of those blocks. Every $W_e$ consists of sums of pure powers on the corresponding subset, and its different coordinate evaluations remain nonzero and pairwise independent because those properties hold on $W$.

For such a form the derivative span is exactly the coordinate span of the powers $x_i^{b-1}$ on its support, since $b$ is nonzero in $k$. For each $i$ and each other $j$ in the subset there is a form whose support contains $i$ and omits $j$. Consequently each coordinate line passes the intersection test, also for a singleton subset using any nonzero restriction. Conversely every intersection is a coordinate space in those powers. If it has dimension one and is spanned by $x^{b-1}$, then $x$ lies on that coordinate line, by equality of pure powers up to scalar. This proves that the recovered rational lines are exactly the intended ones.

In these coordinates the relations are pure powers and one additional form
$$
 \sum_i x_i^{d-1}x_{i+1}+x_1^{d-1}x_3
$$
with cyclic indexing. The graph is a directed cycle with the extra edge $1\to3$. Vertex $1$ is uniquely of outdegree two and vertex $3$ is uniquely of indegree two. The successive unique out-neighbors of $3,4,\ldots,n-1$ acquire individual colors since each predecessor already has a unique color and a unique out-neighbor. The remaining vertex $2$ is then distinguished as well. Thus the graph test passes.

This proves the announced oracle-free result even though the full tensor has only scalar automorphism derivatives at every order. The essential operation is to recover the intermediate relation space while retaining the original equations for the final scalar test.
