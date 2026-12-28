# Formal complexity of predicting the first negation

We give a family on which every legal answer to the first-negation question is forced. The two candidate circuits are fixed throughout each family. The target changes only at two Boolean arguments. On the free bits of its description, the correct answer is the independent-set predicate of a fixed bounded-degree graph, a conjunction of clauses of width two.

Every balanced flattening of the answer table has exponential rank over every field. Its unique multilinear representative is VNP-complete under projections over every field with at least three elements. Its ordinary accepting-set enumerator is VNP-complete under projections over every field. These statements concern a subcube consisting entirely of promised instances, independently of any answer on ambiguous or invalid inputs.

The example itself has a linear-size Boolean decision circuit. The lower bounds concern specific methods of implementing a predictor and do not resolve P versus NP.

## 1. Forcing the answer with two fixed candidates

Use AND, OR, NOT, positive inputs and constants. Count each NOT gate once independently of fan-out. Fix a power $M=2^r\ge8$, length $n=2M-1$, and observation $p=1^M0^{M-1}$. The allowed number of NOT gates is $r$, one below $\lceil\log_2(n+1)\rceil$. An input supplies a target circuit and two candidates at this budget. At least one is correct and the minimum possible number of NOT gates for the target is $r$. The predictor can output the first NOT value at $p$ of **any** correct implementation within budget, in its stated topological order.

Write $u_j=1^j0^{n-j}$. Define $f_b$ for $b=0,1$ to accept exactly the even-indexed $u_j$ except for the single omission
$$
 t_0=M+2,\qquad t_1=2 .
$$

**Lemma 1.** The two functions have explicit polynomial-size circuits with $r$ NOT gates. Every correct implementation within budget has first NOT output $b$ at $p$ for $f_b$.

Read the NOT outputs in topological order as a binary integer with the first bit most significant. On comparable inputs it cannot increase. Indeed at the first unequal gate all earlier NOT outputs agree and its input is monotone in the original inputs with these outputs held fixed. The integer must strictly decrease on any decrease of the function by the same argument at the output. Along the prefix chain $u_0,\ldots,u_n$ there are $M-1$ decreases. Hence at least $r$ NOT gates are necessary. With $r$ gates, $M/2$ decreases before reaching $p$ force first bit zero for $f_0$, and $M/2$ decreases after $p$ force first bit one for $f_1$.

Here are details of the small implementations, using the rank method of [Kardeş](https://arxiv.org/abs/2612.00464). For $f=f_b$ put $t=t_b$ and
$$
 j(x)=\left\lfloor (|x|+1-f(x))/2\right\rfloor,\qquad
 R(x)=j(x)-[\,|x|>t,\ f(x)=[|x|\text{ even}]\,].
$$
Then $0\le R<M$. On a cube edge the increment of $j$ is at least the indicator of a decrease of $f$. A new subtraction can only matter on entry to a word where $f$ agrees with even parity. If the predecessor also agrees, it too is subtracted, since level $t$ has no agreeing word. Otherwise $f$ is unchanged and $j$ increases by one. This proves monotonicity of $R$ and strict increase on decreases of $f$.

Use monotone predicates $T_i=[R\ge i]$ and $G_i=T_{i+1}\vee(T_i\wedge f)$ for $0\le i<M$, with $T_M=0$. The latter are monotone since $f$ is nondecreasing on comparable points of equal rank. They have small ordinary circuits and are constant zero below a weight interval of bounded width and constant one above it, since $j-1\le R\le j$. Such a monotone predicate $g$ with interval $[a,b]$ has a polynomial-size monotone circuit. Push ordinary negations to literals using both polarities. Replace each $\neg x_i$ by
$$
 g(x_{i\leftarrow0})\vee[\,|x_{\ne i}|\ge b\,].
$$
The replacement lies between the two restrictions of $g$ at zero and one. Thus on positive inputs it never loses a true literal and on negative inputs it never introduces a true literal. The replacement has interval $[a,b-1]$. Recursing with shared replacements for identical literals takes polynomial size at bounded width, with thresholds at the base computed by the ordinary monotone counting recurrence.

Compute the bits of $M-1-R$ from most to least significant. For a bit of $R$, OR over all more significant prefixes $v$ the conjunction of the threshold for the integer $v1$ followed by zeros and the previously complemented bits at the zero positions of $v$. A larger prefix fails the threshold and a smaller one fails a complemented bit. Negate this result once. The resulting complemented representation allows monotone comparisons $[R<i+1]$, giving output $\bigvee_i(G_i\wedge[R<i+1])$. Only the term for the actual rank can contribute. This proves the lemma.

### Description convention

Use ordinary circuit records with a table of constant input bits, signed literal references and a fixed list of gates. A constant input can be read at many leaves. In the following subcube the only free fields are the entries $z_1,\ldots,z_m$ of this table, each written once. With the entries fixed, the target is an OR of width-two CNFs over literals and constants. This is a depth-three formula with constant leaves addressed by reference. In a format that copies the value at every leaf, the same rule holds as a function of the underlying parameters. The map to that longer format repeats bits, so the formal projection claim about **independent description coordinates** is specific to the table convention.

Let $H$ be any simple graph on the $m$ positions and set
$$
 R_H(z)=\bigwedge_{ij\in E(H)}(\neg z_i\vee\neg z_j).
$$
Use the two fixed circuits of Lemma 1. In the target include a term for every prefix accepted in common, each specified by its $n$ literals. Add $[x=u_{t_0}]\wedge R_H(z)$ and, for each edge $ij$, add $[x=u_{t_1}]\wedge z_i\wedge z_j$. Thus the target is $f_{R_H(z)}$. The target at the observation itself is always one. Exactly one supplied candidate is correct, and the first NOT output of every correct implementation is $R_H(z)$. One may take $M$ the least power of two at least $m+8$.

## 2. One family for two formal problems

For a graph $H$ define the independent-set polynomial and the multilinear representative of the predicted bit by
$$
 I_H(X)=\sum_{S\text{ independent}}\prod_{i\in S}X_i,\qquad
 B_H(X)=\sum_{S\text{ independent}}\prod_{i\in S}X_i\prod_{i\notin S}(1-X_i).
$$
The second expression is uniquely determined by the Boolean values, since the Boolean point indicators form a basis. Restricting a multilinear polynomial by fixing variables to bits commutes with taking this representative in the remaining variables.

**Theorem 2.** There is a polynomial-time constructible sequence of bounded-degree graphs $H_k$ on $m=\operatorname{poly}(k)$ vertices with the following properties.

1. The directed Hamiltonian-cycle polynomial $\mathrm{HC}_k$ is a projection of $I_{H_k}$ over every field and of $B_{H_k}$ over every field of size greater than two. Each remaining indeterminate is used at just one vertex.
2. Across every partition of the $m$ variables with both sides of size at least $m/3$, the matrix of Boolean values of $B_{H_k}$ has rank $2^{\Omega(m)}$ over every field. The same holds for the coefficient matrices of $B_{H_k}$ and $I_{H_k}$.

Both polynomial families belong to VNP. Sum over a Boolean vertex indicator $a$ with the factor $\prod_{ij\in E(H)}(1-a_i a_j)$, and use the per-vertex weights $(1-a_i)+a_i X_i$ for $I$ or $(1-a_i)(1-X_i)+a_iX_i$ for $B$. The verifier polynomial has polynomial degree and size. By [Valiant's completeness theorem for directed Hamiltonian cycle, Theorem 5](https://sites.math.washington.edu/~billey/colombia/references/valiant.completeness.1979.pdf#page=13), the projections therefore imply the stated VNP-completeness. The construction uses the signed independent-set method studied by [Briquel and Koiran](https://arxiv.org/abs/0902.2300).

### A bounded-degree graph for both projections

Start with a polynomial-size Boolean circuit checking whether the specified arc bits form exactly one spanning directed cycle. Check all in- and out-degrees and follow successors from a specified vertex, requiring the first return after exactly $k$ steps. Introduce a wire variable per gate, encode each bounded fan-in gate by equivalent width-three clauses and require the output true. This gives exactly one satisfying extension of each accepted arc vector. Reduce occurrences to a constant by using a separate copy for every incidence and enforcing equality around a cycle by directed implications. Retain a designated copy of each arc bit, adding a tautological occurrence if needed. No new choices arise.

For every resulting Boolean variable make two adjacent vertices for its two possible values. A **test** is a pair of adjacent vertices, both linked to the same specified set of neighbors. Put such a test on each variable pair and on the vertices representing the true literals of each clause. Distinct tests have no edges between them.

For each arc $e$ add vertices $a_e,b_e$ and denote by $f_e$ the false vertex of the designated variable. Add a test on $\{a_e,f_e\}$ and a separate test on $\{b_e,f_e\}$. Add the direct edge $a_e f_e$, leaving $b_e$ nonadjacent to $f_e$. Finally add a disjoint normalization edge. The degree is bounded absolutely. We will enlarge this graph by vertices specialized to zero.

For $I$ give both value vertices weight one, and give each enabled test weights $-1,0$. With no specified neighbor selected, summation over the test gives $1-1+0=0$. Otherwise the test vertices are excluded and give one. Disable a test with weights $0,0$. Enable the variable and clause tests and the $a_e$ tests. Give $a_e$ weight $X_e$ and assign zero to the $b_e$, their tests and the normalization edge. The surviving configurations pick exactly one value per variable and satisfy every clause. The direct edge and enabled test together require $a_e$ exactly when the arc is true. The result is $\mathrm{HC}_k$.

For $B$ the weights of absence and presence at a vertex with parameter $p$ are $1-p,p$. For constant parameters $p\ne1$ pull out $1-p$, leaving ordinary presence weight $w=p/(1-p)$. Conversely any $w\ne-1$ is available by setting $p=w/(1+w)$. Choose $w\notin\{0,-1\}$ and put $w'=-1-w$. Both weights are available and nonzero. Give the value vertices ordinary weight $w$ and each enabled test ordinary weights $w,w'$. Now $1+w+w'=0$ implements exactly the same cancellation as before. Use all variable and clause tests but this time enable the $b_e$ tests. Set all $a_e$ and their tests to zero.

Keep $b_e$ at the indeterminate parameter $X_e$ in the original absence/presence convention. When the arc is true, $f_e$ is absent and the enabled test forces $b_e$, giving $X_e$. When false, the test is already satisfied and $b_e$ is free, giving $(1-X_e)+X_e=1$. This explains the different adjacency choices for the two arc vertices. The remaining factor $\lambda$ is the product of the constants pulled out times $w$ raised to the number of Boolean variables, hence nonzero. Give the two endpoints of the normalization edge parameters $1,1-\lambda^{-1}$. Their contribution is $\lambda^{-1}$. This proves the formal projection over every field with more than two elements.

In particular a circuit for $B$ over $\mathbb F_2$ yields one for $\mathrm{HC}$ over $\mathbb F_4$ by extending scalars. Expanding every gate in a fixed two-dimensional basis over $\mathbb F_2$ and taking the base coordinate gives a circuit over $\mathbb F_2$ at constant-factor overhead. This gives a circuit reduction, with no claim of an $\mathbb F_2$ projection for $B$.

### All balanced partitions

Let the graph so far have $v$ vertices. Add an explicit bounded-degree expander $E$ on between $4v$ and $9v$ new vertices and match the old vertices to distinct new ones. For example, take the [Margulis–Gabber–Galil construction](https://www.cs.princeton.edu/~zdvir/expanders/Gaber-Galil-notes.pdf) on the next square at least $4v$, ignoring loops and parallel copies. Removing parallel copies loses at most the bounded degree factor in edge expansion. Setting the new vertices to zero preserves both projections. The whole graph has bounded degree. In fact a set of size $s\le m/2$ either cuts at least $s/4$ matching edges, or contains at least $3s/8$ expander vertices since each included old vertex except for the crossing ones requires an included new vertex. The complement contains at least $m/2-v\ge3m/10$ expander vertices. Expansion therefore gives $\Omega(s)$ crossing edges.

For a balanced partition greedily select an induced matching from the crossing edges. Choosing one edge and deleting all crossing edges touching the closed neighborhoods of its endpoints discards only a bounded number. The matching has size $\ell=\Omega(m)$. Fix every other vertex to zero. The remaining value matrix is a row and column permutation of
$$
 \begin{pmatrix}1&1\\1&0\end{pmatrix}^{\otimes\ell},
$$
of rank $2^\ell$ in all characteristics. This is also a submatrix of the coefficient matrix of $I$, whose coefficients are the Boolean table. For $B$ the coefficient and evaluation matrices are related by invertible Boolean interpolation matrices on each side. This proves Theorem 2.

## 3. Consequences for any completion

At the description lengths above let $P$ be any total Boolean predictor that is correct whenever required. Its unique multilinear representative restricts by constants to $B_{H_k}$, without identifying any two remaining variables. Its two-weight enumerator
$$
 \sum_{a:P(a)=1}\prod_i Z_{i,a_i}
$$
projects to $I_{H_k}$ by imposing the constant fields using the two indicator weights and leaving $(1,X_i)$ on the free fields. Thus these unrestricted polynomial families inherit the corresponding hardness statements. Membership in VNP for an arbitrary completion is not assumed.

The flattening bound applies directly to representations of the Boolean table. In a tree tensor network of maximum internal degree three with a leaf per input bit, give weight one to free-bit leaves and zero to all others. A centroid leaves components of weight at most half the total, one of which has at least a third for large $m$. Contracting the fixed leaves and cutting that edge expresses the restricted matrix as a sum of at most its bond dimension many rank-one matrices. Thus some bond dimension must be $2^{\Omega(m)}$, independently of the tree shape. The same conclusion holds for an exact read-once oblivious algebraic branching program in any order, by cutting after half the free bits. This argument does not bound networks permitted to read the same bit independently at several leaves.

For a formal circuit consequence one can insert any lower bound on exact circuit size $L(\mathrm{HC}_k)$. In particular the stated bound in OpenAI, [*Circuit lower bounds for Hamiltonian cycle and the permanent*](https://raw.githubusercontent.com/openai/math/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf), 24 November 2026, Theorem 1.1, would give
$$
 \exp\!\left(\Omega\!\left(\frac{(\log m)^2}{(\log\log m)^2}\right)\right)
$$
for the multilinear representative of every such completion, since $k\le m\le k^{O(1)}$. This quantitative statement relies on that external preprint and is separate from the unconditional projections and flattening bounds.

### Where a functional circuit can evade the transfer

Here is a precise version using only the parameter positions. Let $C$ be an arithmetic circuit of size $s$ agreeing with the promised bit after all other fields have been fixed. It can have arbitrary degree and cancellations. On its formal output define commuting idempotents
$$
 E_i C=(1-X_i)C|_{X_i=0}+X_i C|_{X_i=1},\qquad
 D=\dim\operatorname{span}\{\prod_{i\in S}E_i C:S\subseteq[m]\}.
$$
Then
$$
 L(\mathrm{HC}_k)\le O((s+m+1)D^{\log_2 3})
$$
over every field. We include the interpolation argument to specify exactly what this restriction measures.

Decompose $C$ by choosing either $E_i$ or $1-E_i$ in every coordinate. The nonzero joint components are linearly independent since the projectors are orthogonal. They span the displayed space by expansion in both directions, so their set $A$ of Boolean eigenvalue words has size $D$. The all-ones component is the required multilinear representative $B_{H_k}$.

On $A$ scan squarefree monomials in graded lexicographic order and keep those independent of earlier ones. They span all functions since Boolean point indicators are multilinear. Their supports form a downset $\mathcal B$. Indeed multiply any discarded relation by the extra variables of a superset. Reducing repeated powers lowers degree, while disjoint multiplication preserves lexicographic comparisons at equal degree. Thus the superset is discarded too. Expand the all-ones indicator on $A$ in this basis and substitute the commuting operators. This expresses $B_{H_k}$ as a linear combination of $\prod_{i\in S}E_i C$ for $S\in\mathcal B$.

Each partial interpolation costs $O((s+m+1)2^{|S|})$ by branching on the indicated coordinates. For $\alpha=\log_2 3$ one has $\sum_{S\in\mathcal B}2^{|S|}\le|\mathcal B|^\alpha$. Split at one coordinate and induct on the downsets of sizes $a\ge b$ for absence and presence, deleting that coordinate. The inequality $a^\alpha+2b^\alpha\le(a+b)^\alpha$ follows from $(1+t)^\alpha-t^\alpha\ge2$ at $t=a/b\ge1$, with the zero case immediate. This proves the claimed bound by the projections.

Only the free register of the description was interpolated. Under the cited formal lower bound any polynomial-size functional circuit must have superpolynomial $D$ there already. But even the direct arithmetic circuit $\prod_{ij\in E(H)}(1-X_iX_j)$ is correct on all these inputs and has individual degree at most the constant degree of the graph.

For this direct circuit $D$ is **unconditionally exponential**. Take $\Omega(m)$ vertex-disjoint connected triples with no edges between them. To obtain them in a bounded-degree connected graph, choose a connected triple in any remaining component of size at least three and delete its closed neighborhood. At termination the remaining components have size at most two and each has an edge to the deleted set, so only a bounded number of vertices per chosen triple can remain. Set all variables outside the triples to zero. On a triple with center $y$ and neighbors $x,z$ the factor is $(1-xy)(1-yz)$, times $1-xz$ when the neighbors are adjacent. It has degree two in $y$ in every characteristic and its interpolation in $y$ is nonzero. These two polynomials are independent. The triples have disjoint variables, so choosing independently whether to interpolate each center gives $2^{\Omega(m)}$ independent products. Specialization to zero commutes with the chosen interpolations, proving the bound before specialization. Thus neither bounded individual degree, correctness on a full subcube, nor uniqueness of the candidate suffices to pass from formal to general Boolean lower bounds.

## 4. A fixed optimal slice tuple representing the answer table

There is also a direct local-algebra realization on the same $m$ bits. Orient the edges of $H=H_k$ arbitrarily. Use bases $e_i,e_i'$ and $f_i,f_i'$ in the first two modes. Use a distinct third-mode label for each of the following matrices, with juxtaposition denoting outer product.
$$
 e_i f_i'+e_i'f_i,\qquad e_i f_i,\qquad e_i f_j\quad(i\to j).
$$
The first two matrices occur once per vertex and the third once per edge. This gives a sparse binary concise tensor of side lengths $O(m)$. Each pair of indices occurs at most once, giving disjoint nonempty row supports in the flattenings.

The tuple selecting the spans of the unprimed basis vectors and zero in the third mode is optimal at total dimension $2m$. Indeed drop the edge matrices, leaving disjoint triangles of three support positions each. Scale the four vectors at each vertex by powers of a parameter with weights $a,a+c,b,b+c$ respectively. Give the two third-mode labels weights $-a-b-c,-a-b$. With independently chosen generic integral weights at each vertex this preserves the projected tensor and separates the indices in each mode. Every slice tuple then specializes to a coordinate cover. In echelon bases ordered by weight, scale each pivot back to one and let the parameter go to zero. The quotient vanishing equations for incidence are closed and the dimensions stay fixed. Each triangle requires two indices since no one meets all three entries. Projection cannot increase slice rank, proving optimality.

On the pivot chart of this tuple the images of $e_i,f_i$ in the quotients are arbitrary combinations of primed vectors. The first matrix at $i$ forces the images to be $t_i e_i',-t_i f_i'$ by comparing entries. All remaining matrices give precisely the relations in
$$
 A_H=F[t_1,\ldots,t_m]/(t_i^2,\ t_i t_j\text{ for }ij\in E(H)).
$$
Thus there is just one geometric point in this chart. The forced first NOT bit on $z$ is exactly $[t^z\ne0\text{ in }A_H]$. The multigraded Hilbert series is $I_H$, and weighting the surviving basis vectors by both presence and absence gives $B_H$. The same chart therefore exhibits simultaneously a linear-time monomial test, VNP-completeness of the aggregate and exponential rank across every balanced partition. The tensor, optimum and chart are fixed before the description bits are supplied.

These are research arguments for independent review. No priority claim is made.
