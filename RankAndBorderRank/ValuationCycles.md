# A valuation criterion for the permanent moment matrix

Let $n\ge3$ and let $K$ be any field. Consider a Laurent-series decomposition with $r$ terms, normalized so that the coefficient of the anchor $e_1$ in each row factor is one. Suppose its sum $X(t)$ satisfies $X(t)-P_n\in t^N(K^n)^{\otimes n}[[t]]$ for $N>0$. Suppose that every other row coefficient has valuation at least $a>0$ and every summand weight has valuation at least $-P$. Put $h=\lfloor(n-1)/2\rfloor$.

**Theorem.** If

$$
N>h\max(0,P-(n+1)a),
$$

then $r\ge2^{n-1}$. In particular this criterion can establish the sharp length lower bound on curved arcs whose repeated-row entries have poles. It also has an entrywise version using the actual valuations instead of $a,P,N$.

For row subset label $S\subseteq\{2,\ldots,n\}$ of size $p$, multiply the indicated non-anchor coordinates in the first $p$ row slots, ordered by label. For column subset label $U$, do the same with the complement $U^c$ of size $q=n-1-|U|$ in the last $q$ row slots. Sum the products with the given summand weights to obtain $M_{S,U}$. The resulting matrix factors through the $r$ terms.

If $|S|<|U|$, then $M_{S,U}$ is an actual coefficient of $X(t)$ and the corresponding coefficient of $P_n$ is zero. Its valuation is at least $N$. For equal cardinalities, the entries reduce to the identity. For $|S|=|U|+1$, the entry is integral because the two sets of row positions are still disjoint. For $|S|-|U|\ge2$, the entry uses repeated row positions. Each contribution contains $p+q\ge n+1$ non-anchor coefficients, counted with multiplicity, so its valuation is at least $(n+1)a-P$.

Expand the determinant by permutations of the subsets. The identity term has valuation zero. Consider a nontrivial directed cycle of a permutation. If all its vertices have the same cardinality, each entry has valuation at least $N$. Otherwise the cycle contains an upward edge, meaning an entry $M_{S,U}$ with $|S|<|U|$. Cut the cycle immediately before each upward edge. Every resulting segment begins with an entry of valuation at least $N$ and continues at nonincreasing sizes. In the nonincreasing part there are at most $h$ size drops of at least two, because the total size drop there is at most $n-1$. Thus every segment has strictly positive total valuation by the hypothesis. Each nonidentity determinant term has strictly positive valuation or is zero. The determinant is a unit.

For the entrywise criterion, retain any collection $\mathcal C$ of subset labels on which every directed cycle of distinct vertices of length at least two has strictly positive total entry valuation. The same proof gives $\operatorname{rank}M\ge|\mathcal C|$. A zero entry has valuation $+\infty$. Thus a bad cycle only prevents this particular certificate on collections containing the cycle.

## At most two unrestricted weights

**Theorem.** Keep the normalization and the assumption $X(0)=P_n$, and suppose all non-anchor coordinates have valuation at least $a\ge0$. If all summand weights except for at most two have valuation at least $-(n+1)a$, then $r\ge2^{n-1}$. The two exceptional weights can have arbitrarily large pole orders. When $a=0$, the row factors need only remain in the anchor chart and all but two weights must be integral.

Write $P_0=(n+1)a$. If there is only one exceptional weight, append a formal second weight zero for the argument. Denote the two weights by $\lambda_1,\lambda_2$, and collect the normalized non-anchor coordinates of their row factors into vectors $w_1,w_2$. The all-anchor coefficient is the sum of all the weights and is integral. Subtracting the other weights gives $v(\lambda_1+\lambda_2)\ge-P_0$.

For each coordinate $j$, the coefficient with precisely that non-anchor coordinate is integral. Subtract the contributions of the other summands, which have valuation at least $a-P_0$, and subtract $(\lambda_1+\lambda_2)w_{2,j}$, which has that same lower bound. The result gives

$$
v\bigl(\lambda_1(w_{1,j}-w_{2,j})\bigr)\ge a-P_0 .
$$

For any monomial $m$ of positive degree $d$ in the normalized row variables, expand $m(w_1)-m(w_2)$ by replacing its factors one at a time. Each summand has a coordinate difference and $d-1$ other factors of valuation at least $a$. After multiplying by $\lambda_1$ it has valuation at least $da-P_0$. The term $(\lambda_1+\lambda_2)m(w_2)$ has the same lower bound. Hence the two exceptional weights together make a contribution of valuation at least $da-P_0$ to every degree-$d$ moment, including every moment which repeats row positions. Each repeated-row entry of $M$ has degree at least $n+1$, so it is integral. The specialized matrix has diagonal identity blocks and vanishing blocks above them, proving that $r\ge2^{n-1}$.

There is also a residue test when some cycles have total valuation zero. If the graph has no negative cycle, add an auxiliary source with a zero-weight edge to every vertex. Let $d_S$ be the minimum weight of a path from this source to $S$, ignoring edges from zero matrix entries. These integers exist because deleting a nonnegative cycle cannot increase path weight. For every finite-weight edge $S\to U$, one has $d_U\le d_S+\operatorname{ord}_t M_{S,U}$. The matrix with entries $t^{d_S-d_U}M_{S,U}$ is therefore integral and has the same rank over $K((t))$ as $M$. Its residue rank lower-bounds $r$. In particular, invertibility of this finite residue matrix suffices to prove $r\ge2^{n-1}$, including cases in which the determinant receives contributions from nonidentity permutations of valuation zero.

## An example with a pole in a repeated-row entry

For $n=3$, start with an exact four-term sign decomposition after scaling the two non-anchor coordinates by $t$ and the weights by $t^{-2}$. For this example take characteristic different from two. Add four extra weighted terms indexed by $\varepsilon,\delta\in\{0,1\}$, with weight $(-1)^{2-\varepsilon-\delta}t^{-5}$, and row factors

$$
(e_1+t e_2)\otimes(e_1+\varepsilon t e_2+\delta t e_3)\otimes(e_1+t e_3).
$$

These four terms would sum to zero. Modify only the first-row factor of the term with $\varepsilon=\delta=1$, replacing its $e_2$ coefficient by $t+t^M$, where $M\ge7$. The modified sum differs from $P_3$ by $t^{M-5}$ times an integral simple tensor. The hidden entry with $S=\{2,3\}$ and $U=\varnothing$ contains a term $t^{-1}$ from the added summands and has valuation $-1$. Indeed in that entry the middle row supplies both an $e_2$ and an $e_3$ coefficient, while the outer rows each supply one. Here $a=1$, $P=5$, $h=1$, and $N=M-5\ge2$. The theorem certifies a unit determinant even with this pole.

In every size $n\ge3$ and characteristic different from two, the same criterion can tolerate poles of any prescribed positive order $L$ in an overlapping entry. Start from the exact signed decomposition

$$
2^{-(n-1)}t^{-(n-1)}
\sum_{\epsilon\in\{\pm1\}^{n-1}}\left(\prod_{j=2}^n\epsilon_j\right)
\left(e_1+t\sum_{j=2}^n\epsilon_j e_j\right)^{\otimes n}.
$$

A word survives the signs only when every non-anchor label occurs an odd number of times. Degree $n$ consequently permits exactly one occurrence of each non-anchor label and one anchor. In the all-positive term put $x=e_1+t\sum_{j=2}^n e_j$ and $v=e_2+e_3$. Add $t^{-P}(q_++q_--2x^{\otimes n})$, with $P=2n+L$. Here $q_-$ changes the second row to $x-t^2v$, and $q_+$ changes it to $x+t^2v$ and the first row to $x+t^B e_2$. The modification of the tensor has order at least $B-P$, because the sum with the first row held fixed cancels. For the moment using all non-anchor labels in both its prefix and suffix, the second row contributes two coordinates. Before the $t^B$ correction the added contribution equals $2t^{2n-P}$, since the other factors give $t^{2(n-2)}$ and the quadratic difference is $2t^4$. The correction is integral when $B>P$.

Take $B-P>h\max(0,P-(n+1))$. The moment entry has valuation $-L$, and the cycle theorem certifies a unit determinant. Thus the test applies to examples with arbitrarily large actual poles in the moment matrix. The example uses $2^{n-1}+2$ summands.

## A disjoint tensor product bound

Let $B$ be a tensor and let $L$ be a linear map on its tensor space with matrix-valued output. Suppose that $L$ sends each simple tensor to a matrix of rank at most $c>0$. Then over an infinite field

$$
R(P_n\otimes B)\ \ge\
\left\lceil 2^{n-1}\frac{\operatorname{rank}L(B)}{c}\right\rceil ,
$$

where the disjoint tensor product retains all individual modes and $R$ means ordinary rank. In fact the same construction gives

$$
R(P_n\otimes B)\ \ge\ \underline{R}(I_{2^{n-1}}\otimes B),
$$

where $I_d$ is the two-mode identity tensor of size $d$.

Take an exact decomposition with $r$ terms $a_\ell\otimes b_\ell$, each simple in its own modes. Choose $\beta$ nonzero on each of the finitely many original row vectors and set $\alpha_t=e_1^*+t^n\beta$. Normalize the row vectors by their $\alpha_t$-values over $K((t))$, absorbing the scalars into $b_\ell$. The complement subset matrix is now $B$-valued, with the simple tensor $b_\ell$ in place of each scalar weight. Each entry still factors as a sum $u_\ell(S)v_\ell(U)b_\ell$, so the resulting tensor has rank at most $r$.

For an entry above by size, put $d=|U|-|S|$. All row positions used by the two products are disjoint. The entry is an actual coefficient of $P_n\otimes B$ in which $d+1$ unused slots are evaluated by $\alpha_t$. At most one of those slots can contribute $e_1^*$ to a nonzero term. Hence the entry has valuation at least $nd$. For equal sizes the visible entries reduce to the identity tensored with $B$. For an entry below by size put $d=|S|-|U|$. The overlap has $d-1$ rows, including the case $d=1$ of no overlap. On each overlapping row a single denominator $\alpha_t(a_{\ell,i})$ remains after accounting for the original normalization scalar. Every such denominator has valuation at most $n$, so the entry has valuation at least $-n(d-1)$.

Multiply row $S$ by $t^{(n-1)|S|}$ and column $U$ by $t^{-(n-1)|U|}$. An entry strictly above by size has valuation at least $d$, and an entry strictly below has valuation at least $n-d\ge1$. Thus the whole tensor specializes to $I_{2^{n-1}}\otimes B$. The generic rank bound gives the stated border rank inequality. Applying $L$ to the $B$ factor and grouping the two corresponding matrix sides gives a matrix of rank $2^{n-1}\operatorname{rank}L(B)$ on the limit. Every original simple term has matrix rank at most $c$, proving the first inequality.
