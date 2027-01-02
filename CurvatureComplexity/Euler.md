# Two adjacent Betti numbers of weighted mixtures

One polynomial-size list of forbidden pairs on a parameter simplex suffices to represent **any two counting functions simultaneously**. Its admissible locus is homotopy equivalent to a wedge of spheres in two consecutive dimensions, with those two multiplicities. It can be realized as the admissible locus of weighted scalar curvature on a fixed three-dimensional Schwarzschild exterior. The forbidden pairs form a connected bipartite graph of maximum degree three, and its girth and the connectivity of the resulting complex can be made arbitrarily large in the sense specified below.

This gives a geometric characterization of SPP and one Euler characteristic test for graph and finite-field tensor isomorphism. The tensor application takes a recent signed counting theorem as an external input. The geometric characterization itself does not require that input.

## 1. The finite presentation and its meaning

A presentation $H$ consists of $N$ explicitly listed vertices and a set of unordered pairs of distinct vertices. Write

$$
C_H=\{\lambda\in\Delta^{N-1}:\lambda_i\lambda_j=0\ \text{for every }ij\in E(H)\}.
$$

Thus $C_H$ is the geometric realization of the independence complex $I(H)$, consisting of subsets containing no forbidden pair. Its reduced Euler characteristic is

$$
\widetilde\chi(C_H)=\chi(C_H)-1
=-\sum_{S\subseteq V(H)}(-1)^{|S|}\mathbf 1_{\{S\ {\rm independent}\}}. \tag{1}
$$

Each graph is a finite specification of the exact parameter set. Cost is charged for that specification, with the coordinates listed even if they occur in no pair. Neither the face list nor a description of arbitrary smooth functions is part of the input.

Here is the geometric content of this presentation. Fix an area $A>0$, and write $P(A)=\tfrac12(A/(4\pi))^{1/2}$. For any fixed mass $m>P(A)$ the set $C_H$ is the admissible locus for mixtures of $N$ smooth positive densities on a Schwarzschild exterior, all mixtures having mass $m$, horizon area $A$, and a strictly outer minimizing minimal horizon. This also works at $m=P(A)$ if equal-area enclosures are allowed.


In detail, for $\rho_\lambda=\sum_i\lambda_i\rho_i$ take the ADM mass and boundary geometry of $\rho_\lambda g$, where $g$ is the exterior metric. Admissibility then asks for nonnegative weighted scalar curvature

$$
R_g+2\Delta_g f-\tfrac12|df|_g^2\ge0,\qquad f=-\log\rho_\lambda,
$$

in the conventions of [McCormick's weighted Penrose theorem](https://arxiv.org/abs/2601.19875). For any parameter outside $C_H$, fix the two coordinates of a violated pair at their positive values. This affine slice has codimension at most two and misses $C_H$. Hence the separation hypothesis of [the mixture classification, §1](../MassAndCurvature/Mixtures.md) holds, proving the assertion. There is no bound on the simplex dimension in this argument.

In fact one fixed collection of local density perturbations can serve every finite graph. In the construction of [the mixture classification, §§2–5](../MassAndCurvature/Mixtures.md), prepare a countable list of disjoint test regions for each positive integer $j$. In the $j$th list use the two-coordinate simplex $(s,t)$ with $s,t\ge0$, $s+t\le1$, and the closed set $st=0$. By the separation argument there, retain rational tests strictly safe on this set that together exclude its complement. Assign the regions of all lists to a single sequence of balls. Choose the common background and shrinking amplitudes by the same summable derivative bounds as there. These choices only use the two-coordinate simplex. In particular they can be made before $N$ and $H$ are specified.

To activate pair number $j$ of the input list, use $(s,t)=(\lambda_i,\lambda_k)$ in the $j$th collection for that pair $ik$. On unused lists simply leave the background unchanged. The resulting profile in every region is affine in the barycentric coordinates, so evaluation at the vertices gives the desired densities. The supports are disjoint, the derivative bounds are uniform on the two-coordinate simplex and every failed pair has a region detecting it. Thus the mass, horizon and curvature conclusions apply simultaneously. Each active list uses just three local profiles, for $(s,t)=(0,0),(1,0),(0,1)$. This is a realization theorem with a fixed countable library of smooth profiles. The complexity statements concern the finite pair data and require no oracle for evaluating the profiles.

## 2. Simultaneous realization

Use the witness convention for $\#\mathrm P$. A function counts strings of a polynomially specified length passing a deterministic polynomial-time predicate. The class $\mathrm{GapP}$ consists of differences of such counts. A language belongs to $\mathrm{SPP}$ when its characteristic function belongs to $\mathrm{GapP}$.


**Theorem.** Given two functions $a,b\in\#\mathrm P$ there is a uniform polynomial-time map on $x$ producing a connected bipartite graph $H_x$ of maximum degree at most three and an even integer $d_x\ge2$ such that

$$
C_{H_x}\simeq
\left(\bigvee_{a(x)} S^{d_x}\right)
\vee
\left(\bigvee_{b(x)} S^{d_x+1}\right). \tag{2}
$$

An empty wedge is a point. The girth of $H_x$ and the number $d_x-1$ can both exceed any prescribed polynomial in $|x|$, with the construction polynomial for that choice. For fixed lower bounds the graph size is linear in the size of the Boolean verification circuit with its input wires. In particular the reduced homology is free abelian, and the same two Betti numbers work over every field.

### Encoding the two witness sets

Use a single Boolean selector $s$ and the larger of the two witness lengths. For $s=0$ require the first predicate and for $s=1$ the second, requiring zero padding beyond the relevant length. Use a polynomial-size Boolean circuit with gates of fan-in at most two. As usual a polynomial-time verifier gives such a uniform circuit by successive local updates of the configuration for the time bound. Introduce a variable for each gate output and clauses enforcing its truth table, one clause ruling out each incorrect assignment of that gate and its inputs. Force the final output true. For every satisfying input the gate variables extend it uniquely. The resulting formula thus has $a(x)$ and $b(x)$ satisfying assignments with $s=0$ and $s=1$, respectively. Add forced variables if needed so the total number $h$ of variables is at least three. For each other variable $z$ include a tautological clause $s\vee\neg s\vee z$ to ensure connectedness.

Create two literal vertices per variable joined by an edge. Add the following mutually nonadjacent test vertices.

* For each variable add one adjacent to its two literals.
* For each clause add one adjacent to all the literals making the clause true.

Finally add two vertices $p,q$ joined by an edge and each adjacent to the literal $\neg s$. They have no further neighbors. Call this connected graph $G$.

### Contracting all failed tests at once

In $I(G)$ take the union $U$ of the closed stars of all test vertices. A closed star consists of the faces that can be enlarged by the vertex, allowing faces already containing it. Any nonempty selection of these stars intersects in the star of the corresponding simplex since test vertices are pairwise nonadjacent. These intersections are contractible and the nerve is a simplex, so $U$ is contractible by the nerve lemma for finite subcomplexes.


A face outside $U$ must contain exactly one literal per variable and hit every clause. It contains no test vertices. Therefore it specifies a satisfying assignment. Conversely the $h$ literals of any satisfying assignment give such a face. For $s=0$ this is already maximal, since both extra vertices are blocked. For $s=1$ it extends by either $p$ or $q$, separately.

In the quotient collapsing $U$ to one point, distinct assignments meet only at that point because their common subfaces omit some variable. For $s=0$ an assignment contributes an $(h-1)$-simplex with its boundary collapsed, giving $S^{h-1}$. For $s=1$ it contributes the join of this simplex with the two isolated choices $p,q$, an $h$-ball. The part in $U$ is exactly the join of its original simplex boundary with those choices, the entire boundary of the ball. Thus this contribution is $S^h$. Collapsing the contractible subcomplex $U$ is a homotopy equivalence by the cofibration property. This proves (2) for $G$ with preliminary degree $h-1$, before adjusting parity and graph restrictions.

## 3. Degree, bipartiteness and girth

We detail the suspension step from [Bıyıkoğlu and Civan, Proposition 3.4](https://arxiv.org/pdf/1302.3064). Replace a vertex $v$ by a path $x-p-q-y$ and split the old neighbors into two sets, attaching one to $x$ and the other to $y$. Allow an empty part. The new independence complex is homotopy equivalent to the suspension of the original.

Indeed write $K=I(G-v)$, and let $A,B$ be its subcomplexes omitting the first and second neighbor sets, respectively. Put $D=A\cap B$. In the new independence complex take the union $L$ of

$$
p*K,\quad q*K,\quad [x,q]*A,\quad [p,y]*B,
$$

where $*$ denotes join and brackets denote a full simplex. The rest is supplied by $[x,y]*D$, intersecting $L$ precisely in $\{x,y\}_{\rm discrete}*D$. In $L$ one can fold $x$ onto $q$ and $y$ onto $p$, obtaining the suspension of $K$. This is a homotopy equivalence by linear interpolation on simplices, and on the intersection it is a homeomorphism onto the suspension of $D$. Extend by taking $[x,y]*D$ isomorphically onto $[q,p]*D$. The gluing lemma for subcomplexes gives a homotopy equivalence on the unions. Subdividing $[q,p]$ at a new vertex identifies the target with the suspension of $K\cup(v*D)=I(G)$. Here we use simplicial joins, including the empty face.


At any vertex of degree $j\ge4$ split off two neighbors. The endpoints then have degrees three and $j-1$, so the sum of degree excesses over three decreases by one. This gives maximum degree three after at most twice the original number of edges in steps.

Taking one part to consist of a single neighbor just lengthens the corresponding edge into a path of length four. Repeat along every edge of the degree-bounded graph until its replacement path has the same even length $1+3l$ for an odd positive integer $l$. The resulting graph is bipartite by coloring every original vertex alike. Each cycle follows whole paths, so girth grows by the length factor. Finally, if the lower sphere dimension is odd, attach a pendant path of length three at a new internal vertex of degree two. This is the empty-part operation and adds one suspension while preserving bipartiteness, girth and the degree bound. All steps preserve connectedness.

Each suspension raises both indicated dimensions by one. The total number of steps determines $d_x$ without any homology calculation. The graph has order linear in the initial circuit size times $1+l$, so the desired girth and connectivity bounds follow by taking $l$ large enough. This proves the theorem.

## 4. The decision class

A language $L$ belongs to $\mathrm{SPP}$ **if and only if** there is a polynomial-time map to the pair presentations in §1 with

$$
\chi(C_{H_x})=
\begin{cases}
2 & x\in L,\\
1 & x\notin L .
\end{cases} \tag{3}
$$

One can require all the restrictions in §2, including the two adjacent sphere dimensions. Indeed given the signed count for $L$ apply (2) with the positive and negative counts. Conversely (1) is a polynomially verified signed sum since a proposed subset is specified by $N$ bits and independence only tests the listed pairs. Thus (3) makes it the characteristic function. Without the two-value restriction, the attainable reduced Euler characteristics characterize all of $\mathrm{GapP}$.

Equivalently the promise problem of distinguishing the two values is complete for reductions from $\mathrm{SPP}$ languages with outputs always satisfying the promise, and has a signed characteristic sum on its promise. This conclusion requires no polynomial procedure to check the promise itself.


For **graph isomorphism** apply [Arvind and Kurur, Graph Isomorphism is in SPP](https://doi.org/10.1016/j.ic.2006.02.002). For **tensor isomorphism over finite fields** assume [Ganz, Exact signed counting for tensor isomorphism over finite fields, Theorem 1.1](https://hexagonmath.org/pdf/2612.09926v1) as stated in that preprint. This second input has not been independently verified here. It treats explicitly presented finite fields with binary prime and dense defining polynomial, dense arrays, and input length charging the dimensions, slots and entries. Its scope includes repeated and dual spaces and simultaneous determinant equations, in particular the ordinary and special-linear cases. Each decision is thus represented by a single locus satisfying (3) in the indicated scope.

In fact, polynomially many adaptive uses of such comparisons in a deterministic polynomial-time decision procedure still give one locus. For a bound on the number of queries, guess the whole bit transcript with unused positions required to be zero. For an answer guessed one use the signed predicate of the query. For an answer guessed zero use one minus that predicate's sum. Products are represented by concatenating witnesses and multiplying signs, padding lengths with forced zero bits. The sum over accepting transcripts is the output bit because every incorrect transcript has a first wrong answer giving a zero factor. This also works when query promises are guaranteed only along correct prefixes, with fixed polynomial clocks on all predicates. Apply (2) once to the resulting signed sum.

The characterization identifies the class exactly with SPP. There is no claim that computing such Euler characteristics takes deterministic polynomial time or that this gives a smaller unrestricted decision class for either comparison problem.

## 5. Recovery under perturbations of the parameter set

Use the $\ell^1$ metric on the simplex and closed offsets $D_r=\{\lambda:\operatorname{dist}(\lambda,D)\le r\}$ for compact nonempty sets $D$. Put $C=C_H$. For every $0<r<2/N$, inclusion $C\subset C_r$ is a homotopy equivalence. Indeed send $\lambda$ to the normalized vector with entries $(\lambda_i-r/2)_+$. At least one entry survives. A point of $C_r$ lies within $r$ of a face supported on an independent set $S$. The sum of its coordinates outside $S$ is at most $r/2$, since moving that mass to $S$ costs twice the mass in $\ell^1$. Thus the normalized point lies on that face. The straight homotopy stays within $r$ of it by convexity. On $C$ the same homotopy stays in $C$ since it never adds to the support.


Suppose $D$ is compact and has Hausdorff distance at most $\delta$ from $C$, with $0<\delta<1/(2N)$. Then in homology over any field, the image of the map from $D_\delta$ to $D_{3\delta}$ is isomorphic in every degree to the homology of $C$. Indeed the chain

$$
C\subset D_\delta\subset C_{2\delta}\subset D_{3\delta}\subset C_{4\delta}
$$

has an isomorphism on homology from the first term to each of the third and fifth. The middle image therefore factors through $H_*(C_{2\delta})$ and contains an isomorphic copy of it, proving the claim. In particular the alternating sum of these image dimensions recovers (3). The stability concerns the parameter set in Hausdorff distance and involves two offsets. It places no bound on the topology of an arbitrary noisy set at offset zero.
