# Two purchases suffice to encode every finite matrix game

In [robust result planning](../RobustResultPlanning/README.md) a private lottery of policies must respect a hard cap and return a correct answer for every possible categorical outcome, while minimizing the worst expected expenditure over an ambiguity set of product mixtures.

**Theorem.** With $d$ components, an optimum supported on at most $d$ deterministic policies exists whenever the cap is feasible. This bound is sharp even with binary unit-price purchases, a hard cap of two, two possible final replies, and no restrictions on the mixing weights beyond membership in the simplex. In fact this restricted model encodes every finite rational zero-sum matrix game up to positive affine scaling of cost.

## Compressing a certificate

The finite-game argument for the [robust planner](../RobustResultPlanning/README.md) supplies an adverse weight vector $w$ and an optimal observer mixture with value $V$. Each deterministic policy has a cost vector $c$ with one entry per component. Every feasible policy satisfies $w\cdot c\ge V$. The mixture attains equality, hence so does every policy of positive weight in the mixture. Their vectors lie in an affine hyperplane of dimension at most $d-1$ because $\sum_i w_i=1$.

If more than $d$ remain, choose a nonzero affine dependence $h$ with $\sum h_i=0$ and $\sum h_i c_i=0$. For weights $a_i$ subtract $\lambda h_i$, where $\lambda$ is the minimum $a_i/h_i$ over positive $h_i$. This removes at least one policy without changing the cost vector or violating the cap. Iterate. The [code](Source.md) uses rational elimination and checks the resulting certificate again.

## A universal two-step contract

Take a rational matrix with the row player minimizing and the column player maximizing. Normalize its entries to $P_{ij}\in[0,1]$ by shifting and scaling. Constant matrices only need a shift. Duplicate a row first in the trivial single-row case.

Introduce one binary purchase for each row, each of price one. In component $j$ let the bits be independent with $\Pr(X_i=1)=P_{ij}$. The adversary may mix the components freely. There are two acceptable replies.

* The first is valid if at least one bit is zero.
* The second is valid if at least two bits are one.

At least one reply works for every assignment since there are at least two bits. No constant reply works. After purchasing $i$, a zero permits stopping immediately. A one permits neither reply uniformly, since the remaining bits could be all ones or all zeros. One additional distinct purchase always suffices. This argument uses correctness on zero-probability assignments too.

In component $j$ every policy starting with $i$ costs at least $1+P_{ij}$ in expectation, with simultaneous equality attained by the indicated procedure. Thus the distribution of the first purchase gives precisely the row player's decision, and the ambiguity weights give the column player's decision. The implementation encodes the items as distinct Engine questions. The laws describe a planning problem over possible result labels, not frequencies of true statements. No actual randomness of the mathematical answers is required.

## Sharpness

For $d\ge2$ take a square matrix with zero diagonal and ones elsewhere. If $x_i$ is the probability of buying item $i$ first, worst expected expenditure is at least $2-\min_i x_i$. The uniform choice and immediate stopping on zero attain $2-1/d$. Every optimum therefore puts positive mass on all $d$ first choices and needs at least $d$ deterministic policies. For one component any nonempty policy distribution needs at least one member. This proves sharpness.

The tests verify both saddle inequalities on 64 signed rational matrices, check the sharp examples through eight components and compress a deliberately redundant certificate. The reasoning is a mathematical proof.
