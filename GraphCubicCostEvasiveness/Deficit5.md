# Fifth-deficit graph-cubic threshold

This is a companion to the full proof of the graph-cubic identity $M(F_G)=|E(G)|+\tau(G)$ in the accompanying note. It extends the fixed-deficit query theorem there by one case.

**Theorem.** For every $n\ge4$ and every field, deciding whether the graph-cubic multiplication cost is at least
$$
T(n)-5,\qquad T(n)=\binom n2+n-1,
$$
requires all $\binom n2$ deterministic adjacency queries in the worst case.

**Proof.** Let $H$ be the missing-edge graph, so $G=K_n\setminus H$. The identity $\tau(G)=n-\omega(H)$ gives
$$
M(F_G)=T(n)-\bigl(|E(H)|+\omega(H)-1\bigr).
$$
The positive missing-edge graphs satisfy $|E(H)|+\omega(H)\le6$ and form a downward-closed complex. Its signed Euler sum $Q_5(n)$ must vanish if the property is non-evasive.

Every $H$ with at most three edges qualifies. At four edges, $H$ qualifies exactly when it is triangle-free. No graph with five or more edges qualifies. A four-edge graph containing a triangle has exactly one triangle; the fourth edge is either incident to a fourth vertex or is disjoint from the triangle. On a fixed support of four vertices there are $4\cdot3=12$ such graphs, and on a fixed support of five vertices there are $\binom53=10$. Therefore, with $N=\binom n2$,
$$
\begin{aligned}
Q_5(n)
&=\sum_{r=0}^{4}(-1)^r\binom Nr
  -12\binom n4-10\binom n5\\
&=\frac{(n-3)(n-2)(n+2)}{384}
  (n^5-n^4-13n^3-31n^2+76n+32).
\end{aligned}
$$
At $n=4$ the value is $-7$. For $n=5+t$, the quintic factor equals
$$
512+1416t+874t^2+217t^3+24t^4+t^5>0.
$$
Thus $Q_5(n)\ne0$ for all $n\ge4$, proving evasiveness by the Euler obstruction. At $n=3$ the threshold is trivial. $\square$
