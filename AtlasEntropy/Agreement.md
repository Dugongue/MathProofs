# Expected time of parallel agreement under a common sequence of random events

Consider the round question of [Cohen, Collins, Forghani, Garay and Zikas](https://opencryptology.org/2026/1277) and the subsequent [unanimous-abort result](https://opencryptology.org/2026/2745). The first paper already gives expected constant rounds for unanimous abort under its setup assumptions when a constant fraction of parties is honest. The second establishes a lower bound growing with the reciprocal honest fraction. These results do not by themselves determine the full identifiable-abort problem.

Here we study only the probability problem of bounding the last completion time. An example of a sufficient event for one execution is the lucky epoch in [Wan, Xiao, Shi and Devadas, Definition 6.15 and Lemmas 6.16–6.17](https://people.csail.mit.edu/devadas/pubs/dishonest-jacm.pdf). We give a sharp worst-case leading term for a class of **joint** completion events. A bound on the separate waiting times would not suffice. Any application requires an independently justified joint execution satisfying the timing hypotheses as well as the required security and composition properties.

## Model

Fix a finite family $I$ of obligations starting together. At epoch $r$, given the entire past, an observation $x_r$ has a conditional law on a finite set. An observation may include the past, so the law and interpretation of success can vary adaptively. Each obligation $i$ has a fixed binary test $f_i$ on this full observation space. A hit means $f_i(x_r)=1$. Suppose that for every obligation still unhit the conditional probability of a hit is at least the predictable number $\alpha_r\in[0,1]$. Let $T$ be the first epoch by which every obligation has been hit. Earlier completion by other means can only help if these tests continue to be defined with the assumed hit guarantees.

For $S\subseteq I$ let $d(S)$ be the Littlestone dimension of its tests. Equivalently this is the largest depth of a complete binary tree of observations, labelled at the internal vertices, such that each root-to-leaf string of answers is realized by a single test from $S$ along that path. Use $d(\varnothing)=-1$. This dimension uses all observations including their histories. Incompatible histories are allowed in this combinatorial tree, which only enlarges the bound. Write $d=d(I)$ and assume $I$ nonempty.

For any observation $x$, let $S_j(x)=\{i\in S:f_i(x)=j\}$. Both parts have dimension at most $d(S)$, and at least one has smaller dimension by attaching the two witness trees below $x$. This is the only property of the dimension needed.

## Weighted tail theorem

For any $0<c<1$ and integer $r\ge0$, put
$$
 q_j=1-(1-c)(\alpha_j-c)_+,\qquad
 W_r=\prod_{j=1}^r q_j^{-1}.
$$
Then
$$
 \mathbb E[W_r\,1_{\{T>r\}}]\le c^{-d}. \tag{1}
$$
For constant $\alpha>0$ and $c<\alpha$ this gives
$$
 \Pr(T>r)\le \min\{1,c^{-d}[1-(1-c)(\alpha-c)]^r\},
 \qquad
 \mathbb E T\le
 1+\frac{d\log(1/c)+1}{(1-c)(\alpha-c)}. \tag{2}
$$
Indeed sum the exponential bound after rounding up the time $d\log(1/c)/((1-c)(\alpha-c))$, using the geometric series for the remaining tail. All logarithms are natural. More generally (1) bounds the probability of still waiting after a cumulative predictable sum $\sum_{j\le r}(1-c)(\alpha_j-c)_+\ge u$ by $c^{-d}e^{-u}$, for a fixed horizon $r$.

**Proof.** Fix the horizon and work at any history with $S$ a nonempty subset of the currently unhit obligations. We claim that the conditional expected product of the *remaining* weights times the indicator that some member of $S$ survives to the horizon is at most $c^{-d(S)}$. The ambient process is left unchanged when taking subsets. Induct first on the number of epochs remaining, and for the same number on dimension. With no epochs left this is immediate. An empty subset contributes zero.

Let $k=d(S)$, $\alpha$ the current guarantee, $\delta=(\alpha-c)_+$, and let $X$ have the current observation law. Write $D$ for the set of outcomes $x$ with $d(S_0(x))<k$. If $\Pr(X\in D)\ge\delta$, expose the next observation. By induction on the horizon the bound for the product after that step averages to at most
$$
 c^{-k}\big(1-(1-c)\Pr(X\in D)\big).
$$
The current weight cancels the required factor, proving the claim.

Otherwise $\alpha>c$. Use the current law as a fractional cover **without advancing time**. For every $i\in S$,
$$
 \Pr(X\notin D,\ i\in S_1(X))\ge \alpha-\Pr(X\in D)>c.
$$
For $x\notin D$ the set $S_1(x)$ has dimension below $k$. On any realized future path with a surviving member of $S$, the total probability weight of such subsets containing a survivor is at least $c$, by applying the displayed bound to that member. Multiply this pointwise inequality by the remaining weight product and integrate over the actual future. The dimension induction at the **same history** bounds the answer by $c^{-1}c^{-(k-1)}=c^{-k}$. For $k=0$ the second case cannot occur since the lower-dimensional subsets would all be empty. This proves (1). $\square$

## Sharp leading term

For integer $d\ge1$, let $F(d,\alpha)$ be the supremum of $\mathbb E T$ over these processes with dimension at most $d$ and constant guarantee $\alpha$. Then uniformly over such $d$,
$$
 F(d,\alpha)=(1+o(1))\frac{d}{\alpha}\log(1/\alpha)
 \qquad (\alpha\downarrow0).
$$
For the upper bound take $c=\alpha/\log(1/\alpha)$ in (2) for sufficiently small $\alpha$. For the lower bound let $N=\lfloor d/\alpha\rfloor$ and draw independent uniform observations in $[N]$. Use all $d$-subsets as membership tests. Their dimension is at most $d$ since a shattered all-one path has distinct labels and one set must contain them all. Each test has mass at least $\alpha$. Every test has been hit exactly when fewer than $d$ labels remain unseen. The mean waiting time is
$$
 N\sum_{j=d}^N \frac1j\ge N\log((N+1)/d),
$$
by summing the means of the waiting times at each number of unseen labels. This gives the matching leading term. At dimension zero the tests are identical and the exact supremum is $1/\alpha$ by geometric waiting.

## Interpretation for round counts

If a valid parallel execution has an initial cost $a$, at most $b$ rounds per epoch and at most $s$ further rounds after all sufficient events, its expected duration is at most $a+b\,\mathbb E T+s$. This includes the special case of identical sufficient events, and still gives a constant independent of the number of obligations for bounded dimension, bounded costs and a fixed positive success fraction. For example tests requiring a common eligible outcome except for one different excluded label per test have dimension at most one, since at any eligible label at most one distinct test answers zero. Their total intersection can be empty.

If the time comparison is only valid outside an exceptional event of probability $\epsilon$ and the actual time has a deterministic cap $L$, add $L\epsilon$ to the bound, provided the probability model for $T$ is defined unconditionally. Without a cap or a moment estimate one cannot simply discard a rare event in an expectation.

The sharpness example concerns waiting times, with no lower-bound implication for general multiparty computation. A single-execution geometric estimate alone does not supply low-dimensional joint tests, and the argument gives no construction of an identifiable-abort protocol realizing them. The exact round question remains open here.
