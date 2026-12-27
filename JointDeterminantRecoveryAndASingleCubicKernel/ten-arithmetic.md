# Restricting joint signs to arbitrary tensor subquotients

The determinant of a map on an invariant subspace can carry a sign even if its determinant on the whole ambient space is one. The following transfer allows arbitrary subspaces without requiring the reference comparison or the initial endomorphism algebra to preserve them.

Work over $k=\mathbb F_3$ with an ordinary isomorphism problem described by a diagram of linear and bilinear maps. Further constraints in the original problem are retained throughout. Suppose every true transporter on a space $X$ must intertwine a given list of operators with their specified target partners. Let $C$ be the source commutant. Define
$$
a(C)=\max_i a_i,\qquad C/\operatorname{rad}C\simeq\prod_i M_{a_i}(E_i)
$$
for finite fields $E_i/k$. Equivalently this is the maximum dimension of an absolutely simple constituent after scalar extension. All algebra structure computations here are deterministic polynomial time in fixed characteristic by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495).

**Transfer theorem.** Suppose the signs requested are on specified subquotients of direct sums of words in $X$ and $X^*$ of length at most $d$. Each subquotient $P/Q$ comes with actual subspaces $Q\subseteq P$ of its ambient sum and corresponding target subspaces, carried into one another by genuine transporters. Include arbitrary products of these signs, in prescribed frames. A request for one joint sign reduces to a single ordinary three-tensor query of size
$$
2^{O(a(C)^d)}\operatorname{poly}(N),
$$
where $N$ includes explicit ambient spaces and diagrams. The same bound holds for the work constructing the query. Neither radical lengths, extension degrees nor multiplicities occur in the exponent. More precisely one can replace $a(C)^d$ by the largest simple matrix size with **odd total multiplicity** in the restricted algebra below. A failed preliminary comparison gives immediate rejection.

The statement also works with distinct initial spaces and operator lists, replacing the power by the maximum of the products of their respective bounds over the words.

## An ambient algebra bound

For finite-dimensional associative unital algebras over $k$, the following inequalities hold:
$$
a(B)\le a(A)\quad(B\subseteq A),\qquad
a(A\otimes B)=a(A)a(B),\qquad a(A^{\rm op})=a(A).
$$
For the first, extend to an algebraic closure. The intersection of $B$ with the radical of $A$ is a nilpotent ideal. Thus every simple of $B$ factors through the image in the product of matrix factors of $A$. The sum of their natural modules is faithful for that image. Every simple appears among its composition factors, since the regular module embeds in a direct sum of copies of a faithful module by evaluation on a basis. Each constituent therefore comes from a single natural module. The tensor product identity follows by killing the sum of the two radical ideals extended from the factors, a nilpotent ideal with semisimple quotient after splitting. Scalar extension respects the radical here since the ground field is perfect. Quotients and finite products likewise cannot increase the maximum bound.

Find a reference operator intertwiner $g_0$ by [Brooksbank and Luks, *Testing isomorphism of modules*](https://ix.cs.uoregon.edu/~luks/ModIso.pdf), rejecting if none exists. Transport target spaces back along its induced word maps. Every possible map on $X$ now belongs to $C^\times$. Each word map lies in the image of the tensor product of copies of $C$ for covariant positions and $C^{\rm op}$ for dual positions acting by transpose. In a dual position the specific element used is the inverse, acting by transpose. Let $B$ be the product of these image algebras for all word occurrences. Its simple sizes are at most $a(C)^d$. The algebra deliberately permits independent actions on summands in this relaxation. It does not permit replacing the original transporter in the final test.

## Aligning subquotients before taking determinants

The source and pulled-back target spaces $P,Q$ need not agree. Find a unit $b_0\in B$ matching all of them simultaneously, or reject. Here is a linear module construction to do this. Write $F$ for the sum of word spaces, so $B$ acts faithfully on $F$. Include the right regular operators on a vertex $B$ and maps
$$
B\longrightarrow F,\qquad x\longmapsto xv
$$
for basis vectors $v$ of $F$. The maps on these two vertices must be left multiplication by a unit $b_0$ and its action on $F$, respectively, by evaluation at one. Add inclusions of all subspaces whose images are prescribed. This is an ordinary linear diagram comparison, solvable by the module algorithm by taking the direct sum with named vertex projections and arrow operators.

After this second reference comparison let $L\subseteq B$ be the unital subalgebra preserving every source $P,Q$. Linear equations compute it. Any genuine transporter, after these reference changes, acts on the ambient space by an element of $L^\times$. Its action on each marked quotient is a representation of $L$. In particular these representations need no prior invariance under $B$. The bound above gives $a(L)\le a(C)^d$.

Record the determinant of each reference map from the original source quotient to the original target quotient, using the composition of $b_0$ with the induced $g_0$ in that order. If the selected source quotient modules have direct sum $M$, write
$$
L/\operatorname{rad}L=\prod_j M_{s_j}(K_j).
$$
Filter $M$ by radical powers. Let $m_j$ count the copies of the natural $K_j^{s_j}$ on all layers together, computed by matrix units. For $l\in L^\times$ the variable part of the requested sign is
$$
\det_k(l\mid M)=
\prod_j N_{K_j/k}(\det_{K_j}\pi_j(l))^{m_j}.
$$
This follows from block triangularity and restriction of scalars. Counts add before reduction modulo two, even when the quotient modules come from different ambient sums.

## A single ordinary query

Keep the original diagram and induce its word maps by evaluation pairings and tensor-product arrows. Require the variable $l$ by the right regular operators on $L$ and evaluation maps to the total ambient space as above. On the target side the evaluation at $v$ sends $x$ to the fixed reference image of $xv$. Thus evaluation at one forces the true word map to be the reference times $l$. Conversely every true transporter satisfies these arrows. Direct sums are enforced by their inclusions.

For each odd $m_j$ add a vertex $K_j^{s_j}$ with arrows from $L$ evaluating $x\mapsto\pi_j(x)v$ for its basis vectors, using the same arrows on both sides. Its variable map is necessarily $\pi_j(l)$. Include successively the wedge products over $K_j$ of this space with its exterior powers. They force the top action by surjectivity of the linearized products, at total dimension at most $[K_j:k]2^{s_j}$. Use fixed field bases throughout. On a field line the cubing arrow forces the next multiplier to be the cube of the preceding one. Multiplication arrows combine the conjugates to force the norm. The invariant ground-field line extracts that sign. Multiply the signs by the same devices and compare with the prescribed sign corrected by the reference determinants.

All diagrams here can be packed into constant signature. Fix an index space pointwise by a first basis vector and the forward nilpotent shift. Such an index space acts by the summand projections on the direct sum of vertices. Linear arrows are listed by another fixed index space acting by their zero extensions. For bilinear arrows use a single bilinear map with a distinct output copy per arrow, using projections onto its two input summands and tying output copies back by identity arrows. Pinned vectors are columns of a map from a fixed index space. The resulting reduction to ordinary three-tensor isomorphism follows from [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). Only the signs of genuine transporters survive because the original constraints were retained.

## Consequences for a marked symmetric product

For a local commutative ternary algebra with $J^3=0$ let $X=J/J^2$ and $S=(J^2)^*\subseteq \operatorname{Sym}^2 X^*$. A matched nonsingular pair of scalar forms $B,B'$ supplies operator lists by the trace-dual closure of *Descent from a hidden cyclic group of order four*. Explicitly when the trace pairing on $D=B^{-1}S$ is nonsingular take trace-dual bases $X_i,Y_i$ and close the identity under multiplication and $Z\mapsto\sum_i X_i ZY_i$. Do this on paired operators simultaneously. Every matched transporter intertwines every pair by conjugation invariance of trace. Include the marked forms in the actual comparison.

Let $a$ be the maximum simple size in the source commutant of those operators. The joint sign on $X$ and $S$ costs $2^{O(a^2)}\operatorname{poly}(N)$, since $S$ lies in the tensor square of the dual by symmetric inclusion. Thus $a=O(\sqrt{\log N})$ suffices, with no commutativity requirement and no restriction on the size of the radical. A polynomial list of candidate anchor matches covering the transporters gives the same polynomial-time conclusion by taking the union of the answers. The degree-six joint kernel and cokernel sign from *A parity obstruction for Koszul determinant lines and a degree-six replacement* also fits, giving the possibly sharper odd-multiplicity test on those modules. Preimages under quotient maps realize iterated subquotients as actual pairs of subspaces in the ambient tensor words.

This argument can use any matched operator system. It supplies no universal source of small simple sizes. In particular a small number of genuine automorphisms does not by itself measure the simple sizes of this relaxation.
