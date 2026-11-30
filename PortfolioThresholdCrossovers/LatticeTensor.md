# Exact unit-determinant graphs and arithmetic witnesses in rank two

These are hand proofs. A primitive line is a one-dimensional rational subspace of \(\mathbb Q^2\), represented by an integral vector with coprime coordinates, unique up to sign. Its adjacency to another primitive line is defined by absolute determinant one. We use the usual Farey graph on these lines. An **exact realization** of a finite labeled simple graph assigns distinct primitive lines with unit determinant exactly on the edges. Nonedges consequently have absolute determinant at least two. A signed realization specifies actual primitive vectors and the determinant \(1\) or \(-1\) on each oriented edge.

The starting point is the noncrossing argument for partial rank-two integer completion. The results below classify exact supports, their sign patterns and affine witness schemes, and their simultaneous lifts from residue classes. The partial rectangular completion problem from the earlier work observes only selected entries and remains a different problem. [Earlier integer rank-two completion](../ComplexityLensSharpCrossover/IntegerRank.md)

## 1. The finite induced class is exactly the chordal outerplanar graphs

**Theorem.** A finite labeled simple graph has an exact realization by primitive lines if and only if it is chordal outerplanar. The class is recognizable in deterministic polynomial time. A realization can be built in polynomial time with \(O(n\log(n+1))\)-bit coordinates for a graph with \(n\) vertices.

**Necessity.** Place the participating lines around the real projective circle in cyclic order and draw edges as polygon chords. Two unit edges cannot cross. Indeed, normalize one edge to the axes by an integral unimodular change of basis. Primitive representatives in the two open arcs then have coordinates \(a,b>0\) and \(c>0>d\) after suitable sign choices. Their absolute determinant is \(a|d|+bc\ge2\). The resulting embedding is outerplanar.

To prove chordality, consider a simple cycle with at least four vertices. Its edges are noncrossing. A noncrossing cycle on convex-position points has their cyclic boundary order. For if one edge separated other vertices of the cycle between its two open arcs, the rest of the cycle would have to pass between these arcs along an interlacing edge. Normalize one boundary edge \(uv\) to \(e_1,e_2\) and, by changing the sign of a coordinate if necessary, put the remaining cycle vertices in the positive quadrant. The complementary path from \(e_1\) to \(e_2\) is in increasing slope order. It must pass through slope one. If consecutive interior vectors \((a,b),(c,d)\) straddled that slope with \(a>b\) and \(d>c\), their determinant would be
\[
ad-bc=a(d-c)+c(a-b)\ge a+c\ge2.
\]
If the crossing used \(e_1\) as its first endpoint, the second coordinate of the next interior vector would be at least two. If it used \(e_2\) as the last endpoint, the first coordinate of the previous interior vector would be at least two. All contradict a unit edge. The slope-one line has primitive representative \(e_1+e_2\), adjacent to both endpoints. At least one of these adjacencies is a chord of a cycle of length at least four.

**Realization of blocks.** A block is a maximal two-connected subgraph, a bridge with its endpoints, or an isolated vertex. A two-connected outerplanar block has an outer Hamiltonian boundary cycle. In its cyclic drawing a bounded face with more than three sides would have a chordless boundary. Any chord among those face vertices lies inside their polygon. Consequently the two-connected blocks of a chordal outerplanar graph are precisely triangulated polygons. The converse follows as well. In a triangulated polygon, a cycle of length at least four is noncrossing, and its interior has a triangulation with no additional vertices, so it has a chord. Any cycle in the graph lies in one block.

On a triangulated polygon cut the cyclic order at a boundary edge and put its extreme vertices at \(e_1,e_2\). In the triangle incident to this edge, put its third vertex at their sum. Recursively do this in the two subpolygons. Adjacent vectors bounding a recursion have determinant one in increasing order, so their sum is primitive and gives a unit determinant on each new side. Each inserted slope lies strictly between the two bounding slopes. Any extra unit adjacency would be a further noncrossing diagonal of a triangulated polygon, which is impossible. This realizes exactly the block edges. Bridges and isolated vertices have direct realizations.

For a connected graph attach its blocks successively at their common articulation vertices, starting from a block of choice. Suppose the parent realization uses primitive vector \(u\) at the articulation. Choose an integral \(w\) with \(\det(u,w)=1\), for example a suitable signed neighbor in an earlier block. Use the block prototype with \(u\)'s abstract vector equal to \(e_1\), and write its other vectors as \((a_i,b_i)\) with \(b_i\ne0\). Send them to
\[
x_i(M)=(a_i+M b_i)u+b_i w .
\]
This is the same unimodular transformation for every prototype vector in the block, fixes its articulation vector, and preserves its exact support internally. For each earlier vertex \(v\) other than the articulation, the determinant \(\det(x_i(M),v)\) depends affinely on \(M\) with nonzero slope \(b_i\det(u,v)\). Thus at most three integers are forbidden for this pair by the values \(0,1,-1\). At most \(3n^2\) integers need be excluded at a step. Taking \(M\) among the first \(3n^2+1\) nonnegative integers preserves all cross-block nonedges and distinctness. For a new connected component, first build its realization independently. Choose \(u=(1,j)\) not parallel to any line in that realization or any previously placed line and \(w=(0,1)\), and apply the same shear in this basis. A choice is available among \(n+1\) different values of \(j\). The same determinant calculation separates the components.

Each mediant construction uses at most one sum per vertex and the maxima of absolute coordinates at most double per sum. Attachments then multiply the coordinate bound by at most \(2^{O(b_i)}(1+3n^2)\) for a block of size \(b_i\). The sum of those sizes is \(O(n)\) by the block tree identity \(\sum_i(b_i-1)=n-1\) in a connected nontrivial graph. The separation of components costs another polynomial factor per component in a basis of polynomially bounded coordinates. These estimates give the asserted bit bound and polynomial time.

For recognition, split the graph into blocks. On each larger block repeatedly delete a degree-two vertex with adjacent neighbors until a triangle or edge remains. Reconstruct in reverse, inserting each removed vertex on the recorded boundary edge between its neighbors, and reject if that edge is no longer on the boundary. A triangulated polygon has an ear, since the dual graph of its internal triangles is a tree, and every degree-two ear deletion leaves a triangulated polygon. Therefore any greedy sequence works on a true block. Acceptance itself gives the desired polygon triangulation. This is a polynomial recognition algorithm independent of any coordinates.


## 2. Partial determinant signs have an exact polynomial-time counting formula

**Theorem.** On an exact primitive-line support, one can decide which partial prescriptions of signed edge determinants extend, construct oriented vectors for an extension, and count all complete sign patterns extending them, in deterministic polynomial time. The count is for the edge signs on the labeled graph. It is independent of the number of distinct primitive-vector witnesses for a fixed pattern.

**Proof.** On a triangulated polygon the boundary edges are intrinsically those in exactly one triangle. An internal diagonal lies in two triangles, and every triangle is a face in the cyclic drawing because there are no vertices inside the convex hull of three boundary vertices. Thus the boundary gives the only possible circular order up to reversal and choice of starting vertex. Choose one linear order from it. For an ordered pair of adjacent vertices define \(t_{ij}=+1\) for increasing order and \(t_{ij}=-1\) for decreasing order.

In any exact realization, choose vector representatives that point inside a coherent angular half-turn compatible with its cyclic order. In this choice the determinant on an edge has the sign of the order. Changing individual representative signs multiplies the sign on edge \(ij\) by \(\delta_i\delta_j\), where each \(\delta_i=\pm1\). Rotating the starting cut exchanges the two intervals separated by the old and new cuts. It flips the sign precisely on pairs across the cut, which also has the form \(\delta_i\delta_j\). Reversing the order multiplies the sign on every edge by \(-1\), up to such choices. Conversely, the mediant realization gives the base signs \(t_{ij}\), and negating the determinant via a common unimodular reflection gives \(-t_{ij}\) while preserving the support. Hence the attainable patterns are exactly
\[
s_{ij}=\epsilon\,t_{ij}\delta_i\delta_j,\qquad
\epsilon,\delta_i\in\{1,-1\}.
\]
In a block with a triangle, the two choices of \(\epsilon\) give disjoint sets of edge patterns. If multiplying all edge signs by \(-1\) were a vertex sign change, taking the product around a triangle would give \(-1=+1\). On a bridge, either sign is already a vertex sign change, so use only \(\epsilon=1\).

For each permitted choice of \(\epsilon\), test the prescribed equations
\[
\delta_i\delta_j=s_{ij}/(\epsilon t_{ij})
\]
by propagation on the prescribed-edge subgraph \(H\), including all its isolated vertices. If consistent there are \(2^{c(H)}\) assignments to the \(\delta_i\), where \(c(H)\) is its number of connected components. Two assignments give the same full edge pattern exactly when they differ by a common sign on the whole block, since each block under consideration is connected. This gives \(2^{c(H)-1}\) full patterns for each feasible \(\epsilon\). Add these numbers within a block and multiply over the blocks. There is no restriction across blocks. In an attachment, one can negate every prototype vector together to agree on the articulation's chosen primitive representative, leaving all edge determinants intact. Use an oriented unimodular basis at the articulation and the shear from Section 1 to avoid cross-block unit edges and coincidences. This gives witnesses of the same bit size as before and proves the formula.

## 3. The signed edge scheme is a product of a matrix group and affine space

**Theorem.** Let \(G\) be a connected chordal outerplanar graph with an edge, let \(b\) be its number of blocks, and specify a sign \(s_{ij}\in\{1,-1\}\) on each oriented edge, with \(s_{ji}=-s_{ij}\). Over \(\mathbb Z\), the affine scheme on vectors \(v_i\) with only the edge equations
\[
\det(v_i,v_j)=s_{ij}
\]
is isomorphic to \(\operatorname{SL}_2\times\mathbb A^{b-1}\). The same coordinate formulas hold over every commutative test ring. Additional exact-support conditions over the integers remove precisely those points at which a nonedge determinant is \(0,1,-1\). When all signs satisfy Section 2, the constrained realizations form a nonempty set. For a two-connected graph they constitute a single free \(\operatorname{SL}_2(\mathbb Z)\) orbit.

**Proof.** Choose a root block and an oriented boundary edge \(u,v\) of sign \(s\). The ordered pair of vectors on this edge forms a basis over every test ring. The pair equals a unique \(\operatorname{SL}_2\) matrix applied to the pair \(e_1,s e_2\). For the third vertex \(w\) of any triangle whose oriented edge \(u,v\) is already known, its two edge determinants force
\[
v_w=-\frac{s_{vw}}s v_u+\frac{s_{uw}}s v_v .
\]
Division here is multiplication by the fixed sign \(s\). Recursing along the triangulation constructs every vertex with exactly its stipulated edge signs and no remaining equations. The construction is polynomial in the two starting vectors. Its applicability to each bridge is immediate.

For a child block attach at its sole earlier articulation vertex \(u\) and choose a boundary edge \(u,v\) of sign \(s\) in the child. Pick an earlier neighbor of \(u\) and negate its vector if necessary to obtain \(w\) with \(\det(v_u,w)=s\). Its sign adjustment depends only on the two prescribed edge signs. Then every possible child edge vector is exactly \(v_v=w+t v_u\) for one ring element \(t\). This follows by expansion in the basis \((v_u,w)\), and the inverse formula is \(t=\det(v_v,w)/s\). All remaining child vectors follow from its triangles. Iterating constructs mutually inverse polynomial maps over \(\mathbb Z\) with one scalar parameter per nonroot block. Thus the maps prove the asserted scheme isomorphism. The nonedge tests are exactly the three pointwise integer exclusions in the theorem statement. Since the determinant is invariant under the simultaneous action of \(\operatorname{SL}_2\), a successful one-block realization has one free orbit, with freeness because the root edge is a basis.


## 4. Local residue tests suffice for integral lifts at every modulus

**Theorem.** Let \(G\) be a chordal outerplanar graph with a feasible complete sign pattern \(s\), and let \(m\ge2\) be an integer in binary. For every vertex \(i\) prescribe a residue vector \(r_i\in(\mathbb Z/m)^2\). There is an exact integral realization with its vectors reducing to those residues if and only if both of the following conditions hold.

- Each \(r_i\) is unimodular, meaning its two coordinates generate the unit ideal in \(\mathbb Z/m\).
- On every oriented edge \(ij\), \(\det(r_i,r_j)=s_{ij}\) in \(\mathbb Z/m\).

The conditions are checkable and a lift is constructible in deterministic polynomial bit time, with no prime factorization of \(m\). Unimodularity is automatic at each nonisolated vertex once the edge tests pass. For an input with only partial edge signs, the same algorithm first chooses signs using Section 2. For \(m>2\), each edge residue forces the unique compatible sign if there is one. For \(m=2\), both signs give the same edge test.

**Proof.** A primitive integral vector has unimodular residue, and reduction preserves determinants. For the converse, first note that the map \(\operatorname{SL}_2(\mathbb Z)\to\operatorname{SL}_2(\mathbb Z/m)\) is surjective with a polynomial-bit lift. Here is a direct factorization-free construction. Let \(a,b\) be integer representatives of the first-column entries of a modular determinant-one matrix. Write \(m_1=\gcd(m,a^k)\) with \(k\ge\lceil\log_2 m\rceil\), evaluating the power modulo \(m\) when computing the gcd. Then \(m_1\) contains the full prime powers of \(m\) whose primes divide \(a\), so \(\gcd(m_1,m/m_1)=1\). Use extended gcd to choose \(t\equiv1\pmod{m_1}\) and \(t\equiv0\pmod{m/m_1}\). Then \(a+tb\) is a unit. At a prime dividing \(a\), the other first-column entry \(b\) is a unit modulo that prime. At any other prime of \(m\) the pivot equals \(a\) modulo the prime. Add \(t\) times row two to row one to get this unit pivot. Elementary row operations now reduce the matrix to \(\operatorname{diag}(u,u^{-1})\). The diagonal is itself a product of elementary determinant-one matrices and the integer quarter turn, as shown by
\[
\begin{pmatrix}1&u\\0&1\end{pmatrix}
\begin{pmatrix}1&0\\-u^{-1}&1\end{pmatrix}
\begin{pmatrix}1&u\\0&1\end{pmatrix}
\begin{pmatrix}0&-1\\1&0\end{pmatrix}
=\begin{pmatrix}u&0\\0&u^{-1}\end{pmatrix}.
\]
Lift the coefficients in these finitely many factors to integers and take the same product. The result is an integral determinant-one matrix with the required residues and polynomial-size entries.

For a connected component with an edge, start at the oriented boundary edge of its root block. Its two prescribed residues, after multiplying the second by the sign of the edge, form a determinant-one matrix modulo \(m\). Lift this matrix as above. In each triangle, the two unit edge pairings with the known endpoint pair force the third residue uniquely over \(\mathbb Z/m\) by the same formula as in Section 3. Thus the lifted root block agrees with all prescribed residues.

For a child block rooted at \(u,v\), the section of Section 3 has \(v_v=w+t v_u\). Because the modular pair \(r_u,\bar w\) is a basis and the edge determinant agrees, the prescribed \(r_v\) forces exactly one residue \(\bar t\pmod m\). Choose \(t=t_0+mM\) with \(M\) an integer. The triangle formulas again enforce all other residues. Inside the block every such choice is a signed exact realization. Indeed one exact realization exists by sign feasibility, and any started basis pair of the same signed determinant is carried to it by a simultaneous determinant-one basis change. For each pair between a new vertex and a strictly earlier one other than \(u\), the determinant depends on \(M\) with nonzero integral slope. Thus finitely many values producing \(0,1,-1\) can be avoided in the same arithmetic progression. Testing \(3n^2+1\) consecutive values suffices.

For an isolated vertex, extend its unimodular residue to a modular matrix of determinant one by Bézout, then lift its first column. For different components, build each separately and separate it by the shear of Section 1 with exponent \(mM\), which is the identity modulo \(m\). Every cross-component determinant again varies with nonzero slope after choosing the auxiliary primitive line. The bit length grows by \(O(\log m+\log(n+1))\) per attachment beyond the original mediant growth, yielding polynomial bit size. This completes all lifts while preserving the exact nonedge inequalities over the integers.

## Portfolio scope

The pinned portfolio's partial integer matrix completion theorem already uses noncrossing unit chords and triangulation to preserve the observed entries. The additional conclusions here require all pairwise unit versus nonunit statuses on distinct lines. They give the converse exact graph class, count sign patterns on it, identify the full edge-equation scheme, and solve arbitrary modular lifts of its exact integral points. External publication priority was outside the source review. [Earlier rank-two completion](../ComplexityLensSharpCrossover/IntegerRank.md) · [Earlier geometric universality note](../RankTwoGeometricUniversality/PROOF.md)
