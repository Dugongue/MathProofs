# A deterministic polynomial-space index for one tensor orbit

**Research draft.** Fix the field $k=\mathbb F_q$ and let $M=(q^n-1)/(q-1)$. Use the balanced three-tensors, cubic polynomials, symmetric or alternating trilinear forms and matrix spaces of [exact search with advice](../ExactTensorSearchSpace/Advice.md).

**Theorem.** From a source $A$ one can construct a polynomial-bit index deterministically in $q^{O_q(n^2)}$ bit time and polynomial workspace. The same index works on **all presentations** $A'\simeq A$ and **all targets** $B$. A deterministic query lists every transporter exactly once in polynomial workspace with streamed output. Its bit time satisfies
$$
         \mathbb E_A\max_{A'\simeq A,\ B} T(A',B)
              \le\sqrt M\,\operatorname{poly}_q(n)
$$
under the uniform source laws there. Construction time is separate. The index is for one source orbit, and the theorem does not give this speed for a single query including construction.

There are only $q^{O_q(n^2)}$ presentations to cover for one source. This observation alone does not suffice. Enumerating cubic-length walk seeds would take $2^{O_q(n^3)}$ time. We choose the hash functions one level at a time. The argument below also supplies a direct collision estimate for two paths with bounded independence at each level.

## 1. Lists and the query task

Use the pointed keys, invariant density estimate, scalar stabilizer estimate and polynomial-space completion of [the polynomial-space search paper, §§2–4](../TensorSpaceAndWidth/LowSpaceSearch.md). In construction check by exhaustive enumeration whether the source has only its known scalar symmetries and at least $\delta M$ successful points, for a fixed sufficiently small rational $\delta>0$. If either condition fails, store a flag calling deterministic completion at query time. This happens with probability $q^{-n+O_q(\log(n+1))}$. The scan in that completion costs $q^{n+o(n)}$ time and its final endomorphism stage has negligible unconditional mean as in the cited proof. The zero source can also be flagged. Handle bounded dimensions exhaustively.

In the other case enumerate the family of ordered pairs of presentations of $A$ by ranging over two independent changes of basis. Repetitions are harmless. Each gives a list of $M$ positions per side. Successful points receive their canonical pointed keys. Unsuccessful points and padding have private symbols with distinct tags. Pad to a power of two $L$ with $2M\le L<4M$. A successful key occurs exactly once on each side. Indeed two different source points with the same key would yield an automorphism moving a projective point. Every key equality across sides yields a verified transporter, whose scalar translates are exactly the whole answer.

Compress the keys to $O_q(n)$ bits injectively on this family. All successful key sets are the same under all presentations. The private symbols also lie in a common set of size $O(L)$. Encode the symbols as fixed polynomial-length bit strings of length $b$ and view these strings as coefficient lists of binary polynomials. Choose a binary field of size greater than $100 bL^2$ with degree $O_q(n)$. Some evaluation point separates all symbols by the root bound and a union bound. Find it by enumeration and repeated comparisons, in polynomial workspace. The field can be built by testing monic polynomials for irreducibility by trial division within $2^{O_q(n)}$ time. Enlarge the field if needed to supply at least $1+\log_2 L$ bits per element. We still verify matches with the original data since a query target need not be isomorphic.

We now have a family of at most $q^{O_q(n^2)}$ implicit lists with uniform access to each position. We show how to cover this family with polynomially many trials, each trial successful on at least an inverse-polynomial fraction of the lists yet to be covered.

## 2. Paths and terminal masses

At level zero the path from a position consists of that position alone. An active path has a terminal key. A dead path is discarded. Put $K=8\lceil\log_2 L\rceil$. At a new level choose a hash on keys giving a fair stop bit and an independent uniform position for each key, with $4K$-wise independence across keys. Use a polynomial of degree less than $4K$ with independent uniform coefficients over the binary field in §1 and project its value to the required bits. The seed costs $O_q(n^2)$ bits.

From a starting position run the old path. If dead, declare death. Otherwise consult the new hash at its terminal key. On a stop, finish active. On a continuation, start another old path at the indicated position and repeat. Declare death if any old path dies, if an old terminal key repeats, or if a continuation is required after $K$ old paths. These rules apply separately at each level.

Every active path has distinct keys. Two active paths meeting at a key follow the same suffix after that key and hence have the same terminal key. To prove this inductively, two old active paths meeting at a key have identical terminal keys. Thus segments in one new active path are disjoint in keys, and when two new active paths meet, the old common suffix and subsequent hash outputs agree. In particular they have a well-defined first common key. A meeting is **good** if at that key the positions are on opposite sides and share a successful key.

For one list and fixed old hashes let $a_r$ be the probability that a uniform starting position gives an active path with terminal key $r$. Write
$$
 D=1-\sum_r a_r,\qquad H=\sum_r a_r^2,\qquad
 G=\Pr[\text{two independent starts give active paths with a good meeting}].
$$
Thus $G\le H$. Let $W$ be the mean number of positions in an active path, counting dead paths as zero. Initially $D=0$, $W=1$, $H\le2/L$ and $G\ge2\delta M/L^2\ge\delta/(2L)$.

## 3. One-level estimates

Primes denote the new quantities. Expectation in this section is over the one new hash, conditional on all preceding choices. There is an absolute constant $C$ such that
$$
\begin{aligned}
  \mathbb E W'&\le 2W,\\
  \mathbb E D'&\le 2D+C H+2^{-K},\\
  \mathbb E (H')^2&\le16H^2+C H^{5/2},\\
  \mathbb E G'&\ge 4G\big(1-C K^2(D+\sqrt H)-C2^{-K/2}\big).
\end{aligned} \tag{1}
$$
All experiments use at most four paths, so at most $4K$ distinct hash values are inspected. Until a terminal is repeated, each fresh continuation leads to an independent uniform starting position for the next old segment. This is exact under the stated independence by conditioning on the transcript. Equivalently one can supply each newly explored path with a private sequence of independent uniform segment starts and fair independent bits, using these only up to its first encounter with a previously seen terminal.

The first estimate follows by summing the possible old segment costs weighted by $2^{-(i-1)}$ at index $i$. The same sum bounds old deaths by $2D$. For a repeat at index $i$ there are at most $i-1$ earlier choices and probability at most $(i-1)2^{-(i-1)}H$ by dropping distinctness restrictions on the independent starts. The cap contributes at most $2^{-K}$. This proves the second estimate.

### Four starts

For the third estimate take four independent starts with the same new hash. We need all four new paths active with the first two sharing a terminal and the last two sharing a terminal. Expose them in order, stopping the exposure of each at the first old terminal already seen on an earlier path. Such a hit links this path to the earlier component. An active path cannot repeat one of its own terminals. A path without a link has a fresh final terminal. Hence on the required event the components are either the two prescribed pairs or a single component.

In the two-component case mark the two occurrences of the first link terminal in each pair, one occurrence on each path. The two link terminals are distinct. In the connected case with all three links at a single terminal, mark its occurrence on all four paths. For any given four indices $i_1,\ldots,i_4$, each path must continue up to its marked occurrence. Before those occurrences every exposed continuation bit belongs to a different terminal. With the independent sequences just described we may drop other restrictions and charge at most
$$
           2^{-\sum_j(i_j-1)}
             \left(\sum_{r\ne s}a_r^2a_s^2+\sum_r a_r^4\right)
          =2^{-\sum_j(i_j-1)}H^2
$$
for these cases together. Summing gives $16H^2$.

In the remaining connected cases mark the first exposed occurrence of each link terminal and every hit on it. There are two or three distinct link terminals and three hits in total. Every path has a mark, and there are at most six marks. There are only constantly many patterns of which path carries which marks and which marks agree. For fixed indices charge the continuation bits up to the last mark on each path as before. The independent starts at marked indices give an additional factor at most
$$
          \left(\sum_r a_r^3\right)H\le H^{5/2}
          \quad\text{or}\quad H^3\le H^{5/2},
$$
according as the hits split as $2+1$ or $1+1+1$. Summation over indices costs a constant since for last mark $m$ there are at most $(m+1)^6$ earlier choices on that path and the bit factor is $2^{-(m-1)}$. This proves the third bound.

### Two starts

Choose $1\le i,j\le K/2$. Require a good meeting of the old segments at these two indices, with all preceding segments active and their terminals distinct from one another and from the meeting terminal. The marked independent starts give the good meeting with probability $G$. Conditional on those two starts, the preceding independent segments violate the requirements with probability at most $C K^2(D+\sqrt H)$ since $\max_r a_r\le\sqrt H$. Their continuation bits cost $2^{-(i+j-2)}$.

At the common terminal follow the same continuation on both paths. With probability at least $1-C K^2(D+\sqrt H)-2^{-K/2}$ both finish active. Indeed each additional independent start must avoid death and the at most $2K$ terminals seen so far, and at least $K/2$ stop tests are available including the one at the meeting. All these lower bounds use independent samples up to first repetition and require avoiding every unintended repetition. The preceding segments cannot have intersected because their terminals were distinct. Thus different pairs $(i,j)$ specify disjoint first meetings. Summing the geometric weights proves the last inequality of (1).

## 4. Choosing the levels deterministically

Fix any nonempty set of remaining lists. Use bars for their uniform average, counting repetitions. Put
$$
     v_j=4^j/L,\quad
     m=\max\{j\ge0:v_j\le n^{-24}\},\quad \tau=n^{-6}.
$$
For sufficiently large $n$ these are defined, $m=O_q(n)$ and $v_m>n^{-24}/4$. For the proof only, discard a list from the current trial permanently as soon as $D>\tau$ or $H>\tau^2$. Give a discarded list all normalized quantities zero. For the others set at level $j$
$$
      g=G/v_j,\quad a=H^2/v_j^2,\quad t=D/v_j,\quad w=W/2^j.
$$
In particular $g\le\sqrt a$. Use the score
$$
          U=g-b_0 a-n^{-2}t-b_0 w,
                   \qquad b_0=\delta/100 .
$$
Initially no list is discarded and $\bar U\ge\delta/2-5b_0$.

Write $v'=v_{j+1}$. Before discarding newly bad lists, (1) gives
$$
\begin{aligned}
  \mathbb E a'&\le(1+C\tau)a,\qquad
  \mathbb E t'\le t/2+C(1+\sqrt a),\qquad
  \mathbb E w'\le w,\\
  \mathbb E g'&\ge(1-O_q(n^{-4}))g .
\end{aligned}
$$
Here $2^{-K}/v'$ is bounded. On discarding, the loss from $g'$ is at most
$$
           (v'/\tau^2+\tau)a'+(v'/\tau^2)t'.
$$
Indeed $H'>\tau^2$ implies $g'\le (v'/\tau^2)a'$, and for $D'>\tau$ use $\sqrt{a'}\le\tau a'+1/\tau$ and $1/\tau\le v't'/\tau^2$. Discarding the negative terms only improves the score. As $v'\le n^{-24}$, substitution now yields
$$
         \mathbb E U'\ \ge\ U-O_q(n^{-2})(1+a).
$$
In particular the coefficient of $t$ in the lower estimate is at least $-(n^{-2}+v'/\tau^2)/2\ge-n^{-2}$. The same inequality holds for lists discarded earlier.

Whenever $\bar U\ge0$ we have $b_0\bar a\le\bar g\le\sqrt{\bar a}$ and $b_0\bar w\le\bar g$, giving fixed upper bounds for both $\bar a$ and $\bar w$. Choose the next hash maximizing the new average score by enumerating its $q^{O_q(n^2)}$ seeds. Its loss is at most $O_q(n^{-2})$ by averaging, with no independence required across lists. Through $m$ levels the total loss is $O_q(1/n)$. Consequently $\bar g\ge\bar U\ge\delta/4$ and $\bar w\le b_0^{-2}$ at the end.

## 5. Converting trials to an index

Choose two uniform starts. The average probability of a good active meeting on nondiscarded lists, keeping the original denominator, is at least $(\delta/4)v_m$. Require also that each active path have length at most
$$
                  R=\lceil C_q\,2^m n^{24}\rceil .
$$
By the bound on $\bar w$ the average loss is at most $2b_0^{-2}/(C_q n^{24})$. Take $C_q$ large enough to leave probability $\Omega_q(n^{-24})$. Enumerate the two starting positions and retain a pair maximizing coverage. Store these positions and the level seeds as one trial. Remove all lists on which that trial yields a verified map within the cap. Repeating the construction on the remaining lists covers them all in $O_q(n^{26})$ trials by geometric decay, since the original family has size $q^{O_q(n^2)}$.

Here are implementation details for the two time bounds.

* At query time the recursion computes active status and the terminal key while retaining at most $K$ segment terminals at each recursive depth. Abort a path after $R$ level-zero visits. Active paths counted above incur no extra discarded segments. The recursion costs a polynomial per visit, with polynomial workspace. To locate the first common key when both paths are active with a shared terminal, replay the paths with their starting lengths known. Align their ends by skipping the excess initial positions on the longer path, and step together until equality. The common suffix property proves this finds the required meeting. Two paused depth-first traversals suffice.
* Construction computes scores by enumerating lists and single starts or pairs of starts, with no cap $R$ needed. Even an unsuccessful recursion has at most $K^m=q^{O_q(n\log n)}$ leaves. Each list's earlier discard tests and earlier stored trials can be replayed to determine membership. Probabilities have denominators dividing $L$ or $L^2$, and all score averages use polynomial-bit rationals. The numbers of lists, start pairs and candidate hashes at any one level are each $q^{O_q(n^2)}$. Their product still has this bound. The levels and trials are selected successively, with polynomially many selections in all. Thus construction uses the claimed resources.

An isomorphic query pair occurs among the covered lists and yields a verified map. Every nonisomorphic target fails verification on every trial. Stop at the first verified map, stream its scalar translates, and otherwise report the empty list. Since $R\le\sqrt L\,\operatorname{poly}_q(n)$ this proves the query bound outside the flagged cases. Their mean charge was given in §1. For matrix spaces choose injective pencil presentations, forget the uniquely determined label map and condition the uniform pencil on injectivity, exactly as in the cited search theorem. The index is valid for any basis presentation. $\square$
