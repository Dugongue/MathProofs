# Every upper semicomputable nonnegative real is an exact gap

The integer translation in [the rank theorem](Ranks.md) disappears when one compares two invariants of the same graph. For a nonempty finite graph put

$$
\Delta(G)=\xi_f(G)-\Theta(\overline G)
$$

where $\Theta$ is Shannon capacity. The set of values of $\Delta$ is **exactly the nonnegative right-c.e. reals**. The same conclusion holds if one substitutes the Lovász number of the complement or the clique number of $G$ for capacity. It holds for each of the three restricted ranks of the rank theorem as well as for ordinary projective rank.

In fact all the versions agree on the realizing examples. Their two chromatic numbers $\chi$ and $\chi_f$ can be required to coincide. Across any finite list of prescribed gaps, even with repetitions, the graphs may have the same order, the same two chromatic numbers and the same integer $k$ with

$$
\omega(G)=\alpha(\overline G)=\Theta(\overline G)
=\vartheta(\overline G)=k.
$$

Thus even the **exact excess cost** in [the nonlinear observation problem](Decoding.md) over the known complementary capacity ranges over this whole set of real numbers.

## 1. The upper restriction

Each rank is upper semicomputable by the fixed-dimension tests in the rank theorem. Capacity of a finite graph is lower semicomputable by taking the supremum over strong powers of the corresponding roots of independence numbers. The Lovász number is computable by real closed field decision applied to its finite-dimensional description. In the handle formulation one needs at most one dimension more than the vertex count, by taking the span of the handle and assigned vectors. Nonnegativity follows from the projection and tensor handle argument of [Equal capacities, independent ranks, §1](../IndependentTraces/Capacity.md), here called C. This proves the restriction without a promise on the graphs.

## 2. Removing the shift

First let $0\le y\le1$ be right-c.e. Use the rank theorem with $x=1-y$ to obtain a graph of common rank $N-1+y$. Join four pentagons to it. By C, §1, the new common rank is

$$
N+9+y,
$$

and the complementary Lovász number is at most $N+4\sqrt5<N+9$. Take a disjoint union with a clique of size $N+9$. All three reference values are now $N+9$ and the gap is exactly $y$, including both endpoints.

For a larger prescribed value choose a positive integer $a$ bounding it, apply the construction to its quotient by $a$ and join $a$ identical copies. The rank adds, the clique number adds and the handle bound adds. This works uniformly for a right-c.e. sequence supplied by decreasing rational bounds, since the first bound suffices to choose $a$.

To equalize the finite list, let $k_i^0$ be the reference values already achieved. Add a clique by join to bring each up to any common $k\ge\max_i k_i^0$. This preserves every gap. With $v_i$ the order before this operation, the resulting chromatic number is at most $k+v_i$. Use the fixed graph $B$ of C, §3 with $\chi(B)=\chi_f(B)=b$ and all four ranks at most $b-1$. Choose $k=r(b-1)$ with $r$ large enough for the previous inequalities and $r\ge\max_i v_i$. Adjoin to each graph as a disjoint component the join of $r$ copies of $B$. This raises both chromatic numbers to $rb$ without altering rank or any reference value. Add isolated vertices to equalize orders.

## 3. A random excess and an index problem

Taking $y=1-\Omega$ in §2, with the halting probability of [the rank theorem, §6](Ranks.md), gives a single finite instance with an integer capacity and a Martin-Löf random excess in $(0,1)$. In particular the smallest number of input traces needed for an observation cost within $2^{-j}$ of the infimum eventually exceeds every computable function of $j$. Indeed the proof in that reference uses only randomness of the fractional part and decidability in bounded dimensions. Theorem 2 of [the decoding criterion](Decoding.md) transfers the dimension statement even to the nonlinear problem.

For any two uniformly right-c.e. lists in $[0,1]$ we can also produce pairs with the same integer capacity and chromatic data for each index by the finite equalization above. In particular strict comparison of two such ranks is $\Sigma^0_2$-complete and equality is $\Pi^0_2$-complete. For the upper bound on strict comparison, put a rational strictly between the values, witnessing the smaller upper approximation at one stage and requiring every approximation to the larger value to exceed the separator by a fixed positive rational margin. For hardness let $R$ be decidable and put

$$
y_i=\sum_{l\,\colon\, \forall j\ R(i,l,j)}2^{-l-1},\qquad l\ge0 .
$$

These values are uniformly right-c.e. by enumerating the failed summands. Compare the instance for $y_i$ with the one for zero. Strict inequality is equivalent to $\exists l\,\forall j\,R(i,l,j)$. Taking complements in this ordered pair gives the equality hardness. The proof works with each of the four ranks.
