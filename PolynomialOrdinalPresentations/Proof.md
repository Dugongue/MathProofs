# Comparing polynomial-time presentations of a fixed ordinal

[Grochow, Section 6](https://arxiv.org/pdf/2301.07123#page=30) proposes studying polynomial-time ordinals, including orders on languages. Take a single domain, the unary words $0^n$ for $n\ge1$. Every well-order here satisfies the chain bound in Definition 6.1, since only $n$ words have length at most $n$.

A presentation has polynomial-time strict comparison. A polynomial embedding is a strictly increasing polynomial-time map. We distinguish embeddings with polynomial-time inverse on the image. Isomorphisms are onto with both directions polynomial-time.

**Theorem.** Fix any infinite computable ordinal $\alpha$. For every $\Sigma^0_2$ preorder $R$ on $\mathbb N$ there is a computable sequence of polynomial-time presentations $L_i$ of **that same ordinal** on this same unary domain satisfying
$$
\begin{aligned}
 iRj
 &\iff L_i\text{ polynomially embeds in } L_j\\
 &\iff L_i\text{ polynomially embeds in } L_j
       \text{ with polynomial-time inverse on the image},\\
 iRj\ \land\ jRi
 &\iff L_i\text{ and } L_j\text{ are polynomially isomorphic}.
\end{aligned}
$$
The embeddings for true comparisons can even be taken with word lengths within a constant factor in both directions. Equivalent indices give orders isomorphic by a finite permutation.

Thus on this promise the embedding relations are complete for $\Sigma^0_2$ preorders under computable reducibility, and isomorphism is complete for $\Sigma^0_2$ equivalence relations. For the upper bounds on clocked comparison programs, existentially choose clocked maps and check strict preservation, output validity and any required round trips by universal tests on words. We make no claim that the promise itself can be decided. For equivalence relation hardness take $R$ symmetric. For context see [Ianovski, Miller, Ng and Nies](https://arxiv.org/abs/1302.0580).

## 1. Eventual implications

Write $iRj$ as $\exists u\,\forall v\,Q(i,j,u,v)$ with $Q$ computable. Construct finite sets $D_s$ such that
$$
 iRj\quad\Longleftrightarrow\quad
 \text{for all sufficiently large }s,\quad i\in D_s\ \Longrightarrow\ j\in D_s. \tag{1}
$$

For each $k$ and each $i,j\le k$ start a task. On $\{0,\ldots,k\}$ retain $a\to b$ while some witness $u\le k$ has passed all tests so far for $Q(a,b,u,v)$. Run tests in increasing finite rounds. At the first round with no path from $i$ to $j$, emit the set reachable from $i$, including $i$ itself, and end this task. Dovetail all tasks. If $iRj$ fails then for every large $k$ the corresponding task eventually emits, since the final finite graph has only true edges and $R$ is transitive. If $aRb$ holds then every task with $k$ above the indices and a true witness retains that arrow, so every set it emits respects the implication. Only finitely many smaller tasks exist.

Use a fixed machine with at most one completed emission per step. Take $D_s$ to be the set emitted at step $s$, empty on silent steps. Simulation for $s$ steps with a tape storing the current list gives access to $[i\in D_s]$ in polynomial time in $s+1$ for each $i$.

## 2. Type omega

First work with positive integers as unary names. Put $m_0=4$, $m_{s+1}=m_s^2$. Block $s$ consists of
$$
 [a,b)=[2^{m_s},2^{m_s^2}).
$$
Order the blocks from left to right, preceded by the integers below 16 in ordinary order. Use ordinary order within block $s$ when $i\notin D_s$. For $i\in D_s$ divide it into bins $[t,2t)$ with $t$ a power of two. Mark the first eighth of each bin red and its second eighth blue. List the red parts in increasing order of bin, then the blue parts in decreasing order of bin, then the remaining parts in increasing order of bin. Within each part use increasing order. Call this the folded order. Each block is just a finite permutation, so the whole order has type $\omega$.

All comparisons are polynomial-time. Even when the name is just $a$, the endpoint $b$ has only $1+(\log_2 a)^2$ binary digits. One can handle a part at a time by endpoint arithmetic. In particular one can compute the rank of a name or locate the name of a given rank within a known block by summing sizes of the indicated parts and taking offsets.

## 3. Positive comparisons and the effect of omissions

Suppose $iRj$. Fix a cutoff after which every folded source block is also folded in the target. Match the earlier blocks bijectively by rank. In the later target blocks omit the red and blue parts exactly when the source is ordinary and the target is folded. Embed by equal rank in the remaining sequence. This gives a strictly increasing map.

We verify the length bounds, since changing the number of points in one block affects every later block. For a source name $n$ in $[a,b)$ let $r$ be its zero-based position in this block and $d$ the total number of earlier omissions. We have $d\le a/4$. The image is at position $r+d$ counting from the start of the retained target block and continuing into the next if necessary.

* For identical blocks without spill into the next block this shifts the position by at most $a/4$. In a folded block each part has at least $a/8$ points and adjacent parts have bin bases differing by at most a factor of two, including the two turns. The shift crosses at most three boundaries. The length ratio in either direction is at most 16. Ordinary blocks give the bound directly.
* For an ordinary source and a folded target without spill, $r=n-a$. The retained target is sorted and keeps the final three quarters of each bin. The image $y$ is at least $n$. If its bin starts at $t$, the preceding retained bins have $3(t-a)/4$ points. Thus $3(t-a)/4\le n-a+d$, giving $y<2t\le 8n/3$.
* In case of spill, the position in the next retained block is less than or equal to $d+(b-a)/4\le b/4$. That block already has more than $b/4$ retained points in its first two bins listed in increasing order at the start, counting just the red parts if it is folded and unchanged. Hence $b\le y<4b$. For a source block equal to the target the spill comes from its final $d$ positions, all in the last bin. With deletions in the current block the source is ordinary and $n\ge a+3(b-a)/4-d\ge 3b/4$. Either way $n\ge b/2$.

Rank arithmetic with the known cutoff computes the map in polynomial time. In the spill case even the next block endpoint has only $1+(\log_2 a)^4$ digits. The bounds permit writing the output in unary, and a polynomial-time inverse on the image follows even by searching all inputs through a constant times the given length. The finitely many initial blocks affect only that constant. If $iRj$ and $jRi$ then the two block patterns eventually agree, giving an isomorphism by a finite permutation.

## 4. All infinite computable ordinals and the converse

Write $\alpha=\omega+\beta$ with $\beta$ computable. Below $\omega^2$ subtract one from the finite coefficient of $\omega$ and keep the finite remainder. At or above $\omega^2$ take $\beta=\alpha$.

Reserve some of the unary lengths $2^s$ as markers. Use them for the tail $\beta$. For a finite tail take the required number of successive powers of two. For an infinite tail fix a computable copy of $\beta$ on $\mathbb N$. A machine computes in succession all comparisons through index $j$ for $j=0,1,\ldots$, signaling at a separate step $s_j$ on completion of each prefix. Reserve $2^{s_j}$ for point $j$. Simulating through the exponent tests for markers and recovers their comparisons by the time the larger marker is reached. Thus the tail has polynomial-time comparison.

Use the nonmarkers in numerical order as the names of the preceding construction, replacing integer $n$ by the $n$th nonmarker. This relabelling is polynomial-time in both directions and changes lengths by at most a constant factor, since only powers of two are excluded. Put the markers after all the nonmarkers in the order and take the identity on them for positive embeddings. This proves the forward results on the full domain.

Finally suppose $iRj$ fails. In arbitrarily late blocks the source is folded and the target ordinary. The $3a/4$ uncoloured points of the first bin in the source each have at least $b/8$ predecessors, since the red and blue parts of the last bin have already appeared. These points use nonmarker names of length $O(a)$. A polynomial embedding must send them to distinct words of lengths at most $p(a)$ for one polynomial $p$. At most $O(\log(p(a)+2))$ of those lengths are tail markers. Thus some image is in the initial $\omega$ part, with underlying numerical name at most $p(a)$. For all sufficiently late blocks $p(a)<b/8$. If that name belongs to an earlier block it has fewer than $a$ predecessors, and if in the current ordinary block it has at most $p(a)$. Neither allows $b/8$ predecessors. This contradicts strict preservation alone.

The converse therefore holds even without an inverse time bound. An isomorphism supplies embeddings both ways, proving the remaining implication.

