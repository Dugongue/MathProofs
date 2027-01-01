# Affine sums on pair labels and reduction to rigid comparison

We compare finite graphs with their **full abelian automorphism groups** supplied by generators. The groups may have many primes and arbitrarily large rank. Vertex colors may be named. The criterion below tests linear constraints that can involve an unbounded number of cells. Its test uses a group of functions given by linear equations. The group itself can be exponentially large.

## 1. The displacement module

Use the notation of [Quotient, Sections 1 and 4](../GraphOrbitExtensions/Quotient.md). Here are the details needed in this argument. Let $A$ be the full group on a graph of order $n$. Its orbits are cells indexed by $I$. The stabilizer $H_i$ of a point of cell $i$ is the same for all its points by commutativity. Choosing origins identifies these cells with $Q_i=A/H_i$ in additive coordinates. A mixed pair label on cells $i,j$ is an $A$-orbit of ordered pairs. Identifying a label with its reverse when we reverse the cells gives a set $T_e$ for $e=\{i,j\}$, with one copy of each label. In an orientation $ij$ this is a torsor for
$$
                          Q_{ij}=A/(H_i+H_j).
$$
In fact the pair of points $u,v$ has label $v-u$ in this quotient. We retain both directed presentations with their reversal correspondence. The chosen origins give a point $o_e\in T_e$ with coordinate zero. This point is **not named**. Reversing direction negates the group coordinates.

Let $C$ be the direct product of the $Q_{ij}$ indexed by unordered pairs of distinct cells, equivalently the arrays with $z_{ji}=-z_{ij}$. Write
$$
          B=\operatorname{im}\left(\prod_i Q_i\longrightarrow C,\qquad
                      x\longmapsto(x_j-x_i)_{ij}\right).
$$
For fixed $k\ge3$ let $Z_k$ consist of arrays restricting on every set of at most $k$ cells to the differences of some local choices of the $x_i$. In particular $B\le Z_k$.

Use the cell and pair-label structure of Quotient. It records endpoint data, colors, adjacency, all occurring label triangles including repeated cells, and all simultaneous incidences of pair labels on tuples of up to $k$ distinct cells. Add $T_e$ as a separate sort linked to the two directed presentations. This costs polynomial size and uniquely extends every label comparison.

A comparison $\theta$ induces cell bijections and on $T_e$ has the form $v\mapsto L_e v+d_e$, with target indices identified by the cell match. Indeed the internal triangles give the addition laws of the $Q_i$, and the triangles with two points in one cell give the translation actions of $Q_i,Q_j$ on the mixed labels. Thus the internal label maps are group isomorphisms and induce the same linear part $L_e$ on the common quotient. Together the $L_e$ transport $B$ and $Z_k$ to their target counterparts. The tuple incidences on the origins give $d\in Z'_k$. Conversely such a label comparison lifts to a graph isomorphism exactly when $d\in B'$. Necessity uses the images of the origins. For sufficiency solve $x_j-x_i=d_{ij}$ in the target and map each cell by its internal isomorphism followed by translation by $x_i$. This realizes the prescribed labeled differences, hence the colors and edges. Each graph comparison acts on all the labels since it conjugates the full groups. A lifting self-comparison fixes every label since it is in $A$.

## 2. Rooted affine sums

Allow a fixed polynomial-time rule on the label structure that selects a family of roots, each a tuple of bounded length of its vertices. The rule is required to commute with label isomorphisms, including all ties. For each root $a$ use a polynomial-time invariant coloring $\sigma_a$ of the disjoint union of the $T_e$, with common names across inputs. Examples include incidence refinement after naming the entries of $a$. These rules use the label data, never the chosen origins. We may include multiple rules by distinguishing their types.

For every prime $p\le n$ take $m_p$ the largest power of $p$ at most $n$ and put $R_p=\mathbb Z/m_p\mathbb Z$. Fix $a,p$. Let $U_{a,p}$ be the additive group of functions $u$ from the occurring color names to $R_p$ satisfying these two conditions.

1. For every $e$, the function $f_e=u\circ\sigma_a|_{T_e}$ is affine. Thus $f_e(t+v)-f_e(t)=\lambda_e(v)$ is independent of $t$, defining a homomorphism $Q_{ij}\to R_p$.
2. The resulting total slope $\lambda_u:C\to R_p$, given by $\lambda_u(v)=\sum_e\lambda_e(v_e)$, vanishes on $B$.

Both conditions are independent of orientation. Reversal negates both the coordinate and the character on that coordinate. The conditions also do not depend on the origins.

Mark $a$ by the occurring color names, the group $U_{a,p}$ on these coordinates and the homomorphism
$$
                   s_{a,p}(u)=\sum_e f_e(o_e)
                   \qquad(u\in U_{a,p}).                     \tag{1}
$$
Changing origins moves $(o_e)_e$ by an element of $B$. Thus the homomorphism is independent of the choices even when no individual $o_e$ can be chosen invariantly.

These marks are polynomial-time data. The first conditions are linear congruences at all local differences. In the second condition use just generators of $B$. Solve over the integers with modulus variables, and project to the color coordinates. Use [Kannan and Bachem, Smith and Hermite forms](https://doi.org/10.1137/0208040) as in Quotient. To give canonical names one can take the Hermite form of the full inverse image of the graph of (1) under reduction of the integer lattice modulo $m_p$, in sorted color coordinates with the output last. This lattice is generated by the lifted graph generators and the modulus multiples of unit vectors. Equality of this lattice is exactly equality of the subgroup and homomorphism. No enumeration of $U_{a,p}$ is needed.

**Lemma 1.** After the marks have been imposed, every comparison transports $B$ to $B'$ by its linear part and has displacement in the target copy of
$$
                  E=Z_k\ \cap\!
                   \bigcap_{a,p,\ u\in U_{a,p}}\ker\lambda_u .
                                                               \tag{2}
$$
For a comparison of the previous structure that displacement condition is also sufficient to preserve the new marks. All true graph comparisons survive. The linear parts transport $E$ to $E'$.

**Proof.** Before marking, the color names at a root and at its image already agree. Affineness is preserved and the slope of the pullback is the target slope composed with the linear part. The linear part transports $B$ so the two groups of functions coincide coordinatewise. Now
$$
      s_{a,p}(u)=\sum_e f'_{\theta e}\bigl(\theta(o_e)\bigr)
                 =s'_{\theta a,p}(u)+\lambda'_u(d).
$$
This proves both directions. All the equations hold for $d\in B'$, and the linear transport of the slopes proves the last assertion. $\square$

One can iterate the procedure for a fixed polynomial number of rounds, allowing later colors to depend on earlier marks. Use the intersection in (2) over **all** rounds. The invariant rules now apply to the structure at the start of their round. The proof of Lemma 1 works by induction. At each stage renumber colors jointly on the two inputs, retaining the old relations. Require all subsequent rules to be invariant under injective renaming of this palette, so that a single-input test is independent of the other input. It suffices to record the marks on the original bounded-length root tuples with the round number and the common color number. Thus the total written size stays polynomial. The equations defining $E$ require just generators of each $U_{a,p}$ because the slopes are additive in $u$. No lower bound on the number of independent effects of the colors is assumed.

## 3. Rigid comparison

**Theorem 2.** Fix the rules above and put $D=E/B$. The following hold with the full abelian groups supplied.

* If $D=0$ on both sides, there is a deterministic polynomial-time reduction to one pair of rigid graphs, with lifting of a positive answer.
* If $D$ on both sides has at most a fixed number of prime divisors, with a fixed bound on each primary generator rank, there is a smart deterministic polynomial-time Turing reduction to rigid graph isomorphism, including computation of an original map on success.

These are bounds on $E/B$. The order, ranks, prime divisors and number of involved cells of $Z_k/B$ are unrestricted.

**Proof.** The marked structure has only relations of bounded arity. Encode by simple graphs with unique extensions as in [Quotient, Section 2](../GraphOrbitExtensions/Quotient.md). An isomorphism of marked structures induces an affine map $D\to D'$ by its linear part and the class of $d$. This respects composition because the mixed-label maps do. By Lemma 1 and Section 1 the comparisons sending zero to zero are exactly those lifting to the original graphs. On self-comparisons only the identity does so. All auxiliary relations and encoding vertices have unique images once the cell and pair labels are mapped. This proves the first assertion.

For the second assertion use the argument of [Defect, Theorem 1](../GraphOrbitExtensions/Defect.md). In detail, the automorphism group of the marked structure acts faithfully on $D$ by affine maps, with trivial stabilizer at zero. Its order is at most $|D|$, polynomial since the primary exponents are at most $n$. Its elementary abelian subgroups have bounded ranks. Indeed in a primary factor of rank $r$ the automorphism group is a quotient of a subgroup of $\operatorname{GL}_r(\mathbb Z/p^m)$, for $p^m$ its exponent. The congruence filtration bounds the ranks of all elementary abelian $p$-sections by $3r^2$ as in [Rank, Section 3](../GraphOrbitLifting/Rank.md). Other elementary abelian subgroups embed in $\operatorname{GL}_r(\mathbb F_p)$ by reduction modulo $p$ since the reduction kernel is a $p$-group. They have rank at most $r$ by simultaneous diagonalization. Allowing translations adds at most $r$ by intersection and projection. Add the bounds across the bounded number of primes.

[Rank, Theorem 2](../GraphOrbitLifting/Rank.md) now recovers the marked graph groups and a comparison when one exists by smart rigid queries. List the polynomially many comparisons, test (1) of Quotient for each, and lift on success. Every true graph comparison supplied a surviving map. $\square$

**No supplied groups.** Suppose the full group is abelian and the chosen test in Theorem 2 holds after every individualization, including the empty one. Use common canonical color rules, with the bounds imposed also on the pinned inputs. The two-pin descent of [Quotient, Corollary 2](../GraphOrbitExtensions/Quotient.md) gives full group recovery and comparison by smart rigid queries on this promise. In brief, having the full group fixing through vertex $i$, compare extra pins $(i,z)$ against $(y,i)$ for $y,z>i$ with earlier pins retained. Both groups are known by point stabilization. For every attainable $y$ one trial succeeds by taking its witnessing map and putting $z$ equal to the preimage of $i$. These witnesses together with the known stabilizer generate the previous group. Rigid comparison maps can be recovered by successive extra pin tests on the rigid outputs. Thus comparison on this promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$ exactly if rigid nonisomorphism has a promise $\mathsf{UP}$ verifier. Positive rigid answers have unique certificates, and guessing the certified answers in order gives a unique transcript. Conversely all rigid graphs satisfy the promise since every coordinate group is trivial.

## 4. A smaller structure using only visible differences

We give another sufficient criterion for a reduction to a single rigid pair. It needs neither the rank bounds of Theorem 2 nor a list of character relations.

An edge bit between distinct cells $i,j$ is a function of the mixed label in $T_e$. Divide $T_e$ by the subgroup of $Q_{ij}$ whose translations preserve this function. Denote the resulting torsor by $T_e^*$ and its group by $V_e$. Its function is still well defined. A constant rectangle gives a singleton. Set
$$
                        V=\prod_e V_e,\qquad L=\operatorname{im}(B\to V).
$$
In the smaller structure retain cells and their colors, internal labels with their addition laws and adjacency, and the $T_e^*$ with their endpoints and bits. Record the actions on $T_e^*$ of the internal difference labels of both endpoints, as ternary relations. Translating the first endpoint subtracts its image, while translating the second adds its image. These are relations on the actual labels independent of coordinates.

An isomorphism of these data acts affinely on the $T_e^*$, since the endpoint actions are transitive and addition is preserved. The linear parts carry $L$ onto $L'$. As in Section 1, this map lifts to the original graph if and only if its displacement lies in $L'$. Indeed the same internal maps and cell translations work, since the entire adjacency test between cells now factors through $T_e^*$. A self-map that lifts is still the identity since $A$ fixes all retained labels.

The orbit of the chosen zero labels under $L$ is an affine subset
$$
                   \mathcal P=o+L\ \subseteq\ \prod_e T_e^* .
$$
It is independent of the chosen origins. Thus it suffices to mark a nonempty polynomial-size subset of $\mathcal P$ that is invariant under all true comparisons. Any map matching even one pair of such tuples must send $\mathcal P$ onto $\mathcal P'$ by the linear transport of $L$, and hence lifts. We will use separate listings on direct factors in order to allow $\mathcal P$ itself and even the product of the list sizes to be very large.

For each prime $p$ split the group coordinates $V_e$ by taking their Sylow $p$-subgroups, and the corresponding torsors by quotienting by all other Sylow subgroups. The torsors are the product of their projections. Retain these projections with the incidence from the old labels. The subgroup $L$ also splits across primes. Within one prime we allow an invariant partition of the edge coordinates into parts such that this primary subgroup of $L$ is the product of its restrictions on the parts. Taking one part always works. For a proposed partition the product assertion is checked by comparing group orders. The parts and all further auxiliary data must transport under the isomorphisms of the smaller structure before adding the marks.

### Orthogonality on the visible coordinates

For a part at prime $p$ write $V_0$ for its product of primary groups, $L_0$ for the projected difference subgroup and $\mathcal P_0$ for the projection of $\mathcal P$. Suppose the following data are available by invariant polynomial-time rules on the smaller structure.

* There is an anchor in each projected label torsor. Write $a$ for their tuple on the part.
* There is a symmetric biadditive pairing $\beta:V_0\times V_0\to\mathbb Q/\mathbb Z$ preserved under the induced linear maps. It suffices to give values on generators, of orders dividing $m_p$. The pairing need not be perfect.

**Theorem 3.** Suppose that on each part the radical
$$
                   R=L_0\cap L_0^\perp
                     =\{x\in L_0:\beta(x,L_0)=0\}
$$
has generator rank at most a fixed $r$. With the full abelian automorphism groups supplied, comparison reduces in deterministic polynomial time to one rigid pair. Neither the orders and ranks of the ambient groups and difference subgroups nor the total number of parts are bounded.

**Proof.** Use coordinates relative to $a$, so $\mathcal P_0$ is the translate $v+L_0$ for $v=o-a$ on these coordinates. List the elements $z$ of $v+L_0$ satisfying
$$
                      \beta(z-q,L_0)=0                         \tag{3}
$$
for **some** vector $q$ supported on at most $r$ of the part's edge coordinates. Enumerate these $q$ by subsets and local elements, with the empty choice allowed. For each, solve the equations by the finite abelian methods of Section 2. The answer is empty or a coset of $R$ of size at most $m_p^r\le n^r$. Keep one occurrence of each resulting $z$.

This list is nonempty. Map $V_0$ to the character group of $R$ by $q\mapsto\beta(q,-)|_R$. Its image is a finite abelian $p$-group of generator rank at most $r$. Indeed the character group has the same cyclic factors as $R$ and its subgroups have rank at most $r$, by counting elements killed by $p$. The image is generated by the images of individual edge coordinates, so a subset of at most $r$ of these elements generates it. Take a basis modulo $p$ and lift, which generates by successive correction modulo powers of $p$. Thus $\beta(v,-)|_R$ can be matched by a $q$ with the prescribed support, combining multiples within their respective coordinates.

Now $\beta(v-q,-)|_{L_0}$ annihilates $R$. Every such character is given by pairing with some $l\in L_0$, since the image from $L_0$ has order $|L_0|/|R|$ and is contained in the character group of $L_0/R$ of that same order. Therefore $z=v-l$ satisfies (3).

Attach a vertex for each listed tuple $a+z$, with incidence to its part and the individual projected label entries. Keep only one copy per tuple within a part. These sets transport under every genuine comparison, since $\mathcal P_0$, anchors, pairings and the support bound do. Conversely the nonempty lists force every comparison to carry $\mathcal P_0$ to the corresponding translate. Taking products proves transport of $\mathcal P$. Every self-comparison thus lifts and is the identity on labels. The projected sorts, parts and tuple vertices have uniquely determined images. There are polynomially many entries since the lists are never multiplied out. Encoding the structure gives the desired rigid pair. $\square$

**Concrete rules.** An anchor at $p$ is the average of a distinguished set or multiset of projected labels of cardinality prime to $p$. Subtract a temporary origin, sum and divide by that cardinality in the finite $p$-group, then add the origin back. The result is independent of the temporary origin. For example project every adjacency-one label in the visible torsor and retain multiplicities. The same construction can use any invariant color with qualifying size, chosen by the least common color name.

In particular, if each nonconstant rectangle has precisely two distinct rows then $V_e$ there is binary. The number of distinct rows is the index of the period subgroup since the first endpoint acts transitively on mixed labels. There is a unique adjacency-one visible label on each such edge. Use it as anchor and take the ordinary binary dot product on these edges, identifying the nonzero value with $1/2$ modulo $\mathbb Z$. Then $L$ is a binary linear code. The case $r=0$ is precisely the complementary dual condition of [Massey](https://www.sciencedirect.com/science/article/pii/0012365X9290563U). In this case the marked tuple is obtained by the unique orthogonal projection of $v$ along $L$. Every hypothesis in this example is directly testable on the supplied data.

The same two-pin argument as in Section 3 applies whenever the hypotheses of Theorem 3 hold after all individualizations. In particular the binary visible-label rule applies to rigid graphs since their mixed labels are singletons. With this rule the promise comparison is in $\mathsf{UP}\cap\mathsf{coUP}$ if and only if rigid nonisomorphism is in promise $\mathsf{UP}$. These results leave open arbitrary rank of the radical in one part.

## 5. A connected example with exponentially many obstruction values

Take an even number $m\ge2$ of copies of a circular prism graph, each consisting of two cycles of the same even length $h\ge6$ with a matching joining corresponding vertices. In each prism choose two distinct matching edges, called left and right. Identify the right edge of each prism but the last with the left edge of its successor, identifying endpoints in pairs. No other identifications are made. Write $T$ for this simple graph and call each common edge a seam. No vertex lies on two seams.

Use the binary parity construction of [Quotient, Section 6](../GraphOrbitExtensions/Quotient.md) with one equation per incident prism. Specifically at each vertex $i$ take a cell in its own color. Its points are binary assignments on the edges incident to $i$ with even sum on each of the incident prisms separately. At a seam endpoint the shared bit enters both equations. Ordinary cells have four points, and seam endpoint cells have eight. Between cells at the ends of each edge $e$ put adjacency exactly when the two bits on that edge sum to a prescribed bit $\epsilon_e$. There are no other edges.

In each cell every incident bit takes both values, directly from its equations. Thus equality of rows to each adjacent cell distinguishes its bit partition. An automorphism must preserve each of these partitions and so adds a fixed local assignment to every point of the cell. The additions must agree across edges. Conversely any such compatible set of additions is an automorphism. Thus the full group is abelian and its elements are the choices of even edge assignments on the individual prisms agreeing on shared bits.

Each cell is one orbit. An even star assignment at a vertex of one prism extends to an even assignment on the prism. After fixing its incident edges the remaining parity defects are even in total, so pair them by paths in the connected graph left after deleting that vertex. At a seam endpoint do this in both incident prisms using their common prescribed bit. Extend successively to adjacent prisms, prescribing only the incoming seam bit. Both bit values extend, using the zero assignment or a cycle through the edge. This proves transitivity. The same extension shows the group has rank
$$
                    m(h+1)-(m-1)=mh+1 ,
$$
since the cycle space of one prism has dimension $3h-2h+1=h+1$, and each new prism imposes one independent matching equation. A base has size at least $(mh+1)/3$. The nonconstant rectangles connect all cells.

Each visible edge quotient is binary. Use the whole edge set as one part. The orthogonal space $L^\perp$ of the visible shift code is spanned by the $m$ indicators of the edge sets of the individual prisms. Indeed orthogonality to the translations at a vertex says that the restriction of the test vector to the incident edges is a linear combination of the defining local parity checks. At an ordinary vertex there is one coefficient and at a seam endpoint there are two. Within any prism the coefficients agree along every nonseam edge. Removing the seam edges leaves its two cycles joined by at least one matching edge, hence connected. The coefficient is constant throughout that prism. On a seam their two values add. This proves the claim, and the indicators are independent by the private edges.

The Gram matrix on this basis has zero diagonal since $3h$ is even. Its only ones are immediately above and below the diagonal. It is invertible over the binary field for even $m$, by expanding along the first row and then the first column to reduce the determinant to size $m-2$. Consequently $L^\perp$ is nondegenerate, so $L\cap L^\perp=0$ as well. Theorem 3 applies with $r=0$.

There are $2^m$ elements of $V/L$. In fact changing the prescribed bits yields isomorphic colored graphs exactly when the change is in $L$, by the same bit-partition argument. For fixed $h$ the vertex count is $8hm$, so the number of distinct obstruction values is exponential in the vertex count. This establishes the parameter separation for the visible quotient. It asserts no lower bound on the complexity of comparing this family.
