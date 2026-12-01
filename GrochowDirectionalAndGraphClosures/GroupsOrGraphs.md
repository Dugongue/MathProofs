# Raw recognition of classical quadrangle graphs and the six-dimensional affine elliptic graphs

There is a deterministic polynomial-time algorithm that recognizes, from arbitrary adjacency matrices, each point graph of a thick finite classical generalized quadrangle, each point graph of its dual, and their complements. This includes the projective elliptic family \(Q^-(5,q)\), its dual \(H(3,q^2)\), and \(H(4,q^2)\) and its dual, for every field order \(q\). The same conclusion holds for the six-dimensional affine elliptic graph \(VO^-_6(q)\) and its complement. In particular one can decide isomorphism when one input is any of these graphs and the other is arbitrary. There is also a direct polynomial-time algorithm constructing an actual isomorphism for the \(Q^-(5,q)\) and \(H(3,q^2)\) cases.

These are special families in Grochow–Urisman's Open Question 1.9. The six-dimensional affine result supplies the previously missing rank-two elliptic local recognition in the affine orthogonal series. The argument combines known incidence characterizations with the raw adjacency reconstruction for affine ovoid graphs. [Grochow–Urisman, §1.3](https://arxiv.org/html/2606.26244v2#S1.SS3) · [Earlier affine recognition scope](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/GrochowQuestionsAfterVertexCover/Graphs.md) · [Earlier affine ovoid reconstruction, §4](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/ThreeOrbitGraphIsomorphism/PROOF.md)

## Recover a quadrangle and its dual from adjacency

For each edge \(xy\) of a raw graph form
\[
L_{xy}=\{x,y\}\cup (N(x)\cap N(y)).
\]
In a generalized quadrangle this is exactly the line containing the two points. An external point has exactly one neighbor on that line, so it cannot be adjacent to both endpoints. Deduplicate these candidate lines and require that all are cliques with \(s+1\) points, every edge lies on exactly one line, each point lies on \(t+1\) lines, and every external point has exactly one neighbor on each line it misses. These are the order-\((s,t)\) generalized quadrangle axioms in collinearity form. They verify that the point graph of the recovered incidence structure is the input. In particular they rule out arbitrary graphs with the same strongly regular parameters but incorrect lines. The algorithms below use thick orders \(s,t\ge2\).

For a valid quadrangle, its dual point graph has one vertex per recovered line and edges when the two lines intersect. This construction is canonical. If its dual point graph is isomorphic to that of a fixed model, the isomorphism also carries the dual incidence lines to one another, by the same reconstruction. Dualizing back gives an isomorphism of the original quadrangles. Each pass uses at most a polynomial number of sets and pair checks.

## Transport on the elliptic quadrangle by its affine cell

Use the classical model on singular projective points of a nondegenerate six-dimensional quadratic space of Witt index two. Given a singular point \(p\), choose a singular point \(y\) opposite it, and choose vectors with polar pairing \(B(p,y)=1\). The orthogonal complement \(W\) of their hyperbolic plane has dimension four and is elliptic. Normalize all projective points outside \(p^\perp\) by the condition \(B(p,x)=1\). They are in bijection with \(W\) by
\[
x(w)=y+w-Q_W(w)p.
\]
Direct expansion of the bilinear form gives
\[
B(x(w),x(w'))=-Q_W(w-w').
\]
Thus the graph on this cell is the affine ovoid graph whose directions form the elliptic quadric in \(\mathrm{PG}(W)\). The formula also holds in characteristic two with the usual polar form.

In the model each point of \(p^\perp\) other than \(p\) has form \([ap+w]\) with singular \(w\in W\) nonzero. Its neighborhood in the affine cell is identified with
\[
\{w'\in W: a+B_W(w,w')=0\}.
\]
That set is a nonempty affine hyperplane. Equality of two such affine hyperplanes forces their defining nonzero linear forms to be proportional with the same proportionality for the constants. Nondegeneracy of \(B_W\) then forces the two projective points to be the same. The point \(p\) itself has empty neighborhood in the cell. Hence the neighborhood signatures into the cell distinguish **all** omitted points.

Build the standard elliptic model for the given order \(q\), which has polynomial cost in its vertex count. Fix one reference point \(p\). Try each possible image \(p'\) in the input, and apply the affine ovoid reconstruction of the earlier result to the two cells outside the closed neighborhoods of \(p,p'\). Use its actual list of candidate bijections prepared by enumerating its fixed-size affine frames and field maps. Under a true isomorphism taking \(p\) to \(p'\), a valid reference frame and its image occur in this list. All line, parallel-class and coordinate recovery operations are transported by an isomorphism, so the true restriction to the cell is among the candidates. The small \(q<5\) cases have fixed finite size and can be compared directly.

For each candidate, match the omitted vertices by their neighborhood signatures into the already matched cell. Reject if there is any duplicate or missing signature. Then verify the resulting bijection against the full adjacency matrices. This is polynomial time and is sound for arbitrary competitors by the final adjacency check. Completeness follows from the cell recovery and the distinct signatures. Therefore the algorithm recognizes the point graph of \(Q^-(5,q)\) and constructs the isomorphism. The classical duality \(Q^-(5,q)^*\cong H(3,q^2)\), together with the incidence reconstruction, gives the same result for the Hermitian surface family. [Brouns–Thas–Van Maldeghem on classical quadrangles and the duality](https://doi.org/10.1006/eujc.2001.0554)

## Recognize the other classical quadrangles and their duals

The symplectic quadrangle \(W(3,q)\) and parabolic quadrangle \(Q(4,q)\) are already recognizable by the earlier rank-two algorithms. Alternatively, recover the quadrangle of order \((q,q)\) and test double perps directly using the characterization by regular points in Payne–Thas, Theorem 5.2.1. A point is regular if for every point not collinear with it, the double perp of the pair has \(q+1\) points. All points are regular precisely for \(W(3,q)\). The incidence dual is \(Q(4,q)\), so the same test on the dual gives that family.

For the five-dimensional Hermitian ambient vector space, first recover a generalized quadrangle of order \((q^2,q^3)\). For every pair \(x,y\) of distinct noncollinear points compute the double perp \(\{x,y\}^{\perp\perp}\) from the incidence relation, and require it to have at least \(q+1\) points. These double perps are the hyperbolic lines. Payne–Thas, Theorem 5.5.1, characterizes \(H(4,q^2)\) among quadrangles of that order by exactly this condition. The test is polynomial and passes on the model. Again dual incidence gives recognition of the dual family. This completes the thick classical list, and taking the complement handles each complementary graph. [Earlier symplectic and parabolic recognition, §2](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/GraphAndGroupSymmetryFrontiers/SymmetryGraphs.md) · [Payne–Thas, Theorems 5.2.1 and 5.5.1](https://doi.org/10.4171/066)

## Recognize the affine elliptic graph in dimension six

Let \(q>2\). In \(VO^-_6(q)\), the neighborhood of any vertex is the \((q-1)\)-clique extension of \(Q^-(5,q)\). Its rays correspond to the nonzero scalar multiples of one singular direction. Indeed, if \(u,v\) are singular, then \(Q(u-v)=0\) exactly when they are orthogonal under the polar form. The projective quotient has no distinct true twins. Adjacent points in a thick quadrangle have common neighbors only on their line, and their degree \(q(q^2+1)\) exceeds the number \(q\) of other points on a line. Nonadjacent vertices cannot have equal closed neighborhoods.

On the raw candidate graph, check connectivity and diameter two and verify the expected strongly regular parameters. At each vertex take the induced neighborhood, group vertices by equality of closed neighborhoods within it, require classes of size \(q-1\), and verify all adjacencies within and between classes agree with the clique-extension convention. Apply the projective elliptic recognition algorithm to the quotient. Theorem 5.2 of Mitrović–Schillewaert–Van Maldeghem, in their diameter-two, constant-common-neighbor setup, applies to local polar spaces \(Q^-(2n-1,q)\) for \(n\ge3\). With \(n=3\) it identifies the candidate as \(VO^-_6(q)\). The binary instance is already covered by the separate direct quadratic-form recovery. This supplies the omitted case and, with the previous algorithms, brings the whole sequence \(VO^-_{2s}(q)\) with \(s\ge2\) under the one-input promise algorithm. The affine ovoid result already handles \(s=2\), and the earlier projective polar algorithm handles \(s\ge4\). [Mitrović–Schillewaert–Van Maldeghem, Theorems A and 5.2](https://cage.ugent.be/~hvm/artikels/280.pdf) · [Earlier binary and higher-rank algorithms](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/GrochowQuestionsAfterVertexCover/Graphs.md)

All tests can enumerate \(q\le n\) if the family is not specified in advance, using divisibility, primality and exact model cardinalities. Two inputs compare positively exactly when both are recognized as the same model, allowing the marked complement convention. The stated algorithms are written proofs. The remaining symmetry-characterized families of Question 1.9 are outside this result.
