# A universal upper semicomputable spectral point near the rational fractional Haemers bound

A graph spectral point is normalized at the singleton, additive under disjoint union, multiplicative under strong product and monotone under vertex maps preserving distinct nonadjacent pairs. Write $h_k$ for the fractional Haemers bound over a field $k$ and $\vartheta$ for the Lovász number. All graphs in the formulas are nonempty and finite. Logarithms are binary.

**Theorem.** For each positive rational $\epsilon$ there is a single uniformly upper semicomputable spectral point $f$ with
$$
 \left|\log f(A)-\log h_{\mathbb Q}(A)\right|
       \le \epsilon\log |V(A)|\qquad\text{for every }A .
$$
There are computable lists of graphs $U_i,J_i$ and positive integers $M_i$ such that the following hold.

* The graphs $U_i$ are vertex-transitive and $f(U_i)=f(J_i)$.
* The numbers $f(J_i)-M_i$ run through **all** right-c.e. reals in $[0,1]$, each infinitely often.
* At every $i\ge1$,
$$
 \min\left\{\vartheta(J_i),\ \inf_{k\ {\rm field}} h_k(J_i)\right\}
       \ge 2^i f(J_i).
$$

In particular a fixed finite graph can have a noncomputable value of this upper bound on Shannon capacity, even when the bound improves on all field bounds by any prescribed factor. The point is constructed by interpolation involving several fields and the fractional clique cover. It is not itself an ordinary fractional Haemers bound over a field. The result does not establish noncomputability of an individual $h_{\mathbb Q}(A)$.

More generally one can prescribe **any** uniformly right-c.e. sequence $x_i\in[0,1]$ as the offsets by choosing $f$. The graphs and integer shifts depend only on $\epsilon$ and the indices. We give a formula by finite upper certificates, with no real constants required in their verification.

## Interpolation with finite certificates

We use the graph spectrum of [Zuiddam](https://arxiv.org/abs/1807.00169), including the fractional Haemers bounds (see [Bukh and Cox](https://arxiv.org/abs/1802.00476)), the Lovász number and the fractional clique cover $c$. Each spectral point dominates the independence number and hence Shannon capacity. Also $c$ dominates every spectral point. Indeed a fractional clique cover of total weight $w$ gives a random clique containing any specified vertex with probability at least $1/w$. In the $n$th strong power, $\lceil w^n(1+n\ln |V|)\rceil$ independent random product cliques cover the vertices with positive probability by the union bound. A clique cover maps the graph to an edgeless graph on the clique labels preserving distinct nonadjacent pairs. Taking $n$th roots gives the claim.

For spectral points $g_l$ and finite probability weights $\lambda_l$, take the point $g$ obtained by averaging their logarithmic probabilistic refinements with those weights, as in [Vrana, Theorems 1.1 and 1.2](https://arxiv.org/abs/1903.01857). Its log value is the maximum over vertex laws of the averaged refinement. On every vertex-transitive graph $B$,
$$
 g(B)=\prod_l g_l(B)^{\lambda_l}.
$$
Indeed by concavity and automorphism invariance the uniform law simultaneously maximizes all refinements.

Let $\mathcal T_n$ partition the $n$th strong power of $A$ into induced graphs on all nonempty word type classes, grouping by the number of occurrences of each vertex. Each class is vertex-transitive under coordinate permutations. Consequently, with $s=|V(A)|$,
$$
 g(A)^n\le \sum_{B\in\mathcal T_n}\prod_l g_l(B)^{\lambda_l}
 \le (n+1)^s g(A)^n . \tag{1}
$$
The first inequality uses the map to the disjoint union of the induced graphs, the second their inclusion in the power. Thus the infimum of the $n$th roots of these sums is exactly $g(A)$.

In particular transferring weight from $c$ to another spectral point decreases $g$ weakly on every graph, by (1). With rational weights and input points $c,h_{\mathbb Q},h_{\mathbb F_p}$ the formula gives uniform upper certificates. For $c$ use rational feasible fractional covers. For $h_k$ use normalized ranks of finite matrices over the given field with identity diagonal blocks of common size $m$ and zero blocks at distinct nonadjacent pairs, dividing rank by $m$. Take upper rational approximations to the resulting algebraic expressions. All such certificates are finite, and for fixed $n$ their infimum is exact for the displayed sum after taking its root.

## Pairs with isolated field dependence

For primes $p\equiv1\bmod4$ put
$$
 N=4p^2,\qquad t=2^{N-2},\qquad b=N,\qquad
 a=\sum_{\substack{0\le j\le p^2-1\\j\ {\rm even}}}\binom Nj,
 \qquad D=\log(t/(ab)).
$$
Use the complementary pair $G,H$ from [Ganz, Universal inequalities for zero-error codes, Shannon capacity and field bounds, Lemma 8.3](https://hexagonmath.org/pdf/2612.03090v1). The vertices are the even binary words of length $N$ modulo complementation. Edges of $G$ are pairs at distance $N/2$, and $H$ is its complement. Translations act transitively. The lemma gives independent sets of sizes $a,b$ respectively and scalar fits of rank at most $a$ for $G$ in characteristic $p$ and at most $b$ for $H$ in every characteristic other than $2,p$, including zero.

For any spectral point $g$ the diagonal independent set gives $g(G)g(H)\ge t$. Translates of the two independent sets give fractional clique covers of the opposite graphs at costs $t/a$ for $H$ and $t/b$ for $G$. In particular
$$
 \begin{aligned}
 h_k(G)&=a,\quad h_k(H)=t/a &&(\operatorname{char}k=p),\\
 h_k(G)&=t/b,\quad h_k(H)=b &&(\operatorname{char}k\ne 2,p),\\
 c(G)&=t/b,\quad c(H)=t/a .
 \end{aligned}
$$
Also $\vartheta(H)=b$ since the sign vectors of chosen representatives divided by $\sqrt N$ are orthogonal on nonedges of $H$ and have squared overlap $1/N$ with the first coordinate vector, in the orthonormal representation formula for theta. Hence $\vartheta(G)=t/b$.

In characteristic two take the matrix on chosen representatives with entry
$$
 1+\binom{\operatorname{dist}(u,v)}2\bmod 2 .
$$
This fits $H$ since $\binom{2p^2}2$ is odd. With $u$ fixed the binomial coefficient modulo two is the second elementary symmetric polynomial of the mismatch indicators $u_j+v_j$. The matrix therefore factors through the list of squarefree monomials in the column variables of degree at most two. Thus $h_k(H)\le 1+N+\binom N2\le N^2$, giving $h_k(G)\ge t/N^2$ in characteristic two.

## Encoding the entire sequence

Fix a rational $0<\delta\le\min(\epsilon,1/4)$ and let $r_i=\delta 2^{-i}$ for $i\ge1$. Choose distinct primes as above with associated subscripted parameters large enough that
$$
 d_i=i+2+\lceil\log N_i\rceil < r_i D_i.
$$
This is effective since $a\le2^{N H_2(1/4)}$ by the binomial bound with binary entropy $H_2(1/4)<1$, and primes congruent to one modulo four are unbounded. The strict test can also be written using integer powers since $r_i$ is rational.

Write $qB$ for the disjoint union of $q$ copies and $\vee$ for graph join. Set
$$
 U_i=b_iG_i,\quad J_i=U_i\vee(a_iH_i),\quad
 M_i=t_i 2^{-d_i},\quad
 w_i=\frac{d_i-\log(1+x_i/M_i)}{D_i}.
$$
Since $D_i\le N_i-2$, the number $M_i$ is a positive integer. The weights satisfy $0<w_i<r_i$ and are uniformly approximable from below by rational numbers, using the given upper approximations to $x_i$.

At stage $s$ choose monotone rational approximations $w_{i,s}\uparrow w_i$, zero for $i>s$. Interpolate with weights
$$
 (1-\delta)\ \text{on }h_{\mathbb Q},\qquad
 w_{i,s}\ \text{on } h_{\mathbb F_{p_i}},\qquad
 \delta-\sum_i w_{i,s}\ \text{on }c .
$$
The resulting spectral points decrease weakly by (1). Their pointwise limit $f$ is spectral by passage to the limit in the axioms. Taking the infimum over stages in (1) gives the promised uniform upper certificates. On a vertex-transitive graph $B$ the log of each interpolant differs from $\log h_{\mathbb Q}(B)$ by at most $\delta\log |V(B)|$, by the geometric mean formula. Applying this to each type graph in (1) and taking roots gives the same bound on every graph $A$, using $|V(B)|\le |V(A)|^n$ and letting $n$ tend to infinity. The bound passes to $f$.

At $G_i$ only the weight $w_i$ reduces the log value from $\log(t_i/b_i)$. Thus
$$
 f(U_i)=t_i 2^{-w_iD_i}=M_i+x_i.
$$
On $H_i$ the total weight outside the rational bound is at most $\delta$, so
$$
 a_i f(H_i)\le a_i b_i 2^{\delta D_i}
 =t_i 2^{-(1-\delta)D_i}<M_i .
$$
The last inequality uses $d_i<r_iD_i<(1-\delta)D_i$. By the join rule for spectral points [Vrana, Section 4](https://arxiv.org/abs/1903.01857), $f(J_i)=f(U_i)$.

On the other hand $\vartheta(J_i)\ge t_i$ by the $U_i$ part, as is $h_k(J_i)$ in characteristic different from $2,p_i$. In characteristic $p_i$ use $a_iH_i$ to get the same lower bound. In characteristic two the $U_i$ part gives at least $t_i/N_i$. All ratios to $f(J_i)$ are therefore at least
$$
 \frac{t_i/N_i}{2M_i}=\frac{2^{d_i-1}}{N_i}\ge 2^i .
$$

To obtain a single universal point, enumerate all programs printing rational numbers, with repetitions. At each stage take the running minimum of one and the outputs so far clipped to $[0,1]$. This supplies a uniformly decreasing approximation covering every right-c.e. real in the interval infinitely often. Noncomputable examples include the sum of $2\cdot3^{-n}$ over positive indices $n$ outside a computably enumerable undecidable set, since the separated ternary digits recover that set. This proves the theorem.

The finite certificates here include a stage in the fixed enumeration. The resulting noncomputability enters through the allowed redistribution of interpolation weights. No step folds those choices into ordinary fitting matrices over a single field.

