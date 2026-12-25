# Frankl's conjecture for families that are dense relative to their number of generators

**Status:** written proof, by hand, not independently audited; no earlier version of Theorems 1 and 3 was found in the sources listed in Section 6, most of which were read only in part. Frankl's union-closed sets conjecture remains **open**.

## 1. Statements

Let $B_1,\dots,B_k$ be distinct nonempty finite sets and let $\mathcal F$ be the family of all their unions, including the empty union $\emptyset$. Put $m=|\mathcal F|\le 2^k$ and
$$L=k-\log_2 m\ \ge 0 .$$
Every finite union-closed family containing $\emptyset$ arises this way, for example from its basis sets. If a union-closed family does not contain $\emptyset$, adding $\emptyset$ increases $m$ and does not increase any frequency, so an element lying in at least half of the enlarged family lies in at least half of the original one. An element is *abundant* if it lies in at least half of the members.

The known dense results compare $m$ with $2^n$, where $n$ is the number of **elements**. Here $m$ is compared with $2^k$, where $k$ is the number of **generators**. The two are dual to each other, and neither implies the other.

> **Theorem 1.** (a) An element that lies in at least $L+1$ of the generators is abundant.
> (b) If $m\ge 2^{k-1}$, there is an abundant element.

> **Theorem 2.** Suppose $r$ of the $k$ generators are pairwise disjoint, and let $s=k-r$. If $s=0$, or if $s\ge1$ and $r\ge s^3\,4^{\,s-1}$, there is an abundant element.

In particular (the case $s=1$), Frankl's conjecture holds whenever all generators but one are pairwise disjoint. This case is not new: there the disjoint generators generate at least half of the members, and [UnionStability](../UnionStability/Structure.md) already covers disjoint members that generate at least two fifths of the family. For $s\ge2$ the disjoint generators may generate only a proportion $2^{-s}$ of the family, which that result does not cover.

> **Theorem 3.** If $m\ \ge\ 2^{0.7}\,k^{-1/20}\cdot 2^k$, there is an abundant element.

So Frankl's conjecture holds for every density $\delta>0$ relative to $2^k$ once $k\ge k_0(\delta)=2^{14}\delta^{-20}$. The proof also gives a structural statement about possible counterexamples.

> **Corollary 4.** Let $\mathcal F\ni\emptyset$ be a counterexample with $k$ generators and $m=2^{k-L}$. Then $L>1$, every element lies in fewer than $L+1$ generators, and all but $s\le 9.64\,L$ of the generators are pairwise disjoint, where $s\ge 1$ and $k<s+s^3 4^{s-1}$.

## 2. Coding by generators

Let $X=\bigcup B_i$. For $x\in X$ let $T_x=\{i\in[k]:x\in B_i\}\ne\emptyset$. For $S\in\mathcal F$ let
$$G(S)=\{i\in[k]:B_i\not\subseteq S\},\qquad \mathcal G=\{G(S):S\in\mathcal F\}\subseteq 2^{[k]}.$$

**Lemma 5.** The map $S\mapsto G(S)$ is injective, $\mathcal G=\{\bigcup_{x\in Y}T_x:Y\subseteq X\}$, and for $x\in X$, $S\in\mathcal F$:
$$x\notin S\iff T_x\subseteq G(S).$$

*Proof.* $S$ is the union of the $B_i$ with $i\notin G(S)$, so the map is injective. If $x\notin S$, every $B_i\ni x$ has $B_i\not\subseteq S$, so $T_x\subseteq G(S)$. If $x\in S$, some $B_i\subseteq S$ contains $x$, and $i\in T_x\setminus G(S)$. Next, $G(S)=\bigcup_{x\in X\setminus S}T_x$, because $B_i\not\subseteq S$ iff $B_i$ contains some $x\notin S$. Conversely, given $Y\subseteq X$, let $S$ be the union of all generators disjoint from $Y$. A generator disjoint from $Y$ is contained in $S$; one that meets $Y$ is not, since $S\cap Y=\emptyset$. So $G(S)=\{i:B_i\cap Y\neq\emptyset\}=\bigcup_{x\in Y}T_x$. $\square$

So $x$ is abundant iff at most half of the members $G$ of $\mathcal G$ contain $T_x$. We write $\Pr$ for the uniform measure on $\mathcal G$.

**Proof of Theorem 1.** At most $2^{k-|T_x|}$ subsets of $[k]$ contain $T_x$. If $|T_x|\ge L+1$ this is at most $2^{k-L-1}=m/2$, which gives (a). For (b), $L\le1$. If some $|T_x|\ge2\ge L+1$, use (a). Otherwise the generators are pairwise disjoint, $\mathcal G=2^{[k]}$, and every element is in exactly half of the members. $\square$

## 3. Proof of Theorem 2

If $s=0$ then $\mathcal G=2^{[k]}$ as above. Let $s\ge1$. Let $J\subseteq[k]$ be the index set of the $r$ disjoint generators and $N=[k]\setminus J$, so $|N|=s$. Disjointness says $|T_x\cap J|\le1$ for all $x$.

### 3.1 Fibres

For $j\in J$ let $\tau_j=\{T_x\setminus\{j\}:x\in B_j\}$, a nonempty family of subsets of $N$, and let $e_j$ be the family of unions of nonempty subfamilies of $\tau_j$. For $K\subseteq J$ let
$$\mathcal E_K=\{E\subseteq N:K\cup E\in\mathcal G\}.$$
By Lemma 5, $\mathcal E_\emptyset$ is the family of unions of the $T_x$ with $T_x\subseteq N$; it is union-closed and contains $\emptyset$. For $K\subseteq J$ and $j\in J\setminus K$,
$$\mathcal E_{K\cup j}=\{E\cup U:E\in\mathcal E_K,\ U\in e_j\}. \tag{1}$$
Indeed a member $K\cup E$ of $\mathcal G$ is a union of sets $T_x$ in which each $j\in K$ is covered by at least one $T_x$, $x\in B_j$, and each $T_x$ covers at most one element of $J$. All $\mathcal E_K$ are nonempty and union-closed.

Put $I_j=\bigcap\tau_j=\bigcap e_j$, $V_j=\bigcup\tau_j$ and $I_K=\bigcup_{i\in K}I_i$. Then
$$\bigcap\mathcal E_K=I_K. \tag{2}$$
"$\supseteq$" is clear. If $v\notin I_K$, choose for each $i\in K$ a member of $\tau_i$ that misses $v$, and take their union (with $\emptyset\in\mathcal E_\emptyset$); it lies in $\mathcal E_K$ and misses $v$.

### 3.2 The quantity to bound

Let $j\in J$, $x\in B_j$, $R=T_x\setminus\{j\}$. The number of $G\in\mathcal G$ that do not contain $T_x$ minus the number that do is
$$D_x=\sum_{K\subseteq J\setminus j}\Bigl(|\mathcal E_K|-|\mathcal E_{K\cup j}|+2\,\#\{E\in\mathcal E_{K\cup j}:E\not\supseteq R\}\Bigr), \tag{3}$$
because $T_x\subseteq K'\cup E$ iff $j\in K'$ and $R\subseteq E$. We need some $x$ with $D_x\ge0$.

**Trivial case.** If $V_j=I_j$ for some $j\in J$, then $\tau_j=\{I_j\}$, and by (1) $\mathcal E_{K\cup j}$ is the image of $\mathcal E_K$ under $E\mapsto E\cup I_j$. Every term of (3) is then nonnegative, so any $x\in B_j$ is abundant. From now on **$V_j\ne I_j$ for all $j\in J$**.

For $v\in N$ let $Q_v=\{i\in J:v\in I_i\}$ and let $C_v$ be the cube of all $K\subseteq J\setminus Q_v$. For each $j$ choose $v_j\in V_j\setminus I_j$ with $|Q_{v_j}|$ minimal, and choose $x_j\in B_j$ with $v_j\in T_{x_j}$. Note $j\notin Q_v$ for $v\in V_j\setminus I_j$.

**Gain.** Let $K\in C_{v_j}$, $j\notin K$. Then $v_j\notin I_K\cup I_j=I_{K\cup j}$, so by (2) some $E\in\mathcal E_{K\cup j}$ misses $v_j\in T_{x_j}\setminus\{j\}$. The last term in (3) is at least $2$. There are $2^{r-1-|Q_{v_j}|}$ such $K$, so the total gain in $D_{x_j}$ is at least $2^{\,r-|Q_{v_j}|}$.

**Where losses occur.** Suppose $j\notin K$ and $K\cap Q_v\neq\emptyset$ for **every** $v\in V_j\setminus I_j$. Then $V_j\setminus I_j\subseteq I_K$, which is contained in every $E\in\mathcal E_K$. Every $U\in e_j$ satisfies $I_j\subseteq U\subseteq V_j$, so $E\cup U=E\cup I_j$, and hence $|\mathcal E_{K\cup j}|\le|\mathcal E_K|$. So the difference $|\mathcal E_{K\cup j}|-|\mathcal E_K|$ can be positive only if $K\in C_v$ for some $v\in V_j\setminus I_j$. For such $v$ we have $|Q_v|\ge|Q_{v_j}|$.

**Size of losses.** We use $|\mathcal E_{K\cup j}|-|\mathcal E_K|\le\#\{Z\subseteq N:Z\in\mathcal E_{K\cup j}\setminus\mathcal E_K\}$. For $Z\subseteq N$ define
$$\mathcal U_Z=\{K\subseteq J:\ Z\in\mathcal E_K,\ \text{or no member of }\mathcal E_K\text{ is a subset of }Z\}.$$

*$\mathcal U_Z$ is an up-set.* Let $K\in\mathcal U_Z$, $j\notin K$. If no member of $\mathcal E_K$ is a subset of $Z$, the same holds for $\mathcal E_{K\cup j}$ by (1). If $Z\in\mathcal E_K$ and some $U\in e_j$ has $U\subseteq Z$, then $Z=Z\cup U\in\mathcal E_{K\cup j}$. If $Z\in\mathcal E_K$ and no $U\in e_j$ is a subset of $Z$, then no member of $\mathcal E_{K\cup j}$ is a subset of $Z$.

*If $Z\in\mathcal E_{K\cup j}\setminus\mathcal E_K$, then $K\notin\mathcal U_Z$ and $K\cup j\in\mathcal U_Z$.* Indeed $Z=E\cup U$ with $E\in\mathcal E_K$, $E\subseteq Z$.

So losses are counted by boundary edges of $2^s$ up-sets. We use the following standard fact.

**Lemma 6.** Let $\mathcal U$ be an up-set in the cube $2^{Q}$, $|Q|=q$, and $A\subseteq Q$. The number of pairs $(K,K\cup j)$ with $j\in A\setminus K$, $K\notin\mathcal U$, $K\cup j\in\mathcal U$ is at most $2^{q-1}\sqrt{|A|}$.

*Proof.* Let $g=1$ on $\mathcal U$ and $-1$ off it, and $\chi_j(K)=1$ if $j\in K$, $-1$ otherwise. For an up-set, the number of such pairs in direction $j$ is $2^{q-1}\mathbb E[g\chi_j]$. Sum over $j\in A$ and use $\mathbb E[g\sum_{A}\chi_j]\le\mathbb E|\sum_A\chi_j|\le\sqrt{|A|}$. $\square$

### 3.3 Conclusion

The map $j\mapsto v_j$ takes at most $s$ values, so for some $v\in N$ the set $A=\{j\in J:v_j=v\}$ has $a=|A|\ge r/s$. Let $q=|Q_v|$. Sum (3) over the elements $x_j$, $j\in A$. The gains total at least $a\,2^{r-q}$. Losses in direction $j\in A$ occur only inside cubes $C_{v'}$ with $v'\in V_j\setminus I_j$, for which $|Q_{v'}|\ge q$ and $j\in J\setminus Q_{v'}$. By Lemma 6 applied to the up-sets $\mathcal U_Z\cap C_{v'}$ of the cube $C_{v'}$, the losses total at most
$$\sum_{v'\in N,\ |Q_{v'}|\ge q}\ \sum_{Z\subseteq N}2^{\,r-|Q_{v'}|-1}\sqrt a\ \le\ s\,2^s\,2^{\,r-q-1}\sqrt a .$$
Hence
$$\sum_{j\in A}D_{x_j}\ \ge\ 2^{r-q}\sqrt a\,\bigl(\sqrt a-s\,2^{s-1}\bigr)\ \ge 0,$$
because $a\ge r/s\ge s^2 4^{s-1}$. So $D_{x_j}\ge0$ for some $j$, and $x_j$ is abundant. $\square$

## 4. Proof of Theorem 3 and Corollary 4

Let $H$ be entropy in bits and $G$ uniform on $\mathcal G$, so $H(G)=\log_2m=k-L$. Assume there is **no** abundant element, i.e. $\Pr[T_x\subseteq G]>\frac12$ for every $x\in X$.

**Lemma 7.** If $U\subseteq[k]$, $|U|=t\ge2$ and $\Pr[U\subseteq G]>\frac12$, then $t-H(G\cap U)\ge c_0t$ with $c_0=\frac12-\frac14\log_23>0.10375$.

*Proof.* Let $p=\Pr[U\subseteq G]$. Grouping the other $2^t-1$ outcomes gives $H(G\cap U)\le h(p)+(1-p)\log_2(2^t-1)$, with $h$ the binary entropy function. This bound decreases in $p$ for $p\ge2^{-t}$, so $H(G\cap U)\le1+\frac12\log_2(2^t-1)$, and $t-H(G\cap U)\ge d_t:=t-1-\frac12\log_2(2^t-1)$. We have $d_2/2=c_0$, $d_3/3=\frac13(2-\frac12\log_27)>0.19$, and $d_t/t\ge\frac12-\frac1t\ge\frac14$ for $t\ge4$. $\square$

**Extraction.** Start with $W=\emptyset$. While some $x\in X$ has $|T_x\setminus W|\ge2$, put $U=T_x\setminus W$ and replace $W$ by $W\cup U$. This stops, with pairwise disjoint sets $U_1,\dots,U_\ell$ of size at least $2$ and union $W$. Each satisfies $\Pr[U_i\subseteq G]\ge\Pr[T_x\subseteq G]>\frac12$ for the corresponding $x$. By subadditivity and Lemma 7,
$$k-L=H(G)\le(k-|W|)+\sum_iH(G\cap U_i)\le k-c_0|W| ,$$
so $s:=|W|\le L/c_0<9.64\,L$ (if $L=0$ then $s=0$). At the end $|T_x\setminus W|\le1$ for all $x\in X$, which says exactly that the $r=k-s$ generators with index outside $W$ are pairwise disjoint.

Since there is no abundant element, Theorem 2 gives $s\ge1$ and $k-s<s^34^{s-1}$, and Theorem 1 gives $L>1$ and $|T_x|<L+1$ for all $x$. This is Corollary 4.

**Theorem 3.** Continue with the same assumption. For $s\ge1$ we have $s\le\frac34s^34^s$, so
$$k<s+s^34^{s-1}\le s^3\,4^s,\qquad \log_2k<2s+3\log_2s\le 19.28\,L+3\log_2(9.64\,L).$$
The function $3\log_2(9.64L)-0.72L$ is maximal at $L=3/(0.72\ln2)\approx6.01$, where it is less than $13.3$. So $\log_2k<20L+14$, i.e. $m=2^{k-L}<2^{k}\,2^{0.7}k^{-1/20}$. Contrapositively, $m\ge2^{0.7}k^{-1/20}2^k$ forces an abundant element. $\square$

## 5. Remarks

1. **Lattice form.** Let $\Lambda$ be a finite lattice with $k$ join-irreducible elements. Applied to the family of unions attached to $\Lambda$, Theorem 3 says: if $|\Lambda|\ge2^{0.7}k^{-1/20}2^k$, some meet-irreducible $y$ has $|{\downarrow}y|\le|\Lambda|/2$. By reversing the order: if a lattice has $k$ **meet**-irreducibles and at least $2^{0.7}k^{-1/20}2^k$ elements, it satisfies the usual lattice form of Frankl's conjecture (a join-irreducible with at most half of the lattice above it). The dense results in the literature, relative to $2^n$, concern density with respect to the number of join-irreducibles in that usual form.

2. **What the theorem says in small cases.** Theorem 3 only goes beyond Theorem 1(b) when $2^{0.7}k^{-1/20}<\frac12$, that is, when $k>2^{34}$. It is an asymptotic statement and its constants have not been optimised. Theorem 2 with $s=1$ has no size condition beyond $r\geq 1$, and $s=2$ needs $r\ge32$.

3. **Contrast with density in the number of elements.** With $n$ elements, the published range is a constant proportion of $2^n$ (Karpas below $\frac12$; $\frac{17}{48}$ in Hexagon 2612.01185). Relative to the number of generators, every fixed proportion suffices when $k$ is large. The reason is Theorem 1(a): on this side, an element that is not abundant forces a set of coordinates $T_x$ on which a uniform member has an entropy deficit bounded below.

4. **Open.**
   - Extend Theorem 1(b) to $m\ge2^{k-2}$ for all $k$. By Theorem 1(a) it suffices to treat families in which every element lies in at most two generators. These are described by a graph on $[k]$ (edges and loops are the sets $T_x$), and $\mathcal G$ is the family of vertex sets that induce no isolated loopless vertex. The question is whether some edge or loop is contained in at most half of these vertex sets. We do not know this.
   - Replace the exponential condition $r\ge s^34^{s-1}$ in Theorem 2 by a polynomial one. That would give Frankl's conjecture for $m\ge2^{k-k^{c}}$ with some $c>0$.

## 6. Credits and literature checked

Entropy subadditivity in this setting is in the spirit of Gilmer's method. Lemma 6 is the standard total-influence bound for monotone Boolean functions. The survey of Bruhn and Schaudt (*The journey of the union-closed sets conjecture*, arXiv:1309.3297) was used for the known large-family results. Karpas, *Two results on union-closed families*, arXiv:1708.01434, and Long, *Frankl's conjecture at cube density 17/48*, Hexagon 2612.01185 (abstract only), are quoted for comparison and are not used in any proof.

**Search for earlier versions.** The question was whether a bound on $m$ in terms of the number $k$ of generators was already known. The following were searched for statements about generators, basis sets, and join- or meet-irreducibles, and otherwise read only in their opening pages: the Bruhn–Schaudt survey; Bruhn–Charbit–Schaudt–Telle (arXiv:1212.4175) and Bruhn–Schaudt (arXiv:1302.7141) on the graph formulation; Bouchard (2503.00277, 2511.10608), Tian (2608.25147), Jafari (2609.11358), Das–Wu (2412.03862), Colbert (2412.18740), Carvalho–Machiavelo (2408.11213); and the Hexagon papers on the conjecture from September to December 2026, among them 2612.01184–01187, 2612.00255, 2612.04284, 2612.04927, 2612.06645, 2612.06648, 2612.06955–06957, 2612.07043 and 2610.00373. No such bound was found. Large families are measured there against $2^n$. The work of Lozin and Zamaraev on Horn functions (J. Combin. Theory Ser. A, 2024) was seen only through its abstract, and Abe's papers on the excess of a lattice were not consulted.
