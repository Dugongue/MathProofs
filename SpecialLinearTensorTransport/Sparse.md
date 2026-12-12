# Tensor comparison from sparse support in unknown bases

Fix a finite field $k=\mathbb F_q$ and an integer $\Delta\ge1$. Let $T$ be a trilinear form on three distinct named spaces $X,Y,Z$. In some **unknown** bases assume each basis index occurs in at most $\Delta$ nonzero entries. Equivalently the support is a tripartite three-uniform hypergraph of bounded degree. Weights on its edges are arbitrary nonzero field elements. The tensor given to the algorithm may be dense.

**Theorem.** On this source class, comparison with an arbitrary target, construction of witnesses and exact counts for every simultaneous determinant triple admit the following deterministic bounds.

1. In general there is a polynomial-time Turing reduction to **graph isomorphism**, hence also to ordinary TI, and a quasipolynomial algorithm without an oracle.
2. There is a polynomial-time algorithm **without an oracle** if in the hidden support no two distinct edges share two indices. No girth or connectivity condition is required.
3. For the polynomial conclusion it suffices more generally that in each mode, every nonisolated index has a witness entry whose other two indices occur together in no other entry. An even weaker expansion condition is given in Section 4.

There is an effective test from raw input. It may also succeed on tensors outside the indicated classes. The conclusions concern comparisons by all invertible linear maps, including those that mix the unknown basis vectors. They give a sufficient class for [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

For context [Ganz, Section 10.1](https://hexagonmath.org/pdf/2612.00981v1#page=70) treats special-linear canonization on a family from properly edge-colored cubic graphs and comparison from recovered coordinate lines. We give comparison, counts and witnesses. We do not require the hidden coordinate lines to be individually recoverable.

## 1. The finite-field listing procedure

Consider an injective matrix pencil $M(x)$ with $n$ parameters over $k$. Assume there are independent row and column bases such that the union of the nonzero positions of its matrices is a bipartite graph of maximum degree $\Delta$. No row, column or parameter basis is supplied. For a fixed $r\ge1$ we can list **all** rational $x$ with $\operatorname{rank}M(x)\le r$ in polynomial time. The following certificate of success is computed from the entries themselves.

Write $I$ for the span of all $(r+1)$-rowed square minors of the generic matrix as homogeneous polynomials. Row and column basis changes preserve that span by the minor expansion. Put
$$
       B=2r\Delta^2,\qquad D=(q-1)B+1 .
$$
Test by linear algebra that the entire space of homogeneous degree $D$ polynomials is spanned by
$$
       I\,k[x]_{D-r-1}+\sum_{i=1}^n x_i^q k[x]_{D-q}.
       \tag{1}
$$
The subscript denotes homogeneous degree. This test transports under linear changes of variables because $q$-th powers of linear forms span the same space as the $x_i^q$.

To prove success, take a basis of the parameter dual from among the hidden entry forms, possible by injectivity. In a degree $D$ monomial on this basis, either some exponent is at least $q$, or more than $B$ distinct entry positions occur. In the latter case their edges contain an induced matching of size $r+1$ **in the whole hidden graph**. Greedily pick an edge $(u,v)$ and remove from the candidates all edges with row in the neighborhood of $v$ or column in the neighborhood of $u$. At most $2\Delta^2$ edges are removed per step. The selected square submatrix is diagonal up to permutation, so its determinant is the product of the selected forms up to sign. This proves (1). No independence between all the entries of the hidden matrix was needed.

Here is an explicit extraction from (1). Let $P$ be the space of polynomials of degree less than $D$. Express each degree $D$ monomial as in (1), remove the minor multiples and replace each displayed $x_i^q$ by $x_i$. The resulting reduction into $P$ preserves evaluation at all desired rational points. Define linear operators $L_i$ on $P$ by multiplication by $x_i$ followed by this reduction on the top degree.

For every desired $a$, evaluation at $a$ is a nonzero joint eigenvector of the dual operators with respective eigenvalues $a_i$, since it is nonzero on the constant one. Starting with $P^*$ intersect each surviving subspace successively with the $q$ eigenspaces for each dual operator, discarding zero intersections. At each stage the surviving spaces are in direct sum, by induction and independence of eigenspaces of distinct eigenvalues. Commutativity of the operators is unnecessary. At the leaves check the proposed points by direct rank tests. This recovers the whole list, with at most $\dim P$ points. All dimensions are polynomial for fixed $q,\Delta,r$. The zero-dimensional parameter case needs only the zero point.

## 2. Application to three modes

First pass to the concise quotients by the contraction kernels. Reject incompatible dimensions. The sparse promise survives because in each mode a subset of the given hidden basis projects to a basis of the quotient. The new coefficients are a subarray of the old ones. Choose any computational bases on the quotients and record the basis changes. Handle the zero tensor separately.

For the first mode use $M(x)=T(x,-,-)$ and $r=\Delta$. The union of the hidden row and column supports has maximum degree at most $\Delta$ since each index occurs at most that often in the original tensor. Each hidden basis vector gives rank at most $\Delta$, so the list spans $X$. Repeat in the other two modes.

Call a nonzero listed vector $x$ **indecomposable** if there is no pair of nonzero listed vectors $x_1,x_2$ with
$$
        x=x_1+x_2,\qquad
        \operatorname{rank}M(x)=\operatorname{rank}M(x_1)+\operatorname{rank}M(x_2).
$$
Test this by pair enumeration. Since all nonzero vectors have positive contraction rank, induction on rank shows that the indecomposable vectors span the whole list. Write $S_X,S_Y,S_Z$ for the resulting spanning sets. They are transported exactly by any comparison.

The effective test is simply (1) and spanning in each mode. If the source passes and the target fails then ordinary equivalence is impossible. The sets are independent of the arbitrary choices made in solving (1).

## 3. The graph and its actual transporter

Use a colored graph with three vertex colors for the three sets. For each triple $(x,y,z)$ in their product with $T(x,y,z)\ne0$, add one vertex of color indexed by that value, adjacent to the three vectors. Use distinct colors for weights and for modes. This is an ordinary simple graph. Every tensor comparison induces a graph isomorphism.

Conversely a color-preserving graph isomorphism gives bijections of the three sets preserving every evaluation, including the zeros. They extend uniquely to linear isomorphisms. For example if $\sum_i a_i x_i=0$ with $x_i\in S_X$, evaluate $\sum_i a_i x'_i$ against all pairs in $S'_Y\times S'_Z$. All values are zero by transport. Spanning and concision imply $\sum_i a_i x'_i=0$. Apply the same argument to the inverse and in all modes. Multilinearity then gives the tensor comparison. The extra graph vertices are forced by their neighbors. This is a bijection of the full transporter sets, compatible with composition.

Ordinary graph decisions suffice by successively pinning individual vertex images with fresh colors. Even with arbitrarily many colors, for decisions one may attach to each original vertex two leaves and a separate pendant path of length at least two encoding its color. The original vertices are exactly those of degree at least three. This increases maximum degree by at most three. Use the original colored graphs for counting, since the attached leaves would introduce additional symmetries. Alternatively, for ordinary TI encode a colored graph by its coordinate algebra, adjacency operator and color marks. Algebra isomorphisms permute the primitive idempotents, so this is exact. Encode colors by one map from a space pinned with first vector and shift to the respective color indicators. Use [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4).

At each level of the source point stabilizer chain find the orbit of the next vertex by these tests with preceding vertices fixed. Complete one automorphism for each feasible next image by greedy decisions. These representatives generate the source automorphism group by successive coset decomposition. Its order is the product of orbit sizes. Compute the induced linear maps by spanning and close their determinant triples under multiplication, storing witness products. A single completed cross isomorphism translates this group to the attainable determinant set. Every attained tuple occurs equally often. This proves the first bound by [Babai's graph isomorphism algorithm](https://arxiv.org/abs/1512.03547).

On restoring a kernel of dimension $j>0$ at one mode, each quotient map of dimension $b$ lifts in $|\mathrm{GL}_j(k)|q^{jb}$ ways, by an arbitrary kernel isomorphism and an arbitrary shear. The determinant coordinate becomes free and uniformly distributed, independently at each such mode. A diagonal kernel map realizes every needed correction. Restore all input basis determinants. For zero tensors use just the three general linear groups, with determinant one in dimension zero.

## 4. When the graph has bounded degree

Suppose that in the hidden concise bases there is a constant $C$ such that for each mode every vector $x$ with contraction rank at most $\Delta$ satisfies
$$
       |\operatorname{supp}(x)|\le C\,|\operatorname{supp}(M(x))|.
       \tag{2}
$$
The right support counts nonzero matrix positions. The witness-entry hypothesis in the theorem gives (2) with $C=1$, since each active coordinate has its own position with no cancellation. Under that hypothesis the only discarded kernel directions are the isolated coordinates, so the witness entries survive passage to concise bases.

Every matrix of rank $r$ on this support has at most $r\Delta$ nonzero columns. Indeed choose $r$ spanning rows and take the union of their supports. Each column has at most $\Delta$ entries, hence a listed vector has at most $C\Delta^3$ nonzero coordinates by (2).

Join two hidden indices of the first mode when they occur with a common second index or a common third index, possibly in different terms. The resulting graph has degree at most $2\Delta(\Delta-1)$. An indecomposable vector has connected support in this graph. Otherwise separating any component from the rest gives two nonzero vectors whose contractions have disjoint row supports and disjoint column supports. Their ranks therefore add, placing both in the list and contradicting indecomposability.

The number of connected sets of bounded size through a fixed index in a bounded-degree graph is bounded, since all their vertices lie in a fixed-radius ball. The number of coefficient choices on such a set is bounded too. Thus each hidden index occurs in only boundedly many members of the indecomposable set in its mode. For a given member in the first mode, at most $C\Delta^4$ original tensor terms meet its support. For its evaluation with two other members to be nonzero, at least one of those terms meets both other supports as well. Each term gives boundedly many such pairs. The same argument applies in all modes, so the actual colored graph of Section 3 has bounded degree.

Apply [Luks's bounded-valence algorithm](https://www.sciencedirect.com/science/article/pii/0022000082900095) to all the colored decisions, including pins. In practice one can check the degree on the computed graph and dispense with knowing $C$ or the hidden bases. If the source degree is bounded and the target graph has different maximum degree, reject before calling the algorithm. This proves the last two assertions. The polynomial exponents from the homogeneous test can be large. The method gives no polynomial-time conclusion for growing support degree.

