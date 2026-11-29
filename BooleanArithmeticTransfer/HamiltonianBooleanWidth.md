# Boolean circuit width lower bounds from Hamiltonian-cycle coefficients

This is a conditional transfer from the arithmetic lower bound in Theorem 1.1 of OpenAI's *Circuit lower bounds for Hamiltonian cycle and the permanent*. That theorem bounds the degree-component border size of the directed Hamiltonian-cycle polynomial over every field, and of the permanent outside characteristic two, by
$$
L(m)=\exp\!\left(c\frac{(\log m)^2}{(\log\log m)^2}\right)
$$
for sufficiently large m in each characteristic. The transfer here is a written proof and uses the stronger preprint theorem as stated. [Pinned OpenAI paper](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf)

## Lower bound and exact scope

Let C be a Boolean circuit with m² graph-input bits, one bit for every possible arc of a directed m-vertex graph, and fan-in at most two. It suffices for C to decide directed Hamiltonian-cycle existence on inputs having at most m arcs. Let S count its gates and input vertices. Regard all occurrences of one input variable as wires from a single vertex when defining the undirected wire graph. Let t be the treewidth of that graph.

Then
$$
(S+1)\,2^{3(t+1)}\ge c_0 L(m)
$$
for an absolute constant c₀ > 0 after fixing the convention for arithmetic gate counts. In particular any polynomial-size family for this decision problem has treewidth Ω((log m)²/(log log m)²). Equivalently, if t = O(log m), the family needs superpolynomial size. The same conclusions hold for bipartite perfect-matching existence on m-by-m bipartite inputs, using a characteristic-zero field and the permanent lower bound.

There is a second structural criterion described below. Let w be the propagated variable-overlap width of a circuit over the chosen field. Then
$$
(S+1)(w+1)2^w \ge c_1 L(m).
$$
For Hamiltonian cycle one can take the field to be 𝔽₂, so XOR and XNOR require no overlap propagation at their own gates. The perfect-matching comparison can take the field to be ℚ.

These conclusions apply to decision circuits as well as to constraint-based verifiers unambiguous on the relevant sparse yes instances, as detailed below. No access to a cycle-counting oracle or modular evaluation of the decision circuit is used. The lower bound is on the two stated structural circuit classes.

## The degree-m coefficient identity

For a Boolean function f on arc sets, its multilinear extension over a field K is
$$
\mathcal{M}_K(f)(x)
 = \sum_{\epsilon\in\{0,1\}^{m^2}}
 f(\epsilon)\prod_{\epsilon_i=1}x_i\prod_{\epsilon_i=0}(1-x_i).
$$
This is formally multilinear and agrees with f on the Boolean cube. It is the unique multilinear polynomial with those values over every field. For example, the coefficient of a squarefree monomial indexed by E is obtained by Boolean Möbius inversion,
$$
[x^E]\mathcal{M}_K(f)=
\sum_{U\subseteq E}(-1)^{|E|-|U|}f(1_U).
$$
If |E| = m, all proper subsets fail to contain a directed Hamiltonian cycle. Hence this coefficient is exactly f(1_E). An m-arc graph has a directed Hamiltonian cycle precisely when its arcs give the graph of a single-cycle permutation of the m vertices. Such an arc set identifies that permutation uniquely. Thus the degree-m component is precisely the Hamiltonian-cycle polynomial of the cited theorem, with one monomial per directed cycle and no factor for a starting vertex. Over a bipartite m-by-m input, the same argument with one perfect matching explains the permanent. The behavior of f on graphs with more than m edges cannot change either degree-m component.

Consequently any arithmetic circuit for the multilinear extension is already an exact degree-component realization of the hard form. No homogenization or assumption on its other output degrees is needed for the cited degree-component theorem.

## Path A. Eliminate local Boolean constraints along a tree decomposition

Give every circuit vertex a Boolean variable. For an input vertex i introduce a factor of x_i when its Boolean assignment is one and 1−x_i when zero. For each internal gate introduce a 0/1 factor which enforces the truth table between its output vertex and its parents. Enforce that the output vertex is one by a unary factor. Summing the product of these factors over all assignments to circuit vertices gives the multilinear extension, because for every fixed input assignment the internal variables have exactly one assignment satisfying the gate relations.

A width-t wire-graph tree decomposition becomes a decomposition of the gate constraints with bag size at most 3(t+1). Enlarge each bag by the parents of all gates already in that bag. Each factor now has its scope in a bag. For a vertex u, its original bags form a connected subtree. Every additional subtree consists of the original bags for a gate g having u as a parent. It meets u's original subtree because the wire ug already had both endpoints in a bag. Hence the enlarged bags containing u are connected.

There is a decomposition with at most S+1 bags at the original width. Start with a finite decomposition and contract adjacent bags whenever one is contained in the other, retaining the larger. Root the resulting tree. Each nonroot bag then has a vertex absent from its parent. Such a vertex was introduced at just that bag, because bags containing it are connected, so distinct nonroot bags can be charged to distinct vertices.

Assign each factor to any one containing bag. Processing the decomposition from leaves to root, form a table for every assignment to each bag. A table entry is the product of the factors assigned to that bag and the child messages on the corresponding separator assignments. A child message is the sum of the child's table entries with that same separator assignment. Finally sum the root table. This obtains the stated factor sum. Every factor evaluation and each child conversion costs O(2^b) binary arithmetic operations, where b is maximum bag size, because entries can be grouped by separator once. Across O(S) bags and factors the arithmetic count is O((S+1)2^{3(t+1)}). This construction is formal over every field and applies to a given nonuniform circuit family without needing to find its tree decompositions algorithmically. Combining it with the coefficient identity proves the first lower bound.

The same proof applies to a Boolean constraint verifier with graph input bits and additional witness variables. Give an observable input bit weights 1 when zero and x_i when one. Use relation factors for all constraints and sum including the witnesses. The coefficient of x^E is then exactly the number of accepting assignments on graph E, read in K. It is enough that the verifier have no accepting assignments on invalid graphs with exactly m edges and exactly one accepting assignment on each valid m-edge graph. There is no condition on the number of accepting assignments at other input weights. If its primal constraint graph has width t and S counts variables and factors, its bag size is t+1. Each factor's variable set is a clique in that graph and lies in a bag. To see this, the subtrees of bags meeting the various vertices of the clique intersect pairwise, since every edge of the clique lies in a bag. Pairwise intersecting subtrees of a tree have a common bag. The verifier version therefore satisfies (S+1)2^{t+1} ≥ c₂L(m). This is a sparse-input unambiguity criterion on a Boolean verifier rather than a counting hypothesis on the decision problem.

## Path B. Compile using propagated overlaps between gate inputs

Fix the field. For each gate g let V_g be the input variables appearing syntactically below it. Write the unique bivariate truth polynomial for a binary gate as
$$
\alpha+\beta u+\gamma v+\delta u v.
$$
If g has parent wires carrying u and v and δ ≠ 0, mark O_g = V_u ∩ V_v. Otherwise mark O_g empty. Unary gates are affine and have empty mark. Start with D_g empty at the output and propagate sets backwards from an output gate to its input gates. For each wire from child u into parent g add
$$
(D_g\cup O_g)\cap V_u
$$
to D_u. Process parents before their children, taking the union of the demands from every use. Discard circuit vertices that do not contribute to the output. Let w be the maximum of |D_g ∪ O_g|. The parameter counts the input assignments that a shared subcircuit must retain through multiplication overlaps.

Compute, at each gate g, the multilinear extensions of its Boolean output for every fixing of the demand variables D_g. This holds for input leaves directly. For an internal gate, fix an assignment η to D_g ∪ O_g. Each input child's table contains every variable it shares with this set, because the backward propagation required it. To free other variables in that child's table, sum over assignments to them with weights x_i and 1−x_i. The result is the child's multilinear extension after the η fixing. In a gate with δ ≠ 0, the two free sets of input variables are disjoint once η is fixed. Substituting the two restricted polynomials into the gate truth polynomial is therefore multilinear, including its product term. If δ = 0 only linear combinations are used, and shared free variables do not matter. Finally for each assignment to D_g alone, free the remaining variables in O_g by the same weighted sum. The factors multiplying each restricted polynomial use only variables fixed in that polynomial, so this step also preserves multilinearity.

This computes the needed extension inductively and gives it at the output with no outer fixing. For each wire, group all entries of the child table by assignment on the variables it shares with D_g ∪ O_g. A child entry belongs to exactly one group. Multiply it by the weights for the forgotten demand variables before adding it to its group. This reconstructs all distinct restrictions needed on that wire in O((w+1)2^w) operations total. Each full η assignment at the parent then uses a constant number of group lookups and operations. To form the final sums over O_g, group the η assignments by their restriction to D_g, charging O(w+1) operations to each entry. There are at most 2^w entries and at most two input wires per gate. Thus the count is O((S+1)(w+1)2^w), which proves the second lower bound.

Path A depends on global separators in the wire graph. It works for any gate truth tables and supports local existential witnesses when the sparse accepting multiplicities are controlled. Path B uses only formal overlaps of variables reaching a multiplicative gate. It may allow much larger wire treewidth. For example over 𝔽₂ a circuit computing the XOR of all pair terms x_i y_j can be presented with width w = 0, since the pair factors have disjoint inputs and all higher gates are affine. Its displayed wire graph contains a subdivision of a complete bipartite graph. Conversely, a circuit with one reconvergence of two copies of the same dependency can have small ordinary treewidth while propagating an arbitrarily large variable set from that reconvergence. These are distinct sufficient conditions for the arithmetic compilation.

## A fixed 2-CNF family in P

Consider the total Boolean function on m² edge inputs that accepts precisely the partial matchings of a complete bipartite graph. This is the explicit depth-two CNF consisting of a clause ¬x_e ∨ ¬x_f for each pair of distinct edges sharing a row or a column. It has O(m³) clauses. Every m-edge partial matching is a perfect matching. Therefore applying the tree-decomposition compiler with weight 1 for the zero state of each observable bit gives a polynomial whose degree-m component is the permanent. The same first lower bound holds for any bounded-fan-in circuit computing this fixed 2-CNF function, even one only correct on Hamming weight m. The lower bound controls the treewidth of its implementation, including the shared input vertices.

The overlap compiler also transfers to correctness on the single Hamming layer, with an additive O(m³) arithmetic preprocessing cost. For any Boolean function f, its unnormalized coefficient-generating polynomial satisfies the formal rational identity
$$
\sum_{E} f(1_E)x^E
=\prod_{i=1}^{m^2}(1+x_i)\,
 \mathcal M_K(f)\bigl(x_i/(1+x_i)\bigr).
$$
Indeed a term selected in the multilinear extension contributes x_i/(1+x_i), and an unselected term contributes 1/(1+x_i). To obtain only the degree-m component by a division-free circuit, substitute the polynomial \(\sum_{j=1}^m(-1)^{j-1}x_i^j\) for each argument instead. The difference has no terms of degree at most m, and the substitution and outer product cost O(m³) gates. Consequently O((S+1)(w+1)2^w+m³) gates still must be at least L(m). In particular the same asymptotic logarithmic tradeoff holds for this explicit 2-CNF family and for the Hamiltonian or matching decision circuits correct just on Hamming layer m.

## Relation to Boolean complexity

The consequence for any polynomial-size circuit deciding directed Hamiltonian cycle is a superlogarithmic lower bound on each of these two width measures. The perfect-matching consequence shows that this kind of width lower bound can already hold for a language in P. In particular the compilation establishes lower bounds for the explicitly quantified structural circuit models and supplies no conversion of unrestricted polynomial-time Boolean algorithms into either model.

The tree-decomposition part uses the standard weighted constraint-sum method. Prior work on bounded-treewidth Boolean circuit satisfiability uses a different width convention that omits input vertices. The width here includes the shared input vertices. Here the formal observable weights and the sparse coefficient identity transfer a degree-component arithmetic lower bound to these Boolean decision and verifier models. The second compilation lets each gate call its child under a bounded Boolean overlap state while retaining unrestricted global wire separators. Priority for the exact transfers is provisional. [Lokshtanov, Mikhailin, Paturi and Pudlák on bounded-treewidth circuit satisfiability](https://doi.org/10.1137/1.9781611975031.18)
