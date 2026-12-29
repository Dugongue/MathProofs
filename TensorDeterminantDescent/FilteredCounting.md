# Counting determinant-constrained comparisons with an extra Boolean condition

This note gives two transfers. The first is an unconditional reduction to counting logarithmic-depth predicates on disjoint Boolean cubes. It avoids assuming that the determinant of an arbitrary matrix has a small Boolean formula. The second is an exact union convolution for signed component choices. Both concern counting, a different task from constructing one ordinary isomorphism test.

## 1. A partition with the right mass

Fix a finite field $k$ of order $q$. On explicit three-tensors let the mode dimensions be $d_i>0$, put $D=\sum_i d_i^2$, and prescribe all three determinants. Additionally allow a Boolean predicate on the entries of the three witnessing matrices, supplied as a polynomial-size bounded-fan-in circuit of depth $O(\log D)$ in a fixed encoding of $k$. The predicate can cut across rows and modes. Its accepted set need not be a coset.

**Proposition.** All candidate triples of invertible matrices of the prescribed determinants partition into Boolean cubes. Their total cardinality is
$$
 V=\prod_i |\operatorname{SL}_{d_i}(k)|=q^{D-O_q(1)} .
$$
There are at most $2^{o(D)}$ cubes. Each has polynomial description cost and admits a polynomial-size $O(\log D)$-depth bounded-fan-in predicate counting exactly the requested witnesses in it. The enumeration costs polynomial time per cube.

Here are direct coordinates for a single size $d$. Let $U$ be upper unitriangular and $B$ invertible upper triangular. Use
$$
 g=L P_\pi R,\qquad R\in B,\qquad
 L\in U,\quad L_{ij}=0\ \text{for } i<j\text{ and }\pi^{-1}(i)<\pi^{-1}(j).
$$
These are unique coordinates as $\pi$ varies. Indeed upper triangular row and column operations reduce an invertible matrix to a permutation. Pivot on the bottommost nonzero in the first column, clear above it and then to its right, and continue on the remaining rows and columns in order. Ranks of southwest rectangles recover the permutation.

The allowed strictly upper entries of $L$ and the complementary pattern each give subgroups of $U$, since each pattern is transitive. Every element of $U$ factors uniquely in that order by solving on successive upper diagonals. The complementary group lies in $P_\pi B P_\pi^{-1}$ and the first intersects the latter trivially. Moving the diagonal to the right gives the asserted coordinates. Fix the diagonal of $R$ subject to its product equaling the desired determinant divided by the sign of $\pi$. All remaining allowed entries are independent $k$-parameters. Their number is $d(d-1)/2+\operatorname{inv}(\pi)$.

Over the three modes these permutation and diagonal choices number $2^{O_q(\sqrt D\log(D+2))}$. Partition the remaining parameters into chunks of at most $\lceil\log_2(D+2)\rceil$, filling all but the last. For a chunk of $b$ entries, partition its $q^b$ choices into intervals of distinct power-of-two lengths using the binary expansion. Each interval has a Boolean cube of indices, with a polynomial-size lookup table decoding all entries. The number of combinations of intervals is at most
$$
 2^{O_q(D\log\log(D+4)/\log(D+2))}.
$$
This avoids rounding the entropy upwards at every field entry. Balanced gates evaluate each lookup in logarithmic depth. Products of the triangular and permutation matrices, and then the tensor action, use a constant number of layers of sums of polynomially many bounded products over a fixed field. Each sum is a balanced tree of fixed-size gates. Testing equality and composing the supplied predicate gives the required depth. Disjointness gives the claimed total mass, using the usual count of ordered bases. This proves the proposition.

## 2. Two conditional time bounds

Write $b$ now for the number of bits in a cube. Whenever a counting theorem for these circuits has a saving $s(b)$ in the exponent over $2^b$, the cubes with $b\ge D/2$ together cost at most
$$
 V\,2^{-\min_{D/2\le b\le D\log_2 q}s(b)}\operatorname{poly}(D).
$$
Smaller cubes cost at most $2^{D/2+o(D)}$ by enumeration. Hence the following implications hold.

* Taking [Kintali, Theorem 6.1](https://shivakintali.github.io/papers/NEXP.pdf#page=24) as a hypothesis gives deterministic exact counting in $V\,2^{-\Omega(\sqrt D)}$ time.
* Taking the formula bound in [Braulov and collaborators' collection, Paper 2, Theorem 1.1](https://github.com/jet-complexity/ai-complexity-notes#manuscripts) as a hypothesis gives $V\,2^{-D^{1-o(1)}}$ time. Indeed a fan-in-two circuit of logarithmic depth unfolds into a polynomial-size formula on these larger cubes, within the stated leaf allowance.

Both implications use the stated counting algorithms, without relying on an inference from a lower bound to a counting algorithm. For context see [Braulov et al., Subexponential Nondeterministic Time Is Average-Case Hard for NC¹](https://hexagonmath.org/2612.07902v1) and [Kintali's manuscript](https://hexagonmath.org/2612.08020). Their lower-bound claims concern whole time classes. They imply no formula lower bound for this particular tensor problem by themselves. Nor is the enumeration comparison a speedup over specialized transporter algorithms for the problem **without** an extra predicate.

The extra condition matters. For the zero tensor, in dimension $d$, require the first matrix to be upper unitriangular with its strict upper entries in $\{0,1\}$, and the other two matrices to be identities. These conditions preserve determinant one. Any Boolean formula on at most $\binom d2$ bits can be imposed on these entries, pinning unused ones to zero. This gives exactly as many comparisons as satisfying assignments. Accordingly an unrestricted Boolean filter is far stronger than one determinant test. In contrast, the guarded arithmetic in *Determinant comparison with a hidden classical form* evaluates predicates on entries already forced by the successful guards. It offers no way to require arbitrary formulas on a variable transporter.

## 3. Coverage and sign by union convolution

The following application uses the elementary union convolution also used in [Fortnow's direct proof, summation argument](https://github.com/fortnow/AI-Papers/blob/main/nexp-nc1-direct-proof.pdf). It is independent of both time hypotheses.

Suppose there are $s$ ordered source and target blocks of the same dimensions within each type, ordered by type on each side. A local comparison on edge $(i,j)$ has an additive determinant label $v$ in a fixed finite abelian group $A$, and it certifies some subset $E$ of a set of $b$ requirements. Its number of realizations $m_{ij}(v,E)$ is given. For example one may take actual counts on the local multiplication tensors of *Hidden products of local Frobenius multiplication tensors*, with additional restrictions on what a matched block must carry. Zero out edges between incompatible types.

One can count all bijective assemblies by their exact union of certified requirements and their true determinant label, including the permutation contribution, in
$$
 2^{s+b}\operatorname{poly}(s+b)
$$
ring operations for fixed $A$, with polynomial bit overhead in the input counts and dimensions.

Collect types together whenever they have the same sign correction, keeping the edge prohibitions. In each such group let $\epsilon\in A$ be the contribution of a transposition of blocks, with $2\epsilon=0$. Use the commutative group ring $\mathbf Z[A]$, with basis $[v]$. At subset $R$ form
$$
 F_{ij}(R)=\sum_{E\subseteq R,v} m_{ij}(v,E)[v].
$$
This is the subset zeta transform. Multiplication at $R$ corresponds after inversion to union convolution because $E_1\cup E_2\subseteq R$ holds exactly when both operands are contained there.

For a group of blocks take $P=\operatorname{per} F(R)$ and $Q=\det F(R)$. Its value at $R$ is
$$
 (P+Q)/2+[\epsilon](P-Q)/2 .
$$
Division is exact coefficientwise by separating even and odd permutations. Both polynomials can be evaluated by adjoining source rows in order and keeping the used target subset. For $Q$ multiply by the sign determined by how many previously used columns exceed the new one. The subset tables cost at most $2^s\operatorname{poly}(s)$ per $R$. Multiply over groups and invert the subset transform by successive differences, at cost $O(b2^b)$ per scalar table. Apply any known frame corrections including the initial sort. This gives the exact label distribution. Bit lengths stay polynomial by bounding the number of assemblies times the product of maximal counts and allowing the subset sums.

This identity distinguishes a valid use of inversion from a circular counting proposal. To recover the number with determinant one from subgroup counts $N(H)$, the value $N(\{1\})$ itself is already the desired number. Even on a two-element group with one occurrence of each element, $N(\{1\})-N(G)=-1$. And compiling a determinant as an output character does not restrict ordinary witnesses to its kernel. The union calculation starts with actual labeled data. It supplies no such data from an ordinary decision oracle.
