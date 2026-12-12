# Simultaneous bounds for singular kernel walks

Fix a finite field $k=\mathbb F_q$. Use [BorderLaw](BorderLaw.md) and let $T$ be an independent uniform trilinear form in three dimensions $n,n,n$. Fix $\delta>0$. For every $K>0$ there is a constant $D$ such that except with probability $O(q^{-Kn})$,
$$
             \sum_{0\ne x\in A} C_T(x)\le D q^{\dim A}
                 \qquad(A\le X,\ \dim A\ge\delta n).
$$
Thus the singular part of the half-dimensional probe has expected cost $q^{n/2}\operatorname{poly}_q(n)$ even with arbitrary rebasing after seeing the source. Indeed the trivial bound on tree size is $q^{O_q(n)}$ and $K$ is arbitrary.

We prove the assertion for each fixed length $L\ge1$ of incidence path starting at $x$, with $v=L+1$ vertices following the cyclic order of the three spaces. The vertices in each space must be independent and each consecutive pair must contract the form to zero. The tree count is bounded by a constant times the sum over lengths up to 74, including the roots. All constants below may depend on the fixed parameters.

## 1. Paths meeting a prescribed vector

For a fixed nonzero vector in any of the three spaces, the number of paths anywhere whose vertices in that space span the vector has all fixed moments bounded. Indeed count ordered lists of a fixed number of such paths. Begin the three spans with the prescribed vector and traverse the paths successively, adjoining each new vertex to the spans. A step extending its span has at most $q^n$ choices and otherwise only a bounded number. Each extension after the first vertex of a path contributes an edge to be tested. If the first vertex extends its span, charge also the edge into the first subsequent vertex which does not extend its span. There must be one by the prescribed vector condition. Its predecessor just extended its own span.

For each fixed pair of spaces the charged edge tensors are independent in traversal order. Each ordinary charged edge uses a new vector. The additional edge uses its newly introduced predecessor, whose incoming edge was on a different pair of spaces. Restrict the free coordinate of each incidence to basis positions outside the final spans as in [BorderLaw, Section 2](BorderLaw.md). This gives $n-O(1)$ independent equations per charge and proves the moment bound. Consequently except with probability $O(q^{-Kn})$, no nonzero vector meets more than $q^{\delta n/8}$ paths in this sense, by a sufficiently high fixed moment and a union bound.

## 2. A projection pattern

Take $m=\lfloor\epsilon n\rfloor$, $t=m^2$. Give each vertex position a separate block of $5m$ coordinates in its own mode. Project each of the three spaces to the direct sum of its blocks by a linear map. Write $s_i$ for the output dimension in mode $i$, and $d$ for the sum of these dimensions over the $v$ vertex occurrences, with repetitions. Choose the fixed $\epsilon>0$ small enough that $d<\delta n/8$.

Prescribe projections for $t$ paths indexed by $(a,b)\in[m]^2$. Each vertex projects into its own block as
$$
                   (e_a,e_b,w_{ab})\in k^m\oplus k^m\oplus k^{3m}.
$$
Use dense vectors $w_{ab}$ independent on the union of any one row and any one column of the grid. Such a list exists since uniform independent vectors fail with probability at most $O_q(m^2 q^{-m})$ by successive exposure.

For any actual vectors realizing these patterns the $Lt$ incidences have rank at least
$$
                            nLt-(L-1)t .
$$
Indeed the edge pairs project to independent tensors on each pair of modes. Different edges use different position blocks and each edge reads the grid by taking the first pivot block on one endpoint and the second on the other.

A relation assigns a vector in the free mode to each edge occurrence. Project all three factors. The induced map on relations is injective, since if all free vectors project to zero, projecting just the two constrained modes isolates that pair and the independence above applies. Projected relations split over triples of position blocks. Only consecutive edges can contribute together, since the graph on positions is a path. In a triple supporting two edges, write the three projected lists as $p_i,u_i,r_i$ in path order. The equation is
$$
                      \sum_i p_i\otimes u_i\otimes z_i
                       =\sum_i y_i\otimes u_i\otimes r_i.
$$
Reading a pivot of the middle block restricts to a grid row or column. Within each such group both outer lists are independent. Hence $z_i$ lies in the span of the $r_j$ in its row and also in that of its column. Their intersection is just $kr_i$ by construction. These choices determine the other side uniquely, so at most $t$ relations occur per consecutive pair. This proves the rank bound.

## 3. Counting

Suppose a subspace $A$ of dimension $b\ge\delta n$ supports $N>Dq^b$ paths at their first vertex, outside the exception in Section 1. Choose the three projections independently uniformly. Each prescribed path pattern has expected $Nq^{-d}$ realizations. Two paths are independent for this test if their spans in each mode meet trivially. Each path has at most $O_q(q^{\delta n/8})$ possible overlapping partners by Section 1, summing over the nonzero vectors in its bounded spans. Thus the variance is at most $O_q(N q^{\delta n/8})$. By Chebyshev and a union bound over the $t$ patterns, some choice realizes each at least $Nq^{-d}/2$ times and is surjective on $A$ in the first mode and on the other two spaces. Surjectivity itself holds with probability tending to one by counting row relations.

For fixed $A$ and such projections there are at most $q^{(b+nL-d)t}$ candidate lists of paths realizing the patterns, independent of incidence. Multiplying by the probability from Section 2 bounds the expected count by $q^{(b-d+L-1)t}$. Markov at threshold $(Dq^{b-d}/2)^t$ gives probability at most $(2q^{L-1}/D)^t$. Since $t$ is quadratic in $n$, sufficiently large constant $D$ absorbs the $q^{O(n^2)}$ choices of subspaces and projections with an exponentially small remainder in $n^2$. This proves the assertion.

## 4. Scope

The projection argument isolates the shared middle vertex by two different coordinate readings, related in motivation to [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). For the average-case setting see [Li, Li, Qiao, Tao and Wang](https://arxiv.org/abs/2604.00591v2).

This controls the singular-label costs only. A simultaneous bound on the nonsingular trace radical costs of [CertifiedTape](CertifiedTape.md) has not been established here. In particular the unproved step in a possible joint Gram argument is to verify adequate independence of many inverse slice actions uniformly on every small probing space. No deterministic expected birthday theorem for arbitrary adaptive source rebasing is claimed here.
