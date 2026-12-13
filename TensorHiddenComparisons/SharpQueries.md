# The sharp query exponent for two-sided tensor comparisons

Fix a finite field $k=\mathbf F_q$, $q>2$. We use the oracle model of [Two-sided tensor comparisons with arbitrarily permuted copies](../TensorSearchAndDeterminants/SpecialReduction.md), Sections 1 and 2. The source $T\in(k^n)^{\otimes3}$ is known and its stabilizer consists precisely of scalar triples of product one. A hidden tensor $gT$, with $g\in\mathrm{GL}_n(k)^3$, is accessible through comparisons. A query may use copies of either tensor on both sides, explicit auxiliary tensor data, and permutations of compatible copies. The data are chosen independently of the hidden tensor except through prior answers. Each copy contributes three mode positions.

**Theorem.** For queries of size $2^{o(n)}$ with at most $r\ge1$ positions per side, put $b=q^{n-1}-1$. For all sufficiently large $n$, each query is identically true or has probability at most $3r^2/b$ on each uniform determinant fiber. A randomized adaptive decision procedure for special-linear equivalence with worst-case error at most $1/3$ must therefore use at least
$$
                            \frac{b}{18 r^2}
$$
queries in the worst case. Conversely, $O_q(n q^n)$ queries with one copy per side suffice to recover a transporter and decide the determinant question. In particular the exponential rate in base $q$ is one for subexponential query size.

The lower bound allows unbounded computation on the known source. It does not apply to reductions that compute with the entries of $gT$. The improvement uses an average over conjugacy classes for opposite directions and a count of compatible pairs within equal-sized blocks.

## Opposite directions

Write $S=\mathrm{SL}_n(k)$, $G=\mathrm{GL}_n(k)$ and $P=S/Z(S)$. Let $U<S\times S$ be a proper subgroup projecting onto both factors. For independent uniform $x,a\in S$ put
$$
                  \delta=\Pr[(x,x^{-1})\in U].
$$
Since $x$ and $ax$ are independent uniform, with probability $\delta^2$ both associated pairs lie in $U$. Their quotient then gives
$$
                    (a,x^{-1}a^{-1}x)\in U.
$$
For fixed $a$ the second coordinate is determined modulo $Z(S)$ whenever possible. Indeed the kernel in the second coordinate is normal in $S$ and proper by the two surjections, hence central by perfectness and simplicity modulo center for $n\ge5$. Conditional on $a$ the projected second coordinate is uniform on one conjugacy class in $P$. Consequently
$$
     \delta^2\le \mathbf E_{z\in P}\frac{1}{|\operatorname{Cl}_P(z)|}
                  =\frac{\#\{\text{conjugacy classes in }P\}}{|P|}
                  \le q^{-n^2+O_q(n)}.
$$
For the last inequality, rational canonical form gives at most $2^n q^n$ conjugacy classes in $G$, by listing degrees and coefficients of monic invariant factors. Each class lying in $S$ splits into at most $q-1$ classes there, and passage to $P$ can only reduce the count. Counting ordered bases gives $|P|=q^{n^2-O_q(1)}$.

## Counting only the required tests

Fix a determinant fiber. We recall the group facts proved in Sections 2, 3 and 5 of the linked paper. The possible maps on the explicit data, with scalar ambiguity included, give a coset $cL$ in the wreath product of $G$ with the position permutations. We may assume the coset is nonempty. Put $K=L\cap G^r$, writing $r$ for the actual number of positions. A partial test prescribes one or two matches and tests their required matrix entries for extension into $cL$. For that source set $D$ its possible matrix tuples are empty or a coset of the projection $H_D$ of the pointwise position stabilizer in $L$. This subgroup normalizes $K_D$, the projection of $K$.

A position is active in a matching when it joins unequal source and target indicators for a hidden copy. Normalize at a successful point $g_*$ by writing $g=g_*s$ on the fiber, with $s$ uniform in $S^3$. As in the linked proof, take the inverse of each successful entry times the new entry. At an inactive position this gives the identity. At an active source position $i$ in mode $d$ the normalized entry is
$$
 \begin{cases}
 u_i s_d u_i^{-1} &\text{if the source copy is known},\\
 u_i g_{*,d}^{-1}s_d^{-1}g_{*,d}u_i^{-1}
                      &\text{if the source copy is hidden},
 \end{cases}
$$
where $u_i$ is the specified source coordinate change. A partial test succeeds exactly when the normalized entries lie in $H_D$. For a full matching the corresponding condition is membership in $K$.

Take all singleton tests. A nonuniversal one succeeds with probability at most $1/b$ by the index bound in Section 3, at total cost at most $r^2/b$. Consider any successful full matching outside these events. Every active coordinate is large, meaning the projection of $K$ contains $S$ there, by the same section. The derived subgroup $[K,K]$ projects to $S$ at every large coordinate. On passing to $P$ in these positions, its image is a product of twisted diagonals on a partition into blocks. For any two coordinates of one block, the projected derived group is a graph of an automorphism of $P$. Thus
$$
                        H_D\cap(S\times S)
$$
projects into this graph, since it normalizes the derived group and the graph is its own normalizer in $P^2$ by triviality of the center.

We use two further consequences from the linked proof. If the normalized entries on a successful matching lie projectively in the indicated blocks for all $s$, the entire matching works on the fiber. Indeed the normalized tuples generate a perfect group, trivial on the small positions, and the lifting argument of Section 3 places that group in $K$. Section 5 then extends the matching to every determinant fiber using the size bound on explicit tensor data.

To handle a block with both active and inactive positions, allow all pair tests between such positions in the block. There are at most $r^4$ possible assignments overall. At each, one normalized coordinate is uniform and the other is the identity, so success costs at most $1/|P|$ by the graph condition.

For a block with every position active, whether its normalized tuple always satisfies the graph relations can be determined from the **source block alone**. For each pair in the block the following cases exhaust the possibilities.

* Distinct modes give independent uniform coordinates, so the graph relation cannot hold identically.
* Opposite directions in one mode cannot give an identity either, since inversion on $P$ is not a homomorphism. Conjugations used in the formula act as automorphisms on $P$.
* For the same direction and mode the two entries are conjugates by $u_i,u_j$ of one common variable ranging over $S$, even in the backward case. Whether the relation holds identically is independent of $g_*$ and of the assigned target positions.

In each block failing this condition choose **one** offending pair in advance. Its partial test for any assignment making both coordinates active has success probability at most $1/b$. Indeed different modes cost at most $1/|P|$. Opposite directions cost at most $q^{-n^2/2+O_q(n)}$ by applying the opposite-directions estimate to the inverse image of the graph after undoing conjugations. For a common direction and mode the graph condition on the common variable is membership in a proper subgroup of $S$, so use the index bound. Empty tests cost nothing.

It remains to count possible target assignments of these chosen pairs. Fix any element of $cL$ and transport the source partition of large coordinates along its permutation. This target partition works for the entire coset, since $K$ is normal in $L$ and hence conjugation by $L$ preserves which coordinates are large and the block relation. If there are $t_l$ blocks of size $l$, each of their chosen ordered pairs has at most $t_l l(l-1)$ possible target pairs within a block of the same size. Their total is at most
$$
                  \sum_l t_l^2 l^2\le r^2.
$$

Outside all the charged events every successful matching consists of inactive blocks and fully active blocks satisfying their relations identically, with no active small coordinate. Thus it extends to every fiber. For a query not identically true the total success probability on the chosen fiber is at most
$$
                      2r^2/b+r^4/|P|\le 3r^2/b
$$
for all sufficiently large $n$.

## Adaptive queries and the upper bound

Simulate each query by answering yes precisely when it is identically true. For fixed coins the simulated path is independent of the hidden matrices. On each uniform determinant fiber the probability of ever departing from this path is at most $3Qr^2/b$ in $Q$ questions. Compare the identity determinant fiber with the fiber $(c,1,1)$ for any $c\ne1$ in $k^\times$. The scalar stabilizer has product of determinants one, so the two fibers require different answers. Averaging over coins, an acceptance gap of at least $1/3$ requires $6Qr^2/b\ge1/3$.

Conversely, pin images of basis vectors on the three modes successively. Try all $q^n$ possible images at each step, asking if the pins extend to an ordinary transporter. Keep one success at each step. A full transporter now determines all others by scalar corrections of product one. Testing their determinants completes the decision. $\square$
