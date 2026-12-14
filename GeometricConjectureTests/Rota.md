# A linear relaxation of the paving hypothesis for online Rota placements

**Scope.** Rota's basis conjecture asks for a permutation of each of $n$ given bases of a rank-$n$ matroid into $n$ transversal bases. This note proves a partial result in the online variant with rank queries. The conjecture for a full square is left open.

We use the problem and benchmark in [E. Ercan, *Rota's basis conjecture in dimension and characteristic p*, Section 4, Theorem D and Corollary 22](https://arxiv.org/pdf/2612.11136#page=22). The preprint obtains the sharp $m+1$ whole rows in rank $2m$ under a paving assumption on the first $\lceil m/2\rceil$ rows. We allow the girth to fall short of the rank by a **linear** amount, with a tradeoff in the length of the restricted prefix. Our proof below is self-contained apart from classical matching and matroid partition theorems. The continuation argument follows that corollary. The additional step constructs a star of high-rank unions by a capacitated assignment calculation.

## Statement

Rows of $n=2m$ labelled occurrences arrive one basis at a time. The player knows the rank function only on disclosed occurrences and must assign each row bijectively to the columns before the next row appears. Distinct occurrences of the same element count as parallel. The later matroid may be any rank-preserving extension of the disclosed restriction. Success means independence in every column.

Put $s=\lceil m/2\rceil$, where $m\ge2$. Take any integer $c\ge0$ and set

$$
 T=s+\left\lfloor 4\sqrt{(m-1)c}+c\right\rfloor .
$$

**Theorem.** Suppose $2T\le 2m-c-1$. If the restriction to the first $T$ rows has girth at least $2m-c$, a player using rank queries can always place $m+1$ whole rows. There are no assumptions on the later bases or extensions. For instance $c=\lfloor m/100\rfloor$ works for all $m\ge2$. For $m<100$ this is immediate with $c=0$, and for $m\ge100$ use $2T\le 1+1.82m\le 2m-c-1$. The guarantee is optimal against arbitrary extensions, even for the more restrictive uniform prefix.

The proof separates the problem into the preparation of high joint ranks and the extension of a placement with those ranks. In particular the first stage may replace the girth assumption by the following local promises for a predetermined partition into pairs and a fixed centre. Each pair remains independent through the preparation for the assignments made, and the union of each other pair with the centre at time $s$ has rank at least $2m-1-c$.

## 1. Building the star

Partition the columns once into $m$ pairs. Write $P_i$ for all entries so far in pair $i$. Make $P_m$ the centre. Place the first $s$ rows arbitrarily. All pairs remain independent through row $T$ since a pair has at most $2T$ entries. Each union $P_i\cup P_m$ for $i<m$ has initial rank at least $2m-1-c$, since $4s\ge 2m$. We raise all these union ranks to at least $2m-1$.

Here is the numerical rule behind the construction. In a bipartite incidence graph let $u$ demands each have at least $d\ge1$ acceptable resources. Either a matching serves all demands, or one can serve at least $\sqrt{ud}$ by choosing a matching **or** a single resource serving all its neighbours. Indeed let $r<u$ be the maximum matching size. By König's theorem a vertex cover consists of $a$ demands and $b$ resources with $a+b=r$. Thus $b\ge d$ and some resource has at least

$$
 d(u-a)/b\ \ge\ du/r
$$

neighbours, since $u\ge r$. Take the better of the two assignments. In particular when $u<d$ a matching serves all demands.

Apply this rule in phases $d=c,c-1,\ldots,1$. At the start of phase $d$ all deficiencies

$$
 \max(0,2m-1-r(P_i\cup P_m))
$$

are at most $d$. Use one demand for each leaf still at deficiency $d$. The resources are the elements of the newly arrived basis. An edge means the element is outside the closure of $P_i\cup P_m$. The latter has rank $2m-1-d$, so each demand has at least $d+1$ neighbours. For a matching put the selected elements into their distinct leaf pairs. For one resource put it into the centre, simultaneously improving all its incident leaf unions. Fill the other slots arbitrarily. These are legitimate moves even if the incoming basis is adversarial. Gains already made cannot be lost.

For $u\ge d$, a decrease of $u$ by at least $\sqrt{ud}$ reduces $\sqrt u$ by at least $\sqrt d/2$. Below $d$ one last move suffices. Thus phase $d$ takes at most $2\sqrt{(m-1)/d}+1$ moves. Summing and using $\sum_{d=1}^c d^{-1/2}\le2\sqrt c$ gives the claimed budget. Any spare rows through $T$ may be filled arbitrarily under the girth assumption.

This is the same cut calculation that governs independent assignment constraints, with the additional possibility of putting one rank witness where it benefits many different tests. Defining edges from the actual closures avoids assuming independence of the coefficient maps in a geometric dimension criterion.

## 2. Completing the online guarantee

At time $t$, starting with $t=T$, maintain independent columns and

$$
 r(P_i)\ge\min(2t,t+i),\qquad
 r(P_i\cup P_m)\ge 2m-1\quad(i<m).
$$

The conditions hold initially. For $t<m$, use the following matroids on the incoming basis, one per pair, each with capacity two. The descriptions use closures in the disclosed matroid. For the two columns of a pair write $H$ for the closure of the union and $L$ for the intersection of their closures. By submodularity $r(L)\le 2t-r(H)$.

* For $i>t$ use the rank-two truncation of contraction by $P_i$, gaining two in rank.
* For $i\le t$ with $r(P_i)=t+i$ use the rank-two truncation of the partition matroid with loops in $L$, one class on $H\setminus L$ and singleton classes off $H$. A full selection gains at least one in rank. The element outside $H$ can extend either column, so give the other element a column it extends first.
* For $i\le t$ above its bound use the transversal matroid of the two columns, each accepting any element outside its closure. The old union rank already meets the next bound.

To apply Edmonds's matroid union theorem consider $x$ elements $X$ of the new basis. For $1\le x\le t$, the $x$ pairs indexed by $i=t-d$ with $0\le d<x$ each contribute at least one, since $r(L)\le d$. For $x>t$, each of the $t$ pairs with $i\le t$ contributes at least one and contributes two whenever $x>t+i$. Indeed at least two elements are outside $L$, both columns have neighbours and in the partition case there is an element outside $H$.

For $t<x\le2t$, these counts give $x-1$. For equality one must have $X\subseteq\operatorname{cl}(P_m)$ since the centre contributes zero. Pair $i=x-t$ must contribute only one. Thus it is at its bound with $X\subseteq H$ (the transversal case contributes two), so $X$ spans $H$ of rank $x$. But this would put $P_i$ inside the closure of $P_m$, impossible by the star condition since $2t\le2m-2$. For $x=2t+1$ all $t$ indexed pairs contribute two and the centre contributes at least one. For $x\ge2t+2$ all contractions have rank at least two on $X$ before truncation. All union inequalities hold, and full allocation places the next row with the maintained bounds.

At $t=m$ the $x$ pairs of largest indices each supply at least one distinct available column to any $x$ incoming elements for $1\le x\le m$, since their intersection ranks are at most $0,\ldots,x-1$. For $x>m$ every column is available. Hall's theorem places row $m+1$.

## 3. Sharpness

Here is the uniform-prefix obstruction from Ercan's Theorem 20 in this case. Disclose a uniform rank-$2m$ restriction through $m+1$ rows. Once the placement is known, realize its columns inside $(m+1)$-dimensional spaces containing a common two-space, taking their quotients to be pairwise complementary $(m-1)$-spaces in dimension $2m-2$ over an infinite field. Graphs of distinct scalar multiples of the identity suffice. Every selection of at most $2m$ entries can be made independent by Rado's theorem, since any two of these spaces span and any one contributes at most $m+1$ entries. A finite intersection of these nonempty open conditions in the product of the vector spaces is nonempty over the infinite field. Thus the representation is consistent with the disclosed uniform ranks. A next basis containing a basis of the common two-space now has two elements blocked in every column. This proves optimality for the stated information model only.

## 4. Interpretation and checks

In a vector matroid the tests used in preparation are linear-subspace incidence tests. Each demand forbids the subspace spanned by the leaf and centre. A vector placed at a leaf changes one tested span, while the same vector placed at the centre changes every tested span that excludes it. The assignment rule uses this shared variable explicitly. It needs no coordinates or restriction on the field. It therefore applies verbatim to nonrepresentable matroids via flats. The step also tolerates rank-preserving extensions after any move because each assertion about ranks of already selected sets is permanent.

The estimate gives a saving in the required length of a high-girth initial segment when the shortfall $c$ grows sublinearly. In this regime the extra preparation beyond $s$ is $O(\sqrt{mc})=o(m)$. For linear shortfalls the prefix cost is linear. For example $m=1000$ and $c=10$ give $T=909$ in rank $2000$, with the last $92$ guaranteed placements unrestricted. The result neither decides the optimal length of the prefix nor addresses the full offline square in this regime.

Run `RotaChecks.py` with Python 3.10 or later and assertions enabled. It checks 54,240 small incidence systems by independent matching enumeration, the budget for $2\le m\le100000$ with $c=\lfloor m/100\rfloor$, and the union-bound arithmetic through $m=69$. It does not enumerate matroids or certify the proof.
