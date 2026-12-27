# A single dodecagon test for improving the thrackle density bound

A thrackle here is a drawing of a finite simple graph in the plane in which each pair of distinct edges meets exactly once, at their common vertex or at a proper crossing. We use the same conventions as [Filković, *Conway's thrackle conjecture: an upper bound of 6n/5*](https://arxiv.org/pdf/2612.39642), abbreviated F. We use F's computer-assisted Theorem 1.1 as a preprint result. Its computations have not been repeated here.

Write $C_p\vee C_q$ for two cycles sharing one vertex. The following implication connects questions 1 and 2 of F, §5.

**Theorem.** If $C_{12}\vee C_{12}$ cannot be thrackled, then every thrackle on $n\ge7$ vertices has
$$
 m\le\left\lfloor\frac{55}{46}(n-1)\right\rfloor
$$
edges. In the bipartite case $n-1$ may be replaced by $n-2$ for $n\ge13$.

More precisely, without assuming any further exclusions, the same bounds hold for thrackles containing no subgraph from the following list $\mathcal B$.

* Three internally disjoint paths with common ends, of lengths $r,12-r,12-r$ for $1\le r\le6$.
* Disjoint cycles of even lengths $p,q\in\{6,8,10,12\}$ joined by a path of length $12-(p+q)/2>0$, internally disjoint from the cycles.

Each listed graph has at most 23 edges. Thus if $k$ is the maximum number of pairwise edge-disjoint listed subgraphs in any thrackle, then for $n\ge7$
$$
 m\le\frac{55}{46}(n-1)+23k.
$$
Indeed delete the edges of a maximal packing, keeping all vertices. In particular a sequence with $n\to\infty$ and $m/n\to6/5$ would require $\liminf k/n\ge1/5290$, since $6/5-55/46=1/230$. The packing conclusion uses no unproved dodecagon exclusion.

## Balancing the doubling operation

Every listed graph, if thrackleable, gives a thrackle of $C_{12}\vee C_{12}$. In the three-path case double the path of length $r$ by F, Lemma 4.2. In the second case mark the vertex of the joining path at distances $6-p/2$ and $6-q/2$ from its ends. Double each arm of positive length outwards from the mark, opening the terminal cycle at its vertex. The resulting two lobes touch at the mark and each has length twelve.

For clarity, if the mark is an endpoint this is F, Lemma 4.3. For an interior mark apply the construction of F, §4.1 first to one arm with the mark as initial vertex of degree two. The only modification needed at the initial disk is to omit the absent third ray. The copy starts immediately clockwise of the first edge, sharing the mark with that edge and the other arm. The rest of the operation uses the same alternating offsets and split terminal disk. The other arm crosses each copied edge of which it was independent once at the corresponding old crossing, and meets the copied first edge only at the mark. This makes a cycle of length twelve joined by the remaining arm to the other cycle. Now F, Lemma 4.3 applies directly. This balance is important because doubling the entire joining path from one end could give two unequal lengths outside the known range.

## Distances and faces

Suppose there is no listed subgraph. First consider a connected thrackle of minimum degree at least two with $m>n$. Use the all-twisted ribbon embedding of F, §4.2. By F, Lemma 4.4, there are $f=m-n+\chi$ faces with $\chi=2$ in the bipartite case and $1$ otherwise, and all their lengths are even and at least six, summing to $2m$. Faces through length sixteen bound distinct simple cycles by F, Lemma 4.5. An excursion outside a facial cycle of length $p\le12$, from the cycle back to it along another boundary with no intervening visit, has length at least $18-p$ by the same lemma.

Two distinct 12-faces cannot share an edge. If they did, the second has at most eleven edges outside the first, so it has just one excursion, of length at least six. Its remaining edges form a single shared path of length $1\le r\le6$, giving the first listed graph. This does not assert that two 12-faces cannot touch at a vertex.

Call faces of lengths $6,8,10$ short. By F, Proposition 4.6, distinct faces of lengths summing to at most 22 are vertex-disjoint. For two such faces of lengths $p,q\le12$ put $w(p)=6-p/2$. The same proposition gives distance at least $w(p)+w(q)$ for short faces, and the proof works also when one has length twelve. Indeed a shortest path of smaller length $\ell$ would by doubling yield even lobes of total length $p+q+2\ell<24$, excluded by F, Theorem 1.1(b). Equality in distance is excluded by our second listed family. Therefore
$$
 \operatorname{dist}(X,Y)\ge w(p)+w(q)+1.
$$

By F, Proposition 4.6 and the 12-face observation, every face of length at most twelve is surrounded by faces of length at least fourteen. A face of length $d$ can meet an opposite short face of length $p$ across a side only if $d+p\ge24$. The number of sides opposite **one** short face is at most $p$, with the following sharper bounds from that proposition.
$$
\begin{array}{c|rrrr}
 (d,p)&(14,10)&(16,8)&(16,10)&(18,6)\\ \hline
 \text{maximum}&5&4&6&3
\end{array}
$$

## Sharing the gap budget

For a face of length $d\ge14$ label each side opposite a short face by the identity of that face. Write $h,o,t$ for the numbers of such sides for lengths $6,8,10$ respectively and $a,b,c$ for the numbers of distinct corresponding labels. With at least two distinct labels,
$$
 h+o+t+7a+5b+3c\le d. \tag{1}
$$
Indeed traverse the cyclic list of labelled sides. Each transition between different labels requires at least $w(p)+w(q)+1$ intervening unlabelled sides by the distance bound. Charge the two labels $w(p)+1/2$ and $w(q)+1/2$ respectively. Each label enters and exits at least once, and these intervening intervals are disjoint.

Write $z$ for the number of sides opposite 12-faces. One case needs joint control of short and 12-face labels. If $d=14$ and $t=8$, then $z=0$. There must be at least two distinct decagons by the individual bound of five. Equality in (1) forces exactly two, with two transitions, each having three intervening sides. A side opposite a 12-face in such a gap would put a 12-face at distance at most one from one of the decagons. Their required distance is at least two.

## Discharging

Give each face initial charge $108d-1320$. Send across each side of a face of length at least fourteen the following amount according to the opposite face length.
$$
\begin{array}{c|rrrrr}
 p&6&8&10&12&\ge14\\ \hline
 \text{amount}&112&57&24&2&0
\end{array}
$$
Each receiving face ends at zero. We verify that the expenditure $112h+57o+24t+2z$ never exceeds the initial charge.

For $d\ge24$ and at least two short labels, the first three terms together cost at most $(672/13)d$ by (1). Indeed a hexagon uses at most six sides and has seven extra gap units, giving ratio at most $672/13$. The other ratios are at most $456/13$ and $240/13$. Adding $2d$ still gives at most $108d-1320$ for $d\ge25$. At $d=24$ the same bound without the $2d$ term leaves $1272-24\cdot672/13>31$ units. If $z\le15$ this suffices. If $z\ge16$, at most eight short sides occur, so the expenditure is at most $8\cdot112+48$. With at most one short label, $672+2d$ suffices throughout this range.

For completeness the remaining small integer maximizations are displayed below. The fourth column gives a maximizing triple for the relaxed upper estimate, with $z$ replaced by $d-h-o-t$ except in the case $d=14,t=8$.

| $d$ | expenditure bound | available | $(h,o,t)$ |
|---|---|---|---|
| 14 | 192 | 192 | $(0,0,8)$ |
| 16 | 362 | 408 | $(0,6,0)$ |
| 18 | 531 | 624 | $(3,3,0)$ |
| 20 | 810 | 840 | $(6,2,0)$ |
| 22 | 924 | 1056 | $(6,4,0)$ |

Here is full integer pseudocode to reproduce the table. Use the least possible number of labels, since increasing those counts only strengthens (1) or activates it.

~~~text
for d in [14,16,18,20,22]:
    best = 0
    for h,o,t nonnegative integers with h+o+t <= d:
        if h>0 and d<18: continue
        if o>0 and d<16: continue
        a = ceil(h / (3 if d==18 else 6))
        b = ceil(o / (4 if d==16 else 8))
        cap = 5 if d==14 else (6 if d==16 else 10)
        c = ceil(t / cap)
        if a+b+c>=2 and h+o+t+7*a+5*b+3*c>d: continue
        z = 0 if d==14 and t==8 else d-h-o-t
        best = max(best,112*h+57*o+24*t+2*z)
    report d,best
~~~

Thus $216m\ge1320f$, or $2m\ge(110/9)f$. Substituting the Euler identity gives $46m\le55(n-\chi)$.

Finally prune leaves and isolated vertices in every component with more edges than vertices. Restoring each leaf adds $55-46=9$ to $55n-46m$. If there is any component with excess edges, its bound suffices since other components make nonnegative contributions. If none exists, $m\le n$ suffices at the stated thresholds. This proves the theorem.

The argument does not rule out $C_{12}\vee C_{12}$. Nor would that exclusion alone, with this discharging scheme, imply the full conjecture $m\le n$.
