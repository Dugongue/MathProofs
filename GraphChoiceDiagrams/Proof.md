# Optimal graph representations at ratio three realize groups, compact diagrams and probability measures

Let $\mathbb F$ be $\mathbb R$ or $\mathbb C$ and write $U_{\mathbb F}(m)$ for the orthogonal or unitary group. For a simple graph $H$, an **assignment of multiplicity $m$** gives each vertex $v$ an orthogonal projection $P_v$ of rank $m$ on $\mathbb F^{3m}$, with
$$
 P_v P_w=0\qquad(vw\in E(H)).
$$
There is no condition on nonedges. Write $\mathcal R_m(H)$ for the space of assignments modulo one simultaneous change of orthonormal basis, with the quotient of the product topology. It is compact metrizable for finite or countable $H$. Our graphs contain triangles, so the ambient dimension is minimal. All the following constructions work with the **same graphs** over both fields and for all $m\ge1$.

## 1. Results

**Theorem 1.** From any finite presentation of a group $\Gamma$ one can construct a finite graph $H$ of absolutely bounded maximum degree, in polynomial time for explicitly written words, with homeomorphisms
$$
 \mathcal R_m(H)\ \simeq\
 \operatorname{Hom}(\Gamma,U_{\mathbb F}(m))/U_{\mathbb F}(m).
$$
The action on the right is conjugation. These identifications preserve direct sums. Given a homomorphism $\Gamma\to\Lambda$ by generator images between two such groups, one can realize precomposition by restriction to an induced subgraph. The graph for $\Lambda$ in this assertion may depend on the homomorphism.

For $G=\overline H$ one has
$$
 \alpha(G)=\Theta(G)=\vartheta(G)=3,
$$
where $\Theta$ is Shannon capacity and $\vartheta$ is the Lovász number. Projective rank of $H$ and the fractional Haemers bounds of $G$ over $\mathbb R,\mathbb C$ equal three, attained already at multiplicity one.

Even under these guarantees, with an explicit **unique** multiplicity-one class over both fields, it is not semidecidable whether all assignments for all $m$ are direct sums of this one. For either field, on the instances where this fails, the least multiplicity witnessing failure has no computable upper bound in the graph order.

For a fixed ordered pair of vertices $a,b$ and a real $t$ a **pin** is the equation $P_aP_bP_a=tP_a$. Write $\mathcal R_m(H;t)$ for the pinned space. Let $\operatorname{Sym}^m(X)=X^m/S_m$ consist of unordered multisets of size $m$.

**Theorem 2.** There is a single countable graph $H$ of bounded degree with a pin location and two induced self-embeddings such that the following holds. Write $S_0,S_1$ for restriction by the embeddings and $S_w$ for successive restrictions in word order. There are fixed words $w_l$ of length $O(\log(l+2))$.

Given **any countable diagram of compact metrizable spaces and continuous maps**, number its objects $X_i$ and arrows $f_l$ separately by distinct nonnegative integers. There are distinct $t_i$ and homeomorphisms
$$
 \operatorname{Sym}^m(X_i)\ \simeq\ \mathcal R_m(H;t_i)
$$
taking the multiset map of every $f_l:X_i\to X_j$ to $S_{w_l}$. They intertwine multiset union with direct sum. In particular every point of the full pinned space splits uniquely into multiplicity-one classes up to order. Empty spaces are allowed. The pins are obtained from one common real code and the object indices.

On taking the closure of normalized traces of all projection words over all multiplicities, the same diagram becomes the spaces of Borel probability measures with the pushforward maps. Every finite induced restriction containing the initial frame has the numerical guarantees of Theorem 1 before pinning. Finite pinned tests recover the full spaces by inverse limits. No finite description of an arbitrary compact diagram is asserted.

For context see [projective rank](https://arxiv.org/abs/1310.7120), [Harris on graph homomorphism games](https://arxiv.org/abs/2305.18116), *Nonsemidecidable equality with a fixed Lovász number at every rational above two* and *All countable diagrams of compact spaces in a single planar discrepancy problem*. The binary words below use the latter diagram idea. Here the task is to recover **all** optimal assignments at each multiplicity, with no extra choices from the encoding.

## 2. A frame with no residual coordinate ambiguity

Use the thirteen directions of [Yu and Oh](https://arxiv.org/abs/1109.4396). We prove the multiplicity statement directly. Identify vertices with their subspaces when convenient. Take a triangle $E_1,E_2,E_3$, so the ambient space is their orthogonal sum. For each $i<j$ put an orthogonal pair $D_{ij}^{+},D_{ij}^{-}$ perpendicular to the remaining axis. This means adding edges for those orthogonalities, so the pair splits $E_i\oplus E_j$. For each of the four sign triples $s$ with $s_1s_2s_3=1$ add $B_s$ perpendicular to $D_{ij}^{-s_i s_j}$ for all $i<j$.

We claim that in suitable coordinates $E_i\cong M=\mathbb F^m$ the pair subspaces are the two diagonals $(u,\pm u)$ and $B_s$ consists of $(s_1u,s_2u,s_3u)$. These formulas also give existence. Let $R_{ij}$ be the reflection with eigenspaces $D_{ij}^{\pm}$ of eigenvalues $\pm1$ in the pair of axes, and $\pi_{ij}$ the projection onto the pair.

The space of tuples $b_s\in B_s$ satisfying $\sum b_s=0$ has dimension at least $m$. Put
$$
 w_i=\sum_s s_i b_s.
$$
For distinct $i,j,k$ one has $R_{ij}\pi_{ij}b_s=s_k\pi_{ij}b_s$. Consequently
$$
 R_{ij}\pi_{ij}w_k=0,\qquad R_{ij}w_i=w_j.
$$
Indeed the first identity gives $w_k\in E_k$ for every $k$, after which the second follows from $s_is_k=s_j$. If one $w_i$ vanishes then all vanish. The four characters $1,s_1,s_2,s_3$ are an orthogonal basis on the four signs, so $b_s=\sum_i s_i w_i/4$. Each coordinate map to $w_i$ is therefore injective and hence onto $E_i$. Identifying the three axes by these equal-norm maps gives the claim. Only the simultaneous action of a common $U_{\mathbb F}(m)$ on the axes remains. In particular a three-coloring is impossible, since it would give a multiplicity-one assignment using only three lines.

## 3. Arithmetic forced by orthogonality

Each construction step introduces new graph vertices and edges. Use the following rule repeatedly. For disjoint $m$-planes $P,Q$ (intersection zero), a new vertex perpendicular to both is forced to be $(P+Q)^\perp$. Thus by introducing this normal first we can also require another vertex to lie in $P+Q$. The disjointness conditions needed below are consequences of the displayed coordinates.

We use variables that are $m$-planes in a coordinate pair, enforced by an edge to the remaining axis. Exact equality of two such variables is forced by a common perpendicular in that pair, which is unique if they agree.

We can transfer $(u,v,0)$ in a variable plane to $(u,0,\pm v)$, meaning the same transformation on every vector of the plane. Add the diagonal plane $(0,h,\mp h)$ to the variable and intersect the sum with $E_1\oplus E_3$. The summands are disjoint and intersection gives precisely the required $m$-plane. This works for any pair of positions and the unused coordinate. Through the spare position we can therefore interchange entries and make independent sign changes.

For a matrix $X$ on $M$ write $[X]=\{(u,Xu,0)\mid u\in M\}$. Zero and identity are available from the frame.

* A plane $P$ in the first pair is $[X]$ for a unitary $X$ exactly when $P$ is perpendicular to its copy under $(u,v)\mapsto(u,-v)$. Indeed every pair in $P$ then has equal component norms, making projection to the first component injective and hence bijective. Polarization gives the isometry. Swapping coordinates now gives the inverse.
* Given $[X],[Y]$, add the planes $(u,Xu,0)$ and $(0,v,Yv)$ and intersect with the first and third axes together. These summands are disjoint by their first two coordinates. The intersection consists of $(u,0,-YXu)$. Transfer gives $[YX]$.
* For addition take the disjoint planes $(u,Xu,0)$ and $(0,Yv,v)$ and intersect their sum with the perpendicular to $(h,0,-h)$. This gives $(u,(X+Y)u,u)$. Add the third axis, disjoint by the first coordinate, and intersect with the first pair to obtain $[X+Y]$.

Thus integer noncommutative polynomial equalities can be imposed on unitary inputs and their inverses with unique auxiliary assignments in the fixed frame. Each step is continuous on the permitted data, for example by the closed graph property on compact sets of inputs and subspaces with unique outputs. All operations commute with simultaneous conjugation and orthogonal direct sums.

### Application to finite presentations

Represent each generator by a unitary input, compute each relator using multiplication and inverse and equate it to the identity. This gives the first homeomorphism of Theorem 1. Indeed continuous construction from the representation space followed by quotient gives a bijection from a compact space to a Hausdorff space by the frame calculation. Only conjugation remains. To implement a homomorphism, include a separate copy of the graph for $\Gamma$ in that for $\Lambda$, match their frames and require the former generators to equal the prescribed words on the latter. All added arithmetic and comparison vertices can be placed outside the former graph. Its assignment is uniquely determined in the matched frame.

Here and below the degree bound is implemented as follows. Give each elementary operation its own copy of the frame. Two frames are matched using edges from each axis in one to the differently indexed axes of the other and from each pair diagonal to the opposite diagonal of the other. This forces equality of corresponding subspaces, including all four $B_s$ by Section 2. Match the frames along a chain. Every value used many times in a coordinate pair is passed along its own chain by successive equality comparisons, with a fresh occurrence for each use. Each comparison has its own frame if needed. A vertex is thus used in boundedly many fixed finite constructions. This uses linear size in the number of operations and occurrences. A separate graph included for a homomorphism can have one spare occurrence of each generator and one frame used for the attachment.

### Fixed graph parameters

The trivial representation gives an explicit real multiplicity-one assignment. Let $u_v$ be its unit vectors. For $G=\overline H$ the vectors $u_v\otimes u_v$ are unit vectors orthogonal on nonedges, and the unit handle corresponding to $I_3/\sqrt3$ has overlap $1/\sqrt3$ with all of them. Thus $\vartheta(G)\le3$. Tensoring this certificate and applying Bessel's inequality gives $\alpha(G^{\boxtimes n})\le3^n$ for every strong power, while the triangle in $H$ gives equality. In particular $\alpha(G)=\Theta(G)=\vartheta(G)=3$. The Gram matrix of the $u_v$ fits $G$ with rank three over either field. Every fitting matrix with $m$-by-$m$ identity diagonal blocks and zero blocks on nonedges contains an identity submatrix of size $3m$ from the independent triple. This proves the fractional Haemers claims by dividing minimum fitting rank by $m$ and taking the infimum. The triangle likewise proves optimality of ratio three for projective rank, defined by allowing any ambient dimension and dividing by the common projection rank.

### Undecidability despite a unique initial assignment

By [Bridson and Wilton](https://arxiv.org/abs/1401.2273) there is no algorithm deciding whether a finitely presented group has a nontrivial finite quotient. Existence is semidecidable by enumeration. We may restrict to perfect groups. Compute the abelianization by integer linear algebra. When nontrivial it already gives a nontrivial finite quotient and we replace the presentation by one for $A_5$.

Existence of a nontrivial representation in some finite dimension over either field is equivalent here to existence of a nontrivial finite quotient. One direction uses permutation matrices. In the other, form the subring of $\mathbb C$ generated over $\mathbb Z$ by entries of the generator matrices and their inverses, adjoining the reciprocal of one nonzero entry of a generator minus identity. Modulo a maximal ideal the matrices remain invertible and the selected generator remains nonidentity. The residue field is finite. Indeed a field finitely generated as a ring over $\mathbb Z$ is finite over its prime field by Zariski's lemma. In characteristic zero its generators would be integral over $\mathbb Z[1/N]$ for some positive integer $N$ by clearing denominators, impossible for the reciprocal of a prime not dividing $N$.

For perfect groups the only one-dimensional representation is trivial. The direct sum condition in Theorem 1 therefore holds exactly when the group has no nontrivial finite quotient. For any fixed $m$ the existence of a nontrivial representation is decidable by real closed field quantifier elimination, using real and imaginary parts as needed. A computable upper bound by graph order on the first failure would decide the finite quotient question. This proves the remaining assertions of Theorem 1.

## 4. Bounded real coordinates with unique auxiliary choices

To pass to arbitrary compact spaces we need self-adjoint matrices in the unit interval. In particular an encoding must not introduce extra points from infinite slopes or independent choices of square roots.

Use a plane $P$ in the first pair and require orthogonality to its transform $(u,v)\mapsto(-v,u)$. This gives
$$
 \langle u,v'\rangle=\langle v,u'\rangle
 \qquad ((u,v),(u',v')\in P).
$$
Let $V=\{v\mid (0,v)\in P\}$. The first-coordinate image is $V^\perp$ by orthogonality and dimension. After subtracting vertical components one gets a self-adjoint graph on $V^\perp$ together with the vertical part.
Thus in a common orthonormal basis on the axes $P$ is a direct sum of real projective directions $(a,b)$, including $(0,1)$. Conversely all such planes qualify.

Use $P$ on the first two axes and its copy on the last two. On each eigenline the vectors $(a,b,0)$ and $(0,a,b)$ are independent, including when either $a$ or $b$ vanishes. Their common perpendicular is $(b^2,-ab,a^2)$. Add the plane $(h,0,-h)$, disjoint from this perpendicular because $a^2+b^2>0$, and intersect with the first pair. This gives $(a^2+b^2,-ab,0)$. Using addition and negation as above, we have constructed the graph of a self-adjoint contraction $F(P)$ with eigenvalues
$$
 \frac{2ab}{a^2+b^2}.
$$

For a sequence of such planes impose
$$
 P_j=[F(P_{j+1})]\qquad(j=0,1,\ldots).
$$
Every plane is now a graph of a self-adjoint contraction. Conversely each such graph at index zero extends in exactly one way. Indeed $x\mapsto2x/(1+x^2)$ is a strictly increasing bijection of $[-1,1]$ onto itself, so its inverse on self-adjoint contractions is uniquely determined by spectral calculus and is continuous. This infinite chain realizes exactly one bounded input and has no extra choices.

For a variable $X$ in $[0,I]$ use the preceding construction for both $X$ and $2X-I$, imposing the indicated arithmetic equality. All scalar variables below use this convention, except for intermediate arithmetic values, which are forced by the operations. We can require that any specified countable list of bounded self-adjoint inputs commute by imposing $XY=YX$ pairwise. On such a list all polynomial constraints are then scalar constraints in a common eigenbasis. This remains true for a countably infinite list since nontrivial successive spectral splittings in finite dimension must terminate.

A rational constant in $[0,1]$ is forced by integer multiplication. On such commuting variables a condition $x\le r$ for rational $r\in[0,1]$ can be expressed with a unique slack $x+s=r$, $0\le s\le1$.
We also have unique positive parts. For $x-r=u-v$ require $uv=0$ and $0\le u,v\le1$. This gives $u=(x-r)_+$ and $v=(r-x)_+$. Use commuting variables throughout. Hence nonmembership in an open box specified by finitely many strict rational inequalities is expressed by setting the product of their positive parts to zero. A binary bit $d$ is enforced by $d^2=d$, and multiplying such a product by $d$ activates the exclusion exactly on components where $d=1$.

## 5. One graph for all the diagrams

Use the rooted binary tree of finite words $w$, including the empty word. At each node place a label $(\alpha,x)$ with
$$
 \alpha\in\{0,1\}^{\mathbb N},\qquad x\in[0,1]^{\mathbb N},
$$
and a separate binary code $c\in\{0,1\}^{\mathbb N}$. Indices start at zero. Require codes to agree with both children. Enumerate a countable rational open box basis of the space of triples of labels, using strict coordinate inequalities relative to the cubes, and include the whole space. At each node and for each $j$ exclude the $j$-th box for the triple of labels at the node and its two children when $c_j=1$. Thus for any closed set $K$ of triples a suitable code specifies exactly membership in $K$. Take all basis boxes disjoint from $K$.

Interleave $c$ and $\alpha$ at each node as digits $b_{2j}=c_j$, $b_{2j+1}=\alpha_j$. Put
$$
 4p_j=b_j+p_{j+1},\qquad 0\le p_j\le1.
$$
The unique solution is the weighted tail $p_j=\sum_{k\ge j} b_k 4^{j-k-1}$. In particular $p_0$ determines the two sequences uniquely, since the first differing digit outweighs the remaining tail.

Implement these rules in a graph by Sections 2–4. At each node require joint commutation of its inputs, codes and label coordinates with those of its two children, including commutation between children. For clarity, the local system uses a private copy of each child input needed and identifies it with that child's value. No commutation with distant nodes is assumed. All auxiliary scalar computations are within these commuting lists. The two vertices for the pin are the first axis and the plane $[p_0]$ at the root. The compression of its projection to the first axis is $(I+p_0^2)^{-1}$, by the formula for projection onto a graph. Pinning at $t=(1+p^2)^{-1}$ therefore forces $p_0=pI$ for $p\in[0,1]$.

Use identical copies of the countable construction at every node. Each value with infinitely many uses is carried along a ray of copies with equality between neighbors. Each operation and comparison has a local frame matched to the other frames there along one countable chain. Arithmetic may use a bounded number of occurrences per link in these chains. Match initial frames between each parent and child. For each child value imported at a parent, use a designated occurrence at the child and one at the parent, with its common perpendicular for the equality comparison at the parent. This adds no edge inside the child. Every elementary instruction has bounded size and each vertex belongs to boundedly many instructions, giving an absolute degree bound. The construction uses a fixed enumerable list of instructions independent of the desired diagram. One can also allocate an entire copy ray to each signal and reserve a separate position according to each instruction number, so unused positions need no test for future occurrences. The graph is unchanged on passing to either child subtree with its descendants. Prefixing the node addresses by a letter gives the asserted induced embeddings.

### Choosing a code

Embed each $X_i$ in the countable cube, for example by scaled distances to a countable dense set for nonempty $X_i$. Code $l$ by the binary expansion of $l+1$ of length $d$, preceded by $d$ ones and a zero. These words $w_l$ are prefix free. Enumerate the pairs $(i,v)$ of object indices and proper prefixes of code words, including the empty prefix, by a fixed injection of pairs into $\mathbb N$.
Use the sequence with a single one at the corresponding index as the tag $\alpha$ of this state.

From a label in state $(i,v)$ carrying a point of $X_i$, each next letter has one of the following effects.

* For a longer proper prefix, update the prefix and keep the point.
* For a completed $w_l$ with an assigned arrow of source $i$, apply that arrow and enter its target with empty prefix.
* In all other cases reset to the empty prefix of $i$ and keep the point.

Take $K$ to be the closure of the resulting triples of a label and its two updated labels. At a prescribed tag of the parent there are no additional triples. Indeed that tag is isolated among the tags by its single one, and the corresponding triples form a compact set by continuity of the transitions. This includes the case of an empty object. Use the resulting common code $c$. For each $i$ use the pin obtained by combining it with the tag of $(i,\varnothing)$. Distinctness follows from the digit expansion.

### Recovering the whole space

For multiplicity one, each root point of $X_i$ determines the entire tree and all auxiliaries, and every assignment must arise this way up to the common frame change. For multiplicity $m$, fix the frame. The root code and tag are scalar by the pin, and the root coordinates commute. Their joint eigenspaces carry points of $X_i$, by simultaneous diagonalization with the children and the triple constraint. On a root joint eigenspace, both children must act by scalars given by the two prescribed updates, even if the eigenspace has dimension greater than one. Indeed every refined joint eigenvector gives exactly the same pair of updated points. At each child the same argument works on its **own** joint eigenspaces, which may combine several previous ones. Hence all subsequent coordinates are scalar on the original root joint eigenspaces by induction. The auxiliary choices are uniquely forced and respect these sums.

Thus the orbits are precisely multisets of root points, with multiplicities recorded by eigenspace dimensions. Construction from ordered tuples is continuous in each coordinate of the assignment, by continuous updates within each state, the arithmetic and continuous functional calculus. It factors through the compact symmetric power and gives a homeomorphism onto the Hausdorff quotient. Restriction along $w_l$ applies the indicated arrow pointwise, proving the functorial assertion.

## 6. Probability measures and finite tests

For each finite word $v_1\cdots v_k$ of vertices use the coordinate
$$
 \frac{1}{3m}\operatorname{Tr}(P_{v_1}\cdots P_{v_k}).
$$
At a multiset this is the integral of the corresponding multiplicity-one function against the empirical probability measure. The multiplicity-one functions determine every probability measure on $X_i$. Indeed compressing each projection $[x_j]$ of a root coordinate to the first axis gives $(1+x_j^2)^{-1}$ on that axis. Products of such compressions have normalized traces equal to one third of the corresponding monomials. The coordinate functions $(1+x_j^2)^{-1}$ separate points, so their real polynomials are dense in the continuous real functions by Stone–Weierstrass. Equal-weight empirical measures of arbitrary size are weakly dense in probabilities on a compact metric space, by finite partitions of small diameter and approximation of their weights by rationals. Continuity and compactness thus identify the closure with the probability space, homeomorphically. Restricting the words gives pushforward. For an empty object both spaces are empty.

Take an exhaustion by finite induced subgraphs containing the root frame and pin vertices. Without pinning there is an explicit multiplicity-one assignment on the entire graph by taking all codes, tags and point coordinates zero, so every finite stage has the parameters proved in Section 3. At fixed multiplicity the pinned space is precisely the inverse limit of the finite pinned orbit spaces. Compatible orbits admit representatives agreeing on all overlaps by successive common changes of basis. If two assignments agree up to change of basis on each finite stage, the possible changes form decreasing nonempty closed subsets of a compact group, giving a single global change. Compactness gives the homeomorphism. Each finite test is given by polynomial equations on projections, with the pin value as a parameter. In particular an empty pinned space has a finite obstruction at that multiplicity. For algebraic pins these individual finite feasibility tests are decidable.

This proves Theorem 2.
