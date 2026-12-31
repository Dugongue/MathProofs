# Exact ordinary subrank of ordered multiplication in truncated free algebras

Let $F$ be any field, $k\ge 1$, $b\ge2$, and $0\le r<k$. Put
$$
 A=F\langle x_1,\ldots,x_b\rangle/(\text{all words of length greater than }r),
 \qquad T_{b,k,r}(u_1,\ldots,u_k)=u_1\cdots u_k .
$$
The tensor has $k$ inputs and one output. Its ordinary subrank $Q_F$ is the largest $n$ for which there exist linear maps $U_i:F^n\to A$ and $\ell_h:A\to F$ satisfying
$$
 \ell_h(U_1(v_1)\cdots U_k(v_k))=\prod_i (v_i)_h
 \qquad(1\le h\le n).
 \tag{1}
$$

**Theorem.** Define
$$
 a=k-r,\quad q=b+1,\quad \delta=k-qa,\qquad
 D=\min\{2aq-2,\ 3b,\ ab+4\}.
$$
Then
$$
 Q_F(T_{b,k,r})=
 \begin{cases}
 \min\{b,\lfloor k/a\rfloor\},&\delta<D,\\
 b+1,&\delta\ge D.
 \end{cases}
$$

Every attained width has a restriction selecting individual words with coefficient one. The upper bound holds for arbitrary linear maps, even for multiplication in any finite-dimensional unital associative split local algebra $F1\oplus J$ with $J^{r+1}=0$ and $\dim J/J^2\le b$. In particular it holds for every quotient obtained by imposing further relations on the free truncation.

At $k=qa$, Ju [1] excludes ordinary width $q$ and gives geometric width $q$ for $b\ge3$. The earlier [border and filtration argument](../VisibilityAndSubrank/Tensor.md) treats the binary case as well and gives an ordinary exclusion for a short interval beyond $qa$. Together with that geometric classification the theorem gives **the entire gap locus** for $b\ge2$ and $r<k$. The geometric value exceeds the ordinary one by one exactly for $0\le\delta<D$ except $(b,k,r)=(2,3,2)$, and elsewhere they agree. Only this comparison uses the geometric classification.

The proof of the ordinary formula is self-contained. It charges a loss for moving radical letters through slots offering all tangent directions. Three constructions match the three bounds, corresponding to different ways of preventing those moves.

## 1. Slot types and degree costs

A slot in (1) with width $n$ gives an injective map $U_i$. Let $\alpha_i$ be its scalar functional, namely $U_i$ followed by projection onto $A/J=F$. Say the slot is owned by label $h$ when $\alpha_i$ is a nonzero multiple of the coordinate functional $v\mapsto v_h$. A nonzero scalar functional need not have an owner.

For each label $h$, choose independently an argument in every slot with coordinate $h$ equal to one. At any slot not owned by $h$ one may require the chosen element to be in $J$, by annihilating $\alpha_i$. Further, the space of functionals pulled back from $A/J^2$ has dimension at most $b+1$. For every coordinate outside this space one may require the chosen element to be in $J^2$. These choices follow from elementary annihilator duality. Assign the costs zero at owned positions, one at other positions and an additional one for each coordinate outside the indicated space. The total for each label is at most $r$ since the product is detected by (1). Products involving powers of $J$ have at least the sum of their degrees, even with arbitrary elements interposed.

Thus $na\le k$. Also if $n\ge b+2$ each slot costs at least $n-1+1=n$ over the labels, impossible since $nr<nk$. For $n\le b$ with $na\le k$, choose disjoint sets of $a$ positions for each label. At its own positions a label supplies the empty word, elsewhere its own letter. Select $x_h^r$ at output $h$. The $r$ letters force all positions outside its own set to use $h$, and within that set only $h$ supplies the empty word. This proves the lower formula up to width $b$, including the trivial case $r=0$.

Henceforth assume width $q$. Call a scalar slot ($\alpha_i\ne0$) full if it maps onto $A/J^2$ of dimension $q$ with rank $q$, and deficient otherwise. Let $p$ count deficient scalar slots. Among slots with $\alpha_i=0$, call a slot soft if its rank into $J/J^2$ is $b$ and a wall otherwise. Let $z$ count walls. At a deficient scalar slot mark one coordinate outside the space pulled back from $A/J^2$. At each wall mark two such distinct coordinates. They exist by the rank bounds. In particular a marked label never owns that slot.

Each slot costs at least $q-1$ in total, each deficient scalar slot at least $q$, each wall at least $q+2$. Therefore
$$
 p+3z\le qr-k(q-1)=\delta . \tag{2}
$$

## 2. An interval cancellation

Delete the walls to get $z+1$ intervals, possibly empty. Within each interval list the scalar slots in order, temporarily ignoring soft slots. Say $h$ is protected if in at least one such nonempty list every slot is owned by $h$. Write $c$ for the number of protected labels.

Fix an unprotected $h$. In every list mark the positions owned by $h$ as $H$ and all others as $N$. Each maximal run of $H$ containing at least one full slot has a neighbouring $N$. Assign each such run to one immediately neighbouring $N$. Combine a centre $N$ with its assigned runs on either side to make a block, reinstating every intervening soft slot. Only centres receiving a run are used. The blocks are disjoint.

**Claim.** For the cost of $h$, a block with $n$ full $H$ positions and $m$ soft slots counts at least $m+n+1$. This bound uses no extra charge for marks in the block.

Take a product of the chosen arguments with $h$-coordinates one, imposing the degree costs of Section 1. The block product belongs to $J^{m+1}$. For each $d=m+1,\dots,m+n$ the whole space $J^d/J^{d+1}$ is spanned by products in the same block that make the right side of (1) zero. Indeed use tangent representatives at the $m$ soft slots and at any $d-m$ full $H$ positions. In every other position use an element of scalar part one. The required tangent directions lift because the involved ranks are $b$ on soft slots and $b+1$ including scalars on full slots. The resulting classes span by the definition of the ideal power, since the scalar parts between tangent factors preserve their ordered product modulo $J^{d+1}$. A radical choice at even one full $H$ slot forces its argument's $h$-coordinate to vanish.

Subtract linear combinations of these products successively in increasing degree, leaving a block element in $J^{m+n+1}$. In the entire product all subtracted terms are annihilated by $\ell_h$ regardless of other block choices. This follows directly by expanding into products in (1). Consequently all block replacements can be made simultaneously without changing the final value one. This proves the claim.

Let $d_h$ count deficient scalar slots owned by $h$. Let $w_h$ count wall marks on $h$, and $u_h$ the marks on $h$ at deficient scalar slots outside the blocks. Within a block the claim gives one unit of cost per position except for the deficient $H$ positions. Outside blocks every remaining $H$ is deficient. Hence for each unprotected label
$$
 r\ge k-d_h+w_h+u_h,\qquad
 d_h\ge a+w_h+u_h . \tag{3}
$$
It is essential here that a soft slot can be used to realize any tangent direction. Merely separating intervals at all zero scalar columns would give a weaker estimate.

## 3. Counting the marks

First suppose $c=0$. We show that the assignments can be chosen so the total number of lost scalar marks is at most $p/2+z+1$. A lost mark on $h$ can only occur at a centre $N$ marked with $h$. For each run needing assignment, if an unmarked-for-$h$ neighbour exists, choose it. The remaining two-neighbour runs have both neighbours marked with $h$. Regard those pairs as edges on the marked positions for $h$ in that list. They form a subgraph of a path in their natural order. The one-neighbour runs still needing assignment force their sole marked neighbour to be chosen. Such a run must be at a list end.

Colour the path alternately with two colours, choose one colour class and add all forced positions. This covers every remaining demand. Of the two choices, one uses at most half the number of marked vertices plus half the number of forced positions, by averaging. Assign runs to those centres. Summed over all $h$ and lists the marked vertices number $p$, and there are at most $2(z+1)$ forced positions, since each list end is owned by at most one label. This proves the loss bound.

Now $\sum_h u_h\ge p/2-z-1$ and $\sum_h w_h=2z$. Summing (3) gives
$$
 p\ge aq+2z+p/2-z-1,\qquad \delta\ge p+3z\ge 2aq-2.
$$

If $c=q$, there are at least $q$ lists and (2) gives $\delta\ge3(q-1)$. If $0<c<q$, every unprotected label has an owned slot by (3). Some list is therefore needed in addition to the $c$ protecting lists, so $z\ge c$. At each wall at least $\max(2-c,0)$ marks are on unprotected labels. By (2) and (3),
$$
 \delta\ge 3z+a(q-c)+z\max(2-c,0).
$$
For $c=1$ this gives $ab+4$. For $c\ge2$ it gives at least $3c+a(q-c)$. This is at least $3b$ if $a\ge3$, and at least $6+a(q-2)\ge ab+4$ if $a\le2$. All cases give $\delta\ge D$.

## 4. A common layout for two constructions

Work now in the free truncation. At each position give each label one word. Write $1$ for the empty word. It suffices to show that each label's constant tuple produces a word of length at most $r$ which has only that parse, where a parse means one supplied word per position in order. Its coefficient functional then gives (1).

Use $q$ blocks $F_1,\ldots,F_q$ in order. Each position of $F_j$ supplies $1$ at $j$, $x_h$ at $h<j$ and $x_{h-1}$ at $h>j$. In the gap between $F_j$ and $F_{j+1}$ choose $y_j$ any letter other than $x_j$. Each position in the gap supplies $x_h$ at $h<j$ and $x_{h-1}$ at $h>j+1$. It remains to specify the two central labels $j,j+1$ in each gap.

### Walls for $\delta\ge3b$

Use a single position in gap $j$, supplying $y_j x_j$ at $j$ and $x_j y_j$ at $j+1$. Take $|F_h|=a$ plus the number of incident gaps, and add $\delta-3b$ further positions to $F_1$. The total is $k$. Each diagonal has length $r$ except possibly the first, which is shorter by $\delta-3b$. For a shorter target its own coefficient functional still works whenever the parse is unique.

For label $h>1$, let $P$ count positions before gap $h-1$. The target begins with $P+1$ copies of $x_{h-1}$, followed by a different letter. Every position can supply at most one copy of this letter $x_{h-1}$. In the gap the only word starting with it is $x_{h-1}y_{h-1}$. Thus the preceding positions must all supply the required singleton and the gap must use $h$. From the right, for $h<q$, the same argument forces gap $h$ and every later position by the terminal run of $x_h$. This leaves exactly $F_h$ to supply the empty word, forcing label $h$ everywhere.

### Paired positions for $a=1$, $\delta\ge2b$

Put $m=1+\delta-2b$. Take $|F_1|=m$ and all other blocks of length one. Use two positions in each gap, with entries
$$
 \begin{array}{c|cc}
 & j & j+1\\\hline
 \text{first}&y_jx_j&1\\
 \text{second}&1&x_jy_j
 \end{array}
$$
except that $y_1x_1$ in the first gap is replaced by a word $W$ of length $m+1$ starting with $y_1$ and ending with $x_1$. Take $W$ alternating between these two letters if the length is even, and otherwise prepend $y_1$ to such an alternating word. Its initial run has length at most two. There are $k$ positions. Each target has length $k-1$: each incident gap normally supplies two letters in two positions, and for the first target the length increase $m-1$ compensates the extra empty positions in $F_1$.

For $h>1$ the target begins with $P+1$ letters $x_{h-1}$, with $P$ counting positions strictly before gap $h-1$. For $h\ge3$ the exceptional $W$ cannot occur in those positions. The $m$ prior positions before $W$ could emit at most $m$ letters, and $P+1\ge m+4$. If $W$ has length two it is mixed, and otherwise its first three letters are already mixed. Thus any such occurrence would violate this initial run. The preceding positions now supply at most one run letter each. In gap $h-1$ only the second position can start a word with $x_{h-1}$, necessarily $x_{h-1}y_{h-1}$. For $h=2$ this uses the fact that $W$ starts with $y_1$. Therefore if this gap emits anything it emits that forced double, all earlier positions emit the required singleton, and the first position in the gap is empty.

Likewise for $h<q$, if gap $h$ emits anything then it must emit the full target word of that gap at its first position, its second position is empty, and all later positions emit their specified singletons. Indeed only its first position can end in the terminal run letter $x_h$, and its word ends in a run of exactly one such letter. This also holds for $W$.

If an incident gap emits nothing, the positions outside it on that side can contribute at most their number of letters, since they must cover a homogeneous initial or terminal run and the exceptional occurrence before a left gap has been ruled out. More explicitly, in traversing from that end a mixed double cannot even start before the last run letter since it supplies at most one consecutive copy. Any emitting gap on the opposite side is already forced. Thus an empty gap loses two required letters, or $m+1$ for the first target. The block $F_h$ can supply at most one letter, or $m$ for the first target. This is impossible. Both sides that exist are therefore forced, leaving $F_h$ empty. This proves uniqueness.

## 5. One wall and many missing letters for $b\ge5$, $a\le2$, $\delta\ge ab+4$

Here use labels $0,1,\ldots,b$ and write $x=x_b$. Put $L=ab+1$, $M=k-1-L$. The layout is a prefix of $M$ positions, one wall, then a string of $L$ positions in successive blocks $D_1,\ldots,D_b$, of lengths $a$ except $|D_b|=a+1$. We have $M\ge L+a+1$.

* The prefix supplies $1$ at label zero and $x_h$ at each positive label $h$.
* The wall supplies $x_2 x$ at zero, $x x_2$ at $b$, and $x_h$ at each remaining $h$.
* In block $D_j$ put $s_j=x_j$ for $j<b$ and $s_b=x_1$. At every position supply $xx$ at zero, $1$ at $j$, and the $b-1$ letters other than $s_j$ bijectively at the remaining labels. Assign $s_h$ at $h$ whenever $|h-j|=1$. In particular the missing letter of a block is supplied to its owner immediately before and after the block, when these positions are in the string.

To finish the assignment, at every string position choose a label for $x$ distinct from the one used for $x$ at the preceding string position, if any. This is possible: the $s_j$ are distinct within distance two, none equals $x$, and after excluding $j$ and its neighbours at least $b-3\ge2$ positive labels remain. Fill out the other letters in arbitrary bijective order. The first string position cannot use $x$ at label two.

The zero target is $x_2 x^{2L+1}$, of length $2L+2\le r$. The wall is mandatory and cannot emit only copies of $x$. Hence the prefix must be empty. The wall is forced to supply $x_2 x$ and every string slot must supply $xx$.

Each positive target has length $r$. Its string portion contains no consecutive $x$'s: the slots of $D_h$ are deleted, but on both sides of this deletion the adjacent letters, if present, are $s_h\ne x$. For target $b$, the target starts with $M+1$ copies of $x$ and then $x_2$, forcing prefix and wall precisely. For $h<b$ the target begins with $M+1$ copies of $x_h$. No double at the wall is possible. The only candidate is $x_2x$ when $h=2$ and the prefix emits all $M$ letters, but the first string letter for this target is not $x$. The whole target for $h<b$ has no consecutive $x$'s. Thus no alternate parse of any positive target can use a double in the string.

For $h<b$ let $P$ count all positions before $D_h$ and $Q$ all after it. The target has length $P+Q$. Each of the surrounding positions can supply at most one letter. If $D_h$ emits anything, its contiguous contribution must contain letter number $P$ or $P+1$ of the target. Both equal $s_h$: at the left boundary for $h=1$ use the wall letter $x_1$. This contradicts the missing letter. For $h=b$ the prefix and wall have already been fixed, so apply the same argument to the string alone. The last letter of its target is $s_b$ and the final block cannot emit it. Thus in all cases the omitted block must be empty, every other position is forced, and the parse is unique.

## 6. Coverage

For $a\ge3$ the minimum $D$ is $3b$. For $a=2$ it is $\min(3b,2b+4)$, where the second term is smaller only if $b\ge5$. For $a=1$ it is $\min(2b,b+4)$, where again the second term is smaller only if $b\ge5$. These are precisely the ranges covered above. This concludes the proof. $\square$

## References and scope

1. An Ju, [Symmetry, ordered words and arithmetic at scalar saturation of multiplication tensors](https://hexagonmath.org/2612.13386v1), Theorems 1.1 and 1.2, and Sections 2 and 4.
2. D. Ganz, [The complexity of tensor subrank and border subrank](https://hexagonmath.org/2612.02495v1), Section 10.1 on simultaneous column independence.
3. C.-Y. Chang, F. Gesmundo and J. Zuiddam, [Border subrank of higher order tensors and algebras](https://arxiv.org/abs/2604.19872), for the higher multiplication setting.

The interval argument grew out of comparing the ordered-slot cancellation in [graph colouring](../VisibilityAndSubrank/Graph.md) with the scalar allocation in [1]. It uses only linear algebra and ideal powers. No result about quantum measurements is a hypothesis. The formula concerns a single free truncation, without a claim of ordinary additivity across products.
