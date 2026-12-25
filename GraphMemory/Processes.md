# Recovering capacity from visits to one vertex

For any nonempty finite graph $`G`$ there is a connected graph $`J`$ of diameter two with a unique leaf. At the stationary optimum visits to this leaf are independent with probability

```math
p=\frac{1}{1+\Theta(G)}.
```

This holds at **every weak limit of asymptotically optimal sources**, even when the limiting law itself performs poorly. We determine the exact loss for prescribing any stationary process of visits, and the smallest possible loss at each stationary coupling distance from the independent law. A second extraction works directly on $`G`$ from the tails of a countable hidden state distribution.

## Notation

Equal or adjacent letters are confusable. In a code any two different words have a nonconfusable pair at some site. Write $`\alpha(G^n)`$ for the maximum code size at length $`n`$, setting $`\alpha(G^0)=1`$. All logarithms are binary. Put

```math
A=\Theta(G)=\lim_n\alpha(G^n)^{1/n},\qquad C=\log A.
```

The limit equals the supremum by concatenation. For a stationary law $`\mu`$ on bi-infinite vertex strings let $`D_G(\mu)`$ be the least mutual information rate among jointly stationary copies confusable at every site. Let $`d(H,q)`$ be the minimum mutual information of two confusable copies of a single draw from $`q`$ on the graph $`H`$. We use [the coding identities](Coding.md), with $`\mu_n`$ denoting the law of $`n`$ consecutive letters,

```math
d(H,q)\le\log\alpha(H),\qquad
D_G(\mu)=\lim_n\frac{d(G^n,\mu_n)}n,\qquad
\sup_\mu D_G(\mu)=C.
\tag{1}
```

## A graph with a unique leaf

Form $`Y`$ by adjoining an isolated vertex $`z`$ to $`G`$. For $`J`$, duplicate each original vertex of $`G`$ into a pair of adjacent twins, with all four edges between pairs corresponding to edges of $`G`$. Leave $`z`$ alone and then add a universal vertex $`u`$. This gives the asserted diameter and unique leaf $`z`$. The statements below apply to either $`X=Y`$ or $`X=J`$.

The graph $`Y`$ embeds as an induced subgraph of $`J`$. Projecting the twins to their originals and sending $`u`$ to any fixed original letter preserves all nonconfusable pairs. This projection preserves the indicator of $`z`$, called the tag. It is injective on every code. Applied to a source it can only increase $`D`$, since a confusable coupling after projection lifts to one with the same mutual information by sampling independently on the fibers given the two images. Use (1) on blocks. For inputs supported on the embedded graph the values agree.

For a tag word $`t`$ of length $`n`$ let $`k(t)`$ be its number of zeros. On $`Y`$ the largest code with these tags has size $`\alpha(G^{k(t)})`$, and distinct tag words always distinguish. Hence

```math
\alpha(X^n)=\sum_t\alpha(G^{k(t)}),\qquad
\Theta(X)=1+A.
\tag{2}
```

Indeed the sum is bounded by $`(1+A)^n`$. Replacing $`A`$ by any $`a`$ strictly between zero and $`A`$ gives a lower bound $`(1+a)^n`$ times a positive constant independent of $`n`$, by the limit defining $`A`$.

Write $`B_p`$ for independent Bernoulli tags with one-probability $`p`$, and $`\mathrm{KL}`$ for relative entropy in bits. For any length-$`n`$ code $`\mathcal C`$ on $`X`$, choose a uniform word and let $`Q`$ be its tag distribution. Counting within each tag class gives

```math
\log|\mathcal C|
\le H(Q)+ C\,\mathbb E_Q k
=n\log(1+A)-\mathrm{KL}(Q\Vert B_{p,n}).
\tag{3}
```

In fact with $`N_t`$ the size of each occupied class, the unused slack on the right is exactly $`\mathbb E_Q\log(A^{k(t)}/N_t)`$.

## Exact stationary formula

**Theorem 1.** For every stationary binary process $`T`$ with $`b=\Pr(T_0=1)`$,

```math
\sup_{\mu:\,\mathrm{tag}(\mu)=T} D_X(\mu)
=h(T)+(1-b)C
=\log(1+A)-L(T),
\tag{4}
```

where $`h`$ is entropy rate and

```math
L(T)=\lim_n n^{-1}\mathrm{KL}(T_n\Vert B_{p,n})
=\sup_n n^{-1}\mathrm{KL}(T_n\Vert B_{p,n}).
```

The same formula holds with the supremum replaced by a maximum of the upper semicontinuous envelope $`U_X(\mu)=\limsup_{\nu\to\mu} D_X(\nu)`$ on the same fiber.

**Proof.** On $`Y`$ confusable copies necessarily share the tag word. For a source $`\mu`$ with these tags, write $`q_t`$ for the conditional distribution on the remaining letters at a given tag word $`t`$. By the chain rule and separate minimization within each class,

```math
d(Y^n,\mu_n)=H(T_n)+\mathbb E_{t\sim T_n}d(G^{k(t)},q_t).
\tag{5}
```

The second term is at most $`n(1-b)C`$ by (1). Projection gives the resulting upper bound for $`J`$. Divide by $`n`$ and take limits. The relative entropy identity follows by expanding the product probabilities and using $`h(T)=\inf_n H(T_n)/n`$. In particular the upper bound is upper semicontinuous in $`T`$.

Conversely insert the letters of an independent stationary $`G`$-source $`\eta`$ in order at the zero sites. On each finite interval this means using $`q_t=\eta_{k(t)}`$. These laws are consistent and stationary, since restricting an interval picks a consecutive subword and $`\eta`$ is stationary. This construction also covers the all-one process. Its exact value by (5) is

```math
h(T)+(1-b)D_G(\eta).
\tag{6}
```

Indeed $`d(G^k,\eta_k)-kD_G(\eta)=o(k)`$, whose maximum absolute value through $`k=n`$ is $`o(n)`$. Use (1) to approach (4). A subsequence of the constructed laws converges on every cylinder by compactness. Its limit retains tag process $`T`$ and attains the upper bound for $`U_X`$. This proves the theorem.

Every maximizing law of $`U_X`$ has tag law $`B_p`$ because $`L(T)=0`$ forces equality at every finite length. For $`J`$ every such law also assigns zero mass to $`u`$. Indeed repeat the projection sending $`u`$ to $`z`$. The argument forces the frequency of $`\{u,z\}`$ to be $`p`$ as well.

## The sharp distance cost

Write $`\bar d(T,B_p)`$ for the minimum disagreement probability at site zero in a jointly stationary coupling. Compactness gives the minimum. Put

```math
f(q)=q\log(q/p)+(1-q)\log((1-q)/(1-p))
```

with endpoint values by continuity.

**Theorem 2.** For $`0\le r\le1-p`$ the least possible loss in the sense of an infimum is

```math
\inf_{\mu:\,\bar d(\mathrm{tag}(\mu),B_p)\ge r}
\left(\log(1+A)-D_X(\mu)\right)
=f(p+r).
\tag{7}
```

This also holds with exact distance $`r`$, and both infima become minima for $`U_X`$. No larger distance occurs.

**Proof.** Since $`p\le1/2`$, for $`0\le x\le p`$ we have $`f(p+x)\le f(p-x)`$. The derivative of the difference in the interior is

```math
\log\frac{1-x^2/p^2}{1-x^2/(1-p)^2}\le0.
```

Thus $`\phi(x)=f(p+x)`$ is convex and increasing on $`[0,1-p]`$ and $`f(q)\ge\phi(|q-p|)`$.

For any binary block law $`Q`$ of length $`n`$, draw its bits successively using independent uniform numbers in $`[0,1]`$ with respective thresholds $`q_i`$ given by its conditional probabilities after the realized prefix. Use the same numbers at threshold $`p`$ to draw an independent-letter block. The expected fraction of disagreements $`e_n`$ satisfies

```math
\frac1n\mathrm{KL}(Q\Vert B_{p,n})
=\frac1n\sum_i\mathbb E f(q_i)
\ge\phi\left(\frac1n\sum_i\mathbb E |q_i-p|\right)=\phi(e_n).
\tag{8}
```

For $`Q=T_n`$, concatenate independent paired blocks with a uniform random origin. In a weak subsequential limit the first process has law $`T`$, since each fixed window rarely crosses a boundary. The second process has law $`B_p`$. This proves $`\bar d\le1-p`$ and $`L(T)\ge\phi(\bar d)`$, giving the lower bound. For equality take $`T=B_{p+r}`$. The one-site bias difference forces distance at least $`r`$, achieved by the common uniforms. Apply (4).

For finite codes, (3) and (8) give the identical cost bound with normalized expected Hamming distance in place of $`\bar d`$, minimized over block couplings. In particular a uniformly chosen codeword of any sequence of codes approaching the full rate has tag distribution asymptotically coupled to independent tags with vanishing expected fraction of errors. Each fixed cyclic window at a uniform random origin therefore converges in law to the corresponding independent window, by the union bound.

## Extraction from one trajectory

The selector $`X\mapsto z`$ on the connected examples requires only vertex degrees. The one-letter law of the selected tag under any maximizer of $`U_X`$ has exactly the Turing degree of $`A`$ by $`A=(1-p)/p`$. The same holds for the entire tag law because its cylinder probabilities are products. In particular $`A`$ is computable from the full cylinder law of any such maximizer.

Even a single sampled trajectory computes $`A`$ almost surely, in the sense of Turing reducibility for almost every trajectory. For $`j\ge1`$ average the first $`2^{4j}`$ tag bits. The probability of an error exceeding $`2^{-j}`$ is at most $`2^{-2j}/4`$ by the variance bound. Almost surely all estimates beyond a finite index succeed by summability. Hardwire that index into the reduction for this trajectory. This argument gives no uniform choice of the index from the trajectory. It also gives no upper bound on the degree of the full sample.

## Recovering capacity from countable memory

This part applies to every nonempty finite graph $`G`$ itself. Let a stationary countable Markov chain emit a vertex independently at each time conditional on the state path, using a distribution depending only on the current state. Write $`\mu`$ for the output law, $`v`$ for the number of vertices, and $`\epsilon_K`$ for the stationary mass outside any chosen set of at most $`K`$ states.

**Theorem 3.** At every $`n\ge1`$,

```math
D_G(\mu)\le\frac{\log\alpha(G^n)+\log(K+1)}{n}
+2\epsilon_K\log v.
\tag{9}
```

In particular if this law attains capacity, any modulus for tightness of the state distribution computes $`\Theta(G)`$. It suffices to know, for each $`j`$, a bound on the number of states carrying mass at least $`1-2^{-j}`$ in total. Neither their names nor the transition probabilities are required.

**Proof.** Consider $`\ell`$ successive blocks of length $`n`$. Record the hidden states at the $`\ell+1`$ cuts, using the state at the first site to the right of a cut. Replace every state outside the chosen set by one common symbol. Call the resulting record $`R`$. A block is good if neither endpoint was replaced. Given $`R`$, the good output blocks are mutually independent and independent of the whole list of bad outputs. Indeed conditioning on the complete cut states gives independent bridges by the Markov property. Each good bridge law depends only on two endpoints visible in $`R`$, so its factor can be taken outside the average over unrecorded states.

Share $`R`$ in both copies, share the entire collection of bad outputs identically, and use independent minimum-information confusable couplings on the good blocks conditional on $`R`$. This gives the required two block marginals. Revealing $`R`$ costs at most $`(\ell+1)\log(K+1)`$ bits of mutual information. Given $`R`$, each good block costs at most $`\log\alpha(G^n)`$ by (1) and all bad blocks together at most their total length times $`\log v`$. Each block is bad with probability at most $`2\epsilon_K`$. Divide by $`\ell n`$ and take the limit in (1) to prove (9).

Since $`n^{-1}\log\alpha(G^n)\le C`$, at an optimizer a tightness modulus gives arbitrarily short two-sided intervals for $`C`$ by first choosing $`K`$ and then $`n`$. Each finite independence number is decidable by its finite definition. For example, a computable stationary mass function on a numbered state space admits such a modulus by summing until the desired strict lower bound holds.

**Uniform version.** An oracle computes $`\Theta(G)`$ if and only if it can supply bounds $`K_j`$ with the following property. For each $`j\ge1`$ there exists a countable Markov presentation as above satisfying

```math
D_G(\mu)\ge C-2^{-j},
\qquad
\epsilon_{K_j}\le 2^{-j}.
```

The oracle need only give the bounds. One direction follows immediately from (9), adding $`2^{-j}`$ to the upper endpoint. For the converse, with $`C`$ known choose a finite-state source with a certified rate within $`2^{-j}`$ by the following construction.

For complete $`G`$ use one state. Otherwise fix two nonconfusable letters. For an integer $`s\ge2`$ take blocks of length $`s^2`$. Prescribe the first letter of the pair at positions $`0,\ldots,s-1`$ and the other at $`s,2s,\ldots,(s-1)s`$. Differences between the second and first sets give $`1,\ldots,(s-1)s`$, whose positives and negatives cover all nonzero residues modulo $`s^2`$. Thus two confusable concatenations must have equal phase. Fill the remaining $`(s-1)^2`$ sites by independent uniform choices from a fixed maximum code of that length, one choice per block. Equal phase forces equal codewords in a confusable joining. With uniform phase the resulting stationary source has $`D`$ equal to its entropy rate $`\log\alpha(G^{(s-1)^2})/s^2`$, since conditioning on the phase costs only a bounded entropy and the only joining allowed is diagonal. A Markov presentation tracks the phase and current word, with $`s^2\alpha(G^{(s-1)^2})`$ states. These rates converge to $`C`$, so one can find a strict approximation using the oracle and take this entire state count as $`K_j`$.

Thus countable hidden states with a prescribed tail bound and finite states have the same oracle requirement for this approximation problem. The individual-graph constructions recover the degree of an existing capacity. They do not exhibit a finite graph whose ordinary capacity has halting degree.
