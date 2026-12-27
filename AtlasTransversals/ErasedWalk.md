# A proposed strict upper bound for the three-dimensional loop-erased walk exponent

ProofAtlas 437 asks for the exact growth exponent $\beta$. Here is a proof proposal for the weaker strict inequality $\beta<5/3$. The gap obtained is not explicit. The central step uses a single tilted law across many scales, so the losses from strict convexity can be added without an independence assumption. The argument needs independent review, especially the application of the separation estimates to restricted prefix events.

## Notation and inputs

Let $N$ be dyadic and $S,Y$ independent simple random walks from zero on $\mathbb Z^3$ run to first exit of the open Euclidean ball $B(N)$. Put $\eta=\mathrm{LE}(Y)$ and write $A$ for avoidance of $\eta$ by $S$ after time zero. Let $E(N)=\Pr(A)$. For dyadic radii use

$$
E(N)\asymp N^{-\alpha},\qquad \alpha=2-\beta\ge1/3 .
$$

See [Li and Shiraishi, one-point estimates](https://arxiv.org/abs/1807.00541) and [Shiraishi, growth exponent](https://arxiv.org/abs/1310.1682). Numbering below refers to the latter arXiv text. Use the separation event of (6.8) reflected if needed so that outside $B(3N/4)$ the erased path lies in $x_1\ge 2N/3$ and $S$ in $x_1\le-2N/3$. Set

$$
W=\Pr(A\cap\mathrm{Sep}(N)\mid\eta),\qquad \mu=\mathbb E W\asymp E(N)
$$

by Theorem 6.1.5. Let $\mathcal F_r$ reveal $\eta$ to its first exit of $B(r)$ and put $M_r=\mathbb E(W\mid\mathcal F_r)$.

We record the precise consequence of separated gluing that is needed. Call the two prefixes through first exit of $B(r)$ good if disjoint apart from their common start (with no return by $S$ to zero) and if outside $B(4r/5)$ they lie in $x_1/|x|>3/4$ for $\eta$ and $x_1/|x|<-3/4$ for $S$. Write $q_r$ for the probability over the $S$ prefix given the erased prefix that they are good. For large dyadic $r\le N/32$,

$$
\mathbb E q_r\ge c E(r),\qquad M_r\ge c q_r E(N)/E(r). \tag{1}
$$

Here are details on the conditioning in (1). In the proof of Shiraishi's Proposition 6.2.4 take $m=4r$. Goodness is event (a), and (6.42) gives the first bound. Intersect (a) with **any** event $D\in\mathcal F_r$. The estimate there for the two middle pieces in their respective widened cones is conditional on the actual two initial and two terminal pieces satisfying (a) and (c), so its positive constant is unchanged. Specifically the terminals start at last visit to $B(4r)$, in the opposite narrow caps with the tails avoiding each other and the other widened cone. For the ordinary walk the intermediate bridge is confined by Lemma 6.2.3. For the erased walk the bridge is the loop erasure of a bridge avoiding the two fixed pieces except at the attaching endpoints, by the two-ended domain Markov rule. The same lemma applies with those pieces as obstacles. The two bridges are conditionally independent. The widened cones start at $4r/5$ and end at $5r$.

The bounded-factor comparison for the initial and terminal pieces used immediately before (6.42), citing [Masson, Proposition 4.6](https://arxiv.org/abs/0806.0357), holds for arbitrary events in the two pieces. Thus

$$
\Pr(A\cap D)\ge c\Pr(\text{good at }r,D)\Pr(\text{event (c)})
\ge c'\mathbb E[1_D q_r]\, E(N)/E(r).
$$

The second inequality uses (6.43), Proposition 6.2.2 and fixed-ratio comparability. Finally (6.13)–(6.15) give final separation with uniformly positive conditional probability on avoidance given the actual two prefixes through radius $N/2$. Sum over those prefixes compatible with $D$. This proves the second bound in (1), without conditioning on a specific continuation of either walk.

## An event on the erased path alone

For each sufficiently large fixed dyadic $K$ and $R=Kr\le N/32$, there is an event $T\in\mathcal F_R$ such that on $q_r>0$,

$$
\Pr(T\mid\mathcal F_r)\ge p_K>0,\qquad
q_R\ge c_0 q_r\quad\text{on }T . \tag{2}
$$

Only $p_K$ and the lower cutoff on $r$ may depend on $K$. Require the continuation up to $R$ to stay in the positive cone $x_1/|x|>1/2$ outside $B(0.9r)$, and wherever $|x|\ge 4r$ to stay within distance $\varepsilon r$ of the positive first axis. The width $\varepsilon=\varepsilon(K)>0$ will be small.

For the first bound the domain Markov rule continues the erased path by erasing a walk from its tip conditioned to avoid the old path up to exit of $B(N)$. Throughout this step the old path as an obstacle excludes its tip. Returns to the tip are allowed, since the loops there are erased and the final excursion has the law conditioned to avoid a return as well. There is a uniform probability under this conditioning to reach $2r$ through the indicated broad cone without dipping inside $0.9r$. To detail this step, let $z$ be the tip and $y$ the positive axial point at radius $4r-1$. Stop an ordinary walk at $2r$ and write $u$ for its probability of reaching there before returning to the old path. The probability of reaching $y$ before the old path and before exiting $B(5r)$ is at least $cu/r$. Indeed from any point on the $2r$ boundary the probability of hitting $y$ in the annulus between $1.2r$ and $5r$ is at least $c/r$, by the interior Green estimate. This estimate also follows by reaching a small fixed relative neighborhood of $y$ along a chain of balls and applying the free Green asymptotic $G(x,y)\sim c/|x-y|$ with the exit term subtracted in a ball about $y$. Lemma 6.2.3 with $\kappa=1/2$, $a=0.9$, $b=5/4$ and empty outer obstacle confines a constant fraction of this hitting mass to the cone. From $2r$ even the unrestricted hitting probability is at most $C/r$. Hence the confined first portion has probability at least $c'u$.

From $2r$ route the walk toward the positive axis before $4r$, then through the thin tube up to $2R$, and require no return to $B(3R/2)$ thereafter. This costs a positive factor depending only on $K,\varepsilon$, by the invariance principle in fixed open corridors and transience with the Green asymptotic. At the $2r$ boundary the first portion might end arbitrarily near the cone wall. For this reason take a slightly wider cone in the definition of $T$ up to $4r$, say $x_1/|x|>1/3$. The initial estimate still uses $1/2$. The required raw continuation avoids the old path. The conditioning denominator is at most $u$, and erasing only removes points, proving the first assertion.

For the second bound start with any good ordinary prefix at $r$. Extend it out to $16r$ in the negative cone, remaining outside $0.9r$, ending near the negative axis. Continue to $R/4$ without returning inside $5r$. From $R/4$ route it to the negative pole by radius $R/2$, staying outside $R/8$, and out to $R$ within the negative narrow cone thereafter. Without tube avoidance the total probability is bounded below independently of $K$ for $K$ large. This follows by the same corridor estimates and the positive probability from $16r$ of never hitting $B(5r)$. The last routing may begin at any angle and uses the connected annulus. From the negative cap at $16r$ the probability of hitting the thin positive tube before exit of $B(R)$ can be made smaller than half this lower bound for each fixed $K$ by reducing $\varepsilon$ and then taking $r$ large. Indeed in Brownian scaling a finite axial segment is polar by projection to two dimensions and the strong Markov property (the axial coordinate at time zero is negative). Closed tube hitting has the corresponding upper bound by weak convergence, uniformly by compactness of the starting cap. One may first truncate time using tightness of exit times. Thus the loss is uniformly bounded. These extensions avoid the entire specified erased prefix and give goodness at $R$, proving (2).

## Entropy increment

Let $P$ be the law of $\eta$ and $Q$ the law of density $W/\mu$. By (1) and (2), on $T$ one has $M_R\ge a_K q_r$ where $a_K=c E(N)/E(R)$ with $c$ independent of $K$. Restrict to histories

$$
D=\{q_r>0,\ M_r\le a_K q_r/2\}.
$$

Since $\mathbb E M_r=\mu$, the integral of $q_r$ off $D$ is at most $2\mu/a_K\le C E(R)$. Choose $K$ once and for all so this is at most half the lower bound for $\mathbb E q_r$. This is possible by the power estimate. Hence

$$
Q(D\cap T)\ge p_K a_K\,\mathbb E[1_D q_r]/\mu\ge c_K>0 .
$$

On $D\cap T$ the conditional density increment $L=M_R/M_r$ is at least two, ignoring histories of zero $Q$ mass. Thus the increment of relative entropy is

$$
\mathbb E_Q\log L
=\mathbb E_Q\left[\mathbb E_P[L\log L-L+1\mid\mathcal F_r]\right]
\ge(\log 2-1/2)Q(D\cap T).
$$

Use $0\log0=0$. This comparison is on the entire conditional law, including the complement of the tube. Summing along consecutive powers of $K$ gives $D(Q\Vert P)\ge c_1\log N-O(1)$ for some $c_1>0$. Jensen under $Q$ yields

$$
\mathbb E_P W^3\ge \mu^3\exp(2D(Q\Vert P))\ge c\mu^3 N^{2c_1}. \tag{3}
$$

## A third moment count for separated escape

We give the needed bound directly, following the first-intersection ordering in [Lawler, Sun and Wu, discussion of the first point visited](https://arxiv.org/abs/1608.02987). Let two fresh independent walks $X,V$ start uniformly in $B(10N)$ and stop on exiting this ball. Count a pair of times $j,k$ before exit with $X_j=V_k=x\in B(N)$ only if the three paths after $j$ on $X$, after $k$ on $V$, and before $k$ on $V$ all avoid $\mathrm{LE}(X[0,j])$, excluding the joining time itself. There is at most one such pair. The erased prefix survives, $x$ is the first point along the final erased walk visited by $V$, and $j,k$ are the last visits to it.

For fixed $x$, sum the prefix weights over all lengths and starting points. After factoring out $|B(10N)|^{-2}$, reverse the $V$ prefix by symmetry. Replace the erased $X$ prefix in law by the reversal of the erasure of a walk from $x$ with arbitrary stopping index before exit, summed with unit weight over all such indices. To verify this reversal for each fixed endpoint, the total walk weight with a given simple erasure is its step weight times the product of diagonal Green functions at its successive vertices, killing on leaving the ball or visiting earlier vertices. This includes the final vertex since loops there are allowed. By the cofactor formula the product telescopes to a ratio of determinants depending only on the vertex set. Thus reversal preserves the summed weight. All four arms now run from $x$, the two reversed prefixes summed over their terminal indices and the other two run to exit.

Translate the radius-$N$ experiment defining $W^3$ to $x$. Use the reversed $X$ arm as $Y$ and the other three arms as independent $S$ walks. Require avoidance and separation for all three. On the raw $Y$ arm allow the summed stopping index to be its first exit time from $B(x,N)$ plus any integer from one to $N^2$, keeping the extension in the positive half-space of relative first coordinate $>N/2$ and at distance between $0.85N$ and $2N$ from $x$. This costs a uniform positive factor for each index by diffusive scaling. On the reversed $V$ arm allow the same range of additional times in the opposite half-space with coordinate $<-N/2$ and the same inner and outer distance bounds. The sums are legitimate since for any given prefix the first exit time is uniquely determined. On each remaining arm route from the negative exit cap out beyond radius $3N$ in the negative half-space with coordinate $<-N/2$ while staying outside $B(x,0.85N)$, then avoid $B(x,2N)$ until exit of the large ball, again at constant cost. These independent extensions preserve the required avoidance, since extending a raw walk leaves its new erasure inside the old erasure union the added segment. Thus

$$
1\ge c\, |B(N)|\,|B(10N)|^{-2}N^4\,\mathbb E W^3,
\qquad \mathbb E W^3\le C/N .
$$

Combining with (3) gives $3\alpha\ge1+2c_1$, hence $\beta\le5/3-2c_1/3$. The argument does not evaluate the exponent or the optimal entropy rate. In particular it leaves the exact Atlas question unresolved.
