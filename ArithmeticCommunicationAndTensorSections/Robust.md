# Even approximate separated readouts need logarithmic communication

The matching argument uses exact recovery of both labels. Here we require just one numerical prediction, with an arbitrary sign and a factor of two of slack.

Use labels $x,y\in\{0,2,\ldots,2N-2\}$ and the table $K(x,y)=2^{(x+y)^2}$. At each transcript allow any real table of separation rank at most $q\ge1$ on its rectangle, meaning a sum of $q$ products of a function of $x$ and a function of $y$. On successful cells require only
$$
 K(x,y)/2\le |P(x,y)|\le 2K(x,y).
$$
For average success $\eta>0$ under uniform inputs and worst-case communication $c$ bits, including randomized protocols,
$$
 c\ge \log_2(N/q)-(q+1)\log_2(2/\eta).
$$
For fixed $q,\eta$ the leading coefficient one is optimal since sending the left label lets Bob return the exact number.

## Robust minors

Every all-success square submatrix has full rank. Order both label lists increasingly. In logarithms base two subtract the row and column squares, leaving $2x_i y_j$ plus errors in $[-1,1]$. Choose column potentials $v_j$ with
$$
 v_{j+1}-v_j=(x_j+x_{j+1})(y_{j+1}-y_j).
$$
After subtracting $v_j$, each step to the right of the row's diagonal decreases the ideal log magnitude by at least 4. Each step to the left has the same loss, since both lists have gaps at least 2. Scale each row to make the ideal diagonal one. The actual diagonal magnitude is at least $1/2$ and the off-diagonal absolute sum is at most $4\sum_{l\ge1}2^{-4l}=4/15$. Strict diagonal dominance works for every sign pattern.

## Counting successful cells

In an $m$ by $n$ transcript rectangle the successful graph therefore contains no complete $(q+1)$ by $(q+1)$ bipartite subgraph. Set $d=q+1$. If $a_i$ is the successful degree of row $i$, counting common neighbors gives
$$
 \sum_i\binom{a_i}{d}\le q\binom nd.
$$
Since $(a_i-q)_+^d\le d!\binom{a_i}d$, Hölder bounds the successes by $qm+q^{1/d}m^{1-1/d}n$. Write $A=mn$. The second term is at most $(qN)^{1/d} A^{1-1/d}$. With $L\le2^c$ disjoint leaves and total area $N^2$, summing before dividing by $N^2$ gives
$$
 \eta\le qL/N+(qL/N)^{1/d}.
$$
The bound survives averaging over coins. If $qL/N\le1$, use the larger summand twice. Otherwise the claimed inequality already holds. Using the partition areas here avoids a loss in the leading logarithmic coefficient.

## Arithmetic realization

In [the exchange construction](Exchange.md) impose an additional stored value $z=2^{(u+v)^2}$ on the $s=0$ branch using a DPRM system multiplied by $1-s$ before the outer switch. It uses only internal variables. On the positive branch set those variables to zero. This does not alter the separated construction. On the negative branch the zeroth tie makes
$$
 \frac12\sum_j a_j(i_z)b_j(0)
$$
equal to the forced value up to sign for any successful minimum list, as in [the label test](Amplification.md). Thus the lower bound also applies if only this decoded scalar is required to have approximately the right magnitude, even when no other arithmetic constraints are tested. The approximation concerns a measured output, not a perturbation of the original tensor rank.