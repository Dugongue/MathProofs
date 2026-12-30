# A lower bound for a single random row

Use the [oracle model](README.md). Freeze everything except one row, and fix any verifier using at most $q=\operatorname{poly}(n)$ action queries per proof on this row. Take $q\ge1$. Give it the marks for free. One can provide complete labels even to a verifier reading only a few bits.

Let $D=2N$, $d=2+2q$, $1\le k\le n$. Draw $D$ independent uniform labels as a table $F$ indexed by $\{0,1\}\times G$. Conditional on injectivity this is the **yes distribution** for different orbits. The marks are $F(0,1)$ and $F(1,1)$ and the two copies carry left multiplication. For the analysis declare a table bad if it is noninjective or the number of accepting strings is outside $[1,k]$. Let $\epsilon$ be its bad probability. We prove a dichotomy. Put

$$
T=\lceil 6d\log D\rceil,\qquad \eta=\frac{\exp(-8k)}{32 k T},
$$

with natural logarithms. For all sufficiently large $n$, either $\epsilon\ge\eta/16$ or a uniformly random injection with the marks at two distinct uniformly separated positions in the **same** orbit has an accepting proof with probability at least $1/2$.

## Partial exposure

Annotate each accepting computation by the proof, marks, all action queries and replies, and table positions of every moving label mentioned. A queried label outside the table is annotated as fixed. Such a path $P$ specifies values at at most $d$ positions and forbids at most $q$ fixed labels from the table. On an injective table these conditions suffice to preserve the path. There is exactly one annotation for each accepted proof on that table.

Reveal the two mark positions. While some unseen position has conditional probability at least $\beta=1/(16kd)$ of being mentioned on some accepting path of a good table, reveal one such position, resolving choices deterministically. We use this rule only for analysis. Its expected number of exposures is at most $2+kd/\beta$. Indeed every further exposure has probability at least $\beta$ of hitting the realized union of these positions, a set of size at most $kd$ on good tables and taken empty on bad ones.

At a stopping leaf the unseen positions have independent uniform values, since exposure choices depended only on revealed values. Denote this conditional measure by $\mu$ and its bad probability by $\epsilon_0$. Call a path exposed if all its specified positive positions have already been seen. We show that at every leaf with $\epsilon_0<\eta$ there is an exposed accepting path realized by at least one good completion.

## The cost of an unstable path

Consider only annotations realized on good completions. For $P$ let $C_P$ be the cylinder fixing its still unseen specified positions, with no negative constraints. Call $P$ stable if, conditional on $C_P$, the probability of a good table realizing it is at least $1/2$.

We first prove

$$
\Pr_\mu(\text{good with some unstable accepting path})
\le 2(2kT\epsilon_0+TqD/M+D^{-2}).
\tag{1}
$$

Draw a table from $\mu$. On the event on the left select one such path deterministically. Otherwise discard the draw. Refresh every unseen coordinate outside the specified positions of the chosen path independently with probability $1/(2d)$ at each of $T$ steps. Each refresh uses an independent uniform label. Discard at the first bad table or loss of the chosen annotation.

For each fixed $P$ the live subprobability measure assigned to that path is bounded pointwise by $\mu$ at all steps. It starts bounded by $\mu$, the fixed-path transition leaves $\mu$ stationary, and discarding only decreases mass. Summing over paths gives a bound of $k\mu$ since a live table is good and realizes at most $k$ paths.

At any given table the fixed-path transition is the unrestricted refresh of all unseen positions conditioned on avoiding the at most $d$ specified positions. This conditioning event has probability at least $1/2$. Thus bad transitions cost at most $2k\epsilon_0$ in mass per step by stationarity of the unrestricted transition. On remaining good tables the path can be lost only by refreshing a coordinate to a forbidden label. This costs at most $qD/M$ per step by the union bound.

Without discarding, the last values can be coupled to fully resampling the unseen positions outside the path, except with probability at most $D\exp(-T/(2d))\le D^{-2}$. Indeed if each such position was refreshed, its last draw is independent uniform, and the choice of refresh times is independent of label draws. Under full resampling conditional on the initial path the final table has law $\mu$ given $C_P$. By instability it fails to be good with that path with probability at least $1/2$. Comparing with total discarded mass and coupling error proves (1).

## Avoiding the stable cylinders

Assume there is no exposed accepting path realized by a good completion at this leaf. Every stable cylinder then involves at least one unseen position. Write $p_P=\mu(C_P)$. Stability gives

$$
\sum_{P\text{ stable}}p_P\le2k,\qquad
\sum_{P\text{ stable mentioning }j}p_P\le 2k\beta
$$

for every unseen position $j$. For the latter bound use at most $k$ paths on the event that any such path occurs on a good table, and the stopping rule.

Join stable cylinders whose positive supports intersect. A cylinder is independent of all events determined by its nonneighbors together. Put $x_P=2p_P$. Each $x_P\le4k\beta\le1/2$ and the sum of neighboring $x$ values is at most $4dk\beta=1/4$. Thus $p_P\le x_P\prod_{Q\sim P}(1-x_Q)$. The local lemma gives

$$
\mu(\text{no stable cylinder})\ge\prod_P(1-x_P)\ge\exp(-8k).
$$

For completeness, condition on avoiding any other subcollection. The conditional probability of $C_P$ is at most $p_P$ divided by the probability of avoiding the conditioned neighbors given avoidance of conditioned nonneighbors. Induction on the size of the subcollection bounds that denominator below by the product of the corresponding $1-x_Q$, exposing the neighbors one at a time. This proves the conditional bound $x_P$ and positivity at each stage. The final estimate uses $\log(1-x)\ge-2x$ for $0\le x\le1/2$.

Every good completion has an accepting path, so avoiding stable cylinders forces a bad table or some unstable path on a good table. By (1) the probability is at most

$$
(1+4kT)\epsilon_0+2TqD/M+2D^{-2}.
$$

For $\epsilon_0<\eta$ this is less than $\exp(-8k)$ for large $n$, uniformly for $k\le n$, by the choice of $D,M$. This proves the exposed-path assertion.

## Coupling to a same-orbit row

If $\epsilon<\eta/16$, the leaf has $\epsilon_0<\eta$ with probability at least $15/16$ by averaging. The number of exposures exceeds $N^{1/3}$ with probability $o(1)$ by the expectation bound. At such a low-error leaf fix one exposed path realized on a good completion, using only the leaf information. Its positive positions now agree automatically. The probability of hitting a forbidden label is at most $qD/M$ on the unseen positions, and the exposed positions already avoid them. Noninjectivity costs at most $D^2/M$ overall. Conditioning on injectivity therefore gives an actual accepting path using only the first $N^{1/3}$ positions with probability at least $15/16-o(1)$.

Complete the adaptive position order arbitrarily. Use the [regular action coupling](../RigidActionOracles/README.md) with a uniform $s\in G$ other than the identity and jointly distinct uniform labels $A_g,B_g$. Pair $(0,g)$ with $(1,gs^{-1})$. For the first exposure of a pair return $A_g$, and for the second return $B_g$. For fixed $s$ this produces a uniform injection because at each step a previously unused random label is revealed. The whole injection and its exposure order are independent of $s$. The probability of a paired collision among the first $N^{1/3}$ positions is at most $N^{2/3}/(N-1)$.

Use $A,B$ as the regular tables of the same-orbit row with marks $A_1,A_s$. Absent a paired collision, positions $(0,h)$ and $(1,h)$ used by the path correspond to $A_h$ and $A_{hs}$ respectively, respecting all left translations. Fixed labels remain fixed because the label range is unchanged. Thus the accepting string still accepts. The resulting same-orbit distribution is independent of the verifier. This proves the dichotomy.
