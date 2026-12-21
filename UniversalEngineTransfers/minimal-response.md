# Exact scope of simultaneous edge responses on the minimal boundary

Let $\Delta$ be the ordinary graph spectrum and $\mathcal M$ its pointwise minimal elements. Set

$$
\mathcal J=\{\phi\in\Delta:\ \phi(G\vee H)=\max(\phi(G),\phi(H))\ \text{for all }G,H\}.
$$

Both $\overline{\mathcal M}$ and $\mathcal J$ are compact. The coordinate equalities defining $\mathcal J$ are closed. By the unused-coordinate filling and disjoint-sum isolation proof in *Independent support for the capacity and channel comparison proofs*, we have

$$
\overline{\mathcal M}\subseteq\mathcal J.
$$

**Theorem.** For every compact set $K$ with $\overline{\mathcal M}\subseteq K\subseteq\mathcal J$, the uniform approximation and exact open-condition conclusions of *Uniform realization of simultaneous edge losses in the graph spectrum* hold unconditionally on $K$, using the ordinary Shannon capacity in all tests. In particular these conclusions hold on the closure of the minimal boundary. The infimum condition is equivalently a zero of the largest response on $\overline{\mathcal M}$.

**Proof.** Every $\phi\in K$ dominates an ordinary minimal point by compactness of its lower set in $\Delta$. That point lies in $K$. Hence the minimal elements of $K$ are exactly $\mathcal M$, and the minimum of each graph evaluation on $K$ is its ordinary Shannon capacity. The same is true for every test graph formed by products and disjoint sums. Graph evaluations restricted to $K$ still separate its points, and the integer approximation and Stone–Weierstrass argument use only compactness and the pentagon bounds, both unchanged. The construction of the graph with disjoint marked edges and the final isolation argument use the join formula only on the chosen parameter space. Here that formula holds by definition on $K$. The bounded-auxiliary code argument uses only one point in $\mathcal M$. Applying the proof on $K$ therefore gives the stated results. Continuity and compactness give the last equivalence.

There is also an exact criterion for simultaneous visibility in ordinary capacity experiments. Let $U$ be a graph and $V$ be obtained by adding edges to $U$. The following are equivalent.

1. Some $\psi\in\mathcal M$ has $\psi(U)>\psi(V)$.
2. Some auxiliary $W$ has $\Theta(WU)>\Theta(WV)$.
3. Some auxiliary $W$ has $\Theta(W+U)>\Theta(W+V)$.

For necessity in both tests choose a pointwise minimal minimizer at the smaller value. For sufficiency take a neighborhood of $\psi$ where the gap stays strictly positive. Use disjoint-sum isolation with a large constant factor outside this neighborhood and with the common scale arbitrarily large, forcing the minimizing points at $WU$ and $W+U$ into it. Evaluating at those points strictly decreases both expressions on replacing $U$ by $V$. In particular all qualitative visibility data in these two tests are governed by a parameter space where the response theorem needs no additional join assumption.
