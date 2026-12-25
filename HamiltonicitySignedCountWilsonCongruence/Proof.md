# The signed count of Hamiltonian graphs modulo primes in $(n/2,n]$

All graphs are simple and labelled. A graph on $[n]=\{1,\dots,n\}$ is a subset $G$ of the $N=\binom n2$ pairs, and $e(G)=|G|$. A *graph property* is a set $\mathcal P$ of graphs on $[n]$ closed under relabelling. Put
$$W_n(\mathcal P)=\sum_{G\in\mathcal P}(-1)^{e(G)} .$$
We write $\mathrm{Ham}$ for the property "has a Hamiltonian cycle" and $\mathrm{2C}$ for "is 2-connected" (connected, at least 3 vertices, no cut vertex). Every Hamiltonian graph on $n\ge 3$ vertices is 2-connected, so
$$D_n=\sum_{G\ \text{2-connected, not Hamiltonian}}(-1)^{e(G)}=W_n(\mathrm{2C})-W_n(\mathrm{Ham}).$$

## 1. Three readings of a signed count

Let $E$ be a finite set with $|E|=N\ge 1$, let $f:2^E\to\{0,1\}$ be increasing ($S\subseteq S'$ implies $f(S)\le f(S')$) and put $W(f)=\sum_{S\subseteq E}(-1)^{|S|}f(S)$.

**Lemma 1.1 (Euler characteristic).** $\Delta_f=\{S:f(S)=0\}$ is a simplicial complex. If $f(\varnothing)=0$, then $W(f)=\tilde\chi(\Delta_f)$, the reduced Euler characteristic.

*Proof.* $\Delta_f$ is closed under subsets because $f$ is increasing. By definition $\tilde\chi(\Delta)=\sum_{S\in\Delta}(-1)^{|S|-1}$, the empty face contributing $-1$. Since $\sum_{S\subseteq E}(-1)^{|S|}=0$, we get $W(f)=-\sum_{f(S)=0}(-1)^{|S|}=\tilde\chi(\Delta_f)$. ∎

**Lemma 1.2 (full-depth inputs).** Let $\mathcal T$ be a deterministic decision tree that computes $f$ by querying membership of elements of $E$. Then there are at least $|W(f)|$ inputs $S$ with $f(S)=1$, and at least $|W(f)|$ inputs with $f(S)=0$, on which $\mathcal T$ queries every element of $E$.

*Proof.* Deleting a repeated query on a root-to-leaf path changes neither the function computed nor the set of inputs reaching each leaf, so assume no element is queried twice on a path. Leaf $\ell$ is reached exactly by the inputs of the subcube $C_\ell=\{S:S\cap Q_\ell=A_\ell\}$, where $Q_\ell$ is the set of elements queried on the path and $A_\ell\subseteq Q_\ell$ the set answered "present". These subcubes partition $2^E$, and
$$\sum_{S\in C_\ell}(-1)^{|S|}=(-1)^{|A_\ell|}\prod_{e\notin Q_\ell}(1-1),$$
which is $0$ unless $Q_\ell=E$, in which case $C_\ell$ is a single input. Hence $W(f)=\sum(-1)^{|A_\ell|}$ over the accepting leaves with $Q_\ell=E$, so there are at least $|W(f)|$ of them, each reached by exactly one input. The same argument for $1-f$, whose signed sum is $-W(f)$, gives the rejecting inputs. ∎

In particular $W(f)\neq 0$ implies that $f$ is evasive (every decision tree has depth $N$); this is the criterion of Rivest and Vuillemin [RV].

**Lemma 1.3 (random graphs).** $\Pr_p(f)=\sum_S f(S)p^{|S|}(1-p)^{N-|S|}$ is a polynomial in $p$ of degree at most $N$ whose coefficient of $p^N$ is $(-1)^N W(f)$.

*Proof.* The coefficient of $p^N$ in $p^{|S|}(1-p)^{N-|S|}$ is $(-1)^{N-|S|}$. ∎

For graph properties take $E=\binom{[n]}2$. Both $\mathrm{Ham}$ and $\mathrm{2C}$ are increasing and reject the empty graph.

## 2. The 2-connected count

Single out the vertex $n$. Every graph $G$ on $[n]$ is uniquely $G=S\cup\mathrm{star}(A)$, where $S=G-n$ is a graph on $[n-1]$ and $A=N_G(n)\subseteq[n-1]$, and $e(G)=e(S)+|A|$.

**Lemma 2.1 (apex lemma).** For every property $\mathcal P$,
$$W_n(\mathcal P)=\sum_{S\subseteq K_{n-1}}(-1)^{e(S)}\varphi_{\mathcal P}(S),\qquad \varphi_{\mathcal P}(S)=\sum_{A\subseteq[n-1]}(-1)^{|A|}\,[\,S\cup\mathrm{star}(A)\in\mathcal P\,].$$
∎

**Theorem A.** For $n\ge 3$, $W_n(\mathrm{2C})=-(n-2)!$.

This value is the Euler-characteristic shadow of the theorem of Babson, Björner, Linusson, Shareshian and Welker [BBLSW] that the complex of not 2-connected graphs on $n$ vertices is homotopy equivalent to a wedge of $(n-2)!$ spheres of dimension $2n-5$. The following proof is short and self-contained; the package *Clique separators and signed counts of 1-tough graphs* uses this value and cites this proof.

*Proof.* **Claim.** For $n\ge3$, $G=S\cup\mathrm{star}(A)$ is 2-connected if and only if (i) $S$ is connected, (ii) $|A|\ge 2$, and (iii) for every cut vertex $x$ of $S$, $A$ meets every component of $S-x$.

If $G$ is 2-connected then $G-n=S$ is connected, and $n$ has degree at least $2$ (a vertex of degree $1$ would make its neighbour a cut vertex, and degree $0$ disconnects $G$); and for a cut vertex $x$ of $S$, $G-x$ is connected only if $n$ has a neighbour in every component of $S-x$. Conversely assume (i)–(iii). $G-n=S$ is connected. Let $x\ne n$. If $x$ is not a cut vertex of $S$, then $S-x$ is connected and $n$ has a neighbour in $A\setminus\{x\}\neq\varnothing$, so $G-x$ is connected. If $x$ is a cut vertex of $S$, then $G-x$ is connected by (iii). Since $G$ is connected with $n\ge3$ vertices, it is 2-connected. This proves the claim.

Now let $n\ge 4$, so $S$ has $n-1\ge 3$ vertices, and compute $\varphi(S)=\varphi_{\mathrm{2C}}(S)$.

* If $S$ is disconnected, $\varphi(S)=0$.
* If $S$ is connected without cut vertex, it is 2-connected, the only condition is $|A|\ge2$, and $\varphi(S)=\sum_{A}(-1)^{|A|}-1+(n-1)=n-2$.
* Let $S$ be connected with a cut vertex. Its block–cut-vertex tree has $k\ge2$ leaves, which are blocks $B_1,\dots,B_k$, each containing exactly one cut vertex $c_i$. Put $L_i=B_i\setminus\{c_i\}$; these sets are nonempty and pairwise disjoint, and $L_i$ is a component of $S-c_i$. We show that (ii) and (iii) together are equivalent to "$A$ meets every $L_i$". Necessity follows from (iii) applied to $x=c_i$. Conversely, suppose $A$ meets every $L_i$. Then $|A|\ge k\ge 2$. Let $x$ be a cut vertex and $K$ a component of $S-x$. For a block $B\ni x$ the set $B\setminus\{x\}$ is connected, so it lies in a single component of $S-x$; and exactly one block containing $x$ meets $K$ (two such blocks joined by a path inside $K$ would give a cycle through $x$ meeting both, impossible for distinct blocks). Hence the blocks meeting $K$, the cut vertices lying in $K$, and $x$ form a subtree of the block–cut-vertex tree in which $x$ is a leaf. This subtree has at least two vertices, hence a second leaf. A cut vertex in $K$ lies in at least two blocks, all of which meet $K$, so it is not a leaf; so the second leaf is a block $B$, and every cut vertex of $B$ other than $x$ lies in $K$ and hence in the subtree. Thus $B$ has only one cut vertex, i.e. $B=B_i$ is a leaf block of $S$. If $c_i=x$, then $L_i=B_i\setminus\{x\}\subseteq K$. If $c_i\neq x$, then $x\notin B_i$ (otherwise $x$ would be a second cut vertex in $B_i$), so the connected set $B_i$ lies in $K$. Either way $L_i\subseteq K$, so $A$ meets $K$, which is (iii).
  Let $U=[n-1]\setminus\bigcup_iL_i$; it contains the cut vertices, so $U\ne\varnothing$, and $A\cap U$ is unrestricted. Hence
  $$\varphi(S)=\prod_{i=1}^k\Big(\sum_{\varnothing\ne B\subseteq L_i}(-1)^{|B|}\Big)\cdot\sum_{C\subseteq U}(-1)^{|C|}=(-1)^k\cdot 0=0 .$$

By Lemma 2.1, $W_n(\mathrm{2C})=(n-2)W_{n-1}(\mathrm{2C})$ for $n\ge4$. For $n=3$ the only 2-connected graph is $K_3$, so $W_3(\mathrm{2C})=-1$. Hence $W_n(\mathrm{2C})=-(n-2)!$. ∎

## 3. Hamiltonicity modulo $p$

**Lemma 3.1.** Let $\sigma\in S_n$ have prime order $p$. For every graph property $\mathcal P$,
$$W_n(\mathcal P)\equiv\sum_{G\in\mathcal P,\ \sigma G=G}(-1)^{e(G)}\pmod p .$$

*Proof.* $\langle\sigma\rangle$ acts on $\mathcal P$ preserving $e(\cdot)$; its orbits have size $1$ or $p$, and the terms in an orbit are equal. ∎

**Theorem B.** Let $n\ge3$ and let $p$ be an odd prime with $n/2<p\le n$. Then
$$W_n(\mathrm{Ham})\equiv-(n-2)!\pmod p .$$
Explicitly, $W_n(\mathrm{Ham})\equiv -1$ if $n=p$, $\equiv +1$ if $n=p+1$, and $\equiv 0$ if $p\le n-2$.

*Proof.* Write $n=p+r$ with $0\le r<p$ (this is exactly the condition $n/2<p\le n$). Take the vertex set $P\sqcup F$ with $P=\mathbb Z_p$ and $|F|=r$, and let $\sigma$ act by $i\mapsto i+1$ on $P$ and trivially on $F$. The orbits of $\sigma$ on pairs are the sets $O_d=\{\{i,i+d\}:i\in\mathbb Z_p\}$ for $d=1,\dots,\frac{p-1}2$ (each of size $p$), the sets $P\times\{f\}$ for $f\in F$ (size $p$), and the single pairs inside $F$. So a $\sigma$-invariant graph is a triple $(S,T,H)$: $S\subseteq\{1,\dots,\frac{p-1}2\}$ determines the circulant $\mathrm{Circ}_p(S)$ on $P$, $T\subseteq F$ is the set of vertices of $F$ joined to all of $P$, and $H$ is any graph on $F$. Since $p$ is odd, $e(G)=p|S|+p|T|+e(H)\equiv|S|+|T|+e(H)\pmod2$.

*(F1)* If $S\ne\varnothing$ and $d\in S$, the vertices $0,d,2d,\dots,(p-1)d$ are distinct modulo $p$ and form a Hamiltonian cycle of $\mathrm{Circ}_p(S)$. Cutting it in $k$ places shows that for $1\le k\le p$ the set $P$ can be partitioned into $k$ vertex-disjoint paths of $\mathrm{Circ}_p(S)$ (a path may be a single vertex).

*(F2)* If $S=\varnothing$, then $G$ is not Hamiltonian: $P$ is independent, so along a Hamiltonian cycle the successor of each vertex of $P$ lies in $F$, which gives an injection $P\to F$, impossible as $r<p$.

*Case $r=0$.* By (F1) and (F2), $G$ is Hamiltonian iff $S\neq\varnothing$. The invariant sum is $\sum_{\varnothing\ne S}(-1)^{|S|}=-1$, since $\frac{p-1}2\ge1$.

*Case $r=1$*, $F=\{u\}$. If $u\notin T$, then $u$ is isolated. If $u\in T$ and $S\neq\varnothing$, then $u$ followed by a Hamiltonian path of the circulant and back to $u$ is a Hamiltonian cycle. With (F2): $G$ is Hamiltonian iff $T=\{u\}$ and $S\ne\varnothing$, and the invariant sum is $\sum_{S\ne\varnothing}(-1)^{|S|+1}=+1$.

*Case $2\le r<p$.* **Claim.** Let $S\ne\varnothing$. Then $G=(S,T,H)$ is Hamiltonian iff there are a cyclic ordering $(f_1,\dots,f_r)$ of $F$ (indices mod $r$) and a nonempty set $J\subseteq\mathbb Z_r$ such that $f_i,f_{i+1}\in T$ for $i\in J$, and $f_if_{i+1}\in H$ for $i\notin J$. We call $(f,J)$ a *witness*.

($\Rightarrow$) Follow a Hamiltonian cycle and let $(f_1,\dots,f_r)$ be the cyclic order in which it visits $F$. The arc of the cycle from $f_i$ to $f_{i+1}$ is either a single edge, which lies in $H$, or contains a nonempty run of vertices of $P$; the first and last vertex of the run are adjacent to $f_i$ and $f_{i+1}$ respectively, and a vertex of $F$ adjacent to some vertex of $P$ lies in $T$. Let $J$ be the set of arcs containing a run; $J\ne\varnothing$ because the cycle passes through $P\neq\varnothing$. (For $r=2$ the two arcs both join $f_1$ and $f_2$.)

($\Leftarrow$) Since $1\le|J|\le r<p$, partition $P$ into $|J|$ paths of the circulant by (F1) and insert one path into the arc $i$ for each $i\in J$, joining its ends to $f_i$ and $f_{i+1}$; this is possible because every vertex of $P$ is adjacent to every vertex of $T$. For $i\notin J$ use the edge $f_if_{i+1}\in H$. Since $r\ge2$, the $f_i$ are distinct, and the result is a cycle through all $n$ vertices.

**Consequence.** Let $S\ne\varnothing$ and $t\ne t'$ in $T$. Then $(S,T,H)$ and $(S,T,H\triangle\{tt'\})$ are both Hamiltonian or both not. Indeed adding an edge preserves Hamiltonicity; and if $tt'\in H$ and $(f,J)$ is a witness, add to $J$ every $i\notin J$ with $\{f_i,f_{i+1}\}=\{t,t'\}$. The enlarged $J$ is still a subset of $\mathbb Z_r$ whose indices have both ends in $T$, so it is a witness that does not use the edge $tt'$, and it is a witness for $H\setminus\{tt'\}$.

Now sum $(-1)^{e(G)}$ over the invariant Hamiltonian $G=(S,T,H)$. Graphs with $S=\varnothing$ do not occur, by (F2). Graphs with $S\ne\varnothing$ and $|T|\le1$ do not occur, because a witness needs some $i\in J$, and then $f_i\ne f_{i+1}$ both lie in $T$. For fixed $S\neq\varnothing$ and $|T|\ge2$, let $t<t'$ be the two smallest elements of $T$. By the Consequence, $H\mapsto H\triangle\{tt'\}$ is a fixed-point-free involution of the set of $H$ for which $(S,T,H)$ is Hamiltonian, and it changes the sign. So the invariant sum is $0$.

*Conclusion.* By Lemma 3.1, $W_n(\mathrm{Ham})\equiv-1,\,+1,\,0\pmod p$ for $r=0$, $r=1$, $2\le r<p$. By Wilson's theorem $(p-1)!\equiv-1$, hence $(p-2)!\equiv1\pmod p$; and $p\mid (n-2)!$ when $p\le n-2$. In all three cases the residue equals $-(n-2)!$. ∎

## 4. Consequences

**Corollary C.** Let $n\ge 3$.

1. $D_n\equiv 0\pmod p$ for every odd prime $p\in(n/2,n]$; hence $D_n$ is divisible by the product of the odd primes in $(n/2,n]$. By Bertrand's postulate this product is $>1$ for $n\ge 3$.
2. The reduced Euler characteristics of the complex of non-Hamiltonian graphs and of the complex of not 2-connected graphs on $[n]$ are congruent modulo every such prime $p$ (both are $\equiv-(n-2)!$).
3. If $n$ or $n-1$ is an odd prime, then $W_n(\mathrm{Ham})\not\equiv0\pmod p$, so every decision tree for Hamiltonicity by adjacency queries has at least one accepting and at least one rejecting input on which all $\binom n2$ pairs are queried; in particular Hamiltonicity is evasive at these orders.
4. The coefficient of $p^{N}$ in $\Pr(G(n,p)\ \text{Hamiltonian})$ is congruent to $(-1)^{N+1}(n-2)!$ modulo every odd prime in $(n/2,n]$.

*Proof.* (1) combines Theorems A and B. For (2) and (4) apply Lemmas 1.1 and 1.3 to $\mathrm{Ham}$ and $\mathrm{2C}$. For (3), Theorem B gives $W_n(\mathrm{Ham})\equiv\mp1$ for $n=p$ and $n=p+1$; apply Lemma 1.2. ∎

Item 3 recovers known facts: for $n=p$ it is a special case of the theorem of Kahn, Saks and Sturtevant [KSS] that nontrivial monotone graph properties on a prime-power number of vertices are evasive. A stronger statement is proved in the package *Every graph property between Hamiltonicity and 1-toughness is evasive*: every monotone graph property between Hamiltonicity and 1-toughness, in particular Hamiltonicity itself, is evasive for every $n\ge3$. What item 3 adds is the existence of full-depth inputs of both kinds, through Lemma 1.2.

**Proposition D (small orders).** $D_3=D_4=D_5=0$, so $W_n(\mathrm{Ham})=-(n-2)!$ for $n\le5$.

*Proof.* For $n=3$ the only 2-connected graph is $K_3$, which is Hamiltonian. A 2-connected graph on 4 vertices has minimum degree $\ge2$, hence at least 4 edges. With 4 edges all degrees are 2, so it is a disjoint union of cycles covering 4 vertices, i.e. $C_4$; with 5 edges it is $K_4-e$, and with 6 edges $K_4$. All three contain a 4-cycle, so $D_4=0$. For $n=5$, let $G$ be 2-connected and non-Hamiltonian. By Dirac's theorem [D, Theorem 4] a 2-connected graph with minimum degree $\delta$ has a cycle of length at least $\min(n,2\delta)$, so $G$ has a cycle of length $\ge4$, hence a 4-cycle $abcd$; let $v$ be the fifth vertex. All neighbours of $v$ lie on the cycle and $v$ has at least two of them; if two were consecutive, say $a,b$, then $avbcda$ would be a Hamiltonian cycle. So $N(v)$ is $\{a,c\}$ or $\{b,d\}$, say $\{a,c\}$. The chord $bd$ is absent, since otherwise $vabdcv$ is a Hamiltonian cycle; the chord $ac$ may be present. So $G$ is $K_{2,3}$ with sides $\{a,c\}$ and $\{b,d,v\}$, possibly with the edge $ac$ added, and both of these graphs are 2-connected and non-Hamiltonian (the three vertices $b,d,v$ are pairwise non-adjacent, so on a Hamiltonian cycle any two of them would have to be separated by a vertex of $\{a,c\}$, which needs three separating vertices). Each has exactly $\binom52=10$ labelled copies on $[5]$ (choose the two-vertex side), with $6$ and $7$ edges, so $D_5=10-10=0$. ∎

## References

- [D] G. A. Dirac, *Some theorems on abstract graphs*, Proc. London Math. Soc. (3) 2 (1952), 69–81.
- [BBLSW] E. Babson, A. Björner, S. Linusson, J. Shareshian, V. Welker, *Complexes of not $i$-connected graphs*, Topology 38 (1999), 271–299.
- [KSS] J. Kahn, M. Saks, D. Sturtevant, *A topological approach to evasiveness*, Combinatorica 4 (1984), 297–306.
- [RV] R. L. Rivest, J. Vuillemin, *On recognizing graph properties from adjacency matrices*, Theoret. Comput. Sci. 3 (1976), 371–384.
