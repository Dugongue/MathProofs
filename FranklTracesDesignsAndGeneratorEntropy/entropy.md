# Recovering hidden generator choices in union-closed families

**Theorem.** Let a nonempty finite indexed system of $m$ sets be linear, meaning that distinct generators intersect in at most one point. Suppose every point belongs to exactly three generators and every generator has size at least five. Let $\mathcal F$ consist of all distinct unions, including the empty union. Then
$$
                       \log_2|\mathcal F|>\frac{29}{36}m.
$$
If there are nonnegative weights on the points summing to one on each generator, the weighted mean frequency of points in $\mathcal F$ exceeds one half. In particular **every uniform system of this type of size $k\ge5$ satisfies the union-closed sets conjecture**, with ordinary mean frequency strictly greater than one half. Removing the empty set preserves this frequency conclusion.

The [earlier large-generator and high-girth bounds](https://itsdavis.com/solved-conjectures/docs/frankl-formalization/) concern every point for $k\ge15$ or under an incidence girth restriction. Here the mean bound requires no additional girth restriction. The crucial saving comes from decoding the generator choices in random order using both the union and the choices already revealed.

## 1. Entropy of the union

Form the triple system on generator indices with a triple for each point consisting of its three indices. Distinct triples share at most one index. Write $e_x$ for the triple corresponding to $x$. For an index subset $W$, put
$$
                   C(W)=\bigcup_{e_x\subseteq W}e_x .
$$
The union of the generators outside $W$ misses exactly those $x$ with $e_x\subseteq W$. These triples determine $C(W)$ and are recovered as the triples contained in $C(W)$. Thus the possible cores $C(W)$ are in bijection with $\mathcal F$.

Choose indices independently into $W$ with probability $p=2/3$. Put $C=C(W)$ and $s=1-p^2=5/9$. Write $h$ for binary entropy in bits. We bound $H(W\mid C)$ by the chain rule in an independent uniformly random order of the indices. At index $i$ the decoder knows $C$, the order and all preceding bits. It knows that $i$ is selected if $i\in C$. If $i\notin C$ but both other indices in some triple through $i$ are known selected, then $i$ is unselected. Here known selected includes membership in $C$ and earlier positive bits.

Call all remaining cases undecided. The probability that $i$ is undecided and selected is at most
$$
                         p s^5<9/250,
$$
since five fixed triples through $i$ have disjoint opposite pairs and none can be fully selected on its opposite pair.

Condition now on $i$ unselected. With probability $s^5$ none of the five pairs is fully selected. Otherwise an undecided case requires some fully selected pair with at least one endpoint outside $C$ and later than $i$. For each of the ten choices of endpoint $j$, the probability that its pair is selected and $j\notin C$ is at most $p^2 s^4$. Indeed four further triples through $j$ have disjoint opposite pairs avoiding the entire original triple by linearity. Each such pair must fail to be selected. The order is independent, so requiring $j$ later than $i$ multiplies the bound by $1/2$. The union bound therefore gives
$$
 \Pr(i\text{ undecided})\le p s^5+(1-p)(s^5+5p^2s^4)
                      =s^5+\tfrac53 p^2s^4<1/8 .
$$

On an undecided history with conditional probability $t$ of selection, use the entropy tangent at $1/4$,
$$
                         h(t)\le\log_2(4/3)+t\log_2 3 .
$$
On other histories the conditional entropy is zero. Averaging and summing gives
$$
 \frac{\log_2|\mathcal F|}{m}\ge\frac{H(C)}m
 \ge h(2/3)-\tfrac18\log_2(4/3)-\tfrac9{250}\log_2 3
 >\tfrac{29}{36}.
$$
For the strict inequality use $19/12<\log_2 3<8/5$, from $3^{12}>2^{19}$ and $3^5<2^8$, and $h(2/3)=\log_2 3-2/3$.

## 2. From support size to frequency

Now take $C$ uniformly among possible cores. Write $a_x=\Pr(e_x\subseteq C)$, the absence frequency of $x$. Its triple restriction has entropy at most
$$
           H(C|_{e_x})\le g(a_x),\qquad g(a)=h(a)+(1-a)\log_2 7,
$$
by grouping the seven patterns other than the full one. For weights $w_x$ as in the theorem, the entropy chain rule in any fixed index order gives
$$
 \log_2|\mathcal F|=H(C)\le \sum_x w_x H(C|_{e_x})
 \le \frac m3\, g\left(\frac3m\sum_x w_x a_x\right).
$$
Indeed conditioning on preceding indices inside one triple gives at least the conditional entropy using all preceding indices, and the weights on each index sum to one. Also $\sum_x w_x=m/3$ and $g$ is concave. If weighted mean absence were at least one half, the last bound would be at most
$$
            \frac m3(1+\tfrac12\log_2 7)<\frac{29m}{36},
$$
since $g$ decreases above $1/8$ and $7^6<2^{17}$. This contradicts Section 1. For uniform generators take $w_x=1/k$.

## 3. Scope

More generally, if $\sum_{x\in G}w_x\le1$ on every generator $G$, add singleton restrictions of entropy at most one with the missing weights. For $W_0=\sum_x w_x>0$, weighted mean absence at least one half would imply
$$
              \log_2|\mathcal F|\le m-W_0(2-\tfrac12\log_2 7).
$$
Thus $W_0\ge 7m/[36(2-\tfrac12\log_2 7)]$ suffices. A large minimum generator size alone does not supply such weights. For example take triples indexed by the edges of a complete bipartite graph with equally large parts, adjoining to each edge a third index given by its color in a proper edge coloring. Partition each perfect matching of a one-factorization into blocks of five edges, with separate colors per block, taking the part size divisible by five. This gives a linear triple system with minimum degree five, but the total permissible weight is at most the part size while the number of color indices grows quadratically.

The proof concerns the family generated by the given sets. Extra unions from additional generators need not preserve its probability distribution. The bounds do not establish the conjecture for arbitrary union-closed extensions or the remaining small uniform sizes.
