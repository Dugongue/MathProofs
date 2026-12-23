# Choosing tractable subtables by parity inequalities

Take a Boolean edge instance with $n$ vertices over a fixed finite library. The tables $F_i$ may have mixed parity. The aim is feasibility, or minimum total rational edge weight of the edges assigned one. In the weighted version we use [Kolmogorov, A blossom algorithm for weighted edge CSPs over even delta-matroids](https://hexagonmath.org/2612.02980v1), Theorem 1.1, as a preprint result. Its author records that the proof is unverified. The unweighted conclusions can instead use [Kazda, Kolmogorov and Rolínek](https://arxiv.org/abs/1602.03124) and the [mixed-parity algorithms](Controls.md).

**Theorem.** Fix a family of allowed subtables jointly admitting a polynomial-time algorithm for the chosen task. Include singletons. Let $a=\max_i |F_i|$, rejecting empty tables and treating an empty instance directly. Given any polynomial list of edge sets with odd target vectors as below, a polynomial-time linear program either certifies infeasibility or returns a nonnegative rational $D$. There is a deterministic algorithm for the original task in time
$$
 \operatorname{poly}(N)\sum_{h=0}^{\min(n,\lfloor aD\rfloor)}
                           \binom nh a^h
$$
on input of bit length $N$ including the list. Thus every constant bound on $D$ suffices for polynomial time. The program chooses the subtables and prices jointly. Its bound on the number of exceptions is within a factor $a$ of the best bound obtained from these prices with integral choices of subtables, before taking integer parts.

For the weighted task take as candidates all nonempty subtables that are even delta-matroids or become even delta-matroids upon adjoining one bit equal to the parity of the row. To realize the latter tables, an added bit occurs at both its own vertex and a parity check on all added bits. The required total parity is the sum modulo two of the fixed parities at the vertices without added bits. Indeed every original edge occurs twice. Implement the check by a chain of ternary parity tables and pins with weight zero on all added edges. Thus the weighted preprint theorem applies to the entire residual instance. These are tests on constant-size tables. For feasibility one may also use all the types from [the arity-four theorem](Four.md) and [the control theorem](Controls.md), with singletons to pin complete rows.

## Prices and proof

An edge set $U_j$ has one target bit $\alpha_{ij}$ per vertex with $\bigoplus_i\alpha_{ij}=1$. Write $\pi_{ij}(x)$ for the parity of row $x$ on the incident edges in $U_j$. Every consistent assignment differs from the targets at least once for each $j$, since the actual parities sum to zero modulo two. This is the parity inequality used in Section 8 of the weighted preprint. The list may be empty. No separation oracle for arbitrary lists is assumed.

Choose a real price on each end of an edge with opposite signs at the two ends, denoted $\lambda_{ie}$. Choose $w_j\ge0$. For each candidate $R\subseteq F_i$ use a variable $t_{iR}\ge0$ with $\sum_R t_{iR}=1$. Put
$$
 p_i(x)=\sum_{R:x\notin R} t_{iR},\qquad
 h_i(x)=\sum_{e\ni i}\lambda_{ie}x_e+
              \sum_j w_j[\pi_{ij}(x)\ne\alpha_{ij}].
$$
Minimize
$$
             D=\sum_i\mu_i-\sum_j w_j
   \qquad\text{subject to}\qquad
             \mu_i\ge h_i(x)+p_i(x)\quad(x\in F_i).
$$
This is a rational linear program of polynomial size with a feasible point at zero prices and $\mu_i=1$. For every actual solution the linear prices cancel, while the weighted parity terms contribute at least $\sum_j w_j$. Thus
$$
                         \sum_i p_i(x_i)\le D.
$$
An unbounded objective below or a negative optimum proves infeasibility. Otherwise take an optimal rational solution.

At vertex $i$ there is a candidate containing every row with $p_i(x)<1/a$. Indeed, under the weights $t_{iR}$ the total mass excluding at least one of these rows is at most the sum of their exclusion probabilities, strictly below one. Select such a candidate deterministically by inspecting the list. A solution uses rows outside these selected subtables at at most $\lfloor aD\rfloor$ vertices. Enumerate the exceptional vertices and their original rows, fixing each by replacing its table with that singleton. Solve the remaining instance on the selected subtables. Keep a best witness over the branches. Every solution, including every optimum, is accounted for, and every accepted assignment uses only original rows. The running time follows. Replacing fractional choices by any integral choices in the program can only increase the minimum, proving the bound comparison.

## A family with unboundedly many noncoverable vertices

At every site take three core bits and a control $t$. Permit all even core rows with either control and the all-one core with $t=1$. This is the noncoverable relation of [Section 1](Four.md#1-the-only-obstruction-in-four-coordinates). Attach free unary ends to the core bits. Require exactly one selected $t$ across the sites by a path carrying a binary state from one to zero. Each step has incoming state equal to outgoing state plus $t$ as integers. Its three rows form an even delta-matroid. For at least two sites every local row of the noncoverable relation occurs in a global solution.

Select $t=0$ as the good subtable at every site and the full tables elsewhere. On the site end of a control take price $-1$, cancelling the unit exclusion charge. The path receives the opposite price. On internal path edges choose signs so that the contribution at each step is $t+\mathrm{out}-\mathrm{in}=0$. The endpoint pins then contribute one in total. This gives $D\le1$ independently of path length, using no parity inequalities. The same bound holds if the free ends are replaced by any weighted even network attached to the core ports. It permits arbitrary signed edge weights. The theorem does not assert a constant bound for every instance.
