# Minimum-degree parts of monotone circuits with cut and permanent gates

[Grochow, §5 after Question 5.4](https://arxiv.org/pdf/1510.08417#page=10) raises monotone completeness of the cut polynomials. The [whole-polytope result](Cuts.md) by itself does not address all zero substitutions, since [Lemma 3.1](https://arxiv.org/pdf/1510.08417#page=5) may give only a projection from a face. Here we give a separate result allowing zero substitutions, nested calls and cut polynomials **with the trivial cuts omitted**.

**Theorem.** Let $f$ be a nonzero formal polynomial given by a monotone arithmetic circuit over the nonnegative reals with $s$ nodes, binary sums and products, permanent gates of orders $m_g$ and cut gates of orders $k_g$. Give each variable any strictly positive real weight and retain just the terms of $f$ of minimum weighted degree, obtaining $f_0$. Then

$$
\operatorname{xc}(\operatorname{Newt}(f_0))
= O\left(s+\sum_{g\text{ permanent}}m_g^2+\sum_{g\text{ cut}}k_g^4\right).
$$

In particular, if $f_0$ is the Hamiltonian cycle polynomial or the perfect matching polynomial on $n$ vertices, this circuit measure is $2^{\Omega(n)}$. The same holds with any strictly positive coefficients on the same support. This rules out monotone p-projection completeness of cut polynomials for nonnegative VNP over the reals or rationals, since the Hamiltonian cycle family is homogeneous and belongs to this class. It also rules out general polynomial-size monotone oracle reductions to the combined gate families for these formal targets.

A cut gate on $k$ vertices sums

$$
\prod_{i\in A,\ j\notin A} X_{ij}^{q-1}
$$

over all subsets $A$, or just nonempty proper subsets, with any integer $q\ge2$. Opposite ports may be identified, as in the undirected version. We allow any fixed lists of vertices required in and out, and arbitrary strictly positive coefficients on the summands. This includes the [original polynomial](https://arxiv.org/pdf/1510.08417#page=3). The theorem is about formal support. On bit inputs, repeated factors could become indistinguishable from single occurrences.

## 1. Local minimizers

Prune zero nodes by deleting any local term using a zero input with positive exponent. Discard unused nodes. For each remaining node $v$ write $d_v$ for its minimum weighted degree. A local choice at a gate is one of its surviving monomials in separate input ports, with port exponents $a_i$. Its cost is $\sum_i a_i d_{v_i}$ where $v_i$ is the child at port $i$. By positivity the minimum cost is the minimum degree of the gate. The minimum terms arise by taking exactly the minimizing choices and expanding each child occurrence independently to minimum degree.

If $d_v=0$, all minimum terms at $v$ are constants by strict positivity of the variable weights. We can ignore their expansions in recording exponents. Thus at every gate we need only the convex hull of the **positive-degree port coordinates** of its minimizing choices, dropping coordinates where $d_{v_i}=0$.

For sums and products this costs at most two inequalities. For a permanent it costs at most $m_g^2$. Indeed the allowed permutation matrices have as convex hull the nonnegative matrices with row and column sums one and the prescribed zeros. Hall's theorem supplies a perfect matching in the positive positions, and subtracting the minimum entry along it and normalizing the remainder proves the convex hull claim by induction. Minimizing a linear functional takes a face, requiring just one additional equation. Dropping ports is a projection.

## 2. Why a minimum cut gives a small formulation

For a cut gate a zero polynomial at port $ij$ imposes $i\in A\Rightarrow j\in A$. With the fixed memberships the allowed sets form a family closed under intersection and union. If nonempty proper cuts are required, first split into at most $k(k-1)$ cases by prescribing one vertex inside and one outside. Retain only cases attaining the overall gate minimum. Overlap is harmless for convex hulls. For the unrestricted gate one case suffices.

Within a case give each allowed arc weight $w_{ij}=(q-1)d_{v_{ij}}$ and forbidden arcs weight zero, keeping their implications. Write $b_{ij}(A)$ for the indicator that $i\in A$ and $j\notin A$. The cost $c(A)$ is the sum of $w_{ij} b_{ij}(A)$. For any two allowed sets,

$$
c(A)+c(B)-c(A\cap B)-c(A\cup B)
=\sum_{i\in A\setminus B,\ j\in B\setminus A}(w_{ij}+w_{ji}).
\tag{1}
$$

This follows arc by arc. If both sets minimize, the left side is nonpositive by feasibility of intersection and union. The right side is nonnegative. Hence both new sets minimize too, and **no positive-weight arc can join the two differences in either direction**.

Let $\mathcal L$ be the nonempty family of minimizers in the case. For any positive-weight arc $ij$, either $b_{ij}$ vanishes throughout $\mathcal L$, or some minimizer contains $i$ without $j$. Then (1) forbids any minimizer containing $j$ without $i$. Consequently on $\mathcal L$ in the second case

$$
b_{ij}(A)=\mathbf 1_A(i)-\mathbf 1_A(j).
$$

In particular the needed port coordinates $(q-1)b_{ij}$ are linear on the vertex membership vectors. Arcs of weight zero need not have this property, which explains why we dropped those ports.

For clarity, the convex hull of the membership vectors of $\mathcal L$ itself takes $O(k^2)$ inequalities. Use $0\le z_i\le1$, the coordinates fixed throughout the family, and $z_i\le z_j$ for every implication valid throughout $\mathcal L$. To see sufficiency on bits, take the bottom set $\bigcap\mathcal L$ and for each possible member $i$ the intersection of all minimizers containing $i$. All these sets belong to $\mathcal L$. A bit solution is exactly the union of the bottom set and the indicated intersections for the members it selects, by the implications. It therefore belongs to $\mathcal L$. For a fractional solution take the sets with $z_i\ge t$ for $0<t\le1$. Each is a bit solution and their average under uniform $t$ gives $z$.

Take the convex hull of the union of the projected case polytopes. Give each case a nonnegative scale, summing to one. Multiply the constant right sides of the case formulation by its scale and sum the projected vectors. At zero scale the coordinate bounds force zero. At positive scale division recovers an ordinary point, so this construction gives exactly the required convex hull with $O(k^4)$ inequalities. Without the proper-cut restriction the bound is $O(k^2)$.

## 3. Sharing across the circuit

Here is the assembly argument, adapting the [port formulation for permanent gates](../AlgebraicComplexityFrontiers/PermanentOracles.md). If the output has degree minimum zero the answer is a point. Otherwise use a nonnegative mass $\lambda_v$ for every positive-minimum node and fix the output mass to one. At each such internal gate $g$ impose the bounded local formulation just proved scaled by $\lambda_g$, calling its projected port vector $y_g$. All constant right sides and affine offsets are multiplied by the scale. A bounded nonempty lift at scale one has recession cone zero, so scale zero gives only zero. For every nonoutput node of positive minimum impose

$$
\lambda_v=\sum_{(g,i)\,:\,v_i=v}y_{g,i}.
$$

All uses count separately, even for repeated inputs. Project by summing masses of variable leaves with the same label. This system is bounded by acyclicity, starting at the output.

Every minimum expansion tree realizes a feasible point by counting node occurrences and port uses, stopping at children of minimum zero. At each gate the total port vector is the sum over occurrences of its projected local choices. Conversely, at a positive-mass gate write $y_g/\lambda_g$ as a convex combination of projected minimizing choices, choosing a realizing term for each vector. Sample independently from that distribution at each occurrence. At zero mass choose any minimizing term. Induction from the output shows that the expected visit counts are exactly the $\lambda_v$ by the incoming sum equations, so zero-mass nodes are never reached with positive probability. Every stopped child can contribute a nonzero constant term. Hence the projected point is an average of exponent vectors of minimum terms, proving equality with $\operatorname{Newt}(f_0)$.

Adding the local inequality counts proves the bound. For the applications use the [exponential extension lower bounds of Rothvoß](https://arxiv.org/abs/1311.2369) for perfect matchings and tours, summing opposite directions to forget orientation if necessary. Taking all weights equal to one handles the homogeneous targets even if higher-degree terms are present in the circuit output.

## 4. Adding arbitrary monotone witness sums

One may also allow gates for arbitrary families in $\mathrm{mVNP}$, charging each call the size of its monotone witness circuit in addition to the previous costs. Here the oracle is evaluated at its own list of input polynomials, which can be outputs of other oracle gates.

Indeed if $H(X)=\sum_{e\in\{0,1\}^l}g(X,e)$ with $g$ monotone, the support of $H$ equals that of $g(X,\mathbf 1)$ by coefficientwise monotonicity and inclusion of the all-ones summand. This is [Yehudayoff's support observation, also discussed here](https://arxiv.org/pdf/1903.01630#page=4). Replacing each call by this latter circuit preserves support after arbitrary nonnegative substitutions, because support of a sum is union and support of a product is the set of exponent sums. These rules apply to all the other gates by expansion. Thus every node above the replacement retains its support, and hence so does the minimum-degree part of the final output. The theorem now applies with the indicated cost.

In particular, the Hamiltonian cycle family cannot belong to $\mathrm{mVNP}$, a membership issue mentioned next to [Question 5.5](https://arxiv.org/pdf/1510.08417#page=10). More generally no combination of polynomially many polynomial-size calls to the cut, permanent and monotone witness families suffices even to obtain its support in lowest degree. The [complete family for monotone witness sums](Positive.md) is therefore complete for a strictly smaller class than nonnegative VNP.
