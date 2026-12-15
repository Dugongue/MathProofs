# Compressing a solver while preserving every answer contract

Let $X$ be a finite nonempty world set. A protocol produces a transcript $i$ from a finite set $I$. Its nonempty cells $C_i$ cover $X$ and may overlap. A second protocol we want to simulate has nonempty cells $D_j$, $j\in J$. We require a one-way message about $i$, sent before the receiver knows which answer contract will be requested. The receiver knows both protocols but has no side information about the world. The message must preserve solvability of **every** contract that the second protocol can solve. All guarantees are exact, including for nondeterministic transcripts.

Define
$$
 E_i=\{j:C_i\subseteq D_j\}.
$$
If any $E_i$ is empty even sending the complete transcript cannot work. Henceforth assume all are nonempty.

## The exact message problem

The least number of messages is the minimum size $\tau$ of a subset of $J$ meeting every $E_i$. For necessity ask the receiver to name a target cell containing the world. This is solvable with the second protocol. Each used message must therefore name a target cell containing every source cell sending that message. For sufficiency send a selected $j\in E_i$. The receiver uses any answer assigned to $D_j$ by a correct solution to the requested contract.

All finite hypergraphs with nonempty edges and at least one edge arise after discarding isolated vertices. Use one world per edge, singleton source cells and target cell $D_j$ consisting of the edges containing $j$. Thus no restriction on the intersection pattern is implicit in this model.

Write $m_r$ for the minimum alphabet size of one message for $r$ independent copies. Allow arbitrary joint contracts on the product worlds. Applying the same argument to product cells, the relevant edges are the rectangles $E_{i_1}\times\cdots\times E_{i_r}$ on $J^r$. Nonemptiness of the cells makes containment coordinatewise. Allowing joint contracts is important to the interpretation, though the single task of naming one product cell already forces the full cost.

## The rate and its exact equality case

Let $q$ be the largest, over distributions $\mu$ on $J$, of $\min_i\mu(E_i)$. Put $\alpha=1/q$. Equivalently $\alpha$ is the fractional transversal number, since rescaling an optimal distribution by $1/q$ gives weights totaling $\alpha$ and covering each edge to weight at least one, and conversely by normalization.

**Theorem.** For every $r\ge1$,
$$
 \alpha^r\le m_r\le\left\lceil \alpha^r(1+r\log |I|)\right\rceil ,
 \qquad \lim_{r\to\infty} m_r^{1/r}=\alpha .
$$
Here $\log$ is natural. Furthermore
$$
 m_{r+1}\ge\alpha m_r.
$$
Consequently the normalized costs $m_r/\alpha^r$ are nondecreasing. Either $m_r=\alpha^r$ for every $r$, or this equality fails at every positive $r$. The former case holds precisely when the original hypergraph has an integral optimum for fractional covering.

*Proof.* For any dictionary in $J^{r+1}$, take its leading-coordinate empirical distribution counting multiplicities. Some edge catches at most the fraction $q$ of the dictionary. The suffixes of those words must hit every remaining rectangle, giving the recurrence and the lower bound with $m_0=1$.

Draw the indicated upper number of words independently from $\mu^{\otimes r}$ for an optimal $\mu$. Each rectangle has mass at least $\alpha^{-r}$, so the probability of missing at least one rectangle is at most
$$
 |I|^r\exp(-(1+r\log|I|))<1.
$$
Some dictionary therefore works, and duplicate words may be removed. Taking roots proves the limit. The recurrence propagates a strict gap at one copy. An integral optimum at one copy can simply be repeated, giving the converse. $\square$

In fact $m_{r+s}\ge\alpha^r m_s$ and $m_{r+s}\le m_r m_s$. Thus exact equality $m_r=m_1^r$ at **all** powers holds precisely when $\tau=\alpha$. When $\tau>\alpha$ the savings over separate encoding grow exponentially. For the three two-element subsets of a three-element set, $\tau=2$ and $\alpha=3/2$ by averaging. At two copies the three diagonal words already suffice because any two edges meet. The recurrence proves optimality.

## Allowing a prescribed fraction of coordinates to fail

Now the decoder names one target cell per position. For every tuple of source transcripts and compatible worlds, at least $k$ of the named cells must contain the corresponding world. This is a coordinate guarantee. It does not authorize an error on an arbitrary joint contract. Noncontainment can be witnessed independently in every failed coordinate, so a message works exactly when at least $k$ inclusions hold.

Write $m_{r,k}$ for the minimum dictionary size and $p_{r,k}=\Pr(\operatorname{Bin}(r,q)\ge k)$. For $0\le k\le r$ we have
$$
 p_{r,k}^{-1}\le m_{r,k}\le \left\lceil p_{r,k}^{-1}(1+r\log|I|)\right\rceil .
$$
The upper bound uses the preceding sampling proof. At fixed source tuple the successes are independent with probabilities at least $q$, so a coupling by uniform random numbers gives the stated tail bound.

For the other direction there is a distribution $\nu$ on the source indices with $\Pr_{i\sim\nu}(j\in E_i)\le q$ for each $j$. Indeed the convex hull of the columns of the incidence matrix (rows indexed by $i$) misses the open orthant in which all coordinates exceed $q$. Separate them by a nonzero linear functional bounded below on that orthant and above on the hull, with the latter bound at most the former. Its coefficients must be nonnegative by unboundedness in each positive direction. Normalize them to sum one to obtain $\nu$. Under $\nu^{\otimes r}$ each fixed word therefore works on at most mass $p_{r,k}$. The union bound proves necessity.

For $0<q<1$ and $k=\lceil\theta r\rceil$ with $0\le\theta\le1$ this gives
$$
 \lim_{r\to\infty}\frac{\log m_{r,k}}r=
 \begin{cases}
 0 & \theta\le q,\\
 \theta\log(\theta/q)+(1-\theta)\log((1-\theta)/(1-q))&\theta>q.
 \end{cases}
$$
Use $0\log0=0$. In the upper tail above the mean, consecutive binomial masses decrease from $k$ onward, so the tail differs from its first mass by a factor at most $r+1$. Below or at the mean it includes the mass at $\lceil qr\rceil$. Applying $\log(n!)=n\log n-n+O(\log(n+1))$ from integral comparison for positive $n$ in either case gives the formula. When $q=1$ a single word always suffices.

## A field-degree interpretation

For each source tuple make one edge of words in $J^r$ meeting at least $k$ of its requirements. Assign independent square roots of distinct positive primes to the words. For an edge $U$ let $K_U$ be the field generated by its roots and let $N$ be the largest edge size. Form the product of these fields, one factor per edge, acting on the direct sum of their regular representations with multiplicities $2^{N-|U|}$.

The least degree of a number field over which the largest primitive idempotent rank is at most $2^{N-1}$ is exactly $2^{m_{r,k}}$. Indeed the sign group is a binary cube by independence of the prime square classes. Over the chosen field let $H$ be the remaining subgroup of sign changes. The field factors split according to the orbits on signs in $U$, so each primitive rank there is $2^{N-|U|+\dim\pi_U H}$. Thus no projection onto an entire edge may be surjective. Choose $\dim H$ independent coordinate columns of a basis matrix of $H$. Their complement must hit every edge. The field contains the fixed subfield of $H$ in the full multiquadratic extension, of degree $2^{\operatorname{codim}H}$. Conversely adjoining the roots in a minimum dictionary suffices. This proves the equality. The encoding uses fresh coordinates for words at each length. It is distinct from taking powers of a fixed field algebra.
