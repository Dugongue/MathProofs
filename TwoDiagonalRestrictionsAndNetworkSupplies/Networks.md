# Graph supplies and labeled direct sums

Use the [comparison conventions](Duality.md). A wire of dimension $d$ is $\sum_{i=1}^d e_i\otimes e_i$. A graph supply is a product of independent wires grouped at the vertices, allowing arbitrary helper vertices. Its capacity on edge $e$ is $\log_2 d_e$. Write $c(C)$ for the sum across a cut $C$. The target consists of two wires on distinct pairs $aa',bb'$ with demands $r_1,r_2$ equal to their log dimensions. Let $r(C)$ be the sum of demands separated. All other target legs have dimension one.

## 1. Independent wires

**Theorem 1.** For every fixed precision $c_0>r_1+r_2$, the two-error and exact copy exponents both equal
$$
              \max_C (r(C)-c(C))_+ .
$$
In particular (QX) holds for arbitrary graph supplies. This formula includes disconnected graphs.

**Necessity.** For every cut of positive demand, restrict the target flattening at power $n$ to a permutation of an identity of order $D=2^{nr(C)}$, fixing the other labels. For any sequence of bounded copy rate, local height bounds give the image and the large error entry bounds $2^{O(n)}$. The determinant of $I-G$ is an odd integer. If the image matrix has rank $R$, all but the largest $R$ singular values of $I-G$ are at most $D2^{-c_0 n}$ by the small error, and the others at most $2^{O(n)}$. Their product is at least one. Thus $R\ge\delta D$ for a fixed $\delta>0$. This is bounded above by $J2^{nc(C)}$, giving the stated lower bound. For the other direction of the comparison of costs, fixed exact blocks may be rescaled by dyadic approximations after clearing denominators, as in the [star argument](../TensorProductsArithmeticAndFrobeniusOnPlaneSchemes/Stars.md).

**Routing.** We recall the fractional two-commodity cut criterion of T. C. Hu, [Multi-commodity network flows](https://doi.org/10.1287/opre.11.3.344). Here is a proof. By linear programming duality for nonnegative weights on simple paths, feasibility is equivalent to
$$
 r_1 d(a,a')+r_2 d(b,b')\le \sum_e c_e l_e
$$
for every nonnegative edge length vector $l$, with shortest-path distance $d$. Indeed a separating nonnegative vector of edge prices tests the minimum total cost of the two routings without capacities. Add missing edges of capacity zero first so distances are finite. Map a vertex to $(d(a,v),d(b,v))$. Sup distances contract and the two demanded pair distances are preserved. Applying $(s,t)\mapsto((s+t)/2,(s-t)/2)$ converts the sup metric to sum distance. Each coordinate distance is a nonnegative combination of level cuts, so the cut inequalities give the dual inequality.

**Paying for deficient cuts.** Let $d_1,d_2,d_{12}$ be the maximum positive parts of the deficiencies $r(C)-c(C)$ among cuts separating respectively only pair one, only pair two, or both. If $d_1,d_2>0$, the symmetric difference of their maximizing cuts separates both pairs and has capacity at most the sum of the two capacities. Thus $d_{12}\ge d_1+d_2$. Consequently
$$
 H=\max(d_1,d_2,d_{12})=\max(d_1+d_2,d_{12}).
$$
Choose $0\le h_i\le r_i$ with $h_i\ge d_i$ and $h_1+h_2=H$, possible since $H\le r_1+r_2$. Use common labels of total rate $H$ to send $h_i$ directly on pair $i$, and route the residual demands by the cut criterion. A common label means a diagonal tensor on all vertices, equivalently the copy index of a direct sum of identical supplies. Factoring the label into two alphabets and forgetting an index at unused vertices creates the requested direct wires.

At block length $n$ round each path's bit count down. Allocate disjoint binary factors of each wire to the paths using it, then contract equality at the internal vertices of each path. Only a bounded number of bits is lost since the graph and path list are fixed. Rounding the two direct allocations upwards and covering these losses costs $2^{nH+O(1)}$ copies. Projecting excessive dimensions completes exact extraction.

## 2. A common distribution

Let the supply be the direct sum of $m$ graph supplies $G_j$ on the same vertices, with **every** leg carrying the summand label. For a distribution $\pi$ on the summands let $c_\pi=\sum_j\pi_j c_j$ and $\mathcal H(\pi)=-\sum_j\pi_j\log_2\pi_j$.

**Proposition.** The exact copy exponent is at most
$$
 \min_\pi \left(\max_C[r(C)-c_\pi(C)]-\mathcal H(\pi)\right)_+ .
$$
In the $n$-th power, keep words of a single type $n_j=n\pi_j+O(1)$. All legs can reorder the factors identically conditional on the word. This produces the product graph with these multiplicities and a common label of size $n!/\prod_j n_j!$, giving $n\mathcal H(\pi)-O(\log n)$ bits by the multinomial estimate. Roundoff of the capacities can be handled by deleting a bounded number of bits from each edge allocation, hence from path flows. Apply Theorem 1 with these free bits. The lost logarithmic number of bits costs only polynomially many copies.

## 3. Two separate converse tests

Call $L$ the terminal split $ab\mid a'b'$ and $R$ the split $ab'\mid a'b$. For each terminal split $B$ define $\mu_B(\pi)$ as the minimum of $c_\pi(C)$ over all cuts inducing $B$. For $B=L,R$, form
$$
 \gamma_B=\min_\pi \max_{A\in\{B,\ \text{four singleton splits}\}}
       \big(r(A)-\mu_A(\pi)-\mathcal H(\pi)\big)_+ .
$$
Here $r(A)$ is well defined by the terminal split alone.

**Theorem 2.** The two-error exponent at precision $c_0>r_1+r_2$ is at least $\max(\gamma_L,\gamma_R)$. If $\mu_L\le\mu_R$ on the entire simplex, or the reverse, the upper and lower formulas agree. More generally equality holds whenever one distribution attains all six inequalities with slack budget $\max(\gamma_L,\gamma_R)$.

**Proof.** Group a power by word types. Before any maps, a type $\pi$ has rank at most $2^{n(\mathcal H(\pi)+\mu_A(\pi))}$ on some extension of split $A$. Output helper legs are one-dimensional, so its image has this upper bound at $A$. If $A$ is a singleton and its image rank has deficit $\delta$ bits per factor from its output dimension, the same deficit holds on either balanced split. Indeed on the side containing that singleton its support lies in the tensor product of its support space and the other terminal's entire output space. For fixed $B$ and $\gamma_B>0$, every type thus loses at least $\gamma_B$ bits per factor at $B$, whether the offending split is $B$ or a singleton. Only polynomially many types occur. Summing over them and over the copies and applying the determinant lower bound at $B$ proves the claim. The other terminal splits have demand zero, proving the equality cases by the proposition. $\square$

**Example.** For any graph $G$, direct sums of arbitrary powers of $G$ have comparable minima since every averaged capacity vector is a scalar multiple of the original one. More generally a fixed orientation of the inequality between the two balanced cut capacities on four vertices suffices for the entire list. With helpers the comparison must concern the minima of the averaged capacities.

One cannot simply identify the two optimizing distributions. For example, take one summand consisting of the two side wires internal to $L$, and another consisting of the two internal to $R$, each wire of log dimension $b>1$. Demand $b$ on each diagonal. Each converse test separately passes by taking the opposite summand. The common distribution would require $2b\le b+1$ by averaging the balanced inequalities. The actual rate in general depends on more than these tests.
