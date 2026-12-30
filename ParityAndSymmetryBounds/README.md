# Unconditional results for lattice parity, Sylow thresholds and interpolation

Seven informal mathematical proofs developed and reviewed by AI agents. No formal verification or priority claim is made. The unrestricted questions about unambiguous verification, interpolation and SAT-oracle hardness remain open here.

## Lattice-point parity

[Normalized maximal minors](Volume.md) give a sufficient condition in unbounded dimension and rank. For a bounded nonnegative fiber $Ax=b$, strip the largest common power of two from each nonzero column. Divide the sum of the absolute maximal minors in independent rows by their gcd. The exact count takes polynomial time in this ratio and the input length. For parity, first discard repeated normalized columns **when computing the ratio**. In the count itself their multiplicities are handled by binary carries.

[Integral simplices](Simplices.md) exhibit a sharp change. Exact counting is polynomial for powers of two with repetitions and more generally when the odd parts have a fixed number of polynomially bounded digits in a common power-of-two base. With distinct powers of two and a single additional odd weight, parity is already $\oplus\mathsf P$-complete at the least integral height. On the hard family the height equals half the least parity period. Every even dilation has odd count, while every fixed odd dilation retains hardness.

## Automorphism orders

Let $H=L(B)$, where $B$ is simple bipartite with left degree $d\ge3$ and right degree 2. Suppressing the right vertices gives a loopless multigraph $M$ on $n$ left vertices with pair multiplicities $m_{uv}$. The triangle edges of $H$ recover the left incidence cliques. The remaining matching edges record the multiplicities. Write $\Gamma$ for the group of multiplicity-preserving vertex permutations of $M$. Independent bundle bijections give

$$
v_p(|\operatorname{Aut}(H)|)=F+v_p(|\Gamma|),\qquad
F=\sum_{u<v}v_p(m_{uv}!).
$$

All the results below allow $d$ to grow.

* [Near the maximum](Deficit.md) the threshold test is deterministic polynomial time at $e=F+U$ for **every** prime, where $U=\sum_C v_p(|C|!)$ for any available vertex partition into individually invariant classes. The one-class choice gives $U=v_p(n!)$, so all thresholds are decidable in polynomial time when $p>n/2$. At $e=F+U-r$ the algorithm is fixed-parameter tractable in $p$ and $r$.
* [Small invariant classes](Cells.md) give all thresholds in polynomial time if each refined class has size less than $2p$ and none has size $p$. The proof also covers specified interactions between size-$p$ classes, including all cases under the size bound when $p-1$ is a power of two.
* [Unambiguous certificates](Certificates.md) give exactly one certificate for the correct answer under explicit action bounds and a connectivity promise on the Sylow subgroups. A connected family satisfies the hypotheses despite having superpolynomially many Sylow subgroups of $\Gamma$. The proof also counts accepting certificates when the bounds hold without the connectivity promise.

## Ordered interpolation and circuit lower bounds

[Quadratic characters](Interpolation.md) give a polynomial-time separator, hence an $\mathrm{FO}(\mathrm{LFP})$ interpolant on finite ordered encodings, for a pair of individually NP-complete classes. The proof locates the union of the supports of all sparse vectors in an implicitly represented linear space. It applies to any pair with the stated witness conditions.

The proof for [circuits on linear projections](OracleCircuits.md) gives one language in $\mathsf E$ with exponential lower bounds for unions of intersections of any fixed number of SAT-oracle predicates, each receiving a linear projection that omits a fixed positive fraction of the dimensions. The maps can differ and overlap. A further result treats unbounded depth with a restriction on shared linear information. These bounds concern restricted circuit models. The constructed functions themselves belong to $\mathsf P$.
