# From separate column estimates to simultaneous rigidity in union-closed families

Let $\mathcal F$ be a finite union-closed family, $B$ a subset of the ground set and $b=|B|$. Call the intersection of a row with $B$ its pattern. Assign each point $j$ a label $i(j)\in B\cup\{0\}$, with $0$ a fresh symbol and $i(j)=j$ on $B$. The canonical row over a pattern contains exactly the points whose labels belong to the pattern.

**Theorem.** Fix $0<p\le 1/100$ and $0\le e\le 10^{-7}p^3$. Use the following two tests.

* Under independent fair bits on $B$, the probability of a pattern without exactly one row is at most $e$.
* Under independent bits of parameter $p$ on $B$, choose a random row over the pattern by any fixed conditional law, reporting failure if there is no row. The failure probability is at most $e$. For each point separately, the probability of success with membership different from the canonical row is at most $e$.

Then the probability in the second test of success with **any** discrepancy is at most $20e/p$. In the fair test at least $1-22e/p^2$ of all patterns have exactly one row and it is canonical. In particular the family contains that fraction of the prescribed cube of disjoint groups. The estimates are independent of the number of rows, points and labels.

These tests are motivated by the individual incidence estimates in *Sharp entropy for union-closed families on an absolute interval*. We prove the transfer directly. The difficulty is that the discrepancies may occur in different places for arbitrarily many columns.

## Two decompositions

Write $x=1-p$, $m=\lfloor\log 2/\log(1/x)\rfloor-1$, $n=m+2\le 1/p$. Take $m$ independent sparse patterns of bias $p$, and independently a pair of further sparse patterns. For each coordinate in the pair, mix equal bits with independent bits of the same bias so that the probability both are absent is $1/(2x^m)$, which belongs to $[x^2,x]$. All coordinate experiments are independent. The union $T$ is fair product measure.

Generate two such decompositions conditionally independently given the same $T$. Call the first pattern of the first decomposition $A$. Choose rows as in the second test independently given all patterns. If all choices succeed and $T$ has a unique row, both row unions must equal it.

Consider any event on one sparse pattern and its chosen row, including the failure symbol in the sample space. Let its probability be $q\le10^{-5}p^2$. Then
$$
\Pr(\text{event at }A\text{ and at some pattern of the other decomposition})\le0.05q.
\tag{1}
$$

Indeed take one pattern $A'$ of the other decomposition. In each coordinate the two bits are independent given the fair union bit, with conditional means zero or $2p$. Their correlation is $\rho=p/(1-p)$ and the pairs are independent over coordinates. Expand the conditional event probability given its pattern in the orthonormal product basis formed from the centered bits divided by $\sqrt{px}$. If $W_d$ is the sum of squared coefficients of degree $d$, the joint event probability at $A,A'$ is
$$
\sum_d\rho^d W_d\le q^2+\rho W_1+\rho^2q.
$$
This follows by multiplying the two expansions and using orthogonality coordinate by coordinate, with total squared norm at most $q$.

For $q>0$ let $u_i$ be the conditional mean of bit $i$ given the event. Relative entropy of the conditioned pattern law to the product law is at most $\log(1/q)$ since the density is at most $1/q$. It dominates the sum of the one-bit divergences by entropy subadditivity. Each is at least $2(u_i-p)^2$ by the second derivative bound $1/(u(1-u))\ge4$. Hence
$$
W_1=\frac{q^2}{px}\sum_i(u_i-p)^2
\le\frac{q^2\log(1/q)}{2px}\le0.001q .
$$
The last inequality follows by substituting $10^{-5}p^2$ for $q$ in $q\log(1/q)$ and maximizing at $p=0.01$. Summing over $n\le1/p$ proves (1).

## Passing a discrepancy between decompositions

First choose any collection of points and take the event to mean that the row was successfully chosen and some point in that collection is present despite its label being absent. Suppose its probability $q$ is at most $10^{-5}p^2$. At $A$ on this event select one witness deterministically. With conditional probability at least $1/2$ the label stays absent from all the other patterns of this decomposition. Indeed these patterns are independent of $A$ and its row, and their joint absence probability at a genuine label is $1/(2x)$. The fresh label always stays absent.

Except on failure of some row choice or nonuniqueness or absence over $T$, this witness must occur in the other row union while its label is absent. Thus the same event holds in some pattern there. The exceptions cost at most $(2n+1)e$. By (1),
$$
q/2\le0.05q+(2n+1)e,\qquad q\le10e/p .
$$
This conclusion holds even without the smallness assumption on $q$. Otherwise adding the points one at a time would first exceed $10e/p$ at a value at most $10e/p+e\le10^{-5}p^2$, a contradiction.

Now use the event of a successful choice with some point of the collection absent despite its label being present. Again first suppose $q\le10^{-5}p^2$. At $A$ choose a witness and require that no other pattern of its decomposition contains the label. Also require that no other row of this decomposition has any discrepancy of the first kind. Conditional on $A$ and its row, both requirements together have probability at least
$$
1/2-(n-1)10e/p\ge0.49 .
$$
Outside the same exceptions as before the union row lacks the witness, while $T$ contains the label. A pattern containing the label in the second decomposition must therefore have the same discrepancy. Thus $0.49q\le0.05q+(2n+1)e$, again giving $q\le10e/p$. Adding points one at a time removes the smallness assumption as before.

Together these estimates prove the sparse assertion. In one decomposition of a fair pattern the probability that a choice fails or differs from its canonical row is at most $n(e+20e/p)$ by the union bound over choices. The canonical rows commute with union, so an additional exceptional probability of at most $e$ proves the fair assertion. $\square$

## A useful input criterion

Suppose a law $X$ on the family has pattern law of relative entropy at most $d$ to the sparse product measure, and each individual discrepancy has probability at most $a$ under $X$. Use its conditional law on each supported pattern and any allowed choice otherwise. Then the second test holds with $e=2(a+d)$ or larger. Indeed the extended row experiments have divergence at most $d$ in the direction from $X$ to the product experiment by the chain rule. For any event the squared difference of square roots of its two probabilities is at most the divergence, by grouping into the event and its complement and using $-\log t\ge2(1-\sqrt t)$. Apply this to failure and to each discrepancy. In particular if every one-bit mean in $B$ is at most $p$, then $d=b h(p)-H(X_B)$ suffices by expansion of the divergence, where $h$ denotes binary entropy with natural logarithms.
