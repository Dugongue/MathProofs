# Which observation tasks can be substituted in every independent application?

We use the finite model of [Adaptive observation with hard budgets](Rates.md). A question in an independent product addresses just one component. A context adds any finite collection of independent tasks, whose question costs are charged to the same resource accounts. The observer can interleave all questions and can use joint lists. In the error version the loss on a block is the sum of the component error indicators. Costs can be any nonnegative real vectors. All comparisons below concern the limiting log list size per block.

## 1. A complete comparison test

For zero errors define the profile of a task $A$ by
$$
 f_A(\lambda)=\min_T\max_\ell
       \left(\lambda\cdot c_\ell+\log_2\tau^*(S_\ell)\right)
        \qquad (\lambda\in\mathbb R_+^p),
$$
where $\tau^*$ is the fractional covering number by acceptable answers. When errors are permitted replace the logarithm by
$$
 -\log_2\bigl(p_\ell+(1-p_\ell)2^{-\mu}\bigr),\qquad
 p_\ell=1/\tau^*(S_\ell),\qquad \mu\ge0,
$$
and denote the result by $f_A(\lambda,\mu)$. For a component with several acceptable answers an error still means a single failure of its answer contract.

**Theorem.** In either model the following are equivalent for tasks $A,B$ using the same resource accounts.

1. In every independent context and at every nonnegative budget the list rate with $A$ is at most that with $B$. In the error model the comparison holds for every total error allowance per block.
2. The corresponding profile of $A$ is pointwise at most that of $B$.
3. The comparison in 1 holds in contexts consisting solely of independent bits with unique required answers, each either unobservable or readable in one question charging a single resource.

For the zero-error version, if the comparison fails at a specified price, a separating context uses at most one **kind** of readable bit per resource. In the error model one further kind of bit, unobservable, suffices. The statement concerns asymptotic list rates. It does not identify all exact finite-block costs.

## 2. Addition and extraction

For a fixed price the profile of an independent product is the sum of its profiles. Indeed on a rectangle the terminal fractional covers multiply. For error price $\mu$, the matrices with entries $2^{-\mu d(x,a)}$ combine by tensor product, since the errors add. Their maximin values multiply by independent optimal answer distributions for the lower bound and independent dual world distributions for the upper bound. Taking negative logarithms gives addition of terminal values. The minimizing trees can be run successively. In the reverse direction use the residual adversary of [§3](Rates.md) separately in each component against arbitrary interleaving.

The rate of a product with zero errors is thus
$$
            \sup_{\lambda\ge0}
            \left(\sum_A f_A(\lambda)-\lambda\cdot b\right).
$$
For the error model add a supremum in $\mu\ge0$ and subtract $\mu\delta$ for allowed errors $\delta$ per block. The single-price reduction still holds since at each leaf the terminal function is the sum of concave functions of $\mu$. This proves 2 implies 1. The implication from 1 to 3 is immediate.

**Extracting a zero-error profile.** Fix any price vector $a$. For each $a_j>0$, take $N$ independent bits each costing $1/a_j$ in account $j$ alone to read. Their contribution after charging budget $b_j=N/(2a_j)$ is
$$
        N\left(\min(1,\lambda_j/a_j)-\lambda_j/(2a_j)\right).
$$
This is uniquely maximized at $a_j$. For $a_j=0$ use no bit and budget $N$, contributing $-N\lambda_j$. Adding these terms gives a function whose drop from its maximum is at least $N c\|\lambda-a\|_1$ for some $c>0$ independent of $N$. Each task profile is globally Lipschitz in $\lambda$, by bounded one-copy path costs. Thus for large enough $N$ the maximum, even after adding either task, occurs exactly at $a$. The difference of the two context rates equals $f_A(a)-f_B(a)$.

**Extracting an error profile.** Fix $a$ and a loss price $t>0$. The contribution of an unread bit is
$$
             g(\mu)=-\log_2((1+2^{-\mu})/2).
$$
It is strictly concave and increasing, with positive derivative at $t$. Set $u=g(t)>0$. For each positive $a_j$ take $N$ bits with reading cost $u/a_j$ in account $j$. Give that account budget $Nu/(2a_j)$. For zero $a_j$ use only budget $N$. At $\mu=t$ the same argument as above gives the unique maximizing $\lambda=a$ for both tasks once $N$ is fixed sufficiently large.

Now add $M$ unreadable bits and allow $\delta=Mg'(t)$ errors per block. These bits and the allowance contribute
$$
                    M\bigl(g(\mu)-\mu g'(t)\bigr).
$$
The bracket has a unique maximum at $t$ and tends to minus infinity. After maximization over $\lambda$, the remaining contribution is a bounded continuous function of $\mu$. Indeed each terminal error function is uniformly Lipschitz in $\mu$ with constant at most one per component, taking maxima and minima preserves a common bound, and stopping immediately bounds the profiles above. Thus as $M$ tends to infinity the total maximum minus $M(g(t)-tg'(t))$ tends to the remaining contribution evaluated at $t$. This follows by first excluding the exterior of any neighborhood of $t$ using the strict gap, then using continuity inside. A strict profile inequality at $(a,t)$ therefore appears for some finite $M$. At $t=0$ all task profiles are zero. This proves 3 implies 2. $\square$

## 3. A standalone rate can lose information

Both of the following tasks have eight worlds with eight different correct answers and one scalar price account. The first two worlds form a pair that cannot be distinguished.

* In task $A$ a question of cost one asks whether the world is in the pair. A question of cost two identifies each of the other six worlds separately, assigning both members of the pair the same reply as the first of those six.
* In task $B$ one question of cost two reveals which of four fixed pairs contains the world.

For $B$ the profile is $\min(3,1+2\lambda)$. For $A$ it is
$$
 \min\{3,\ \log_2 6+\lambda,\ \log_2 3+2\lambda,
                   \max(1+\lambda,3\lambda)\}.
$$
These are immediate stopping, each single question and the first question followed if needed by the second. Asking the second first and then resolving its three-element cell would cost three on the indistinguishable pair, dominated by the last displayed option.

The two profiles agree at zero and one, with values three for every $\lambda\ge1$. On $[0,1]$ the first is below or on the chord $1+2\lambda$, since the last option is. Thus both standalone rates equal $\max(1,3-b)$ for every $b\ge0$. Yet at $\lambda=1/2$ their profiles are $3/2$ and $2$. Add two independent bits each costing two to read and give the block budget four. The added term including the price deduction is zero for $\lambda\le1/2$ and decreases with slope $-4$ thereafter. Both task profiles are nondecreasing with slopes at most three. The two rates are therefore exactly $3/2$ and $2$.

Two tasks indistinguishable by their entire standalone rate curves can thus differ by an exponential factor in guaranteed list size when used with the same two bits.
