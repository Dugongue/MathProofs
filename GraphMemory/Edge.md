# One edge changes the effective attainment problem

Two graph letters are confusable if equal or adjacent. Write $`D_G(\mu)=2h(\mu)-\max h(X,X')`$ over jointly stationary pairs with both marginal laws $`\mu`$ and confusable letters at every site. This is the least mutual information rate of such a pair. Use bits throughout.

**Theorem.** There are connected diameter-two graphs $`G_0\subset G_1`$ on the same 2017 vertices differing by one edge with the following properties.

1. For every $`n`$ and auxiliary finite graph $`W`$ the two independence numbers $`\alpha(G_i^n\boxtimes W)`$ agree. Products are strong. Both capacities are $`16\sqrt{63}`$, and neither graph attains capacity in any finite power.
2. On both graphs the unrestricted stationary maximum is $`C=\log(16\sqrt{63})`$. It is attained by a computable mixing source. No finite hidden Markov law attains it.
3. Uniformly from any increasing rational approximation to $`\rho\in[0,1]`$ one obtains a computable mixing law $`\mu`$ on the common alphabet, a finitary factor of independent finite-alphabet letters, with

```math
h(\mu)=D_{G_0}(\mu)=C,\qquad D_{G_1}(\mu)=C-\frac{1-\rho}{504}.
\tag{1}
```

Thus every upper semicomputable loss between zero and $`1/504`$ occurs under a fixed edge insertion applied to actual maximizers. Deciding whether a computable maximizing source of entropy $`C`$ remains optimal is $`\Pi^0_2`$-complete under this promise.

There is also a 17-vertex example with common capacity eight, loss $`(1-\rho)/4`$ and sources finitarily isomorphic to independent uniform symbols on eight letters. Here finite-state maximizers exist.

## The edge and the observation

Use sixteen letters $`(z,v,r,b)`$ of four bits. For each pair $`(z,v)`$ take the path in the order

```math
(r,b)=(0,1),\ (1,1),\ (0,0),\ (1,0).
```

There are no edges between paths. Call this graph $`T_0`$. In layer $`(0,0)`$ join the endpoints to obtain $`T_1`$. Both graphs have a partition into eight cliques indexed by $`(z,v,b)`$ and a common eight-code obtained by fixing $`r=0`$. They therefore contribute the exact multiplier $`8^n`$ in every strong power with any auxiliary graph, by partitioning into cliques and projecting a code within each part, and by taking product codes.

Take independent fair bit streams $`z,r,b`$. From $`z`$ form a stationary forest where each site $`j`$ is either marked or points to one site $`i<j`$. Require a shift-equivariant rule with individual decisions computable by almost surely finite inspection. A site is pinned if its ancestral path reaches a mark. Put

```math
v_j=
\begin{cases}
r_j&\text{at a mark},\\
r_j\oplus r_i&\text{at a pointer to }i.
\end{cases}
```

Conditional on the entire $`z`$ track, $`v`$ is uniform product. In any nonempty finite sum of distinct rows modulo two the greatest index contributes its $`r`$ bit once. Reading $`(z,v,r,b)`$ gives a finitary isomorphism with inverse deleting $`v`$. Its entropy rate is three. Cylinder probabilities are computable because cylinders certifying each finite answer are effectively enumerable and the probabilities sum to one.

Use a side graph $`F`$ with a computable mixing input $`Y`$ independent of the bit streams. Suppose that every confusable stationary joining of $`Y`$ is diagonal and $`h(Y)=\log\Theta(F)`$. Fix a letter $`y_*`$ of probability $`\pi>0`$. Use $`F\boxtimes T_0`$ and add the single edge at $`y_*`$ joining the copies of the specified endpoints. The graphs lie between $`F\boxtimes T_0`$ and $`F\boxtimes T_1`$, so all the indicated independence numbers agree. The small version uses a singleton $`F`$.

## Why one edge suffices

In any confusable stationary joining of this product input the two $`Y`$ tracks agree, since the new edge projects to equality in $`F`$. The $`z,v`$ tracks agree. Thus $`r_j\oplus r'_j`$ is inherited along pointers and vanishes at pinned sites.

The controls $`U=(Y,z,v,r)`$ have entropy rate $`h(Y)+2`$ and contain the common factor $`(Y,z,v)`$ of that same rate. The two controls jointly still have that rate by subtracting the entropy of the common block from the sum of individual block entropies. Add the indicator of pinned sites, a measurable factor of $`z`$, without changing the rate. Denote these joint controls by $`L`$.

In every such joining **each individual data bit is fair conditional on the joint controls**. Indeed $`h(L,b)\ge h(U,b)=h(L)+1`$ by the first marginal. Thus $`H(b_{[1,n]}\mid L_{[1,n]})/n\to1`$. For any fixed radius the chain rule bounds the limit above by the entropy of one bit given the control window of that radius, dropping boundary terms of vanishing relative size. That entropy is one at every radius and the assertion follows by increasing the windows. The same holds on the second side.

On opposite $`r`$ sides of a path only one of the two off-diagonal pairs of $`b,b'`$ is allowed, with direction depending on $`r,r'`$. A coupling of fair bits gives the two off-diagonal cells equal masses. Thus $`b=b'`$ almost surely outside the completed square, including identical $`r`$ where equality is already forced. On pinned sites equality holds even in the square. The only possible extra bit of joint data entropy occurs at sites with

```math
Y_j=y_*,\quad z_j=v_j=0,\quad j\text{ unpinned}.
```

Their probability is $`\pi(1-\rho)/4`$ where $`\rho=\Pr(0\text{ pinned}\mid z_0=0)`$, using independence of $`v`$ from $`z`$. The block entropy bound follows by conditioning on $`L`$.

For equality use identical $`Y,z`$ and flip $`r`$ on all unpinned sites on the second track. This conditional translation preserves the product law and leaves $`v`$ unchanged. Copy $`b`$ except at the displayed sites, where a fresh independent bit is used. Both marginals are correct and the joining is stationary. Conditional on the full controls the data have the stated entropy. Without the added edge the data agree everywhere and the diagonal attains the bound. Thus the values are $`h(Y)+3`$ before and $`h(Y)+3-\pi(1-\rho)/4`$ after.

## Prescribing the conditional pinned mass


Take a two-sided string $`z`$ of independent fair bits. We construct a translation-equivariant random forest on the integers. Each site $`j`$ eventually receives a mark or a pointer to one site $`i<j`$. A marked component is finite, contains one mark, and every vertex in it reaches the mark by following pointers. We require

```math
\Pr(0\text{ belongs to a marked component}\mid z_0=0)=\rho.
\tag{3}
```

The decision at a site will be finitary even when membership in a marked component cannot be determined effectively.

Initially each vertex is a live singleton. At every finite stage each live component is finite with its leftmost site as leader. Exactly the live leaders remain undecided. All other components outside the live family are finished and never touched again. The entire finite-stage component of any given site will be computable from $`z`$ by almost surely finite inspection. Every binary event so decided has computable probability. Indeed the cylinders certifying each answer are effectively enumerable and their two unions are disjoint of total measure one. Finite cylinder unions give simultaneous lower and upper approximations.

Clip the supplied approximation at stage $`s\ge1`$ to $`[0,1-2^{-s}]`$, giving increasing rational targets $`q_s`$ tending to $`\rho`$. Suppose the finished mass, the conditional probability site zero is finished given $`z_0=0`$, is $`p\le q_s`$ before stage $`s`$. Select whole live components to finish so that the new conditional finished mass satisfies

```math
q_s-2^{-s}<p'\le q_s.
\tag{4}
```

At each live leader $`j`$ read the real with binary digits $`z_j,z_{j+1},\ldots`$. On the event that site zero is live the real of its leader has no atoms, since any specified value has probability zero even after taking a countable union over all possible leaders. Thus selecting components with leader real below a dyadic threshold varies the finished mass densely from $`p`$ to one. These comparisons terminate almost surely and conditional candidate masses are computable. Search simultaneously for a certificate that $`p>q_s-2^{-s}`$, in which case selecting nothing is allowed, or a threshold giving both inequalities strictly in (4). One succeeds by continuity. Mark the selected leaders and freeze their entire components.

Next group the remaining components. The remaining leaders have positive intensity. Otherwise almost surely there would be none anywhere, contradicting positive remaining site mass. Choose a word of length $`s`$ whose occurrence starting at a remaining leader has positive probability. One exists and strict positivity can be recognized by lower approximation. Retain the leaders where this word occurs. They have intensity at most $`2^{-s}`$ and occur unboundedly in both directions almost surely by ergodicity.

Group remaining leaders in order, from one retained leader up to but excluding the next retained leader. Give each nonretained leader a pointer to the immediately preceding remaining leader. Merge each group of components, keeping its first leader undecided. Every new pointer goes left. Scanning to the adjacent retained leaders and inspecting the intervening finite components terminates almost surely. This proves the finite-stage induction.

After stage $`s`$ the probability that a given site is undecided is at most $`2^{-s}`$ unconditionally. Almost surely all sites receive decisions, by countability. Marked components are frozen permanently and any finite path to a mark already occurs at a finite stage. Each unmarked component is infinite since pointers strictly decrease. Equation (4) and continuity from below give (3).

## The side graph forcing infinite memory

Use the 126-vertex graph and ordinary stack source of [Information across cuts](Coding.md), taking all the shifts there equal to zero. We recall the inputs proved there. The side graph $`F`$ consists of complementary graphs $`P,Q`$ on 63 colors. Its signs are the two parts, and at fixed signs with sum $`S_n`$ the largest code has size

```math
2^{nA-t|S_n|},\qquad A=\tfrac12\log63,\quad t=A-\log7>0.
\tag{2}
```

Summing over signs gives strictly less than $`2^{n(1+A)}`$ at each positive length and exponential rate $`1+A`$. The source $`Y`$ pairs independent fair signs by first return of the walk from a plus. It gives both sites of each pair a common independent uniform color. It is a computable finitary factor of independent finite-alphabet letters, mixing, of entropy rate $`1+A`$, and has only the diagonal confusable self-coupling. We also use the finite and stationary bounds established in [the same proof](Coding.md). Minimum confusable mutual information for an arbitrary law on a finite graph is at most the log of its independence number. The normalized block minima converge to $`D`$, which is therefore at most the logarithm of ordinary capacity.

Each letter has probability $`1/126`$, since both fresh and copied colors are uniform given the signs. This choice of $`Y`$ therefore proves (1) with either product graph before adding a universal vertex. The endpoint $`\rho=1`$ yields a common maximizer.

## No finite state attains the larger example

In either product graph the bound (2) gains a factor $`8^n`$ at fixed signs by the clique argument. Write $`D`$ for its stationary functional.

For any stationary input let $`\sigma`$ be its sign process, and let $`S_n`$ now be its signed sum in a length-$`n`$ window. Sharing the sign block between two copies and coupling conditionally within each sign class using the finite coupling inequality gives

```math
D(\mu)\le h(\sigma)+A+3.
\tag{5}
```

Indeed the resulting block mutual information is bounded by $`H(\sigma_{[1,n]})+n(A+3)-t\mathbb E|S_n|`$, and normalized minimum block mutual information tends to $`D`$. Thus every maximizer has independent fair signs.

For an $`m`$-state hidden Markov law there is the stronger estimate, at **each** length,

```math
nD(\mu)\le \log m+H(\sigma_{[1,n]})+n(A+3)-t\mathbb E|S_n|.
\tag{6}
```

To prove it, first use a fixed tiling into length-$`n`$ blocks. In both copies share the Markov states at the left boundaries of all blocks, using the original joint law of this sampled chain. Given those states the marginal blocks are independent Markov bridges, including the reading at the left endpoint and excluding the right endpoint. In each bridge share the sign string according to its conditional law and couple the two output words with least mutual information given those signs and the endpoint states. Use independent choices for different bridges conditional on the boundary chain. This gives the original marginal laws and guarantees confusability. Average over a uniform phase to get stationarity.

For $`l`$ consecutive whole blocks, revealing the $`l+1`$ shared states costs at most $`(l+1)\log m`$ bits in mutual information. Given these states the block contributions add. Within each block the sign entropy conditional on the endpoints averages at most the unconditional block sign entropy. The remaining conditional mutual information is bounded by (2) with the multiplier and the finite coupling inequality for the conditional word law. Averaging gives the stated expression per block in the limit. For an arbitrary long interval include the at most two partial blocks in whole ones and reveal the phase at cost at most $`\log n`$. This proves (6).

At fair independent signs $`\mathbb E|S_n|`$ grows on the order of $`\sqrt n`$ by the central limit theorem and Cauchy–Schwarz. Hence (6) contradicts attainment at fixed $`m`$.

## Diameter and effective conclusions

In both sizes add a universal vertex to each graph. Projecting it to a fixed original letter preserves every distinction, also in products with arbitrary auxiliary graphs. Thus code sizes are unchanged by projection and inclusion. Any stationary law has at most the $`D`$ of its projection, because a confusable coupling of projected blocks lifts by conditionally independent sampling on the fibers to a confusable coupling with the same mutual information. Projection preserves the hidden state bound. The exhibited laws avoid the new vertex. This gives the stated connected graphs of diameter two.

On computable inputs of the promised entropy the value after the edit is lower semicomputable. Indeed the maximum finite joint block entropy is uniformly upper semicomputable. In the finite probability simplex, strict upper bounds are certified by finite open covers witnessing either violation of a marginal or support constraint or strict satisfaction of the entropy bound. The constraints have computable coefficients and entropy is computably continuous. Take the infimum over normalized block lengths and subtract from twice the promised entropy. Thus equality to the computable maximum $`C`$ is the countable conjunction of the effectively recognizable inequalities $`D>C-2^{-k}`$.

Take $`\rho`$ equal to the sum of $`2^{-i-1}`$ over the natural-number inputs $`i`$ on which a given program halts. Then equality holds exactly for total programs, a $`\Pi^0_2`$-complete condition since on input $`i`$ a program can search for a witness $`j`$ to any decidable relation $`R(i,j)`$. For an individual example instead take $`\rho=\frac12\sum_{i\in K}4^{-i}`$ for the halting set $`K`$. Each weight is three times the sum of its successors, so approximations recover membership successively and conversely. This puts halting degree in the response of a specified exact optimizer. Reoptimizing removes the loss.
