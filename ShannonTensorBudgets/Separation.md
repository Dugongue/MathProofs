# A sharp separation between average rank and entropy budgets

Use the two tree models in [the short-code obstruction](Tensor.md). Fix a disjoint union $G=\bigsqcup_i G_i$ of finitely many nonempty graphs. Suppose there are real $\lambda_i\ge1$ bounding every mixed code size by $\prod_i\lambda_i^{a_i}$, where $a_i$ counts uses of $G_i$. Put $\Lambda=\sum_i\lambda_i$ and $p_i=\lambda_i/\Lambda$.

Suppose finitely many nonempty **blocks** have codes attaining the corresponding mixed bounds. Each block $j$ specifies $d_j$ ordered roles, one component per role. Assume $p$ is a convex combination, with weights $w_j$, of their component frequency vectors.

**Theorem.** Then $\Theta(G)=\Lambda$. For arbitrarily small positive $\epsilon$, achieving reward per letter at least $\log\Lambda-\epsilon$ requires only constant average entropy budget and $O(\log\log(1/\epsilon))$ average rank budget. If any $\lambda_i>\Theta(G_i)$ the latter bound is sharp, in every field. Logarithms are binary. The constants can depend on this fixed certificate.

See [the quantitative rule](Budget.md) for explicit constants and constructive instances.

## 1. Hierarchical matching

Summing the mixed upper bound over component strings gives $\Lambda^n$. For the converse take $n$ a power of two and a complete binary tree. Draw components independently with probabilities $p_i$. For each leaf assign its component to a compatible role $(j,u)$, so each such role has unconditional probability $w_j/d_j$. This is possible by the convex combination hypothesis. Formally draw, independently at each leaf, a random map from components to compatible roles with those conditional probabilities. The maps will be fixed before use. Delete zero-weight blocks.

Start a leaf with one entry of its assigned role. At an internal vertex concatenate the ordered residual lists of its children, separately for each role. At every vertex, including leaves, for each block match the first remaining occurrence of each required role together, continuing until at least one required role runs out. Each complete match carries an independent codeword from its attaining block, in the indicated order. Leftovers at the root carry fixed filler letters. For fixed maps this gives a code. Different component strings are distinguished immediately. Given the same string, the same matches occur and a different payload is distinguished inside its block.

In a subtree of size $t$, for block $j$ the count of completed matches is the minimum of its $d_j$ role counts, since every match removes one occurrence per role. If $U_t$ is the total number of leftovers at this vertex, then

$$
 \mathbb E U_t=O(\sqrt t),\qquad \Pr(U_t>t^{2/3})\le C\exp(-c t^{1/3}).
$$

The estimates average over both maps and components. Indeed each role count is a sum of $t$ independent indicators with mean $tw_j/d_j$. The total leftovers are bounded by twice the total number of roles times the largest absolute deviation from those means. Use the binomial variance bound for the expectation and the usual Hoeffding inequality and union bound for the tail.

For fixed maps use the distribution of the component string and conditionally uniform independent payloads. The reward of this probability law is

$$
 nH(p)+\mathbb E\sum_{\rm matched\ leaves}\log\lambda_i
 \ \ge\ n\log\Lambda-(\max_i\log\lambda_i)\mathbb E U_n .
$$

Here and below, fixed-map expectations only average over component strings. Averaging this inequality over maps proves the capacity assertion since entropy never exceeds log support size.

## 2. Entropy and rank upper bounds

Across a subtree cut send the lengths of its ordered residual lists and the ordered transmitted letters of all those residual leaves, including any fillers. This transcript is a function of the inside word. Its observed components and the fixed maps determine the internal matches and residual positions. Given the transcript, all external matching uses only these lists of positions represented by role and ordinal, together with the outside components.

For the tensor of square roots of the word probabilities, all nonzero rows sharing a transcript are proportional. Indeed the inside component probabilities and completed internal payload factors depend only on the inside. The factors for crossing blocks depend on the transcript and exterior, including the checks on any fillers. All other factors are exterior. This also proves proportionality for the zero-one support tensor over any field. In the entropy case, tracing out the inside gives a mixture of pure states with transcript probabilities. Its entropy is at most the Shannon entropy of the transcript, by the mixture entropy inequality (equivalently dephase the Gram matrix of the weighted pure states).

The transcript entropy is at most $O(\log(t+1))+\mathbb E U_t\log |V(G)|$ by first specifying the bounded number of lengths. Summing over $n/t$ vertices at each dyadic size gives expected total charge $O(n)$ over the maps. By Markov's inequality choose fixed maps simultaneously giving that bound and $\mathbb E U_n=O(\sqrt n)$, using for example four times the two expectation bounds. The resulting entropy budget is constant.

For rank choose $n$ a power of two of order $\epsilon^{-2}$, with a sufficiently large constant. Put $K=(A\log n)^3$ for a sufficiently large constant $A$. Require $U_t\le t^{2/3}$ at **every** vertex of size $t\ge K$, including the root. The probability of failure over maps and components is $O(n^{-3})$ by the tail estimate and union bound. Choose maps for which this probability over components is $O(n^{-3})$ and $\mathbb E U_n=O(\sqrt n)$ simultaneously. Retain only the passing strings and all their payloads. This restriction preserves row proportionality since subtree tests inside are checked internally, while all remaining tests use only the exterior and transcript.

The log support of the retained code is at least the entropy of the original law conditioned on passing. The entropy chain rule gives a loss at most $1+O(n^{-3})n\log |V(G)|$ from the unconditional entropy, using the binary pass indicator and bounding the conditional entropy on failure by the full alphabet bound. This suffices for the desired rate. Above the cutoff each cut costs at most $O(\log(t+1)+t^{2/3})$ by counting transcripts. The sum over these dyadic levels is $O(n)$. Below the cutoff each cut costs at most $t\log |V(G)|$, giving $O(n\log K)$ in total.

## 3. Rank lower bound

Relabel a component with strict slack as component one and write $\delta=\log(\lambda_1/\Theta(G_1))>0$. Take any weighted code with total rank charge $D$ on any rooted full binary tree. Choose a positive integer $h$. Deleting edges at the cheapest residue class of depths modulo $h$ yields pieces with at most $2^h$ leaves and deleted charge at most $D/h$.

For each piece with $t>0$ leaves let $b$ be the sum of the deleted edge charges incident with it. Its cut against all other leaves has log rank at most $b$. Indeed the complementary branches are disjoint. For each branch the tensor lies in its flattening column space tensored with the remaining factors. Taking bases adapted to these spaces puts the complementary side inside their tensor product. The same bound holds when restricting to any fixed component string or fixing other coordinates.

Call a piece cheap when $b\le\delta t/2$. Unless $D/n\ge\delta h/8$, at least half the leaves belong to cheap pieces since $\sum b\le2D/h$. In each fixed component string, split off every cheap piece lying wholly in component one. The maximum-support row and column bound in [Section 4](Tensor.md) costs at most $2^b$ in size per split. Its detached slice has size at most $\Theta(G_1)^t$. Bound the final remaining slice by the mixed certificate, using size one on empty coordinates. Thus relative to the mixed bound there is a multiplicative saving of at least a factor $2^{\delta t/2}$ for each such piece.

Summing over component strings, using independence under the product distribution $p$, gives

$$
 |C|\le \Lambda^n\prod_{\rm cheap\ pieces}
 \left[1-p_1^t(1-2^{-\delta t/2})\right].
$$

There are at least $n/(2\cdot2^h)$ cheap pieces in the small-budget case. Hence the rate deficit is at least

$$
 \frac{(1-2^{-\delta/2})p_1^{2^h}}{2^{h+1}\ln 2}.
$$

Choosing $h=\lfloor\frac12\log\log(1/\epsilon)\rfloor$ makes this greater than $\epsilon$ eventually. Thus $D/n\ge\delta h/8$, as required. The theorem uses the given mixed certificate and frequency condition. It does not show their existence for arbitrary graphs.
