# Simultaneous minimizers of Shannon capacity and exact limits of mixed products

All graphs are finite, simple and nonempty. Write $AB$ for strong product, $A\vee B$ for join, $qA$ for the disjoint union of $q$ copies, and $E_p$ for the edgeless graph of order $p$. All logarithms are binary. Write $\Delta$ for the graph asymptotic spectrum. Its points preserve disjoint sums and strong products, take value one on the singleton, and are monotone for maps preserving distinct nonadjacent pairs. The compact spectrum satisfies

$$
\alpha(A)\le \Theta(A)=\min_{f\in\Delta}f(A)
$$

by [Zuiddam](https://arxiv.org/abs/1807.00169). Compactness also follows directly from the closed axioms in the countable box $1\le f(A)\le |V(A)|$. We use the join rule $f(A\vee B)=\max(f(A),f(B))$ and interpolation of logarithmic probabilistic refinements from [Vrana, §§3–4](https://arxiv.org/abs/1903.01857). The fractional Haemers bounds over prime fields are spectral points by [Bukh and Cox](https://arxiv.org/abs/1802.00476) and Zuiddam.

## Main results

There is one computable list of graphs $H_j$ with positive integer normalizations $b_j=\Theta(H_j)=\alpha(H_j)$, indexed by $j\ge1$, having both properties below.

1. Given any uniformly left-computably enumerable sequence $u_j\in[1,2]$, there is a computable sequence of graphs $T_n$ with $T_{n+1}$ a strong product of $T_n$ with another graph and with known integer $\alpha(T_n)=\Theta(T_n)$. For every finitely supported sequence of nonnegative integers $m_j$,

$$
\lim_{n\to\infty}
\frac{\Theta(T_n\prod_j H_j^{m_j})}
{\alpha(T_n)\prod_j b_j^{m_j}}
=\prod_j u_j^{m_j}.
$$

For $n$ covering the support and all multiplicities the numerator already equals its independence number. Every mixed product of the $T_n$ alone has multiplicative independence number and capacity.

2. Given a nonempty effectively closed convex subset $C$ of the Hilbert cube $[0,1]^{\mathbb N}$, a computable sequence with the same nesting and individual sharpness can be chosen so that

$$
\left\{\left(\log\frac{f(H_j)}{b_j}\right)_{j\ge1}:
 f\in\Delta,\ f(T_n)=\Theta(T_n)\ \text{for all }n\right\}=C.
$$

The same image holds on restricting to points minimal for pointwise order on the whole spectrum. Every finite prefix has a common minimizing point obtained by interpolating finitely many prime-field fractional Haemers bounds, uniformly upper semicomputable on finite graphs. There are examples where **no** common minimizing point for the full sequence is uniformly upper or uniformly lower semicomputable.

In particular any right-computably enumerable $x\in[0,1]$ occurs as the maximum of $\log(f(H_1)/b_1)$ over a computably specified set of common minimizers. Take $C=[0,x]\times[0,1]\times\cdots$. These are statements about a sequence of finite graphs and a set of spectral points. They do not produce a noncomputable fractional Haemers bound or Shannon capacity of a single graph.

## 1. Independent coordinates from prime-field bounds

We use the complementary pairs in [Ganz, Universal inequalities for zero-error codes, Shannon capacity and field bounds, §8.2 and §8.3](https://hexagonmath.org/pdf/2612.03090v1). For distinct sufficiently large primes $p_j\equiv1\bmod4$ they give complementary vertex-transitive graphs $G_j,H_j$ on $t_j$ vertices with independent sets of sizes $a_j,b_j$ respectively. The first has a scalar fitting matrix of rank at most $a_j$ over $\mathbb F_{p_j}$ and the second one of rank at most $b_j$ over any other odd prime field. The parameters are

$$
N_j=4p_j^2,\quad t_j=2^{N_j-2},\quad b_j=N_j,\quad
a_j=\sum_{\substack{0\le i\le p_j^2-1\\i\ {\rm even}}}\binom{N_j}{i}.
$$

In particular $D_j=\log(t_j/(a_jb_j))$ tends to infinity along the available primes. Choose these effectively so that $D_j>2^{j+1}$, reserving the prime three.

For every spectral point, the diagonal code and the translates of independent sets in complementary graphs give

$$
f(G_j)f(H_j)\ge t_j,\qquad
f(G_j)\le t_j/b_j,\qquad f(H_j)\le t_j/a_j .
$$

Indeed the fractional clique cover dominates every spectral point, as follows by covering powers with products of cliques. A fractional cover of total weight $w$ gives a random clique containing each vertex with probability at least $1/w$. Taking $\lceil w^n(1+n\ln |V|)\rceil$ independent product cliques covers the power with positive probability by the union bound. A clique cover induces a map preserving distinct nonedges to the edgeless graph on its labels, and taking roots gives the claim. Transitivity supplies fractional covers by translates at the displayed costs.

Write $h_p$ for the prime-field fractional Haemers bound. The preceding inequalities and scalar fits force equality in the product for every odd $p$, with

$$
\log(h_p(H_j)/b_j)=D_j\,{\bf1}_{p=p_j}.
$$

For any $x\in[0,1]^{\mathbb N}$ and any finite index set $I$, interpolate $h_{p_j}$ with weights $x_j/D_j$ for $j\in I$, placing the remaining weight on $h_3$. The weights sum to one after this addition since $\sum_j1/D_j<1$. Vrana's interpolation takes a weighted sum of logarithmic probabilistic refinements and maximizes it over vertex laws. Thus its value on any graph is at most the weighted geometric mean of the input values. The upper bounds on a complementary pair multiply to $t_j$, so the product inequality forces both to be sharp. Compactness over finite sets $I$ gives a point satisfying simultaneously

$$
 f(H_j)=b_j2^{x_j},\qquad f(G_j)=(t_j/b_j)2^{-x_j}\qquad(j\ge1). \tag{1}
$$

This passes from finite-dimensional profiles to countably many independently specifiable coordinates.

## 2. Enforcing a convex set by sharp products

First include $G_jH_j$ for every $j$ as factors, with target value $t_j$ and the diagonal independent set. For points meeting those targets put $x_j=\log(f(H_j)/b_j)$. Then (1) holds and $x_j\ge0$. To impose a rational finite-coordinate inequality, clear denominators and write it as $\sum_j v_j x_j\le d$ with integers $v_j,d$. Use the graph

$$
 A=\prod_{v_j>0} H_j^{v_j}\prod_{v_j<0} G_j^{-v_j}.
$$

Empty products are singletons. By (1), $f(A)=c\,2^{\sum_j v_jx_j}$ with $c$ positive rational. Write $c2^d=p/q$ in positive integers. Add the factor $(qA)\vee E_p$ with target $p$. Its target is attained precisely under the inequality, by the join rule, and it contains an independent set of size $p$. Include $x_j\le1$ for every $j$.

Here effectively closed means the complement in the cube is a computably enumerable union of rational open cylinders. Enumerate all finite-coordinate closed rational half-spaces containing $C$ **strictly** by testing whether the complement cylinders together with the strict half-space cover the cube. A finite subcover is recognizable by rational linear feasibility on the finitely many coordinates involved. This enumerates enough inequalities. A point outside $C$ has a finite projection outside the corresponding compact convex projection, by a cylinder neighborhood missing $C$. Strict separation there admits rational coefficients with a rational threshold. Thus the intersection within the cube is exactly $C$.

At stage $n$ include the first $n$ pairs and box bounds and the inequalities reported through stage $n$, keeping previous factors. Call the product $T_n$ and the product of the targets $L_n$. Independent sets give $\alpha(T_n)\ge L_n$. Every $x\in C$ supplies a point by (1) giving value $L_n$ simultaneously for all $n$. Hence $\alpha(T_n)=\Theta(T_n)=L_n$. Equality at every stage forces equality on each factor since each target is a lower bound. This proves the stated image. Given a realizing point, minimize a strictly increasing continuous functional such as $\sum_i2^{-i} f(A_i)/|V(A_i)|$ below it, enumerating all graphs $A_i$. The resulting point is minimal globally, retains every target, and retains both coordinates of each tight pair.

For a finite prefix, choose a rational feasible vector on its finite set of used coordinates by rational linear feasibility, imposing the cube bounds throughout. Section 1 gives an interpolant with computable weights. We justify its uniform upper semicomputability. Each input $h_p$ admits upper approximation by enumerating finite fitting matrices with identity diagonal blocks. For a graph $A$ of order $s$ and a rational vertex law $P$ of denominator $m$, let $B_n$ be the induced subgraph of $A^n$ on type $P$ for multiples $n$ of $m$. For each input point $h$ its log refinement satisfies

$$
\frac{\log h(B_n)}n\le F_h(A,P)
\le \frac{\log h(B_n)+s\log(n+1)}n .
$$

The first inequality is [Vrana, Proposition 3.3](https://arxiv.org/abs/1903.01857). For the second, inside the type class of length $kn$ the product of $k$ length-$n$ type classes has relative size at least $(n+1)^{-ks}$ by the multinomial type bounds. Random coordinate permutations cover the full type class by at most $\lceil(n+1)^{ks}(1+kn\ln s)\rceil$ translates, by the same union bound. Assign vertices to translates, giving a nonedge-preserving map into that many disjoint copies of $B_n^k$. Divide logarithms by $kn$ and let $k$ tend to infinity. Hence refinements on rational laws are uniformly upper semicomputable. The effective uniform modulus in Vrana's Proposition 3.3(iv) allows maximization of the weighted sum using finite rational nets and vanishing error, proving the assertion. Singletons can be handled directly.

## 3. A path in a binary tree from any common minimizer

For any infinite computable binary tree closed under prefixes use coordinates $x_\sigma$ indexed by finite binary strings. Impose

$$
x_{\varnothing}=1,\qquad x_{\sigma0}+x_{\sigma1}=x_\sigma,\qquad
x_\sigma=0\quad\text{off the tree}.
$$

The resulting effectively closed convex set is nonempty by taking a point mass on any infinite path. From any common minimizer one can read a path by starting at the root and finding a child of positive mass at each step. Uniform lower approximations to $f(H_j)$ suffice, and uniform upper approximations to $f(G_j)$ also suffice by (1).

For concreteness take the tree of strings $\sigma$ such that for each $e<|\sigma|$, if binary-valued program $e$ on input $e$ has halted within $|\sigma|$ steps with bit $b$, then $\sigma(e)\ne b$. This tree is computable and has nodes at every depth. No computable path exists by applying its own program index. This proves the last assertion of result 2, excluding in particular every individual prime-field and rational fractional Haemers bound as a simultaneous minimizer in this example.

Conversely choosing a common minimizer for any computable graph sequence with known computable target values and a promised common minimizer reduces to finding a path through an infinite computable binary tree. Encode each normalized coordinate $f(A_i)/|V(A_i)|$ by binary digits using a computable pairing of indices and digit positions. Violations of the spectral axioms and target equalities are enumerable open conditions, since strict violations have finite precision witnesses. Forbid each enumerated bad cylinder at every depth by which the cylinder has been reported and its bits specified. This gives a computable prefix tree with exactly the desired paths. Thus the two selection tasks reduce uniformly to one another, even when the graph instances in the forward construction have explicit optimal one-letter codes.

## 4. Actual Shannon capacities of mixed products

For the sequences in §2 and any graph $A$,

$$
\lim_n\frac{\Theta(AT_n)}{L_n}
=\min\{f(A): f\in\Delta,\ f(T_i)=L_i\ \forall i\}, \tag{2}
$$

provided every earlier factor is repeated unboundedly often. This is achieved by multiplying the stage products successively, keeping the same common minimizers and updating $L_n$ multiplicatively. Indeed the ratios are nondecreasing by supermultiplicativity and bounded above by the right side. Choose spectral minimizers of $AT_n$ and pass to a convergent subsequence. Any strict excess on a fixed factor at the limit would force the normalized product values to diverge by repetition, since every other normalized factor is at least one. Thus the limit point is a common minimizer, and the ratios dominate the values of $A$ at the chosen points. This proves (2).

For result 1 a direct construction gives exact one-letter witnesses as well. Let rational $u_{j,n}\in[1,2]$ increase weakly to $u_j$ uniformly in the indices in the sense of a computable double sequence, without requiring a convergence modulus. At stage $n$ append $n$ copies for each $j\le n$ of the factor

$$
 J_{j,n}=(qG_j)\vee E_p,\qquad p/q=t_j/(b_j u_{j,n}).
$$

Use positive integers $p,q$ depending on $j,n$. Let $T_n$ be the cumulative product and $L_n$ the product of all the associated $p$ values with multiplicity. The point (1) with $x_j=\log u_{j,n}$ for $j\le n$ and zero elsewhere gives every factor so far its target $p$. Together with the independent sets in the edgeless parts this proves $\Theta(T_n)=\alpha(T_n)=L_n$. The same argument with $x_j=\log u_j$ handles every mixed product of the $T_n$.

Use a different fresh copy of $J_{j,n}$ for each requested $H_j$ when the support and multiplicities are covered. In $H_jJ_{j,n}$ use $q$ diagonal codes, one in each disjoint copy of $G_j$, of total size $qt_j=p b_j u_{j,n}$. In the unused factors take the edgeless parts. This meets the spectral upper bound from the stage-$n$ point exactly, proving

$$
\alpha\left(T_n\prod_j H_j^{m_j}\right)
=\Theta\left(T_n\prod_j H_j^{m_j}\right)
=L_n\prod_j(b_j u_{j,n})^{m_j}.
$$

Taking limits finishes the proof. The noncomputability possible here lies in the limit over growing auxiliary products. All of these finite-stage code sizes are explicit.

## 5. Recovering the lower envelope beneath a fractional Haemers bound

For any spectral point $h$, including any fixed fractional Haemers bound, there is an exact operational formula

$$
\min_{f\in\Delta,\ f\le h} f(A)
=\sup_T\frac{\Theta(AT)}{h(T)}
=\sup_{T,\ k\ge1}\left(\frac{\alpha(A^k T)}{h(T)}\right)^{1/k}. \tag{3}
$$

Here order is pointwise on all finite graphs, and auxiliaries $T$ range over nonempty finite graphs. Moreover both suprema may restrict $T$ to products of joins $(qB)\vee E_p$ with positive integers $p,q$ and $h(B)<p/q$. On these auxiliaries $h(T)=\alpha(T)=\Theta(T)$ is just the product of the displayed integers $p$.

Indeed any $f\le h$ bounds the right sides from above by multiplicativity. Conversely use all the displayed joins as factors, repeating each unboundedly often. A point meets all their targets precisely if $f\le h$, by density of rational thresholds. Formula (2), whose proof only uses repetition, simultaneous sharpness and compactness, gives the first supremum even under the restriction. Taking strong powers of $AT$ and using $T^k$ as auxiliary in the second supremum proves the remaining equality.

For uniformly upper semicomputable $h$ the restricted factors can be enumerated, and (3) computes the lower envelope from below by finite independent sets. Consequently **every uniformly upper semicomputable minimal spectral point is uniformly computable**. More locally, the same two-sided approximation works on any promised class of graphs where all spectral points below $h$ agree with it. This applies directly to the rational fractional Haemers bound on such a class, since finite rational fitting witnesses can be enumerated. The local hypothesis is substantive. Formula (3) recovers the minimum below $h$ even when there is no justification for identifying that minimum with $h$ itself.
