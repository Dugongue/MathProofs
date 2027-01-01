# Clause order and the complexity of the Grochow–Pitassi certificate

**Theorem.** There is a family of minimally unsatisfiable CNFs of width at most three with two clause orders having the following properties over every field $K$ with more than two elements.

1. For the first order the Grochow–Pitassi certificate is VNP-complete under p-projections. A single placeholder coefficient already has this property.
2. For the second order it has a polynomial-size constant-depth arithmetic formula with unbounded fan-in.

This answers the completeness part of [Grochow and Pitassi, Open Question 7.8](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=42), also [preprint Question 1.19](https://arxiv.org/pdf/1404.3820#page=19). The formula bound in part 2 holds over every field. Neither an unproved class separation nor a lower bound against arbitrary IPS proofs is needed for the two assertions.

## The ordered certificate

Write $b(1,x)=x$ and $b(0,x)=1-x$. For an assignment $a$ put $w_a=\prod_i b(a_i,x_i)$. For a clause $C$ on distinct variables write $f_C$ for the product over its variables using the unique falsifying local assignment. For an unsatisfiable ordered CNF the certificate in [Grochow and Pitassi, proof of Lemma 3.2](https://arxiv.org/pdf/1404.3820#page=27) is

$$
G(X,Y)=\sum_C Y_C\sum_{a\,:\, C\text{ first false at }a}
\prod_{i\notin\operatorname{var}(C)} b(a_i,x_i).
$$

Substitution of $f_C$ for $Y_C$ completes each product to $w_a$, and $\sum_a w_a=1$. The certificate is in VNP. The inner predicate is the product of the violation bit for $C$ and the satisfaction bits of preceding clauses, all given by polynomial-size formulas on the assignment bits. This also works for a single coefficient. A variable left free in a weighted sum disappears by $x+(1-x)=1$.

## A weighted two-literal CNF

We first construct a satisfiable formula $B$ of width two whose weighted sum $\sum_{a\models B}w_a$ projects to the directed Hamiltonian cycle polynomial $HC_n$. We use the standard VNP-completeness of $HC$ under p-projections over every field, as recalled in [Testing Equivalence to the Hamiltonian Cycle Polynomial](https://arxiv.org/abs/2606.26653). Take $n\ge3$.

There are $n$ cyclically ordered layers. A candidate in layer $s$ is a directed arc $(i,j)$ on $[n]$ with $i\ne j$, subject to the restriction $i=1$ in layer one. Each candidate has its own Boolean variable $v$. Impose conflicts, meaning clauses $\neg v\vee\neg v'$, between the following distinct candidates.

- Two in one layer.
- Two with the same tail.
- Two in cyclically consecutive layers for which the earlier head differs from the later tail.

For each candidate with arc $(i,j)$ add a clause $\neg v\vee u_v$ on a fresh variable $u_v$. Finally put two extra Boolean variables in each layer, conflicting with each other and with every candidate there. Keep a single copy of each clause.

Choose $\alpha\in K\setminus\{0,1\}$. Specialize every candidate variable to $\alpha$, each $u_v$ to $x_{ij}$, and the two extra variables in each layer to $\alpha,\alpha^{-1}$ respectively. This is a projection of polynomial variables, distinct from the assignment bits in the weighted sum.

If a layer has no selected candidate, the two extras there contribute $1-\alpha\alpha^{-1}=0$ after summation. If a candidate is selected they are both false and contribute $(1-\alpha)(1-\alpha^{-1})\ne0$. Thus exactly one candidate per layer survives. Their distinct tails and cyclic consistency give a directed Hamiltonian cycle, represented once because the starting tail is fixed. Only selected candidates force their $u_v$ to be true. If there are $L$ candidates in total, the specialized sum so far is

$$
\lambda HC_n,\qquad
\lambda=\alpha^n(1-\alpha)^{L-n}
\big((1-\alpha)(1-\alpha^{-1})\big)^n\ne0.
$$

Finish $B$ by adding a conflict on two new variables specialized to $1$ and $1-\lambda^{-1}$. This multiplies the sum by $\lambda^{-1}$. All clauses of $B$ have two literals on distinct variables. The size is polynomial in $n$.

## Making the CNF minimally unsatisfiable

Write the clauses of $B$ as $\ell_j\vee h_j$ for $1\le j\le M$. Use fresh selector variables $z_0,\ldots,z_M$. For each $j\ge1$ include a block of three clauses

$$
D_j=(\neg z_j\vee\ell_j\vee h_j),\quad
E_j=(\neg z_j\vee\neg\ell_j),\quad
F_j=(\neg z_j\vee\neg h_j).
$$

Add the unit $\neg z_0$. Require at least one selector by a chain on fresh variables $t_1,\ldots,t_M$,

$$
(z_0\vee t_1),\quad
(\neg t_j\vee z_j\vee t_{j+1})\quad(1\le j<M),\quad
(\neg t_M\vee z_M).
$$

Each block forces its selector false, so the chain is impossible. Conversely a single true selector $z_j$ permits the chain, taking $t_i$ true exactly for $i\le j$. This witnesses satisfiability after removing the unit, using $j=0$. If a clause in block $j$ is removed, use that selector alone. To remove $D_j$ take both literals false, to remove $E_j$ take just $\ell_j$ true, and to remove $F_j$ take just $h_j$ true. Other blocks impose no constraints when their selectors are false. Removing any chain clause permits all selectors false, with the chain variables true up to that break and false afterwards. Thus every clause is essential.

## Two orders

For the first order put all $D_j$ first, followed by $\neg z_0$, then everything else. The coefficient of the unit placeholder sums over assignments satisfying all $D_j$ with $z_0$ true, omitting the $z_0$ weight. Set the polynomial variables $z_1,\ldots,z_M$ to one. Only assignments with all these selectors true survive. Chain variables are free. The coefficient becomes the weighted sum for $B$. This proves the asserted projection. Setting the unit placeholder to one and all others to zero gives the same projection of the whole certificate.

For the second order put the unit first, followed by entire blocks $D_j,E_j,F_j$ in index order, then the chain from left to right. Satisfaction of all preceding whole blocks is precisely the condition that their selectors are false. For any first failure inside the current block the only further restrictions are on that block's three variables. Hence its coefficient is a product of the preceding selector weights $1-z_i$ and a sum of at most eight products on local variables, omitting the factors of the failed clause. The unit coefficient is one. A first failure in the chain fixes all selectors false, forces the preceding chain variables true, and fixes any further variable in the failing clause. The rest are free. Its coefficient is again a product after omitting the failed clause's factors. Summing with the placeholders gives the formula bound.

## Unconditional dependence on order for p-projections

If minimal unsatisfiability is dropped, the two p-degrees can also be proved different without invoking any class separation. Append a contradictory pair of units on a fresh variable. When the original clauses come first the certificate is unchanged, since the fresh variable sums out and neither unit is reached. When the pair comes first the certificate is just the sum of the two unit placeholders. No projection of that linear polynomial can give the first certificate, which projects to $HC_n$ of degree $n$ over the stated fields. Conversely the linear family projects from the first by VNP-completeness.

## Limits on the possible degrees

The more general suggestion in Question 7.8, that **every** p-projection degree within VNP is attainable, is false. Take the VNP family $(\sum_{i=1}^n x_i)^2$. Every projection is a square. A nonzero ordered certificate has placeholder degree one and therefore cannot be such a projection. This example works over every field. It makes no assertion about arbitrary oracle-reduction degrees.
