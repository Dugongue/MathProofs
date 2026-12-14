# Edge reconstruction by counting only the excess above a fixed entropy budget

## 1. Proposed density bound

**Theorem, conditional on the structural arguments cited below.** A finite simple undirected graph on $n_0\ge1$ vertices with $m\ge40n_0$ edges is determined up to isomorphism by its ordinary edge deck. In particular this holds at minimum degree at least 80.

The cards are the unlabeled spanning graphs obtained by deleting one edge, with multiplicities. [ProofAtlas 407](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for all graphs with $m\ge4$. That remains open in this argument. See [Calle and Gould](https://arxiv.org/abs/2402.14986) for the question and a different approach.

The essential external input is Google Research's Cogentic preprint [Unconditional Edge Reconstruction of Simple Graphs of Linear Density](https://raw.githubusercontent.com/google-research/google-research/master/cogentic_research_papers/edge_reconstruction/paper.pdf), cited as C, which gives $1000n_0$. References are to the 47-page manuscript with SHA-256 170b2fc1f241cc8325e0b5573d444e061b1b7bb8fb3083a3ac88cabd0ce4f196. This note is a proposed refinement of its proof. The conclusion depends on the intermediate arguments of C, including its polynomial and group bounds. Accepting just its final theorem would not suffice. No independent certification of those inputs is claimed.

The changes are a single global estimate for mapping the children of a spanning tree, a bound for the logarithmic **excess** of a class above a cutoff, a new weighted recurrence replacing C Proposition 6.5, and a degree cutoff proportional to excess for singletons. We specify the structural inputs and the changes of parameters explicitly. All logarithms are binary unless written $\ln$.

## 2. Setup and structural inputs

Suppose there are two nonisomorphic graphs as above with identical decks. By C Lemma 2.3 strip isolates on both sides. We now have connected graphs $G,H$ on $n$ vertices with identical degree sequences, vertex decks and edge decks, $x=m/n\ge40$, maximum degree greater than $2^{x-2}$ and $\log n>x$ by C Lemma 2.2. Write $d(v)$ for degree in $G$. Use the degree-ordered Kruskal tree $T$ of C §3.1. Order the vertices by increasing degree, breaking ties consistently. Scan edges lexicographically by larger then smaller endpoint, taking those joining different components, and root at the last vertex.

Put
$$
 R=30,\quad D=2^R,\quad \Delta_p=2^{28+p},\quad L_p=\log(4\Delta_p)=30+p,\quad
 g_p=\Delta_p/L_p.
$$
Use the levels $p\ge0$ with $\Delta_p\le\Delta(G)$. Put $H_p=\{v:d(v)\ge\Delta_p\}$, $h_p=|H_p|$. Use $H_{p+1}=\varnothing$ at the last level when needed.

A component of $G-H_p$ is called a bridge component here if at least two tree edges leave it. Every other component hangs from a unique parent in $H_p$, its least neighbor there. Retain only such hanging components whose parent is in $H_p\setminus H_{p+1}$. Group them by isomorphism preserving each vertex's set of neighbors in $H_p$ exactly. Each class has a common parent. Write $w$ for its number of copies. Let $F_p$ be the retained classes and $F_p^+$ those on at least two vertices per copy.

By C Lemma 3.1(1)–(2), the number of bridge components is below $h_p$, at most $2h_p$ tree edges at level $p$ join hubs to hubs or bridges, and $|\mathrm{Aut}(G)|\ge\prod_{p,F_p}w!$. These parts hold for arbitrary increasing thresholds. For $p<q$ let $F_q^+(p)$ consist of classes of $F_q^+$ whose components meet $H_p$. Put
$$
 I_p=\sum_{q>p}\sum_{F_q^+(p)} w\log(2e\Delta_q/w),
 \quad A=1+\log n,\quad B_p=\sum_{q\ge p} h_q\log(2\Delta_q).
$$
Here and below $e$ without a subscript inside a logarithm denotes Euler's number. By the tree pruning in C Lemma 3.4(2), $\sum_{q>p}\sum_{F_q^+(p)}w\le 2h_p$. Indeed after contracting components below level $p$, dropping hanging components and then dropping higher-level singleton leaves, each counted copy uses a different remaining tree edge. The tree has at most $2h_p-2$ edges. The pruning and the factorial cancellation of C Lemma 3.4 use only the ordered levels and the connected graph.

Define the following upper bounds directly:
$$
 M_p=A+h_p\log(16\Delta_p)+2B_p+I_p,\qquad
 U_{p+2}=A+5B_p+3I_p,\qquad V_p=A+4h_p\log(2\Delta_p)+2B_p+I_p .
$$
We use these consequences of C. The following details matter since we use smaller levels than its density theorem.

**Components.** For a class of $F_p^+$ write $\mu$ for its multiplicity including bridge copies with the same labeled isomorphism type. Then $\sum(\mu-w)\le h_p$. Among classes with $\mu<2w$, the sum of $\mu$ over $\mu\le8$ is at most $2h_p+1200M_p$ at nondegenerate levels. Over $2^{l-1}<\mu\le2^l$ for $l\ge4$ the sum is at most $300\,2^l M_p/(l-1)$. Indeed C Lemmas 6.2–6.3 and Proposition 6.4 give these bounds with the logarithmic index $\Lambda_p\le M_p$. For the first bound their three contributions are $h_p+253\Lambda_p$, $h_p+5\Lambda_p$ and $934\Lambda_p$, splitting off shapes of multiplicity at most two, then individual labelings of multiplicity one and two through eight among the other shapes. At degenerate levels there are at most three nonsingleton components altogether, so the first bound still holds and all higher bands vanish. These arguments use the internal-edge deck at this threshold, the polynomial estimates in C §4, the rooted group bound in §5 and the pruned tree. No density-dependent numerical summation from C §6 is used.

**Singletons.** At $k\ge2$ write $j=k-1$, so $2\Delta_k=D2^j$. Restrict to retained singleton classes with $w<2^j$ and degree $2\le r<180j$. Let $\nu$ be the full open-twin multiplicity, counting all vertices with that same neighborhood. All copies are singleton components below $\Delta_k$, so $\sum(\nu-w)\le h_k$. In the following bounds take only classes with $\nu<2w$.

* The sum of $\nu$ on $3\le\nu\le8$ is at most $8+1300 U_k$. On $2^{l-1}<\nu\le2^l$, $l\ge4$, it is at most $2^l+300\,2^l U_k/(l-1)$.
* For **each** degree $r$, the sum of $\nu$ on $\nu\le2$ is at most $15V_{k-1}$, combining the two sizes.

For the first assertion use C Lemmas 7.1–7.2 and Proposition 7.3(1). If all twin sizes are at most two the assertion is vacuous. Otherwise each class under consideration has neighbors in $H_k$, exactly what Lemma 7.2 needs for membership in its invariant band. The quotient and subgroup chain use $p=k-2\ge0$ and the dyadic identity $\Delta_k=4\Delta_p$. The proof of Proposition 7.3(1), Steps A–C, gives the same $U_k$ since $3\log(2\Delta_q)+10\le5\log(2\Delta_q)$ for every $q\ge0$. The lower bound 122 on $p$ in its statement comes from its choice of starting scale. The chain stops at $p$ and takes no smaller index. We use no part of its numerical summation in (2).


Here are details for the second assertion. The numerical requirements are $r+1<\Delta_{k-1}$ and $20000r<\Delta_{k-1}$. Both hold since $\Delta_{k-1}=2^{28+j}$ and $r<180j$. Each such twin class has an actual hanging singleton copy. C Lemma 3.2's leaf assertion for the **whole** class follows since $\nu<2w$ and $\nu\le2$ imply $\nu=w$. Fix the degree and let $a$ count all vertices of those classes. We select a set $W$ with at least $3a/8$ vertices, at most one from each class and using at most half the neighbors of each hub. Independently for each class of size $t=1,2$, sample one representative with probability $2t/5$ and otherwise none. Discard all sampled vertices incident to an overloaded hub. Only hubs with more than half their neighbors in the pool can overload. There are at most $2ra/\Delta_k$ of these by incidence counting. For a hub of degree $d$, the sampled number of neighbors has expectation at most $2d/5$ and variance at most $d/2$ by independence across classes. Chebyshev gives overload probability at most $50/d$, so the expected number discarded per such hub is at most 50. The expected number left is at least $(2/5-100r/\Delta_k)a>3a/8$.

For $a>0$ we use the restriction counts $\mathcal R$ denoted by $R(\cdot)$ in C Lemma 8.3. These count distinct restrictions to $H_{k-1}$ of induced embeddings into $G$ after deleting the indicated set. Put $s=|\mathrm{Aut}(G)\vert_{H_{k-1}}|$, the order of the group induced on that set. Then
$$
 |W|<5\log(2|\mathcal R(W)|/s)
 \le 5V_{k-1}+\frac{5|W|}{200\ln 2}.
$$
For the first step use C Lemma 8.3(2)–(3). Degree locking uses a common degree $r$ and all neighbors in $H_k$, retaining half of each hub's degree. The multilinear bound requires at most one removed copy per neighborhood. For the last inequality use the decision tree in the proof of C Proposition 8.4(1), pp. 43–44. Although the proposition is stated for twin-closed sets, this tree estimate also works for our transversal. In detail, deleting any subset of the hanging singleton leaves above leaves the entire pruned tree and its bridge vertices present. C Lemma 8.3(2) keeps the hub set invariant, preserves the multi-vertex components with their neighborhood labels and maps each remaining singleton to a singleton with the transported label. These are all the tree needs. The proof records hub images, expands the bridge components by C Lemma 5.1, and cancels the higher singleton factorials. For the degree terms at a recorded hub $u$ in layer $q$, the image degree is at most $2\Delta_q+\delta(u)$ where $\delta(u)$ counts omitted neighbors. Their sum on $H_{k-1}$ is $r|W|$ by degree locking. With $c(u)\le2\Delta_q$ children, the excess over $c(u)\log(2\Delta_q)$ is bounded by $c(u)\log(200r)+\delta(u)/(200r\ln 2)$ as in C Proposition 8.4(2). The first terms sum to at most $2h_{k-1}\log(2\Delta_{k-1})$, using $200r<2\Delta_{k-1}$, and the bridge charge $h_{k-1}\log(16\Delta_{k-1})$ fits the same bound. The remaining terms are $A+2B_{k-1}+I_{k-1}$. Thus the estimate applies to the two sizes together. Hence $0.92|W|<5V_{k-1}$ and $a<15V_{k-1}$.

## 3. A common excess estimate

For any integer $b\ge1$, at any level $q$, consider the sum of
$$
 w\,[b-\log w]_+,\qquad [z]_+=\max(0,z)
$$
over $F_q^+$. We claim this is at most
$$
 3b h_q+11000\,\frac{2^{b-1}}b M_q. \tag{1}
$$
Indeed, classes with $\mu\ge2w$ have total $w\le h_q$. The small multiplicity band on the remaining classes contributes at most $b(2h_q+1200M_q)$. In band $l\ge4$ we have $w>2^{l-2}$, so a positive contribution requires $l\le b+1$. Define
$$
 Z_b=\sum_{l=4}^{b+1} (b+2-l)2^l/(l-1).
$$
The higher bands contribute at most $300 Z_b M_q$. Substituting $t=b+1-l$ gives
$$
 b Z_b/2^{b-1}\le4\sum_{t\ge0}2^{-t}(1+t)(1+t/3)=80/3,
$$
since $b/(l-1)=1+t/(l-1)$. Also $b^2/2^{b-1}\le9/4$, giving (1).

At the final counting step we can improve the charge to
$$
 Y_b(w)=\big[w(b-\log e)-\log(w!)\big]_+
 \le w\,[b-\max(1.44,\log w)]_+,
$$
by $w!\ge(w/e)^w$. On $F_k^+$ take $b=j=k-1\ge1$. We also consider the singleton classes in §2 of full multiplicity at least three with $\nu<2w$. Their band estimates allow the same calculation, using $8+1300U_k\le1310U_k$ and $2^l+300\,2^l U_k/(l-1)\le301\,2^l U_k/(l-1)$, since $l\le j+1$ and $U_k\ge A>j$. Consequently the combined sum of $Y_j$ on these two collections is bounded by
$$
 3j h_k + f_j(M_k+U_k),\qquad
 f_j=1310j'+301Z_j,\quad j'=[j-1.44]_+.
$$
For every $j\ge1$,
$$
 \frac{(31+j)f_j}{2^{j-1}}<42000,\qquad
 \frac{(30+j)(j')^2}{2^{j-1}}<29. \tag{2}
$$
The first follows for $j\ge12$ from $jf_j/2^{j-1}\le1310(9/4)+301(80/3)<11000$ and $(31+j)/j\le43/12$. The second decreases after $j=5$ by successive ratios. The remaining finite substitutions are included in [Check.py](Check.py).

## 4. Contracting the weighted recurrence

We have $\sum_p\Delta_p h_p\le4m$ by summing the geometric series for each vertex, and $\sum_{p\le q}g_p\le(29/14)g_q$ since successive backward ratios are at most $15/29$. Hence
$$
 \sum g_p A\le(29/14)n<0.06m,\qquad
 \sum g_p B_p\le(29/14)4m.
$$
For the first bound use increase of $z/\log(4z)$ up to $n$ on our range.

Write $P=\sum g_p M_p$ and $I=\sum g_p I_p$. In $I_p$, allocate $2L_p$ bits per copy at all higher levels. This costs at most $4L_p h_p$ by pruning. As $\log(2e\Delta_q)<L_q+1$, the excess at $q>p$ is bounded by (1) with $b=L_q+1-2L_p$, skipping $b\le0$. Since $M_q\ge h_q$, (1) is at most $11100(2^{b-1}/b)M_q$. For each $q$, its total coefficient relative to $g_q M_q$ is at most
$$
 11100\sum_{p<q,\ b>0}2^{-L_p}\frac{L_q}{bL_p}
 \le33300\sum_{p\ge0}2^{-L_p}<0.0001.
$$
Here $L_q=b+2L_p-1$. We obtain $I\le16m+0.0001 P$, and therefore
$$
 P\le(0.06+4(1+2/30)+8(29/14))m+I<38m
$$
by solving that inequality. Thus $I<16.01m$. Substitution in §2 gives
$$
 \sum g_p V_p<50m,\qquad
 \sum_{k\ge2}g_k U_k
 \le4\big[(0.06+20(29/14))m+3I\big]<362m,
$$
where $g_{p+2}<4g_p$. In particular $P+\sum_{k\ge2}g_k U_k<400m$.


## 5. Global count and contradiction

Let $c_u$ denote the child counts in the original rooted tree, with total $n-1$. By C Lemma 2.2(2) there exists a permutation $\tau$ with
$$
 m-n+\log|\mathrm{Aut}(G)|\le\log n+\sum_{u:c_u>0}c_u\log d(\tau u).
$$
For orientation, equal decks give equal counts of permutations mapping any proper edge subset of $G$ into either graph. Inclusion-exclusion over supersets of the tree gives a difference of magnitude $|\mathrm{Aut}(G)|$ for every exact intersection containing it, favoring $G$ for even missing size. This gives the lower count $2^{m-n}|\mathrm{Aut}(G)|$. The upper count records the root and successive child images in breadth-first order and uses a path maximizing the product of branching bounds.

A single Jensen inequality gives
$$
 \sum c_u\log(d(\tau u)/c_u)\le(n-1)\log(2m/(n-1))\le n\log(2x).
$$
The second step uses that $s\log(2m/s)$ increases up to $s=n$ here. It remains to bound $\sum c_u\log c_u-\sum_{p,F_p}\log(w!)$, omitting zero terms. Allocate $R+\log e$ per child, and denote the sum of positive excesses by $E$ after grouping the children that correspond to the copies of each retained class. This uses each class factorial once. Parents with degree below $\Delta_0$ and those at levels 0 and 1 have $c_u\le D$, so they require no excess.

At $k\ge2$, $c_u\le2\Delta_k=D2^j$ for a parent at this level.

* The at most $2h_k$ edges to hubs or bridge components use at most $2j h_k$ excess. Every remaining group of size $w$ uses at most $Y_j(w)$, which vanishes for $w\ge2^j$.
* Among singleton classes, graph leaves have at most one group per parent. Use the sharper bound $w[\log(c_u/(Dw))]_+\le c_u/D$ by maximizing $z\log(1/z)$ on $(0,1]$. Their total excess is at most $n/D$.
* For degree $r\ge2$ with $r\ge180j'$, charge at most $r/180$ per copy. All retained singleton vertices across the levels form an independent set, since each has only neighbors of strictly higher degree. No vertex appears twice, since its parent has a unique level. Hence this costs at most $m/180$.
* The remaining singleton classes with $w<2^j$ satisfy §2. Those with $\nu\ge2w$ cost at most $j h_k$ at level $k$ by charging the extra bridge copies. Among the others, $\nu\le2$ costs at most $15\cdot180(j')^2 V_{k-1}$ by counting possible degrees and charging $j'$ per vertex. The rest, together with the nonsingletons, are bounded in §3.

Thus the hub terms total at most $\sum_{k\ge2}6j h_k\le24m/D$, using $j\le2^{j-1}$. Since $L_k=31+j$, $\Delta_k=D2^{j-1}$, and $\Delta_{k-1}=D2^{j-2}$, (2) and §4 give
$$
 E\le\frac nD+\frac{24m}D+\frac m{180}
 +\frac{42000\cdot400+2\cdot15\cdot180\cdot29\cdot50}{D}m .
$$

In particular $E<0.029m$. Combining the global count, the class factorials and $\log n/n<0.001$ gives
$$
 0.971 x\le 31+\log e+\log(2x)+0.001 .
$$
At $x=40$ this is impossible since $\log e<1.443$ and $\log 80<6.322$. The left side thereafter grows faster. This proves the stated bound subject to the cited structural inputs.

The method still uses spanning-tree counting and cannot simply be iterated to push the density to zero. The finite checks verify the arithmetic and small instances of the counting identity. They do not verify the external preprint or prove the general edge reconstruction conjecture.
