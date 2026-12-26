# Rational cuts for Dedekind p-finiteness and polynomial-time well-orders

We connect the questions on ordinals and Dedekind p-finiteness in [Grochow, Section 6](https://arxiv.org/pdf/2301.07123#page=30). The arithmetic here records which regular sequences of lengths fit inside a language, including the possible attainment of a rational endpoint.

Write $X\preceq Y$ if there is an injection from $X$ into $Y$ computable in polynomial time on $X$ with inverse computable in polynomial time on its image. Call this a p-embedding, and a surjective one a p-equipollence. We use finite binary words, tagged sums and finite multiples. Let $N_i=2^{2^i}$ for $i\ge0$. For $q\in\mathbb Q_{\ge0}$ let $T_q$ have
$$
 c_q(i)=\lfloor q(i+1)\rfloor-\lfloor qi\rfloor
$$
words at level $i$, represented by $0^{N_i}$ with a bounded tag numbering these slots. Use no tag if one suffices. Put
$$
 C(X)=\{q\in\mathbb Q_{\ge0}:T_q\preceq X\}.
$$

**Theorem 1.** For arbitrary languages $C(X)$ is a lower cut containing zero. It depends only on the mutual p-embeddability class. For every positive integer $d$ and nonnegative rational $r$,
$$
 C(dX)=d C(X),\qquad C(X+T_r)=[0,r]_{\mathbb Q}\ \cup\ (r+C(X)).
$$
Every $\Sigma^0_2$ lower cut of the nonnegative rationals containing zero occurs for a sparse P language. Those lying in $[0,1]$ already occur for unary P subsets of $T_1$. Conversely all P languages give $\Sigma^0_2$ cuts.

**Theorem 2.** For every sparse language $X$, even without decidable membership, the following are equivalent.

* $X$ is Dedekind p-finite, meaning every p-embedding into itself is onto.
* $C(X)=\{0\}$.
* For polynomial-time well-orders of ordinary type $\omega+\omega$ on $X$, mutual order-preserving p-embeddability always implies polynomial-time order isomorphism.

When the conditions fail, one can obtain arbitrarily large finite families of pairwise nonisomorphic presentations of this type under polynomial-time isomorphism, with order-preserving p-embeddings in both directions between every two. When the conditions hold, the implication applies to orders of all types. A sparse language has polynomially many words through length $n$ as a function of $n$, so every one of its total orders satisfies the chain bound of Grochow's Definition 6.1.

In particular, if a sparse language has a largest cut element $q$, it is p-equipollent to $T_q+Y$ with $Y$ Dedekind p-finite. The endpoint qualification is essential.

## 1. Matching with bounded deficits

An interval $I=[u,v)$ of integer levels has $\sum_{i\in I}c_q(i)=q|I|+O(1)$ slots, with error at most one. Any p-embedding between tagged level sets displaces levels by a bounded amount, by the polynomial length bounds in both directions and $N_{i+h}=N_i^{2^h}$. Conversely shifts by boundedly many levels cost polynomial time for writing words.

Suppose some of the slots of a fixed $T_p$ are available, with availability polynomial-time decidable on those slots. For $q>0$ a p-embedding of $T_q$ into the available slots exists exactly when their interval counts satisfy
$$
 A(I)\ \ge\ q|I|-K                                                    \tag{1}
$$
for one constant $K$. Necessity follows by enlarging the interval at both ends by the displacement bound, since each added level contributes boundedly many slots. For sufficiency process levels in order, enqueueing the requests from $T_q$ at that level and serving the oldest requests first with all available slots there. The remaining queue length is the maximum of zero and the excess of requests over available slots on any suffix of the processed levels, by induction. This is bounded by $K+1$. Every sufficiently long interval has more than $K+1$ available slots, so all delays are bounded. Simulation through a requested level plus this bound, or through a given output level for the inverse, is polynomial-time in the unary word length. This proves (1) and downward closure. The same proof works for any fixed finite union of tagged slot systems.

Two periodic nonempty systems with equal average count are p-equipollent, by matching equal ranks in the lists ordered by level and tag. Each has prefix counts equal to its rate times the prefix length up to bounded error. Thus the displacement is bounded. In particular $T_p+T_q$ is p-equipollent to $T_{p+q}$, including the trivial zero cases.

## 2. Exact arithmetic

For the addition formula only the upper bound for $q>r$ needs proof. Given $T_q\preceq X+T_r$, mark those source slots mapping into $X$. They are decidable on the source by reading the output tag. The other slots from any interval go to $T_r$ within bounded level displacement, so there are at most $r|I|+O(1)$ of them. Apply (1) to the marked slots to embed $T_{q-r}$ into $X$.

For scaling suppose $T_q\preceq dX$. Ignore copy tags and retain just the earliest source slot for each distinct projected output. This is decidable in polynomial time. On the given output word try every tag in the clocked inverse routine, checking membership in $T_q$ and the exact round trip before comparing the surviving slots. Ignore invalid answers. Any two source slots projecting to the same word differ by a bounded number of levels, by the length bounds for the embedding and its inverse. The slots in an interval therefore project to at least $(q|I|-1)/d$ distinct words whose earliest slots lie within bounded distance of the interval. Removing the boundedly many outside slots gives (1) with rate $q/d$. Projection is a p-embedding on retained slots by the same inverse test. The converse follows by taking $d$ copies. Mutual embeddability preserves the cut by composition.

## 3. Which cuts occur?

For a P language the embedding condition has an existential quantifier over two polynomially clocked programs and universal checks on the test words for membership and round trip. This gives the upper bound.

Let $D$ be any $\Sigma^0_2$ lower cut containing zero, bounded by a positive integer $M$. Fix a computable enumeration $(r_i)$ of rationals in $(0,M]$ and a computable predicate $Q$ with
$$
 r_i\in D\quad\Longleftrightarrow\quad\exists u\,\forall v\,Q(i,u,v).
$$
We construct a stream of rates $\lambda_n\in[0,M]$ with two properties.

* For $r_i\in D$, eventually every rate is at least $r_i$.
* For $r_i\notin D$, deficits $r_i|I|-\sum_{n\in I}\lambda_n$ are unbounded over intervals.

For each $k$ and $i\le k$ run the following task. Keep the finite list of candidate pairs $(j,u)$ with $j,u\le k$ whose tests $Q(j,u,v)$ have passed through the current round. Increase the round until **all** surviving candidates have $r_j<r_i$. At that moment request an interval of constant rate
$$
 w=\max\big(\{0\}\cup\{r_j:(j,u)\text{ survives}\}\big)
$$
of length at least $(k+1)/(r_i-w)$, and retire this task.

Dovetail fairly. Implement the stream by a deterministic machine taking rate $M$ at idle steps and serving each completed request for a contiguous interval, pausing the dovetailing while doing so. The interval can be longer than the requested finite length. Store the current rational before signaling the start and keep it unchanged until the end. Reading the rates through step $n$ requires only polynomial time in $n+1$ by finite simulation, since all data written by then have polynomial length.

Every true witness is among the permanent survivors for all sufficiently large $k$. Only finitely many tasks with smaller $k$ can issue a low rate. Conversely if $r_i\notin D$, no rational at least $r_i$ has a true witness. For each $k\ge i$ the finite list eventually loses every such candidate, so the requested deficits are unbounded.

Use the first
$$
 \left\lfloor \sum_{j\le n}\lambda_j\right\rfloor
 -\left\lfloor\sum_{j<n}\lambda_j\right\rfloor
$$
slots of $T_M$ at level $n$. This is a sparse P language. Even exact rational summation uses only polynomially many bits in $n+1$ by the product bound on denominators. The interval counts differ from the sums of the rates by at most one. Thus (1) gives exactly $D$. For a cut contained in $[0,1]$ use $M=1$. In particular one may include or exclude any positive rational endpoint. An unbounded lower cut is all the nonnegative rationals and is realized by the full unary language, using distinct lengths $N_i+j$ for bounded slot numbers $j$ at sufficiently large levels, with a finite initial adjustment.

## 4. Extracting a regular sequence

If $T_q$ embeds for some $q>0$, its image is P-decidable by testing the inverse, source membership and round trip. Shift the slots in their natural enumeration by one, transporting the shift to the image and acting identically elsewhere in $X$. The level gaps are bounded, so this is a nonsurjective p-embedding.

Conversely let $f:X\to X$ be a p-embedding missing $x_0$. The orbit $x_j=f^j(x_0)$ has no repetitions. Choose a constant $h$ so that for all sufficiently large $i$ the first orbit word reaching length $N_i$ has length less than $N_{i+h}$, using the forward polynomial bound on a step from below $N_i$. The first crossing exists since the orbit is infinite. Sparsity bounds the number of steps before crossing by a polynomial in $N_i$, even if the orbit later returns to shorter lengths.

Take an integer $d>h$ and use just thresholds $N_i$ with $i=dj+d-1$, the occupied levels of $T_{1/d}$. Starting sufficiently late, their first crossings give distinct words, since the length ranges are disjoint. They give a p-embedding of the tail by forward simulation. The inverse can identify the unique threshold range by length and verify the crossing by simulation. The whole $T_{1/d}$ embeds into this tail by a fixed shift. This proves the first equivalence. For the decomposition at a largest $q$, split off the P-decidable image of $T_q$. If the remaining sparse set admitted any positive rate $r$, then $q+r$ would belong to the original cut, a contradiction.

## 5. Mutual order embeddings

If $X$ is Dedekind p-finite, composing embeddings both ways yields an onto map. Hence both embeddings are onto and give order isomorphisms.

Otherwise take the embedded $T_{1/d}$ just obtained and use its slot numbers $0,1,2,\ldots$ in order. On these numbers every shift by a bounded amount within the nonnegative indices is polynomial-time in the represented words when given by a fixed periodic rule with a corresponding inverse on the image. The numerical indices and the actual words are converted by the embedding and its inverse. More explicitly a word at slot $j$ has length between fixed positive powers of $N_{dj+d-1}$ for large $j$, up to constant factors.

Fix $k\ge2$. Divide the slots periodically into $k$ tracks and one spare track, allocating exactly $1,2,\ldots,k$ and one slots respectively in each period of length $1+k(k+1)/2$. Take the slots of each track in increasing numerical order. Use a first part of order type $\omega$ listing the zeroth member of each of the $k$ tracks in some specified permutation of tracks, then their first members in the same permutation, and so on. Follow it by all remaining words of $X$ in length-lexicographic order. This second part is infinite by the spare track. Comparison on $X$ is polynomial-time since track membership and rank in a track can be computed from the slot number.

Use the $k$ cyclic rotations of the track order. To embed one rotation in another, read the first rotation as a suffix of the infinite periodic list of track names in the second, starting at one of the first $k$ positions. Match corresponding positions and keep the second part fixed. Each matched word moves by at most one place on its own track, a bounded shift of slots with an equally simple inverse.

The unique ordinary order isomorphism between distinct rotations must match equal positions in the first parts. It therefore pairs the $j$th member of some track with the $j$th member of a track of different density for every $j$. Their slot numbers differ by a quantity growing linearly in $j$ because the two tracks have different numbers of members per period. The longer word cannot be polynomially bounded in the shorter, by the displayed level growth and the two-sided length bounds. This excludes polynomial-time isomorphism. It proves Theorem 2, and in fact all $k!$ permutations are pairwise inequivalent under polynomial-time isomorphism, though the mutual embedding assertion here uses just the rotations.

