# Frankl's conjecture is equivalent to its case with a three-point transversal

**Status:** informal hand proofs, for review. No result here depends on a computation. **Frankl's conjecture remains open.** No thorough search for earlier appearances was made; §§1–3 are short enough that they may be folklore.

## Results

$F$ is a finite union-closed family of finite sets with $\varnothing\in F\ne\{\varnothing\}$, $m=|F|$, and $f_x$ is the number of members containing $x$. Frankl's conjecture asks for a *Frankl point*, meaning $f_x\ge m/2$. A *transversal* is a set of points meeting every nonempty member, and $\tau(F)$ is the least size of one.

1. **Two points suffice.** If $\{a,b\}$ is a transversal, then $a$ or $b$ is a Frankl point.
2. **Three points are the general case.** Frankl's conjecture holds for all families if and only if it holds for all families with $\tau(F)=3$.
3. **The constants agree too.** Let $c$ be the infimum of $\max_x f_x/m$ over all $F$, and $c_3$ the infimum over families with $\tau(F)\le3$. Then $c_3=c$.
4. **Breadth.** The breadth of the lattice $(F,\subseteq)$ equals the VC-dimension of $F$ and is at least $\tau(F)$. With item 1 this gives a short proof of the known theorem that lattices of breadth at most two satisfy Frankl's conjecture.
5. **Transversals without Frankl points.** For each $k\ge3$ there is a family with $\tau=k$ and a $k$-point transversal containing no Frankl point. For $k=3$ there is one with 20 members and breadth three. There is also a family with $\tau=3$ whose *only* three-point transversal contains no Frankl point.

Items 1 and 2 locate a threshold: transversal number two is a theorem, and transversal number three is the whole conjecture.

## 1. Two-point transversals

Let $n_{ab}$ be the number of members containing both points. Every nonempty member contains $a$ or $b$, so $f_a+f_b=(m-1)+n_{ab}$. If $n_{ab}\ge1$ the sum is at least $m$, and one of $f_a,f_b$ is at least $m/2$. If $n_{ab}=0$, there cannot be both a member containing $a$ and a member containing $b$, since their union would contain both. So one of the points lies in all $m-1$ nonempty members, and $m-1\ge m/2$. ∎

## 2. Reduction to three-point transversals

**Construction.** Let $H$ be a union-closed family with $\varnothing\in H$, and $M=|H|$. Let $H'\subseteq H$ be *absorbing*: $X\in H'$ and $Y\in H$ imply $X\cup Y\in H'$. Let $\delta=|H'|/M$, with $0<\delta\le 1$. Take three disjoint copies of the ground set of $H$ and new points $1,2,3$. Let $F$ consist of $\varnothing$ and all sets
$$S\cup X_1\cup X_2\cup X_3,\qquad \varnothing\ne S\subseteq\{1,2,3\},\quad X_i\in H\text{ (in copy }i),\quad X_i\in H'\text{ whenever }i\in S.$$

It is union-closed: if $i\in S\cup S'$, one of $X_i,X_i'$ lies in $H'$, hence so does $X_i\cup X_i'$. The set $\{1,2,3\}$ is a transversal. There are $\delta^{|S|}M^3$ members with a given $S$, so
$$m=1+M^3\big((1+\delta)^3-1\big),\qquad f_1=f_2=f_3=M^3\delta(1+\delta)^2 .$$

**The new points are rare.** Dividing by $M^3\delta$, the inequality $2f_i<m$ follows from $2(1+\delta)^2\le3+3\delta+\delta^2$, that is, from $\delta^2+\delta\le1$. Also
$$\frac{f_i}{m}<\frac{(1+\delta)^2}{3+3\delta+\delta^2},\tag{1}$$
and the right side tends to $1/3$ as $\delta\to0$.

**The old points.** Let $x$ be a point of copy $i$. Let $d_x$ and $d'_x$ be the proportions of members of $H$ and of $H'$ containing $x$. For fixed $S$, the proportion of members containing $x$ is $d'_x$ if $i\in S$ and $d_x$ if not. Hence
$$f_x/m\le\max(d_x,d'_x).\tag{2}$$

**Choice of $H$ and $H'$.** Let $G$ be any union-closed family with $\varnothing\in G\ne\{\varnothing\}$, and let $\gamma$ be the largest proportion of members of $G$ containing a given point. Let $H=G^r$, the family of all unions $Y_1\cup\dots\cup Y_r$ with $Y_j$ a member of the $j$-th of $r$ disjoint copies of $G$. Then $d_x\le\gamma$ for every point of $H$. For a threshold $\theta$ let
$$H'=\{Y\in H:|Y|\ge\theta\},$$
which is absorbing. Fix $\delta_0\in(0,1)$. For uniform $Y\in H$, $|Y|$ is a sum of $r$ independent copies of the bounded, nonconstant variable $|Y_1|$. By the central limit theorem, thresholds $\theta_r$ can be chosen with $\delta=\delta_r\to\delta_0$ as $r\to\infty$.

**Lemma.** For every point $x$ of $H$, $|d'_x-d_x|\le\sqrt{\log(1/\delta)/(2r)}$.

*Proof.* Let $\mu$ be uniform on $G$. The uniform law on $H$ is $\mu^{r}$, and the uniform law $\nu$ on $H'$ is $\mu^r$ conditioned on an event of probability $\delta$. So $D(\nu\|\mu^r)=\log(1/\delta)$. Relative entropy with respect to a product measure is superadditive, so the marginals $\nu_j$ satisfy $\sum_jD(\nu_j\|\mu)\le\log(1/\delta)$. The event is invariant under permuting the $r$ copies, so the $\nu_j$ all agree and $D(\nu_j\|\mu)\le\log(1/\delta)/r$. Pinsker's inequality bounds the difference of the probabilities of "$x\in Y_j$" by $\sqrt{D(\nu_j\|\mu)/2}$. ∎

**Theorem.** For every such $G$ and every $\eta>0$ there is a union-closed $F$ with a three-point transversal and
$$\max_xf_x/m\le\max(\gamma,\,1/3)+\eta .$$

*Proof.* Choose $\delta_0$ so small that the right side of (1) at $\delta_0$ is below $1/3+\eta/2$, then $r$ large, and use (1), (2) and the Lemma. ∎

**Corollary (item 2).** Suppose Frankl's conjecture fails for $G$, so $\gamma<1/2$. Take $\eta$ with $\max(\gamma,1/3)+\eta<1/2$. The resulting $F$ is a counterexample with $\tau(F)\le3$, and by §1 $\tau(F)=3$. The converse is trivial. ∎

**Corollary (item 3).** Clearly $c_3\ge c$, and the Theorem gives $c_3\le\max(c,1/3)$. It is known that $c\ge(3-\sqrt5)/2>1/3$, by the work following Gilmer. Hence $c_3=c$. ∎

**Lattice form.** In a finite lattice $L$ with more than one element, call $x$ heavy if more than $|L|/2$ elements lie below or at $x$. Let $M_a$ denote the union of all members avoiding $a$. Then $f_a<m/2$ says that $M_a$ is heavy, and $\{a,b,\dots\}$ is a transversal exactly when the lattice meet of $M_a,M_b,\dots$ is $0$. Two heavy elements never meet to $0$. Indeed, if $x\wedge y=0$ with both heavy, neither is $1$ (otherwise the other is $0$, which is not heavy). So ${\downarrow}x\cup{\downarrow}y$ misses $1$ and ${\downarrow}x\cap{\downarrow}y=\{0\}$, giving $|{\downarrow}x|+|{\downarrow}y|\le|L|$. By the Corollary, if Frankl's conjecture is false, then it is false in a lattice where three heavy elements meet to $0$.

## 3. Breadth and transversals

The breadth of a lattice is the largest $k$ for which there are $x_1,\dots,x_k$ such that omitting any one $x_i$ makes the join strictly smaller. A set $P$ of points is *shattered* if every subset of $P$ is $A\cap P$ for some $A\in F$.

**Breadth equals VC-dimension.** If $A_1,\dots,A_k$ witness breadth, each $A_i$ has a point $p_i$ in no other $A_j$. Then $A_i\cap P=\{p_i\}$ for $P=\{p_1,\dots,p_k\}$, and unions of the $A_i$, together with $\varnothing$, realise every subset of $P$. Conversely, if $P$ is shattered, choose $A_p$ with $A_p\cap P=\{p\}$. Omitting $A_p$ from the union of these members loses $p$. ∎

**Minimal transversals are shattered.** Let $T$ be an inclusion-minimal transversal. For $t\in T$ the set $T\setminus\{t\}$ misses some nonempty member $A_t$, so $A_t\cap T=\{t\}$. Unions of the $A_t$, together with $\varnothing$, realise every subset of $T$. Hence $\tau(F)$ is at most the breadth. ∎

**Corollary (Joshi–Waphare).** Finite lattices of breadth at most two satisfy Frankl's conjecture. Represent the lattice as a union-closed family; then $\tau\le2$ and §1 applies. Breadth is self-dual, so either of the two dual lattice forms may be used.

The construction of §2 does not preserve breadth, since the breadth of $G^r$ grows with $r$. So §2 says nothing about the difficulty of bounded breadth.

## 4. Transversals without Frankl points

**General $k$.** Fix $k\ge3$, $s\ge1$, $q=2^s$. Take disjoint blocks $B_1,\dots,B_k$ of size $s$ and points $T=\{1,\dots,k\}$. Let $F$ consist of $\varnothing$ and all $S\cup X$ with $\varnothing\ne S\subseteq T$, $X\subseteq\bigcup B_i$, and $B_t\subseteq X$ for every $t\in S$.

* $F$ is union-closed and $T$ is a transversal.
* $\tau(F)=k$. Any $k-1$ points involve at most $k-1$ indices, counting a point of $B_t$ as index $t$. If $u$ is an unused index, the member $\{u\}\cup B_u$ avoids them all.
* For $|S|=j$ there are $q^{k-j}$ choices of $X$, so $m=(q+1)^k-q^k+1$ and $f_t=(q+1)^{k-1}$ for $t\in T$.
* $2f_t<m$ is equivalent to $q^k<(q-1)(q+1)^{k-1}+1$. For $k=3$, $(q-1)(q+1)^2=q^3+q^2-q-1\ge q^3$. If $(q-1)(q+1)^{k-1}\ge q^k$, multiplying by $q+1$ gives the statement for $k+1$. So the inequality holds for all $k\ge3$.
* For fixed $k$, $f_t/m\to1/k$ as $q\to\infty$. Since $\sum_{t\in T}f_t\ge m-1$ for every transversal, some point of a $k$-point transversal always has $f_t\ge(m-1)/k$, so this is asymptotically the worst possible.

**Breadth three.** For $k=3$, $s=1$ we get $m=20$ and $f_1=f_2=f_3=9$. No member contains $t$ without the point of $B_t$, so a shattered set has at most one point for each index. Since $T$ is shattered, the breadth is 3. The point of $B_1$ is absent from $\varnothing$, from two members with $S=\{2\}$, two with $S=\{3\}$ and one with $S=\{2,3\}$. So it lies in 14 members. The three block points form another transversal, and all of them are Frankl points.

**A unique transversal without Frankl points.** Apply the construction of §2 with $H$ the family of all subsets of a three-point set and $H'$ the subsets with at least two points. Then $M=8$, $\delta=1/2$, $m=1+512\cdot\frac{19}8=1217$, and $f_1=f_2=f_3=512\cdot\frac12\cdot\frac94=576<m/2$. Let $R$ be any transversal. For each $i$, $R$ meets all members $\{i\}\cup X_i$ with $X_i\in H'$. So $R$ contains $i$ or at least two points of copy $i$, because no single point lies in every member of $H'$. Hence $|R|\ge3$, with equality only for $R=\{1,2,3\}$. So $\tau(F)=3$, and the only three-point transversal has no Frankl point.

## Open questions

1. Do lattices of breadth three satisfy Frankl's conjecture? By §§1 and 3 only the case $\tau=3$ remains.
2. For fixed $b$, let $c^{(b)}$ be the infimum of $\max_xf_x/m$ over families of breadth at most $b$. Then $c^{(b)}$ decreases to $c$, and $c^{(2)}=1/2$. Is $c^{(3)}=1/2$?

## Credits

* V. Joshi and B. N. Waphare, *Frankl's conjecture for a subclass of semimodular lattices*, Categ. Gen. Algebr. Struct. Appl. 11 (2019): breadth at most two. The full text was not accessible to us, so our proof has not been compared with theirs.
* J. Gilmer, *A constant lower bound for the union-closed sets conjecture* (2022), and the improvements to $(3-\sqrt5)/2$ by Alweiss–Huang–Sellke, Chase–Lovett, Pebody and Sawin.
