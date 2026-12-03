# Graph multiplicities fail even modulo complementation

See also: [GrochowOpenQuestionAnswers/Graphs.md](../GrochowOpenQuestionAnswers/Graphs.md) gives an earlier negative answer to the same Question 1.8.

**Theorem.** Grochow–Urisman Open Question 1.8 has a negative answer in both formulations, even when a graph is compared only with graphs outside its isomorphism and complementation class. There are explicit pairs on 243 and 2048 vertices such that both graphs are characterized by their symmetries and the pair has no representation-theoretic multiplicity obstruction. This is an informal proof. [Grochow–Urisman, Theorem 1.5 and Open Question 1.8](https://arxiv.org/html/2606.26244v2#S1.SS3).

## An affine cycle-index identity

Let \(V\) be finite dimensional over \(\mathbf F_p\), and suppose \(H\leq GL(V)\). Write \(H^\vee\leq GL(V^*)\) for its contragredient group, acting by \(h^\vee(\lambda)=\lambda\circ h^{-1}\). The affine actions of \(V\rtimes H\) and \(V^*\rtimes H^\vee\) have the same permutation cycle index.

To see this, choose dual bases and partition affine elements into cosets according to their linear part. Since inversion permutes \(H\), the set of matrices of \(H^\vee\) is \(\{h^\mathsf{T}:h\in H\}\). Every matrix over a field is similar to its transpose, by rational canonical form. For each \(h\), take any linear isomorphism \(T_h:V\to V^*\) intertwining \(h\) and \(h^\mathsf{T}\). Conjugation by \(T_h\) sends the permutation \(x\mapsto h x+t\) to \(y\mapsto h^\mathsf{T}y+T_h t\). As \(t\) varies, this gives a cycle-type-preserving bijection of the two affine cosets. Sum over \(h\).

## Full automorphism groups of the two orbital graphs

Let \(\Gamma=\operatorname{Cay}(V,D)\) be an undirected strongly regular translation graph with full affine automorphism group \(V\rtimes H\). For a choice of primitive complex \(p\)-th root of unity \(\zeta\), the character indexed by \(\lambda\in V^*\) has adjacency eigenvalue
\[
\theta(\lambda)=\sum_{v\in D}\zeta^{\lambda(v)}.
\]
The two nontrivial eigensets give the two complementary Delsarte dual graphs on \(V^*\). The identity \(\theta(h^\vee\lambda)=\theta(\lambda)\) follows from \(hD=D\). Hence translation by \(V^*\) and the contragredient action \(H^\vee\) both act on each dual graph. If the full dual automorphism group has the same order as that of \(\Gamma\), this inclusion identifies the full dual group with \(V^*\rtimes H^\vee\).

The first example is the Berlekamp–van Lint–Seidel graph, the coset graph of the perfect ternary Golay code, with parameters \((243,22,1,2)\). Let \(V\) be its five-dimensional translation space over \(\mathbf F_3\). Its Delsarte dual has parameters \((243,110,37,60)\). Both full automorphism groups have order \(3^5\cdot |2\times M_{11}|\), and the original acts as the affine group with linear part \(2\times M_{11}\). The rank-three actions and group orders follow from the affine classification. [Brouwer–Van Maldeghem, Section 10.55](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf#page=327), [Guo–Vasil'ev–Wang, affine rank-three table](https://arxiv.org/html/2406.04559v1).

The second example uses the extended binary Golay code \(C\) and the translation space \(V\) given by the quotient of the even-weight subspace of \(\mathbf F_2^{24}\) by \(C\). Join cosets at distance two. This gives a graph with parameters \((2048,276,44,36)\), whose Delsarte dual has parameters \((2048,759,310,264)\). Both full groups have order \(2^{11}\cdot |M_{24}|\) and rank three, with \(M_{24}\) the linear part in the original graph. [Brouwer–Van Maldeghem, Sections 10.84–10.85](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf#page=352), [affine rank-three table](https://arxiv.org/html/2406.04559v1).

In each case, a graph with automorphism group containing the listed rank-three subgroup must be a union of its two off-diagonal orbitals. The only choices are the original graph, its complement, the empty graph, and the complete graph. Both graphs in each pair are therefore characterized by their symmetries. The respective degrees \(22,110\) and \(276,759\) differ, and neither degree is the complement of the other in its pair. The affine identity gives equal cycle indices of the full groups. Grochow–Urisman Theorem 1.5 then gives equal total multiplicities of every irreducible representation in the sense of Question 1.8. The argument makes no claim about equality in separately truncated degree filtrations. Thus the two graphs in either pair answer the pairwise formulation, and either graph fails individual characterization by its multiplicities.

## The whole directed path polytope projects onto the cycle-cover polytope

**Theorem.** Let \(P_M\) be the convex hull of arc-incidence vectors of all simple directed \(s\)–\(t\) paths on the complete digraph on \(M\) vertices. Then the \(n\)-th cycle-cover polytope is an affine image of \(P_{2n^2+2}\). This answers the directed cycle-cover alternative in Question 5.3 of Grochow's *Monotone Projection Lower Bounds from Extended Formulation Lower Bounds*. Its Section 2 defines the cycle-cover target using a complete digraph with self-loops, so the target is exactly the Birkhoff polytope. This construction concerns directed arc incidences and leaves the traveling-salesperson alternative open. [Section 2 and Question 5.3](https://theoryofcomputing.org/articles/v013a018/v013a018.pdf).

In addition to \(s,t\), use vertices \(r_{ij}\) and \(b_{ij}\) for every \(i,j\in[n]\). Let \(E_{ij}\) be the matrix unit and \(J\) the all-ones \(n\times n\) matrix. Start at \(J/n\). Assign arc \(r_{ij}\to b_{k\ell}\) the matrix
\[
\frac{1}{2n}(-E_{ij}-E_{k\ell}+E_{i\ell}+E_{kj}).
\]
Assign all other arcs zero. The affine map adds the matrices of the arcs used. Each arc matrix has zero row sums and zero column sums. At entry \((i,j)\), the only negative terms can come from the one outgoing arc at \(r_{ij}\) and the one incoming arc at \(b_{ij}\). A simple directed path uses each at most once. Thus the total loss is at most \(1/n\), and starting from \(J/n\) ensures every image is nonnegative. Convexity puts the whole image inside the Birkhoff polytope.

For surjectivity, fix a permutation \(\pi\) and let \(Z=\{(i,j):j\ne\pi(i)\}\). The map
\[
(i,j)\longmapsto T_\pi(i,j)=(\pi^{-1}(j),\pi(i))
\]
is an involution of \(Z\). List the cells of \(Z\) in any order. For each cell \((i,j)\) traverse \(r_{ij}\to b_{T_\pi(i,j)}\). Concatenate these arcs with the zero-weight arcs from \(s\), from each blue vertex to the next red vertex, and from the last blue vertex to \(t\). Red vertices are distinct and blue vertices are distinct because \(T_\pi\) is a bijection. If \(Z\) is empty use the direct arc. The resulting path is simple. It subtracts \(1/(2n)\) from each entry of \(Z\) twice, once as a red label and once as a blue label. All added entries are on the permutation \(\pi\), since each new pair is either \((i,\pi(i))\) or \((\pi^{-1}(j),j)\). The image is doubly stochastic and supported on \(\pi\), hence equals its permutation matrix. All permutation vertices occur, proving equality of polytopes. Since the domain contains every simple path, no restriction to a distinguished face is used.
