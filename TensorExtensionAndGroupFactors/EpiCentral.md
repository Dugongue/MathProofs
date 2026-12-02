# Counting epimorphisms to binary central quotients

Let \(P=\operatorname{SL}_2(\mathbb F_5)\), \(S=P/Z(P)\cong A_5\), and
\(H=P^\ell/D\), with \(D\le Z(P^\ell)=\mathbb F_2^\ell\). The source \(G\)
is arbitrary and is given by a Cayley table. The target may be given by
its table, under this promise.

**Theorem 1.** In deterministic polynomial table time, compute a single
binary code \(C_G\) of length \(k\le\log_{60}|G|\) and the integer
\(a=\dim_{\mathbb F_2}\operatorname{Hom}(G,C_2)\). Then, for
\[
 M=\#\{(i_1,\ldots,i_\ell):\ i_j\in[k]\text{ distinct},
        \ (c_{i_1},\ldots,c_{i_\ell})\in D\text{ for every }c\in C_G\},
\]
the exact number of epimorphisms is
\[
 \#\operatorname{Epi}(G,H)=120^\ell\,2^{a(\ell-\dim D)} M.
\]
A successful ordered coordinate selection gives an epimorphism in polynomial
table time. Thus \(2^{O(k)}\)-time binary permutation containment suffices
for polynomial table-time counting on this entire target family, with
arbitrary source. The reverse implication holds already for equal numbers
of simple factors. This reduces one specified family in Open Question 3(5)
and its counting version in Open Question 2. [Open questions](https://arxiv.org/html/2609.07429v1#S7) · [Earlier correspondence for sources of the same central-quotient form](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/FourAlgebraicIsomorphismTransfers/Epimorphisms.md)

**Theorem 2.** There is a deterministic single-exponential exact counting
algorithm for binary permutation containment with the following sufficient
condition. Split the generator columns of the source code and the
parity-check columns of the target code into a fixed number of components
whose spans are direct sums on each side. Consider all assignments of
subsets of each component to the opposite components. Reject assignments
where a rectangle of matched subsets has rank sum greater than its
cardinality. If each surviving rectangle has length \(m\) and its induced
subinstance has product-boundary parameter \(L_*=O(n)\), where \(n\) is
the original length, the running time is \(2^{O(n)}\). This includes
examples with both global branchwidths growing linearly and a linear
dimension gap. A count and witness are returned for every instance under
this condition, with no promise on how many solutions there are.
[The prior fixed-tree product-boundary parameter and algorithm](https://github.com/Dugongue/MathProofs/blob/b02bc488/BinarySubcodeAlgorithms/Structure.md)

## A canonical quotient and its obstruction code

Enumerate the distinct kernels of surjections \(G\to S\). This is a table
polynomial operation. Construct a chief series \(1=G_0<\cdots<G_m=G\)
by finding a smallest nonidentity normal closure in successive quotients.
For any surjection, the first nontrivial image of a \(G_i\) is all of \(S\).
Its image has trivial preceding term, so minimal normality makes
\(G_i/G_{i-1}\to S\) an isomorphism. The kernel of conjugation by \(G\)
on this chief factor is exactly the original kernel: conjugation becomes
conjugation on \(S\), whose center is trivial. Thus it suffices to compute
the action kernels on the chief factors that are isomorphic to \(S\).
Deduplicate the kernels and identify their quotients with \(S\). All
group comparisons here have one side of constant order.

Write the resulting quotient maps as \(\beta_1,\ldots,\beta_k\).
Together they give a surjection \(\beta:G\to S^k\). To see this,
induct on \(k\). A subgroup surjecting to both \(S^{k-1}\) and \(S\)
either contains the last full factor, or is the graph of a surjection
from \(S^{k-1}\) to \(S\). In the second case that surjection uses a
single coordinate, because images of distinct factors commute and
every nontrivial endomorphism of \(S\) is onto. The last kernel would
duplicate one of the earlier ones.

Let \(\widehat G=G\times_{S^k}P^k\), the group of pairs \((g,x)\) with
\(\beta(g)=\overline x\). Its projection to \(G\) has central kernel
\(V=Z(P^k)\), with its indicated coordinate basis. Set
\[
 C_G=V\cap\Phi_2(\widehat G),\qquad
 \Phi_2(B)=[B,B]\langle b^2\mid b\in B\rangle .
\]
The quotient \(B/\Phi_2(B)\) is the largest elementary abelian
2-quotient of \(B\). The construction has polynomial table size:
\(|\widehat G|=|G|2^k\) and \(|P^k|=120^k\le|G|^{\log_{60}120}\).
Compute the subgroup by collecting commutators and squares and taking
subgroup closure, then recover binary bases by elimination on \(V\).
The same operations compute \(a=\log_2|G/\Phi_2(G)|\).

The promised target table also gives \(D\). Its center quotient is
\(S^\ell\), with factors recoverable from the minimal nonidentity normal
closures. The derived group of the preimage of one factor is the image
of its \(P\)-factor. It is \(P\) or \(S\), since the quotient kernel in a
single factor is central and \(P\) is perfect. For each such group record
its central involution, or zero if its center is trivial. The kernel of
the resulting list in the elementary abelian center is the desired code.
The statement also allows \(\ell=0\), with the unique empty selection.

## Exact lift counts

An epimorphism onto \(H\) induces a surjection onto \(S^\ell\). This
surjection is an ordered selection from the \(\beta_i\), followed by an
automorphism of \(S\) on each output. Every automorphism of \(S\) has a
lift to an automorphism of \(P\) fixing its center. Indeed,
\(\operatorname{Aut}(A_5)\cong S_5\): conjugation by \(S_5\) gives
120 automorphisms, and action on the five Sylow 2-subgroups is faithful
on \(\operatorname{Aut}(A_5)\). For faithfulness, the action is faithful
on \(\operatorname{Inn}(A_5)\) by simplicity and nontriviality. Any element
in the full action kernel then commutes with \(\operatorname{Inn}(A_5)\),
and an automorphism commuting with every inner automorphism is trivial
because the group is centerless. The action by conjugation of
\(\operatorname{GL}_2(\mathbb F_5)\) on \(P\) induces 120 distinct
automorphisms on \(S\). Its induced kernel consists of the scalars:
an element acting identically modulo the center sends each unipotent
generator of order five to itself, because multiplying it by the
nontrivial central element changes its order to ten. Commuting with
both upper and lower elementary unipotents forces a scalar matrix.
These 120 automorphisms therefore exhaust \(\operatorname{Aut}(S)\).
Perfection of \(P\) follows by generating it with elementary transvections,
each a commutator with \(\operatorname{diag}(2,2^{-1})\) since it scales
the upper and lower parameters by a factor distinct from one.

Fix one quotient map \(\alpha:G\to S^\ell\) described in this way. On
\(\widehat G\) there is a homomorphism \(f\) to \(H\), obtained from
projection of the second coordinate onto the selected \(P\)-factors,
then applying the chosen automorphism lifts and reducing modulo \(D\).
On \(V\) this is the coordinate map \(\rho:V\to\mathbb F_2^\ell/D\).
Any other map \(\widehat G\to H\) over the same quotient differs from
\(f\) by a central character, that is, a homomorphism
\(\eta:\widehat G\to Z(H)\); this follows by taking the pointwise ratio,
using centrality to commute it through both factors in a product.
There is a map \(G\to H\) over \(\alpha\) precisely when such a character
agrees with \(\rho\) on \(V\), so that its subtraction kills the kernel
of \(\widehat G\to G\). All central characters factor through the
elementary abelian quotient \(\widehat G/\Phi_2(\widehat G)\).
The restriction \(\rho\) extends there by linear algebra exactly
when it vanishes on \(C_G\). This proves the coordinate criterion.
It also constructs a lift by evaluating the extended character on
any preimage of each \(g\).

Every lift is onto: if \(I\) is its image, \(H=IZ(H)\), and then
\(H'=I'\subseteq I\). The group \(H\) is perfect. The lifts of a given
successful quotient map form a torsor for \(\operatorname{Hom}(G,Z(H))\).
The order of that group is \(2^{a(\ell-\dim D)}\), as \(Z(H)=V_\ell/D\)
by centerlessness of \(S^\ell\). There are exactly \(120^\ell\) choices
of factor automorphisms for each ordered selection because every factor
map from \(G\) is onto. Distinct quotient maps have disjoint lift sets.
This proves the count.

For \(G=P^k/C\), applying the construction with the standard quotient
gives \(C_G=C\). The identity map onto \(P^k/C\) gives \(C_G\subseteq C\)
by the criterion just proved. Conversely the image of the perfect group
\(P^k\) under \(x\mapsto (xC,x)\) lies in \(\widehat G'\), and its
intersection with \(V\) is \(C\). This also proves the reverse complexity
transfer with the exact count since then \(a=0\). Constructing both
tables from their codes takes \(2^{O(k+\ell)}\) time, by enumerating the
two direct powers and passing to cosets. In the forward direction,
iterate the at most \(2^k\) subsets of size \(\ell\), puncture \(C_G\)
to each such subset and count permutations into \(D\). This counts
each ordered selection once. Puncturing means deleting columns of a
generator matrix, so a source branchwidth bound remains valid on
every subset by matroid deletion monotonicity. A target branchwidth
bound is independent of the selected subset. Consequently the prior
code algorithms now give polynomial table-time regimes for arbitrary
sources, including cases with unbounded perfect-center dimension.
[Earlier binary code algorithms](https://github.com/Dugongue/MathProofs/blob/b02bc488/BinarySubcodeAlgorithms/README.md)

## Counting by independent component rectangles

For codes \(C,D\) of length \(n\), use generator columns \(g_i\) of
\(C\) and parity-check columns \(h_j\) of \(D\). The condition is
\(\sum_i g_i h_{\pi(i)}^{\mathsf T}=0\).
Take partitions \(I_1,\ldots,I_s\) of the source positions and
\(J_1,\ldots,J_t\) of the target positions, with the promised direct-sum
property for the respective column spans. Zero columns may be assigned
to any component, or a separate component. The property is checked by
summing the component ranks and comparing to the matrix rank.

Every permutation determines disjoint decompositions \(I_i=\coprod_j S_{ij}\)
and \(J_j=\coprod_i T_{ij}\), with \(|S_{ij}|=|T_{ij}|\). Conversely for a
fixed decomposition, independent bijections \(S_{ij}\to T_{ij}\) give
exactly the permutations inducing it. The direct-sum property of the
column spans implies that the total syndrome vanishes exactly when
each of the separate block syndromes vanishes. If the ranks of the
column restrictions on \(S_{ij},T_{ij}\) sum to more than their common
size, the local equation is impossible. This follows because after
relabelling, the row spaces must be orthogonal in the common coordinate
space. This rank test uses only the selected subsets, so removes an
entire combination at once.

On every surviving combination count the local permutations separately
by the prior exact fixed-tree algorithm, using the induced generator
and parity-check matrices and reducing to independent rows. Multiply
the local counts and add the products over all combinations. This
counts each admissible original permutation exactly once, with witness
recovery by joining any nonzero product's local choices. There are at
most \(t^n s^n\) combinations, giving the bound in Theorem 2. A zero
matrix on one side of a rectangle gives the factorial of the common
length without a tree calculation. Each integer manipulated has
polynomial bit length since the quantities count labeled permutations.
The condition on surviving rectangles can be tested during the procedure
from the same rank and fixed-tree calculations.

### Linear gap and linear global branchwidth

For a simple triangle-free graph of maximum degree three, every nonempty
set \(E_0\) of edges satisfies
\[
 \operatorname{rank}(\text{binary incidence columns on }E_0)>|E_0|/2.
\]
Indeed a connected component of the subgraph with \(v\ge2\) incident
vertices has rank \(v-1\). If \(v\ge5\), it has at most \(3v/2<2(v-1)\)
edges. If \(v=2,3,4\), simplicity and triangle-freeness bound its edges
by \(1,2,4\), respectively. Sum the strict inequalities over components.

Pad the incidence matrix of a simple connected triangle-free cubic
graph by an equally long zero-column block. Use it as the source
generator and, with arbitrary independent column labeling, as the
target parity check. Each side has one active and one zero component.
Any nonempty active-to-active rectangle fails the strict rank test
above, so all accepting permutations send each active component to the
other side's zero component. If the graph has \(m\) edges, the answer is
exactly \((m!)^2\). For \(v\) vertices the ambient length is \(2m=3v\), the
two constraint ranks are \(v-1\), and the dimension gap is \(v+2\).

There is also a version with nonzero conditions in both allowed rectangles.
On each padded block put an independent parity row with \(w\) prescribed
ones. The same rank test still forbids active-to-active matches. On
either remaining rectangle, the preimage of the \(w\) marked positions
must be a size-\(w\) edge subset having even degree at every vertex.
Write \(b_w\) for the number of such subsets. The count is
\(\bigl(b_w\,w!(m-w)!\bigr)^2\). The vanishing test on this rectangle is
in the cycle space, and \(b_w\) is computed by enumerating its words.
The dimension gap is now \(v\). For bipartite cubic graphs, one can
take \(w=v\), since deleting a perfect matching leaves a spanning
2-regular subgraph.

For example, choose connected simple bipartite cubic expanders, which
are triangle-free. Their treewidth is linear in the number of vertices
by balanced separator bounds, and their cycle matroid branchwidth is
linear by the graph treewidth and branchwidth inequalities and the
graph–cycle-matroid branchwidth equality. Zero padding is matroid direct
sum with loops and preserves this lower bound by deletion. Each binary
code and its dual have the same connectivity function. Thus both global
code branchwidths are linear, while each active-to-active rectangle is
rejected and every other rectangle has width at most one on one side.
[Bipartite cubic expander families](https://arxiv.org/abs/1304.4132) · [Graph and matroid branchwidth](https://www.sciencedirect.com/science/article/pii/S0095895606001419)

## A lift-syndrome algorithm for arbitrary simple factors

**Theorem 3.** Let \(G,H\) be given by Cayley tables, with \(G\) arbitrary,
and suppose \(H\) has central elementary abelian \(p\)-radical and
semisimple quotient a product of nonabelian simple groups. Let \(N\)
be the larger group order. The local lift syndromes constructed below
span a computable space of dimension \(d\) over \(\mathbb F_p\).
Epimorphisms can be counted, and one constructed when the count is
positive, in deterministic time \(N^{O(1)}p^d\). In particular this is
a sufficient polynomial-time criterion with no bound on the target
perfect-center dimension.

Let \(H_0=H'\), let \(E=Z(H_0)\), and write
\(H=H_0\times U\) for the central elementary abelian complement, obtained
by linear algebra in the radical. Indeed, perfection of the quotient
gives \(H=H_0\operatorname{Rad}(H)\), hence \(H_0=H_0'\) by centrality
of the radical. If \(H_0=1\), only the usual count of surjections onto
an elementary abelian group is needed. In the remaining cases write
\(Q=H_0/E=\prod_{j=1}^t Q_j\).

Enumerate all distinct normal kernels \(K_i\) such that \(G/K_i\)
is isomorphic to a displayed \(Q_j\). The chief-series method above
works verbatim, using every chief factor isomorphic to one of these
simple groups. Table isomorphisms between simple factors can be listed
in polynomial time by choosing a generating pair and trying all its
images. Their distinct kernels jointly give a surjective quotient
\(\beta:G\to\prod_{i=1}^k G/K_i\), by the same graph argument above
with possibly different simple types. Thus \(k,t\le\log_2N\). Every
onto map \(G\to Q\) is uniquely an injective assignment of target
indices \(j\) to source indices \(i\), with a choice of factor
isomorphism for each assigned pair.
[Two-generation of finite simple groups](https://pages.uoregon.edu/kantor/PAPERS/gkfinal.pdf)

Choose a section \(s_j:Q_j\to H_0\) of each factor, taking the
identity to the identity. The lifts of distinct factors commute.
For fixed lifts in one factor, commutators with lifts of elements of
another factor lie in \(E\), depend only on their quotient elements,
and give homomorphisms from that other factor to \(E\). They vanish
because that factor is perfect. Consequently the product of the
sections is a section on \(Q\) whose defect is the sum of the defects
\(c_j:Q_j^2\to E\). These functions and the required quotient
data are computable with the input tables.

Consider the vector space
\[
\mathcal W=E^{G\times G}/
  \{(g,h)\mapsto u(g)+u(h)-u(gh):u\colon G\to E\}.
\]
Compute its coordinates by elimination. For a possible assignment
of \(i\) to \(j\) with chosen factor isomorphism \(\sigma:G/K_i\to Q_j\),
the local lift syndrome is the class of the function
\[
 (g,h)\longmapsto c_j(\sigma\beta_i(g),\sigma\beta_i(h)).
\]
The dimension \(d\) is the dimension of the span of all these labels.
An injection with choices lifts precisely when the sum of its labels
is zero. Indeed multiplication for a lift gives exactly the
coboundary equations for the total defect, with the central
correction \(u(g)\) as unknown. Every consistent system has
\(p^{a\dim E}\) solutions with
\(a=\dim_{\mathbb F_p}\operatorname{Hom}(G,C_p)\).
Every lift is onto \(H_0\) since its image supplements \(E\) in
the perfect group \(H_0\).

Scan source indices one at a time. The state is the mask of used
target indices and the accumulated label in \(\mathbb F_p^d\).
Each source index is omitted, or is assigned to one unused target
index with one compatible isomorphism, adding its label.
Aggregate by addition of counts. This enumerates each injection
and its isomorphisms once because the source scan is fixed.
At the full mask and zero label multiply the count by the lift
factor \(p^{a\dim E}\). A nonzero path recovers a quotient map and an
actual lift by solving its coboundary system. The independent factor
onto \(U\), of dimension \(b\), has
\(\prod_{i=0}^{b-1}(p^a-p^i)\) choices if \(a\ge b\) and zero otherwise.
Any pair of epimorphisms combines to a surjection onto \(H_0\times U\)
because \([G,G]\) maps onto \(H_0\) and trivially into \(U\).
The final multiplication therefore counts the required epimorphisms.
There are at most \(2^t p^d\) states, polynomially many transitions
per state, and all counts have polynomial-size binary encodings.

These are written proofs. The unrestricted \(2^{O(n)}\) bound for binary
permutation containment remains open. The exact controls compare the
restriction criterion with central characters, the component counting
formula with direct permutation enumeration, and the lift-syndrome
recurrence with direct enumeration of labeled injections. [Exact replay](check_central.py)
