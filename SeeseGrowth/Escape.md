# The growth condition equivalent to Seese

Use the [size and width minima](Tower.md). Seese here means that every class of finite graphs with decidable common ordinary MSO theory has bounded clique-width. All bounds called computable are total unless specified otherwise.

## Exact growth threshold

The following statements are equivalent.

1. Seese holds.
2. For every class $\mathcal C$ of unbounded clique-width, $R_{\mathcal C}$ has no computable upper bound.
3. For every such class, $W_{\mathcal C}$ has no computable upper bound.
4. For every such class and every computable transition rule $F$,
$$
 W_{\mathcal C}(q+1)> F(q,W_{\mathcal C}(0),\ldots,W_{\mathcal C}(q))
$$
for infinitely many $q$. One may replace all the widths here by sizes.

Indeed any class with computably bounded representative sizes sits in a decidable class. Take a nondecreasing positive computable majorant $b$ and admit every $G$ with $\mu_q(G)\le b(q)$ for all $q$. Each sentence of rank $q$ can be tested over the finite list of graphs of size at most $b(q)$ meeting the earlier bounds. Every admitted graph reflects to such a representative and each member of the list represents itself at every subsequent rank. Conversely a decider for the common theory detects the realized rank-$q$ types by asking about the negations of their characteristic sentences. Search for finite representatives of just those types. See also [finite schedules](../SeeseTensors/Envelopes.md).

The inequalities $W\le R\le P(q,W)$ prove the width version. If a transition succeeds eventually, hardwire the finite initial values and majorize each next value by the maximum of $F$ over the finite box of histories within the bounds already obtained. This is computable. Conversely any computable majorant gives a transition ignoring its history. The transition can even inspect the actual lists of realized types and canonically chosen smallest graphs so far. With a size bound the finite boxes can enumerate all lists of graphs up to the bound, and with a width bound one first applies $P$. Only total rules on all such data are asserted here.

## A uniform statement on individual graphs

For a *single* graph let $w_q(G)$ be the minimum width at rank $q$. The following is also equivalent to Seese. For any computable functions $f,h$ with $h(i)\ge i$, and any starting index $a$, there are finite $N,K$ such that every graph of clique-width greater than $K$ admits some $a\le i\le N$ with
$$
 \forall j\in[i,h(i)]\qquad w_j(G)> f(j).
$$
Sizes can replace widths. The starting point of the successful interval can depend on the graph. No computability of $N,K$ as a function of arbitrary program indices is asserted.

Suppose this fails. For every $n\ge a$ choose a graph of width greater than $n$ failing all the intervals starting at $a,\ldots,n$. For each such $i$, monotonicity gives $w_i(G)\le \max_{j\le h(i)} f(j)$. The earlier ranks are bounded by the estimate at $a$. Pumping gives a single computable size budget valid through rank $n$ on the chosen graph. Take its running maximum. Reflect the graph at rank $n$ to a graph within that budget. As above this representative meets the budget at every rank. The resulting decidable envelope has unbounded width. Indeed the sentences $H_s$ of [the terminal test](../SeeseTensors/Cuts.md) have rank at most $5s+4$, hold for rank-width greater than $3s$, and imply rank-width greater than $s$. The chosen graphs eventually have rank-width greater than $3s$ for each fixed $s$ by the explicit clique-width bound from rank-width. Reflection preserves each such test eventually. This contradicts Seese. Conversely set $h(i)=i$ and use a computable majorant for a hypothetical decidable counterexample.

This permits prescribed intervals growing as rapidly as any given computable function. It does not require a lower bound at all sufficiently large ranks.

## The sharp parity benchmark on individual graphs

In parity logic there is a much stronger conclusion. For a fixed $c$ and every sufficiently large $k$ there is a finite $K_k$ such that **each** graph of clique-width exceeding $K_k$ has minimum parity-equivalent width at rank $k+c$ greater than $B(L(k))$.

Indeed choose the delayed longest program and one finite encoding of its run from [the tower proof](Tower.md). For this particular finite encoding the circle graph with pair probes of the required size is a vertex-minor of every graph of sufficiently large rank-width. The transduction is fixed independently of the size, with the run encoded by the choices of unary marks. Apply the same pullback and pumping argument to each graph. The rank-width threshold converts to a clique-width threshold by the rank tree bound. No uniform bound on the runtime of the selected program is being used.

## A weaker target sufficient to transfer parity

For clarity write $\pi_i(G)$ for minimum parity-equivalent width at rank $i$. The following condition is sufficient for Seese and, in fact, equivalent to it.

For every computable nondecreasing positive budget $b$, there is a computable $g$ such that for **each** $i$ some finite $n$ satisfies
$$
 \bigl[\forall q\le n\quad w_q(G)\le b(q)\bigr]\ \Longrightarrow\ \pi_i(G)\le g(i)
 \qquad\text{for every finite }G.
$$

If this holds, a decidable counterexample supplies such a $b$ valid at all ranks. The preceding parity benchmark beats $g$ since Busy Beaver eventually exceeds every computable function, as witnessed by programs with the argument hardwired in binary. Conversely assume Seese. Apply the uniform statement with singleton intervals and $f=b$. The graphs passing that one finite prefix have bounded actual width $K$, so $g(i)=K$ works for every $i$. In the sufficient direction $n$ need not be uniform or effective in $i$, and the consequent only asks for an equivalent graph. There is no demand to translate parity sentences pointwise by a fixed transduction.

The [ordinary tower lower bound](Tower.md) would be more than enough. The equivalences above by themselves do not upgrade failure of computable majorization to eventual Busy Beaver growth.
