# Tensor rank under simultaneous alternating symmetry

A tensor on fixed-size subsets of an $n$-element set may assign an arbitrary field value to each possible Venn diagram. Its rank, up to constant factors, is the largest rank among a finite list of hypergraph tensors selected by a change of basis on partitions. The same list works for asymptotic rank. In three modes the exponent is a maximum of rectangular matrix multiplication exponents shifted by integers.

More generally, the mode bases can be arbitrary permutation sets for $A_n$ of polynomial size. With boundedly many orbits in each mode, there are only finitely many possible exponents at fixed arity and size bound, in the precise sense of Theorem 2 below. With unlimited orbit counts we obtain a two-way reduction retaining tensors of coefficients on the orbit labels. The number of copies in the reduction is independent of the number of orbits.

The motivating case is the disjoint-triples theorem of [G. V. Sumukha Bharadwaj](https://hexagonmath.org/pdf/2612.10952v2), especially Section 4. We use the partition change of basis familiar from [Benkart and Halverson](https://arxiv.org/abs/1709.07751), the small-index support argument as in [Ganz, Section 4](https://hexagonmath.org/pdf/2612.09928v1), and the graph tensor perspective of [Christandl, Vrana and Zuiddam](https://arxiv.org/abs/1609.07476). The step that provides a converse for general weights is an isolation argument with disjoint pools of indices. It requires no division by orbit sizes.

## 1. The comparison

Fix a field $F$, arity $r\ge2$, and integer $k\ge1$. Let $T$ have entries on $\Omega_1\times\cdots\times\Omega_r$ with $|\Omega_i|\le n^k$. The group $A_n$ acts on each $\Omega_i$, and simultaneous action on the indices leaves every entry unchanged. All statements below hold for sufficiently large $n$ depending only on $r,k$.

Write $U\preceq V$ when independent linear maps in the modes take $V$ to $U$. Use $\oplus$ for direct sum across all modes and $\boxtimes$ for modewise tensor product. Write $q\cdot V$ for $q$ direct-sum copies. A sum of $q$ linear images of $V$ in the same format is a restriction of $q\cdot V$, by adding the output maps on the separate summands of each mode. Scalars can be absorbed in one mode.

### Passing to slots

For each orbit in each mode choose a representative $\alpha$. The stabilizer has index at most $n^k<\binom n{k+1}$. By [Dixon and Mortimer, Theorem 5.2A](https://doi.org/10.1007/978-1-4612-0731-3) with parameter $k+1$, there is a set of at most $k$ letters whose pointwise alternating stabilizer fixes $\alpha$. The two-block exception has exponentially large index here and the bounded-degree exceptions are excluded by large $n$. Choose an ordering on that set. For its size $s$, the orbit is therefore an equivariant image of the ordered injections of $s$ slots into $[n]$. The map sends an injection to the translate of $\alpha$ by any even extension, which exists since at least two letters are free.

Pull back the entries on each orbit to these injections. This repeats coordinates in each mode, a linear operation reversible on the given tensor by choosing one preimage per coordinate. Thus the pulled-back tensor and $T$ restrict to one another. For bases consisting of fixed-size subsets one can simply use the map forgetting order.

Fix the list $\mathbf s=(s_1,\ldots,s_r)$ of slot counts in the modes. Let $\mathcal O_i(s_i)$ be the set of orbit labels of that size. For this part of the array there are $l=\sum_i s_i$ distinct slot positions, each marked by its mode. Call a partition admissible if each block uses at most one position of any mode. A tuple of injections defines its exact equality partition on the slots. All tuples with the same such partition are in one orbit on the injection indices, since any bijection of the used letters extends evenly when $n\ge l+2$.

Consequently each admissible partition $\rho$ has a value tensor $B_{\mathbf s,\rho}$ indexed by the orbit labels in $\prod_i\mathcal O_i(s_i)$. Define coefficient tensors by the triangular relations

$$
 B_{\mathbf s,\rho}=\sum_{\pi\le\rho} C_{\mathbf s,\pi},
$$

where $\pi\le\rho$ means that $\pi$ refines $\rho$. All diagonal entries of the change of basis are one. Empty formats are omitted.

On unrestricted slot assignments from $[m]$ define $G_\pi(m)$ to have entry one precisely when the indices within every block of $\pi$ agree, with no condition between blocks. It is the hypergraph tensor with one independent equality edge per block, incident with the modes using that block. A singleton contributes only an all-ones vector. With no slots the tensor is scalar one in one-dimensional modes.

**Theorem 1.** Put

$$
 Z_n=\bigoplus_{\mathbf s,\pi} C_{\mathbf s,\pi}\boxtimes G_\pi(n).
$$

There exists an integer $D=D(r,k)$ such that

$$
 T\preceq Z_n,\qquad Z_n\preceq D\cdot T .
$$

The same two inequalities hold after taking the modewise product of both sides with any auxiliary tensor of the same arity.

**Proof.** In the forward direction restrict the slot indices to injections, route each summand into its prescribed slot-count format and sum. For an exact pattern $\rho$ this adds exactly the terms $\pi\le\rho$. The result is the pullback, which projects onto $T$.

For the reverse direction fix $\mathbf s,\pi$ and let $m=\lfloor n/\max(1,l)\rfloor$. For each refinement $\sigma\le\pi$, allocate disjoint pools of $m$ letters to the blocks of $\sigma$, using one common numbering by $[m]$ inside each pool. In every mode allow *all* slot assignments in $[m]$ and replace each slot value by the corresponding letter of its pool. The resulting tuple in each mode is automatically injective. Pulling back on these indices is a restriction of $T$ and gives a tensor $Y_\sigma$ in the same format for every $\sigma$. We have

$$
 Y_\sigma=\sum_{\tau\le\sigma} C_{\mathbf s,\tau}\boxtimes G_\tau(m).
$$

Indeed equality constraints crossing pools cannot hold, while those inside a pool are exactly equality of the displayed indices. Möbius inversion on the refinement interval now isolates $C_{\mathbf s,\pi}\boxtimes G_\pi(m)$ as a linear combination of the $Y_\sigma$. This uses at most the number of partitions of $l$ slots as copies of $T$.

Finally partition $[n]$ into at most $2\max(1,l)$ pieces of size at most $m$. For each block of $\pi$ choose one piece, independently across blocks. Restrict its index to as many coordinates of $[m]$ as the piece contains and send them to the chosen piece on every incident slot. These operations act separately in each mode and preserve the coefficient indices. Summing over the choices gives $C_{\mathbf s,\pi}\boxtimes G_\pi(n)$ exactly once on each allowed assignment. All copy costs are bounded in terms of $r,k$, even after adding all the formats and partitions. Modewise products preserve restrictions and distribute over direct sums, giving the last assertion. $\square$


## 2. Rank consequences

Write $R$ for rank over $F$ and $\widetilde R(U)=\lim_{j\to\infty}R(U^{\boxtimes j})^{1/j}$ for asymptotic rank, with existence by submultiplicativity. For either parameter $P$ one has

$$
 P(T)\asymp_{r,k}\max_{\mathbf s,\pi}
 P(C_{\mathbf s,\pi}\boxtimes G_\pi(n)).
$$

The same comparison holds for geometric border rank over the algebraic closure. Indeed all these parameters are monotone under restriction and subadditive on direct sums. For border rank the latter follows by applying direct sum to the product of two rank loci and taking closures. For asymptotic rank, for every $\varepsilon>0$ all powers of $U$ have ranks bounded by $K_\varepsilon(\widetilde R(U)+\varepsilon)^j$, including power zero with rank one. Expand the power of $U\oplus V$ into direct summands, apply these bounds to both factors and use the binomial theorem. Taking roots and then letting $\varepsilon$ decrease to zero gives the claimed subadditivity. These facts and the restriction of a direct sum onto each summand prove the comparison.

**Theorem 2.** Assume at most $b$ orbits per mode for a fixed $b$. For each admissible $\pi$ put

$$
 \lambda_\pi=\log_2\widetilde R(G_\pi(2)).
$$

Then on nonzero instances

$$
 \log_n R(T)=
 \max_{C_{\mathbf s,\pi}\ne0}\lambda_\pi+o(1),
 \qquad
 \log_n\widetilde R(T)=
 \max_{C_{\mathbf s,\pi}\ne0}\lambda_\pi+o(1).
$$

The errors tend to zero uniformly over the entries and choices of actions at fixed $F,r,k,b$. In particular, oscillation of the active set is allowed, and every subsequential exponent belongs to the same finite list.

**Proof.** A nonzero coefficient tensor in these formats contains a nonzero scalar by coordinate restriction and has rank at most $b^r$. Its contribution changes either rank by at most a constant factor. Now $G_\pi(2^j)$ is isomorphic to $G_\pi(2)^{\boxtimes j}$ by binary coordinates. Its ordinary rank is $2^{j\lambda_\pi+o(j)}$ and its asymptotic rank is exactly $2^{j\lambda_\pi}$ by the power law. Both ranks are monotone in the alphabet size by coordinate restriction. Sandwiching between consecutive powers of two proves the formulas, uniformly because only finitely many partitions are present. $\square$

Conversely every listed $\lambda_\pi$ occurs with just **one orbit in each mode**. Take $G_\pi(n)$ restricted in each mode to injections of its slots. Each such index set is transitive under $A_n$ for large $n$, including the singleton for zero slots. The exact-pattern value is one precisely for $\rho\ge\pi$. Thus the only active coefficient is $C_\pi=1$, and the theorem gives exactly the stated exponent over any field.

## 3. Explicit evaluation for three modes

Suppose $\pi$ has $a,b,c$ pair blocks of respective types $12,23,31$ and $d$ triple blocks. After discarding singleton vectors, its tensor is

$$
 G_\pi(n)\simeq I_{n^d}\boxtimes
 \langle n^a,n^b,n^c\rangle,
$$

up to a permutation of the modes, where $I_t$ denotes the diagonal tensor of length $t$ and the brackets denote rectangular matrix multiplication. Indeed the three pair indices give precisely the three shared indices in a matrix product paired against a third matrix. The triple indices select independent copies. Therefore

$$
 \lambda_\pi=d+\omega_F(a,b,c).
$$

Here $\omega_F(a,b,c)$ is the rank exponent of this rectangular family, equivalently the base-two logarithm of the asymptotic rank of the indicated matrix tensor at $n=2$ by the same power argument.

For completeness the diagonal factor is exact for asymptotic rank in any arity at least two. Let $U\ne0$ and $h=R(t\cdot U)$. Then $h\ge t$ by restriction to a diagonal tensor and flattening. Grouping a decomposition of $U^{\boxtimes (j-1)}$ into batches of at most $t$ simple terms shows

$$
 R(U^{\boxtimes j})
 \le h\left\lceil R(U^{\boxtimes(j-1)})/t\right\rceil.
$$

Indeed each batch tensored modewise with $U$ is a restriction of $t\cdot U$. Iterating the affine bound with multiplier $h/t\ge1$ gives $\widetilde R(U)\le h/t$. Apply this inequality with $U^{\boxtimes m}$ and $t^m$, take $m$-th roots, and use $(t\cdot U)^{\boxtimes m}\simeq t^m\cdot U^{\boxtimes m}$. This proves $\widetilde R(t\cdot U)\ge t\widetilde R(U)$, with equality by subadditivity. No additivity of ordinary rank for direct sums is assumed.

### A dichotomy on pairs

Consider arbitrary weights on Venn diagrams of three two-element sets. Use slots $(1,2)$ in each mode. The only pattern of exponent potentially above two consists of one pair block of each type. In fact a triple block leaves at most one slot per mode and hence at most one further nonsingleton block. Without triple blocks, three pair blocks require the triangle.

On the triangle take the alternating sum of the eight values obtained by retaining or deleting its three pair constraints, using exact patterns and assigning sign $(-1)^{3-j}$ for $j$ retained pairs. All triangles give the same scalar by slot symmetry. If it is nonzero the rank exponent equals $\omega_F(1,1,1)$. If it vanishes the ordinary rank is $O(n^2)$, and the largest remaining number of nonsingleton blocks with nonzero coefficient gives the exponent exactly for nonzero arrays. For the last assertion any two pair edges admit a bipartition crossing both. A triple and a pair also admit such a cut, as do two triple edges. Flattening across the cut gives rank $n^2$, matching the elementary decomposition. The same argument covers one or zero edges.

### Disjointness at every arity

For pairwise disjoint sets the only nonzero exact-pattern value is one at the discrete partition. The coefficient of $\pi$ is consequently

$$
 \prod_{D\in\pi} (-1)^{|D|-1}(|D|-1)! .
$$

Indeed summing the formula over refinements factors over blocks. On one block this is the sum of permutation signs grouped by cycle partition, which is zero for size greater than one and one for a singleton. Thus in characteristic $p$ the active hypergraphs have precisely the block bound $|D|\le p$, and in characteristic zero all are active. This recovers the characteristic-two deletion of triple blocks in the three-mode disjointness problem. In higher arity it gives an exact maximum over hypergraphs with the prescribed degree bounds, without evaluating unknown individual graph exponents.

For example, with $2u$ modes of equal set size $k$, the ordinary and asymptotic ranks are both $\Theta(n^{uk})$ over every field. There can be at most $uk$ nonsingleton blocks, giving the upper bound. Pair up the modes and use $k$ parallel pair blocks on each matched pair. This coefficient survives in every characteristic, and the flattening separating the matched endpoints has rank $n^{uk}$. More generally if the mode sizes admit a split into two groups of equal total size, the same exact power with exponent half the total holds by matching slots across that split.

These conclusions concern ordinary tensor decompositions and their powers. They impose no equivariance on the decompositions. For unbounded orbit multiplicities the coefficient tensors in Theorem 1 cannot in general be discarded, as is already seen when the whole group acts trivially.

