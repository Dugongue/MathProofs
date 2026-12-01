# Graph reconstruction from cycle indices and bounded subgraph counts

Grochow and Urisman's Question 1.8 concerns representation-theoretic multiplicities of separating modules. Their Theorem 6.5 identifies equality of the full multiplicity data with equality of the natural automorphism cycle indices. A subgraph census is a separate invariant. The first theorem below recovers a family of graphs from multiplicities up to complementation, the second recovers the multiplicities of a Cartesian-prime factor from those of a fixed Cartesian power, and the third gives a sufficient condition for a bounded census to recover a graph. [Grochow and Urisman, *Geometric Complexity Theory and Graph Isomorphism*](https://arxiv.org/html/2606.26244v2)

For a finite permutation group \(A\), write \(c_i(a)\) for the number of \(i\)-cycles of \(a\). Its normalized cycle index is \(Z_A(x)=|A|^{-1}\sum_{a\in A}\prod_i x_i^{c_i(a)}\). For a graph \(G\), write \(Z_G\) for the index of its automorphism group on vertices. All graphs are finite and simple.

## Theorem G1. Multiplicity rigidity of vertex-transitive cographs

Let \(G\) be a nonempty vertex-transitive cograph and \(H\) any graph with \(Z_H=Z_G\). Then \(H\cong G\) or \(H\cong\overline G\). If \(G\) and \(H\) have the same number of edges, then \(H\cong G\).

A cograph is built from a singleton by taking complements and disjoint unions. Two distinct vertices are twins if their transposition is a graph automorphism. Add equality to this relation. It is an equivalence relation, since \((u\,v)(v\,w)(u\,v)=(u\,w)\) for distinct \(u,v,w\). The full symmetric group on each class acts by automorphisms. Thus each class induces a clique or an independent set, and adjacency between any two distinct classes is constant. The quotient graph has the classes as vertices and this constant as its adjacency relation. In a vertex-transitive graph the quotient is vertex-transitive, and the original graph is obtained from the quotient by replacing each vertex by a class of a common size \(t\) and common type. These properties agree with the usual twin reduction. [Cameron, *Graphs defined on groups*](https://arxiv.org/abs/2102.11177)

First, \(Z_G\) determines the number \(n\) of vertices, the automorphism group order, and its number of orbits on vertices. The monomial of the identity is \(x_1^n\) with coefficient \(1/|\operatorname{Aut}(G)|\), and the mean number of fixed vertices is the orbit count by Burnside's lemma. Consequently \(H\) has \(n\) vertices and is vertex-transitive. If \(n\ge2\), the coefficient of \(x_1^{n-2}x_2\) multiplied by the automorphism group order is the number of transpositions in the group. It is \((n/t)\binom{t}{2}=n(t-1)/2\). The index therefore determines the common class size \(t\) in both graphs.

Let \(Q\) be the twin quotient of a vertex-transitive graph. Every automorphism of \(Q\) lifts, since the size and type of each class is the same, and the kernel on classes is a product of full symmetric groups. Thus
\[
Z_G(x)=Z_Q(y_1,\ldots,y_{n/t}),\qquad
y_j=Z_{S_t}(x_j,x_{2j},\ldots,x_{tj}).
\]
Indeed, on the \(t\) vertices over the start of a \(j\)-cycle of a quotient permutation, its \(j\)-th power acts as the product of the \(j\) independent uniform permutations of \(t\) objects around that cycle. This return permutation is uniform in \(S_t\), independent across quotient cycles, and each of its \(i\)-cycles induces an \(ij\)-cycle on the original vertices. The substitution is injective over \(\mathbb Q\). For \(j=k\), the polynomial \(y_k\) contains \(x_{tk}/t\) and its other terms use variables of index below \(tk\). All \(y_j\) with \(j<k\) use only variables below \(tk\). Induction on \(k\) shows a nonzero polynomial in the \(y_j\) stays nonzero by considering its highest coefficient in \(x_{tk}\). Equality of the initial indices now gives equality of the quotient indices.

Every cograph with at least two vertices has twins. In the recursive definition, complementation preserves the twin relation, a nontrivial part of a disjoint union passes its twins to the union, and a union of singletons has twins directly. A twin quotient is an induced graph on representatives, and induced nonempty subgraphs of a cograph are cographs by the same recursive definition. Starting from \(G\), successive twin quotients therefore reach one vertex, recording sizes \(t_i\ge2\) at all nontrivial stages. Starting from \(H\) records the same sizes and ends at the same order because the indices agree at each stage.

The common type of the classes alternates as the quotient is iterated. To see this, if two quotient vertices are twins of the same type as the classes they represent, then the two classes lie in one twin class in the original graph. That contradicts the fact that they were different classes. Given the sequence of class sizes and the first type, one reconstructs the graph by starting from the singleton and applying the indicated clique or independent-set replacements in reverse order. The two choices of first type yield complementary graphs. When \(n>1\) and the first class size is \(t\), the degree is congruent to \(t-1\) modulo \(t\) for a clique class and to \(0\) for an independent class, since every adjacent quotient class contributes \(t\) neighbors. Equal edge counts in the two vertex-transitive graphs give equal degrees and fix the first type. The singleton case is immediate. \(\square\)

For example, the result covers every imprimitive vertex-transitive rank-three graph. In that case, a nontrivial system of blocks divides the ordered pairs of distinct vertices into the pairs inside a block and the pairs between blocks. Both sets are nonempty invariant sets, and rank three gives exactly two off-diagonal orbits. Adjacency is a union of these orbits, so the graph is a disjoint union of equal cliques or its complement. The theorem applies to vertex-transitive cographs with arbitrarily many nontrivial twin reductions as well.

## Theorem G2. Cycle-index recovery through a wreath product in product action

Fix \(m\ge1\) and a permutation group \(K\le S_m\). Let \(A\) and \(B\) act on nonempty finite sets \(X\) and \(Y\), respectively. If \(A\wr K\) on \(X^m\) and \(B\wr K\) on \(Y^m\) have the same cycle index, then \(A\) and \(B\) have the same cycle index on \(X\) and \(Y\).

The product action of \((a_1,\ldots,a_m;\sigma)\) sends \(x\in X^m\) to the tuple with coordinate \(a_i x_{\sigma^{-1}(i)}\) in slot \(i\). Pick this element uniformly by choosing \(\sigma\) and the \(a_i\) independently and uniformly. For each cycle \(C\) of \(\sigma\) of length \(\ell\), let \(h_C\) be the product of the \(a_i\) encountered during one circuit from a chosen coordinate. The \(h_C\) are uniform and independent in \(A\), conditionally on \(\sigma\). For \(d\ge1\), put \(g=\gcd(d,\ell)\). The contribution of the coordinates of \(C\) to the number of fixed tuples of the \(d\)-th power is
\[
\operatorname{Fix}_X(h_C^{d/g})^g.
\]
To prove this, change coordinate labels by elements of \(A\) to make all but one transition along the cycle carry the identity and the last transition carry \(h_C\). The permutation \(\sigma^d\) splits \(C\) into \(g\) cycles of length \(\ell/g\). On each of these cycles the return condition traverses the original cycle \(d/g\) times. A coordinate value fixed by \(h_C^{d/g}\) determines all other values along its \(\sigma^d\)-cycle, giving the stated contribution.

The fixed-tuple count gives a mixed-moment version of the ordered-tuple orbit count of Cameron, Gewurz and Merola, Proposition 4.1. [Cameron, Gewurz and Merola, *Product action*, §4](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/product.pdf)

For each finitely supported vector \(\alpha=(\alpha_d)_{d\ge1}\) of nonnegative integers, define the mixed moment
\[
M_A(\alpha)=\mathbf E_{a\in A}\prod_d\operatorname{Fix}_X(a^d)^{\alpha_d}.
\]
A factor with exponent zero is omitted. For \(\ell\ge1\), form \(T_\ell\alpha\) by adding \(g\alpha_d\) in coordinate \(d/g\) for each \(d\), where \(g=\gcd(d,\ell)\). If \(P=A\wr K\), the fixed-tuple formula and independence give
\[
M_P(\alpha)=\frac{1}{|K|}\sum_{\sigma\in K}
  \prod_{C\text{ cycle of }\sigma} M_A(T_{|C|}\alpha).
\]
A cycle index determines all mixed moments, since a permutation of cycle counts \(c_i\) has \(\sum_{i\mid d}i c_i\) fixed points in its \(d\)-th power. In the expression for \(M_P(\alpha)\), \(T_\ell\alpha\) is either \(\alpha\), or has strictly smaller weight \(w(\alpha)=\sum_d d^2\alpha_d\). For each changed coordinate the contribution to the weight decreases from \(d^2\alpha_d\) to \(d^2\alpha_d/g\), and no contribution increases.

Recover \(M_A(\alpha)\) inductively on \(w(\alpha)\), starting from \(M_A(0)=1\). For each step the known expression for \(|K|M_P(\alpha)\) is a polynomial in \(u=M_A(\alpha)\) with nonnegative coefficients. Its identity-permutation term is \(u^m\), so it is strictly increasing on \([0,\infty)\). Its nonnegative solution is unique. Thus equality of the product indices gives equality of every mixed moment of the bases.

Finally, the product action degree gives the common base degree \(n=|X|=|Y|\). The vectors of fixed-point counts at powers \(1,\ldots,n\) lie in the finite grid \(\{0,\ldots,n\}^n\). Products of univariate Lagrange interpolation polynomials give indicators of its grid points, so the mixed moments determine the distribution of these vectors. The recursion
\[
c_i=\frac{\operatorname{Fix}(a^i)-\sum_{j\mid i,\ j<i}j c_j}{i}
\]
then gives the distribution of cycle counts and hence the base index. \(\square\)

If \(G,H\) are nontrivial connected Cartesian-prime graphs and \(m\ge1\) is fixed, their \(m\)-th Cartesian powers have the same automorphism cycle index if and only if \(Z_G=Z_H\). The prime-factor automorphism theorem gives the wreath products with top group \(S_m\) in the action used above. For the converse, the displayed moment formula transfers equal base indices to equal moments of the product actions, which again determine the indices on the finite grid. Thus any multiplicity distinction between two such prime graphs persists under the same Cartesian power. [Imrich and Klavžar, *Distinguishing Cartesian powers of graphs*](https://doi.org/10.1002/jgt.20190)

## Theorem G3. Reconstruction from the census of small graphs using an ordered anchor

Farhadian uses anchors in vertex-deck reconstruction. The theorem here uses bounded-size pattern counts and permits multiple orbits of anchors. [Farhadian, *A Simple Explanation for the Reconstruction of Graphs*](https://arxiv.org/abs/1704.01454)

Fix a graph \(F\) whose \(t\ge1\) vertices are ordered, and let \(G\) have an induced embedding of \(F\). For each ordered induced embedding \(a\) of \(F\), assign each vertex outside \(a(F)\) the bit vector of its adjacencies to the \(t\) images of \(F\). Take the table \(T_G(a)\) of all bit-vector class sizes and all ordered adjacent-pair counts between those classes, including counts within each class. Let \(r\) be the number of distinct tables over the embeddings in \(G\). Suppose one embedding has constant adjacency between every pair of its classes and either all or no adjacencies between distinct vertices within each class.

If a graph \(H\) and \(G\) have the same induced subgraph counts for all graphs on at most \(t+4r\) vertices, then \(H\cong G\). The conclusion also holds given the ordinary subgraph counts of all such patterns, including patterns with isolated vertices.

Write \(n=|V(G)|=|V(H)|\), recovered from the singleton count. Encode a table by a single nonnegative integer \(z(a)\), using its entries in a fixed order as base-\((n^2+1)\) digits. Every table entry is at most \(n^2\), so the encoding is injective. The vector order and base are identical for both graphs.

For \(0\le k\le 2r\), the census determines \(\sum_a z(a)^k\). To see this, expand the power into a linear combination of products of \(k\) entries. Each product counts assignments to the ordered anchor and \(k\) chosen extension tuples. A class-size entry uses one additional vertex, and an ordered adjacent-pair entry uses two. All extension vertices are outside the anchor, and the two positions of each pair are distinct. Divide these assignments by their equality pattern on extension positions. For one equality pattern there are at most \(t+2k\) distinct positions. Conflicting adjacency prescriptions give zero assignments. Otherwise complete every unspecified adjacency in all possible ways. For each completion the number of injective assignments is the census count of that completed graph times its automorphism group order. Summing proves the claim, and \(k=0\) gives the number of anchor embeddings.

Let \(z_1,\ldots,z_r\) be the codes in \(G\), and set \(P(z)=\prod_{i=1}^r(z-z_i)\). Equality of the moments through \(2r\) gives
\[
\sum_{a:F\hookrightarrow H} P(z(a))^2
=\sum_{a:F\hookrightarrow G} P(z(a))^2=0,
\]
where the sums range over ordered induced embeddings. Hence every code in \(H\) belongs to \(\{z_1,\ldots,z_r\}\). For each \(i\), the polynomial \(\prod_{j\ne i}(z-z_j)/(z_i-z_j)\) reads out the frequency of \(z_i\) by summing over the anchors. Equality of the moments through \(r-1\) shows that every code occurs equally often in the two graphs.

In particular \(H\) has an anchor with the table of the specified embedding in \(G\). For two distinct classes of sizes \(b,c\), a count of either \(0\) or \(bc\) forces no edges or complete adjacency, respectively. For a single class of size \(b\), use \(0\) or \(b(b-1)\). Match the ordered anchors and choose any bijection inside each pair of corresponding classes. These extremal counts force the bijection to preserve all adjacencies off the anchor. The induced copy of \(F\) and the class bit vectors force it on every pair meeting the anchor. This is an isomorphism. Ordinary subgraph counts determine induced counts by inclusion-exclusion over the nonedges of each labeled test graph and division by its automorphism group order. \(\square\)

For a family with bound \(t+4\), start with a clique on \(t\ge3\) vertices. For every subset of that clique of size \(j\le t-2\), add a prescribed number \(b_j\) of vertices with that exact neighborhood, and keep all added vertices independent. The initial clique is the unique \(t\)-clique, since an added vertex has at most \(t-2\) neighbors in it. Its vertex permutations extend to automorphisms, so the ordered anchors form a single orbit and \(r=1\). Every attachment class is independent and all pairs of attachment classes have zero edge count. The theorem applies for arbitrary choices of the nonnegative integers \(b_j\).

The proofs are written mathematical arguments. Finite checks compared the 17 vertex-transitive cograph classes against all 208 graph isomorphism classes through order 6, matched 11,664 direct fixed-tuple counts for powers of elements of \(S_3\wr S_3\), and checked reconstruction of one ordered edge-square moment on 30 graphs.
