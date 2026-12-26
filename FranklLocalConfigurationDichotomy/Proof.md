# Local configurations and Frankl's conjecture: proofs

All families are finite families of finite sets. $F$ is *union-closed* if $A\cup B\in F$ for $A,B\in F$. We always assume $\varnothing\in F\neq\{\varnothing\}$; adjoining $\varnothing$ only lowers frequencies. Write $m=|F|$, let $f_x$ be the number of members containing $x$, and call $f_x/m$ the *frequency* of $x$. A point is *abundant* if $f_x\ge m/2$. Let $c$ be the infimum of $\max_xf_x/m$ over all such $F$. Frankl's conjecture says that an abundant point always exists. It is known that $c\ge\psi=\frac{3-\sqrt5}2=0.3819\ldots$

For a finite set $P$ and a set $Z$ disjoint from $P$, the *fibre* of $F$ over $Z$ is $F^Z=\{B\subseteq P:B\cup Z\in F\}$. For families $\mathcal K,\mathcal L$ put $\mathcal K\vee\mathcal L=\{K\cup L\}$. For a family $\mathcal B$ let $\mathcal B(i)$ be the set of its members containing $i$.

## 1. The construction

**Data.** Let $P$ be a finite nonempty set and $\mathcal A\subseteq2^P$ union-closed with $\varnothing\in\mathcal A$ (here $\mathcal A=\{\varnothing\}$ is allowed). Let $\mathcal T\subseteq2^P$ be nonempty and union-closed with $\mathcal A\vee\mathcal T\subseteq\mathcal T$. Let $\mathcal B_1,\dots,\mathcal B_J$ be nonempty union-closed subfamilies of $\mathcal T$, repetitions allowed, with $\mathcal A\vee\mathcal B_j\subseteq\mathcal B_j$ for all $j$. Put
$$v=\max_{i\in P}\frac{\sum_j|\mathcal B_j(i)|}{\sum_j|\mathcal B_j|}.$$

> **Theorem 1.** Let $G$ be a union-closed family with $\varnothing\in G\ne\{\varnothing\}$ and largest frequency $\gamma$. For every $\eta>0$ and every $K$ there is a union-closed family $F$ such that
>
> 1. the fibre of $F$ over $\varnothing$ is $\mathcal A$, and every other fibre over a set disjoint from $P$ is empty, or one of the $\mathcal B_j$, or $\mathcal T$;
> 2. every member of $F$ not in $\mathcal A$ has more than $K$ elements;
> 3. every point has frequency at most $\max(\gamma,v)+\eta$. More precisely, each $i\in P$ has frequency within $\eta$ of $\sum_j|\mathcal B_j(i)|/\sum_j|\mathcal B_j|$, and every other point has frequency at most $\gamma+\eta$.

*Proof.* Let $G^r$ be the family of all unions of one member from each of $r$ disjoint copies of $G$. Fix $\delta_0\in(0,1)$. For uniform $Y\in G^r$ the size $|Y|$ is a sum of $r$ independent copies of a bounded nonconstant variable. By the central limit theorem there are thresholds $\theta_r\to\infty$ such that $U=\{Y\in G^r:|Y|\ge\theta_r\}$ has proportion $\delta=\delta_r\to\delta_0$ in $G^r$. If $Y\in U$ and $Y'\in G^r$, then $Y\cup Y'\in U$.

Let $H$ be the family of unions $X=X_1\cup\dots\cup X_J$, where $X_1,\dots,X_J$ are members of $J$ disjoint copies of $G^r$, on points outside $P$. Put $I(X)=\{j:X_j\in U\}$. Then
$$I(X\cup X')\supseteq I(X)\cup I(X').\tag{1}$$
For large $r$ we have $\theta_r>0$, so $I(\varnothing)=\varnothing$. Define
$$\mathcal B_X=\begin{cases}\mathcal A&X=\varnothing,\\ \varnothing\ \text{(no sets)}&X\ne\varnothing,\ I(X)=\varnothing,\\ \mathcal B_j&I(X)=\{j\},\\ \mathcal T&|I(X)|\ge2,\end{cases}\qquad F=\{B\cup X:X\in H,\ B\in\mathcal B_X\}.$$

*$F$ is union-closed.* We need $\mathcal B_X\vee\mathcal B_{X'}\subseteq\mathcal B_{X\cup X'}$. If one of the two families has no sets, this is trivial. If $X=\varnothing$, it says $\mathcal A\vee\mathcal B_{X'}\subseteq\mathcal B_{X'}$, which holds in each case. Otherwise $I(X)$ and $I(X')$ are nonempty. If $|I(X\cup X')|\ge2$, the right side is $\mathcal T$, which contains $\mathcal B_X\vee\mathcal B_{X'}$ since $\mathcal T$ is union-closed. If $I(X\cup X')=\{j\}$, then $I(X)=I(X')=\{j\}$ by (1), and $\mathcal B_j\vee\mathcal B_j\subseteq\mathcal B_j$.

*Items 1 and 2* are clear: members outside $\mathcal A$ have $|X|\ge\theta_r$.

*Points of $P$.* Let $N=|H|$ and $\pi=\Pr(|I(X)|\ge2)$ for uniform $X\in H$, so $\pi\le\binom J2\delta^2$. Then
$$m=|\mathcal A|+N\Bigl[\delta(1-\delta)^{J-1}\sum_j|\mathcal B_j|+\pi|\mathcal T|\Bigr],\qquad
f_i=|\mathcal A(i)|+N\Bigl[\delta(1-\delta)^{J-1}\sum_j|\mathcal B_j(i)|+\pi|\mathcal T(i)|\Bigr].$$
Let first $r\to\infty$ and then $\delta_0\to0$. Since $N\to\infty$ and $\pi/\delta\to0$, the ratio $f_i/m$ tends to $\sum_j|\mathcal B_j(i)|/\sum_j|\mathcal B_j|$.

*Other points.* Let $x$ lie in the part of $X_l$. For $S\subseteq[J]$, among the $X$ with $I(X)=S$ the proportion containing $x$ is the proportion $d'_x$ in $U$ if $l\in S$, and the proportion $d''_x$ in $G^r\setminus U$ if not. No member of $\mathcal A$ contains $x$. So $f_x/m\le\max(d'_x,d''_x)$. Let $E$ be $U$ or its complement and $\varepsilon$ its proportion in $G^r$. The uniform law on $E$ has relative entropy $\log(1/\varepsilon)$ with respect to the uniform law on $G^r$, which is a product of $r$ equal laws. Relative entropy with respect to a product law is superadditive over the factors, and $E$ is invariant under permuting the $r$ copies. So each of the $r$ marginals has relative entropy at most $\frac1r\log(1/\varepsilon)$, and Pinsker's inequality gives
$$\max(d'_x,d''_x)\le\gamma+\sqrt{\frac{\log(1/\varepsilon_0)}{2r}},\qquad\varepsilon_0=\min(\delta,1-\delta).$$
For fixed $\delta_0$ this tends to $\gamma$ as $r\to\infty$. So choose $\delta_0$ small, then $r$ large. $\square$

The idea of using a symmetric up-set of a power, with the entropy estimate, is from [FranklThreePointTransversals](../FranklThreePointTransversals/README.md). New here are the empty fibres and the several independent switches $X_j\in U$, which make the fibres over $P$ arbitrary. Prescribing the fibres and filling up with $2^P$ is Poonen's method for showing that a configuration is not Frankl-complete. In his construction the points outside $P$ may be abundant; here they are as rare as in $G$.

## 2. The dichotomy for contained configurations

Let $\mathcal A$ be a finite family of finite sets with $P=\bigcup\mathcal A\ne\varnothing$. Following Vaughan and Poonen, $\mathcal A$ is *Frankl-complete* (FC) if every union-closed $F\supseteq\mathcal A$ has an abundant point in $P$. Define
$$\kappa(\mathcal A)=\inf_{F\supseteq\mathcal A}\ \max_{i\in P}\frac{f_i}m,\qquad c(\mathcal A)=\inf_{F\supseteq\mathcal A}\ \max_x\frac{f_x}m ,$$
over union-closed $F$ containing $\mathcal A$ and $\varnothing$. The first quantity looks only at points of $P$; it is the value of a finite linear program (Poonen).

> **Theorem 2.** $c(\mathcal A)=\max(c,\kappa(\mathcal A))$ for every $\mathcal A$.

> **Theorem 3 (dichotomy).** If $\mathcal A$ is not Frankl-complete, then Frankl's conjecture for the families containing $\mathcal A$ implies Frankl's conjecture for all families. This remains true if one considers only families whose members with at most $K$ elements are exactly the unions of members of $\mathcal A$ (with $\varnothing$) having at most $K$ elements, for any fixed $K$.

*Proof.* We may replace $\mathcal A$ by the family of all unions of its members, including $\varnothing$: a union-closed family containing $\varnothing$ contains one iff it contains the other. Let $F_0\supseteq\mathcal A$ be union-closed with $\varnothing\in F_0$. Let $\mathcal B_1,\dots,\mathcal B_J$ be its nonempty fibres $F_0^Z$, one for each $Z\in\{A\setminus P:A\in F_0\}$. Each is union-closed, and $\mathcal A\vee F_0^Z\subseteq F_0^Z$ because $A\cup(B\cup Z)=(A\cup B)\cup Z$ for $A\subseteq P$. Moreover $\sum_j|\mathcal B_j|=|F_0|$ and $\sum_j|\mathcal B_j(i)|$ is the degree of $i$ in $F_0$. So the number $v$ of Section 1 is the largest frequency in $F_0$ of a point of $P$. Apply Theorem 1 with $\mathcal T=2^P$. The family $F$ contains $\mathcal A$, and its largest frequency is at most $\max(\gamma,v)+\eta$.

*Theorem 2.* The inequality $\ge$ is clear. For $\le$ let $\gamma\to c$, $v\to\kappa(\mathcal A)$ and $\eta\to0$.

*Theorem 3.* If $\mathcal A$ is not FC, there is an $F_0$ with $v<\frac12$. If Frankl's conjecture fails, there is a $G$ with $\gamma<\frac12$. Take $\eta$ with $\max(\gamma,v)+\eta<\frac12$. The family $F$ contains $\mathcal A$ and has no abundant point. The last assertion is item 2 of Theorem 1. $\square$

So a configuration either settles all families containing it by a point of its own, or restricting to families containing it does not make the conjecture weaker.

**Positive density.** Let $\mathcal A$ be not FC and $\varepsilon_n\to0$. If Frankl's conjecture holds for all large $n$ and all families on $n$ points which contain $\mathcal A$ and have at least $\varepsilon_n2^n$ members, then it holds in general. Indeed, let $F\supseteq\mathcal A$ be a counterexample from Theorem 3 on $n_0$ points and $R$ a set of new points. Bai's padded family $\{\varnothing\}\cup\{S\cup T:\varnothing\ne S\in F,\ T\subseteq R\}$ is a counterexample of density greater than $(m-1)/2^{n_0}$ (Bai, Section 11.1). It contains $F$, hence $\mathcal A$. $\square$

**Restricted fibres.** Pulaj and Wood consider a set $\mathfrak B\ni\mathcal A$ of union-closed families $\mathcal B\subseteq2^P$ with $\mathcal A\vee\mathcal B=\mathcal B$, and the class of all union-closed $F\supseteq\mathcal A$ whose fibres over $P$ are empty, or $2^P$, or in $\mathfrak B$. Their Theorem 5.1 characterises when every such $F$ has an abundant point in $P$. If this is not so, there is an $F_0$ in the class whose points in $P$ are all rare, and the $F$ constructed above from $F_0$ is again in the class. (Its fibres are $\mathcal A$, $2^P$ and fibres of $F_0$.) So the dichotomy holds for each of their classes too.

## 3. One small member

A member with one or two elements contains an abundant point; this is classical. It is also classical that a member with three elements need not (Sarvate and Renaud; Poonen). For $k\ge1$ let $\kappa_k=\kappa(\{[k]\})$, and let $c_k=c(\{[k]\})$ be the best constant for families with a $k$-element member.

> **Corollary 4.** For every $k\ge3$, Frankl's conjecture is equivalent to its case for families having a $k$-element member.

> **Proposition 5.** (a) $\kappa_k=\frac1k\min_{\mathcal B}\frac1{|\mathcal B|}\sum_{B\in\mathcal B}|B|$, over union-closed $\mathcal B\subseteq2^{[k]}$ with $[k]\in\mathcal B$.
> (b) $\kappa_3=\frac49$, $\kappa_4=\frac25$, and $\kappa_k\le\frac{k+4}{5k}\le\frac9{25}$ for $k\ge5$.
> (c) $c_3=\max(c,\frac49)$, $c_4=\max(c,\frac25)$, and $c_k=c$ for all $k\ge5$.

*Proof.* (a) Let $\mu$ be the minimum on the right, without the factor $1/k$. Let $F\ni[k]$ be union-closed. Each nonempty fibre $\mathcal B$ over $[k]$ contains $[k]$, so $\sum_{i\le k}f_i=\sum_Z\sum_{B\in F^Z}|B|\ge\mu m$, and some $i\le k$ has frequency at least $\mu/k$. Conversely let $\mathcal B$ attain $\mu$, and let $\mathcal B_1,\dots,\mathcal B_{k!}$ be its images under all permutations of $[k]$. All points of $[k]$ have the same frequency $v=\mu/k$ in this list. Theorem 1 with $\mathcal A=\{\varnothing,[k]\}$ and $\mathcal T=2^{[k]}$, applied to $G=\{\varnothing,\{x\}\}$, gives families $F\ni[k]$ in which all points of $[k]$ have frequency at most $\mu/k+\eta$.

(b) The family $\{\varnothing,\{1\},\{2\},\{1,2\},[k]\}$ has average size $(k+4)/5$. This is $\frac85$ for $k=4$, and $\frac{k+4}{5k}\le\frac9{25}$ for $k\ge5$. The family $\{\varnothing,\{1\},[3]\}$ has average size $\frac43$. It remains to prove the lower bounds for $k=3$ and $k=4$. Let $s$ be the number of singletons in $\mathcal B$. By union-closure $\mathcal B$ contains all $\binom s2$ pairs and all $\binom s3$ triples formed from them.

For $k=3$ the terms $|B|-\frac43$ are $-\frac43,-\frac13,\frac23,\frac53$ for $|B|=0,1,2,3$. Counting $\varnothing$, the singletons, the forced pairs and $[3]$, their sum is at least $\frac13-\frac s3+\frac23\binom s2$. This is $\frac13,0,\frac13,\frac43$ for $s=0,1,2,3$. Members not counted contribute positive terms.

For $k=4$ the terms $|B|-\frac85$ are $-\frac85,-\frac35,\frac25,\frac75,\frac{12}5$ for $|B|=0,\dots,4$. The sum is at least $\frac45-\frac{3s}5+\frac25\binom s2$. This is $\frac45,\frac15,0,\frac15,\frac45$ for $s=0,\dots,4$. Again the other members contribute positive terms.

(c) Theorem 2, with $c\ge\psi>\frac9{25}$ for $k\ge5$. $\square$

Corollary 4 follows from Theorem 3, since $\kappa_k<\frac12$ for $k\ge3$. If the bound $c\ge0.4043$ claimed in Hexagon 2612.04815 (computer-assisted, not checked here) is right, then also $c_4=c$.

## 4. Fractional transversals

A *fractional transversal* of $F$ is a function $w\ge0$ on the points with $w(A)=\sum_{x\in A}w(x)\ge1$ for every nonempty $A\in F$. Let $\tau^*(F)$ be the least total weight of one, so $\tau^*\le\tau$, the least size of a transversal.

> **Theorem 6.** (a) If $\tau^*(F)\le2$, then $F$ has an abundant point.
> (b) For every $t>2$, Frankl's conjecture is equivalent to its case for families with $\tau^*(F)\le t$.
> (c) For $t>2$ let $c^*_t$ be the infimum of $\max_xf_x/m$ over families with $\tau^*(F)\le t$. Then $c\le c^*_t\le\max(c,1/t)$. In particular $c^*_t=c$ for $t\ge\frac{3+\sqrt5}2=2.618\ldots$

*Proof.* (a) Let $w$ be a fractional transversal of total weight at most 2, and suppose $f_x\le\frac{m-1}2$ for all $x$. Then
$$m-1\le\sum_{\varnothing\ne A\in F}w(A)=\sum_xw(x)f_x\le w(V)\,\frac{m-1}2\le m-1,\qquad V=\bigcup F.$$
So equality holds throughout. The first equality gives $w(A)=1$ for every nonempty $A\in F$, in particular $w(V)=1$. The third gives $w(V)=2$. This is a contradiction.

(b), (c) Choose integers $1\le s<k$ with $\frac1t\le\frac sk<\frac12$. Let $P=[k]$, $\mathcal A=\{\varnothing\}$, let $\mathcal T$ be the family of all subsets of $P$ with at least $s$ elements, and let the $\mathcal B_j$ be the one-member families $\{S\}$, for all $s$-subsets $S$ of $P$. The conditions of Section 1 hold, and $v=\frac sk$. In the family $F$ of Theorem 1, every nonempty member meets $P$ in at least $s$ points. So the weight $\frac1s$ on each point of $P$ is a fractional transversal and $\tau^*(F)\le\frac ks\le t$. All frequencies are at most $\max(\gamma,\frac sk)+\eta$. This gives (b), by taking $\gamma<\frac12$, and (c), by letting $\gamma\to c$ and $\frac sk\to\frac1t$. If $t\ge\frac{3+\sqrt5}2=\psi^{-1}$, then $\frac1t\le\psi\le c$. $\square$

> **Corollary 7.** Let $1\le s\le k$. Consider the families $F$ having a $k$-point set which every nonempty member meets in at least $s$ points. If $2s\ge k$, Frankl's conjecture holds for them. If $2s<k$, the conjecture for them is equivalent to the full conjecture.

The case $s=1$ is the theorem of [FranklThreePointTransversals](../FranklThreePointTransversals/README.md): transversals of size two are easy, and size three is the whole conjecture. Theorem 6 moves the threshold from the gap between 2 and 3 to the single number 2.

*Interpretation.* By linear programming duality, $\tau^*(F)\le2$ says that there is a probability law $q$ on the points with $q(A)\ge\frac12$ for *every* nonempty member. So the simplest averaging argument, with one law that works for each member separately, stops exactly where the general conjecture begins.

## 5. Sparse families with a three-point transversal

For $C>2$ let $(\mathrm S_C)$ be the statement that every separating family with $m\le Cn$ and $m$ large has an abundant point, where $n$ is the number of points. [FranklSparseSeparatingFamilies](../FranklSparseSeparatingFamilies/Proof.md) proves $(\mathrm S_C)$ for $C<\rho=\frac{2(1-c)}{1-2c}$, and shows that it fails for $C>\rho$. The failure persists for smallest transversals of size three.

> **Proposition 8.** If $c<\frac12$ and $C>\rho$, then there are arbitrarily large separating union-closed families with $m\le Cn$, without abundant points, whose smallest transversal has three points.

*Proof.* Theorem 1 with $P=\{1,2,3\}$, $\mathcal A=\{\varnothing\}$, $\mathcal T=2^P\setminus\{\varnothing\}$ and $\mathcal B_j=\{\{j\}\}$ gives families $F$ with the transversal $P$ and largest frequency $p$ as close to $\max(c,\frac13)=c$ as we like. Since $1+\frac1{1-2p}$ is continuous in $p$ and equals $\rho$ at $p=c$, there is $p_0\in(c,\frac12)$ with $1+\frac1{1-2p_0}<C$. We take $p\le p_0$, and the number $N$ of members as large as we like. Keep one point of each class of points with equal columns. This changes neither $N$, nor $p$, nor the least size of a transversal. Let $U$ be the union of $F$. Add points $y_1,\dots,y_s$ and members $U\cup\{y_1,\dots,y_i\}$ for $1\le i\le s$, where $s$ is the largest integer with $s<(1-2p)N$. As in the proof quoted, the new family is union-closed and separating and has no abundant point, and $\frac mn\le\frac{N+s}s<C$ for large $N$. The three-point transversal still meets all nonempty members. There is no transversal of size at most two, because such families have an abundant point. $\square$

## 6. What this does and does not say

* The theorems are reductions. They show that some natural restrictions of the conjecture are not weaker than the conjecture. They do not bring a proof nearer in any restricted class, except Theorem 6(a).
* Frankl-complete configurations are still useful in a minimal counterexample, or together with other hypotheses. Theorem 3 concerns the assumption "$F$ contains $\mathcal A$" taken alone.
* The construction uses large powers of $G$. It says nothing about bounded breadth, bounded generator degree, or a bounded number of points.

## References

* X. Bai, *The union-closed sets conjecture for dense families*, preprint, 22 December 2026, doi:10.5281/zenodo.25519906.
* B. Poonen, *Union-closed families*, J. Combin. Theory Ser. A 59 (1992), 253–268.
* J. Pulaj, K. Wood, *Local configurations in union-closed families*, Exp. Math. 34 (2025), arXiv:2301.01331.
* D. G. Sarvate, J.-C. Renaud, *On the union-closed sets conjecture*, Ars Combin. 27 (1989), 149–154 (members of size one and two); *Improved bounds for the union-closed sets conjecture*, Ars Combin. 29 (1990) (a three-element member without abundant points). Cited after H. Bruhn, O. Schaudt, *The journey of the union-closed sets conjecture*, arXiv:1309.3297.
* T. P. Vaughan, *Families implying the Frankl conjecture*, European J. Combin. 23 (2002), 851–860.
* For $c\ge\frac{3-\sqrt5}2$: R. Alweiss, B. Huang, M. Sellke, arXiv:2211.11731; Z. Chase, S. Lovett, arXiv:2211.11689; L. Pebody, arXiv:2211.13139; W. Sawin, arXiv:2211.11504.
