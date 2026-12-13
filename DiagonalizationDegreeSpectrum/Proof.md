# Prescribing the degree of undecidability of orthogonal bases

*Written research proof pending independent review. The arithmetic ingredients are proved in the supporting arguments below.*

## 1. The spectrum

Fix a computably enumerable set $C\subseteq\mathbb N$ and $b\in\{1,2,\ldots\}\cup\{\infty\}$. There exists a single computable principal ideal domain $R$ obtained by inverting two and a computable density-zero set of odd primes of $\mathbf Z[i]$ with the following properties.

1. For **each** $1\le r\le b$ the determinant-one diagonalization problems in ranks $2r+1$ and $2r+2$ both have exactly the Turing degree of $C$. In fact $C$ many-one reduces to each problem. These are problems on explicit symmetric matrices.
2. For finite $b$, every unimodular form in rank at least $2b+3$ admits an orthogonal basis, with no restriction on its unit determinant. In ranks one and two determinant-one forms always do.
3. For $b=\infty$ every unimodular form becomes diagonal after adjoining sufficiently many hyperbolic planes. Nevertheless there is no uniform bound on the number of planes needed for determinant-one **ternary** forms.
4. For the even ideal $J$ of the Witt ring, $J^2$ is the entire discriminant kernel on $J$. For every $1\le r\le b$, deciding whether a class there is a sum of at most $r$ products from $J$ has exactly the Turing degree of $C$. Hardness already holds on classes given by unimodular matrices of rank four. If $b$ is finite and $C$ omits some integer the maximum product length is $b+1$.

Taking $C$ to be the halting set and $b=\infty$ makes diagonalization computably enumerable complete separately in **every fixed rank from three onward**, even on forms which all become diagonalizable after adding a single hyperbolic plane in the hard instances. More precisely, there is a reduction for each rank with that promise. For the other extreme one may take a decidable $C$ and still obtain unbounded finite stabilization ranks.

## 2. An arithmetic criterion in both parities

For any of the localizations used here, let $A$ be a unimodular form of square determinant in rank $2r+1$ or $2r+2$, $r\ge1$. Then
$$
 A\text{ has an orthogonal basis }\quad\Longleftrightarrow\quad
 \operatorname{Hasse}(A)\text{ is a sum of at most }r\text{ unit symbols}.
$$
The Hasse invariant here is the sum of the pair symbols of diagonal coefficients over $k=\mathbf Q(i)$. The necessary condition follows by substituting the last squareclass as the sum of the others. The resulting exterior tensor has matrix with ones off the diagonal and zeros on it, now of size $2r$ or $2r+1$. Its rank is $2r$ in either case, since its kernel consists of constant vectors whose entry equals the sum of their entries. Symplectic reduction gives the stated bound.

The converse in odd rank follows as in Section 4 of *Graph coloring gives exact symbol lengths and stabilization ranks*. Split off hyperbolic planes to reach a ternary lattice. A square-determinant ternary space is a pure quaternion norm space. Construct the diagonal form from the unit symbols, apply Hasse–Minkowski, and use the ternary lattice isometry lemma after removing the planes. All hyperbolic splittings are integral by primitivity and unimodularity.

For even rank it suffices to split off a line of norm one over $R$. In rank at least six split off a hyperbolic plane by generic isotropy and take the line there. In rank four the generic space is a scalar multiple of a quaternion norm. Indeed divide a diagonalization by its first entry and use the square determinant to write the remaining three entries up to squares as $a,b,ab$. The scalar multiple is isometric to the norm itself, since reduced norms surject onto $k^\times$ over this totally imaginary field. Thus the affine variety of vectors of norm one is isomorphic to the norm-one group of a quaternion algebra. It has strong approximation off the complex place as in the supporting ternary proof. At every noninverted prime the integral unimodular lattice represents one by finite-field isotropy and smooth lifting. Strong approximation supplies a rational vector of norm one integral at every noninverted prime. Indeed the integral conditions give the usual restricted-product opens outside finitely many primes, and all inverted primes can be left unrestricted. This vector splits off orthogonally, and the remaining odd form is free with the same Hasse invariant and square determinant. This proves the criterion.

## 3. Graphs of all required sizes

Use the connected graph construction of *Undecidable in ranks three and four, automatic in every higher rank*, retaining the hub $h$ and adjacent dyadic vertex $\delta$. For every $1\le r\le b$ and $n\ge0$ take the once-subdivided complete graph on $N=4^r$ original vertices. Join vertex $1$ to the hub by a bridge. Write $T_{r,n}$ for the originals and their subdivision vertices. Its size $N(N+1)/2$ is even.

For each $j\ge0$ add a vertex $w_{r,n,j}$. If $n$ first appears at stage $j$ of a fixed enumeration of $C$, join it to $s_{12},s_{13}$, the subdivision vertices for those two edges. Otherwise make it pendant at the hub. Each edge test uses a bounded simulation. Realize the vertices by the prime construction of the supporting proof, including $2+i$ at the hub and $i$ accounting for $\delta$. Thus $R$ is computable without an oracle for $C$.

Sums of $r$ unit symbols correspond to finitely supported labels in a $2r$-dimensional binary symplectic space. The output bits are the boundary of the edge pairings.

**Claim.** The least number of products giving $T_{r,n}$ is $r$ if $n\in C$ and $r+1$ otherwise.

The bridge has bit zero by parity. Without the extra path the original vertices must have distinct nonzero labels, so at least $r+1$ products are needed. Even with the path the originals other than $1$ must have mutually distinct nonzero labels since the subdivision vertices between them are unaltered. These $4^r-1$ vertices require at least $r$ products.

If the path exists give vertices $1,2$ the same nonzero label and use the remaining distinct nonzero labels for the other original vertices in dimension $2r$. At each of $s_{12},s_{13}$ impose both original pairings one. Their labels are nonzero, so the path vertex can pair to one with both even if they coincide. For the other edges choose exactly one incident pairing to be one. This can meet the residual demands at the original vertices since the graph after deleting edges $12,13$ is connected and the remaining edge count has the parity of $N$. Changing endpoint choices produces every even correction. The prescribed pairs are realizable since the corresponding original labels are independent. Set all other labels to zero.

In dimension $2r+2$ arbitrary edge bits in this copy, including the bridge and any additional path, can be realized for any fixed nonzero hub label. Choose a nonzero label at $1$ satisfying its bridge bit and take all other originals distinct from it and each other. The two constraints on each subdivision vertex have a solution space of affine dimension $2r$, so choose nonzero labels making $s_{12},s_{13}$ distinct. The extra path vertex then has independent constraints. This proves the upper bound by taking a finite edge set with boundary $T_{r,n}$.

Indeed any finite even support is a boundary by connectedness. Use the last construction simultaneously on the finitely many copies needed, in dimension two more than twice their largest index $r$, or dimension two if none are needed. Pendant edges have one free constraint each. This gives finite length for every even support and a bound $b+1$ for finite $b$. As in the supporting proof the resulting classes are exactly the discriminant kernel on $J$, and product length there equals unit symbol length.

## 4. Lower bounds and a matching oracle algorithm

For $T_{r,n}$ construct a unimodular determinant-one ternary matrix $A$ by the pure quaternion procedure of the supporting proofs. This uses the primes on the known original and subdivision vertices, without deciding whether the path exists. Its Hasse invariant has precisely this support. Use the matrices
$$
 A\perp\mathbb H^{r-1},\qquad
 \langle1\rangle\perp A\perp\mathbb H^{r-1}.
$$
Normalize their determinants to one by scaling one basis vector by $i$ if necessary, using a standard hyperbolic Gram determinant of $-1$. Their Hasse invariants are unchanged. The criterion gives both lower bounds, and one more plane suffices even on negative instances. For the product problem take $\langle1\rangle\perp A$.

Conversely, for a given matrix compute the finite Hilbert support by diagonalization over $k$ and local symbols. All noninverted primes contribute zero for a unimodular lattice, by diagonalization in units locally. Increasing norms make identifying the graph coordinates in this finite support effective. For the product problem the Clifford support on the indicated kernel is obtained by the same computation since $-1$ is square.

Take all copies indicated by those coordinates, including any indicated by a vertex $w_{r,n,j}$. For each ask whether $n\in C$. If yes, find its first stage by search. This gives the entire finite copy including the possible path. Include the hub, the dyadic vertex and all pendant vertices in the requested support. Feasibility of a fixed length is now a finite search of labels on this finite induced graph. Extension by zero always works. For restriction every omitted copy has bridge bit zero by summing the zero demands in that copy. Every omitted pendant edge likewise has bit zero. Removing all those labels therefore preserves the hub constraint. This proves the oracle upper bounds. The problems are computably enumerable by searching for changes of basis or for products.

Finally every square-determinant form of sufficiently large rank diagonalizes by the criterion and the length bound for its support. In odd rank arbitrary unit determinant is treated by scalar multiplication by that determinant. In even rank at least six split off a line of norm one first. This proves the uniform assertion for finite $b$. For infinite $b$ the same argument applies after stabilization since a hyperbolic plane does not change the Hasse invariant, and after any fixed unit scaling a hyperbolic plane remains hyperbolic. The ternary inputs for $T_{r,n}$ need at least $r-1$ planes. This proves unboundedness independently of $C$.


---

# Undecidable in ranks three and four, automatic in every higher rank

*Written proof pending independent verification and priority review.*

## 1. A finite rank window for diagonalization

**Theorem.** There is a computable principal ideal domain $R$ obtained from the Gaussian integers by inverting two and a computable set of odd primes of density zero with these properties.

* For unimodular symmetric matrices of determinant one, existence of an orthogonal basis is automatic in ranks one and two, computably enumerable complete in **each** of ranks three and four, and automatic in every rank at least five.
* In ranks at least five the determinant can be any unit. An orthogonal basis can be found effectively in these ranks.
* In particular, every ternary input becomes diagonalizable after adding one hyperbolic plane. On determinant-one inputs, deciding if that single stabilization can be omitted is computably enumerable complete.
* For the even ideal $J$ of the classical Witt ring, $J^2$ is exactly the kernel of the signed discriminant on $J$. Every element of $J^2$ is a sum of at most two products of elements of $J$, but recognizing one product is computably enumerable complete even on the promised inputs $\langle1\rangle\perp A$ with $A$ ternary of determinant one.

Here an orthogonal basis is over $R$ and unimodular means that the Gram determinant is a unit. Membership and unit testing in $R$ are decidable. All the input forms diagonalize over the fraction field and at every local ring of $R$.

The construction uses an odd prime of norm five to account for the dyadic coordinate. A bridge at each graph component permits arbitrary even supports globally while leaving a fixed obstruction to a single product inside the component.

## 2. A computable connected graph

Start with a vertex $h$ and a pendant vertex $\delta$ at $h$. For each machine index $n$, put in a copy of the once-subdivided complete graph $K_4$ with original vertices $1,2,3,4$. Denote its six subdivision vertices by $s_{ij}$, $i<j$. Join vertex $1$ to $h$ by one edge. Write $T_n$ for these ten vertices.

Add vertices $w_{n,j}$ for $j\ge0$. If machine $n$ on its own input first halts at step $j$, join this vertex to $s_{12}$ and $s_{13}$. Otherwise make it a pendant vertex at $h$. Each edge decision is a finite simulation, so this graph is computable. Call the possible extra two-edge path in a copy its additional path.

For a finitely supported labeling $z$ of vertices in the standard symplectic space $\mathbf F_2^{2r}$ let the output at each vertex be the sum of its pairings with the neighboring labels. The output has finite support and even weight, since this is the boundary of the set of edges with pairing one.

**Claim 1.** The indicator of $T_n$ occurs for $r=1$ exactly in the halting case.

The bridge from the copy to $h$ has pairing zero, since summing the output in the copy including its possible additional path gives zero. Without that path every original vertex must have nonzero label, and every subdivision vertex requires its two neighbors to have distinct labels. This would color $K_4$ with three colors.

When the additional path is present give vertices $1,2$ the same nonzero plane vector and vertices $3,4$ the two remaining nonzero vectors. Prescribe both original incidences at each of $s_{12},s_{13}$ to have pairing one. This is possible since at $s_{12}$ the two identical conditions have a solution and at $s_{13}$ the two conditions are independent. Both labels are nonzero. The additional path vertex can therefore have pairing one with both, whether or not they are equal. This gives the required output one at the two subdivision vertices and zero at the extra vertex.

On each of the remaining four original edges exactly one of its two incidences must have pairing one. The residual demands on the original vertices have even sum since the first four incidences sum to zero modulo two. The remaining original graph $K_4-\{12,13\}$ is connected. Arbitrarily choosing one endpoint per remaining edge yields even total parity, and changing the chosen endpoint toggles the two ends of the edge. These moves generate all even corrections by connectedness. Thus the choices can meet all residual demands. The corresponding subdivision labels exist since each pair of endpoint vectors is independent. Take zero labels everywhere else.

**Claim 2.** Every finite even support occurs for $r=2$.

First realize it as boundary of a finite edge set by adding paths between paired vertices. Work on the finite induced graph consisting of $h,\delta$, the finitely many required copies in full with any additional path, and the finitely many other pendant vertices used by those paths. Give all remaining vertices zero labels. We can prescribe all individual edge bits on this finite graph.

Choose a nonzero label on $h$. Assign vertex $1$ of each copy a nonzero vector with the required pairing against $h$ and choose three further distinct nonzero vectors different from that one for $2,3,4$. The four labels need only be pairwise distinct. Each subdivision vertex now has two independent linear conditions in dimension four, hence four possible labels, at least three nonzero. Choose nonzero labels making $s_{12},s_{13}$ distinct. The possible extra vertex again has two independent constraints. Each pendant vertex has just one condition against $h$. This realizes all the bits and proves Claim 2.

## 3. Realizing all inverted places, including the dyadic one

Work over $k=\mathbf Q(i)$, let $\delta$ correspond to the unique dyadic place and take $\pi_h=2+i$. For the remaining vertices choose prime generators $\pi_v$ by the construction of the supporting proofs. Each is a local square at $\delta$ and has prescribed quadratic residue bits at all earlier odd primes including $h$. Choose the nonresidue bit precisely on edges. Reciprocity gives the reverse bits, including on edges to $h$ since the later generator is a dyadic square. The ray class theorem supplies primes for each finite prescription. Take their norms strictly increasing and exceeding $2^j$ at the $j$th step. Invert two and these odd primes including $\pi_h$. This gives the asserted computability and density since there are only $O(\log X)$ chosen primes of norm at most $X$.

For clarity the unit assigned as generator for the vertex $\delta$ in the symbol computation is **$i$**, not a uniformizer. It is nonsquare modulo $2+i$ because its residue is $3$ in $\mathbf F_5$. Its quaternion symbol with $2+i$ is therefore supported at $h,\delta$ by reciprocity. Its symbol with any other chosen prime is zero because that prime is a square at $\delta$ and there is at most one other possible place of ramification. The same latter argument applies to $1+i$. Its pairing with $\pi_h$ is either zero or the same as that of $i$, and its pairing with $i$ vanishes by reciprocity. Self-pairings vanish since $-1$ is a square.

By unique factorization the given odd generators together with $i,1+i$ generate the units modulo squares. Thus in any symbol we can replace the extra generator $1+i$ by either the trivial class or $i$ according to its pairing with $\pi_h$. Unit symbols have exactly the outputs of the graph for $r=1$, and sums of $r$ symbols have exactly the outputs for dimension $2r$. In detail, collect the exponent bits of the two entries of each symbol at every vertex, including the bit of $i$ at $\delta$. Bilinearity gives the stated symplectic pairing on each edge, contributing to both endpoints. Conversely any finitely supported labeling gives units by these exponent bits.

## 4. The Witt ideal and the input forms

By the supporting proofs, $W(R)$ embeds in $W(k)$, and products of even forms correspond under the Clifford invariant to symbols of their unit discriminants. The Clifford invariant on the discriminant kernel in the field is injective. An even class over $R$ with trivial signed discriminant has Clifford support only at inverted places. At any other place it has a local diagonalization in units, with all unit pairings trivial. Conversely Claims 1–2 and the symbol calculation give every finite even support on the inverted places as a sum of at most two unit symbols. Each entry can be realized by a binary Pfister form over $R$. This proves the assertion on $J^2$ and the two-product bound.

For $T_n$ take a quaternion algebra over $k$ ramified exactly on these ten odd primes and construct the unimodular determinant-one ternary form $A_n$ of its pure norm space by the lattice argument of the supporting proofs. Both the support and the matrix can be found given $n$ without deciding whether the additional path exists. The class $t_n=\langle1\rangle\perp A_n$ has Clifford support $T_n$. Therefore it is a single product in $J$ exactly in the halting case. The one-product problem is computably enumerable by enumeration of unimodular forms and comparison of classes over the field.

## 5. Exact ranks

For rank three, Section 4 of *Graph coloring gives exact symbol lengths and stabilization ranks* below gives the equivalence between one unit symbol and diagonalizability for $A_n$. For rank four use $\langle1\rangle\perp A_n$. A positive instance in rank three gives a diagonalization immediately. Conversely for any four diagonal units with square product the Hasse invariant is a single unit symbol. In additive squareclass notation, writing the entries as $a,b,c,a+b+c$, the invariant is
$$
 (a,b)+(a,c)+(b,c)=(a+b,a+c).
$$
Thus a diagonalization in rank four also implies halting. Enumerating changes of basis gives the matching upper bounds. Rank one is immediate, and the binary determinant-one case is hyperbolic over $R$ as shown in the supporting ternary proof.

Now let the rank be odd and at least five. Multiply the form by a unit to make its determinant a square, for example by the determinant itself. This does not change existence of an orthogonal basis. Split off hyperbolic planes until a ternary unimodular lattice $A$ remains. At each step generic isotropy follows from Hasse–Minkowski and the local dimension bound four, and a primitive isotropic vector splits off a plane over $R$ as in the supporting proof. The complement is free. The determinant of $A$ is still a square since $-1$ is square.

Over $k$ this ternary form is a pure quaternion norm form. Indeed in diagonal coordinates $a,b,c$ its last entry is $ab$ up to squares, giving the pure norm for $(-a,-b)$. Its Hasse invariant is the Clifford invariant of $\langle1\rangle\perp A$. It is thus a sum of at most two unit symbols by Section 4 above. The diagonal construction and integral isometry argument of the supporting length proof give an orthogonal basis for $A\perp\mathbb H$. There is at least one such plane available. Every further plane is already diagonalizable.

In even rank at least six, split off one hyperbolic plane by the same argument and diagonalize that plane as $\langle1,-1\rangle$. Retain one line and apply the odd-rank result to the remaining form. All promised diagonalizations can be found by enumeration. This completes the proof.


---

# Finite verification

Here is a check of the induced finite graphs consisting of a single copy and its possible additional path, without the bridge. The numbers of even vectors attained by one product are 511 of 512 and 1024 of 1024, respectively. Two products attain all in each case.

~~~python
from itertools import combinations,product
edges=list(combinations(range(4),2))
def pair(u,v):
    return ((u&1)*(v>>1))^((u>>1)*(v&1))
def targets(on):
    found=set()
    for x in product(range(4), repeat=4):
        for new in (range(4) if on else [0]):
            choices={0}
            for k,(i,j) in enumerate(edges):
                add=set()
                for z in range(4):
                    a,b=pair(x[i],z),pair(x[j],z)
                    c=pair(z,new) if k<2 else 0
                    add.add((a<<i)^(b<<j)^((a^b^c)<<(4+k))^(c<<10))
                choices={q^r for q in choices for r in add}
            found.update(choices)
    return found
for on in (False,True):
    s=targets(on)
    assert ((2**10-1) in s)==on
    print('extra path',on,'reachable in one product',len(s))
    assert len({x^y for x in s for y in s})==2**(9+int(on))
    print('two products cover every even vector')

~~~


---

# Graph coloring gives exact symbol lengths and stabilization ranks over Gaussian integers with primes inverted

*Written argument pending independent verification and a broader priority check.*

## 1. Result

Let $R$ be a localization of $\mathbf Z[i]$ with $2$ invertible, and write $J$ for the even-dimensional ideal of its classical Witt ring. For $t\in J^2$ put
$$
 \ell_R(t)=\min\{r:t=x_1y_1+\cdots+x_ry_r,\ x_j,y_j\in J\}.
$$
We call a quaternion symbol over $\mathbf Q(i)$ a unit symbol if both entries are units of $R$. Write $\mathbb H$ for a hyperbolic plane.

**Theorem.** There exists a single computable such principal ideal domain $R$, inverting a decidable set of odd primes of density zero, with the following property. Given any connected finite simple graph $G$ with at least two vertices, one can effectively construct a symmetric ternary matrix $A_G$ of determinant one over $R$. For $t_G$ represented by $\langle1\rangle\perp A_G$ we have
$$
 \ell_R(t_G)=\min\{r\ge1:\chi(G)\le 4^r-1\}
 =1+\min\{m\ge0:A_G\perp\mathbb H^m\text{ admits an orthogonal basis over }R\}.
$$
The first number also equals the minimum number of unit symbols whose sum in the Brauer group is the Clifford invariant of $t_G$. It is unbounded even though the input in $J^2$ always has a representative of rank four. In the fraction field it has symbol length one.

For any single input graph the same statements already hold over a localization at **finitely many** inverted primes that can be computed from the graph. Thus arbitrarily large finite stabilization requirements occur even among rings of $S$-integers. At all noninverted local rings no stabilization is needed.

For example, for $G=K_4$ exactly one hyperbolic plane is needed. For $G=K_{16}$ exactly two are needed. The reduction of length at most one to a question about one product encodes three-colorability. The construction is effective in ordinary prime and matrix coordinates. We make no polynomial bound here on the sizes of those arithmetic coordinates.

## 2. The parity problem on a subdivided graph

For a graph $H$ and vertex labels $a_v,b_v\in\mathbf F_2$ write
$$
 B_H(a,b)=\sum_{\{v,w\}\in E(H)}(a_v b_w+a_w b_v)(e_v+e_w).
$$
In a sum of $r$ such expressions, collect the two bits per summand at each vertex as one label $z_v\in\mathbf F_2^{2r}$. Then each edge contributes
$$
 [z_v,z_w]\,(e_v+e_w)
$$
for the standard nondegenerate alternating form, pairing the two bits in each summand. Conversely every such labeling gives a sum of $r$ products.

If $|V(G)|+|E(G)|$ is odd, attach a triangle at one existing vertex, adding two vertices and three edges. Otherwise leave $G$ unchanged. Call the resulting graph $G'$. Since $4^r-1\ge3$ for $r\ge1$, this preserves colorability with the relevant number of colors. Subdivide each edge once, obtaining the connected bipartite graph $H$ of even order. Let $T$ be the all-ones vector of its vertices.

**Lemma.** $T$ is a sum of $r$ products $B_H$ exactly when $G$ is $(4^r-1)$-colorable.

Every label must be nonzero since every target bit is one. At the subdivision vertex of an edge $uv$, the two pairings must sum to one. Therefore $z_u\ne z_v$. The original vertices are properly colored by nonzero vectors.

Conversely give those vertices the nonzero vectors of a proper coloring of $G'$. Choose edge bits on $H$ with odd sum at each vertex. This is possible because in any connected graph the binary incidence map has image the even-weight subspace. For example pair up the vertices and add paths between paired vertices modulo two. At each subdivision vertex the two neighbors have distinct nonzero vectors. They are independent over $\mathbf F_2$, so by nondegeneracy a label exists having precisely the two required pairings with them. These choices do not interfere since subdivision vertices are independent. This proves the lemma.

For $r=1$ there is a related formulation in terms of induced subgraphs with prescribed degree parity, as studied for example by [Ai, Guo, Gutin, Hao and Yeo](https://arxiv.org/abs/2509.01428). Two nonzero plane vectors pair to one exactly when distinct. Thus the question is whether $H$ has a partition into at most three parts in which the degree of $v$ in its part is congruent to $\deg_H(v)+1$ modulo two. The lemma proves NP-completeness of this partition problem even on connected bipartite graphs of even order, using the classical NP-completeness of three-colorability. Connected inputs suffice since one can link components by bridges and permute colors independently. More generally for each fixed $r\ge1$ deciding the displayed sum-of-products problem on these graphs is NP-complete. For any fixed $c\ge3$ reduce three-colorability to $c$-colorability by adjoining a clique of size $c-3$ adjacent to every old vertex. The labels give polynomial certificates.

## 3. Unit symbols

Use the prime construction of Section 1 of *Undecidable diagonalization of unimodular ternary forms over a computable principal ideal domain*, reproduced below. For a fixed ring take a computable disjoint union of the graphs $H$ just obtained, one component for each finite connected input graph in a fixed effective enumeration. For a finite localization use only the relevant component. No additional leaves are needed. Choose the distinct odd Gaussian prime generators $\pi_v$ to be squares at the dyadic completion and to have quadratic nonresidue bits at each other precisely as prescribed by adjacency. The ray class argument and reciprocity apply verbatim, with increasing prime norms ensuring decidability and density zero in the infinite case.

Let $S$ be the set of odd primes of the chosen component, and choose a quaternion algebra ramified exactly there, which exists since $|S|$ is even. Apply Section 2 of the supporting proof to this algebra to get $A_G$. That section works for any finite even ramification set contained among the inverted primes, using the same local unimodular lattices, patching and search. In particular $t_G$ has the indicated quaternion as Clifford invariant.

For units $a,b$ the coordinate vector of the local invariants of $(a,b)$ is $B_H$ on each component, by formula (1) of the supporting proof applied to the valuation parities. Every finite assignment of those parities occurs. The dyadic place contributes nothing. Other components cannot assist on the chosen component. This realizes the minimum number of unit symbols as precisely the number in the lemma.

In the Witt ring of the fraction field the even ideal has cube zero, and the Clifford invariant on its square identifies classes with quaternion supports, with addition by symmetric difference. Products of even classes correspond to the symbols of their discriminants. The Witt ring of $R$ injects into this ring and every discriminant of an even class over $R$ comes from a unit, as explained in the supporting proof. Conversely every unit is such a discriminant by a binary Pfister form. This proves $t_G\in J^2$ and gives its exact product length. In the field the algebra is a single nonsplit quaternion.

## 4. Diagonal length and stabilization

Write $k=\mathbf Q(i)$ and use additive notation for squareclasses. For a diagonal form of rank $2r+1$ and square determinant, the last entry in squareclasses is the sum of the first $2r$ entries $u_i$. Its Hasse invariant is therefore
$$
 \sum_{1\le i<j\le 2r}(u_i,u_j).
$$
Indeed the additional terms pair the total sum with itself, which is zero since $-1$ is square. In this field the Hasse invariant is additive on square-determinant forms, is unchanged by adjoining a hyperbolic plane, and for the pure quaternion norm form $\langle-a,-b,ab\rangle$ equals $(a,b)$ by the same formula.

As the $u_i$ range over unit classes the displayed sums are exactly sums of $r$ unit symbols. To verify both directions, take the formal exterior tensor $\sum_{i<j}e_i\wedge e_j$ on $2r$ generators over $\mathbf F_2$. Its alternating matrix has zero diagonal and ones everywhere else. This matrix is invertible, since a kernel vector would have every entry equal to the sum of its entries and the dimension is even. By the symplectic basis theorem an invertible change of generators carries the tensor to $\sum_{i=1}^r e_{2i-1}\wedge e_{2i}$. Substitution of unit classes respects every such change of variables, and the quaternion pairing is alternating. The final diagonal coefficient can be taken as the inverse product of the other entries.

Consequently diagonalization of $A_G\perp\mathbb H^{r-1}$ implies $\ell_R(t_G)\le r$. Conversely, when this inequality holds, construct a unit diagonal lattice of rank $2r+1$ as above, with determinant one and the same Hasse invariant. Over $k$ the forms are isometric by local classification and Hasse–Minkowski. To obtain an integral isometry, split off $r-1$ hyperbolic planes from the diagonal lattice. At each step the generic space contains a hyperbolic plane. Scale an isotropic vector to a primitive vector over the principal ideal domain. Unimodularity supplies a vector pairing to one with it, and subtracting half its norm times the isotropic vector gives a hyperbolic pair. This unimodular plane splits orthogonally and its complement is free. Witt cancellation over the field identifies the final ternary space with the original pure quaternion space. By the ternary lattice isometry lemma in Section 3 of the supporting proof its lattice is isometric over $R$ to the lattice of $A_G$. This proves the converse, including $r=1$.

Taking complete graphs with increasing order proves unboundedness. Each lattice is locally diagonalizable at every noninverted prime because two is a unit and an invertible symmetric form over such a local ring splits off a unit norm vector repeatedly.


---

# Finite checks

This Python code enumerates the possible pairings at subdivision vertices. By symplectic symmetry one nonzero label can be fixed. It checks 13,661 connected labeled graphs with even sum of order and size through six vertices and the first two complete graphs beyond three colors after parity correction.

~~~python
from itertools import product, combinations

def has_solution(n, edges, r):
    def form(x,y):
        return ((((x>>r)&y)^((y>>r)&x)) & ((1<<r)-1)).bit_count()%2
    m=1<<(2*r)
    local={(i,j):{(form(i,z),form(j,z)) for z in range(m)
                   if form(i,z)!=form(j,z)} for i in range(1,m) for j in range(1,m)}
    for choices in product(range(1,m),repeat=n-1):
        labels=(1,)+choices
        possible={0}
        for i,j in edges:
            possible={p^(a<<i)^(b<<j) for p in possible
                      for a,b in local[labels[i],labels[j]]}
            if not possible: break
        if (1<<n)-1 in possible: return True
    return False

def tests():
    count=0
    for n in range(2,7):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            if (n+mask.bit_count())%2: continue
            edges=[e for j,e in enumerate(pairs) if mask>>j&1]
            reached={0}
            for _ in range(n):
                for i,j in edges:
                    if i in reached or j in reached: reached.update((i,j))
            if len(reached)<n: continue
            colored=any(all(x[i]!=x[j] for i,j in edges)
                        for x in product(range(3),repeat=n))
            assert has_solution(n,edges,1)==colored
            count+=1
    print(count,'connected labeled inputs checked')
    for n in (4,5):
        edges=list(combinations(range(n),2))
        if (n+len(edges))%2:
            edges.extend([(0,n),(n,n+1),(n+1,0)])
            n+=2
        assert not has_solution(n,edges,1)
        assert has_solution(n,edges,2)
    print('Both complete-graph cases pass')

if __name__=='__main__': tests()


~~~


---

# Undecidable diagonalization of unimodular ternary forms over a computable principal ideal domain

Research note. Informal proof pending independent verification and broader priority checks. The argument combines a graph of Gaussian quadratic residues with strong approximation for quaternion norm forms.

## The result

There exists a fixed computable localization $R$ of $\mathbb Z[i]$, inverting $2$ and a computable set of odd prime ideals of density zero, with the following properties.

1. Given an invertible symmetric $3\times3$ matrix $A$ over $R$ of determinant $1$, deciding whether some $P\in\mathrm{GL}_3(R)$ makes $P^tAP$ diagonal is computably enumerable complete.
2. Over the classical Witt ring $W(R)$ the fixed system $X^2=Y^2=0,\ XY=t$ is computably enumerable complete when the one input $t$ is presented by a unimodular symmetric matrix of size four. Equivalently a single multiplication equation over the nonunital fundamental ideal with this input is computably enumerable complete.
3. The first-order theory of $W(R)$ has the degree of true arithmetic. In the opposite direction, systems of equations with only integer coefficients over $W(R)$ have the same solvability as over $\mathbb F_2$.

The ring $R$ is a principal ideal domain with decidable unit group. Every input matrix in the reduction is diagonalizable over the fraction field and over all the local rings of $R$. The undecidability concerns a global basis.

## 1. The prime graph

Use the construction of *An arithmetic Witt subring of a decidable Witt ring*, briefly recalled here. Start with a computable graph $G$. In one component take the computable random graph in which $a<b$ are adjacent when bit $a$ of $b$ is one. In a disjoint part take vertices $s_n,t_n,w_{n,j}$ for $n,j\ge0$. Put in the two edges from $w_{n,j}$ to $s_n,t_n$ precisely if machine $n$ on its own index halts for the first time at step $j$. This is a decidable edge relation. The two vertices $s_n,t_n$ are connected exactly in the halting case. Add two private leaves to each original vertex to form $H$. This preserves connectivity between original vertices.

In $k=\mathbb Q(i)$ assign a distinct odd prime ideal to each vertex of $H$, with generator $\pi_v$ a square at the unique dyadic place. Arrange that $\pi_v$ is a nonsquare at the prime of $w$ exactly when $v,w$ are adjacent, for $v\ne w$. Inductively require the prescribed residues at earlier primes and a sufficiently deep congruence to $1$ at the dyadic prime. The ray class theorem gives infinitely many prime generators and reciprocity gives the reverse residue tests. Choose strictly increasing norms exceeding $2^j$ at step $j$ by effective search. Thus the chosen set $D$ is decidable and has density zero. Put $R=\mathbb Z[i][1/2,\pi_v^{-1}:v\in H]$. Membership and unit testing use Gaussian factorization.

For $a,b\in R^\times$ let $a_v,b_v$ be the parities of their valuations at chosen primes. The support of the nonsplit local quaternion algebras of $(a,b)$ is represented by the vector

$$
\sum_{\{v,w\}\in E(H)}(a_v b_w+a_w b_v)(e_v+e_w)
\tag{1}
$$

over $\mathbb F_2$, with $e_v$ a coordinate unit vector. Indeed the prime generators have these pairings, self-symbols vanish since $-1$ is square, and the Gaussian units and the dyadic generator contribute zero by reciprocity and the dyadic square conditions.

**Connectivity lemma.** For distinct vertices $s,t$, some quaternion $(a,b)$ with $a,b\in R^\times$ has support $\{s,t\}$ if and only if $s,t$ are connected in $H$.

Every sum in (1) has even parity on each connected component. Conversely take a shortest path from $s$ to $t$. It has no chord. Take $a$ to be the product of the generators at alternating vertices of the path and $b$ the product at the other vertices. Formula (1) is precisely the boundary of this path. In the particular halting component the path, when it exists, has length two.

## 2. Constructing the input without knowing connectivity

For each $n$ let $B$ be the quaternion algebra over $k$ ramified exactly at $s_n,t_n$. It exists by Brauer–Hasse–Noether, and it can be found by enumerating symbol presentations over $k$ and computing the finite Hilbert support. It need not have a symbol presentation by units of $R$.

Let $q$ be the reduced norm on the three-dimensional trace-zero subspace of $B$. In the presentation $(a,b)$ it has diagonal coefficients $-a,-b,ab$, so its determinant is a square and its even Clifford algebra is $B$. For the determinant convention we use the Gram matrix $A$ with $q(x)=x^tAx$.

There exists a free unimodular $R$-lattice for $q$. At almost all primes the coordinate lattice is unimodular. At any remaining noninverted prime the quaternion is split. The trace-zero matrices in $\mathrm M_2(\mathcal O_v)$ with determinant form give a unimodular lattice, since $2$ is a unit. These local lattices patch to a global $R$-lattice. In detail, bound the finitely many modifications above and below by scalar multiples of the coordinate lattice. The quotient of these two global bounds is a finite torsion module, and prescribed intermediate submodules at the finitely many primes determine a submodule by the primary decomposition. Its preimage is the required lattice. It is free over the principal ideal domain $R$.

Its Gram determinant is a unit of $R$ square in $k$. A square root in $k$ is also a unit of $R$ by valuations. Rescale one basis vector to obtain determinant exactly one. The resulting matrix $A_n$ can be found without computing a halting time. Enumerate $k$-bases of the trace-zero space until the Gram matrix lies in $R$ and has determinant one. The lattice argument proves termination.

## 3. Integral isometry in the genus used here

**Lemma.** Any two free unimodular $R$-lattices in this same ternary space are isometric by a rational rotation carrying one lattice onto the other.

Write the lattices as $L,M$. At every noninverted place $v$, unimodular lattices of the same dimension and determinant squareclass over the odd local integer ring are isometric. This follows from the finite-field classification and smooth lifting of orthogonal isometries. A reflection in a vector of unit norm corrects determinant when necessary. Thus choose a local rotation $g_v$ carrying $L_v$ to $M_v$, taking the identity wherever the lattices agree. The spinor norms of rotations stabilizing $L_v$ contain all unit squareclasses. Indeed the reduction of the ternary lattice contains a hyperbolic plane, so unit values lift by smoothness and the product of two unit reflections gives the desired class.

The spinor norm on the rational rotation group is onto $k^\times/k^{\times2}$. Conjugation by $B^\times$ on its pure quaternions induces the reduced norm modulo squares as spinor norm. The reduced norm is surjective by Hasse–Schilling–Maass since $k$ has no real places. For background on spinor norms and integral representation see [Colliot-Thélène and Xu, §§5–7](https://arxiv.org/abs/0712.1957).

Choose $c\in k^\times$ matching the valuation parities of the spinor norms of all $g_v$ at noninverted places. This is possible by principality, since only finitely many are odd. Take a rational rotation $g$ of spinor norm $c$. By right multiplication of each $g_v$ by a stabilizer rotation, arrange that $g^{-1}g_v$ has trivial spinor norm locally. Thus the open set of spin elements $h_v$ for which $gh_vL_v=M_v$ is nonempty at every noninverted place. Here we use the spin action on the ternary space. Almost everywhere ambient integral spin elements suffice, since the rational action spreads out and the standard lattices agree there.

The spin group is $\mathrm{SL}_1(B)$, a simply connected absolutely almost simple group noncompact at the complex place. Strong approximation off that place gives a rational spin element in these opens, leaving the inverted primes unrestricted. Equivalently apply [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320) to the four-variable reduced norm equal to one. Thus $ghL=M$ since the localizations agree at all maximal ideals of $R$. This proves the lemma.

## 4. Reduction to diagonalization

If $A_n$ is diagonalizable over $R$, write its diagonal form as $\langle u,v,w\rangle$. The entries are units since the determinant is a unit. Its even Clifford algebra is $(-uv,-uw)$, a symbol of two units with support $\{s_n,t_n\}$. The connectivity lemma implies that machine $n$ halts.

Conversely if the machine halts, take units $a,b$ from the path in §1. The algebra $(a,b)$ and $B$ have identical ramification and are therefore isomorphic. The pure quaternion basis in this new presentation gives a free unimodular diagonal lattice of form $\langle-a,-b,ab\rangle$ in the same space. The lemma in §3 carries the lattice of $A_n$ onto this one. Pulling back its diagonal basis proves diagonalizability over $R$.

This is a computable many-one reduction of the diagonal halting set. Enumerating changes of basis over $R$ gives the matching upper bound.

## 5. Reduction to one product in the Witt ring

Take the input $t_n$ represented by $\langle1\rangle\perp A_n$, a unimodular matrix of size four and determinant one. Over $k$ it is the full quaternion norm form. Its Clifford invariant is the class of $B$.

Write $J$ for the fundamental ideal of $W(R)$. By intersection with a generic Lagrangian, as in *An arithmetic Witt subring of a decidable Witt ring*, $W(R)$ injects into $W(k)$. Since $-1$ is square, every even-dimensional class over $k$ squares to zero. Indeed the square of a sum of diagonal lines is the sum of their squares in characteristic two, and each line squares to $1$. An odd-dimensional class squares to $1$. Thus $X^2=0$ defines $J$.

If $X,Y\in J$, their signed discriminants are represented by units of $R$, using unimodular matrices and freeness of the modules. The product in $W(k)$ has Clifford invariant the quaternion of these discriminants. Therefore $XY=t_n$ forces connectivity. If the path exists, take $X=\langle1,-a\rangle$ and $Y=\langle1,-b\rangle$ for the units supplied by §1. Their product is the norm form of $(a,b)$ and hence equals $t_n$ by injectivity. Enumerating unimodular forms and comparing generically gives the matching computable-enumerability bound.

The matrix encoding of the variable coefficient matters. The parameter is always specified by a unimodular matrix over $R$. Supplying a diagonal presentation by units would already solve the hard instance. Integer-coefficient equations alone have exactly the solutions in the sense of existence given by the prime subfield $\mathbb F_2$, since the dimension parity map retracts the ring onto that field.

## 6. First-order degree

The graph interpretation in *An arithmetic Witt subring of a decidable Witt ring* recovers $G$ and its finite subsets in the pure ring. Vertices of degree at least three in $G$ are exactly the random-graph component. Indeed its vertices have infinite degree and every other vertex has degree at most two. Restrict the interpretation to this definable component and use the finite-cardinality construction there to obtain standard arithmetic. The reverse reduction follows from the computable presentation of $W(R)$. This proves all three assertions.

The three equations with input $t_n$ can even be replaced by one equation
$$
 (X+X^2)(Y+Y^2)=t_n.
$$
Indeed $X^2$ equals the scalar dimension parity of $X$, so the map $X\mapsto X+X^2$ has image exactly $J$ and is the identity there.

For the diagonalization question on determinant-one forms the dimension three is minimal. A binary determinant-one form is split over $k$ since $-1$ is square. Scale a nonzero isotropic vector to a primitive vector over the principal ideal domain. Unimodularity supplies a vector pairing to one with it. Subtracting half the norm of the latter times the first vector produces a hyperbolic pair. It spans the lattice since its Gram determinant is a unit. The sum and difference of the pair give an orthogonal basis since two is invertible.


---

# An arithmetic Witt subring of a decidable Witt ring

Research note. Informal proof, pending independent audit and priority review. All Witt rings below are classical rings of nonsingular quadratic forms modulo metabolic forms.

## The result

Let $k=\mathbb Q(i)$ and $\mathcal O=\mathbb Z[i]$. For a set $D$ of odd prime ideals let $R_D$ be the localization of $\mathcal O$ inverting $2$ and all primes of $D$.

**Theorem.** For every computable countably infinite simple graph $G$ there is a computable set $D$ of prime ideals of density zero such that $W(R_D)$ interprets the graph $G$ together with its finite subsets and membership. The interpretation uses fixed first-order formulas in the pure ring language, independent of $G$. The construction is uniform in a decision algorithm for adjacency on $\mathbb N$.

In particular one can choose $D$ so that the first-order theory of $W(R_D)$ has the degree of true arithmetic. Yet $W(R_D)$ embeds into $W(\mathbb Q(i))$, whose first-order theory is decidable by *The first-order theory of the Witt ring of a number field*. Other computable sets of prime ideals of density zero yield elementary subrings isomorphic to the ambient Witt ring by *When localizing a number ring preserves its Witt theory*.

The central point is that the primes in $D$ can be recognized through the multiplication of forms without adding a predicate to the ring.

## 1. Prescribing a graph of quadratic residues

From $G$ form a graph $H$ by adding two private leaves at each original vertex. Each leaf has just the edge to its own original vertex. Call the original vertices centers. Enumerate all vertices of $H$ effectively.

We choose a distinct odd principal prime ideal for each vertex $v$, with generator $\pi_v$ a square in the unique dyadic completion of $k$. At every pair of distinct chosen primes impose that $\pi_v$ is a nonsquare at the prime of $w$ exactly when $v,w$ are adjacent in $H$.

At a finite stage prescribe nonsquare or square unit residues at each earlier prime, according to adjacency, and prescribe residue $1$ modulo a sufficiently high dyadic power to force a local square. The Chinese remainder theorem supplies a simultaneous unit residue class for that modulus. The ray class theorem gives infinitely many principal primes with a generator in the required class. Indeed a prime in the ray class of the principal ideal of a representative has such a generator. Hilbert reciprocity makes the reverse residue bits agree, since the two primes involved are the only possible places of nontrivial pairing. There is no real place and the two generators are dyadic squares. Compare the classical rational-prime graph construction in [Cameron, *The Random Graph Revisited*](https://www.math.uni-bielefeld.de/~rehmann/ECM/cdrom/3ecm/pdfs/pant3/camer.pdf).

Search for generators in order of increasing norm subject to each new norm being strictly larger than the previous one and greater than $2^n$ at step $n$. This is effective over the Gaussian integers. The resulting set $D$ is decidable by running the construction up to the queried norm, and has density zero since there are only $O(\log X)$ chosen prime ideals of norm at most $X$.

## 2. The multiplication table of even forms

Write $A=W(R_D)$ and view it in $W(k)$. To see injectivity, if a nonsingular form is Witt trivial generically, intersect a generic Lagrangian with the original module. This saturated half-rank submodule is a direct summand over the principal ideal domain $R_D$ and equals its orthogonal complement, proving triviality over $R_D$.

Let $J$ be the even-dimensional classes in $A$. The ambient ring has characteristic two, because $-1$ is square, and its fundamental ideal $I$ satisfies $I^3=0$. Indeed every three-fold Pfister form is isotropic by Hasse–Minkowski and the local dimension bound, hence hyperbolic. It follows that $J$ is defined in $A$ by $x^3=0$, since odd-dimensional classes remain odd on cubing.

The signed discriminants of classes in $J$ are exactly the subgroup of $k^\times/k^{\times2}$ generated by the classes of the $\pi_v$, the Gaussian units and a generator of the dyadic prime. Indeed a nonsingular form is unimodular at every prime outside the inverted set. Unique factorization gives this list of generators of the possible discriminants. Conversely all listed elements are units in $R_D$, and so is each product. The binary form $\langle1,-a\rangle$ realizes the class of such an $a$.

Write $c_v(x)\in\mathbb F_2$ for the exponent of $\pi_v$ in the signed discriminant of $x\in J$. All these vectors have finite support, and every finite-support vector occurs. We do not assume the individual functions $c_v$ are definable.

In the ambient $I^2$, the Clifford invariant identifies elements with finite even sets of places via quaternion supports. The product of two even forms has quaternion class the Hilbert symbol of their signed discriminants. These identities follow by expanding even classes into binary Pfister forms and using $I^3=0$, local classification and Brauer–Hasse–Noether. The dyadic generator and Gaussian units pair trivially with each other, by reciprocity since only one dyadic place exists. They also pair trivially with every $\pi_v$, since $\pi_v$ is a square at the dyadic place and only its own prime remains. Every self-pairing is trivial because $-1$ is square.

Thus for $x,y\in J$ the support vector of $xy$ in the ambient $I^2$ is exactly

$$
\sum_{\{v,w\}\in E(H)}
\big(c_v(x)c_w(y)+c_w(x)c_v(y)\big)(e_v+e_w),
\tag{1}
$$

where $e_v$ denotes the single-coordinate bit at the prime of $v$. Only finitely many terms contribute even if degrees in $G$ are infinite. In particular different support vectors give different ring elements. This argument needs no diagonalization of arbitrary unimodular forms over $R_D$, and makes no surjectivity claim about its degree-two invariants.

## 3. Recognizing the centers

For $x\in J$ consider $m_x:J\to A$ given by multiplication by $x$. The condition that $m_x$ have rank one over $\mathbb F_2$ says its image has exactly two elements. This is a fixed first-order condition in $A$.

**Lemma.** The elements with rank-one multiplication are precisely those whose vector $c(x)$ is supported on a nonempty subset of the two leaves at one center.

If a center $v$ occurs in $c(x)$, multiply by the vectors of its two separate leaves. The two products have supports $e_v+e_{\ell_1}$ and $e_v+e_{\ell_2}$, which are independent. Hence rank one is impossible. If $c(x)$ is supported on leaves only, (1) expresses $m_x(y)$ as the sum over centers $v$ with some selected leaf of

$$
c_v(y)\sum_{\ell\text{ selected at }v}(e_v+e_\ell).
$$

The inner sums are nonzero and independent because each has its own leaf coordinates. The coefficients $c_v(y)$ are freely assignable on this finite set. This proves the lemma.

Two rank-one elements have the same kernel on $J$ precisely when their leaves have the same center. Thus the quotient of rank-one elements by equality of kernels interprets the center set. If $z$ represents a center $v$, the test $zx\ne0$ is exactly $c_v(x)=1$. Consequently all finite subsets of centers, with membership, are represented by elements $x\in J$, modulo equality of these membership tests.

## 4. Recovering adjacency

For distinct interpreted centers $v,w$ ask if there are $x,y\in J$ representing the singleton sets $\{v\}$ and $\{w\}$ with $xy=0$. This holds exactly when $v,w$ are nonadjacent.

For nonadjacent centers use the two pure center vectors with no leaves. Conversely if $v,w$ are adjacent, their center contribution to (1) is $e_v+e_w$. The only remaining contributions can come from edges to private leaves. Each such edge has its own unique leaf coordinate, so cancellation of all leaf coordinates forces every leaf-edge contribution to vanish. The center contribution then remains nonzero. This proves the interpretation.

## 5. True arithmetic

Take a computable graph with the extension property, for example the graph on natural numbers in which $i<j$ are adjacent exactly when bit $i$ of $j$ is one. Every pattern of adjacency to finitely many vertices occurs at infinitely many new vertices, by choosing sufficiently large integers with the prescribed bits.

With all finite subsets available, interpret natural numbers by their cardinalities. Two finite sets have the same cardinality precisely when a third finite set disjoint from both induces a perfect matching to each by adjacency. This means that each auxiliary vertex has exactly one neighbor in each original set and each original vertex has exactly one auxiliary neighbor. For existence choose a bijection fixing the intersection and then use the extension property. Addition is disjoint union after passing to equicardinal copies. For multiplication take disjoint copies of both sets and a third set with exactly one vertex per ordered pair, each new vertex adjacent to exactly its two assigned endpoints among the two copies. This is first-order expressible and the extension property realizes the construction. Thus the ring interprets standard arithmetic.

Conversely $R_D$ is computable by unique factorization and the decision test for $D$. Since it is a principal ideal domain, its Witt classes can be enumerated by nonsingular symmetric matrices of unit determinant in the sense that the determinant is a unit. Equality can be decided over $k$ by injectivity and ordinary quadratic form algorithms. Hence the ring has a computable presentation and its complete theory reduces to true arithmetic. This proves the degree assertion.


---

# Exhaustive finite check of the connectivity lemma

The following JavaScript checks every pair of distinct vertices in every labeled simple graph on two through five vertices.

~~~javascript
// Compare the image of one product with component connectivity on small graphs.
// This checks the finite combinatorial lemma. It does not test the number theory.
let checks = 0
let graphs = 0
for (let n = 2; n <= 5; ++n) {
    const potential = []
    for (let v = 0; v < n; ++v) for (let w = 0; w < v; ++w) potential.push([v,w])
    for (let mask = 0; mask < (1 << potential.length); ++mask) {
        ++graphs
        const edges = potential.filter((edge,i) => (mask >> i) & 1)
        const image = new Set()
        for (let a = 0; a < (1 << n); ++a) for (let b = 0; b < (1 << n); ++b) {
            let support = 0
            for (const [v,w] of edges) {
                const bit = ((a >> v) & (b >> w)) ^ ((a >> w) & (b >> v))
                if (bit & 1) support ^= (1 << v) | (1 << w)
            }
            image.add(support)
        }
        for (let s = 0; s < n; ++s) {
            const reached = new Set([s])
            for (let i = 1; i < n; ++i) {
                for (const [v,w] of edges) {
                    if (reached.has(v)) reached.add(w)
                    if (reached.has(w)) reached.add(v)
                }
            }
            for (let t = 0; t < s; ++t) {
                ++checks
                if (reached.has(t) !== image.has((1 << s) | (1 << t))) {
                    throw new Error(JSON.stringify({n, mask, s, t}))
                }
            }
        }
    }
}
console.log('All tests passed for', graphs, 'graphs and', checks, 'pairs')

~~~
