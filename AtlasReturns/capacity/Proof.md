# Shannon capacity near a common dense graph

## 1. Result

[ProofAtlas #275, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether every nonempty finite graph $G$ given by its adjacency matrix admits uniform rational approximations to its Shannon capacity within $2^{-t}$ for arbitrary $t\ge1$. Write
$$
 \Theta(G)=\sup_{k\ge1}\alpha(G^{\boxtimes k})^{1/k},
$$
where two different words are adjacent in the strong power when in every position they agree or are adjacent. An independent code therefore needs a distinguishing position for every pair of distinct words. Actual codes give effective lower bounds. We study the missing upper direction. **The unrestricted computability question remains unresolved here.**

Fix any rational $\delta>0$ and any total computable integer-valued function $F(N)\ge1$ with $\log F(N)=o(\log N)$. No effective modulus of this limit is needed.

**Theorem.** The following are equivalent, even relative to an arbitrary oracle.

1. Shannon capacity is uniformly computable to arbitrary absolute precision.
2. On just the graph family constructed in Sections 3–4 there is a total algorithm returning a rational $U$ with
$$
 \Theta(Y)\le U\le 2F(N)\Theta(Y),\qquad N=|V(Y)|.
$$
3. On the same family one can distinguish $\Theta(Y)\le b$ from $\Theta(Y)\ge 2F(N)b$ given a positive rational $b$, with arbitrary answers in the gap. The algorithm must halt for every threshold on this family.

The reduction to (2) or (3) uses a finite **nonadaptive** batch for each input. All queries in that batch have the following properties.

* They live on **one vertex set**, with the **same transitive action** by a simple alternating group. The action can be imprimitive.
* Both each query graph and its complement have diameter two. If $A$ is its adjacency matrix and $J$ the all-ones matrix, then $\|A-J/2\|_{\rm op}=O(N/\log N)$, uniformly over the family. In particular both are dense with edge density tending to $1/2$, and all nonprincipal eigenvalues are $O(N/\log N)$.
* There is a common explicit baseline $Y_0$ with exactly known integer capacity $\Theta(Y_0)\le 2\log_2 N$ and the same symmetry. Queries only **delete** edges of this baseline. Even the union of all allowed edit locations has maximum degree at most $N^\delta$. Both these locations and the baseline can be fixed given the input vertex count and requested accuracy, before seeing any input adjacencies.
* All probes have order singly exponential in a block length $n$, with the constant in the exponent depending on the original alphabet and $\delta$. In particular taking the $n$th root absorbs even the allowed subpolynomial approximation factor. Computational efficiency is not claimed.

The proof uses a common refinement of all symbol-count constraints. One family of auxiliary letters represents **every** type at the same length. Compressing the label information preserves the capacity of each type exactly. A second transformation places the type inside a near-random graph, with an exact known scaling at every block length. This illustrates why classifying a translation by the density of the constraints it changes can be misleading.

**Context.** We use the idea of type classes, as in [Vrana and Zuiddam, Lemma 7.1](https://arxiv.org/pdf/2611.34664#page=54). A [December 3 research note in the Witsenhausen rate catalog](https://www.gokhanmergen.com/agentic-information-theory/problems/zero-error-source-coding-side-info.html) already gives quantitative nonadaptive reductions to connected Cayley graphs by exact types. We include the type estimate for completeness. Our focus is the simultaneous refinement, dense perturbation, common symmetry and coarse accuracy. The graph input is exact. The noncomputability phenomena for channels specified by computable real transition probabilities in [Boche and Deppe](https://arxiv.org/abs/2010.06873) do not decide this question. No priority claim is made.

## 2. Projection to one exact type with a uniform loss

Let $q=|V(G)|\ge2$ and $n\ge q$. A type $c$ is a vector of $q$ nonnegative integers summing to $n$. Let $X_c$ be the subgraph of $G^{\boxtimes n}$ on all words with these counts. Put
$$
 B_n=(4qn(n+1))^q,\qquad M_n=\max_c\Theta(X_c).
$$
Then
$$
 M_n\le\Theta(G)^n\le B_n M_n. \tag{1}
$$
The first inequality follows by inclusion. For the second take any independent code of length $nk$. Restrict to one overall type $b$, losing a factor of at most $(nk+1)^q$. Put $a_i=\lfloor b_i/k\rfloor$, $m=\sum_i a_i$, $r=n-m<q$ and $s=b-ka$. Write $T(a)$ for the number of words of counts $a$. After a uniformly random coordinate permutation, the probability for each remaining word that its first $k$ consecutive blocks of length $m$ each have counts $a$, with the remaining $rk$ letters of counts $s$, equals
$$
 \frac{T(a)^k T(s)}{T(b)}
 \ \ge\ \frac{T(a)^k}{\binom{nk}{rk}T(ka)}
 \ \ge\ (n+1)^{-qk}(4n)^{-qk}.
$$
The first inequality partitions the positions into the two indicated count vectors in at least one way. For the second, under independent letters of probabilities $a_i/m$ the counts $a$ are a most likely type of length $m$. Indeed any positive-probability count vector different from $a$ improves by moving a unit from a surplus to a deficit. Hence its probability is at least $(m+1)^{-q}$. The probability of $ka$ at length $km$ is at most one. The letter weights cancel in the ratio. Finally use $\binom{nk}{rk}\le(en/r)^{rk}$ for $r>0$, and one when $r=0$.

Keep all successful words for a good permutation and then fix the last $rk$ letters, losing at most another $q^{rk}$. The remaining blocks still form an independent code. Pad every block with $r$ copies of one fixed letter to obtain a code in $X_c^{\boxtimes k}$ for $c=a+r e_1$. Thus
$$
 \alpha(G^{\boxtimes nk})\le (nk+1)^q B_n^k M_n^k .
$$
Take $k$th roots and pass to the limit, using supermultiplicativity of independence under strong products. This proves (1) without assuming additivity on disjoint unions or multiplicativity on arbitrary products.


## 3. One common refinement and one common graph

Use lengths $n=q(2^h-1)$ for $h\ge1$. Take $q$ auxiliary letters of each size $2^j$, $0\le j<h$. A refined word is a permutation of the multiset where each auxiliary letter occurs according to its size.

**Refinement lemma.** Every type $c$ admits a map from the auxiliary letters to the $q$ symbols adding their sizes to exactly the requested counts. Allocate from largest size to smallest. At level $j$ the remaining demands $u_i$ sum to $q(2^{j+1}-1)$, so $\sum_i\lfloor u_i/2^j\rfloor\ge q$ by bounding each remainder by $2^j-1$. Place the $q$ letters and continue. This gives a surjection of refined words onto type-$c$ words. The number $W$ of refined words is at most $(4q)^n$. Indeed assign probability $2^{j-h}/q$ to each letter of size $2^j$ and any unused mass to an extra symbol. Every refined word has probability
$$
 q^{-n}2^{-q\sum_{j<h}(h-j)2^j}\ge (4q)^{-n}
$$
since the sum equals $2^{h+1}-h-2\le 2(2^h-1)$.

Choose an integer $\ell\ge2$ so large that $24\ell q\le 4^{\ell\min(\delta,1)}$ and take the least $D\ge\ell n$ such that $s=2D+1=2^b-1$ for an integer $b$. Then $D\le 2\ell n$. On the $s$ positions put the following data.

* A marked position $i$.
* A set $S$ of $D$ stars excluding $i$.
* Of the remaining $D$ positions, choose $n$ active ones and place a refined word on them. Fill the other positions with blanks.

Each such decorated word is one vertex. For a fixed pair $(i,S)$ the number of vertices is
$$
 M=\binom Dn W\le(24\ell q)^n.
$$
The total number is
$$
 N=s\binom{2D}D M,\qquad 4^D\le N\le s4^{2D},
 \qquad M\le N^\delta.                           \tag{2}
$$
The lower bound follows from the largest binomial coefficient. For each type use the refinement lemma, relabel the active positions and read them in their natural order to obtain the projected word.

For distinct vertices define adjacency in $Y_c$ by these three rules.

1. Different markers. Join exactly when the two star sets have even intersection size.
2. Same marker, different star sets or different active sets. Always join.
3. Same marker, same stars and same active positions. Join if the two projected words are identical or adjacent in $X_c$.

For the baseline $Y_0$ always join in rule 3 as well. Only pairs in rule 3 can change. Even allowing every pair with common $(i,S)$ gives edit degree below $M$.

The alternating group on the positions acts transitively. Indeed the full permutation group acts transitively and one can correct parity by interchanging two stars at the destination. The order of reading active positions has no effect on rule 3 because both projected words there undergo the same permutation. The group is simple since $s\ge5$, and the marker makes the action faithful.

**Exact transfer by binary hyperplanes.** For every $k\ge1$ we have
$$
 \alpha(Y_c^{\boxtimes k})=s^k\alpha(X_c^{\boxtimes k}),\qquad
 \Theta(Y_c)=s\Theta(X_c),\qquad \Theta(Y_0)=s.          \tag{3}
$$
For the upper bound take a code of length $k$ and keep a largest class with the same marker sequence, losing at most $s^k$. A distinguishing coordinate of any pair in this class must be in rule 3, and hence remains distinguishing after projection. The resulting word map is injective on the class. In the baseline the class has size at most one.

For the lower bound label the positions by the nonzero vectors of $\mathbb F_2^b$. For marker $i$ choose a linear functional taking value one on $i$, and let $S_i$ be its kernel with zero removed. This has size $D$ and avoids the marker. Any two chosen star sets intersect in $2^{b-2}-1$ or $2^{b-1}-1$ positions, both odd since $b\ge3$. Thus **every pair with distinct markers and these star sets is nonadjacent**, independently of the other decorations. For each marker fix an active set and choose one lift per type word. This gives $s$ disjoint induced copies of $X_c$ with no cross edges. Use an optimal code of length $k$ separately on each of the $s^k$ marker sequences. The baseline has one independent vertex per marker as well. This proves (3). By (2), $s\le 2\log_2 N$. In fact the projection retaining the marker and type word and the section just constructed both preserve distinct nonadjacent pairs, giving equivalence in the graph cohomomorphism preorder.

## 4. Structural promises

**Diameter.** Given two star sets $S,T$, for each bit $b$ there is a $D$-set $U$ with both $|S\cap U|$ and $|T\cap U|$ congruent to $b$ modulo two. For equal sets use an intersection of size zero or one. For distinct overlapping sets, choose a representative from each of the four regions of the Venn diagram, including the outside. Fix any $D-1$ positions avoiding all four representatives. Adding one representative allows any pair of parities. For disjoint sets use $b$ elements from each initially. Add pairs of elements from within either set until a total of $D$ (even $D$) or $D-1$ (odd $D$) is reached, using the outside position in the odd case. There is enough room since $2\lfloor(D-b)/2\rfloor\ge\lfloor D/2\rfloor-b$ for $D\ge2$. Pick a marker outside $U$ distinct from both original markers and complete that vertex arbitrarily. The even choice gives a common neighbor in the graph and the odd one in its complement. Both edge types occur, so both diameters equal two.

**Spectrum.** On all subsets of the $s$ positions the matrix $H_{ST}=(-1)^{|S\cap T|}$ satisfies $HH^{\mathsf T}=2^s I$ by cancellation. Restrict to $D$-sets and repeat each row and column $(D+1)M$ times for the choices of marker and remaining data. This repeated matrix has norm at most $(D+1)M2^{s/2}$. Half of it agrees with $A-J/2$ off the equal-marker blocks. The remaining correction is symmetric with absolute row sums at most $N/s$. Hence
$$
 \frac{\|A-J/2\|_{\rm op}}N
 \le (D+1)2^{-D-1/2}+\frac1s
$$
by (2) and $s\binom{2D}D\ge 4^D$. This is $O(1/\log N)$, uniformly by the upper bound in (2). The complement adds at most $1/N$ to the estimate. Both are regular by transitivity.


## 5. Computing a certified bracket

Given a capacity algorithm with arbitrary absolute precision, an approximation with error at most $1/8$ plus $1/8$ suffices for (2) in the theorem, as capacities are at least one. For the threshold question in (3), approximate within $b/4$ and compare with $3b/2$.

Conversely, from the threshold algorithm run the thresholds $1,2,4,\ldots,2^{\lceil\log_2 N\rceil}$ on each graph. Let $b_*$ be the smallest threshold answered low, which exists since the final one must be low. Then $\Theta(Y)<2F(N)b_*$, and $b_*\le2\Theta(Y)$ by the previous answer or by $\Theta(Y)\ge1$. Thus either coarse oracle gives upper estimates $U_c$ within factor $K=4F(N)$ of the true values. Set $U=\max_c U_c$. From (1) and (3),
$$
 \left(\frac{U}{Ks}\right)^{1/n}\le\Theta(G)
 \le(B_n U/s)^{1/n}.                                      \tag{4}
$$
For fixed $q,\delta$, we have $\log N=O(n)$ and $\log(B_n K)=o(n)$. Search over $h$ before any queries until
$$
 B_n K\le (1+2^{-t-2}/q)^n.
$$
The test uses only rational arithmetic. Since $\Theta(G)\le q$, (4) now has width at most $2^{-t-2}$. Approximation of either endpoint by rational bisection within $2^{-t-2}$ suffices. The case $q=1$ has capacity one. This proves the theorem.

The same reasoning works if $K$ is an effective error factor satisfying $\log K=o(n)$ and depending on the whole promise description. The number of types is $\binom{n+q-1}{q-1}$. There is no need to choose the type attaining $M_n$ in advance.

### An alternating Cayley variant

A Cayley version uses precisely the same family, pulled back along $\sigma\mapsto\sigma v_0$ from the alternating group on $s$ positions for a fixed vertex $v_0$. Join distinct permutations with the same image or adjacent images. This gives a simple Cayley graph by left invariance. Lifts preserve capacity exactly by taking one representative per vertex in one direction and projecting words in the other. Both diameters remain two, since each vertex has neighbors and nonneighbors outside its fibre and the common neighbors proved above lift. The spectral estimate relative to the number of vertices persists up to $1/N$, by repeating the matrix and correcting within the fibres. The new order $N'=s!/2$ has $\log N'=O(n\log n)$, so the reduction works even with any computable factor satisfying $\log F(N')=o(\log N'/\log\log N')$. The edit degree there is only bounded by $N' M/N$ and the spectral estimate is in terms of the former $N$. We do not assert the original stronger bounds in terms of $N'$.

## 6. A limitation and the missing step

No estimate based just on the baseline, the edit locations and their small relative size can give the desired accuracy. For $q=2$ use the balanced type at any of the permitted lengths. For the complete input graph the output is the baseline. For the edgeless input graph it has capacity at least $\binom n{n/2}\ge 2^n/(n+1)$ by (3). For fixed $\delta$ and $\ell$, (2) makes the ratio at least a fixed positive power of $N$ for all sufficiently large $n$. Even the topology of a uniformly dense nearly random sequence with the same limiting edge statistics can thus discard the required rate information.

The precise remaining task is to give **one** certified computable upper procedure for this family with error factor $2F(N)$ as above, or to prove such a procedure impossible. The construction propagates lower bounds and transfers certain upper bounds. It supplies no general upper procedure with the required guarantee. The family contains the type constraints in designated small blocks, and that information can control the answer despite its sparse location. Neither the geometric compactness argument for bounded response ranks nor a limit of finite independent codes supplies a modulus for those blocks here.

Run [Check.py](Check.py) with Python 3.11 and assertions enabled. It checks the type projection ratios and dyadic refinements, the parity witnesses, a small model of the adjacency rules on two symbols (using smaller padding), the binary hyperplane sections, and the common-marker code implication. The finite computations are diagnostics for the proofs.


## 7. The edit threshold and a single query

The distinction between a subpolynomial number of edits per vertex and a small fixed power has a direct upper bound. If $Y$ is obtained from $Y_0$ by deleting edges forming a graph $H$, then
$$
 \Theta(Y_0)\le\Theta(Y)\le\chi(H)\Theta(Y_0)\le(1+\Delta(H))\Theta(Y_0).
$$
Indeed color the deleted edges' **endpoints** by a proper vertex coloring of $H$. In any code for $Y$, restrict to a single sequence of colors, losing at most $\chi(H)^k$. No distinguishing coordinate within this subcode can be a deleted edge. This gives the upper bound and greedy coloring gives the last inequality. So a known baseline already suffices for a coarse upper estimate at the scale of the edit degree. In particular a construction with $\log N=O(n)$ and subpolynomial edit degree could not hide an exponential-in-$n$ capacity ratio against that baseline.

One may also replace the entire batch of upper estimates by **one** estimate if transitivity can be weakened. In the decoration in Section 3 add a tag recording one type $c$ of length $n$. In rule 3 use the original rule when tags agree and join every pair when tags differ. The baseline again always joins in rule 3. The multiplier of $M$ is at most $(n+1)^q$. Take the original construction with exponent $\delta/2$ and sufficiently large $n$ so that $(n+1)^q\le N^{\delta/2}$. This still gives edit degree at most $(N')^\delta$ for the enlarged order $N'$ with $\log N'=O(n)$. Diameter and spectral estimates hold by the same proofs. The alternating action has one orbit per type, hence only polynomially many orbits in $\log N'$ for fixed $q$.

Write $Y_*$ for the tagged graph. Then
$$
                  s M_n\le\Theta(Y_*)\le s\Theta(G)^n.
$$
The lower bound uses an induced copy for each fixed tag. For the upper bound restrict a code to a common marker sequence. A distinguishing position there has equal tags and survives projection of both vertices to their length-$n$ words in $G$. Concatenating these words therefore gives an independent code of length $nk$ in $G$, even though a different pair of original words may rely on a different tag. This avoids assuming that the capacity of a complete join is the maximum of its component capacities. With $U$ a single upper estimate within factor $K$ for $Y_*$, the same bracket (4) follows. The threshold implementation still uses several thresholds.
