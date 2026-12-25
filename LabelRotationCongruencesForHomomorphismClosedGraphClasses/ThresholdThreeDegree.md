# The degree over $\mathbb F_2$, $\mathbb F_3$ and $\mathbb R$ of threshold-three graph properties

Notation and Lemmas 1–5, Theorems 1–3, Corollary A and Corollary 4 are those of [Congruences](Congruences.md).

## Setting

Let $n\ge3$, $E=E(K_n)$ and $M=|E|=\binom n2$. Let $P$ be a set of graphs on $[n]$ such that

- (H1) if $G\in P$ and $G\to G'$ for a graph $G'$ on $[n]$, then $G'\in P$;
- (H2) $K_3\sqcup(n-3)K_1\in P$;
- (H3) $K_2\sqcup(n-2)K_1\notin P$.

So $P$ is increasing under homomorphisms between $n$-vertex graphs, and the smallest clique it accepts is a triangle. Let $f:\{0,1\}^E\to\{0,1\}$ be the indicator of $P$, identifying an edge set with a graph on $[n]$. The *multilinear representation* of $f$ is $f=\sum_{A\subseteq E}c_A\prod_{e\in A}x_e$ with the integers
$$c_A=\sum_{B\subseteq A}(-1)^{|A|-|B|}f(B)$$
(Möbius inversion on the Boolean lattice). Over any field $\mathbb F$ the multilinear polynomial representing $f$ is unique, and its coefficients are the images of the $c_A$; so $\deg_{\mathbb F}f$ is the largest $|A|$ with $c_A\neq0$ in $\mathbb F$, and $\deg_{\mathbb R}f$ the largest $|A|$ with $c_A\ne0$.

**Theorem 11.** In this setting:

1. $\deg_{\mathbb F_2}f=M$ if $n\not\equiv2\pmod 3$, and $\deg_{\mathbb F_2}f=M-1$ if $n\equiv2\pmod3$.
2. $\deg_{\mathbb F_3}f=M$ if $n$ is odd, and $\deg_{\mathbb F_3}f=M-1$ if $n$ is even. More precisely, for odd $n$, $c_E\equiv(-1)^{M+1}\pmod3$; for even $n$, $c_E\equiv0$ and $c_{E\setminus\{e\}}\equiv(-1)^{(n-2)/2}\pmod 3$ for every edge $e$.
3. $\deg_{\mathbb R}f=M$ for every $n\not\equiv2\pmod 6$.
4. The rejected edge sets form a simplicial complex $D_n(P)$, and $\tilde\chi(D_n(P))=(-1)^Mc_E$. Hence for $n\not\equiv2\pmod6$, $D_n(P)$ has nonzero reduced homology over every field; for odd $n$, $\tilde\chi(D_n(P))\equiv-1\pmod 3$.

Since the depth of a decision tree is at least the real degree of the function it computes, item 3 shows that every such $P$ is evasive for $n\not\equiv2\pmod6$.

## Proof

*The extension.* Let $\mathcal P=\{G\ \text{of any order}:G_0\to G\ \text{for some}\ G_0\in P\}$ and let $\mathcal Q$ be its complement.

- $\mathcal Q$ is preimage-closed: if $G\to G'$ and $G\in\mathcal P$ via $G_0\to G$, then $G_0\to G'$ and $G'\in\mathcal P$.
- By (H1), the members of $\mathcal P$ on $[n]$ are exactly the members of $P$. So the rejected graphs on $[n]$ are the members $\mathcal Q_n$ of $\mathcal Q$ on $[n]$, and $r=1-f$ is the indicator of $\mathcal Q_n$.
- $K_3\in\mathcal P$ by (H2), since $K_3\sqcup(n-3)K_1\to K_3$. Hence $\mathcal Q$ is triangle-free: $K_3\to G\in\mathcal Q$ would put $K_3$ in $\mathcal Q$.
- $K_2\in\mathcal Q$: if $G_0\in P$ and $G_0\to K_2$, then $G_0\to K_2\sqcup(n-2)K_1$, which would lie in $P$ by (H1), contradicting (H3). Hence every graph on at most $2$ vertices lies in $\mathcal Q$, and so does every bipartite graph.

*Coefficients.* For $A\ne\varnothing$, $\sum_{B\subseteq A}(-1)^{|A|-|B|}=0$, so $c_A=-\sum_{B\subseteq A}(-1)^{|A|-|B|}r(B)$. Fix the edge $e=\{1,2\}$ (by symmetry of $P$ under relabelling, $c_{E\setminus\{e\}}$ does not depend on $e$). Put
$$Q(n)=\sum_{G\in\mathcal Q_n}(-1)^{e(G)},\qquad Q_e(n)=\sum_{G\in\mathcal Q_n,\ e\notin G}(-1)^{e(G)},$$
$$q(n)=|\mathcal Q_n|,\qquad q_e(n)=\#\{G\in\mathcal Q_n:e\notin G\}.$$
Then $c_E=-(-1)^MQ(n)$ and $c_{E\setminus\{e\}}=-(-1)^{M-1}Q_e(n)$; modulo $2$, $c_E\equiv q(n)$ and $c_{E\setminus\{e\}}\equiv q_e(n)$ (as $2^M$ and $2^{M-1}$ are even for $n\ge3$).

*Item 1.* $\mathcal Q$ is preimage-closed with $K_2\in\mathcal Q\not\ni K_3$, so by Corollary A, $q(n)$ is odd iff $n\not\equiv2\pmod3$. For $q_e$, let $n\ge4$ and let $\tau$ swap the labels $n-1$ and $n$; it preserves $\mathcal Q_n$ and the condition $e\notin G$, so by Lemma 1 (with $p=2$) $q_e(n)$ is congruent mod $2$ to the number of $\tau$-fixed $G\in\mathcal Q_n$ with $e\notin G$. If $n-1,n$ are non-adjacent in a fixed $G$, they are twins; $G\mapsto G-n$ is a bijection onto all graphs on $[n-1]$, preserving $e\notin G$ and, by Lemma 2, membership in $\mathcal Q$: these contribute $q_e(n-1)$. If they are adjacent, they have no common neighbour ($\mathcal Q$ is triangle-free), so $G=H\sqcup K_2$ with $H$ a graph on $[n-2]\ni1,2$ and $e\notin H$. Here $H\sqcup K_2\in\mathcal Q$ iff $H\in\mathcal Q$: if $H$ has an edge then $H\sqcup K_2\leftrightarrow H$, and if $H$ is edgeless both $H\leftrightarrow K_1$ and $H\sqcup K_2\leftrightarrow K_2$ lie in $\mathcal Q$. These contribute $q_e(n-2)$. So $q_e(n)\equiv q_e(n-1)+q_e(n-2)\pmod2$ for $n\ge4$, with $q_e(2)=1$ (the graph $E_2$) and $q_e(3)=4$ (all four graphs on $[3]$ without the edge $12$ are bipartite). The parities from $n=2$ on are $1,0,1,1,0,1,\dots$, so $q_e(n)$ is odd iff $n\not\equiv0\pmod 3$. Therefore $c_E$ is odd for $n\not\equiv2$, and for $n\equiv2\pmod3$, $c_E$ is even while $c_{E\setminus\{e\}}$ is odd. This proves item 1.

*$Q$ modulo $3$.* $\mathcal Q$ has no odd cycle of length $\le3$, so Corollary 4 with $p=3$ gives $Q(n)\equiv Q(n-2)\pmod 3$ for $n\ge3$. Since $Q(1)=1$ and $Q(2)=1-1=0$ ($E_2$ and $K_2$), $Q(n)\equiv1$ for odd $n$ and $Q(n)\equiv0$ for even $n$.

*$Q_e$ modulo $3$.* Let $n\ge5$ and let $\sigma$ rotate the labels $n-2,n-1,n$; they avoid $1,2$, so $\sigma$ preserves the set of graphs with $e\notin G$. By Lemma 1, $Q_e(n)$ is congruent mod $3$ to the signed sum over the $\sigma$-fixed members, which by Lemma 3 have the form $H\oplus_T\Gamma_S$ with $H$ on $[n-3]\ni1,2$. If $S\ne\varnothing$ then $S=\{1,2\}$ and $\Gamma_S=K_3$, impossible in $\mathcal Q$. If $S=\varnothing$, folding the three rotated twins (Lemma 2), exactly as in the proof of Theorem 1, is a bijection onto the graphs on $[n-2]$, preserves membership in $\mathcal Q$, the condition $e\notin G$ and the parity of the number of edges. Hence $Q_e(n)\equiv Q_e(n-2)\pmod 3$.

For $n=4$: a graph on $4$ vertices is in $\mathcal Q$ iff it is triangle-free, because triangle-free graphs on $4$ vertices are bipartite. The graphs avoiding $e=\{1,2\}$ are the subsets of the $5$ edges of $K_4-e$, which contains exactly the triangles $134$ and $234$, sharing the edge $34$. The full signed sum over subsets of $5$ edges is $0$; the subsets containing a given triangle sum to $(-1)^3(1-1)^2=0$; the single subset containing both triangles contributes $(-1)^5=-1$. By inclusion–exclusion the subsets containing a triangle sum to $0+0-(-1)=1$, so $Q_e(4)=0-1=-1$. Hence $Q_e(n)\equiv-1\pmod3$ for all even $n\ge4$.

*Item 2.* For odd $n$, $c_E=-(-1)^MQ(n)\equiv(-1)^{M+1}\not\equiv0\pmod3$. For even $n$, $c_E\equiv0$ and $c_{E\setminus\{e\}}=-(-1)^{M-1}Q_e(n)\equiv(-1)^{M-1}\pmod3$; for $n=2k$, $M=k(2k-1)\equiv k\pmod 2$, so $(-1)^{M-1}=(-1)^{(n-2)/2}$.

*Item 3.* If $n\not\equiv2\pmod3$ then $c_E$ is odd; if $n$ is odd then $c_E\not\equiv0\pmod 3$. Either way $c_E\neq0$. The integers $n$ with $n\equiv2\pmod3$ and $n$ even are exactly those with $n\equiv2\pmod 6$.

*Item 4.* If $B\subseteq B'$ then the identity map is a homomorphism $B\to B'$, so $f$ is increasing by (H1) and $D_n(P)=\{B:f(B)=0\}$ is a simplicial complex (containing $\varnothing$, as $E_n\in\mathcal Q$). Its reduced Euler characteristic is $\tilde\chi=\sum_{B\in D_n(P)}(-1)^{|B|-1}=-Q(n)=(-1)^Mc_E$. It is nonzero for $n\not\equiv2\pmod 6$ by item 3, and since $\tilde\chi=\sum_i(-1)^i\dim_{\mathbb F}\tilde H_i(D_n(P);\mathbb F)$ for every field $\mathbb F$, some reduced homology group is nonzero. For odd $n$, $\tilde\chi=-Q(n)\equiv-1\pmod 3$. ∎

*Remark.* For the single property "non-bipartite" ($\mathcal Q_n$ = bipartite graphs), $Q(n)$ is the signed count of labelled bipartite graphs, and the signed form of the identity used in Corollary 5 of [Congruences](Congruences.md) (a signed sum over the edge sets between two colour classes vanishes unless one class is empty) shows that its exponential generating function is $\sqrt{2e^x-1}$. For this one property the nonvanishing of the top coefficient can therefore be studied directly, and the interpretation of such signed counts as Euler characteristics of complexes of bipartite graphs is known. Theorem 11 concerns all threshold-three properties at once.
