# How far can a proof of a clique survive?

A single missing edge may be used many times in an accepting proof. Its location matters. Negated edges incident to a few vertices can be avoided by keeping those vertices out of a restriction. The following bound counts the restrictions on which **some** proof survives, allowing a different proof for every restriction. It gives a superpolynomial deterministic lower bound under a geometric condition on the proofs. An existential verifier satisfies the same condition with no loss at all.

## 1. The family of surviving sets

Write $\mathrm{CLIQUE}_{n,k}$ for the predicate that a graph on $[n]$ contains a clique of size $k$. Take a circuit $C$ with $s$ binary AND and OR gates, constants and arbitrary positive and negative edge literals. Sharing is allowed. Assume only soundness, meaning that every graph accepted contains such a clique.

For a $k$-set $K$, consider the graph with precisely the edges inside $K$. An accepting proof $P$ on this graph unfolds the circuit from its output, keeping one true child of each OR and both children of each AND. It uses every edge of $K$ positively, since deleting an unused edge would preserve that proof and destroy the only possible $k$-clique. Let $N_P$ be the graph of distinct edges used negatively. None lies inside $K$.

Define a downward closed family on the outside vertices by
$$
\mathcal L_K=\{W\subseteq [n]\setminus K\mid
\text{some accepting proof }P\text{ has }N_P[K\cup W]\text{ edgeless}\}.
$$
The family is empty if the input is rejected. Write $M(m,h)$ for the minimum monotone circuit size of $\mathrm{CLIQUE}_{m,h}$ in the same binary basis, with constants and positive literals only. Logs are natural.

**Theorem 1.** Let $4\le h\le k$, $h<m$ and $m-h\le n-k$. Draw $K$ uniformly, then $W$ uniformly of size $m-h$ outside $K$. Then
$$
\Pr[W\in\mathcal L_K]\le
\frac{(s+1)(2+\log\binom mh)}{M(m,h)}. \tag{1}
$$

**Proof.** Fix disjoint sets $U,B$ of sizes $k-h,m$. On the positive literals substitute a clique on $U$, all edges from $U$ to $B$, a variable graph on $B$, and no other edges. Set negative literals inside $U\cup B$ to zero and all others to one. These values are at most the genuine negated inputs. Monotonicity in the separate literals and soundness imply that the resulting monotone circuit accepts only graphs on $B$ containing an $h$-clique.

For an isolated $h$-clique $X$ in $B$, put $K=U\cup X$. If $B\setminus X\in\mathcal L_K$, a witnessing proof survives. All its positive edges are present and all its negative literals were set to one. This only uses one direction of implication, since the substitution may have added positive edges.

If the monotone circuit accepts a fraction $\alpha>0$ of isolated $h$-cliques, take the OR of
$$
t=\left\lceil (1+\log\binom mh)/\alpha\right\rceil
$$
independent uniform vertex permutations of it. The expected number of missed isolated cliques is at most $\binom mh e^{-\alpha t}<1$. Some choice covers all, so monotonicity and soundness give exact clique detection in at most $t(s+1)$ gates. Rearranging bounds $\alpha$ by the right side of (1), also trivially true for $\alpha=0$. Draw $U,B$ uniformly subject to their sizes and disjointness, then $X$ uniformly in $B$. The resulting pair $(U\cup X,B\setminus X)$ has the required law by permutation symmetry. Averaging proves (1). $\square$

## 2. A tradeoff between vertices and edges

Fix $\varepsilon>0$ and take
$$
h=\lceil\log n\rceil,\qquad m=\lceil h^{2+\varepsilon}\rceil,\qquad
h\le k\le n/2,\qquad p=2m/(n-k).
$$
Use sufficiently large $n$. For each $K,P$, allow any $D\subseteq[n]\setminus K$ containing all outside neighbors of $K$ in $N_P$. Let $e_D$ count the edges of $N_P$ entirely outside $K\cup D$. The price of this choice is
$$
p|D|+p^2 e_D.
$$
The linear term pays for avoiding whole vertices. The quadratic term pays for avoiding individual edges.

**Theorem 2.** There are constants $a,b>0$ depending only on $\varepsilon$ such that, for every sound circuit,
$$
\Pr_K[\exists P,D\text{ of price at most } a h\log m]
\le (s+1)\exp(-b h\log m).
$$
In particular, the existence of such proofs on even an inverse-polynomial fraction of isolated cliques forces $s\ge n^{\Omega_\varepsilon(\log\log n)}$.

**Proof.** We use the monotone bound $M(m,h)\ge \exp(\gamma h\log m)$ for a constant $\gamma>0$ depending on $\varepsilon$. This is the exact clique consequence of Theorem 3 in [Błasiok and Meierhöfer, *Hardness of Clique Approximation for Monotone Circuits*](https://doi.org/10.4230/LIPIcs.CCC.2025.4), also stated at the start of Section 2. Indeed $h\le m^{1/2-\delta}$ for some fixed $\delta>0$.

Fix one witnessing $P,D$ for any $K$ in the event. Include outside vertices independently with probability $p$. Avoiding $D$ and avoiding both endpoints together of each residual edge has probability at least
$$
(1-p)^{|D|}(1-p^2)^{e_D}
\ge \exp(-2p|D|-2p^2e_D).
$$
The events are decreasing. For completeness, two decreasing indicators have nonnegative covariance under a product law by induction on the bits. Condition on the last bit and apply induction within each slice. The two conditional means are both decreasing in the last bit and hence also have nonnegative covariance. Iterate with intersections. The last inequality uses $p\le 1/2$.

The expected number of selected vertices is $2m$. By the binomial lower tail bound the probability of fewer than $m-h$ is at most $e^{-m/4}$. Thin uniformly to $m-h$ whenever possible, drawing a fresh uniform set otherwise. The result is uniform by symmetry. On avoidance and sufficient size it belongs to $\mathcal L_K$. Thus the conditional survival probability is at least
$$
\exp(-2a h\log m)-e^{-m/4}\ge \tfrac12\exp(-2a h\log m).
$$
Combine with (1), using $m/(h\log m)\to\infty$. Taking $a=\gamma/8$ and absorbing $2(2+\log\binom mh)$ into the exponential gives the claim, for example with $b=\gamma/2$. $\square$

In a polynomial-size circuit, except on a fraction $n^{-\Omega_\varepsilon(\log\log n)}$ of isolated cliques, the following hold simultaneously for every accepting proof.

* Any set of outside vertices meeting all negative edges has size at least $\Omega_\varepsilon(n\log\log n/(\log n)^{1+\varepsilon})$. Use that set as $D$, giving $e_D=0$.
* If the outside neighbors of $K$ number at most $a h\log m/(2p)$, then there are at least $\Omega_\varepsilon(n^2\log\log n/(\log n)^{3+2\varepsilon})$ negative edges completely outside $K$ and those neighbors. Take just the neighbors as $D$.

## 3. A restricted separation

For example, take $k=\lfloor n/2\rfloor$. Require a cheap proof as in Theorem 2 on at least a fixed inverse-polynomial fraction of isolated cliques. For verifiers allow a witness to be chosen for each accepted input, count only graph literals toward the price, and require rejection for every witness on a negative graph.

There is a polynomial-size existential verifier of price zero on every isolated clique. Use $k$ rows of $n$ witness bits. Check exactly one marked vertex per row and distinct vertices across rows. For every two rows and every pair of distinct vertices, require that at least one corresponding mark be absent or that the edge be present. These polynomially many checks use negations only on witness bits. Conversely, Theorem 2 excludes polynomial-size deterministic circuits under the stated proof requirement.

For background on restrictions on negation use, see [Jukna and Lingas](https://doi.org/10.1016/j.jcss.2022.05.003). Here the condition concerns even one proof per qualifying clique, with no limit on the total number of negations in the circuit. It depends on the presentation. Conjoining all tautologies $x_e\lor\neg x_e$ forces every absent edge into every accepting proof without changing the function. The argument does not imply that unrestricted polynomial-size circuits admit a presentation satisfying the requirement. It therefore leaves the unrestricted P versus NP question open.
