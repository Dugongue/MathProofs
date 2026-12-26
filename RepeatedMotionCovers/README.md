# Repeated indices and vector sources in simultaneous affine avoidance

We combine [independently rearranged columns](../SimilarityAvoidance/Proof.md) with the trimmed convex-distance proof and the map-information lemma of [Translate covers at the iterated logarithm scale](../TowerTranslateCovers/README.md). Columns may reuse their entries with polynomial multiplicity. For vector sources the entropy loss is measured only on projection fibers of **distinct maps with a common linear part**.

## Repeated indices

Let $(Y_l)_{l\ge1}$ be real random variables with every difference of distinct indices atomless. Fix $\eta>0$. One compact $E\subset[0,1]$ of measure greater than $1-\eta$ has the following property. Fix
$$
 D\ge1,\qquad 0\le\theta<1,\qquad 0<\delta<\sigma<1-\theta .
$$
At each large $N$ take
$$
 1\le K\le\frac{\delta\log N}{\log(\log^* N)}
$$
columns, where $\log^*$ counts natural logarithm iterations down to one. Each column has an arbitrary map $\pi_j:[N]\to[\lfloor N^D\rfloor]$ with fibers of size at most $N^\theta$, and arbitrary real offsets $z_{ij}$. Then almost surely for all sufficiently large $N$, **every** choice of translations $b_j$ leaves at least $N^{1-\sigma}$ entire rows outside $E$:
$$
 Y_{\pi_j(i)}+z_{ij}+b_j\notin E\qquad(1\le j\le K).
$$
Here the maps, column counts and offsets form any deterministic sequence of choices made after $E$, before sampling. They need not agree between lengths. The null set may depend on those choices. Translations may depend on the sample. Countably many prescribed motion laws may share $E$.

In particular the multiplicity tradeoff still applies if each column repeats every one of a shorter list of entries up to $\lfloor N^\theta\rfloor$ times, with unrelated offsets at each repetition.

## Vector-source version

Fix a countable dictionary of invertible affine strict contractions on $\mathbb R^d$ whose linear parts commute, and a prescribed catalogue of real linear forms $A_l$ on $\mathbb R^d$. Let a stationary ergodic process on any finite alphabet in this dictionary have prefix compositions $G_n$ and limit $X=\lim_n G_n(0)$. Put $s=\lim H(G_n)/n$ in nats. Among distinct products of length $n$ with the same linear part let $R_n$ be the maximum number having a common value of
$$
 (A_l-A_{l'})(G_n(0))
$$
for some $l\ne l'$. Put $\kappa=\limsup n^{-1}\log R_n$.

The conclusion for $Y_l=A_l(X)$ holds for **all** such sources with $s>\kappa$, using a single $E$ chosen before the alphabet and law. In dimension one with distinct coefficients $R_n=1$, so positive entropy of the actual products suffices. In higher dimension one may take $A_l=l A$ where $A$ separates the countably many distinct constant vectors of the dictionary products. Almost every linear form does so by countable hyperplane avoidance. Coordinate streams may be dependent. For example on a binary digit cube with common linear part $I/2$ and a separating $A$, any positive-entropy stationary ergodic process on the vector digits qualifies.

## Finite deletion

It suffices to use rational exponents and integer $D$ by slightly increasing $\theta,\delta,D$ and slightly decreasing $\sigma$ within the strict inequalities. Choose $\epsilon>0$ so $\delta(1+\epsilon)<\sigma$. Choose $\delta'$ between these last two numbers. Take a small $\xi>0$ with $\xi<1-\theta-\delta'$. Use the ranges $A\le N\le B=\lfloor\exp(A^\xi)\rfloor$ of the tower proof, taking the next $A$ equal to $B$. In range number $r$ use $p=c_0 r^{-1-\epsilon}$. Since $\log^*N=r+O(1)$, we have $p^K\ge N^{-\delta'}$ for all large ranges.

Fix $0<c<1/4$ and set $m=\lceil B^{200(D+1)/c}\rceil$, $\beta=m^{-c/8}$. Suppose phases $X_l$ for the first $\lfloor B^D\rfloor$ entries satisfy
$$
 \Pr\{X_l-X_{l'}\in I\}\le m^{-c}\quad(l\ne l')
$$
for every arc of length $10/m$. We find an open circle set of length at most $8p$ such that, for each permitted choice of indices and phase offsets at every length, with probability at least $1-\beta$ all translations put at least $N^{1-\sigma}$ entire rows in this open set. This probability statement is per choice and length.

Mark residues modulo $m$ independently with probability $p$. For fixed grid offsets and grid translations, a row succeeds when all its $K$ requested residues, the integer parts of $m$ times the translated phases modulo $m$, are marked. As in the tower proof, open arcs of radius $2/m$ around marked cell midpoints cover both rounding errors for actual offsets and translations.

Fix the index maps and grid offsets. Except on sample mass at most $KN^2m^{-c}$, within each column no two distinct catalogue indices used there have the same requested residue, simultaneously for every grid translation. Indeed a common grid translation cancels, and a collision forces the difference into a prescribed arc. Multiple uses of the same index remain possible. Every residue is therefore requested by at most $K N^\theta$ rows. The graph of rows sharing requests has maximum degree at most $K^2 N^\theta$ and admits a coloring with $J\le 1+K^2N^\theta$ colors. For fixed translations, tests within each color are independent and have means at least $p^K$. Discard colors of size below $N/(2J)$, keeping at least half the rows. A binomial lower tail bound gives at least $Np^K/4$ successful rows except with marking probability at most
$$
 J\exp(-Np^K/(16J)).
$$
Summing over $m^K$ translation choices and adding the exceptional sample mass gives $o(\beta)$, since $1-\theta-\delta'>\xi$ and $\log m=O(A^\xi)$. With probability at least half a marking therefore gives at least $Np^K/4$ hits for all translations except on sample mass at most $\beta/2$. Call such markings good.

Suppose a marking fails the desired discrete conclusion on mass above $\beta$. Condition on that set, taking witnessing grid translations measurably. Give each cell weight equal to the expected fraction of rows requesting it under this conditioning. Total weight is at most $K$. Relative to any good marking the changed cells carry weight at least $p^K/16$ for large $A$, since on at least half the conditional samples successes rise from fewer than $N^{1-\sigma}$ to at least $Np^K/4$.

Any group of $R=\lfloor m^{c/4}\rfloor$ cells has weight at most
$$
 K N^{\theta-1}+K^2 N^2 R^2 m^{-c}/\beta .
$$
Indeed in each column two different indices hitting that group force a difference into one of $R^2$ arcs determined by the grid differences and offsets, even with sample-dependent translations. Otherwise at most $N^\theta$ rows per column can request the group. The bound is $o(p^K)$, so dropping the largest $R$ weights leaves changed weight at least $p^K/32$ and Euclidean norm at most $K/\sqrt R$. By [Talagrand's convex distance inequality](https://arxiv.org/abs/math/9406212) as in Section 1 of the tower proof, failure probability is at most
$$
 2\exp(-p^{2K}R/(4096K^2)).
$$
The logarithm of the number of choices of lengths, counts, maps and grid offsets is $O_D(B\log B\log m)$. Thus the union bound tends to zero, and we may also insist that at most $2pm$ cells are marked. This proves the finite claim.

## From phases to motions

For a prescribed law take $c=1/10$ and choose $\lambda>1/p$ so $X_l=\lambda Y_l\bmod1$ satisfy the arc bounds. Indeed the limiting average over expanding frequency intervals of the probability that two independent copies of a given phase difference lie within $10/m$ is $20/m$, by atomlessness. The square of any such arc mass is at most that collision probability. Markov and the union bound work since $B^{2D}m^{2c-1}=o(1)$. Delete points of $[0,1]$ whose phase is in the open circle set, at cost below $9p$. The exceptional probabilities for all lengths in this range sum to at most $B\beta$. Summability and Borel–Cantelli give the first result after intersection.

For the process version choose rational $b'>b>s$ with $b'$ sufficiently close to $s$, and rational $c\in(0,1/4)$ with
$$
 (b'-\kappa)/(8b')>c,\qquad (b'-s)/(8b')<c/32 .
$$
Such choices exist by $s>\kappa$. Take $n=\lfloor\log m/(8b')\rfloor$. Use a deterministic dictionary of distinct length-$n$ products of size at most $\exp(bn+o(n))$ containing almost every realized product eventually, as proved for countable semigroups in Section 3 of [the tower proof](../TowerTranslateCovers/README.md). Pad to size $\lceil m^{1/8}\rceil$ by additional vectors whose projected differences under each $A_l-A_{l'}$ in the finite catalogue avoid all previously used values of that projection. This is possible by finite hyperplane avoidance: no difference form is zero in a qualifying model, since a zero form would give $\kappa\ge s$ by the polynomial number of linear parts.

Use a uniform table of the products' constant vectors and these extra vectors, retaining multiplicities. For each difference form the maximum multiplicity is at most a polynomial in $n$ times $R_n$, by commutativity of the linear parts. Its fraction is at most $m^{-c}$ eventually. Choose $\lambda>1/p$ so distinct projected values for each form are separated modulo one after scaling by more than $10/m$. Each forbidden pair has limiting frequency proportion $20/m$ and $B^{2D}O(m^{1/4})/m=o(1)$. The uniform table therefore satisfies the phase hypothesis. For a fixed choice at a given length at most $\beta\lceil m^{1/8}\rceil$ table entries can be bad.

Given the future after $n$, the coded vector is the constant term plus the linear part applied to the coded future. Within each linear-part class absorb this latter contribution into the entry offsets by linearity. Retain prefix products in the dictionary with conditional mass at most $e^{-n(s-\zeta)}$, with $\zeta>0$ small enough that $(b'-s+\zeta)/(8b')<c/16$. Retention holds eventually almost surely by the conditional information lemma of the tower proof. The conditional probability of retention and any bad length in this range is bounded by
$$
 B\,\operatorname{poly}(n)\,\beta\lceil m^{1/8}\rceil e^{-n(s-\zeta)}
 \le m^{c/200-c/16+o(1)}.
$$
This is summable. Borel–Cantelli and eventual retention suffice. The alphabet, dictionary parameters, exponent bounds and auxiliary choices can be exhausted countably with summable deletion budgets. If a finite table fails the required multiplicity bound at an initial range, skip that deletion, since only eventual validity matters. The construction never uses the source law. This completes the informal proof. The general Erdős similarity conjecture remains open here. $\square$
