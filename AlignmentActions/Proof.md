# Induced subgraphs, prescribed symmetries and simultaneous alignment in symplectic parameters

Let $G\le S_n$ act on $[n]$, $n\ge2$. We give a single construction for **all** simple graphs $X$ on $[n]$. Each resulting strongly regular graph contains its original $X$ as an induced subgraph. Every isomorphism restricts to an element of $G$ and every allowed isomorphism of the originals extends uniquely. This persists for optimal comparisons, including simultaneous comparisons of several graphs. It even holds when the two sides of the incidence matrix are permuted independently.

For related work on preserving symmetries of subsystems see [Doyen and Kantor](https://alco.centre-mersenne.org/articles/10.5802/alco.240/). Constructions with prescribed automorphism groups in projective design parameters include [Kantor's work on designs](https://darkwing.uoregon.edu/~kantor/PAPERS/AutoIsos.pdf). For switching of symplectic graphs see [Abiad and Haemers](https://arxiv.org/abs/1412.2945) and [Kubota](https://arxiv.org/abs/1606.03442). Here three disjoint families of switches impose a quantitative restriction on *all* permutations of the two sides.

## 1. Statements

Choose an upper bound $m\ge2$ on the number of graphs compared at once. Put
$$
k=\begin{cases}1&G=S_n,\\ \lceil\log_2 n\rceil&G\ne S_n,\end{cases}
\qquad
D=nk+r,\qquad r\ge100\log_2(mn+2)
$$
with $r$ integral, and write $q=2^D$, $N=q^2$.

**Theorem 1.** On a common set $\Omega$ of size $N-1$ there are graphs $F(X)$ with parameters
$$
(v,d,\lambda,\mu)=(N-1,N/2,N/4,N/4).
$$
There are an injection $i:[n]\to\Omega$ and a faithful action $g\mapsto\widehat g$ of $G$ satisfying $\widehat g\,i(a)=i(ga)$. The induced graph on these points is $X$. For every $X,Y$,
$$
\operatorname{Iso}(F(X),F(Y))
=\{\widehat g:g\in G,\ gX=Y\}.
$$
Moreover consider the symmetric designs whose incidence matrices are the adjacency matrices of these graphs. Every incidence isomorphism preserving the two parts acts by **the same** $\widehat g$ on both, with $gX=Y$.

In particular any permutation subgroup of $\operatorname{Aut}(X)$ occurs as the precise restriction of the full automorphism group of an extension. With all permutations allowed one can take order $4^n(mn)^{O(1)}$.

**Theorem 2.** Compare any list $X_1,\ldots,X_s$ of length $2\le s\le m$. In the original list use one labeling $g_j\in G$ from common labels to each graph. Charge a pair the number of entries at which its two labeled adjacency matrices differ, counting both orders. In the extended list allow arbitrary bijections of $\Omega$ and even allow **separate** row and column labelings per graph.

1. The labelings $(\widehat g_j,\widehat g_j)$ have costs exactly $q^2$ times the original costs.
2. Every extended labeling can be replaced by such labelings without increasing any pair cost. Unless some cost strictly decreases, the original extended labelings already had this form up to a common renaming of row labels and a common renaming of column labels.
3. For ordinary graph comparisons, where both labelings coincide, a single common renaming suffices.

Thus the entire set of attainable upper bounds on pair costs scales by $q^2$. On the Pareto frontier the actual labelings correspond bijectively modulo common renamings, allowing only common elements of $G$ on the original side. In particular every nearest bijection is the unique lift of its restriction. For ordinary graph edits one may divide both counts by two to count unordered pairs.

## 2. A switching construction

Use $W=\mathbb F_2^{2D}$, $\Omega=W\setminus\{0\}$. Write a vector as
$$
x=(a,b,c,a',b',c')
$$
in three dual coordinate pairs. The $a$ coordinates carry $k$ layers of $n$ bits and at least three extra bits. The $b,c$ coordinates carry at least three bits each. All extra bits and all $b,c$ bits are called markers, totaling $r$ in one half. The primed coordinates have matching dimensions. Put
$$
B(x,y)=a_x\cdot a'_y+b_x\cdot b'_y+c_x\cdot c'_y+
a'_x\cdot a_y+b'_x\cdot b_y+c'_x\cdot c_y .
$$
The action $\widehat g$ permutes the $n$ positions by $g$ in every layer on both halves, fixing all markers. It preserves $B$.

Use the projections
$$
P_1=(a',b',c'),\qquad P_2=(a',b,c),\qquad P_3=(a,b',c).
$$
Each kernel is its own orthogonal complement for $B$. In each image one has $r$ marker bits and a variable word in $U=(\mathbb F_2^n)^k$. Write a projected label as $(t,u)$ with marker $t$ and variable word $u$.

On three fixed marker bits of each of $a',b',c$ call a triple low if its weight is at most one, and high otherwise. Use the following allowed marker sets.
$$
\begin{array}{c|cc}
P_1 & a'\text{ low}& b'\text{ low}\\
P_2 & a'\text{ high}& c\text{ low}\\
P_3 & b'\text{ high}& c\text{ high}
\end{array}
$$
In a given projection every constraint involves only bits that projection sees. Each allowed set has $2^{r-2}$ markers and spans the full marker space since the low triples and the high triples each affinely span their three bits. Their inverse images in $W$ are pairwise disjoint.

In each projection choose a binary matrix $M_j$ supported on pairs of labels with allowed, nonzero markers. Define over the binary field
$$
A(x,y)=B(x,y)+\sum_{j=1}^3 M_j(P_j x,P_j y).
\tag{1}
$$
For now the three matrices need not be symmetric. The sign matrix $((-1)^{A(x,y)})_{x,y\in W}$ is Hadamard. For a single projection, two rows with equal projection label acquire identical sign changes. For distinct projection labels the sum of the original row products on each column fibre is zero, because $B(x+x',-)$ is then nonzero on the kernel. Sign changes constant on a fibre preserve these zero sums. For all three projections at once write the sign matrix as the original plus the three differences from individual changes. The differences have disjoint column supports, so the cross terms in the row Gram matrix vanish.

The zero row and column of the binary matrix remain zero. Hence on deleting them we obtain a symmetric design, meaning a square incidence matrix with $N/2$ ones per row and column and common intersection $N/4$ for any two distinct rows or columns. When the three masks are symmetric with zero diagonal the result is also the adjacency matrix of a simple strongly regular graph with the claimed parameters.

## 3. Prescribing the action by degrees of the switches

Write $e_{\ell i}$ for a unit word in layer $\ell$ at position $i$. In each projection take the following disjoint classes of label vertices. Each class gets a distinct nonzero allowed marker within that projection.

* Choose a basis of $r$ allowed markers. For each basis marker $t$ use a singleton class $\{(t,0)\}$.
* For each layer use a class with variable words $\{e_{\ell i}:i\in[n]\}$.
* For each $\ell>1$ use a class with words $\{e_{1i}+e_{\ell i}:i\in[n]\}$.
* If $G\ne S_n$, take one more class with words $Gz$, where the $n$ columns of the $k$ by $n$ binary array $z$ are distinct. Such a word exists by the choice of $k$, and its stabilizer in $S_n$ is trivial.

In $P_1$ reserve another nonzero allowed marker $t_*$ for an arbitrary simple graph $X$ on the labels $(t_*,e_{1i})$. The choice of all markers is independent of the edges of $X$.

Number all classes in the three projections consecutively by $h=1,\ldots,H$, where $H\le3(r+2k)$. Set $L=100mn^2+4H$. In each projection choose an ordered list of $HL$ additional distinct nonzero allowed markers disjoint from those already used. For each label $(t,u)$ in class $h$ put undirected edges to
$$
(t_1,u),\ldots,(t_{hL},u)
$$
using the first $hL$ markers of this list. The same list serves all classes in its projection. Use precisely these edges and the edges of $X$ in the three masks. There is ample room since $H\le10r$ and
$$
HL+H+n+3<2^{-20}2^r
$$
for the stated range. Indeed $mn^2\le 2^{r/50}$ and $r\ge 100\log_2 6$.

A class vertex has degree $hL$ in its mask. Each additional vertex has degree at most $H$ since at most one vertex in a given class has a specified variable word. The vertices carrying $X$ have degree less than $n$. Every low degree is below $L/2$. Consequently each class degree is separated from every other possible degree by at least $L/2$.

Each point of $W$ is active in at most one projection. If its projected mask degree there is $d$, its row and column in (1) differ from the original $B$ in exactly $dq$ entries. Inactive points have degree zero in this count. Every row and column differs on at most $\eta N$ entries for $\eta=2^{-20}$. In particular all these bounds are uniform in $X$.

For $i(j)$ take the unique vector with $P_1$ label $(t_*,e_{1j})$ and unprimed coordinates zero. The original form vanishes on these points and the only mask applied is $X$. This proves inducedness. Every $\widehat g$ preserves the fixed mask edges and acts on $X$ by the given permutation. Each directed disagreement of original adjacency matrices contributes a whole rectangle of $q^2$ entries, proving part 1 of Theorem 2.

## 4. Restricting linear comparisons

We count errors on ordered entries, extending permutations of $\Omega$ to fix zero. Write $A_X$ for (1). Suppose $T,S$ are invertible linear maps with
$$
B(Tx,Sy)=B(x,y)
$$
and comparing $A_X(x,y)$ with $A_Y(Tx,Sy)$ makes at most $mn^2 q^2$ errors. We claim that
$$
T=S=\widehat g\qquad(g\in G).
\tag{2}
$$

Only the mask entries need comparison. The row degree of a switch is preserved under a permutation of columns, so any row sent from class $h$ to a different degree costs at least $Lq/2$ disagreements. For each singleton class the corresponding fibre has $q$ points. If $T$ does not carry it to itself, at least $q/2$ points miss it, since two distinct affine spaces of equal dimension intersect in at most half their points. This contradicts $Lq^2/4>mn^2q^2$. Thus $T$ preserves each such fibre and hence each projection kernel by taking differences. The same holds for $S$ using columns.

Both maps now induce linear maps on each projection quotient. They fix the marker subspace pointwise by the basis classes. They preserve every other class as a set, since moving any one label out of its class would misplace an entire fibre. The layer classes give one permutation per layer and no marker change on the variable subspace. The two-layer classes force a single permutation across all layers. When present, the class $Gz$ forces this permutation to be in $G$ by triviality of the stabilizer of $z$.

For each projection the two induced permutations for $T,S$ must coincide. Otherwise choose a layer class and a position on which they differ. Every one of its $hL$ edges out to additional markers becomes a nonedge when the two endpoints are acted on by these different permutations. This loses $hLq^2$ ordered entries. Therefore both maps agree on all projections and so agree everywhere. The permutations on $a'$ and $a$ agree as well because $B(Tx,Ty)=B(x,y)$ pairs corresponding unit coordinates. This proves (2).

## 5. Correcting arbitrary bijections

Let $\pi,\sigma$ be row and column permutations whose cost is at most $mn^2q^2$. The relation
$$
B(\pi x,\sigma y)=B(x,y)
$$
fails on at most $3\eta N^2$ entries, since $mn^2\le\eta N$ and the two matrices have changed little. A row is good if it has at most $N/100$ failures. Fewer than $0.001N$ rows are bad.

For each $z$ take two good rows $x,x+z$ and put $Tz=\pi x+\pi(x+z)$. Then
$$
B(Tz,\sigma y)=B(z,y)
$$
for at least $0.98N$ choices of $y$. This determines $Tz$ uniquely since two distinct linear forms disagree on half the space. It gives $Tz=\pi z$ for good $z$ by the same comparison with the single row $z$. For additivity choose $x,x+z,x+z+w$ all good and add the corresponding differences. Injectivity follows from bijectivity of $\pi$. Similarly obtain an invertible linear $S$ agreeing with $\sigma$ outside fewer than $0.001N$ columns. Now $B(Tx,Sy)=B(x,y)$ identically, since a nonzero bilinear form is nonzero on at least a quarter of the pairs and the failure fraction is at most $3\eta+0.002$.

Here is a strict correction estimate valid whenever $\pi$ and $\sigma$ differ from any such $T,S$ on sets $E,F$ of size at most $0.01N$ each. For $x\in E$ the two proposed images give different rows of $B$, which disagree on $N/2$ columns. On columns outside $F$ the old comparison therefore has at least $N/2-|F|-2\eta N$ errors in that row. The linear one has at most $2\eta N$. Likewise each column in $F$ saves at least $N/2-|E|-4\eta N$ errors outside $E$. Together the savings exceed the possible loss of $|E||F|$ errors in the overlap unless both sets are empty. Thus the linear comparison just obtained still has cost at most $mn^2q^2$. By (2) it acts on both sides by one $\widehat g$.

This proves Theorem 1, since an isomorphism has cost zero. In particular no arbitrary change of row and column names conceals another isomorphism.

For Theorem 2 join indices temporarily when their current cost is at most $n^2q^2$. Within each connected component fix an index $o$. Relative to the two labelings of $o$, each index in that component has cost at most $mn^2q^2$ by the triangle inequality. Take its corrected permutation $\widehat g_j$ on both sides, with $\widehat g_o$ the identity.

Use these permutations as new labelings across the list. Within each component both old relative maps on a pair differ from $\widehat g_j\widehat g_i^{-1}$ on at most $0.002N$ points, by adding the two errors relative to $o$. Thus strict correction applies again. Across different components the new cost is at most $n^2q^2$, strictly better than before. If no cost decreases, all relative maps are unchanged. This means the old labelings differ only by a common renaming on each side, the same renaming if the row and column labelings originally coincided. Conversely a common renaming between two lists of lifted permutations must itself be lifted, by comparing one index. This completes the proof. $\square$
