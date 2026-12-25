# Every graph property between Hamiltonicity and 1-toughness is evasive

We prove that every monotone graph property $\mathcal P$ of $n$-vertex graphs with $\mathcal H_n\subseteq\mathcal P\subseteq\mathcal T_n$ (Hamiltonian graphs inside $\mathcal P$, $\mathcal P$ inside the 1-tough graphs) is evasive, for every $n\ge 3$. The proof is a fixed-point count in the sense of Kahn, Saks and Sturtevant for a group acting on two blocks of vertices by translations, after one query has been answered negatively. Every graph invariant under this action is either Hamiltonian or not 1-tough, so all properties in the interval have the same signed count, and that count is a product of two Möbius numbers. The remaining input is an elementary number-theoretic lemma, proved in [Splittings with a Good product](GoodSplittings.md).

## 1. Definitions and statement

Graphs are finite and simple. A graph on a vertex set $V$ is identified with its edge set, a subset of $\binom V2$. We write $c(G)$ for the number of connected components (the graph on the empty vertex set has $0$ components) and $G-S$ for the subgraph induced on $V\setminus S$.

* $G$ is **1-tough** (Chvátal [Ch]) if $c(G-S)\le |S|$ for every $S\subseteq V$ with $c(G-S)\ge 2$. Complete graphs are 1-tough.
* $G$ is **Hamiltonian** if $|V|\ge 3$ and $G$ has a cycle through all vertices.
* $\mathcal T_n$ and $\mathcal H_n$ denote the sets of 1-tough and of Hamiltonian graphs on $[n]=\{1,\dots,n\}$.

**Lemma 1.1.** For $n\ge 3$, $\mathcal H_n\subseteq\mathcal T_n$.

*Proof.* Let $Z$ be a Hamiltonian cycle of $G$ and $S\subseteq V$ with $c(G-S)\ge2$. Then $S\neq\emptyset$, because $G$ is connected. Deleting $|S|$ vertices from a cycle leaves at most $|S|$ paths, and $Z-S$ is a spanning subgraph of $G-S$, so $c(G-S)\le c(Z-S)\le |S|$. ∎

**Decision trees.** Let $E$ be a finite set and $f$ a function from the subsets of $E$ to $\{0,1\}$. A decision tree computes $f(X)$ for an unknown $X\subseteq E$ by asking questions "is $e\in X$?" one at a time, each question depending on the previous answers. We may and do assume that no element is asked twice along a branch. The function $f$ is **evasive** if every decision tree computing $f$ has a leaf at depth $|E|$, that is, on some input it asks about every element of $E$. The function $f$ is **monotone** if $X\subseteq Y$ implies $f(X)\le f(Y)$.

A **graph property** on $n$ vertices is a set $\mathcal P$ of graphs on $[n]$ that is closed under relabelling the vertices. We view it as a function on the subsets of $E=\binom{[n]}2$; it is monotone if it is closed under adding edges. Both $\mathcal H_n$ and $\mathcal T_n$ are monotone graph properties.

**Theorem A.** Let $n\ge 3$ and let $\mathcal P$ be a monotone graph property on $n$ vertices with $\mathcal H_n\subseteq\mathcal P\subseteq\mathcal T_n$. Then $\mathcal P$ is evasive. In particular, 1-toughness and Hamiltonicity are evasive for every $n\ge3$.

**Arithmetic and group terminology.**

* A positive integer is **Good** if at most one prime $p$ has $p^2$ dividing it. Equivalently, it has the form $p^a r$ with $p$ prime, $a\ge 0$, $r$ squarefree and $p\nmid r$.
* A finite group $\Gamma$ is **admissible** if it has a normal subgroup $P$ of prime-power order (possibly trivial) such that $\Gamma/P$ is cyclic.
* If $\Gamma$ acts on $E$ and $X\subseteq E$ is $\Gamma$-invariant, $\operatorname{orb}(X)$ denotes the number of $\Gamma$-orbits contained in $X$.

## 2. The fixed-point test

**Lemma 2.1 (Kahn–Saks–Sturtevant, Oliver).** Let $E\neq\emptyset$ be finite, let $f$ be a monotone function on the subsets of $E$, and let an admissible group $\Gamma$ act on $E$ with $f(gX)=f(X)$ for all $g\in\Gamma$ and $X\subseteq E$. If $f$ is not evasive, then
$$\sum_{X\subseteq E\ \Gamma\text{-invariant},\ f(X)=1}(-1)^{\operatorname{orb}(X)}=0 .$$

*Proof.* Summing over all invariant $X$ gives $\sum_X(-1)^{\operatorname{orb}(X)}=(1-1)^{k}=0$, where $k\ge1$ is the number of orbits. So it suffices to show that the sum over the invariant $X$ with $f(X)=0$ vanishes. If $f\equiv 1$ this sum is empty. If $f\equiv0$ it is the full sum, which is $0$. Assume $f$ is not constant. Then $f(\emptyset)=0$ and $f(E)=1$, and $\Delta=\{X\subseteq E: f(X)=0\}$ is a simplicial complex (closed under taking subsets, by monotonicity). It is $\Gamma$-invariant, so $\Gamma$ acts simplicially on it.

1. Kahn, Saks and Sturtevant [KSS] proved that if $f$ is monotone and not evasive, then $\Delta$ is collapsible. In particular $\Delta$ is nonempty and $\mathbb Z_p$-acyclic for every prime $p$.
2. Oliver's theorem [Ol], in the form used in [KSS]: if an admissible group $\Gamma$, with normal $p$-subgroup $P$ and cyclic quotient, acts simplicially on a finite $\mathbb Z_p$-acyclic complex, then the fixed-point set of the geometric realisation has Euler characteristic $1$.
3. The fixed-point set. A point of $|\Delta|$ lies in the relative interior of a unique face $\sigma$, and can be written $\sum_{v\in\sigma}\lambda_v v$ with all $\lambda_v>0$. It is fixed by $\Gamma$ if and only if $\sigma$ is $\Gamma$-invariant and $\lambda$ is constant on the $\Gamma$-orbits in $\sigma$. Hence $|\Delta|^\Gamma$ is the realisation of the simplicial complex whose vertices are the barycentres of the orbits $O$ with $O\in\Delta$, and whose faces are the sets of orbits whose union lies in $\Delta$. (The barycentres of disjoint vertex sets of a simplex are affinely independent, so this is a genuine geometric simplicial complex.)
4. Therefore $1=\chi(|\Delta|^\Gamma)=\sum_{\emptyset\neq X\in\Delta,\ X\text{ invariant}}(-1)^{\operatorname{orb}(X)-1}$. Adding the term $X=\emptyset$ (which contributes $+1$) gives $\sum_{X\in\Delta\text{ invariant}}(-1)^{\operatorname{orb}(X)}=0$. ∎

With $\Gamma$ trivial, Lemma 2.1 is the criterion of Rivest and Vuillemin [RV]: a non-evasive $f$ satisfies $\sum_{f(X)=1}(-1)^{|X|}=0$.

**Lemma 2.2 (one negative answer).** Let $\mathcal P$ be a non-constant graph property on $n$ vertices, let $xy$ be a pair of vertices, let $E'=\binom{[n]}2\setminus\{xy\}$, and let $f'$ be the function on subsets $X\subseteq E'$ given by $f'(X)=[X\in\mathcal P]$ (so the pair $xy$ is treated as absent). If $f'$ is evasive, then $\mathcal P$ is evasive.

*Proof.* Suppose some decision tree computes $\mathcal P$ with every leaf at depth less than $\binom n2$. Since $\mathcal P$ is not constant, the root asks about some pair $e$. Choose a permutation $\pi$ of $[n]$ with $\pi(e)=xy$ and replace every question "$e'$?" in the tree by "$\pi(e')$?". Because $\mathcal P$ is closed under relabelling, the new tree still computes $\mathcal P$, and its root asks about $xy$. The subtree reached by the answer "absent" computes $f'$, and all its leaves have depth less than $\binom n2-1=|E'|$. So $f'$ is not evasive. ∎

If $\mathcal P$ is monotone, so is $f'$. A group of permutations of $[n]$ fixing $x$ and $y$ acts on $E'$ and preserves $f'$.

## 3. Tools on finite abelian groups

Let $D$ be a finite abelian group, written additively. A **class** of $D$ is a set $\{g,-g\}$ with $g\neq0$. For a set $C$ of classes, $\operatorname{Cay}(D,C)$ is the graph on $D$ in which $d$ and $d'$ are adjacent when $d'-d$ lies in a class of $C$; $\langle C\rangle$ is the subgroup generated by the elements of the classes in $C$.

The group $D$ acts on itself by translations. The orbit of the pair $\{d,d+g\}$ is $\{\{d',d'+g\}:d'\in D\}$, which depends only on the class of $g$, and distinct classes give distinct orbits. Hence the translation-invariant graphs on $D$ are exactly the graphs $\operatorname{Cay}(D,C)$, and the edge orbits of $\operatorname{Cay}(D,C)$ are the classes in $C$. The components of $\operatorname{Cay}(D,C)$ are the cosets of $\langle C\rangle$; each is a translate of $\operatorname{Cay}(\langle C\rangle,C)$.

Let $\mu$ denote the Möbius function of the lattice of subgroups of $D$, and $\mu(0,K)$ its value on the interval from the trivial subgroup to $K$.

**Lemma 3.1 (Möbius numbers).** Let $D=(\mathbb Z_\ell)^a\times\mathbb Z_r$ with $\ell$ prime, $a\ge0$, $r$ squarefree and $\ell\nmid r$. Then $\mu(0,D)=(-1)^a\ell^{\binom a2}\mu(r)\neq0$, where $\mu(r)$ is the number-theoretic Möbius function.

*Proof.* Since $\ell^a$ and $r$ are coprime, every subgroup of $D$ is the product of a subgroup of $(\mathbb Z_\ell)^a$ and a subgroup of $\mathbb Z_r$. So the subgroup lattice is the product of the lattice of subspaces of $\mathbb F_\ell^{\,a}$ and the lattice of subgroups of $\mathbb Z_r$, which is the lattice of divisors of $r$. The Möbius function of a product of posets is the product of the Möbius functions [St, Chapter 3]. The bottom-to-top value is $(-1)^a\ell^{\binom a2}$ for the subspace lattice (P. Hall [Ha]; see [St, Chapter 3]) and $\mu(r)$ for the divisor lattice. ∎

**Lemma 3.2 (signed generation).** For every subgroup $K\le D$,
$$\sum_{C\text{ a set of classes of }D,\ \langle C\rangle=K}(-1)^{|C|}=\mu(0,K).$$

*Proof.* Let $G(K)$ be the left side. Every set of classes contained in $K$ generates exactly one subgroup $K'\le K$, so $\sum_{K'\le K}G(K')=\sum_{C\text{ classes in }K}(-1)^{|C|}$. This is $1$ if $K=0$ (only $C=\emptyset$) and $0$ otherwise (there is at least one class). Möbius inversion on the subgroup lattice gives $G(K)=\sum_{K'\le K}\mu(K',K)[K'=0]=\mu(0,K)$. ∎

**Lemma 3.3 (Hamiltonian Cayley graphs).** If $|D|\ge3$ and $\langle C\rangle=D$, then $\operatorname{Cay}(D,C)$ is Hamiltonian. Consequently every connected Cayley graph $\operatorname{Cay}(D,C)$, of any order, has a Hamiltonian path, and for every $1\le q\le |D|$ its vertex set can be partitioned into $q$ vertex-disjoint paths.

This is classical (compare Chen and Quimpo [CQ]); we include the short proof.

*Proof.* Choose $g_1,\dots,g_k$, each in a class of $C$, such that $g_i\notin\langle g_1,\dots,g_{i-1}\rangle$ for every $i$ and $\langle g_1,\dots,g_k\rangle=D$. We find a Hamiltonian cycle using only the differences $\pm g_i$, by induction on $k$.

*$k=1$.* $D$ is cyclic, generated by $g=g_1$, and $0,g,2g,\dots,(|D|-1)g$ is a Hamiltonian cycle because $|D|\ge3$.

*$k\ge2$.* Let $H=\langle g_1,\dots,g_{k-1}\rangle$, so $|H|\ge2$, let $g=g_k$ and $r=[D:H]\ge2$. Since $D/H$ is cyclic, generated by $g+H$, the cosets $ig+H$, $0\le i<r$, are distinct and cover $D$. Translation by $g$ joins each vertex of $ig+H$ to a vertex of $(i+1)g+H$ for $i\le r-2$.

* If $|H|=2$, then $H=\{0,h\}$ with $h=g_1$, and the ladder
  $0,\ g,\ 2g,\dots,(r-1)g,\ (r-1)g+h,\ (r-2)g+h,\dots,h$, back to $0$,
  is a Hamiltonian cycle.
* If $|H|=m\ge3$, take by induction a Hamiltonian cycle $h_1=0,h_2,\dots,h_m$ of $H$ (with $h_m$ adjacent to $h_1$), and write $(i,t)=ig+h_t$. Then $(i,t)$ is adjacent to $(i,t\pm1)$ (indices of $t$ taken cyclically) and to $(i+1,t)$ for $i\le r-2$. Traverse row $0$ from $(0,1)$ to $(0,m)$; step to $(1,m)$; traverse rows $1,\dots,r-1$ alternately leftwards and rightwards over the columns $2,\dots,m$ (row $i$ from column $m$ to $2$ when $i$ is odd, from $2$ to $m$ when $i$ is even); the last row ends at $(r-1,2)$ or at $(r-1,m)$, both adjacent to $(r-1,1)$; finally go up column $1$ from $(r-1,1)$ to $(1,1)$ and close at $(0,1)$. Every vertex is visited exactly once.

For a Hamiltonian path delete one edge of a Hamiltonian cycle (orders $1$ and $2$ are trivial). For $q$ paths cut a Hamiltonian path into $q$ consecutive pieces. ∎

## 4. The two-block action

**Setting.** Let $N\ge2$ and $m\ge N+2$, and let $D$ and $F$ be finite abelian groups with $|D|=N$ and $|F|=m$. The vertex set is
$$V=\{x,y\}\sqcup D\sqcup M,$$
where $M$ is a copy of $F$; so $n=N+m+2$. The group $\Gamma=D\times F$ acts by $(g,h)\cdot d=d+g$ on $D$, by $(g,h)\cdot e=e+h$ on $M$, and fixes $x$ and $y$. Let $E'$ be the set of pairs of vertices other than $xy$.

The $\Gamma$-orbits on $E'$ are:

* the classes of $D$ (pairs inside $D$) and the classes of $F$ (pairs inside $M$);
* the four stars $O_{xD}=\{xd:d\in D\}$, $O_{yD}$, $O_{xM}$, $O_{yM}$;
* the set $O_{DM}$ of all pairs $\{d,e\}$ with $d\in D$, $e\in M$, which is a single orbit because $\Gamma$ is transitive on $D\times M$.

So a $\Gamma$-invariant $X\subseteq E'$ is given by a set $C$ of classes of $D$, a set $C'$ of classes of $F$, indicators $a_x,a_y,b_x,b_y\in\{0,1\}$ of the stars $O_{xD},O_{yD},O_{xM},O_{yM}$, and an indicator $\gamma$ of $O_{DM}$. Then $X[D]=\operatorname{Cay}(D,C)$, $X[M]=\operatorname{Cay}(F,C')$, and
$$\operatorname{orb}(X)=|C|+|C'|+a_x+a_y+b_x+b_y+\gamma .$$
Put $c=[D : \langle C\rangle]$ and $c'=[F : \langle C'\rangle]$, the numbers of components of $X[D]$ and $X[M]$.

**Theorem 4.1.**
1. Every $\Gamma$-invariant $X\subseteq E'$, viewed as a graph on $V$, is either Hamiltonian or not 1-tough.
2. $\displaystyle\sum_{X\subseteq E'\ \Gamma\text{-invariant},\ X\in\mathcal T_n}(-1)^{\operatorname{orb}(X)}=\mu(0,D)\,\mu(0,F).$

Consequently, for every set $\mathcal P$ with $\mathcal H_n\subseteq\mathcal P\subseteq\mathcal T_n$, the sum of $(-1)^{\operatorname{orb}(X)}$ over the $\Gamma$-invariant $X\subseteq E'$ with $X\in\mathcal P$ equals $\mu(0,D)\mu(0,F)$.

*Proof.* If $a_x=b_x=0$, then $x$ is isolated (recall that $xy\notin X$), so $X$ is disconnected and $S=\emptyset$ shows that $X$ is not 1-tough. The same holds for $y$. By Lemma 1.1, Hamiltonian graphs are 1-tough. So for statement 1 it suffices to show that every 1-tough invariant $X$ is Hamiltonian, and we determine the 1-tough ones on the way.

**Case $\gamma=0$.** There are no edges between $D$ and $M$.

* $S=\{x,y\}$: $X-S$ is the disjoint union of $\operatorname{Cay}(D,C)$ and $\operatorname{Cay}(F,C')$, with $c+c'\ge2$ components. If $X$ is 1-tough, then $c+c'\le2$, so $c=c'=1$.
* $S=\{x\}$: in $X-x$, the vertices of $D$ and those of $M$ can be joined only through $y$. If $a_y=0$ or $b_y=0$, then $X-x$ is disconnected, and $c(X-x)\ge2>1$. So 1-toughness forces $a_y=b_y=1$, and likewise $a_x=b_x=1$.
* Conversely, if $c=c'=1$ and all four stars are present, take Hamiltonian paths $P_D$ of $\operatorname{Cay}(D,C)$ and $P_M$ of $\operatorname{Cay}(F,C')$ (Lemma 3.3). Since $x$ and $y$ are adjacent to every vertex of $D\cup M$, the sequence $x,P_D,y,P_M$, closed back to $x$, is a Hamiltonian cycle.

So for $\gamma=0$: $X$ is 1-tough $\iff$ $X$ is Hamiltonian $\iff$ $a_x=a_y=b_x=b_y=1$, $\langle C\rangle=D$ and $\langle C'\rangle=F$.

**Case $\gamma=1$.** Every vertex of $D$ is adjacent to every vertex of $M$. We show that $X$ is 1-tough $\iff$ $X$ is Hamiltonian $\iff$ condition $\Phi$ holds, where $\Phi$ depends on $(b_x,b_y)$ as follows:

| $(b_x,b_y)$ | condition $\Phi$ |
|---|---|
| $(1,1)$ | $c'\le N+2$ |
| $(1,0)$ | $a_y=1$ and $c'\le N$ |
| $(0,1)$ | $a_x=1$ and $c'\le N$ |
| $(0,0)$ | $a_x=a_y=1$ and $c'\le N-2$ |

*1-tough $\Rightarrow\Phi$.* The conditions on $a_x,a_y$ say that $x$ and $y$ are not isolated, which we have seen is necessary.

* $(1,1)$: for $S=D\cup\{x,y\}$, $X-S=\operatorname{Cay}(F,C')$ has $c'$ components. If $c'\ge 2$, toughness gives $c'\le N+2$.
* $(1,0)$: for $S=D\cup\{x\}$, the vertex $y$ has all its neighbours in $S$ (as $b_y=0$ and $xy\notin X$), so $X-S$ consists of $\operatorname{Cay}(F,C')$ and the isolated vertex $y$. It has $c'+1\ge2$ components, so $c'+1\le N+1$.
* $(0,1)$ is symmetric.
* $(0,0)$: for $S=D$, the vertices $x$ and $y$ are isolated in $X-S$, which has $c'+2\ge3$ components, so $c'+2\le N$.

*$\Phi\Rightarrow$ Hamiltonian.* Let $R=D\cup\{x: b_x=1\}\cup\{y:b_y=1\}$. Every vertex of $R$ is adjacent to every vertex of $M$. We partition $D\cup\{x,y\}$ into $t$ vertex-disjoint paths of $X$ ("connectors"), each having both ends in $R$ (a single vertex of $R$ counts as a path):

* $(1,1)$: the $N+2$ single vertices; $t=N+2$.
* $(1,0)$: the single vertex $x$, the path $d_1\,y\,d_2$ for two distinct $d_1,d_2\in D$ (here $N\ge2$ and $a_y=1$), and the other $N-2$ vertices of $D$ singly; $t=N$.
* $(0,1)$: symmetric; $t=N$.
* $(0,0)$: if $N\ge4$, the paths $d_1\,x\,d_2$ and $d_3\,y\,d_4$ and the other $N-4$ vertices of $D$ singly, so $t=N-2$. If $N=3$, then $\Phi$ forces $c'=1$, and we use the single path $d_1\,x\,d_2\,y\,d_3$, so $t=1=N-2$. If $N=2$, $\Phi$ cannot hold.

In every case $c'\le t\le N+2\le m$. The graph $\operatorname{Cay}(F,C')$ has $c'$ components, each a connected Cayley graph on $m/c'$ vertices. Choose integers $1\le q_i\le m/c'$ with $\sum_i q_i=t$ (possible because $c'\le t\le m$) and split the $i$-th component into $q_i$ paths (Lemma 3.3). This gives $t$ vertex-disjoint paths $Q_1,\dots,Q_t$ covering $M$. Let $R_1,\dots,R_t$ be the connectors. The cyclic sequence $Q_1,R_1,Q_2,R_2,\dots,Q_t,R_t$ is a Hamiltonian cycle: every junction joins an end of some $Q_i$, which lies in $M$, to an end of some $R_j$, which lies in $R$, and these are adjacent; and $n=N+m+2\ge 8$.

This proves statement 1 in both cases.

**The signed sum.** For $\gamma=1$, whether $X$ is 1-tough is decided by $\Phi$, which does not involve $C$. Fixing all other data and summing $(-1)^{|C|}$ over all sets $C$ of classes of $D$ gives $0$, since $D$ has at least one class ($N\ge2$). So the configurations with $\gamma=1$ contribute $0$. For $\gamma=0$, the 1-tough configurations are exactly those with all four stars, $\langle C\rangle=D$ and $\langle C'\rangle=F$; their sign is $(-1)^{|C|+|C'|+4}$. By Lemma 3.2 their sum is $\mu(0,D)\mu(0,F)$. This is statement 2.

For the last claim: by statement 1, every invariant $X$ is either Hamiltonian, and then lies in $\mathcal H_n\subseteq\mathcal P\subseteq\mathcal T_n$, or not 1-tough, and then lies outside $\mathcal T_n\supseteq\mathcal P$. So the invariant members of $\mathcal P$ are exactly the invariant members of $\mathcal T_n$. ∎

**Lemma 4.2 (the regular action).** Let $n\ge3$ be Good, write $n=\ell^ar$ with $\ell$ prime, $r$ squarefree and $\ell\nmid r$, and let $D=(\mathbb Z_\ell)^a\times\mathbb Z_r$ act on the vertex set $D$ by translations. Then $D$ is admissible, every $D$-invariant graph is either Hamiltonian or not 1-tough, and for every $\mathcal P$ with $\mathcal H_n\subseteq\mathcal P\subseteq\mathcal T_n$,
$$\sum_{X\ D\text{-invariant},\ X\in\mathcal P}(-1)^{\operatorname{orb}(X)}=\mu(0,D)\neq0 .$$

*Proof.* $P=(\mathbb Z_\ell)^a$ is a normal subgroup of prime-power order with cyclic quotient $\mathbb Z_r$. The invariant graphs are the graphs $\operatorname{Cay}(D,C)$, with $\operatorname{orb}=|C|$. If $\langle C\rangle=D$, the graph is Hamiltonian by Lemma 3.3; otherwise it is disconnected, hence not 1-tough. So the invariant members of $\mathcal P$ are the $\operatorname{Cay}(D,C)$ with $\langle C\rangle=D$, and Lemmas 3.2 and 3.1 give the value. ∎

## 5. Proof of Theorem A

Let $n\ge3$ and $\mathcal P$ as in Theorem A. Then $\mathcal P$ is not constant: $K_n\in\mathcal H_n\subseteq\mathcal P$, and the empty graph is not 1-tough.

**$n$ Good.** By Lemma 4.2 and Lemma 2.1 (applied to $E=\binom{[n]}2$, $f=\mathcal P$ and the group $D$), $\mathcal P$ is evasive.

**$n$ not Good.** Then $n$ is divisible by $p^2q^2$ for two distinct primes $p,q$, so $n\ge36$. By Corollary 2 of [Splittings with a Good product](GoodSplittings.md) we can write $n-2=N+m$ with integers $N\ge2$, $m\ge N+2$, such that no odd prime square divides $Nm$. Write $N=2^aN'$ and $m=2^bm'$ with $N',m'$ odd. Then $N'm'$ is squarefree; in particular $N'$ and $m'$ are squarefree and coprime. Put
$$D=(\mathbb Z_2)^a\times\mathbb Z_{N'},\qquad F=(\mathbb Z_2)^b\times\mathbb Z_{m'} .$$
Then $\Gamma=D\times F\cong(\mathbb Z_2)^{a+b}\times\mathbb Z_{N'm'}$ is admissible, with $P=(\mathbb Z_2)^{a+b}$ and cyclic quotient $\mathbb Z_{N'm'}$. By Lemma 3.1, $\mu(0,D)\mu(0,F)\neq0$.

Label the vertices as in Section 4, with $x,y$ two of them. By Theorem 4.1 the signed orbit sum of the function $f'$ of Lemma 2.2 under $\Gamma$ is $\mu(0,D)\mu(0,F)\neq0$. The function $f'$ is monotone and $\Gamma$-invariant, so Lemma 2.1 shows that $f'$ is evasive, and Lemma 2.2 shows that $\mathcal P$ is evasive. ∎

## 6. Remarks

1. **Examples.** Besides 1-toughness and Hamiltonicity, Theorem A covers every monotone graph property squeezed between them, for instance "1-tough and has a 2-factor", or "Hamiltonian, or 1-tough with at least $g(n)$ edges" for any function $g$.
2. **The dichotomy fails below 1-toughness.** Theorem 4.1(1) does not extend to 2-connectivity. If $N$ and $m$ are even, take $\gamma=0$, all four stars, and $C,C'$ generating subgroups of index $2$. The resulting invariant graph is 2-connected ($x$ alone already joins all vertices of $D\cup M$, and so does $y$), but deleting $\{x,y\}$ leaves $4$ components, so it is not 1-tough. Thus the argument does not show that properties between Hamiltonicity and 2-connectivity are evasive.
3. **Hamiltonicity.** Evasiveness of Hamiltonicity at every order is also stated in the preprint *Detecting a Cycle of Prescribed Length Requires Every Adjacency Query* (Hexagon 2612.05903), as a special case of its theorem on cycles of every prescribed length, by a different and longer fixed-point argument. The proof above is independent of it.

## References

* [Ch] V. Chvátal, *Tough graphs and hamiltonian circuits*, Discrete Math. 5 (1973), 215–228.
* [CQ] C. C. Chen and N. F. Quimpo, *On strongly hamiltonian abelian group graphs*, in: Combinatorial Mathematics VIII, Lecture Notes in Math. 884, Springer, 1981, 23–34.
* [Ha] P. Hall, *The Eulerian functions of a group*, Quart. J. Math. Oxford 7 (1936), 134–151.
* [KSS] J. Kahn, M. Saks, D. Sturtevant, *A topological approach to evasiveness*, Combinatorica 4 (1984), 297–306.
* [Ol] R. Oliver, *Fixed-point sets of group actions on finite acyclic complexes*, Comment. Math. Helv. 50 (1975), 155–177.
* [RV] R. L. Rivest, J. Vuillemin, *On recognizing graph properties from adjacency matrices*, Theoret. Comput. Sci. 3 (1976), 371–384.
* [St] R. P. Stanley, *Enumerative Combinatorics*, Vol. 1, 2nd ed., Cambridge University Press, 2012.
* *Detecting a Cycle of Prescribed Length Requires Every Adjacency Query*, Hexagon 2612.05903 (unrefereed preprint).
