# Routing a security proof after adaptive key exposure

A path chosen after seeing a transcript usually comes too late to choose the intermediate experiments in a security proof. Here the experiments are fixed in advance. Only the coefficients of their differences depend on the transcript. Centering the output bit lets an undirected edge serve both directions at the cost of one ordinary encryption challenge.

## A cut access structure

Let $G$ be a finite connected undirected multigraph without loops, with distinct terminals $s,t$. Give each edge an independent public and secret key pair for bit encryption. Write $B$ for the binary vertex-edge incidence matrix and $d_v$ for the unit vector at vertex $v$. To send a bit $b$, sample uniformly from

$$
Bx=b(d_s+d_t)
$$

and independently encrypt each bit $x_e$ under its edge key. One can add a uniform cycle-space element to zero or to a fixed terminal path. The public sender needs no secret keys.

A set of edges containing a terminal cut recovers the bit by decrypting and summing over the cut. This follows by adding the vertex equations on the side containing $s$. Correctness is subject to the sum of the individual decryption error bounds. If deleting a set leaves a terminal path, adding that path interchanges the two uniform laws and preserves all shares in the set. These cases exhaust the possibilities by taking the vertices reachable from $s$ after deletion.

**Adaptive theorem.** Give an observer the public keys and the ciphertext vector once. Allow adaptive requests for edge secret keys, including after seeing earlier replies, provided the deleted edges always leave a terminal path. Enforce this rule by a public check. Let $E_*$ be the edges on at least one simple terminal path. The absolute difference of acceptance probabilities for the two bits is at most

$$
\sum_{e\in E_*}\epsilon_e ,
$$

where $\epsilon_e$ bounds the ordinary single-key IND-CPA acceptance gap for the reduction below. Its work beyond the observer consists of generating the other keys, sampling one affine fiber, encrypting the other bits, answering queries and finding a path. There is no guess of the final set.

## Proof by a graph of affine fibers

We prove a more general statement. Fix any binary matrix $H$. Place a syndrome $h_v$ in its image at each vertex of an auxiliary graph with terminals $s,t$. The experiment at $v$ encrypts a uniform vector in the fiber $Hx=h_v$, with independent keys for the coordinates. Each oriented edge $a=(u,v)$ carries a coordinate $i(a)$ such that

$$
h_v=h_u+H_{i(a)}
$$

where $H_i$ is column $i$. Orientations are for bookkeeping. For each permitted final exposure set $S$, suppose we can efficiently select a unit flow $f(S)$ from $s$ to $t$ with

$$
f_a(S)=0\quad\text{if }i(a)\in S,
\qquad |f_a(S)|\le c_a.
$$

Take net outflow positive at the source. Capacities are fixed in advance. For exact finite random bits assume the ratios $f_a(S)/c_a$ for positive capacities are efficiently available dyadics of polynomial bit length. Simple paths with unit capacities suffice. Delete zero-capacity edges.

Let $Y$ be the output bit and $S$ the final set. At vertex $w$ write

$$
M_w(T)=\mathbb E_w[(Y-1/2)\mathbf 1_{S=T}].
$$

By flow conservation for each $T$ separately, the signed endpoint gap equals

$$
\sum_T (M_s(T)-M_t(T))
=\sum_{a=(u,v)}\sum_T f_a(T)(M_u(T)-M_v(T)).
$$

This identity uses unnormalized expectations. No agreement of transcript probabilities between experiments is needed.

For edge $a$, embed the challenge public key at $i=i(a)$. Generate all other keys independently. Draw $x$ from the fiber at $u$ and submit $x_i,1-x_i$ as the challenge messages. Encrypt the remaining coordinates honestly. Flipping bit $i$ bijects the two fibers, so the challenge alternatives give exactly the endpoint experiments until a request for key $i$. On such a request stop and return a fair bit. Otherwise return a bit of conditional mean

$$
\tfrac12+\frac{f_a(S)}{c_a}(Y-\tfrac12).
$$

This lies in $[0,1]$. On a stopped run every possible completion has coefficient zero, since exposures persist. Thus the acceptance gap of this reduction is exactly the inner signed sum divided by $c_a$. The triangle inequality gives the bound $\sum_a c_a\epsilon_{i(a)}$. The centering cancels globally and avoids a factor of two for signed flows.

Apply the statement with $H=B$, $h_v=d_s+d_v$, and each graph edge labeled by itself. Use a deterministic simple surviving path as unit flow. This proves the adaptive theorem.

## Exact cost within this method

Even changing the auxiliary graph, repeating labels and splitting flows cannot improve the displayed cost for this cut problem among certificates of the stated form with nonnegative fixed coordinate prices. Fix a simple terminal path $P$ and allow exposure of every edge outside $P$. Every auxiliary route using surviving labels must use each label of $P$. Indeed its column sum telescopes over the binary field to $d_s+d_t$, and the columns of a path are independent by successive removal of its end edges. The unique representation on $P$ uses every column.

Consequently removing all copies of any one label of $P$ disconnects the auxiliary terminals in the surviving graph. Summing flow conservation over the reachable side shows that copies of that label have total capacity at least one. Varying $P$ proves the lower bound for every label in $E_*$. The original graph attains all bounds simultaneously. This optimality concerns the certificate cost alone.

For a chain of $k$ doubled edges, a maximal permitted set takes one edge from each pair. There are $2^k$ such sets, yet exactly $2k$ units of capacity suffice and are necessary. For $r$ parallel disjoint two-edge paths with at most $j<r$ exposures, one can instead divide a unit equally over any $r-j$ intact paths. When $r-j$ is a power of two this gives exact finite sampling and total cost $2r/(r-j)$ at unit prices. This too is optimal. Delete one edge on each of any $j$ paths. Every auxiliary route must use a first edge and a last edge of intact paths. Indeed its odd labels have boundary $d_s+d_t$, so they contain a terminal path by summing the boundary on the component of $s$. Thus the intact first labels and the intact last labels each cut all auxiliary routes and each need capacity at least one. Averaging over the choices of disabled paths gives at least $r/(r-j)$ on each of the two disjoint label classes.

## Conditional consequence

For polynomial-size graph families the first bound preserves negligible advantage against polynomial-size circuits by choosing a worst edge as advice. The same holds for any polynomial-size efficiently routable certificate with polynomial total capacity. The result concerns one ciphertext vector and classical key requests.

Taking the public-key encryption implication stated by Claude in Anthropic’s [Crypto Notes, Note 18](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000018-pke-from-three-xors) as an external theorem, its circuit one-wayness premise therefore suffices for this adaptive cut construction. Only ordinary bit encryption is used. The implication itself and the separate obfuscation claim are outside this proof.
