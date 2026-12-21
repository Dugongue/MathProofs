# Exact envy-freeness with abundant stock on a separating set of goods

There are finitely many types of indivisible goods with stocks $B_t$ and $n\ge1$ agents with nonzero nonnegative additive valuations. Agents whose values are proportional form a class. Write $m_a$ for the size of class $a$. Choose a set $C$ of types on which every agent has positive total value and which distinguishes the classes up to scale. Normalize each class valuation $v_a$ to sum to one on $C$ and let $u_a$ be its restriction there. Thus the $u_a$ are distinct probability vectors.

Define

$$
S=\left\{\sum_a m_a z_a:z_a\in\mathbb Z_{\ge0}\right\},
\qquad V_a=\sum_t v_{at}.
$$

Choose a positive integer $K$ large enough that for every ordered pair $a\ne b$,

$$
nK\|u_a-u_b\|_2^2\ge n+(n-1)V_a.
$$

**Theorem.** Suppose $B_t\in S$ for every type and

$$
B_t\ge n(n-1)+3n^2 K \qquad(t\in C).
$$

There is a complete envy-free allocation with identical type counts within each class. Outside $C$ there is no lower bound on stock. If one class is a singleton, even the membership condition is automatic.

Moreover, if the entries of each full valuation vector are linearly independent over $\mathbb Q$, then under the displayed abundance condition membership of every stock in $S$ is necessary and sufficient for complete envy-freeness.

## Bounded residue allocations

For each type choose the least $r_t\in S$ congruent to $B_t$ modulo $n$. Then $r_t\le B_t$. Express $r_t$ as a sum of class sizes. The partial sums, including zero, have distinct residues modulo $n$, since deleting any nonempty block of sum divisible by $n$ would contradict minimality. Hence there are at most $n-1$ summands and $r_t\le n(n-1)$.

For each summand give one copy to every member of that class. Each agent receives at most $n-1$ such copies per type. Divide the remaining stock equally, giving everyone $H_t=(B_t-r_t)/n$ copies in addition. The first allocation can give a rival an advantage of at most $(n-1)V_a$ in class $a$'s eyes. The equal shares contribute no difference.

## A balanced integer adjustment

For $t\in C$ set

$$
s_{at}=2u_{at}-\|u_a\|_2^2,\qquad
f_{at}=\lfloor K s_{at}\rfloor,\qquad
d_{at}=n f_{at}-\sum_b m_b f_{bt}.
$$

Change each class $a$ member's equal share by $d_{at}$. The changes sum to zero over agents. Since $-1\le s_{at}\le2$ and $K$ is integral, $d_{at}\ge-3nK$. The abundance assumption gives $H_t\ge3nK$, so all counts remain nonnegative.

The key identity is $u_a\cdot(s_a-s_b)=\|u_a-u_b\|_2^2$. The common term in the adjustment cancels and the rounding loss in each difference is at most one before multiplication by $n$. Consequently

$$
u_a\cdot(d_a-d_b)\ge nK\|u_a-u_b\|_2^2-n\ge(n-1)V_a.
$$

This covers the entire possible residue disadvantage. Within a class the bundles coincide in counts. This proves full envy-freeness, which also implies envy-freeness after removal of any one good from a rival's bundle by nonnegativity.

For necessity under rational independence, two agents with proportional valuations must assign equal normalized value to their two bundles in an envy-free allocation. Their integer difference vector therefore vanishes. Summing the resulting class counts proves $B_t\in S$ for each $t$.

**Consequence.** If the class sizes have greatest common divisor one, every stock at least $n(n-1)$ belongs to $S$. Indeed the class sizes generate all residues modulo $n$ even with nonnegative coefficients, since every element of a finite cyclic group has finite order. Apply the least-representative bound and use $n\in S$.
