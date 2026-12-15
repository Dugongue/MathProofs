# Recovering an optimal fixed strategy from one vertex

Use the finite task construction in *Exact finite encoding of extremal hypergraph numbers* with four erasures and forbidden 4-uniform pattern $F=\{abxy,abxz,abyz\}$. Take $n>5$ address questions and one extra question per four-set. The three edges of $F$ are an arbitrary triple of four-sets on five vertices. The finite encoding theorem gives adaptive depth $n+1$ and says that every sufficient fixed strategy takes all addresses and omits precisely the extra questions of some $F$-free hypergraph $H$ on $[n]$.

Write $R$ for the chosen fixed set, $M=|H|$, and put
$$
 P_* = n+\binom n4-\frac n{16}\binom n3,\qquad
 \Delta=|R|-P_*=\frac n{16}\binom n3-M .
$$
At powers of two $P_*$ is the exact minimum by the skew-symmetric construction in *Three answers, four erasures and one flip*. The following structure holds for all $n>5$.

## 1. A deficit identity and recovery bound

Let $d(T)$ count the omitted four-sets containing a specified triple $T$. Let $N_1$ count the five-sets containing exactly one omitted four-set. Then
$$
 \sum_{|T|=3}\big(d(T)-n/4\big)^2+N_1=n\Delta .
$$
Indeed $\sum_T d(T)=4M$, and $\sum_T d(T)(d(T)-1)$ counts ordered pairs of distinct edges sharing a triple. Every five-set has zero, one or two edges by feasibility. Hence this latter count equals $(n-4)M-N_1$. Expanding the squares proves the identity.

In particular $\Delta\ge0$, and equality requires divisibility of $n$ by four. At equality every triple occurs exactly $n/4$ times and every five-set contains zero or two edges.

Fix a root $v$. Keep all omission decisions on the four-sets containing $v$. Predict the decision on each remaining four-set $B$ by the parity of the four recorded decisions on $\{v\}\cup T$ for $T\subset B$ of size three. The prediction fails precisely when $B\cup\{v\}$ has odd edge count, hence exactly one edge. Averaging the number of failures over $v$ gives $5N_1/n\le5\Delta$. Thus some root recovers all but at most $5\Delta$ decisions. At equality **every** root recovers the entire strategy. This concerns the accuracy of prediction. The predicted family itself need not be feasible at positive deficit.

More generally, call a four-set family even if every five-set has even edge count. The prediction from each root is even, since one may assign zero to triples through the root, assign the recorded root bits to other triples, and take the parity of the four triple bits in each four-set. Summing over a five-set counts every triple twice. Each changed four-set affects at most $n-4$ odd five-sets, so
$$
 \frac{N_1}{n-4}\le
 \min_{H'\ \text{even}} |H\mathbin{\triangle}H'|
 \le\frac{5N_1}{n}.
$$

## 2. An exact description using triples

Assume $4\mid n$ and put $\lambda=n/4$. Fix any root $v$. Strategies of size exactly $P_*$ correspond bijectively to triple systems $J$ on the remaining $n-1$ vertices satisfying all three conditions below.

1. Every pair belongs to exactly $\lambda$ triples.
2. Every four-set contains at most two triples.
3. In every five-set, at most two of its four-subsets contain exactly one triple each.

For necessity take $J=\{T: \{v\}\cup T\in H\}$. The first condition follows from the degree of triples containing $v$. A four-set away from the root together with the root has at most two edges, giving the second condition. By parity the four-set itself is omitted exactly when it contains one triple. Thus feasibility away from the root gives the third condition.

Conversely, use $J$ as the recorded decisions and extend by the parity rule. A five-set through the root contains zero or two edges by the second condition. Any other five-set contains at most two by the third. Thus the extension is feasible. To verify its size, let $m_i$ count four-sets away from $v$ containing $i$ triples of $J$. Counting pairs in triples gives $|J|=\lambda\binom{n-1}{2}/3$. Counting distinct unordered pairs of triples sharing a pair gives
$$
 m_2=\binom{n-1}{2}\binom{\lambda}{2},
 \qquad
 m_1+2m_2=(n-4)|J|.
$$
The number of omissions is therefore
$$
 |J|+m_1
 =\binom{n-1}{2}\frac{\lambda(n-3\lambda)}3
 =\frac n{16}\binom n3 .
$$
This attains $P_*$. Restriction and extension are inverse by construction. The description does not assert existence at every multiple of four.
