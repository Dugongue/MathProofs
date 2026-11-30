# Polynomial homotopy testing into odd spheres

**Theorem.** Fix odd $n\ge3$ and a source-dimension bound $D$. For a finite simplicial pair $A\subseteq X$ of dimension at most $D$ and two simplicial maps $g,h:X\to S^n$ agreeing on $A$, it is possible to decide in deterministic polynomial time whether $g$ and $h$ are homotopic relative to $A$. Ordinary, pointed and relative nullhomotopy tests are included. The homotopy is into the fixed sphere, and the input consists of the explicit finite simplicial pair and maps. The proof uses the finite congruence construction, finite Mal'tsev constraint solving, and the pointwise affine structure on the integral characteristic cocycles. It makes no use of a polynomial-time bound for general homotopy testing.

## The path operation

Use the integral Postnikov truncation $P=P_D S^n$. If $D<n$, the result follows from connectivity, so assume $D\ge n$. The fundamental class gives a map $q:P\to B=K(\mathbb Z,n)$ that induces an isomorphism on $\pi_n$. By Serre finiteness its homotopy fiber $F$ is $n$-connected and has only finitely many nonzero finite homotopy groups. Use a Kan model from the finite congruence theorem,
$$
P=B\times_{B_m}E_m,\qquad B_j=K(\mathbb Z/j,n),\qquad
E_j=B_j\times_{B_m}E_m\quad (m\mid j).
$$
The fibers of the fibrations $E_j\to B_j$ are equivalent to $F$. In particular $E_j$ is $(n-1)$-connected. [Finite congruence theorem](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/EffectiveCongruenceTables.md) · [Serre finiteness](https://doi.org/10.2307/1969789)

Let $I=\Delta^1$ and let $W$ be three copies of $I$ joined at their two respective endpoints. Write $P^W$ for the simplicial mapping space, equivalently the space of triples $(p,q',r)$ of paths with the same endpoints. Its subspace $U(P)$ is the union of the two equality diagonals $(p,p,r)$ and $(p,q',q')$. These are each a mapping space from a circle, and their intersection is $P^I$. Use the analogous notation for $E_j$.

Over the endpoint map $P^W\to P^2$, there exists a simplicial map $M:P^W\to P^I$ such that
$$
M(p,p,r)=r,\qquad M(p,q',q')=p.
$$
The construction begins with the continuous path operation $p*(q')^{-1}*r$. On the two diagonals the usual backtracking contractions give endpoint-preserving homotopies to $r$ and $p$, respectively. On the common diagonal the two contractions run along the same path with two different piecewise linear reparametrizations of the interval, and the reparametrizations agree at the beginning and end of the homotopy and at the path endpoints. Convex interpolation gives a homotopy between these contractions relative to those data. The inclusion of the common diagonal in either equality diagonal is a cofibration in the simplicial models. Therefore the homotopy between contractions can be extended to one entire equality diagonal, fixing its initial and final maps. This extension can preserve the path endpoints by using the endpoint fibration. The two contractions now agree on the intersection. Apply the same homotopy extension property over the endpoint fibration to extend their glued homotopy from $U(P)$ to $P^W$. The resulting operation satisfies the exact formulas.

For clarity, the continuous construction can be run on the realization of the simplicial space $P^W$ using its evaluation map to $|P|$. Path endpoint evaluation is a fibration, so its relative homotopy extension property applies to the realized simplicial cofibrations. To recover a simplicial operation, compare $P^I$ with the singular complex of the continuous path space of $|P|$ pulled back along $P^2\to\operatorname{Sing}(|P|^2)$. These are weakly equivalent fibrant objects over $P^2$, by the realization–singular equivalence and the endpoint fibrations. The continuous operation gives a map to the latter with the strict specified restriction on $U(P)$. The comparison induces an equivalence on the relative mapping spaces from the cofibration $U(P)\to P^W$. Hence the original Kan model has a strict lift with those same boundary values and endpoints.

The operation projected to $B^I$ is homotopic relative to $U(P)$ and the endpoints to the pointwise affine operation. Indeed, its difference from $qp-qq'+qr$ has zero endpoints and gives a map to $\Omega B=K(\mathbb Z,n-1)$, zero on $U(P)$. The graph mapping spaces $P^W$, $P^{S^1}$ and $P^I$ are $(n-2)$-connected by evaluation at a vertex. The union $U(P)$ is $(n-2)$-connected by van Kampen and Mayer–Vietoris, followed by Hurewicz. Thus $H^{n-2}(U(P);\mathbb Z)=0$. On $\pi_{n-1}(P^W)$ the difference class is zero. Endpoint evaluation $P^W\to P^2$ is a fibration, and its fiber with both endpoints equal to the basepoint surjects onto that homotopy group since $\pi_{n-1}(P^2)=0$. On this fiber all paths are based loops. Concatenation, inversion and pointwise affine addition in the abelian cocycle model of $B$ induce the same alternating sum on $\pi_{n-1}$ of the loop space. The correction of $M$ on the diagonals was by an endpoint-preserving homotopy, so it leaves that comparison unchanged. Hurewicz now gives zero absolute cohomology class of the difference, and the pair sequence gives zero relative class. Lift the resulting relative homotopy along the Kan path corner for $P\to B$, fixing both the endpoints and $U(P)$. Thus we may require the extra strict identity
$$
qM(p,q',r)=qp-qq'+qr.
$$

## Descent and fixed-endpoint constraints

For each of the finite graphs $T=W,S^1,I$, the map $P^T\to E_j^T$ is a Kan fibration with fiber $(\ker(B\to B_j))^T$. This is a mapping space into a lattice Eilenberg–Mac Lane space, homotopy equivalent to a product of Eilenberg–Mac Lane spaces in degrees $n$ and $n-1$. Refinement acts by multiplying the lattice by the ratio of the moduli. In each bounded positive degree range this eventually kills finite-coefficient fiber cohomology, by the convolution-power argument for Eilenberg–Mac Lane spaces. The Serre spectral sequence, followed by Mayer–Vietoris for the two diagonals and the relative long exact sequence, gives
$$
\mathop{\rm colim}_{m\mid j} H^a(E_j^W,U(E_j);C)
  \cong H^a(P^W,U(P);C)
$$
for finite coefficients $C$. The mapping spaces $E_j^T$ are simply connected since they are $(n-2)$-connected, so the systems here can be constant. [Finite coefficient descent with proof](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/EffectiveCongruenceTables.md)

The endpoint corner
$$
E_m^I\longrightarrow E_m^2\times_{B_m^2}B_m^I
$$
is a Kan fibration. Its fibers are homotopy equivalent to $\Omega F$, as seen by trivializing the pulled-back fibration along a path in $B_m$. The base is simply connected by endpoint evaluation in $B_m$ and the connectivities of $\Omega B_m$ and $E_m$. The fibers are simply connected and have a finite Postnikov tower with finite homotopy groups. Project $M$ to a lift in this corner, with endpoint pair obtained by the common endpoint projections to $E_m$ and with path in $B_m$ prescribed by pointwise affine addition. These base data descend exactly from $E_j^W$ at every $j$. The two projections on $U(E_j)$ give compatible prescribed boundary lifts. Descend the map of lifts one relative fiberwise Postnikov stage at a time. An obstruction that is zero after pullback to $P^W$ dies at a later modulus by the relative comparison. A relative difference class between an obtained lift and the desired one after pullback descends at a further refinement, so it can be removed there. With finitely many stages this yields a strict lift over the corner and under $U(E_j)$ at some fixed modulus $j$. Combining it with pointwise affine addition into $B_j^I$ gives a simplicial map $E_j^W\to E_j^I$ that has the two Mal'tsev identities and preserves the endpoint pair. It is affine over $B_j^I$.

Now request an extension over the pair
$$
\big(X\times I,\ (X\times\partial I)\cup(A\times I)\big)
$$
whose endpoints are the two input maps and whose restriction over $A$ is the constant homotopy. The map $S^n\to P_D S^n$ is $(D+1)$-connected. Thus extension existence is equivalent in the original sphere and the Kan pullback, since the cylinder has dimension at most $D+1$. Homotopy extension restores pointwise boundary agreement. In the pullback, the integral cocycle and boundary equations are linear. Smith normal form either detects infeasibility or computes an affine lattice $z_0+V\mathbb Z^h$ with polynomial-size binary data. To express membership of the projected path labels in $z_0+V(\mathbb Z/j)^h$, use fresh coefficient variables modulo $j$ and a sequence of bounded-arity constraints for addition, multiplication by fixed scalars and constants. These relations are preserved by the affine Mal'tsev operation. Each path label sort fixes the precise endpoint pair. The descended operation preserves each such sort, and it preserves the face, degeneracy, pinned boundary and residue projection relations. The same encoding of typed relations as in the [companion extension proof](ExceptionalSpheresAllDimensions.md#the-polynomial-algorithm) gives a finite Mal'tsev constraint problem of polynomial size. A satisfying residue vector lifts to the original integer lattice by definition. [Bulatov–Dalmau](https://doi.org/10.1137/050628957) · [Integer normal forms](https://doi.org/10.1137/0208040)

The finite sorts and their relations depend only on $n$ and $D$. Given the initial congruence model, one may enumerate refinements and check all ternary tables in the needed degrees for the identities and relation preservation. Descent proves that this fixed-target precomputation terminates. The polynomial-time decision bound is on the varying input pair and its two maps.

Filakovský and Vokřínek established general decidability for finite simply connected targets. Their 2013 preprint claimed a polynomial bound in fixed dimension, while the theorem in their 2017 revision and the abstract of the published paper give decidability. The fixed-target bound above has its own proof. [2013 preprint](https://arxiv.org/abs/1312.2337) · [2017 revision, Theorem C.1](https://www.muni.cz/inet-doc/908172#page=214) · [Published article](https://doi.org/10.1007/s10208-019-09419-x)
